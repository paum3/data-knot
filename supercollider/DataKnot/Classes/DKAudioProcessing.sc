/*
Audio processing: ports of dk.crosstalk~, dk.scatter~, dk.scramble~, dk.sift~, dk.smear~, dk.onsetfreeze~,
dk.melbandfilter~, dk.spectralshapefilter~, dk.transientextract~, dk.transientreplace~, dk.convolver~,
dk.corpusconvolver~, dk.shatter~ / dk.shattercreate~, dk.sampler~ / dk.corpusplayer~ and dk.onsettap~.

The pseudo UGens take a `trig` argument: the onsets that drive them. Pass nil to use the built-in onset
detection on the input (DKOnset with the given sensitivity), or any trigger signal (e.g. DKSpectralOnset,
a DKAnalyzer onsetBus, MouseButton...) for the equivalent of "manual" mode in Max.
*/

DKAudioUtil {
	// onsets of `in`, or the given triggers
	*onsets { |in, trig, sensitivity = 50, lockout = 30|
		^if(trig.isNil) { DKOnset.ar(in, sensitivity, -70, lockout)[0] } { DKSynthUtil.trig(trig) }
	}

	// attack / hold / release envelope with Data Knot style curve (0..100 %)
	*ahr { |trig, attack = 5, hold = 50, release = 50, curve = 75|
		var c = curve * -0.08;
		^EnvGen.ar(Env([0, 1, 1, 0], [attack, hold, release].max(0.1) * 0.001, [c.neg, 0, c]), trig)
	}

	// mel band centre frequencies used by Data Knot (40 bands, 200 Hz - 10 kHz)
	*melFreqs { |numBands = 40, lo = 200, hi = 10000|
		var mlo = 2595 * log10(1 + (lo / 700)), mhi = 2595 * log10(1 + (hi / 700));
		^numBands.collect { |i| var m = (i + 0.5) / numBands * (mhi - mlo) + mlo; 700 * (10 ** (m / 2595) - 1) }
	}
}


// dk.crosstalk~ : several trigger / gate inputs, when one fires the others are locked out for `lockout` ms
// returns [gated inputs (Array), index of the last input that fired (1-based, + base - 1)]
DKCrosstalk {
	*ar { |inputs, lockout = 4, base = 1|
		var gates = inputs.collect { |x| DKSynthUtil.asAr(x) > 0 };
		var rises = gates.collect { |g| HPZ1.ar(g) > 0 };
		var busy = rises.collect { |r| Trig1.ar(r, lockout * 0.001) };
		var outs = gates.collect { |g, i|
			var others = busy.reject { |b, j| j == i }.sum > 0;
			var allowed = Latch.ar(1 - others, rises[i]);
			g * allowed
		};
		var idx = Latch.ar(outs.collect { |o, i| (HPZ1.ar(o) > 0) * (i + 1) }.sum, outs.collect { |o| HPZ1.ar(o) > 0 }.sum > 0);
		^[outs, idx + base - 1]
	}
}


// dk.scatter~ : every onset sends the input to another output channel
// direction: 0 forward, 1 reverse, 2 random. sequence: optional Array of channels (from 0) to step through
// latency (samples) delays the audio so the attack of the onset goes to the new channel
DKScatter {
	*ar { |in, trig, chans = 8, direction = 0, ramptime = 0, latency = 512, sequence, sensitivity = 50|
		var t = DKAudioUtil.onsets(in, trig, sensitivity);
		var idx = if(sequence.notNil) { Demand.ar(t, 0, Dseq(sequence, inf)) } {
			Select.ar(direction.clip(0, 2), [
				Stepper.ar(t, 0, 0, chans - 1, 1, 0),
				Stepper.ar(t, 0, 0, chans - 1, -1, 0),
				TIRand.ar(0, chans - 1, t)
			])
		};
		var sig = DelayN.ar(in, 0.1, latency * SampleDur.ir);
		^chans.collect { |i| sig * Lag.ar((idx |==| i).asFloat, ramptime * 0.001) }
	}
}


