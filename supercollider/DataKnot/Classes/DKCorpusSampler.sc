/*
DKCorpusSampler
Port of dk.corpussampler~ (dk.descriptors~ + dk.corpusmatch + dk.corpusplayer~ in one).

Everything happens inside one synth on the server:
onset detection -> descriptor analysis (256 samples) -> scaling -> FluidKDTree query
-> pick a sample (with optional round robin) -> polyphonic playback with loudness compensation.
The language is only notified afterwards (action), it is not in the audio path.
*/

DKCorpusSampler {
	var <server, <corpus, <in, <in2, <out, <>action;
	var <params;
	var <numNeighbours, <numVoices, <target, <addAction;
	var <synth, <recBuffer, <buffers, <resultBuffer, <queryBuffer, <trigBus, <uid, oscFunc;
	var <isRunning = false, <lastMatch, <lastValues, <numDims, melTableBuffer, <inputFilter;

	*new { |server, corpus, in, out = 0, action, sensitivity = 50, floor = -70, lockout = 30, inputMode = 0, in2,
		numNeighbours = 5, roundRobin = 1, loudnessComp = 50, amp = 1, rate = 1, numVoices = 8,
		target, addAction = \addToTail, autoStart = true|
		^super.new.init(server, corpus, in, out, action, in2, numNeighbours, numVoices, target, addAction,
			(sensitivity: sensitivity, floor: floor, lockout: lockout, inputMode: inputMode,
				roundRobin: roundRobin, loudnessComp: loudnessComp, amp: amp, rate: rate, active: 1, spectralComp: 0),
			autoStart)
	}

	init { |argServer, argCorpus, argIn, argOut, argAction, argIn2, argK, argVoices, argTarget, argAddAction, argParams, autoStart|
		server = argServer ? Server.default;
		corpus = argCorpus;
		in = argIn;
		in2 = argIn2;
		out = argOut;
		action = argAction;
		numNeighbours = argK.max(1);
		numVoices = argVoices.max(1);
		target = argTarget;
		addAction = argAddAction;
		params = argParams;
		uid = UniqueID.next;
		if(autoStart) { this.start };
	}

	inputMode { ^params[\inputMode] }

	// only play for onsets that pass a DKFilter (or a query string like "loudness > -40 and centroid < 80")
	inputFilter_ { |f|
		inputFilter = if(f.isString or: { f.isKindOf(Symbol) }) { DKFilter(f.asString) } { f };
		if(isRunning) { forkIfNeeded { this.prStartSynth } }
	}

	defName { ^"dk_corpussampler_%_%_%_%_%%%%%".format(corpus.tree.id, numDims, numNeighbours, numVoices, DKDescriptors.useFrameAnalysis.binaryValue, if(this.inputMode == 6) { "_c" } { "" }, if(corpus.isPredicted) { "_p" ++ UniqueID.next } { "" }, if(params[\spectralComp] != 0) { "_s" } { "" }, inputFilter !? { "_f" ++ UniqueID.next } ? "").asSymbol }

	// table of the 40 mel bands of every entry (indexed by id), for spectral compensation
	prMelTable {
		var maxId = corpus.ids.collect(_.asInteger).maxItem;
		var t = Array.fill((maxId + 1) * 40, 0);
		corpus.ids.do { |id| corpus.coll[id] !? { |c| c[0..39].do { |v, b| t[id.asInteger * 40 + b] = v } } };
		^t
	}

	makeDef {
		var nF = 256 * DataKnot.srMultiplier(server.sampleRate);
		var fft = DKDescriptors.fftSettings(256, DataKnot.srMultiplier(server.sampleRate));
		var tree = corpus.tree, lookup = corpus.lookupSet;
		var k = numNeighbours, nv = numVoices, cols = 5, n = corpus.selection.size;
		var predicted = corpus.isPredicted, setup = corpus.setup, pw = corpus.predictedWeight, mr = corpus.matchRange;
		var csel = corpus.selection, cw = corpus.weights;
		// (a stereo buffer for the voices before their first note: PlayBuf would use buffer 0 otherwise)
		var silentBuf = corpus.buffers !? { corpus.buffers.first.bufnum } ? 0;
		var useSpectral = params[\spectralComp] != 0 and: { DKDescriptors.useFrameAnalysis } and: {
			// the per voice EQs need many wire buffers
			(server.options.numWireBufs >= 512).or {
				"DKCorpusSampler: spectral compensation needs s.options.numWireBufs = 512 (or more, set before booting)".warn; false
			}
		};

		^SynthDef(this.defName, { |in = 0, in2 = 0, out = 0, trigOut, rec, queryBuf, resultBuf,
			sensitivity = 50, floor = -70, lockout = 30, inputMode = 0, active = 1,
			numNeighbours = 1, roundRobin = 1, loudnessComp = 50, amp = 1, rate = 1, replyID = 0|

			var bufs = Dictionary.new;
			var sel = NamedControl.kr(\sel, (0..n - 1));
			var median = NamedControl.kr(\median, 0 ! n);
			var range = NamedControl.kr(\range, 1 ! n);
			var weights = NamedControl.kr(\weights, 1 ! n);
			var recSig, trig, gate, startK, goK, vals, done, query, writes, queryTrig, numFound, dep;
			var cand, lastId, useAlt, altIdx, chosen, id, bufnum, sampleLoud, playTrig, gain, count, voices;
			var inMel, sampleId, specGains, melTable = NamedControl.kr(\melTable, -1), spectralComp = NamedControl.kr(\spectralComp, 0);

			DKDescriptors.bufferKeys.do { |key| bufs[key] = NamedControl.kr(key, 0) };

			#recSig, trig, gate = DKAnalyzer.buildFront(InFeedback.ar(in), InFeedback.ar(in2),
				inputMode, sensitivity, floor, lockout, active,
				correction: if(this.inputMode == 6) { NamedControl.kr(\correctionBuf, -1) });
			if(DKDescriptors.useFrameAnalysis) {
				#vals, done = DKDescriptors.buildFrame(recSig, trig, nF, 256, DataKnot.srMultiplier(server.sampleRate));
			} {
				#startK, goK = DKAnalyzer.buildRecorder(recSig, trig, rec, nF);
				#vals, done = DKDescriptors.buildChain(rec, startK, nF, goK, bufs, fft);
			};

			// scale the input the same way the corpus is scaled
			query = n.collect { |i| (Select.kr(sel[i], vals) - median[i]) / range[i] * weights[i] };
			if(predicted) {
				// the 4410 sample descriptors predicted by the setup's neural network, in the same control block
				var pred, ptrig;
				#pred, ptrig = setup.kr(done, vals, pw, mr);
				query = query ++ csel.collect { |c, i| pred[c] * cw[i] };
			};
			writes = query.collect { |v, i| BufWr.kr(v, queryBuf, i, 0) };
			// (the .abs.min(0) terms are always 0, they only make sure the buffer is written first)
			queryTrig = done + writes.collect { |w| w.abs.min(0) }.sum;
			numFound = tree.kr(queryTrig, queryBuf, resultBuf, numNeighbours, nil, lookup);
			dep = numFound.min(0);

			// k candidates: [id, bufnum, loudness]
			cand = k.collect { |j| BufRd.kr(1, resultBuf, (j * cols) + [0, 1, 2] + dep, 0, 1) };
			playTrig = done * (numFound > 0);
			// only play when the input passes the filter (dk.corpussampler~ inputfilter)
			inputFilter !? { playTrig = playTrig * inputFilter.kr(vals) };

			// round robin: never play the same entry twice in a row (if there is a choice)
			lastId = LocalIn.kr(1, -1);
			useAlt = (roundRobin > 0) * (cand[0][0] |==| lastId) * (numFound > 1);
			altIdx = TIRand.kr(1, (numFound - 1).max(1), playTrig);
			chosen = Select.kr(useAlt, [0, altIdx]);
			id = Select.kr(chosen, cand.collect(_[0]));
			bufnum = Select.kr(chosen, cand.collect(_[1]));
			sampleLoud = Select.kr(chosen, cand.collect(_[2]));
			LocalOut.kr(Latch.kr(id, playTrig));

			// loudness compensation (-100..100 %), as in dk.playbackcore~
			gain = DKSpectralComp.loudnessGain(vals[0], sampleLoud, loudnessComp);
			if(useSpectral) {
				inMel = DKFrameAnalysis.kr(recSig, trig, nF, 1, 1, fft[\spectral], fft[\pitch])[0];
				sampleId = Select.kr(chosen, cand.collect(_[0]));
				specGains = DKSpectralComp.gains(40.collect { |b| BufRd.kr(1, melTable, sampleId * 40 + b, 0, 0) }, inMel, spectralComp);
			};

			count = PulseCount.kr(playTrig);
			voices = 0;
			nv.do { |v|
				var vt = playTrig * (((count - 1) % nv) |==| v);
				var b = Select.kr(PulseCount.kr(vt) > 0, [silentBuf, Latch.kr(bufnum, vt)]);
				var g = Latch.kr(gain, vt);
				var r = Latch.kr(rate, vt);
				var dur = (BufDur.kr(b) / r.abs.max(0.01)).max(0.01);
				var env = EnvGen.kr(Env([0, 1, 1, 0], [0.001, (dur - 0.006).max(0), 0.005]), vt);
				var sig = PlayBuf.ar(2, b, r * BufRateScale.kr(b), vt) * env * g;
				if(useSpectral) { sig = DKSpectralComp.ar(sig, specGains.collect { |x| Latch.kr(x, vt) }) };
				voices = sig + voices;
			};
			Out.ar(out, voices * amp);
			Out.ar(trigOut, [trig, gate, T2A.ar(playTrig)]);
			SendReply.kr(playTrig, '/dk/sampler', [id, chosen] ++ vals, replyID);
		})
	}

	start {
		if(isRunning) { ^this };
		server.serverRunning.not.if { "DKCorpusSampler: boot the server first".warn; ^this };
		corpus.isNil.if { "DKCorpusSampler: no corpus".warn; ^this };
		isRunning = true;
		forkIfNeeded {
			if(corpus.isReady.not) {
				"DKCorpusSampler: waiting for the corpus to be ready...".postln;
				while { corpus.isReady.not } { 0.05.wait };
			};
			recBuffer = Buffer.alloc(server, (server.sampleRate * 5).asInteger * 2, 1);
			buffers = DKDescriptors.allocBuffers(server);
			resultBuffer = Buffer.alloc(server, numNeighbours * 5, 1);
			trigBus = Bus.audio(server, 3);
			in = in ?? { server.options.numOutputBusChannels };
			in2 = in2 ?? { in.asBus.index + 1 };
			oscFunc = OSCFunc({ |msg|
				lastMatch = msg[3].asInteger;
				lastValues = msg[5..];
				action.value(lastMatch, DKCorpus.descriptorEvent(lastValues), this);
			}, '/dk/sampler', server.addr, argTemplate: [nil, uid]);
			this.prStartSynth;
		}
	}

	// (re)build the synth for the current number of matching dimensions (call inside a Routine)
	prStartSynth {
		var def, old = synth;
		numDims = corpus.numDims;
		queryBuffer !? { queryBuffer.free };
		queryBuffer = Buffer.alloc(server, numDims, 1);
		def = this.makeDef;
		def.add;
		if(this.inputMode == 6) { DataKnot.correctionBuffer(server) };
		if(params[\spectralComp] != 0) {
			melTableBuffer !? { melTableBuffer.free };
			melTableBuffer = Buffer.loadCollection(server, this.prMelTable);
		};
		server.sync;
		synth = Synth(def.name, [
			correctionBuf: if(this.inputMode == 6) { DataKnot.correctionBuffer(server).bufnum } { -1 },
			melTable: melTableBuffer !? (_.bufnum) ? -1,
			in: in.asBus.index, in2: in2.asBus.index, out: out.asBus.index, trigOut: trigBus,
			rec: recBuffer, queryBuf: queryBuffer, resultBuf: resultBuffer, replyID: uid
		] ++ this.prScalingArgs ++ params.asKeyValuePairs ++ buffers.asKeyValuePairs.collect(_.asUGenInput),
		old ? target ? server.defaultGroup, if(old.notNil) { \addReplace } { addAction });
	}

	prScalingArgs {
		^[
			sel: corpus.selection,
			median: corpus.median,
			range: corpus.range,
			weights: corpus.weights,
			numNeighbours: numNeighbours.min(corpus.activeIds.size).max(1)
		]
	}

	// call after changing the corpus matching settings yourself
	updateScaling {
		synth !? {
			// the predicted part has its settings in the SynthDef
			if(corpus.numDims != numDims or: { corpus.isPredicted }) {
				forkIfNeeded { this.prStartSynth }
			} {
				synth.set(*this.prScalingArgs)
			}
		}
	}

	// matching settings (forwarded to the corpus)
	timescale_ { |ts| corpus.prepare(ts, action: { this.updateScaling }) }
	selection_ { |sel| corpus.prepare(nil, sel, 1 ! sel.size, action: { this.updateScaling }) }
	weights_ { |w| corpus.prepare(nil, nil, w, action: { this.updateScaling }) }
	filter_ { |func| corpus.filter_(func, { this.updateScaling }) }
	clearFilter { corpus.clearFilter({ this.updateScaling }) }
	setup_ { |setup| corpus.setup_(setup, { this.updateScaling }) }
	predictedWeight_ { |w| corpus.predictedWeight_(w, { this.updateScaling }) }
	matchRange_ { |r| corpus.matchRange_(r, { this.updateScaling }) }

	set { |...args|
		args.pairsDo { |k, v| params[k] = v };
		synth !? { synth.set(*args) };
	}

	sensitivity_ { |v| this.set(\sensitivity, v) }
	floor_ { |v| this.set(\floor, v) }
	lockout_ { |v| this.set(\lockout, v) }
	inputMode_ { |v|
		var restart = (this.inputMode == 6) != (v == 6);
		params[\inputMode] = v;
		if(restart and: { isRunning }) { forkIfNeeded { this.prStartSynth } } { this.set(\inputMode, v) }
	}
	active_ { |v| this.set(\active, v) }
	roundRobin_ { |v| this.set(\roundRobin, v) }
	loudnessComp_ { |v| this.set(\loudnessComp, v) }
	// spectral compensation (-100..100 %): EQ every sample towards the spectrum of the input (needs DataKnotAnalysis)
	spectralComp_ { |v|
		var rebuild = (params[\spectralComp] != 0) != (v != 0);
		params[\spectralComp] = v;
		if(rebuild and: { isRunning }) { forkIfNeeded { this.prStartSynth } } { this.set(\spectralComp, v) }
	}
	amp_ { |v| this.set(\amp, v) }
	rate_ { |v| this.set(\rate, v) }

	onsetBus { ^trigBus !? { Bus(\audio, trigBus.index, 1, server) } }
	gateBus { ^trigBus !? { Bus(\audio, trigBus.index + 1, 1, server) } }
	playBus { ^trigBus !? { Bus(\audio, trigBus.index + 2, 1, server) } }

	free {
		isRunning = false;
		oscFunc !? { oscFunc.free; oscFunc = nil };
		synth !? { synth.free; synth = nil };
		[recBuffer, queryBuffer, resultBuffer].do { |b| b !? { b.free } };
		buffers !? { buffers.do(_.free) };
		trigBus !? { trigBus.free };
		recBuffer = queryBuffer = resultBuffer = buffers = trigBus = nil;
	}
}


