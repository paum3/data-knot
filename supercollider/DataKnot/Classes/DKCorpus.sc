/*
DKCorpus
Port of dk.corpuscreate + the data side of dk.corpusmatch.

- reads corpus .json files made with Data Knot in Max ("Corpus Sampler Analysis"), so all the
  corpora that ship with Data Knot (media/Corpora) and your own Max-made corpora work as-is
- analyzes a folder of sound files into a new corpus and writes it in the same .json format
  (so corpora made in SuperCollider can be loaded in Max as well)
- loads the samples into Buffers (always 2 channels: mono files are duplicated) for playback
- prepares a FluidKDTree for nearest neighbour matching, with descriptor selection, weighting and
  filtering, used by DKCorpusSampler (server side) and by -match (language side)

Entry ids are 1-based, in alphabetical file order, exactly like in Max.
*/

DKCorpus {
	classvar <timescales;

	var <server, <path, <meta, <datasets, <normalizedDatasets, <scaledDatasets, <fits, <coll, <ids;
	var <files, <buffers, <samplesFolder;
	// corpora made from one long file: id -> [start, duration] in ms (dk.corpuscreate's buffer_coll)
	var <segments, <sourceFile;
	var <timescale = \short, <selection, <weights, <filter;
	var <tree, <matchSet, <lookupSet, <activeIds, <queryBuffer;
	var <median, <range;
	// predicted matching (dk.corpusmatch "match predicted"): a DKSetup and the weight of the predicted part
	var <setup, <predictedWeight = 0.5, <matchRange = #[25, 75];
	var <isReady = false;

	*initClass {
		timescales = (short: "256", medium: "4410", all: "all", predicted: "256");
	}

	*new { |server| ^super.new.initCorpus(server) }

	*read { |server, path, action, loadBuffers = true|
		^this.new(server).read(path, action, loadBuffers)
	}

	*analyze { |server, folder, action, savePath, info, progress|
		^this.new(server).analyze(folder, action, savePath, info, progress)
	}

	initCorpus { |argServer|
		server = argServer ? Server.default;
		selection = (0..7);
		weights = 1 ! 8;
		datasets = Dictionary.new;
		normalizedDatasets = Dictionary.new;
		scaledDatasets = Dictionary.new;
		fits = Dictionary.new;
		coll = Dictionary.new;
		ids = [];
	}

	size { ^ids.size }
	title { ^meta !? { meta["info"] !? { meta["info"]["title"] } } }
	tsKey { |ts| ^timescales[ts ? timescale] ?? { Error("DKCorpus: unknown timescale %, use \\short, \\medium or \\all".format(ts)).throw } }

	// ---------------------------------------------------------------------------------
	// reading
	// ---------------------------------------------------------------------------------

	read { |argPath, action, loadBuffers = true|
		forkIfNeeded {
			var raw, data;
			path = argPath.standardizePath;
			"DKCorpus: reading %".format(path).postln;
			raw = DKJSON.read(path);
			meta = raw["meta"];
			if(meta.isNil or: { meta["header"] != "Corpus Sampler Analysis" }) {
				"DKCorpus: % doesn't look like a Data Knot corpus (header: %)".format(path, meta !? { meta["header"] }).warn;
			};
			data = raw["data"];
			datasets = this.prReadDatasets(data["datasets"]);
			normalizedDatasets = this.prReadDatasets(data["normalized_datasets"]);
			scaledDatasets = this.prReadDatasets(data["scaled_datasets"]);
			fits = DKJSON.numify(raw["fits"] ? Dictionary.new);
			coll = DKJSON.numify(data["coll"] ? Dictionary.new);
			ids = coll.keys.asArray.sort { |a, b| a.asInteger < b.asInteger };
			segments = data["buffer_coll"] !? { |b| var d = DKJSON.numify(b); if(d.size > 0) { d } };
			if(segments.notNil) {
				sourceFile = this.prFindSourceFile;
				files = sourceFile !? { ids.collect { sourceFile } } ?? { [] };
			} {
				samplesFolder = this.prFindSamples;
				files = samplesFolder !? { DataKnot.soundFilesIn(samplesFolder) } ?? { [] };
			};
			if(files.size != ids.size) {
				"DKCorpus: corpus has % entries but % sound files were found in %".format(ids.size, files.size, samplesFolder).warn;
			};
			if(loadBuffers) { this.loadBuffers };
			this.prepare;
			"DKCorpus: loaded '%' (% entries)".format(this.title, ids.size).postln;
			action.value(this);
		};
	}

	prReadDatasets { |dict|
		var out = Dictionary.new;
		dict !? {
			dict.keysValuesDo { |name, ds|
				if(ds.isKindOf(Dictionary) and: { ds["data"].notNil }) {
					var d = Dictionary.new;
					ds["data"].keysValuesDo { |id, v| d[id] = v.collect(_.asFloat) };
					out[name] = d;
				}
			}
		};
		^out
	}

	prFindSamples {
		var candidates = List.new;
		var saved = meta !? { meta["file"] !? { meta["file"]["path"] } };
		saved !? { candidates.add(DataKnot.resolvePath(saved)) };
		path !? { candidates.add(PathName(path).pathOnly) };
		candidates.do { |c|
			if(File.exists(c) and: { DataKnot.soundFilesIn(c).size > 0 }) { ^c }
		};
		"DKCorpus: could not find the samples for this corpus (tried %). Use -samplesFolder_ to point to them.".format(candidates.asArray).warn;
		^nil
	}

	prFindSourceFile {
		var saved = meta !? { meta["file"] !? { meta["file"]["path"] } };
		var candidates = List.new;
		saved !? {
			candidates.add(DataKnot.resolvePath(saved));
			path !? { candidates.add(PathName(path).pathOnly +/+ PathName(saved).fileName) };
		};
		candidates.do { |c| if(File.exists(c) and: { PathName(c).isFile }) { ^c } };
		"DKCorpus: could not find the sound file of this corpus (tried %)".format(candidates.asArray).warn;
		^nil
	}

	samplesFolder_ { |folder, action|
		samplesFolder = folder.standardizePath;
		files = DataKnot.soundFilesIn(samplesFolder);
		forkIfNeeded { this.loadBuffers; this.prepare; action.value(this) };
	}

	// load every sample into a 2 channel Buffer (call from a Routine)
	loadBuffers {
		this.class.addPlayDef;
		buffers !? { buffers.do(_.free) };
		buffers = files.collect { |file, i|
			var sf = SoundFile.openRead(file);
			var chans = sf !? { var n = sf.numChannels; sf.close; n } ? 1;
			var sr = sf !? { sf.sampleRate } ? 44100;
			var seg = segments !? { segments[ids[i]] };
			if(i % 32 == 31) { server.sync };
			if(seg.notNil) {
				// one segment of the source file
				Buffer.readChannel(server, file, (seg[0] * 0.001 * sr).round.asInteger, (seg[1] * 0.001 * sr).round.asInteger.max(1),
					channels: if(chans == 1) { [0, 0] } { [0, 1] })
			} {
				Buffer.readChannel(server, file, channels: if(chans == 1) { [0, 0] } { [0, 1] })
			}
		};
		server.sync;
	}

	// ---------------------------------------------------------------------------------
	// entries
	// ---------------------------------------------------------------------------------

	idAt { |index| ^ids[index] }
	indexOf { |id| ^ids.indexOfEqual(id.asString) }
	bufferFor { |id| ^buffers !? { buffers[this.indexOf(id)] } }
	fileFor { |id| ^files[this.indexOf(id)] }

	descriptorsFor { |id, ts|
		^datasets["descriptors_" ++ this.tsKey(ts)] !? { |d| d[id.asString] }
	}

	// all the info about one entry as an Event
	entry { |id|
		var c, ev;
		id = id.asString;
		c = coll[id] ?? { ^nil };
		ev = (
			id: id.asInteger,
			file: files[this.indexOf(id)],
			buffer: this.bufferFor(id),
			melbands: c[0..39],
			loudness: c[40],
			channels: c[41].asInteger,
			duration: c[42],
			timeCentroid: c[43],
			pitch: c[44]
		);
		[\short, \medium, \all].do { |ts|
			this.descriptorsFor(id, ts) !? { |d| ev[ts] = this.class.descriptorEvent(d) }
		};
		^ev
	}

	*descriptorEvent { |values|
		^DataKnot.descriptorNames.collect { |n, i| [n, values[i]] }.flatten.asEvent
	}

	// play an entry (language side): returns the Synth
	play { |id, out = 0, amp = 1, rate = 1, target, addAction = \addToHead|
		var buf = this.bufferFor(id) ?? { "DKCorpus: no buffer for %".format(id).warn; ^nil };
		this.class.addPlayDef;
		^Synth(\dk_corpus_play, [buf: buf, out: out, amp: amp, rate: rate], target ? server.defaultGroup, addAction)
	}

	*addPlayDef {
		if(SynthDescLib.global.at(\dk_corpus_play).notNil) { ^this };
		SynthDef(\dk_corpus_play, { |out = 0, buf, amp = 1, rate = 1|
			var sig = PlayBuf.ar(2, buf, rate * BufRateScale.kr(buf), doneAction: 2);
			Out.ar(out, sig * amp);
		}).add;
	}

	// ---------------------------------------------------------------------------------
	// matching
	// ---------------------------------------------------------------------------------

	// timescale: \short (first 256 samples), \medium (4410), \all (whole sample)
	// selection: descriptor indices or names to match on, e.g. [\loudness, \centroid]
	// weights: one weight per selected descriptor (1 = normal, 0 = ignore, 2 = twice as important)
	// filter: function receiving (descriptors Event, id) returning true to keep the entry
	prepare { |argTimescale, argSelection, argWeights, argFilter, action|
		argTimescale !? { timescale = argTimescale };
		argSelection !? {
			selection = argSelection.collect { |s|
				if(s.isNumber) { s.asInteger } { DataKnot.descriptorNames.indexOf(s.asSymbol) ?? { Error("DKCorpus: unknown descriptor %".format(s)).throw } }
			}
		};
		weights = (argWeights ? weights).asArray;
		if(weights.size != selection.size) { weights = selection.collect { |x, i| weights.wrapAt(i) } };
		argFilter !? { filter = argFilter };
		forkIfNeeded {
			this.prPrepare;
			action.value(this);
		}
	}

	timescale_ { |ts, action| this.prepare(ts, action: action) }
	selection_ { |sel, action| this.prepare(nil, sel, 1 ! sel.size, action: action) }
	weights_ { |w, action| this.prepare(nil, nil, w, action: action) }
	filter_ { |func, action| filter = func; this.prepare(action: action) }
	clearFilter { |action| filter = nil; this.prepare(action: action) }

	// robust fit of a dataset: from the corpus fits, or computed
	prFit { |key|
		var fit = fits["robustscaled"] !? { |f| f[key] };
		var raw = datasets[key] ?? { Error("DKCorpus: no dataset %".format(key)).throw };
		^if(fit.notNil) {
			(median: fit["median"].collect(_.asFloat), range: (fit["range"] ?? { fit["data_high"] - fit["data_low"] }).collect(_.asFloat))
		} {
			var st = this.class.robustStats(raw.values.asArray);
			(median: st[0], range: st[1])
		}
	}

	isPredicted { ^timescale == \predicted and: { setup.notNil } }

	// predicted matching: setup is a DKSetup (or a path to a setup .json)
	setup_ { |argSetup, action|
		forkIfNeeded {
			setup = if(argSetup.isString) { DKSetup.read(server, argSetup) } { argSetup };
			while { setup.notNil and: { setup.isReady.not } } { 0.05.wait };
			this.prepare(action: action);
		}
	}
	predictedWeight_ { |w, action| predictedWeight = w; this.prepare(action: action) }
	// matching range in % (like the "range" message of dk.corpusmatch): [25, 75] is neutral,
	// [0, 50] matches lower values, [50, 100] higher ones, wider ranges are more tolerant
	matchRange_ { |r, action| matchRange = r; this.prepare(action: action) }

	prPrepare {
		var key = "descriptors_" ++ this.tsKey;
		var raw = datasets[key] ?? { Error("DKCorpus: no dataset %".format(key)).throw };
		var points = Dictionary.new, lookup = Dictionary.new, cond = CondVar(), count = 0;
		// the input is always scaled with the fit of the 256 sample analysis (moved by the matching range),
		// the entries with the fit of their own time scale
		var queryFit = DKFits.shift(this.prFit("descriptors_256"), matchRange);
		var dataFit = this.prFit(key);
		var raw4410, fit4410, dims;

		isReady = false;
		if(this.isPredicted and: { setup.isNil }) {
			"DKCorpus: the predicted time scale needs a setup (-setup_), using \\short".warn;
		};
		median = selection.collect { |c| queryFit[\median][c] };
		range = selection.collect { |c| queryFit[\range][c].abs.max(1e-9) };
		if(this.isPredicted) {
			// dk.corpusmatch: 256 sample descriptors + 4410 sample descriptors with half the weight
			raw4410 = datasets["descriptors_4410"];
			fit4410 = this.prFit("descriptors_4410");
			fit4410[\range] = fit4410[\range] * 2;
		};

		activeIds = ids.select { |id|
			raw[id].notNil and: { filter.isNil or: { filter.value(this.class.descriptorEvent(raw[id]), id.asInteger) == true } }
		};
		if(activeIds.isEmpty) { "DKCorpus: the filter removed every entry, using the whole corpus".warn; activeIds = ids.select { |id| raw[id].notNil } };

		activeIds.do { |id|
			var v = raw[id];
			var c = coll[id];
			var buf = this.bufferFor(id);
			points[id] = selection.collect { |col, i| (v[col] - dataFit[\median][col]) / dataFit[\range][col].abs.max(1e-9) * weights[i] };
			if(this.isPredicted and: { raw4410[id].notNil }) {
				points[id] = points[id] ++ selection.collect { |col, i| (raw4410[id][col] - fit4410[\median][col]) / fit4410[\range][col].abs.max(1e-9) * weights[i] };
			};
			lookup[id] = [id.asInteger, buf !? { buf.bufnum } ? -1, c[40], c[41], c[42]];
		};
		dims = points.values.asArray.first.size;

		matchSet = matchSet ?? { FluidDataSet(server) };
		lookupSet = lookupSet ?? { FluidDataSet(server) };
		tree = tree ?? { FluidKDTree(server) };
		// FluidKDTree wants a query buffer of exactly the number of dimensions
		if(queryBuffer.isNil or: { queryBuffer.numFrames != dims }) {
			queryBuffer !? { queryBuffer.free };
			queryBuffer = Buffer.alloc(server, dims);
		};
		server.sync;

		matchSet.load(DKJSON.datasetDict(points), { count = count + 1; cond.signalOne });
		lookupSet.load(DKJSON.datasetDict(lookup), { count = count + 1; cond.signalOne });
		cond.wait { count == 2 };
		tree.fit(matchSet, { count = count + 1; cond.signalOne });
		cond.wait { count == 3 };
		isReady = true;
	}

	// median and inter-quartile range per column (used when a corpus has no fits)
	*robustStats { |points|
		var cols = points[0].size;
		var med = Array.newClear(cols), rng = Array.newClear(cols);
		cols.do { |c|
			var col = points.collect(_[c]).sort;
			var q = { |p| col.blendAt((col.size - 1) * p) };
			med[c] = q.(0.5);
			rng[c] = q.(0.75) - q.(0.25);
		};
		^[med, rng]
	}

	// scale a list of 8 raw descriptors the same way the corpus is scaled for matching
	scaleQuery { |values|
		^selection.collect { |col, i| (values[col] - median[i]) / range[i] * weights[i] }
	}

	numDims { ^selection.size * if(this.isPredicted) { 2 } { 1 } }

	// language side matching: action receives an Array of ids (nearest first)
	match { |values, action, k = 1|
		var q = this.scaleQuery(values);
		var query = { |q|
			queryBuffer.setn(0, q);
			tree.kNearest(queryBuffer, k.min(activeIds.size), { |res|
				action.value(res.asArray.collect { |x| x.asString.asInteger })
			});
		};
		isReady.not.if { "DKCorpus: not ready yet".warn; ^this };
		if(this.isPredicted) {
			setup.predict(values, { |p|
				var sp = setup.scalePredicted(p, predictedWeight, matchRange);
				query.(q ++ selection.collect { |col, i| sp[col] * weights[i] })
			})
		} { query.(q) };
	}

	// ---------------------------------------------------------------------------------
	// analysis (dk.corpuscreate)
	// ---------------------------------------------------------------------------------

	// folder: a folder of samples, or one sound file which is cut into segments at its onsets (slice: true)
	analyze { |folder, action, savePath, info, progress, slice = true, sliceSensitivity = 25|
		forkIfNeeded {
			var start = Main.elapsedTime;
			var allFiles, results;
			server.serverRunning.not.if { Error("DKCorpus: boot the server first").throw };
			folder = folder.standardizePath;
			allFiles = if(File.type(folder) == \directory) { DataKnot.soundFilesIn(folder) } { [folder] };
			allFiles.isEmpty.if { Error("DKCorpus: no sound files in %".format(folder)).throw };
			samplesFolder = if(File.type(folder) == \directory) { folder } { PathName(folder).pathOnly };
			segments = nil; sourceFile = nil;
			if(File.type(folder) != \directory and: { slice }) {
				// one long file: cut it into segments at its onsets (dk.sliceloop)
				sourceFile = folder;
				segments = DKCorpusAnalysis.sliceFile(server, folder, sliceSensitivity);
				ids = segments.keys.asArray.sort { |a, b| a.asInteger < b.asInteger };
				allFiles = ids.collect { folder };
				"DKCorpus: % segments in %".format(ids.size, PathName(folder).fileName).postln;
			};
			files = allFiles;
			files.collect { |f| var sf = SoundFile.openRead(f); var m = DataKnot.srMultiplier(sf !? { sf.sampleRate } ? 44100); sf !? { sf.close }; m }
				.asSet.do { |m| DKCorpusAnalysis.addDefs(server, m) };
			server.sync;

			"DKCorpus: analyzing % files...".format(files.size).postln;
			this.loadBuffers;
			results = files.collect { |file, i|
				var r = DKCorpusAnalysis.analyzeFile(server, file, buffers[i], segments !? { buffers[i].numFrames });
				progress.value((i + 1) / files.size, i + 1, file);
				r
			};
			this.prBuildFromResults(results, info ? ());
			"DKCorpus: building fits...".postln;
			this.prComputeFits;
			"DKCorpus: analysis done in % s".format((Main.elapsedTime - start).round(0.1)).postln;
			savePath !? { this.write(savePath) };
			this.prepare;
			action.value(this);
		}
	}

	prBuildFromResults { |results, info|
		var keys = #["256", "4410", "all"];
		var mean = { |arr| arr.sum / arr.size.max(1) };
		var d256;
		datasets = Dictionary.new;
		coll = Dictionary.new;
		ids = results.collect { |r, i| (i + 1).asString };
		keys.do { |k|
			[\descriptors, \melbands, \mfccs].do { |type|
				var d = Dictionary.new;
				results.do { |r, i| d[ids[i]] = r[type][k] };
				datasets[type.asString ++ "_" ++ k] = d;
			};
		};
		results.do { |r, i|
			var desc = r[\descriptors]["256"];
			coll[ids[i]] = r[\melbands]["256"] ++ [desc[0], r[\channels], r[\duration], r[\timeCentroid], desc[6]];
		};
		d256 = results.collect { |r| r[\descriptors]["256"] };
		meta = Dictionary[
			"header" -> "Corpus Sampler Analysis",
			"info" -> Dictionary[
				"artist" -> (info[\artist] ? "*"),
				"title" -> (info[\title] ?? { sourceFile !? { PathName(sourceFile).fileNameWithoutExtension } ?? { PathName(samplesFolder.withoutTrailingSlash).fileName } }),
				"description" -> (info[\description] ? "*"),
				"date_created" -> (info[\dateCreated] ? "*"),
				"date_analyzed" -> DataKnot.timeStamp,
				"url" -> (info[\url] ? "*"),
				"comment" -> (info[\comment] ? "Analyzed with Data Knot for SuperCollider %".format(DataKnot.version))
			],
			"file" -> Dictionary[
				"path" -> (sourceFile ?? { samplesFolder.withTrailingSlash }),
				"isfolder" -> sourceFile.isNil.binaryValue,
				"num_samples" -> results.size,
				"sample_rates" -> results.collect(_[\sampleRate]).asSet.asArray.sort.collect(_.asInteger),
				"channels" -> results.collect(_[\channels]).maxItem.asInteger,
				"min_duration" -> results.collect(_[\duration]).minItem,
				"mean_duration" -> mean.(results.collect(_[\duration])),
				"mean_time_centroid" -> mean.(results.collect(_[\timeCentroid])),
				"max_duration" -> results.collect(_[\duration]).maxItem,
				"mean_loudness" -> mean.(d256.collect(_[0])),
				"mean_centroid" -> mean.(d256.collect(_[2])),
				"mean_flatness" -> mean.(d256.collect(_[4])),
				"mean_pitch" -> mean.(d256.collect(_[6])),
				"mean_pitch_confidence" -> mean.(d256.collect(_[7]))
			],
			// (sic) the key is spelled like this in the Max version
			"setttings" -> Dictionary[
				"fftsettings" -> "256 64 512 for melbands, spectral shape, and sines, 256 64 256 for everything else at the small size. medium is 512 64 1024 for everything and when analyzing the whole sample it's 2048 128 2048 for everything (all relative to a 44.1k sample rate)",
				"numframes" -> "256, 4410, whole sample (relative to a 44.1k sample rate)",
				"descriptors" -> "mean of loudness, deriv of loudness, mean of centroid, deriv of centroid, mean of flatness, deriv of flatness, mean of pitch, pitch confidence, 40 melbands (for spectral compensation), 13 mfccs + stats",
				"comment" -> "8d of descriptors for nearest neighbor matching, and then loudness and 40 melbands for loudness/spectral compensation, 13 mfccs + stats for classification/regression. Also includes normalized and robust scaled versions of each set of data and time frame. Created with Data Knot for SuperCollider."
			]
		];
	}

	// normalized and robust scaled versions of every dataset, computed by FluCoMa
	prComputeFits {
		var ds = FluidDataSet(server), out = FluidDataSet(server);
		var norm = FluidNormalize(server), robust = FluidRobustScale(server);
		var cond = CondVar(), done = false;
		var step = { |func| done = false; func.value({ done = true; cond.signalOne }); cond.wait { done } };
		var result;
		fits = Dictionary["normalized" -> Dictionary.new, "robustscaled" -> Dictionary.new];
		normalizedDatasets = Dictionary.new;
		scaledDatasets = Dictionary.new;
		server.sync;
		datasets.keys.asArray.sort.do { |name|
			var data = datasets[name];
			step.({ |a| ds.load(DKJSON.datasetDict(data), a) });
			[[norm, "normalized", normalizedDatasets], [robust, "robustscaled", scaledDatasets]].do { |spec|
				var model = spec[0], fitName = spec[1], target = spec[2];
				step.({ |a| model.fitTransform(ds, out, a) });
				step.({ |a| model.dump { |d| result = d; a.value } });
				fits[fitName][name] = this.prDictFromDump(result);
				step.({ |a| out.dump { |d| result = d; a.value } });
				target[name] = this.prDictFromDump(result)["data"];
			};
		};
		[ds, out, norm, robust].do(_.free);
	}

	// FluCoMa's dump gives Events/Arrays, convert to the plain Dictionary layout used here
	prDictFromDump { |obj|
		^case
		{ obj.isKindOf(Dictionary) } {
			var d = Dictionary.new;
			obj.keysValuesDo { |k, v| d[k.asString] = this.prDictFromDump(v) };
			d
		}
		{ obj.isArray and: { obj.isString.not } } { obj.collect { |x| this.prDictFromDump(x) } }
		{ obj }
	}

	// ---------------------------------------------------------------------------------
	// writing
	// ---------------------------------------------------------------------------------

	asDictionary {
		var wrap = { |dsDict|
			var out = Dictionary.new;
			dsDict.keysValuesDo { |name, data| out[name] = DKJSON.datasetDict(data) };
			out
		};
		var dsOut = wrap.(datasets);
		// Max writes (empty) sines datasets as well
		#["256", "4410", "all"].do { |k| dsOut["sines_" ++ k] = dsOut["sines_" ++ k] ?? { Dictionary.new } };
		^Dictionary[
			"meta" -> meta,
			"data" -> Dictionary[
				"datasets" -> dsOut,
				"normalized_datasets" -> wrap.(normalizedDatasets),
				"scaled_datasets" -> wrap.(scaledDatasets),
				"coll" -> coll,
				"buffer_coll" -> (segments ?? { Dictionary.new })
			],
			"fits" -> fits
		]
	}

	write { |argPath|
		argPath = argPath.standardizePath;
		if(argPath.endsWith(".json").not) { argPath = argPath ++ ".json" };
		DKJSON.write(this.asDictionary, argPath);
		path = argPath;
		"DKCorpus: wrote %".format(argPath).postln;
	}

	// ---------------------------------------------------------------------------------

	print {
		var f = meta !? { meta["file"] };
		"DKCorpus '%'".format(this.title).postln;
		"  entries: %, samples folder: %".format(ids.size, samplesFolder).postln;
		f !? {
			"  durations: % - % ms (mean %)".format(f["min_duration"], f["max_duration"], f["mean_duration"]).postln;
		};
		"  matching on % (%), % active entries".format(
			timescale, selection.collect { |i| DataKnot.descriptorNames[i] }, activeIds !? { activeIds.size }
		).postln;
	}

	free {
		buffers !? { buffers.do(_.free) };
		[tree, matchSet, lookupSet, queryBuffer].do { |x| x !? { x.free } };
		buffers = tree = matchSet = lookupSet = queryBuffer = nil;
		isReady = false;
	}
}