// dk.scramble~ : every onset gives each channel of a multichannel input a new random place in the stereo field
// returns a stereo signal
DKScramble {
	*ar { |inputs, trig, width = 100, ramptime = 0, sensitivity = 50|
		var t = DKAudioUtil.onsets(inputs.asArray.sum, trig, sensitivity);
		^inputs.asArray.collect { |x|
			var pos = Lag.ar(TRand.ar(-1, 1, t), ramptime * 0.001) * (width * 0.01);
			Pan2.ar(x, pos)
		}.sum
	}
}


// dk.sift~ : lets onsets through (probability, every nth) and gates the audio with an AHR envelope
// returns [passed audio, envelope, audio with the inverted envelope (or the blocked onsets if invert = 0)]
DKSift {
	*ar { |in, trig, probability = 50, every = 1, attack = 0, hold = 0, release = 0, curve = 75, invert = 0, latency = 512, sensitivity = 50|
		var t = DKAudioUtil.onsets(in, trig, sensitivity);
		var pass = DKProbabilityTrig.ar(t, probability, every);
		var sig = DelayN.ar(in, 0.1, latency * SampleDur.ir);
		// with no hold / release the gate stays open until the next onset
		var holdAll = DKSynthUtil.lt(hold + release, 0.001);
		var gateTillNext = Lag.ar(SetResetFF.ar(pass[0], pass[1]), attack.max(0.05) * 0.001);
		var env = Select.ar(holdAll, [DKAudioUtil.ahr(pass[0], attack, hold, release, curve), gateTillNext]);
		var blockedEnv = Select.ar(holdAll, [DKAudioUtil.ahr(pass[1], attack, hold, release, curve), 1 - gateTillNext]);
		^[sig * env, env, sig * Select.ar(DKSynthUtil.gt(invert, 0.5), [blockedEnv, 1 - env])]
	}
}


// dk.smear~ : the input is spread over `chans` outputs following its envelope (louder = further)
DKSmear {
	*ar { |in, chans = 4, attack = 5, decay = 200, scale = 150, offset = 0, mode = 0, slew = 0, smearCurve = 0, env|
		var e = env ?? { DKEnvelope.ar(in, attack, decay, 0, scale, offset, mode, slew)[0] };
		var pos = e.clip(0, 1).lincurve(0, 1, 0, 1, smearCurve * 0.08) * (chans - 1);
		^chans.collect { |i| in * (1 - (pos - i).abs).clip(0, 1) }
	}
}


// dk.onsetfreeze~ : each onset opens an AHR window of the input into a reverb tank with (by default) infinite
// feedback, a "spectral" freeze. returns stereo
DKOnsetFreeze {
	*ar { |in, trig, attack = 5, hold = 50, release = 50, curve = 75, feedback = 100, damping = 0,
		highpass = 0, crossover = 3000, overdub = 0, probability = 100, every = 1, gain = 100, rolloff = 20000,
		ramptime = 100, latency = 0, sensitivity = 50, clear = 0|
		var t = DKAudioUtil.onsets(in, trig, sensitivity);
		var pass = DKProbabilityTrig.ar(t, probability, every)[0];
		var sig = DelayN.ar(in, 0.1, latency * SampleDur.ir);
		var env = DKAudioUtil.ahr(pass, attack, hold, release, curve);
		// without overdub each new freeze clears the tank first
		var clearEnv = 1 - (Trig1.ar(pass * DKSynthUtil.lt(overdub, 0.5) + DKSynthUtil.trig(K2A.ar(clear)), ramptime * 0.001) > 0);
		var fb = (feedback * 0.01).clip(0, 1) * Lag.ar(clearEnv, 0.005);
		var times = [1123, 1447, 1693, 1907, 2131, 2399, 2647, 2903] / 44100;
		var x = sig * env;
		var lines = LocalIn.ar(8);
		var mixed, outs;
		x = [0.0047, 0.0036, 0.0127, 0.0093].inject(x, { |s, d| AllpassN.ar(s, 0.05, d, 0.1) });
		// Householder feedback matrix keeps the energy of the tank
		mixed = lines - (lines.sum * 0.25);
		mixed = mixed.collect { |l, i|
			var y = DelayC.ar(l + x, 0.1, times[i] - ControlDur.ir);
			y = OnePole.ar(y, damping * 0.0095);
			y = Select.ar(DKSynthUtil.gt(highpass, 0.5), [y, HPF.ar(y, crossover)]);
			y * fb
		};
		LocalOut.ar(mixed);
		outs = [mixed[0, 2..].sum, mixed[1, 3..].sum] * 0.35;
		^LPF.ar(outs, rolloff.clip(20, 20000)) * (gain * 0.01)
	}
}


