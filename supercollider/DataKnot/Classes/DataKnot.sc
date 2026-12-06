/*
Data Knot for SuperCollider
A port of Rodrigo Constanzo's Data Knot (https://github.com/rconstanzo/data-knot)
built on top of the FluCoMa toolkit for SuperCollider (https://flucoma.org).

This file holds shared constants and helpers used by all the DK* classes.
*/

DataKnot {
	classvar <version = "0.1.0";

	// the 8 descriptors computed by DKDescriptors / dk.descriptors~, in this order
	classvar <descriptorNames;

	// MIDI value Data Knot uses to replace "no pitch" (= 40 Hz)
	classvar <pitchFloor = 27.487;
	classvar correctionBuffers, warnedPlugins = false;

	// per-sample-rate coefficients of the input filters used by dk.onset~ (copied from the Max patches)
	// contact mic / drum trigger: high shelf boost + high pass, two biquads (Max cascade~ format)
	classvar <contactMicCoeffs;
	// Sensory Percussion sensor: 5k bump, one biquad (Max biquad~ format)
	classvar <sensorCoeffs;

	classvar <>maxPackagePath;

	*initClass {
		descriptorNames = #[
			\loudness, \loudness_derivative,
			\centroid, \centroid_derivative,
			\flatness, \flatness_derivative,
			\pitch, \pitch_confidence
		];

		contactMicCoeffs = [
			32000 -> #[2.530817, -3.845616, 1.494601, -1.221938, 0.40174, 0.967213, -1.934426, 0.967213, -1.93368, 0.935172],
			44100 -> #[2.642154, -4.344898, 1.807223, -1.413473, 0.517952, 0.976068, -1.952135, 0.976068, -1.951739, 0.952532],
			48000 -> #[2.667564, -4.46, 1.882493, -1.456578, 0.546739, 0.977984, -1.955968, 0.977984, -1.955633, 0.956303],
			88200 -> #[2.808021, -5.102558, 2.324628, -1.690822, 0.720913, 0.987939, -1.975878, 0.987939, -1.975778, 0.975978],
			96000 -> #[2.822565, -5.16978, 2.372923, -1.71469, 0.740399, 0.988912, -1.977824, 0.988912, -1.977739, 0.977909],
			176400 -> #[2.9, -5.53152, 2.639266, -1.841135, 0.849251, 0.993946, -1.987891, 0.993946, -1.987866, 0.987916],
			192000 -> #[2.908183, -5.568041, 2.666753, -1.853716, 0.86061, 0.994436, -1.988871, 0.994436, -1.98885, 0.988893]
		];

		sensorCoeffs = [
			32000 -> #[1.317866, -1.040502, 0.554987, -1.040502, 0.872853],
			44100 -> #[1.253326, -1.43693, 0.645343, -1.43693, 0.89867],
			48000 -> #[1.236758, -1.511574, 0.668539, -1.511574, 0.905297],
			64000 -> #[1.185314, -1.698469, 0.74056, -1.698469, 0.925874],
			88200 -> #[1.138417, -1.822573, 0.806216, -1.822573, 0.944633],
			96000 -> #[1.127871, -1.845426, 0.82098, -1.845426, 0.948852],
			128000 -> #[1.097267, -1.902322, 0.863827, -1.902322, 0.961093],
			176400 -> #[1.071292, -1.9403, 0.900191, -1.9403, 0.971483],
			192000 -> #[1.065629, -1.947386, 0.90812, -1.947386, 0.973748]
		];
	}

	// Data Knot keeps analysis windows the same length in time regardless of the sample rate
	// (all sizes are "relative to 44.1k"): 32k/44.1k/48k -> 1, 64k-96k -> 2, 128k-192k -> 4, above -> 8
	*srMultiplier { |sampleRate|
		sampleRate = sampleRate ? Server.default.sampleRate ? 44100;
		^case
		{ sampleRate < 60000 } { 1 }
		{ sampleRate < 120000 } { 2 }
		{ sampleRate < 250000 } { 4 }
		{ 8 }
	}

	// the same, as a UGen (for use inside SynthDefs)
	*srMultiplierIr {
		var sr = SampleRate.ir;
		^1 + (sr >= 60000) + ((sr >= 120000) * 2) + ((sr >= 250000) * 4)
	}

	// dk.onset~ "sensitivity" macro (0-100 %) -> [onThreshold, offThreshold] in dB
	// works with numbers and with UGens
	*sensitivityToThresholds { |sensitivity = 50|
		var lowOn, lowOff, highOn, highOff, isHigh;
		sensitivity = sensitivity.clip(0, 100);
		lowOn = sensitivity.linlin(0, 50, 34, 19);
		lowOff = sensitivity.linlin(0, 50, 4, 8);
		highOn = sensitivity.linlin(50, 100, 19, 15);
		highOff = sensitivity.linlin(50, 100, 8, 10);
		if(sensitivity.isNumber) {
			^if(sensitivity <= 50) { [lowOn, lowOff] } { [highOn, highOff] }
		};
		isHigh = sensitivity > 50;
		^[Select.kr(isHigh, [lowOn, highOn]), Select.kr(isHigh, [lowOff, highOff])]
	}

	// folder of this quark
	*quarkPath {
		var file = this.filenameSymbol.asString;
		// follow symlinks (e.g. when the quark folder is linked into Extensions)
		file = try { File.realpath(file) } ? file;
		^PathName(file).pathOnly.dirname
	}

	// root of the Data Knot (Max) package. Used to resolve corpora saved with an "EXAMPLE/" path.
	// By default this assumes the quark lives in <data-knot>/supercollider/DataKnot
	*packagePath {
		^maxPackagePath ?? { this.quarkPath.dirname.dirname }
	}

	*mediaPath { ^this.packagePath +/+ "media" }
	*corporaPath { ^this.mediaPath +/+ "Corpora" }
	*miscPath { ^this.packagePath +/+ "misc" }

	*resolvePath { |path|
		path = path.asString.standardizePath;
		if(path.beginsWith("EXAMPLE/")) {
			path = this.packagePath +/+ path.copyToEnd(8);
		};
		^path
	}

	*soundFileExtensions { ^#["wav", "wave", "aif", "aiff", "aifc", "flac", "ogg", "caf", "w64"] }

	*soundFilesIn { |folder|
		var files = PathName(folder.standardizePath).files.select { |p|
			this.soundFileExtensions.includesEqual(p.extension.toLower)
		};
		// Max iterates folders alphabetically (ignoring case): keep the same order so corpus ids match
		^files.sort { |a, b|
			var c = a.fileName.compare(b.fileName, true);
			if(c == 0) { a.fileName < b.fileName } { c < 0 }
		}.collect(_.fullPath)
	}

	// can the server load the plugins of the quark? scsynth only looks in the Extensions folders (and in
	// ServerOptions:ugenPluginsPath), not in the paths added by Quarks.install
	*pluginsVisible { |server|
		var plugins = this.prRealPath(this.quarkPath +/+ "Plugins");
		var dirs = (server ? Server.default).options.ugenPluginsPath ??
			{ [Platform.userExtensionDir, Platform.systemExtensionDir, Platform.resourceDir +/+ "plugins"] };
		plugins.isNil.if { ^false };
		^dirs.asArray.any { |d|
			var r = this.prRealPath(d.standardizePath);
			r.notNil and: {
				plugins.beginsWith(r.withTrailingSlash) or: {
					// a link to the quark (or to its Plugins folder) inside the folder
					(d.standardizePath +/+ "*").pathMatch.any { |e|
						var re = this.prRealPath(e.withoutTrailingSlash);
						re.notNil and: { re == plugins or: { plugins.beginsWith(re.withTrailingSlash) } }
					}
				}
			}
		}
	}

	*prRealPath { |p| ^if(File.exists(p)) { File.realpath(p).withoutTrailingSlash } }

	*warnPluginsPath {
		warnedPlugins.not.if {
			warnedPlugins = true;
			("DataKnot: the server can't load the plugins in %. Link them into your Extensions folder and reboot the server:\n"
				++ "  ln -s \"%\" \"%\"\n(until then the analysis uses the FluidBuf* chain, with more latency)")
			.format(this.quarkPath +/+ "Plugins", this.quarkPath +/+ "Plugins", Platform.userExtensionDir +/+ "DataKnotPlugins").warn;
		}
	}

	// impulse response that corrects the sound of a Sensory Percussion sensor (input mode 6), one per server
	*correctionBuffer { |server|
		server = server ? Server.default;
		correctionBuffers = correctionBuffers ? IdentityDictionary.new;
		^correctionBuffers[server] ?? {
			correctionBuffers[server] = Buffer.readChannel(server,
				this.mediaPath +/+ "Impulse Responses/correctionSensoryPercussion.wav", channels: [0]);
			ServerQuit.add({ correctionBuffers.removeAt(server) }, server);
			correctionBuffers[server]
		}
	}

	*timeStamp {
		var d = Date.localtime;
		^"%-%-% / %:%:%".format(
			d.year, d.month.asString.padLeft(2, "0"), d.day.asString.padLeft(2, "0"),
			d.hour.asString.padLeft(2, "0"), d.minute.asString.padLeft(2, "0"), d.second.asString.padLeft(2, "0")
		)
	}

	// hidden layer sizes Data Knot uses: 5 layers interpolated between input and output dimensions
	*hiddenLayersFor { |inDims, outDims, numLayers = 5|
		^(1..numLayers).collect { |i|
			(inDims + ((outDims - inDims) * i / (numLayers + 1))).round.asInteger.max(2)
		}
	}
}


