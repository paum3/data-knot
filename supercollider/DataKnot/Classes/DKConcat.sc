/*
Concatenative synthesis (audio mosaicing): ports of dk.concatcreate, dk.concatmatch, dk.concatanalysis~,
dk.concatplayer~ and dk.concatsynth~.

A concat corpus is one long sound file cut in overlapping units of 2048 samples every 512 samples (relative to
44.1k), each with the 8 Data Knot descriptors. It is stored in the same .json format as the Max version
("Concat Corpus Analysis", e.g. media/Corpora/Raw Data/concat_data.json).

DKConcatSynth analyzes the input on a constant clock, finds the nearest units (FluidKDTree.kr) and plays them
as grains (TGrains), all on the server.
*/

DKConcatCorpus {
	var <server, <path, <meta, <descriptors, <coll, <offsets, <buffer, <soundFile;
	var <mean, <std, <weights, <dataSet, <lookupSet, <tree, <queryBuffer, <isReady = false;

	*read { |server, path, action, loadBuffer = true| ^super.new.init(server).read(path, action, loadBuffer) }

	// analyze a sound file (or a folder of sound files, which are joined) into a concat corpus
	*analyze { |server, source, action, savePath, info| ^super.new.init(server).analyze(source, action, savePath, info) }

	init { |argServer|
		server = argServer ? Server.default;
		weights = 1 ! 8;
	}

	size { ^offsets.size }
	hop { ^512 }
	unitSize { ^2048 }

	read { |argPath, action, loadBuffer = true|
		forkIfNeeded {
			var raw, data;
			path = argPath.standardizePath;
			"DKConcatCorpus: reading %".format(path).postln;
			raw = DKJSON.read(path);
			meta = raw["meta"];
			data = raw["data"];
			descriptors = Dictionary.new;
			data["descriptors_2048"]["data"].keysValuesDo { |k, v| descriptors[k.asInteger] = v.collect(_.asFloat) };
			coll = Dictionary.new;
			data["coll"].keysValuesDo { |k, v| coll[k.asInteger] = v.collect(_.asFloat) };
			offsets = descriptors.keys.asArray.sort;
			soundFile = this.prFindFile;
			if(loadBuffer and: { soundFile.notNil }) {
				buffer = Buffer.readChannel(server, soundFile, channels: [0]);
				server.sync;
			};
			this.prepare;
			"DKConcatCorpus: % units".format(offsets.size).postln;
			action.value(this);
		}
	}

	prFindFile {
		var saved = meta !? { meta["file"] !? { meta["file"]["path"] } };
		var candidates = List.new;
		saved !? {
			candidates.add(DataKnot.resolvePath(saved));
			path !? { candidates.add(PathName(path).pathOnly +/+ PathName(saved).fileName) };
		};
		path !? { candidates.addAll(DataKnot.soundFilesIn(PathName(path).pathOnly)) };
		candidates.do { |c| if(File.exists(c) and: { PathName(c).isFile }) { ^c } };
		"DKConcatCorpus: sound file not found (tried %), use -soundFile_".format(candidates.asArray).warn;
		^nil
	}

	soundFile_ { |p, action|
		soundFile = p.standardizePath;
		forkIfNeeded { buffer !? { buffer.free }; buffer = Buffer.readChannel(server, soundFile, channels: [0]); server.sync; action.value(this) }
	}

	// standardize the descriptors (like dk.concatmatch) and build the KD-tree
	prepare { |argWeights|
		forkIfNeeded {
			var pts = Dictionary.new, look = Dictionary.new, cond = CondVar(), count = 0, all;
			argWeights !? { weights = argWeights };
			isReady = false;
			all = offsets.collect { |o| descriptors[o] };
			mean = all.sum / all.size;
			std = (all.collect { |v| (v - mean).squared }.sum / all.size).sqrt.collect { |x| x.max(1e-9) };
			offsets.do { |o|
				pts[o.asString] = (descriptors[o] - mean) / std * weights;
				look[o.asString] = [o, coll[o][0], coll[o][1]];
			};
			dataSet = dataSet ?? { FluidDataSet(server) };
			lookupSet = lookupSet ?? { FluidDataSet(server) };
			tree = tree ?? { FluidKDTree(server, 3, 15) };
			queryBuffer = queryBuffer ?? { Buffer.alloc(server, 8) };
			server.sync;
			dataSet.load(DKJSON.datasetDict(pts), { count = count + 1; cond.signalOne });
			lookupSet.load(DKJSON.datasetDict(look), { count = count + 1; cond.signalOne });
			cond.wait { count == 2 };
			tree.fit(dataSet, { count = count + 1; cond.signalOne });
			cond.wait { count == 3 };
			isReady = true;
		}
	}

	weights_ { |w| this.prepare(w.asArray.extend(8, 1)) }

	scaleQuery { |values| ^(values.asArray - mean) / std * weights }

	// language side matching (dk.concatmatch): action receives the offsets (in samples) of the k nearest units
	match { |values, action, k = 3|
		isReady.not.if { ^this };
		queryBuffer.setn(0, this.scaleQuery(values));
		tree.kNearest(queryBuffer, k, { |res| action.value(res.asArray.collect { |x| x.asString.asInteger }) });
	}

	// ---------------------------------------------------------------------------------
	// dk.concatcreate
	analyze { |source, action, savePath, info|
		forkIfNeeded {
			var src, frames, sr, mult, cond = CondVar(), done = 0, loud, shape, pitch, l, sh, p, nFrames, unitHop, unitLen, hop;
			var files = if(PathName(source.standardizePath).isFolder) { DataKnot.soundFilesIn(source.standardizePath) } { [source.standardizePath] };
			server.serverRunning.not.if { Error("DKConcatCorpus: boot the server first").throw };
			// join the files (dk.concatcreate does the same with fluid.concataudiofiles)
			src = Buffer.readChannel(server, files[0], channels: [0]);
			server.sync;
			files.drop(1).do { |f|
				var b = Buffer.readChannel(server, f, channels: [0]);
				server.sync;
				done = 0;
				FluidBufCompose.processBlocking(server, b, destination: src, destStartFrame: src.numFrames, action: { done = 1; cond.signalOne });
				cond.wait { done == 1 };
				src.updateInfo; server.sync; b.free;
			};
			src.updateInfo; server.sync;
			sr = src.sampleRate; frames = src.numFrames;
			mult = DataKnot.srMultiplier(sr);
			hop = 256 * mult; unitHop = 512 * mult; unitLen = 2048 * mult;
			loud = Buffer(server); shape = Buffer(server); pitch = Buffer(server);
			done = 0;
			FluidBufLoudness.processBlocking(server, src, features: loud, select: [\loudness], kWeighting: 1, truePeak: 0,
				windowSize: 1024 * mult, hopSize: hop, padding: 0, action: { done = done + 1; cond.signalOne });
			FluidBufSpectralShape.processBlocking(server, src, features: shape, select: [\centroid, \flatness], minFreq: 0, maxFreq: 20000,
				unit: 1, power: 1, windowSize: 1024 * mult, hopSize: hop, fftSize: 1024 * mult, padding: 0, action: { done = done + 1; cond.signalOne });
			FluidBufPitch.processBlocking(server, src, features: pitch, minFreq: 40, maxFreq: 10000, unit: 1,
				windowSize: 1024 * mult, hopSize: hop, fftSize: 1024 * mult, padding: 0, action: { done = done + 1; cond.signalOne });
			cond.wait { done == 3 };
			[loud, shape, pitch].do(_.updateInfo); server.sync;
			loud.loadToFloatArray(action: { |a| l = a; cond.signalOne }); cond.wait { l.notNil };
			shape.loadToFloatArray(action: { |a| sh = a.clump(2); cond.signalOne }); cond.wait { sh.notNil };
			pitch.loadToFloatArray(action: { |a| p = a.clump(2); cond.signalOne }); cond.wait { p.notNil };
			nFrames = unitLen div: hop;
			descriptors = Dictionary.new; coll = Dictionary.new;
			(0, unitHop .. (frames - unitLen).max(0)).do { |off|
				var f0 = off div: hop, idx = (f0 .. (f0 + nFrames - 1)).select { |i| i < l.size };
				var ld = l[idx], w = ld.linlin(-100, 0, 0, 1), ws = w.sum.max(1e-9);
				var cen = sh[idx].collect(_[0]), flat = sh[idx].collect(_[1]), pit = p[idx].collect(_[0]), conf = p[idx].collect(_[1]);
				var wm = { |x| (x * w).sum / ws };
				var dm = { |x| if(x.size > 1) { x.differentiate.drop(1).mean } { 0 } };
				var d = [ld.mean, dm.(ld), wm.(cen), dm.(cen), wm.(flat), dm.(flat), wm.(pit).max(DataKnot.pitchFloor), wm.(conf)];
				var key = (off / mult).round.asInteger;
				descriptors[key] = d;
				coll[key] = [d[0], d[6]];
			};
			offsets = descriptors.keys.asArray.sort;
			buffer = src; soundFile = if(files.size == 1) { files[0] };
			meta = Dictionary["header" -> "Concat Corpus Analysis",
				"info" -> Dictionary["title" -> (info !? { info[\title] } ? PathName(files[0]).fileNameWithoutExtension), "date_analyzed" -> DataKnot.timeStamp],
				"file" -> Dictionary["isfolder" -> (files.size > 1).binaryValue, "path" -> files[0], "channels" -> 1,
					"duration" -> (frames / sr * 1000), "sample_rate" -> sr, "unit_count" -> offsets.size],
				"setttings" -> Dictionary["fftsettings" -> "1024 256 1024 (relative to 44.1k)",
					"numframes" -> "2048 (relative to 44.1k), with hop size of 512"]];
			[loud, shape, pitch].do(_.free);
			this.prepare;
			savePath !? { this.write(savePath) };
			"DKConcatCorpus: analyzed % units".format(offsets.size).postln;
			action.value(this);
		}
	}

	write { |argPath|
		var d = Dictionary.new, c = Dictionary.new;
		descriptors.keysValuesDo { |k, v| d[k.asString] = v };
		coll.keysValuesDo { |k, v| c[k.asString] = v };
		argPath = argPath.standardizePath;
		DKJSON.write(Dictionary["meta" -> meta, "data" -> Dictionary["descriptors_2048" -> Dictionary["cols" -> 8, "data" -> d], "coll" -> c]], argPath);
		"DKConcatCorpus: wrote %".format(argPath).postln;
	}

	free {
		[dataSet, lookupSet, tree, queryBuffer, buffer].do { |x| x !? { x.free } };
		dataSet = lookupSet = tree = queryBuffer = buffer = nil;
		isReady = false;
	}
}