// dk.melbandfilter~ : a filter bank shaped by 40 mel bands (from DKMelBands / DKMelBandsRT)
// bands: an Array of 40 values (amplitude or dB) or a 40 channel control signal. returns [mono, 40 bands]
DKMelBandFilter {
	*ar { |in, bands, gain = 300, ramptime = 20|
		var freqs = DKAudioUtil.melFreqs(40);
		var g = bands.asArray.collect { |b| Select.kr(DKSynthUtil.lt(b, 0), [b, b.dbamp]) };
		var outs = freqs.collect { |f, i|
			BPF.ar(in, f, 0.25) * Lag.kr(g[i] ? 0, ramptime * 0.001)
		} * (gain * 0.01);
		^[outs.sum, outs]
	}

	// control names to set from the language: synth.setn(\bands, values)
	*kr { ^NamedControl.kr(\bands, 0 ! 40) }
}


// dk.spectralshapefilter~ : a filter built from the 9 spectral shape values (DKSpectralShape):
// centre at the centroid (in MIDI), bandwidth from the spread, tilt from the skewness, low / high cuts from
// the rolloff points, noise vs tone from the flatness
DKSpectralShapeFilter {
	*ar { |in, shape, gain = 100, ramptime = 20|
		var s = shape.asArray.collect { |x| Lag.kr(x, ramptime * 0.001) };
		var centre = s[0].clip(20, 135).midicps.clip(20, 18000);
		var bw = (s[1] / 12).clip(0.1, 8);
		var lo = s[4].clip(10, 135).midicps.clip(20, 18000), hi = s[6].clip(10, 135).midicps.clip(20, 18000);
		var sig = BHiPass.ar(BLowPass.ar(in, hi), lo);
		var peak = BPeakEQ.ar(sig, centre, bw, 12);
		var tilt = BHiShelf.ar(peak, centre, 1, (s[2] * -2).clip(-12, 12));
		^tilt * (gain * 0.01)
	}
}


// dk.transientextract~ : mode \transients (FluidTransients), \hpss (FluidHPSS) or \sines (FluidSines)
// returns [transients / percussive / residual, rest]
DKTransientExtract {
	*ar { |in, mode = \hpss, order = 14, blockSize = 128, padSize = 64, skew = 0, threshFwd = 2, threshBack = 1.1,
		windowSize = 14, clumpLength = 100, harmFilterSize = 7, percFilterSize = 7, fftSettings = #[256, 64, 512],
		bandwidth = 76, minTrackLen = 1, trackMethod = 0, trackProb = 0.5, trackFreqRange = 50, trackMagRange = 15|
		^switch(mode,
			\transients, {
				FluidTransients.ar(in, order, blockSize, padSize, skew, threshFwd, threshBack, windowSize, clumpLength)
			},
			\sines, {
				var x = FluidSines.ar(in, bandwidth, -96, -24, -60, minTrackLen, trackMethod, trackMagRange, trackFreqRange, trackProb,
					fftSettings[0], fftSettings[1], fftSettings[2], fftSettings[2]);
				[x[1], x[0]]
			},
			{
				var x = FluidHPSS.ar(in, harmFilterSize, percFilterSize, 0, windowSize: fftSettings[0], hopSize: fftSettings[1],
					fftSize: fftSettings[2], maxFFTSize: fftSettings[2], maxHarmFilterSize: harmFilterSize, maxPercFilterSize: percFilterSize);
				[x[1], x[0]]
			}
		)
	}
}