// offline (well, faster than realtime) analysis of single sound files, used by DKCorpus
// re-uses the exact same server side analysis chains as the realtime analyzers
DKCorpusAnalysis {

	*frameSizes { ^(short: 256, medium: 4410) }

	*defName { |type, ts, mult = 1| ^"dk_corpus_%_%_%".format(type, ts, mult).asSymbol }

	// FFT sizes have to be fixed when a SynthDef is built, so there is one def per sample rate multiplier
	*addDefs { |server, mult = 1|
		var classes = (descriptors: DKDescriptors, melbands: DKMelBands, mfccs: DKMFCC);
		var sizes = (short: 256, medium: 4410, all: 22051);
		classes.keysValuesDo { |type, cls|
			[\short, \medium, \all].do { |ts|
				var fft = cls.fftSettings(sizes[ts], mult);
				SynthDef(this.defName(type, ts, mult), { |buf, numFrames = 256, replyID = 0|
					var bufs = Dictionary.new;
					var res;
					cls.bufferKeys.do { |k| bufs[k] = NamedControl.kr(k, 0) };
					res = cls.buildChain(buf, 0, numFrames, Impulse.kr(0), bufs, fft, false);
					SendReply.kr(res[1], '/dk/corpus', res[0], replyID);
					FreeSelf.kr(TDelay.kr(res[1], 0.01));
				}).add;
			}
		};
		SynthDef(\dk_corpus_loudness, { |buf, out, hop = 512, replyID = 0|
			var l = FluidBufLoudness.kr(buf, 0, -1, 0, 1, out, select: [\loudness], truePeak: 0,
				windowSize: 1024, hopSize: hop, trig: Impulse.kr(0), blocking: 1);
			SendReply.kr(Done.kr(l), '/dk/corpus', [1], replyID);
			FreeSelf.kr(TDelay.kr(Done.kr(l), 0.01));
		}).add;
	}

	// returns an Event with all the analysis of one file (call inside a Routine, after addDefs)
	// onsets of a sound file (FluidBufAmpSlice with dk.sliceloop's settings), each moved back to the quietest of
	// the 16 samples before it (zero crossing lookback). Returns id -> [start, duration] in ms
	*sliceFile { |server, path, sensitivity = 25|
		var sf = SoundFile.openRead(path), sr = sf.sampleRate, frames = sf.numFrames, mult = DataKnot.srMultiplier(sr);
		var src, idx = Buffer(server), cond = CondVar(), done = false, points, data, th = DataKnot.sensitivityToThresholds(sensitivity);
		var starts, out = Dictionary.new;
		sf.close;
		src = Buffer.readChannel(server, path, channels: [0]);
		server.sync;
		FluidBufAmpSlice.processBlocking(server, src, indices: idx, fastRampUp: 3 * mult, fastRampDown: 383 * mult,
			slowRampUp: 2205 * mult, slowRampDown: 2205 * mult, onThreshold: th[0], offThreshold: th[1], floor: -70,
			minSliceLength: 3528 * mult, highPassFreq: 2000, action: { done = true; cond.signalOne });
		cond.wait { done };
		idx.updateInfo; server.sync;
		idx.loadToFloatArray(action: { |a| points = a; cond.signalOne }); cond.wait { points.notNil };
		src.loadToFloatArray(action: { |a| data = a; cond.signalOne }); cond.wait { data.notNil };
		starts = points.asArray.collect { |p|
			var best = p.asInteger, bestV = inf;
			((p.asInteger - 16).max(0) .. p.asInteger.min(frames - 1)).do { |i| if(data[i].abs <= bestV) { bestV = data[i].abs; best = i } };
			best
		}.asSet.asArray.sort;
		if(starts.isEmpty) { starts = [0] };
		starts.do { |st, i|
			var end = starts[i + 1] ? frames;
			out[(i + 1).asString] = [st / sr * 1000, (end - st) / sr * 1000];
		};
		[src, idx].do(_.free);
		^out
	}

	*analyzeFile { |server, file, buffer, numFrames|
		var sf = SoundFile.openRead(file);
		var sr = sf.sampleRate, frames = numFrames ? sf.numFrames, chans = sf.numChannels;
		var mult = DataKnot.srMultiplier(sr);
		var cond = CondVar(), pending = 0;
		var result = (descriptors: Dictionary.new, melbands: Dictionary.new, mfccs: Dictionary.new);
		var classes = (descriptors: DKDescriptors, melbands: DKMelBands, mfccs: DKMFCC);
		var tmp = List.new, oscs = List.new;
		var loudBuf, hop, timeCentroid;
		sf.close;

		classes.keysValuesDo { |type, cls|
			[\short, \medium, \all].do { |ts|
				var nF = switch(ts, \short, { 256 * mult }, \medium, { 4410 * mult }, { frames });
				var id = UniqueID.next;
				var bufs = cls.allocBuffers(server);
				tmp.addAll(bufs.values);
				pending = pending + 1;
				oscs.add(OSCFunc({ |msg|
					result[type][DKCorpus.timescales[ts]] = msg[3..].collect(_.asFloat);
					pending = pending - 1;
					cond.signalOne;
				}, '/dk/corpus', server.addr, argTemplate: [nil, id]).oneShot);
				server.sync;
				Synth(this.defName(type, ts, mult), [buf: buffer, numFrames: nF.min(frames), replyID: id]
					++ bufs.asKeyValuePairs.collect(_.asUGenInput));
			}
		};
		// loudness curve for the time centroid
		loudBuf = Buffer.new(server);
		hop = 512;
		pending = pending + 1;
		oscs.add(OSCFunc({ |msg| pending = pending - 1; cond.signalOne }, '/dk/corpus', server.addr, argTemplate: [nil, -1]).oneShot);
		server.sync;
		Synth(\dk_corpus_loudness, [buf: buffer, out: loudBuf, hop: hop, replyID: -1]);

		cond.waitFor(60) { pending <= 0 };
		if(pending > 0) { "DKCorpusAnalysis: timed out analyzing %".format(file).warn };
		oscs.do(_.free);

		loudBuf.loadToFloatArray(action: { |arr|
			var amps = arr.collect(_.dbamp);
			var sum = amps.sum.max(1e-12);
			timeCentroid = (amps.collect { |a, i| a * i }.sum / sum) * hop / sr * 1000;
			cond.signalOne;
		});
		cond.waitFor(10) { timeCentroid.notNil };
		loudBuf.free;
		tmp.do(_.free);

		result[\channels] = chans;
		result[\sampleRate] = sr;
		result[\duration] = frames / sr * 1000;
		result[\timeCentroid] = timeCentroid ? 0;
		^result
	}
}
