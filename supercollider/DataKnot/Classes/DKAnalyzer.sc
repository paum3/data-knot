/*
DKAnalyzer and subclasses: onset based, low latency, realtime analysis of an audio bus.
Ports of dk.descriptors~ (DKDescriptors), dk.mfcc~ (DKMFCC) and dk.melbands~ (DKMelBands).

How it works (same strategy as the Max version):
- the input is recorded continuously into a "double" rolling buffer (every sample is written twice,
  at position p and p + N) so an analysis window never wraps around
- DKOnset detects an onset, the position is latched and after numFrames samples have been recorded
  a chain of FluCoMa buffer processes runs on the server, triggered from inside the synth
  (FluidBuf*.kr with blocking: 1), each stage firing the next one with Done.kr
- the result is written into outBuffer (so other synths can use it straight away), sent to the
  language (action), and a "ready" trigger is written to the trigger bus

Nothing goes through the language between the onset and the result, so latency is roughly
numFrames + a few control blocks (smaller hardware buffer sizes = lower latency).
*/

DKAnalyzer {
	classvar <defCache;
	// \auto: compute the analysis in the audio thread (DKFrameAnalysis, lowest latency) when the
	// DataKnotAnalysis plugin is installed, \flucoma: always use the FluidBuf* chain
	classvar <>engine = \auto;

	var <server, <in, <in2, <>action;
	var <sensitivity, <floor, <lockout, <inputMode, <active = 1;
	var <numFrames, <target, <addAction;
	var <synth, <recBuffer, <outBuffer, <trigBus, <buffers, <values, <uid;
	var oscFunc, <isRunning = false, <sampleRate, <mult;
	// how the analysis is triggered: \amplitude (dk.onset~), \spectral (dk.spectralonset~),
	// \trigger (external triggers on trigIn, dk.triggerframe~), \clock (every clockPeriod samples, dk.realtimeframe~)
	var <onsetMode = \amplitude, <trigIn, <clockPeriod = 512, <>history = 1, <threshold = -120, historyValues;
	// optional server side processing of the results: { |values, done| ... ^[replyValues, replyTrigger] }
	// (used by DKClassAnalyzer to classify in the same synth). Set before start
	var <>serverFunc, <>serverKey;
	// @select: only these values (names or indices) go to the action; inputFilter: a DKFilter (or its query
	// string, e.g. "loudness > -40") results must pass to go to the action (dk.*~ inputfilter)
	var <select, <inputFilter;

	*initClass { defCache = IdentitySet.new; }

	*new { |server, in, action, sensitivity = 50, floor = -70, lockout = 30, inputMode = 0, in2, numFrames = 256, target, addAction = \addToTail, autoStart = true|
		^super.new.init(server, in, action, sensitivity, floor, lockout, inputMode, in2, numFrames, target, addAction, autoStart)
	}

	init { |argServer, argIn, argAction, argSens, argFloor, argLockout, argMode, argIn2, argNumFrames, argTarget, argAddAction, autoStart|
		server = argServer ? Server.default;
		in = argIn;
		in2 = argIn2;
		action = argAction;
		sensitivity = argSens;
		floor = argFloor;
		lockout = argLockout;
		inputMode = argMode;
		numFrames = argNumFrames;
		target = argTarget;
		addAction = argAddAction;
		uid = UniqueID.next;
		if(autoStart) { this.start };
	}

	// --- subclass interface ---------------------------------------------------------
	type { ^this.subclassResponsibility(thisMethod) }
	numValues { ^this.subclassResponsibility(thisMethod) }
	valueNames { ^(0..this.numValues - 1) }
	*bufferSpecs { ^this.subclassResponsibility(thisMethod) }
	*bufferKeys { ^this.bufferSpecs.clump(2).collect(_[0]) }

	*allocBuffers { |server|
		var d = Dictionary.new;
		this.bufferSpecs.pairsDo { |k, spec|
			d[k] = if(spec.isNil) { Buffer.new(server) } { Buffer.alloc(server, spec[0], spec[1]) }
		};
		^d
	}
	*buildChain { |rec, start, numFrames, trig, bufs, fft, realtime = true| ^this.subclassResponsibility(thisMethod) }

	// DKFrameAnalysis type of this analysis (nil: only the FluidBuf chain)
	*frameType { ^nil }
	*postFrame { |vals| ^vals }
	*useFrameAnalysis { ^engine != \flucoma and: { this.frameType.notNil } and: { DKFrameAnalysis.available } }

	// the analysis computed in the audio thread, in the control block where the window is complete:
	// returns [values, done trigger]
	*buildFrame { |sig, trig, nF, numFrames, mult = 1|
		var fft = this.fftSettings(numFrames, mult);
		var type = this.frameType;
		var pitch = fft[\pitch] ?? { DKDescriptors.fftSettings(numFrames, mult)[\pitch] };
		var spectral = fft[\spectral];
		var sinePad = if(nF < spectral[0]) { 1 } { 0 };
		var vals, done;
		#vals, done = DKFrameAnalysis.kr(sig, trig, nF, type, 1, spectral, pitch, if(type == 4) { sinePad } { 2 });
		^[this.postFrame(vals), done]
	}

	// FFT settings Data Knot uses for an analysis window of numFrames (relative to 44.1k)
	*fftSettings { |numFrames, mult = 1|
		var s = case
		{ numFrames <= 256 } { (spectral: [256, 64, 512], pitch: [256, 64, 256]) }
		{ numFrames <= 4410 } { (spectral: [512, 64, 1024], pitch: [512, 64, 512]) }
		{ (spectral: [2048, 128, 2048], pitch: [2048, 128, 2048]) };
		s.keysValuesChange { |k, v| (v * mult).asInteger };
		^s
	}

	// recording + onset detection: returns [recordSignal, onsetTrigger, gate]
	// input modes: 0 primary input, 1 SP sensor, 2 contact mic, 3 SP sensor + air mic (secondary input),
	// 4 contact mic + air mic (secondary input), 5 primary input + secondary input (recording),
	// 6 SP sensor with mic correction (needs `correction`: the bufnum of DataKnot.correctionBuffer)
	*buildFront { |in, in2, inputMode, sensitivity, floor, lockout, active, onsetMode = \amplitude, extTrig, clockPeriod = 512, correction|
		var mode = inputMode.clip(0, 6);
		var filterMode = Select.kr(mode, [0, 1, 2, 1, 2, 0, 1]);
		// mode 6: the sensor convolved with the correction impulse response, like dk.sensorypercussionmiccorrection
		var corrected = correction !? { DKConvolve.ar(in, correction, 2.5, 48000, 64) } ? in;
		var recSig = Select.ar(mode, [in, in, in, in2, in2, in2, corrected]);
		var onset = switch(onsetMode,
			\spectral, { DKSpectralOnset.ar(DKInputFilter.ar(in, filterMode), sensitivity, lockout) },
			\trigger, { var t = DKSynthUtil.trig(extTrig ? 0); [t, Trig1.ar(t, 0.05)] },
			\clock, { var t = Impulse.ar(SampleRate.ir / clockPeriod.max(16)); [t, Trig1.ar(t, 0.01)] },
			{ DKOnset.ar(in, sensitivity, floor, lockout, filterMode) }
		);
		^[recSig, onset[0] * DKSynthUtil.gt(active, 0), onset[1]]
	}

	// records into the "double" rolling buffer and returns [analysis start frame, analysis trigger] (kr)
	// the trigger fires once numFrames samples have been recorded after the onset
	*buildRecorder { |recSig, trig, rec, numFrames, overlap = false|
		var half = BufFrames.ir(rec) * 0.5;
		var phase = Phasor.ar(0, 1, 0, half);
		var pos, go;
		BufWr.ar(recSig, rec, phase, 0);
		BufWr.ar(recSig, rec, phase + half, 0);
		go = DelayN.ar(trig, 1, numFrames * SampleDur.ir);
		if(overlap.not) {
			pos = Latch.ar(phase, trig);
			^[A2K.kr(pos), T2K.kr(go)]
		};
		// triggers closer than numFrames (constant clock): the start frame is latched when the window is
		// complete, and the analysis starts one control block later so the control rate position is up to date
		pos = Latch.ar((phase - numFrames).wrap(0, half), go);
		^[A2K.kr(pos), Delay1.kr(T2K.kr(go))]
	}

	// a single trigger per analysis: only the first time the chain reports "done" after it was started
	// (the Done flags of the FluCoMa jobs can flicker after completion)
	*once { |done, trig|
		var rising = (done - Delay1.kr(done)) > 0;
		var armed = SetResetFF.kr(trig, rising);
		^rising * Delay1.kr(armed)
	}

	defName { ^"dk_%_%_%_%_%%%".format(this.type, numFrames, mult, onsetMode, this.class.useFrameAnalysis.binaryValue, serverKey !? { "_" ++ serverKey } ? "", if(inputMode == 6) { "_c" } { "" }).asSymbol }

	// change how the analysis is triggered (restarts the synth). mode: \amplitude, \spectral, \trigger, \clock
	// trigger: an audio/control bus with triggers (for \trigger), period: clock period in samples (for \clock)
	setOnsetMode { |mode = \amplitude, trigger, period|
		onsetMode = mode;
		trigger !? { trigIn = trigger };
		period !? { clockPeriod = period };
		if(isRunning) { this.free; this.start };
	}
	// realtime (*rt~) settings: values are smoothed over the last `history` frames,
	// frames quieter than `threshold` dB are ignored
	threshold_ { |db| threshold = db }

	makeDef {
		var cls = this.class;
		var keys = cls.bufferKeys;
		var nF = numFrames * mult;
		var fft = cls.fftSettings(numFrames, mult);
		var useCorrection = inputMode == 6;
		var oMode = onsetMode, period = clockPeriod * mult, trigRate = if(trigIn.notNil and: { trigIn.rate == \control }) { \kr } { \ar };
		^SynthDef(this.defName, { |in = 0, in2 = 0, rec, out, trigOut, sensitivity = 50, floor = -70, lockout = 30, inputMode = 0, active = 1, replyID = 0, extTrig = 0|
			var bufs = Dictionary.new;
			var sig, sig2, recSig, trig, gate, goK, startK, result, vals, done;
			keys.do { |k| bufs[k] = NamedControl.kr(k, 0) };
			sig = InFeedback.ar(in);
			sig2 = InFeedback.ar(in2);
			#recSig, trig, gate = cls.buildFront(sig, sig2, inputMode, sensitivity, floor, lockout, active, oMode,
				if(trigRate == \kr) { In.kr(extTrig) } { InFeedback.ar(extTrig) }, period,
				if(useCorrection) { NamedControl.kr(\correctionBuf, -1) });

			if(cls.useFrameAnalysis) {
				result = cls.buildFrame(recSig, trig, nF, numFrames, mult);
			} {
				#startK, goK = cls.buildRecorder(recSig, trig, rec, nF, (oMode == \clock) and: { numFrames >= clockPeriod });
				result = cls.buildChain(rec, startK, nF, goK, bufs, fft);
			};
			vals = result[0];
			done = result[1];

			vals.do { |v, i| BufWr.kr(v, out, i, 0) };
			if(serverFunc.notNil) { #vals, done = serverFunc.value(vals, done) };
			SendReply.kr(done, '/dk/analysis', vals, replyID);
			Out.ar(trigOut, [trig, gate, T2A.ar(done)]);
		})
	}

	start {
		if(isRunning) { ^this };
		server.serverRunning.not.if {
			"%: server not running, boot it first".format(this.class.name).warn; ^this
		};
		isRunning = true;
		forkIfNeeded {
			var def;
			sampleRate = server.sampleRate;
			mult = DataKnot.srMultiplier(sampleRate);
			outBuffer = Buffer.alloc(server, this.numValues, 1);
			if(this.class.useFrameAnalysis) {
				buffers = Dictionary.new;
			} {
				recBuffer = Buffer.alloc(server, (sampleRate * 5).asInteger * 2, 1);
				buffers = this.class.allocBuffers(server);
			};
			trigBus = Bus.audio(server, 3);
			def = this.makeDef;
			def.add;
			if(inputMode == 6) { DataKnot.correctionBuffer(server) };
			server.sync;
			in = in ?? { server.options.numOutputBusChannels };
			in2 = in2 ?? { in.asBus.index + 1 };
			oscFunc = OSCFunc({ |msg|
				if(msg[2] == uid) {
					values = this.prSmooth(msg[3..]);
					if(values.notNil and: { inputFilter.isNil or: { inputFilter.test(values) } }) {
						action.value(this.prFormat(if(select.notNil) { select.collect { |i| values[i] } } { values }), this)
					};
				}
			}, '/dk/analysis', server.addr);
			synth = Synth(def.name, [
				in: in.asBus.index, in2: in2.asBus.index, rec: recBuffer ? 0, out: outBuffer, trigOut: trigBus,
				sensitivity: sensitivity, floor: floor, lockout: lockout, inputMode: inputMode,
				active: active, replyID: uid, extTrig: trigIn !? { trigIn.asBus.index } ? 0,
				correctionBuf: if(inputMode == 6) { DataKnot.correctionBuffer(server).bufnum } { -1 }
			] ++ buffers.asKeyValuePairs.collect(_.asUGenInput), target ? server.defaultGroup, addAction);
		}
	}

	prFormat { |v| ^v }

	select_ { |list|
		select = list !? { list.collect { |x| if(x.isNumber) { x.asInteger } { this.valueNames.indexOf(x.asSymbol) } }.reject(_.isNil) }
	}
	inputFilter_ { |f| inputFilter = if(f.isString or: { f.isKindOf(Symbol) }) { DKFilter(f.asString) } { f } }

	// loudness threshold and history smoothing (realtime analyzers); returns nil to drop a frame
	prSmooth { |v|
		var li = this.loudnessIndex;
		if(li.notNil and: { threshold > -120 } and: { v[li] < threshold }) { ^nil };
		if(history <= 1) { ^v };
		historyValues = (historyValues ? []).add(v).keep(history.neg);
		^historyValues.sum / historyValues.size
	}
	loudnessIndex { ^nil }

	set { |...args|
		args.pairsDo { |k, v|
			switch(k,
				\sensitivity, { sensitivity = v },
				\floor, { floor = v },
				\lockout, { lockout = v },
				\inputMode, {
					// mode 6 needs a different synth
					var restart = isRunning and: { (inputMode == 6) != (v == 6) };
					inputMode = v;
					if(restart) { this.free; this.start; ^this };
				},
				\active, { active = v.asInteger }
			);
		};
		synth !? { synth.set(*args) };
	}

	sensitivity_ { |v| this.set(\sensitivity, v) }
	floor_ { |v| this.set(\floor, v) }
	lockout_ { |v| this.set(\lockout, v) }
	inputMode_ { |v| this.set(\inputMode, v) }
	active_ { |v| this.set(\active, v) }

	// bus channels: onset trigger, gate, result ready trigger
	onsetBus { ^trigBus !? { Bus(\audio, trigBus.index, 1, server) } }
	gateBus { ^trigBus !? { Bus(\audio, trigBus.index + 1, 1, server) } }
	readyBus { ^trigBus !? { Bus(\audio, trigBus.index + 2, 1, server) } }

	free {
		isRunning = false;
		historyValues = nil;
		oscFunc !? { oscFunc.free; oscFunc = nil };
		synth !? { synth.free; synth = nil };
		[recBuffer, outBuffer].do { |b| b !? { b.free } };
		buffers !? { buffers.do(_.free) };
		trigBus !? { trigBus.free };
		recBuffer = outBuffer = buffers = trigBus = nil;
	}
}