// dk.transientreplace~ : on every onset a short piece of a sample replaces (or is layered on) the attack
// replaceMode: 0 replace, 1 layer. symmetry: 0 forwards, 1 backwards, 0.5 .. ping-pong
DKTransientReplace {
	*ar { |in, buf, trig, start = 0, length = 10, speed = 100, gain = 100, fadeIn = 0, fadeOut = 20,
		probability = 100, every = 1, replaceMode = 0, symmetry = 0, randomStart = 0, randomLength = 0,
		randomSpeed = 0, latency = 512, sensitivity = 50|
		var t = DKAudioUtil.onsets(in, trig, sensitivity);
		var pass = DKProbabilityTrig.ar(t, probability, every)[0];
		var sig = DelayN.ar(in, 0.1, latency * SampleDur.ir);
		var rnd = { |amt| 1 + (TRand.ar(-1, 1, pass) * amt * 0.01) };
		var len = (length * rnd.(randomLength)).max(1) * 0.001;
		var rate = speed * 0.01 * rnd.(randomSpeed) * Select.ar(DKSynthUtil.gt(symmetry, 0.5), [DC.ar(1), DC.ar(-1)]);
		var pos = ((start * 0.01 * rnd.(randomStart)).clip(0, 1) * BufFrames.kr(buf))
			+ (DKSynthUtil.gt(symmetry, 0.5) * len * SampleRate.ir);
		var env = EnvGen.ar(Env([0, 1, 1, 0], [fadeIn * 0.01 * len + 0.0001, (1 - ((fadeIn + fadeOut) * 0.01)).max(0) * len, fadeOut * 0.01 * len + 0.0001]), pass);
		var tr = PlayBuf.ar(1, buf, rate * BufRateScale.kr(buf), pass, pos) * env * (gain * 0.01);
		var duck = Select.ar(DKSynthUtil.gt(replaceMode, 0.5), [1 - env, DC.ar(1)]);
		^(sig * duck) + tr
	}
}


// dk.convolver~ : zero latency convolution with an impulse response (DKConvolve, DataKnotUGens)
// The IR can be changed at any time with read: the new IR applies to the input that comes after it.
DKConvolver {
	var <server, <irBuffer, <irBus, <maxSize, ownBuffer = false;

	*new { |server, ir, maxSize = 4, action| ^super.new.init(server, ir, maxSize, action) }

	init { |argServer, ir, argMax, action|
		server = argServer ? Server.default;
		irBus = Bus.control(server, 1).set(-1);
		forkIfNeeded {
			maxSize = (argMax * server.sampleRate).asInteger;
			this.prLoad(ir);
			action.value(this);
		}
	}

	prLoad { |ir|
		var old = if(ownBuffer) { irBuffer };
		ownBuffer = ir.isString;
		irBuffer = if(ir.isString) { Buffer.readChannel(server, ir.standardizePath, channels: [0]) } { ir };
		server.sync;
		irBus.set(irBuffer.bufnum);
		// the previous IR keeps ringing for a while
		old !? { SystemClock.sched(maxSize / server.sampleRate + 1, { old.free; nil }) };
	}

	// change the impulse response (path or Buffer)
	read { |ir, action| forkIfNeeded { this.prLoad(ir); action.value(this) } }

	// use in a SynthDef: the convolved input
	ar { |in, gain = 1, normalize = 0| ^DKConvolve.ar(in, In.kr(irBus), gain, maxSize, 256, 0, normalize) }

	free { irBus.free; if(ownBuffer) { irBuffer !? { irBuffer.free } } }
}