// dk.concatsynth~ (= dk.concatanalysis~ + dk.concatmatch + dk.concatplayer~)
DKConcatSynth {
	var <server, <corpus, <in, <>out, <synth, <recBuffer, <buffers, <resultBuffer, <isRunning = false;
	var <neighbours, <params, <>action, oscFunc, uid;

	*new { |server, corpus, in, out = 0, neighbours = 3, action, autoStart = true|
		^super.new.init(server, corpus, in, out, neighbours, action, autoStart)
	}

	init { |argServer, argCorpus, argIn, argOut, argK, argAction, autoStart|
		server = argServer ? Server.default; corpus = argCorpus; in = argIn; out = argOut;
		neighbours = argK; action = argAction; uid = UniqueID.next;
		params = (rate: 100, random: 0, size: 100, speed: 100, width: 50, loudnessComp: 50, pitchComp: 0,
			radius: 15, active: 1, threshold: -70, amp: 1);
		if(autoStart) { this.start };
	}

	makeDef {
		var mult = DataKnot.srMultiplier(server.sampleRate);
		var nF = 2048 * mult, fft = (spectral: [1024, 256, 1024] * mult, pitch: [1024, 256, 1024] * mult);
		var tree = corpus.tree, lookup = corpus.lookupSet, k = neighbours, buf = corpus.buffer;
		var mean = corpus.mean, std = corpus.std, w = corpus.weights;
		^SynthDef("dk_concat_%_%".format(uid, k).asSymbol, { |in = 0, out = 0, rec, queryBuf, resultBuf,
			rate = 100, random = 0, size = 100, speed = 100, width = 50, loudnessComp = 50, pitchComp = 0,
			radius = 15, active = 1, threshold = -70, amp = 1|
			var bufs = Dictionary.new, sig = InFeedback.ar(in);
			var period = nF * 100 / rate.max(1) / SampleRate.ir;
			var clock = TDuty.ar(Dwhite(1 - (0.33 * random.clip(0, 1)), 1 + (0.33 * random.clip(0, 1))) * period) * (active > 0);
			var startK, goK, vals, done, q, writes, numFound, cand, pick, off, gLoud, gPitch, play, gain, r, dur, sr;
			DKDescriptors.bufferKeys.do { |key| bufs[key] = NamedControl.kr(key, 0) };
			if(DKDescriptors.useFrameAnalysis) {
				// concat analysis: 2048 samples, fft 1024 256 1024 (relative to 44.1k)
				#vals, done = DKFrameAnalysis.kr(sig, clock, nF, 0, 1, fft[\spectral], fft[\pitch], 2);
				vals = DKDescriptors.postFrame(vals);
			} {
				#startK, goK = DKAnalyzer.buildRecorder(sig, clock, rec, nF, true);
				#vals, done = DKDescriptors.buildChain(rec, startK, nF, goK, bufs, fft);
			};
			q = 8.collect { |i| (vals[i] - mean[i]) / std[i] * w[i] };
			writes = q.collect { |v, i| BufWr.kr(v, queryBuf, i, 0) };
			numFound = tree.kr(done + writes.collect { |x| x.abs.min(0) }.sum, queryBuf, resultBuf, k, radius, lookup);
			cand = k.collect { |j| BufRd.kr(1, resultBuf, (j * 3) + [0, 1, 2] + numFound.min(0), 0, 1) };
			play = done * (numFound > 0) * (vals[0] > threshold);
			pick = TIRand.kr(0, (numFound - 1).max(0), play);
			off = Select.kr(pick, cand.collect(_[0]));
			gLoud = Select.kr(pick, cand.collect(_[1]));
			gPitch = Select.kr(pick, cand.collect(_[2]));
			gain = ((vals[0] - gLoud) * loudnessComp * 0.01).clip(-36, 24).dbamp;
			r = speed * 0.01 * ((vals[6] - gPitch) * pitchComp * 0.01).clip(-24, 24).midiratio;
			sr = BufSampleRate.kr(buf);
			dur = period * size * 0.01 * 1.5;
			SendReply.kr(play, '/dk/concat', [off, pick] ++ vals, NamedControl.kr(\replyID, 0));
			Out.ar(out, TGrains.ar(2, T2A.ar(play), buf, r, (off / 44100) + (dur * 0.5), dur,
				TRand.kr(-1, 1, play) * width * 0.01, gain * amp, 4));
		})
	}

	start {
		if(isRunning) { ^this };
		isRunning = true;
		forkIfNeeded {
			var def;
			while { corpus.isReady.not or: { corpus.buffer.isNil } } { 0.05.wait };
			in = in ?? { server.options.numOutputBusChannels };
			recBuffer = Buffer.alloc(server, (server.sampleRate * 5).asInteger * 2, 1);
			buffers = DKDescriptors.allocBuffers(server);
			resultBuffer = Buffer.alloc(server, neighbours * 3, 1);
			def = this.makeDef;
			def.add;
			server.sync;
			oscFunc = OSCFunc({ |m| if(m[2] == uid) { action.value(m[3].asInteger, m[5..], this) } }, '/dk/concat', server.addr);
			synth = Synth(def.name, [in: in.asBus.index, out: out, rec: recBuffer, queryBuf: corpus.queryBuffer,
				resultBuf: resultBuffer, replyID: uid] ++ params.asKeyValuePairs ++ buffers.asKeyValuePairs.collect(_.asUGenInput),
				server.defaultGroup, \addToTail);
		}
	}

	// rate, random, size, speed, width, loudnessComp, pitchComp, radius, active, threshold, amp
	set { |...args| args.pairsDo { |k, v| params[k] = v }; synth !? { synth.set(*args) } }

	free {
		isRunning = false;
		oscFunc !? { oscFunc.free };
		synth !? { synth.free };
		[recBuffer, resultBuffer].do { |b| b !? { b.free } };
		buffers !? { buffers.do(_.free) };
		synth = recBuffer = resultBuffer = buffers = nil;
	}
}