// 8 descriptors: loudness, loudness derivative, centroid, centroid derivative,
// flatness, flatness derivative, pitch, pitch confidence (dk.descriptors~)
DKDescriptors : DKAnalyzer {

	type { ^\descriptors }
	numValues { ^8 }
	loudnessIndex { ^0 }
	*frameType { ^0 }
	*postFrame { |v| ^v.copy.put(6, Select.kr(v[6] < 0, [v[6], DataKnot.pitchFloor])) }
	valueNames { ^DataKnot.descriptorNames }

	// buffer name -> [frames, channels] to preallocate (nil: FluCoMa sizes it)
	*bufferSpecs { ^[\loudBuf, nil, \weightBuf, nil, \shapeBuf, nil, \pitchBuf, nil,
		\loudStats, [2, 1], \shapeStats, [2, 2], \pitchStats, [1, 2]] }

	// returns [values (8 kr UGens), done trigger]
	*buildChain { |rec, start, numFrames, trig, bufs, fft, realtime = true|
		var sw = fft[\spectral], pw = fft[\pitch];
		var loud, weights, shape, pitch, loudStats, shapeStats, pitchStats, done;
		var l, s, p, pitchVals;

		// analysis (in parallel)
		loud = FluidBufLoudness.kr(rec, start, numFrames, 0, 1, bufs[\loudBuf], select: [\loudness],
			kWeighting: 1, truePeak: 0, windowSize: sw[0], hopSize: sw[1], padding: 2, trig: trig, blocking: 1);
		shape = FluidBufSpectralShape.kr(rec, start, numFrames, 0, 1, bufs[\shapeBuf], select: [\centroid, \flatness],
			minFreq: 0, maxFreq: 20000, unit: 1, power: 1,
			windowSize: sw[0], hopSize: sw[1], fftSize: sw[2], padding: 2, trig: trig, blocking: 1);
		pitch = FluidBufPitch.kr(rec, start, numFrames, 0, 1, bufs[\pitchBuf],
			minFreq: 40, maxFreq: 10000, unit: 1,
			windowSize: pw[0], hopSize: pw[1], fftSize: pw[2], padding: 2, trig: trig, blocking: 1);

		// loudness weights (-100..0 dB -> 0..1) and loudness stats
		weights = FluidBufScale.kr(bufs[\loudBuf], destination: bufs[\weightBuf],
			inputLow: -100, inputHigh: 0, clipping: 3, trig: Done.kr(loud), blocking: 1);
		loudStats = FluidBufStats.kr(bufs[\loudBuf], stats: bufs[\loudStats], select: [\mean],
			numDerivs: 1, trig: Done.kr(loud), blocking: 1);

		// loudness weighted spectral stats and pitch (median with outlier rejection)
		shapeStats = FluidBufStats.kr(bufs[\shapeBuf], stats: bufs[\shapeStats], select: [\mean],
			numDerivs: 1, weights: bufs[\weightBuf], trig: Done.kr(weights) * Done.kr(shape), blocking: 1);
		pitchStats = FluidBufStats.kr(bufs[\pitchBuf], stats: bufs[\pitchStats], select: [\mid],
			outliersCutoff: 1.5, weights: bufs[\weightBuf], trig: Done.kr(weights) * Done.kr(pitch), blocking: 1);

		done = this.once(Done.kr(loudStats) * Done.kr(shapeStats) * Done.kr(pitchStats), trig);

		// stats buffers: one frame per stat (mean, mean of derivative), one channel per feature
		l = BufRd.kr(1, bufs[\loudStats], [0, 1], 0, 1);
		s = [BufRd.kr(2, bufs[\shapeStats], 0, 0, 1), BufRd.kr(2, bufs[\shapeStats], 1, 0, 1)];
		pitchVals = BufRd.kr(2, bufs[\pitchStats], 0, 0, 1);
		p = [Select.kr(pitchVals[0] < 0, [pitchVals[0], DataKnot.pitchFloor]), pitchVals[1]];

		^[[l[0], l[1], s[0][0], s[1][0], s[0][1], s[1][1], p[0], p[1]], done]
	}

	prFormat { |v| ^v }

	// values as an Event: (loudness: -20, centroid: 70, ...)
	asEvent { |vals|
		vals = vals ? values;
		^vals !? { DataKnot.descriptorNames.collect { |n, i| [n, vals[i]] }.flatten.asEvent }
	}
}