// dk.corpusconvolver~ : every onset is analyzed and matched in a corpus, and the matched sample becomes the
// impulse response the input is convolved with. All in one synth on the server: the IR changes in the
// control block in which the analysis window is complete.
// impulse (%): amount of an excitation (noise burst, `noise` %) sent into the convolution at every match,
// so that the matched sample is heard from its start.
// alignInput: delay the input by the analysis window, so the attack is convolved with the matched IR too
DKCorpusConvolver {
	var <server, <corpus, <in, <>out, <synth, <isRunning = false, <maxSize, <params;
	var <recBuffer, <buffers, <resultBuffer, <trigBus, oscFunc, uid, <>action;

	*new { |server, corpus, in, out = 0, action, impulse = 0, alignInput = false, maxSize = 4|
		^super.new.init(server, corpus, in, out, action, impulse, alignInput, maxSize)
	}

	init { |argServer, argCorpus, argIn, argOut, argAction, impulse, align, argMax|
		server = argServer ? Server.default; corpus = argCorpus; in = argIn; out = argOut; action = argAction;
		uid = UniqueID.next;
		params = (gain: 1.5, impulse: impulse, noise: 50, dry: 1, align: align.binaryValue,
			sensitivity: 50, floor: -70, lockout: 30, inputMode: 0, active: 1);
		maxSize = argMax;
		this.start;
	}

	makeDef {
		var mult = DataKnot.srMultiplier(server.sampleRate), nF = 256 * mult;
		var fft = DKDescriptors.fftSettings(256, mult);
		var tree = corpus.tree, lookup = corpus.lookupSet, n = corpus.selection.size, ms = (maxSize * server.sampleRate).asInteger;
		^SynthDef("dk_corpusconv_%".format(uid).asSymbol, { |in = 0, in2 = 0, out = 0, trigOut, rec, queryBuf, resultBuf,
			sensitivity = 50, floor = -70, lockout = 30, inputMode = 0, active = 1,
			gain = 1.5, impulse = 0, noise = 50, dry = 1, align = 0, replyID = 0|
			var sel = NamedControl.kr(\sel, (0..n - 1)), median = NamedControl.kr(\median, 0 ! n);
			var range = NamedControl.kr(\range, 1 ! n), weights = NamedControl.kr(\weights, 1 ! n);
			var sig = InFeedback.ar(in), bufs = Dictionary.new;
			var recSig, trig, gate, vals, done, query, writes, numFound, play, bufnum, id, ir, exc, x;
			DKDescriptors.bufferKeys.do { |key| bufs[key] = NamedControl.kr(key, 0) };
			#recSig, trig, gate = DKAnalyzer.buildFront(sig, InFeedback.ar(in2), inputMode, sensitivity, floor, lockout, active);
			if(DKDescriptors.useFrameAnalysis) {
				#vals, done = DKDescriptors.buildFrame(recSig, trig, nF, 256, mult);
			} {
				var startK, goK;
				#startK, goK = DKAnalyzer.buildRecorder(recSig, trig, rec, nF);
				#vals, done = DKDescriptors.buildChain(rec, startK, nF, goK, bufs, fft);
			};
			query = n.collect { |i| (Select.kr(sel[i], vals) - median[i]) / range[i] * weights[i] };
			writes = query.collect { |v, i| BufWr.kr(v, queryBuf, i, 0) };
			numFound = tree.kr(done + writes.collect { |w| w.abs.min(0) }.sum, queryBuf, resultBuf, 1, nil, lookup);
			play = done * (numFound > 0);
			id = Latch.kr(BufRd.kr(1, resultBuf, 0 + numFound.min(0), 0, 0), play);
			bufnum = Latch.kr(BufRd.kr(1, resultBuf, 1 + numFound.min(0), 0, 0), play);
			ir = Select.kr(PulseCount.kr(play) > 0, [-1, bufnum]);
			// excitation at every match
			exc = (WhiteNoise.ar * (noise * 0.01) + (1 - (noise * 0.01))) * Decay.ar(T2A.ar(play), 0.002);
			x = Select.ar(align > 0, [sig, DelayN.ar(sig, 0.1, nF * SampleDur.ir)]) * dry + (exc * impulse * 0.01);
			Out.ar(out, (DKConvolve.ar(x, ir, gain * 0.15, ms, 256, 0, 1)) ! 2);
			Out.ar(trigOut, [trig, gate, T2A.ar(play)]);
			SendReply.kr(play, '/dk/corpusconv', [id] ++ vals, replyID);
		})
	}

	start {
		if(isRunning) { ^this };
		isRunning = true;
		forkIfNeeded {
			var def;
			while { corpus.isReady.not } { 0.05.wait };
			in = in ?? { server.options.numOutputBusChannels };
			resultBuffer = Buffer.alloc(server, 5, 1);
			trigBus = Bus.audio(server, 3);
			if(DKDescriptors.useFrameAnalysis.not) {
				recBuffer = Buffer.alloc(server, (server.sampleRate * 5).asInteger * 2, 1);
				buffers = DKDescriptors.allocBuffers(server);
			} { buffers = Dictionary.new };
			def = this.makeDef;
			def.add;
			server.sync;
			oscFunc = OSCFunc({ |m| if(m[2] == uid) { action.value(m[3].asInteger, m[4..], this) } }, '/dk/corpusconv', server.addr);
			synth = Synth(def.name, [in: in.asBus.index, in2: in.asBus.index + 1, out: out, trigOut: trigBus, rec: recBuffer ? 0,
				queryBuf: corpus.queryBuffer, resultBuf: resultBuffer, replyID: uid] ++ params.asKeyValuePairs
				++ buffers.asKeyValuePairs.collect(_.asUGenInput), server.defaultGroup, \addToTail);
			synth.setn(\sel, corpus.selection, \median, corpus.median, \range, corpus.range, \weights, corpus.weights);
		}
	}

	// gain, impulse, noise, dry, align, sensitivity, floor, lockout, inputMode, active
	set { |...args| args.pairsDo { |k, v| params[k] = v }; synth !? { synth.set(*args) } }

	free {
		isRunning = false;
		oscFunc !? { oscFunc.free };
		synth !? { synth.free };
		[recBuffer, resultBuffer, trigBus].do { |x| x !? { x.free } };
		buffers !? { buffers.do(_.free) };
		synth = nil;
	}
}