// Minimal JSON helpers.
// sclang's parseJSONFile returns every number as a String, these helpers convert back and forth.
DKJSON {
	classvar <>chunkSize = 200000;

	*read { |path|
		var text;
		path = path.standardizePath;
		File.exists(path).not.if { Error("DKJSON: file not found: %".format(path)).throw };
		text = File.readAllString(path);
		if(text.size > 2 and: { text[0].ascii.bitAnd(255) == 239 }) { text = text.drop(3) }; // UTF-8 BOM
		// small files in one go; big ones in pieces: parsing a big .json in one call can crash sclang
		// (3.13), and many small parses are also faster
		^if(text.size < chunkSize) { this.prParse(text) } { DKJSONReader(text).read }
	}

	*prParse { |str|
		// on one line: newlines / tabs are never part of JSON strings, and some yaml-cpp versions are picky
		// about the indentation of multi line flow collections
		str = str.collect { |c| if(c.isSpace) { $  } { c } };
		// parseJSON is newer, JSON is valid YAML so parseYAML works on older versions
		^if(str.respondsTo(\parseJSON)) { str.parseJSON } { str.parseYAML }
	}

	// recursively convert numeric strings to Floats (keys stay strings)
	*numify { |obj|
		^case
		{ obj.isString } {
			if(obj.size > 0 and: { obj[0].isDecDigit or: { obj[0] == $- or: { obj[0] == $. } } }) {
				obj.asFloat
			} { obj }
		}
		{ obj.isKindOf(Dictionary) } {
			var d = Dictionary.new(obj.size);
			obj.keysValuesDo { |k, v| d.put(k.asString, this.numify(v)) };
			d
		}
		{ obj.isArray } { obj.collect { |x| this.numify(x) } }
		{ obj }
	}

	*write { |obj, path|
		path = path.standardizePath;
		File.use(path, "w", { |f| this.prWrite(obj, f) });
		^path
	}

	*stringify { |obj|
		var stream = CollStream.new(String.new);
		this.prWrite(obj, stream);
		^stream.collection
	}

	*prWrite { |obj, f|
		case
		{ obj.isNil } { f << "null" }
		{ obj === true } { f << "true" }
		{ obj === false } { f << "false" }
		{ obj.isKindOf(Integer) } { f << obj.asString }
		{ obj.isKindOf(Float) } {
			if(obj.isNaN or: { obj.abs == inf }) { f << "null" } {
				if(obj.frac == 0 and: { obj.abs < 1e15 }) {
					f << obj.asInteger.asString << ".0"
				} {
					f << obj.asString
				}
			}
		}
		{ obj.isString or: { obj.isKindOf(Symbol) } } { f << this.prQuote(obj.asString) }
		{ obj.isKindOf(Dictionary) } {
			var first = true;
			f << "{";
			obj.keysValuesDo { |k, v|
				first.not.if { f << ", " };
				first = false;
				f << this.prQuote(k.asString) << ": ";
				this.prWrite(v, f);
			};
			f << "}";
		}
		{ obj.isKindOf(SequenceableCollection) } {
			f << "[";
			obj.do { |v, i|
				(i > 0).if { f << ", " };
				this.prWrite(v, f);
			};
			f << "]";
		}
		{ f << this.prQuote(obj.asString) };
	}

	*prQuote { |str|
		var out = String.new(str.size + 2);
		out.add($");
		str.do { |c|
			case
			{ c == $" } { out.add($\\); out.add($") }
			{ c == $\\ } { out.add($\\); out.add($\\) }
			{ c == $\n } { out.add($\\); out.add($n) }
			{ c == $\r } { out.add($\\); out.add($r) }
			{ c == $\t } { out.add($\\); out.add($t) }
			{ out.add(c) };
		};
		out.add($");
		^out
	}

	// FluCoMa dataset dictionary {cols: n, data: {id: [..]}}
	*datasetDict { |dict|
		var d = Dictionary.new;
		var cols = 0;
		dict.keysValuesDo { |k, v| d.put(k.asString, v.asArray.collect(_.asFloat)); cols = v.size };
		^Dictionary["cols" -> cols, "data" -> d]
	}
}


// reads a big .json document piece by piece (objects bigger than DKJSON.chunkSize are split into groups of
// members that are parsed separately)
DKJSONReader {
	var text, curlyOpen, curlyClose, squareOpen, squareClose;

	*new { |text| ^super.newCopyArgs(text).init }

	init {
		var quotes, strStart, strEnd, inString;
		// string literals: brackets inside them don't count
		quotes = (text.findAll("\"") ? []).reject { |q|
			// escaped quote: odd number of backslashes before it
			var n = 0, i = q - 1;
			while { i >= 0 and: { text[i] == $\\ } } { n = n + 1; i = i - 1 };
			n.odd
		};
		strStart = quotes[0, 2 ..];
		strEnd = quotes[1, 3 ..];
		inString = { |pos|
			var i = this.prAfter(strStart, pos) - 1;
			i >= 0 and: { strEnd[i].notNil } and: { pos < strEnd[i] }
		};
		curlyOpen = (text.findAll("{") ? []).reject(inString);
		curlyClose = (text.findAll("}") ? []).reject(inString);
		squareOpen = (text.findAll("[") ? []).reject(inString);
		squareClose = (text.findAll("]") ? []).reject(inString);
	}

	read {
		var s = this.skipWS(0);
		^this.value(s, this.valueEnd(s))
	}

	// index of the first element > pos (binary search)
	prAfter { |arr, pos|
		var lo = 0, hi = arr.size;
		while { lo < hi } { var mid = (lo + hi) div: 2; if(arr[mid] > pos) { hi = mid } { lo = mid + 1 } };
		^lo
	}

	prMatch { |pos, opens, closes|
		var i = this.prAfter(opens, pos), j = this.prAfter(closes, pos), depth = 1;
		while { true } {
			if(i < opens.size and: { opens[i] < closes[j] }) { depth = depth + 1; i = i + 1 } {
				depth = depth - 1;
				if(depth == 0) { ^closes[j] };
				j = j + 1;
			}
		}
	}

	skipWS { |p| while { p < text.size and: { text[p].isSpace or: { text[p] == $, } } } { p = p + 1 }; ^p }

	stringEnd { |p|
		var q = p;
		while { q = text.find("\"", offset: q + 1); q.notNil and: { text[q - 1] == $\\ } } {};
		^q
	}

	valueEnd { |p|
		^switch(text[p],
			${, { this.prMatch(p, curlyOpen, curlyClose) },
			$[, { this.prMatch(p, squareOpen, squareClose) },
			$", { this.stringEnd(p) },
			{
				var q = p;
				while { q < text.size and: { ",}]".includes(text[q]).not } } { q = q + 1 };
				q - 1
			}
		)
	}

	value { |s, e|
		var d, members, chunk, flush;
		if((e - s) < DKJSON.chunkSize or: { text[s] != ${ }) {
			^switch(text[s],
				${, { DKJSON.prParse(text.copyRange(s, e)) },
				$[, { DKJSON.prParse(text.copyRange(s, e)) },
				$", { text.copyRange(s + 1, e - 1) },
				{ DKJSON.prParse("[" ++ text.copyRange(s, e) ++ "]")[0] }
			)
		};
		// big object: parse its members in groups
		d = Dictionary.new;
		members = this.members(s, e);
		chunk = List.new;
		flush = {
			if(chunk.notEmpty) {
				var parsed = try { DKJSON.prParse("{" ++ text.copyRange(chunk.first[0], chunk.last[3]) ++ "}") };
				if(parsed.isNil) {
					// one member at a time, to report where the problem is
					chunk.do { |m|
						d[m[1]] = try { this.value(m[2], m[3]) } { |e|
							Error("DKJSON: can't parse \"%\" (characters % - %): %".format(m[1], m[2], m[3], e.errorString)).throw
						}
					}
				} { parsed.keysValuesDo { |k, v| d[k] = v } };
				chunk = List.new;
			}
		};
		members.do { |m|
			// m: [keyStart, key, valueStart, valueEnd]
			if((m[3] - m[2]) >= DKJSON.chunkSize) {
				flush.value;
				d[m[1]] = this.value(m[2], m[3]);
			} {
				if(chunk.notEmpty and: { (m[3] - chunk.first[0]) >= DKJSON.chunkSize }) { flush.value };
				chunk.add(m);
			}
		};
		flush.value;
		^d
	}

	members { |s, e|
		var out = List.new, p = s + 1;
		while { p = this.skipWS(p); p < e and: { text[p] != $} } } {
			var keyStart = p, keyEnd = this.stringEnd(p), key = text.copyRange(p + 1, keyEnd - 1);
			var colon = text.find(":", offset: keyEnd), vs = colon + 1, ve;
			while { text[vs].isSpace } { vs = vs + 1 };
			ve = this.valueEnd(vs);
			out.add([keyStart, key, vs, ve]);
			p = ve + 1;
		};
		^out
	}
}