// 13 MFCCs (1-13) + stats (mean, std, low, high of the coefficients and their derivative) = 104 values
// (dk.mfcc~ / the analysis used by dk.classcreate / dk.classmatch)
DKMFCC : DKAnalyzer {

	type { ^\mfcc }
	numValues { ^104 }
	*frameType { ^2 }

	*bufferSpecs { ^[\loudBuf, nil, \weightBuf, nil, \mfccBuf, nil, \mfccStats, [8, 13]] }

	*buildChain { |rec, start, numFrames, trig, bufs, fft, realtime = true|
		var sw = fft[\spectral];
		var loud, weights, mfcc, stats, done, vals;
		loud = FluidBufLoudness.kr(rec, start, numFrames, 0, 1, bufs[\loudBuf], select: [\loudness],
			kWeighting: 1, truePeak: 0, windowSize: sw[0], hopSize: sw[1], padding: 2, trig: trig, blocking: 1);
		mfcc = FluidBufMFCC.kr(rec, start, numFrames, 0, 1, bufs[\mfccBuf], numCoeffs: 13, numBands: 40,
			startCoeff: 1, minFreq: 200, maxFreq: 12000,
			windowSize: sw[0], hopSize: sw[1], fftSize: sw[2], padding: 2, trig: trig, blocking: 1);
		weights = FluidBufScale.kr(bufs[\loudBuf], destination: bufs[\weightBuf],
			inputLow: -100, inputHigh: 0, clipping: 3, trig: Done.kr(loud), blocking: 1);
		// like dk.mfccframe: loudness weighted stats in realtime, unweighted when analyzing a corpus
		stats = if(realtime) {
			FluidBufStats.kr(bufs[\mfccBuf], stats: bufs[\mfccStats], select: [\mean, \std, \low, \high],
				numDerivs: 1, weights: bufs[\weightBuf], trig: Done.kr(weights) * Done.kr(mfcc), blocking: 1)
		} {
			FluidBufStats.kr(bufs[\mfccBuf], stats: bufs[\mfccStats], select: [\mean, \std, \low, \high],
				numDerivs: 1, trig: Done.kr(mfcc), blocking: 1)
		};
		done = this.once(Done.kr(stats), trig);
		// same order as fluid.bufflatten~ (axis 1): stat by stat, 13 coefficients each
		vals = 8.collect { |f| BufRd.kr(13, bufs[\mfccStats], f, 0, 1) }.flatten;
		^[vals, done]
	}
}


