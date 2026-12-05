/*
DKSinusoidPlayer (dk.sinusoidplayer~) and DKResonatorsCreate (dk.resonatorscreate~)
*/

// Oscillator bank that plays frequency/gain pairs (e.g. from DKSines) as enveloped sines.
// Every pair gets a randomized envelope (duration, slope, shape), brightness (soft saturation),
// alternate left/right channels with a stereo width control.
DKSinusoidPlayer {
	var <server, <>out, <>target;
	var <>duration = 1500, <>voices = 13, <>slope = 50, <>shape = 50, <>transpose = 0, <>brightness = 0, <>width = 50, <>gain = 100, <>maxVoices = 1024;
	var <playing, <group;

	*new { |server, out = 0, target, duration = 1500, voices = 13, slope = 50, shape = 50, transpose = 0, brightness = 0, width = 50, gain = 100|
		^super.newCopyArgs(server ? Server.default, out, target).init(duration, voices, slope, shape, transpose, brightness, width, gain)
	}

	init { |...args|
		#duration, voices, slope, shape, transpose, brightness, width, gain = args;
		playing = List.new;
		this.class.addDef;
	}

	*addDef {
		SynthDef(\dk_sinusoid, { |out = 0, freq = 440, amp = 0.1, attack = 0.1, decay = 1, curve = 0, drive = 0.000001, comp = 1, left = 1, width = 0.5|
			var env = EnvGen.ar(Env([0, 1, 0], [attack, decay], curve * 4), doneAction: 2);
			var x = SinOsc.ar(freq) * env * amp * drive;
			// arctan approximation used by dk.sinusoidplayer~
			var o = 8 * x;
			var q = (o + o) / pi;
			var sig = o / (3 + (25 + (q * q)).sqrt) * comp;
			Out.ar(out, DKSynthUtil.widthPan(sig * left, sig * (1 - left), width));
		}).add;
	}

	// brightness (0-100) -> [drive, compensation]
	brightnessParams {
		var b = brightness * 0.01;
		var v1 = (b * b * 4.471026) + 0.001;
		var d = v1 * v1;
		var f = if(b == 1) { b } { 1 - (2 ** (-10 * b)) };
		^[d, (1 / atan(d)) * (1 - (f * 0.205672))]
	}

	// play a list of frequency/gain pairs: [f1, g1, f2, g2, ...]
	play { |pairs|
		var bp = this.brightnessParams;
		var ratio = transpose.midiratio;
		var slopeS = slope.linlin(0, 100, 0.02, 0.98);
		var shapeS = shape.linlin(0, 100, 0.25, 0.75);
		var n = voices.asInteger.max(1);
		pairs = pairs.asArray.clump(2).select { |p| p.size == 2 and: { p[0] > 0 } and: { p[1] > 0 } }.keep(n);
		pairs.do { |p, i|
			var dur = rrand(duration / 3, duration) * 0.001;
			var sl = rrand(slopeS / 3, slopeS);
			var attack = dur * ((sl * 0.95) + 0.05);
			var curve = rrand(shapeS - 0.15, shapeS + 0.15) * 2 - 1;
			var syn = Synth(\dk_sinusoid, [
				out: out, freq: p[0] * ratio, amp: p[1] * gain * 0.04 / n.sqrt,
				attack: attack, decay: (dur - attack).max(0.001), curve: curve,
				drive: bp[0], comp: bp[1], left: (i % 2 == 0).binaryValue, width: width * 0.01
			], target ? server.defaultGroup, \addToHead);
			syn.onFree { playing.remove(syn) };
			playing.add(syn);
		};
		while { playing.size > maxVoices } { playing.removeAt(0).free };
	}

	stop { playing.copy.do(_.free); playing.clear }
}