// loudness and spectral compensation of dk.playbackcore~ (dk.sampler~, dk.corpusplayer~, dk.corpussampler~)
DKSpectralComp {
	// crossover frequencies of dk.crossbank~
	*freqs { ^#[529.077564, 978.178105, 1579.147714, 2389.46925, 3484.143034, 4963.905159, 6964.738591] }

	// loudness compensation (-100..100 %): 100 = the sample gets the loudness of the input, 0 = unchanged,
	// -100 = inverted. Works on numbers and UGens
	*loudnessGain { |inputLoudness, sampleLoudness, amount = 50|
		var a = (inputLoudness - sampleLoudness).dbamp;
		var f = (100 - amount.clip(-100, 100)) / 200;
		^(a + (f * 2 * (1 - a))).abs.clip(0.01, 4)
	}

	// 8 band gains (amplitudes) that EQ a sample with mel bands `source` towards `target` (40 values each)
	// amount: -100..100 %
	*gains { |source, target, amount = 0|
		var v = target.collect { |t, i| t / (source[i] + 0.2) };
		var norm = (v * source).sum / source.sum.max(1e-9);
		var db = v.collect { |x| (x / norm.max(1e-9)).max(1e-6).ampdb };
		var ext = db[0..3].reverse ++ db ++ db[36..39].reverse;
		var smooth = (0..43).collect { |i| ext[i..i + 4].sum / 5 };
		var s40 = smooth[4..43];
		var g8 = s40.clump(5).collect { |x| x.sum / 5 };
		^g8.collect { |g| (g * amount * 0.01).clip(-24, 24).dbamp }
	}

	// 8 band crossover EQ (stereo or mono signal)
	*ar { |sig, gains|
		// summed band by band, so few signals are alive at the same time (wire buffers)
		var rest = sig, acc = 0;
		this.freqs.do { |f, i|
			acc = (LPF.ar(LPF.ar(rest, f), f) * gains[i]) + acc;
			rest = HPF.ar(HPF.ar(rest, f), f);
		};
		^(rest * gains[7]) + acc
	}
}