// dk.shattercreate~ : learn `components` spectral bases from a recording (NMF), to be used by DKShatter
DKShatterCreate {
	*new { |server, source, components = 3, action, iterations = 100, fftSettings = #[512, 64, 512]|
		var bases = Buffer.new(server ? Server.default);
		forkIfNeeded {
			var cond = CondVar(), done = false;
			var src = if(source.isString) { Buffer.readChannel(server, source.standardizePath, channels: [0]) } { source };
			server.sync;
			FluidBufNMF.processBlocking(server, src, bases: bases, components: components, iterations: iterations,
				windowSize: fftSettings[0], hopSize: fftSettings[1], fftSize: fftSettings[2], action: { done = true; cond.signalOne });
			cond.wait { done };
			action.value(bases);
		};
		^bases
	}

	// record `duration` seconds of a bus into a buffer, then learn the bases
	*record { |server, in, duration = 5, components = 3, action|
		server = server ? Server.default;
		forkIfNeeded {
			var buf = Buffer.alloc(server, (server.sampleRate * duration).asInteger, 1);
			server.sync;
			{ RecordBuf.ar(InFeedback.ar(in.asBus.index), buf, loop: 0, doneAction: 2); 0 }.play(server.defaultGroup, addAction: \addToTail);
			duration.wait;
			this.new(server, buf, components, action);
		}
	}
}

// dk.shatter~ : decomposes the input into the spectral components learnt by DKShatterCreate
// returns one signal per component (feed it to DKScramble for the stereo version)
DKShatter {
	// activations of the components (dk.shatter~'s list output), averaged over `history` frames
	*kr { |in, bases, components = 3, fftSettings = #[512, 64, 512], history = 6|
		var act = FluidNMFMatch.kr(in, bases, components, 10, -1, fftSettings[0], fftSettings[1], fftSettings[2], fftSettings[2]);
		^act.asArray.collect { |a| RunningSum.kr(a, history.max(1)) / history.max(1) }
	}

	// read bases saved by dk.shattercreate~ (Shatter Analysis .json, e.g. misc/shatter_casio.json) into a Buffer
	*readBases { |server, path, action|
		var raw = DKJSON.read(path.standardizePath), bases = raw["data"]["bases"];
		var n = bases.size, frames = bases["0"].size;
		var data = (0..frames - 1).collect { |f| n.collect { |c| bases[c.asString][f].asFloat } }.flatten;
		^Buffer.loadCollection(server ? Server.default, data, n, action)
	}

	// write bases in the format of dk.shattercreate~
	*writeBases { |bases, path, fftSettings = #[512, 64, 512], action|
		bases.loadToFloatArray(action: { |data|
			var n = bases.numChannels, d = Dictionary.new;
			n.do { |c| d[c.asString] = data[c, (c + n) ..] };
			DKJSON.write(Dictionary[
				"meta" -> Dictionary["header" -> "Shatter Analysis", "date_analyzed" -> DataKnot.timeStamp],
				"settings" -> Dictionary["fftsettings" -> fftSettings, "components" -> n],
				"data" -> Dictionary["bases" -> d]
			], path.standardizePath);
			action.value(path);
		})
	}

	*ar { |in, bases, components = 3, fftSettings = #[512, 64, 512]|
		^FluidNMFFilter.ar(in, bases, components, 10, -1, fftSettings[0], fftSettings[1], fftSettings[2], fftSettings[2])
	}
}