// 40 mel bands (200 Hz - 10 kHz), loudness weighted mean (dk.melbands~)
DKMelBands : DKAnalyzer {

	type { ^\melbands }
	numValues { ^40 }
	*frameType { ^1 }

	*bufferSpecs { ^[\loudBuf, nil, \weightBuf, nil, \melBuf, nil, \melStats, [1, 40]] }

	*buildChain { |rec, start, numFrames, trig, bufs, fft, realtime = true|
		var sw = fft[\spectral];
		var loud, weights, mel, stats;
		loud = FluidBufLoudness.kr(rec, start, numFrames, 0, 1, bufs[\loudBuf], select: [\loudness],
			kWeighting: 1, truePeak: 0, windowSize: sw[0], hopSize: sw[1], padding: 2, trig: trig, blocking: 1);
		mel = FluidBufMelBands.kr(rec, start, numFrames, 0, 1, bufs[\melBuf], numBands: 40,
			minFreq: 200, maxFreq: 10000,
			windowSize: sw[0], hopSize: sw[1], fftSize: sw[2], padding: 2, trig: trig, blocking: 1);
		weights = FluidBufScale.kr(bufs[\loudBuf], destination: bufs[\weightBuf],
			inputLow: -100, inputHigh: 0, clipping: 3, trig: Done.kr(loud), blocking: 1);
		stats = FluidBufStats.kr(bufs[\melBuf], stats: bufs[\melStats], select: [\mean],
			weights: bufs[\weightBuf], trig: Done.kr(weights) * Done.kr(mel), blocking: 1);
		^[BufRd.kr(40, bufs[\melStats], 0, 0, 1), this.once(Done.kr(stats), trig)]
	}
}