// Analyze a sound for sinusoidal components and their decay, making a model for DKResonators
// (frequency, gain, decay rate triplets in the CNMAT resonators~ format), like dk.resonatorscreate~
DKResonatorsCreate {
	var <server, <triplets, <timeCentroid, <info;

	*analyze { |server, source, action, numPeaks = 32, normalize = true, timeCentroid = true|
		^super.new.init(server).analyze(source, action, numPeaks, normalize, timeCentroid)
	}

	init { |argServer| server = argServer ? Server.default }

	analyze { |source, action, numPeaks = 32, normalize = true, useCentroid = true|
		forkIfNeeded {
			var cond = CondVar(), done = false;
			var go = { |f| done = false; f.value({ done = true; cond.signalOne }); cond.wait { done } };
			var get = { |b| var r; done = false; b.loadToFloatArray(action: { |a| r = a; done = true; cond.signalOne }); cond.wait { done }; r };
			var buf, mono, loud = Buffer(server), freqs = Buffer(server), mags = Buffer(server), w = Buffer(server);
			var fStats = Buffer(server), mStats = Buffer(server);
			var mult, win, hop, nF = -1, l, e, fr, mg, gains, derivs, path;
			if(source.isString) {
				path = source.standardizePath;
				buf = Buffer.read(server, path); server.sync;
			} { buf = source };
			mult = DataKnot.srMultiplier(buf.sampleRate);
			win = 4096 * mult; hop = 1024 * mult;
			mono = Buffer(server);
			if(buf.numChannels > 1) {
				go.({ |a| FluidBufCompose.processBlocking(server, buf, numChans: 1, gain: 0.5, destination: mono, action: a) });
				go.({ |a| FluidBufCompose.processBlocking(server, buf, startChan: 1, numChans: 1, gain: 0.5, destination: mono, destGain: 1, action: a) });
			} {
				go.({ |a| FluidBufCompose.processBlocking(server, buf, numChans: 1, destination: mono, action: a) });
			};
			// time centroid (energy weighted), to focus on the start of the sound
			go.({ |a| FluidBufLoudness.processBlocking(server, mono, features: loud, select: [\loudness], kWeighting: 0, truePeak: 1,
				windowSize: win, hopSize: hop, padding: 1, action: a) });
			l = get.(loud);
			e = l.collect { |db| db.dbamp.squared };
			timeCentroid = (e.collect { |v, i| v * i }.sum / e.sum.max(1e-12)) * hop;
			if(useCentroid) { nF = timeCentroid.round.asInteger.max(win) };
			go.({ |a| FluidBufSineFeature.processBlocking(server, mono, 0, nF, 0, 1, freqs, mags, numPeaks: numPeaks, order: 1,
				windowSize: win, hopSize: hop, fftSize: win, padding: 0, action: a) });
			go.({ |a| FluidBufLoudness.processBlocking(server, mono, 0, nF, 0, 1, loud, select: [\loudness], truePeak: 1,
				windowSize: win, hopSize: hop, padding: 0, action: a) });
			go.({ |a| FluidBufScale.processBlocking(server, loud, destination: w, inputLow: -100, inputHigh: 0, clipping: 3, action: a) });
			go.({ |a| FluidBufStats.processBlocking(server, freqs, stats: fStats, select: [\mean], weights: w, action: a) });
			go.({ |a| FluidBufStats.processBlocking(server, mags, stats: mStats, select: [\mean], numDerivs: 1, action: a) });
			fr = get.(fStats);
			mg = get.(mStats);   // frame 0: means (numPeaks values), frame 1: derivative means
			gains = mg.keep(numPeaks);
			derivs = mg.drop(numPeaks);
			if(normalize) {
				var db = gains.collect { |g| g.max(1e-9).ampdb };
				var mx = db.maxItem;
				gains = db.collect { |d| (d - mx).dbamp };
			};
			triplets = numPeaks.collect { |i| [fr[i], gains[i], derivs[i] ? 0] }.flatten;
			info = (filename: path !? { PathName(path).fileName } ? "buffer", duration: buf.duration * 1000,
				timeCentroid: timeCentroid / buf.sampleRate * 1000, numPeaks: numPeaks, normalize: normalize, centroid: useCentroid);
			[loud, freqs, mags, w, fStats, mStats, mono].do(_.free);
			if(source.isString) { buf.free };
			action.value(this);
		}
	}

	// a Buffer for DKResonators
	asBuffer { |action| ^DKResonatorModel.fromTriplets(server, triplets, action) }

	// "Resonator Model Analysis" .json, as written by dk.resonatorscreate~
	write { |path|
		var dict = Dictionary[
			"meta" -> Dictionary[
				"header" -> "Resonator Model Analysis",
				"date_analyzed" -> DataKnot.timeStamp,
				"filename" -> info[\filename],
				"duration" -> info[\duration],
				"time_centroid" -> info[\timeCentroid]
			],
			"settings" -> Dictionary[
				"numpeaks" -> info[\numPeaks],
				"normalize" -> info[\normalize].binaryValue,
				"centroid_analysis" -> info[\centroid].binaryValue
			],
			"model" -> triplets
		];
		path = path.standardizePath;
		if(path.endsWith(".json").not) { path = path ++ ".json" };
		DKJSON.write(dict, path);
		^path
	}
}