// dk.sampler~ / dk.corpusplayer~ : sample playback with start / length / fades / speed and loudness compensation
DKSampler {
	var <server, <>out, <>params, <group;

	*new { |server, out = 0| ^super.new.init(server, out) }

	init { |argServer, argOut|
		server = argServer ? Server.default;
		out = argOut;
		params = (speed: 100, start: 0, length: 100, fadeIn: 0, fadeOut: 0, inCurve: 0, outCurve: 0,
			loop: 0, gain: 100, loudnessComp: 50, startAbsolute: 0, lengthAbsolute: 0, timestretch: 0, pitch: 0, grainSize: 80);
		this.class.addDef;
	}

	*addDef {
		if(SynthDescLib.global.at(\dk_sampler_ts2).notNil) { ^this };
		// timestretch mode: the speed only changes the duration, pitch (semitones) the pitch (granular, Warp1)
		[1, 2].do { |nc| SynthDef("dk_sampler_ts%".format(nc).asSymbol, { |out = 0, buf, rate = 1, startFrac = 0, lenFrac = 1, fadeIn = 0, fadeOut = 0,
			inCurve = 0, outCurve = 0, loop = 0, amp = 1, startAbs = 0, lenAbs = 0, gate = 1, pitch = 0, grainSize = 80|
			var frames = BufFrames.kr(buf), sr = BufSampleRate.kr(buf);
			var startF = Select.kr(startAbs > 0, [startFrac * frames, startAbs * 0.001 * sr]);
			var len = Select.kr(lenAbs > 0, [lenFrac * (frames - startF) / sr, lenAbs * 0.001]);
			var dur = len / rate.abs.max(0.01);
			var env = EnvGen.ar(Env([0, 1, 1, 0], [fadeIn * dur, (1 - fadeIn - fadeOut).max(0) * dur, fadeOut * dur].max(0.0005),
				[inCurve * -0.08, 0, outCurve * 0.08]), doneAction: Select.kr(loop > 0, [2, 0]));
			var loopEnv = EnvGen.kr(Env.asr(0.005, 1, 0.02), gate, doneAction: 2);
			var ramp = Select.ar(loop > 0, [Line.ar(0, 1, dur), LFSaw.ar(1 / dur.max(0.001), 1).range(0, 1)]);
			var ptr = (startF / frames) + (Select.ar(rate < 0, [ramp, 1 - ramp]) * len * sr / frames);
			var sig = Warp1.ar(nc, buf, ptr, pitch.midiratio, grainSize * 0.001, -1, 8, 0.05, 4);
			sig = sig * Select.ar(loop > 0, [env, K2A.ar(1)]) * loopEnv * amp;
			Out.ar(out, if(nc == 1) { sig ! 2 } { sig });
		}).add };
		[1, 2].do { |nc| SynthDef("dk_sampler%".format(nc).asSymbol, { |out = 0, buf, rate = 1, startFrac = 0, lenFrac = 1, fadeIn = 0, fadeOut = 0,
			inCurve = 0, outCurve = 0, loop = 0, amp = 1, startAbs = 0, lenAbs = 0, gate = 1|
			var frames = BufFrames.kr(buf), sr = BufSampleRate.kr(buf);
			var startF = Select.kr(startAbs > 0, [startFrac * frames, startAbs * 0.001 * sr]);
			var dur = Select.kr(lenAbs > 0, [lenFrac * (frames - startF) / sr, lenAbs * 0.001]) / rate.abs.max(0.01);
			var env = EnvGen.ar(Env([0, 1, 1, 0], [fadeIn * dur, (1 - fadeIn - fadeOut).max(0) * dur, fadeOut * dur].max(0.0005),
				[inCurve * -0.08, 0, outCurve * 0.08]), doneAction: Select.kr(loop > 0, [2, 0]));
			var loopEnv = EnvGen.kr(Env.asr(0.005, 1, 0.02), gate, doneAction: 2);
			var sig = PlayBuf.ar(nc, buf, rate * BufRateScale.kr(buf), 1, startF + (rate < 0 * (dur * sr)), loop);
			sig = sig * Select.ar(loop > 0, [env, K2A.ar(1)]) * loopEnv * amp;
			Out.ar(out, if(nc == 1) { sig ! 2 } { sig });
		}).add };
	}

	set { |...args| args.pairsDo { |k, v| params[k] = v } }

	// play a (stereo) buffer. inputLoudness / sampleLoudness (dB) for loudness compensation
	play { |buf, inputLoudness, sampleLoudness ...extra|
		var p = params.copy.putPairs(extra);
		var comp = if(inputLoudness.notNil and: { sampleLoudness.notNil }) {
			DKSpectralComp.loudnessGain(inputLoudness, sampleLoudness, p[\loudnessComp])
		} { 1 };
		var name = "dk_sampler%%".format(if(p[\timestretch] > 0) { "_ts" } { "" }, buf.numChannels.clip(1, 2)).asSymbol;
		^Synth(name, [out: out, buf: buf, rate: p[\speed] * 0.01, startFrac: (p[\start] * 0.01).clip(0, 0.5),
			lenFrac: (p[\length] * 0.01).clip(0.001, 1), fadeIn: p[\fadeIn] * 0.01, fadeOut: p[\fadeOut] * 0.01,
			inCurve: p[\inCurve], outCurve: p[\outCurve], loop: p[\loop], amp: p[\gain] * 0.01 * comp,
			startAbs: p[\startAbsolute], lenAbs: p[\lengthAbsolute], pitch: p[\pitch], grainSize: p[\grainSize]],
			server.defaultGroup, \addToHead)
	}
}