// 32 sinusoidal peaks (frequency/gain pairs, sorted by frequency), loudness weighted mean (dk.sines~)
// default analysis window 1024 samples (relative to 44.1k). Feed the result to DKSinusoidPlayer
DKSines : DKAnalyzer {

	*new { |server, in, action, sensitivity = 50, floor = -70, lockout = 30, inputMode = 0, in2, numFrames = 1024, target, addAction = \addToTail, autoStart = true|
		^super.new(server, in, action, sensitivity, floor, lockout, inputMode, in2, numFrames, target, addAction, autoStart)
	}

	type { ^\sines }
	numValues { ^64 }
	*frameType { ^4 }

	*bufferSpecs { ^[\loudBuf, nil, \weightBuf, nil, \freqBuf, nil, \magBuf, nil, \freqStats, [1, 32], \magStats, [1, 32]] }

	// dk.sineframe uses 1024 256 1024 (relative to 44.1k)
	*fftSettings { |numFrames, mult = 1| ^(spectral: [1024, 256, 1024] * mult, pitch: [1024, 256, 1024] * mult) }

	*buildChain { |rec, start, numFrames, trig, bufs, fft, realtime = true|
		var win = fft[\spectral][0], hop = fft[\spectral][1];
		var loud, weights, sines, fStats, mStats, done, freqs, mags;
		var pad = if(numFrames.isNumber and: { numFrames < win }) { 1 } { 0 };
		loud = FluidBufLoudness.kr(rec, start, numFrames, 0, 1, bufs[\loudBuf], select: [\loudness],
			kWeighting: 1, truePeak: 0, windowSize: win, hopSize: hop, padding: pad, trig: trig, blocking: 1);
		// (FluidBufSineFeature.kr in FluCoMa 1.0.x forgets the rate, so the proxy UGen is built directly)
		sines = FluidProxyUgen.kr(\FluidBufSineFeatureTrigger, -1, rec, start, numFrames, 0, 1, bufs[\freqBuf], bufs[\magBuf],
			pad, 32, 32, -96, 1, 0, 0, win, hop, win, win, trig, 1);
		weights = FluidBufScale.kr(bufs[\loudBuf], destination: bufs[\weightBuf],
			inputLow: -100, inputHigh: 0, clipping: 3, trig: Done.kr(loud), blocking: 1);
		fStats = FluidBufStats.kr(bufs[\freqBuf], stats: bufs[\freqStats], select: [\mean],
			weights: bufs[\weightBuf], trig: Done.kr(weights) * Done.kr(sines), blocking: 1);
		mStats = FluidBufStats.kr(bufs[\magBuf], stats: bufs[\magStats], select: [\mean],
			weights: bufs[\weightBuf], trig: Done.kr(weights) * Done.kr(sines), blocking: 1);
		done = this.once(Done.kr(fStats) * Done.kr(mStats), trig);
		freqs = BufRd.kr(32, bufs[\freqStats], 0, 0, 1);
		mags = BufRd.kr(32, bufs[\magStats], 0, 0, 1);
		^[[freqs, mags].flop.flatten, done]
	}
}