// dk.gridmatch / dk.controllermatch: the corpus is mapped to 2D (UMAP + FluidGrid) or 1D (UMAP), then entries
// are matched with x/y (0..1) or a single value (0..1) from a controller or the GUI
DKMapMatch {
	var <corpus, <dims, <positions, <ids, <>roundRobin = true, last, <isReady = false;
	var <>oversample = 1, <>extent = 0, <>axis = 0, <>numNeighbours = 10, <>minDist = 0.5, <>iterations = 150, <>learnRate = 0.2;

	*new { |corpus, dims = 2, action, timescale = \short|
		^super.new.init(corpus, dims, action, timescale)
	}

	init { |argCorpus, argDims, action, ts|
		corpus = argCorpus; dims = argDims;
		this.fit(action, ts);
	}

	fit { |action, timescale = \short|
		forkIfNeeded {
			var server = corpus.server, cond = CondVar(), done = false;
			var src = FluidDataSet(server), low = FluidDataSet(server), grid = FluidDataSet(server), norm = FluidDataSet(server);
			var pts = Dictionary.new, raw, stats, result;
			isReady = false;
			while { corpus.isReady.not } { 0.05.wait };
			raw = corpus.activeIds.collect { |id| corpus.descriptorsFor(id, timescale) };
			stats = DKCorpus.robustStats(raw);
			corpus.activeIds.do { |id, i| pts[id] = (raw[i] - stats[0]) / stats[1].collect { |r| r.abs.max(1e-9) } };
			server.sync;
			src.load(DKJSON.datasetDict(pts), { done = true; cond.signalOne }); cond.wait { done };
			done = false;
			FluidUMAP(server, dims, numNeighbours.min(pts.size - 1).max(2), minDist, iterations, learnRate)
				.fitTransform(src, low, { done = true; cond.signalOne });
			cond.wait { done };
			if(dims == 2) {
				done = false;
				FluidGrid(server, oversample, extent, axis).fitTransform(low, grid, { done = true; cond.signalOne });
				cond.wait { done };
			} { grid = low };
			done = false;
			FluidNormalize(server).fitTransform(grid, norm, { done = true; cond.signalOne });
			cond.wait { done };
			done = false;
			norm.dump { |d| result = d; done = true; cond.signalOne };
			cond.wait { done };
			ids = List.new; positions = List.new;
			result["data"].keysValuesDo { |k, v| ids.add(k.asInteger); positions.add(v.asArray.asFloat) };
			[src, low, grid, norm].asSet.do(_.free);
			isReady = true;
			action.value(this);
		}
	}

	// nearest entries to a position (x for 1D, [x, y] for 2D, 0..1). returns the ids, nearest first
	match { |pos, count = 1|
		var p = pos.asArray.asFloat, order, res;
		isReady.not.if { ^nil };
		order = positions.collect { |q| (q - p).squared.sum }.order;
		res = order.keep(count + 1).collect { |i| ids[i] };
		if(roundRobin and: { res[0] == last } and: { res.size > 1 }) { res = res.drop(1) } { res = res.keep(count) };
		last = res[0];
		^res.keep(count)
	}

	positionOf { |id| ^positions[ids.indexOf(id.asInteger)] }
}

DKGridMatch : DKMapMatch {
	*new { |corpus, action, timescale = \short| ^super.new(corpus, 2, action, timescale) }
	match { |x, y, count = 1| ^super.match([x, y], count) }
}

DKControllerMatch : DKMapMatch {
	*new { |corpus, action, timescale = \short| ^super.new(corpus, 1, action, timescale) }
}