// dk.corpusplayer~ : DKSampler for corpus entries (uses the corpus loudness for the compensation)
DKCorpusPlayer : DKSampler {
	var <>corpus;

	*new { |server, corpus, out = 0| ^super.new(server, out).corpus_(corpus) }

	play { |id, inputLoudness ...extra|
		var e = corpus.entry(id) ?? { ^nil };
		^super.play(e[\buffer], inputLoudness, e[\loudness], *extra)
	}
}


// dk.onsettap~ : records every onset as a "tap" (taps slots of tapLength ms), taps can then be played back
// in any order with play(index)
DKOnsetTap {
	var <server, <in, <>out, <taps, <tapLength, <buffer, <synth, <sampler, <count = 0, <>action, oscFunc, uid;

	*new { |server, in, out = 0, taps = 8, tapLength = 250, sensitivity = 50, action|
		^super.new.init(server, in, out, taps, tapLength, sensitivity, action)
	}

	init { |argServer, argIn, argOut, argTaps, argLen, sens, argAction|
		server = argServer ? Server.default; in = argIn; out = argOut; taps = argTaps; tapLength = argLen; action = argAction;
		uid = UniqueID.next;
		sampler = DKSampler(server, out);
		forkIfNeeded {
			var len = (tapLength * 0.001 * server.sampleRate).asInteger;
			in = in ?? { server.options.numOutputBusChannels };
			buffer = Buffer.alloc(server, len * taps, 1);
			server.sync;
			synth = { |sensitivity = 50, freeze = 0, probability = 100, every = 1|
				var sig = InFeedback.ar(in.asBus.index);
				var t = DKProbabilityTrig.ar(DKOnset.ar(sig, sensitivity)[0], probability, every)[0] * (freeze < 0.5);
				var slot = Stepper.ar(t, 0, 0, taps - 1, 1, taps - 1);
				var ph = Sweep.ar(t, SampleRate.ir).min(len);
				// the input is delayed so that the attack before the detection is recorded too
				BufWr.ar(DelayN.ar(sig, 0.02, 0.01), buffer, slot * len + ph.min(len - 1), 0) ;
				SendReply.ar(t, '/dk/tap', slot, uid);
				0
			}.play(server.defaultGroup, [sensitivity: sens], \addToTail);
			oscFunc = OSCFunc({ |m| if(m[2] == uid) { count = count + 1; action.value(m[3].asInteger, this) } }, '/dk/tap', server.addr);
		}
	}

	set { |...args| synth.set(*args) }

	// play tap n (from 0). extra: DKSampler parameters, e.g. \speed, 50
	play { |n ...extra|
		var len = tapLength * 0.001 * server.sampleRate;
		^sampler.play(buffer, nil, nil, \startAbsolute, (n % taps) * len / server.sampleRate * 1000 + 0.001,
			\lengthAbsolute, tapLength, \fadeIn, 5, \fadeOut, 25, *extra)
	}

	free { oscFunc !? { oscFunc.free }; synth !? { synth.free }; buffer !? { buffer.free } }
}
