/*
Data Knot synthesis abstractions for SuperCollider.
Pseudo UGens with the same parameters (names, ranges and defaults) as the Max abstractions.
The sample-level DSP runs in the DataKnotUGens plugin (C++ translations of the gen~ code).

Parameters can be numbers or (control / audio rate) UGens. Like in Max, parameter changes are
smoothed with a short ramp (ramptime, in ms).
*/

DKSynthUtil {
	classvar defs;

	// any trigger / gate / impulse -> single sample audio impulse
	*trig { |t|
		if(t.isNumber) { ^DC.ar(0) };
		^Trig1.ar(if(t.rate == \audio) { t } { K2A.ar(t) }, SampleDur.ir)
	}

	// make sure an output is an audio rate signal (constant 0 when a gain is 0)
	*asAr { |x| ^if(x.isNumber) { DC.ar(x) } { if(x.rate == \audio) { x } { K2A.ar(x) } } }

	// comparisons that work for numbers (-> 0/1) and UGens
	*gt { |x, v| ^if(x.isNumber) { (x > v).binaryValue } { x > v } }
	*lt { |x, v| ^if(x.isNumber) { (x < v).binaryValue } { x < v } }
	*select { |cond, a, b| ^if(cond.isNumber) { if(cond > 0) { b } { a } } { Select.kr(cond, [a, b]) } }

	// [scale] / scale~ with optional exponent (works for numbers and UGens)
	*scale { |x, inLo, inHi, outLo, outHi, expo = 1|
		var t = (x - inLo) / (inHi - inLo);
		if(expo != 1) { t = t.abs.pow(expo) * t.sign };
		^outLo + ((outHi - outLo) * t)
	}

	// parameter smoothing like the line~ ramps of the Max abstractions
	*ramp { |x, ms = 35|
		^if(x.isNumber or: { ms <= 0 }) { x } { x.lag(ms * 0.001) }
	}

	// MSP slide~ with 0 up, `samples` down
	*slideDown { |x, samples|
		^LagUD.ar(x, 0, (samples.max(1) * SampleDur.ir) * 6.9)
	}

	// "scaleOffset": attack/release ramps (ms), scale and offset in %
	*scaleOffset { |x, scale = 100, offset = 0, attack = 0, release = 0|
		^DKRampSmooth.ar(x, attack * 0.001 * SampleRate.ir, release * 0.001 * SampleRate.ir) * (scale * 0.01) + (offset * 0.01)
	}

	// waveshaper by Partice Tarrabia and Bram de Jong
	*tarrabia { |x, amount|
		var k = (2 * amount) / (1 - amount);
		^((1 + k) * x) / (1 + (k * x.abs))
	}

	// MSP overdrive~
	*overdrive { |x, drive = 50|
		^x.sign * (1 - (1 - x.abs.clip(0, 1)).pow(drive))
	}

	// equal power width panning of a left/right pair (0 = mono, 1 = full stereo), as in dk.resonators~
	*widthPan { |left, right, width = 0.5|
		var v1 = width * 0.25 + 0.25, v2 = width * 0.25 + 0.75;
		var pan = { |p| (pi * p.wrap(0, 1)).sin };
		^[
			(right * pan.(0.5 + v1)) + (left * pan.(0.5 + v2)),
			(right * pan.(v1)) + (left * pan.(v2))
		]
	}

	// parameter names and ranges of every synth (from dk_synth_definitions.json)
	*definitions {
		^defs ?? {
			var raw = DKJSON.read(DataKnot.quarkPath +/+ "Data/dk_synth_definitions.json");
			defs = ();
			raw.keysValuesDo { |name, def|
				var ranges = (), ints = Set.new;
				def["ranges"].keysValuesDo { |k, v|
					ranges[k.asSymbol] = v.collect(_.asFloat);
					// integer parameters are written without a decimal point in the json
					if(v.every { |x| x.asString.includes($.).not }) { ints.add(k.asSymbol) };
				};
				defs[name.asSymbol] = (names: def["names"].collect(_.asSymbol), ranges: ranges, ints: ints);
			};
			defs
		}
	}

	// random parameter values for a synth, as dk.randomsynthpreset does: (paramName: value, ...)
	*randomize { |synthName, exclude|
		var def = this.definitions[synthName.asSymbol] ?? { Error("no definition for %".format(synthName)).throw };
		var ev = ();
		def[\names].do { |n|
			var r = def[\ranges][n];
			if(exclude.isNil or: { exclude.includes(n).not }) {
				ev[n] = if(def[\ints].includes(n)) { rrand(r[0].asInteger, r[1].asInteger) } { rrand(r[0], r[1]) };
			}
		};
		^ev
	}
}


// ---------------------------------------------------------------------------------------------
// Oscillators
// ---------------------------------------------------------------------------------------------

// dk.fourses~ : four triangle oscillators bouncing off each other (ciat-lonbarde Fourses inspired)
// returns 12 channels: position A-D, square A-D, trigger A-D
DKFourses {
	*ar { |slopeA = 0, slopeB = 0, slopeC = 0, slopeD = 0, rateA = 0, rateB = 0, rateC = 0, rateD = 0,
		bounds = #[0, 0, 0, 0, 0, 0, 0, 0], upsample = 8, ramptime = 35|
		var r = { |x| DKSynthUtil.ramp(x, ramptime) };
		^DKFoursesCore.ar([slopeA, slopeB, slopeC, slopeD].collect(r), [rateA, rateB, rateC, rateD].collect(r), bounds, upsample)
	}
}

// dk.rungler~ : Rob Hordijk's rungler (two oscillators and a shift register)
// returns triangle A, triangle B, square A, square B, rungler cv
DKRungler {
	*ar { |frequencyA = 0, frequencyB = 0, runglerA = 0, runglerB = 0, pwmA = 0, pwmB = 0, rampA = 0, rampB = 0,
		syncA = 0, syncB = 0, runglerInputA = 0, runglerInputB = 0, upsample = 8, ramptime = 35|
		var r = { |x| DKSynthUtil.ramp(x, ramptime) };
		^DKRunglerCore.ar(r.(frequencyA), r.(frequencyB), r.(runglerA), r.(runglerB), r.(pwmA), r.(pwmB), r.(rampA), r.(rampB),
			syncA, syncB, runglerInputA, runglerInputB, upsample)
	}
}

// dk.mangrove~ : Whimsical Raps Mangrove inspired formant oscillator
// frequency in Hz. constant: 0 = wave, 1 = formant
// returns main (air), square, pwm, saw, sine
DKMangrove {
	*ar { |frequency = 110, formant = 0, barrel = 0, curve = 0, air = 0, constant = 0, sync = 0, airIn = 0, upsample = 8, ramptime = 35|
		var r = { |x| DKSynthUtil.ramp(x, ramptime) };
		^DKMangroveCore.ar(r.(frequency), r.(formant), r.(barrel), r.(curve), r.(air), sync, airIn, constant, upsample)
	}
}

// dk.quantussy~ : ciat-lonbarde Quantussy inspired, five oscillators modulating each other
// returns 20 channels: ramp A-E, sine A-E, square A-E, trigger A-E
DKQuantussy {
	*ar { |frequency = 0, chaos = 0, ramp = 0, curve = 0, rateA = 0, rateB = 0, rateC = 0, rateD = 0, rateE = 0, upsample = 8, ramptime = 35|
		var r = { |x| DKSynthUtil.ramp(x, ramptime) };
		var o = DKQuantussyCore.ar(r.(frequency), r.(chaos), r.(ramp), r.(curve), [rateA, rateB, rateC, rateD, rateE].collect(r), upsample);
		var squares = o[10..14];
		^o ++ squares.collect { |s| (s - Delay1.ar(s)).clip(0, 1) }
	}
}

// dk.justfriends~ : Mannequins Just Friends inspired, 6 (or more) related ramps
// time: base frequency in Hz (10 - 20000), intone: -1 (subharmonics) .. 1 (harmonics)
// range: 0 = sound, 1 = shape (slow). mode: 0 = cycle, 1 = transient (only on trig)
// *ar returns one channel per voice, *mix the (mono) mix
DKJustFriends {
	*ar { |time = 110, intone = 0, ramp = 0, curve = 0, formant = 0, range = 0, mode = 0, trig = 0, numVoices = 6, upsample = 8, ramptime = 35|
		var r = { |x| DKSynthUtil.ramp(x, ramptime) };
		var freqs = this.frequencies(r.(time), r.(intone), range, numVoices);
		var t = if(trig.isNumber) { 0 } { DKSynthUtil.trig(trig) };
		^freqs.collect { |f| DKJustFriendsVoice.ar(f, r.(formant), r.(ramp), r.(curve), mode, t, upsample) }
	}

	*mix { |time = 110, intone = 0, ramp = 0, curve = 0, formant = 0, range = 0, mode = 0, trig = 0, numVoices = 6, upsample = 8, ramptime = 35|
		^this.ar(time, intone, ramp, curve, formant, range, mode, trig, numVoices, upsample, ramptime).sum / numVoices
	}

	// frequency of every voice (the "intone" spread)
	*frequencies { |time, intone, range = 0, numVoices = 6|
		var midi = time.max(0.001).cpsmidi;
		var base = DKSynthUtil.select(DKSynthUtil.gt(range, 0.5), midi, DKSynthUtil.scale(midi, -17, 93, -107, 30)).midicps;
		^(1..numVoices).collect { |n|
			var mul = DKSynthUtil.scale(intone.clip(0, 1), 0, 1, 1, n);
			var div = DKSynthUtil.scale(intone.clip(-1, 0), 0, -1, 1, n);
			base * mul / div
		}
	}
}


// ---------------------------------------------------------------------------------------------
// Exciter (dk.impulsegeneratorcomplex~) used by the physical models
// mode: 0 = onset (triggers only), 1 = realtime (direct audio only), 2 = combined
// returns [to model, impulse out, raw impulse]
// ---------------------------------------------------------------------------------------------
DKExciter {
	*ar { |trig, in = 0, resonance = 9, decay = 54, brightness = 100, sharpness = 3, position = 4, impulse = 100,
		input = 50, impulseOut = 50, mode = 0, inputGain = 100, ramptime = 20|
		var r = { |x| DKSynthUtil.ramp(x, ramptime) };
		var t = DKSynthUtil.trig(trig);
		var imp = DKImpulse.ar(t, r.(decay), r.(brightness) * 0.01, r.(sharpness) * 0.01,
			DKSynthUtil.scale(resonance, 0, 100, 0.05, 2.5), r.(position) * 0.01);
		var raw = imp[1];
		var slideMs = DKSynthUtil.scale(DKSynthUtil.scale(decay, 0, 1000, 100, 0), 0, 100, 5.668934, 0.340136, 0.5);
		var env = DKSynthUtil.slideDown(t, slideMs * 0.001 * SampleRate.ir);
		var onsetOn = DKSynthUtil.lt(mode, 0.5) + DKSynthUtil.gt(mode, 1.5);
		var directOn = DKSynthUtil.gt(mode, 0.5);
		var toModel = (((in * env * r.(input) * 0.01) + (raw * r.(impulse) * 0.01)) * onsetOn)
			+ (in * inputGain * 0.005 * directOn);
		var impOut = imp[0] * r.(impulseOut) * 0.005 * onsetOn;
		^[toModel, impOut, raw].collect { |x| DKSynthUtil.asAr(x) }
	}
}


// ---------------------------------------------------------------------------------------------
// Physical models
// ---------------------------------------------------------------------------------------------

// shared input stage of karplus~ / shaker~ / resonators~ (pluck impulse + enveloped live input)
DKPluckInput {
	*ar { |trig, in, tune, pickup = 33, position = 20, noise = 10, input = 35, impulse = 50, mode = 0, inputGain = 100,
		inputMul = 1, ramptime = 35|
		var r = { |x| DKSynthUtil.ramp(x, ramptime) };
		var t = DKSynthUtil.trig(trig);
		var pluck = DKPluck.ar(t, tune, position * 0.01, noise * 0.01) * r.(impulse) * 0.01;
		var slideMs = DKSynthUtil.scale(pickup, 0, 100, 5.668934, 0.340136, 0.5);
		var env = DKSynthUtil.slideDown(t, slideMs * 0.001 * SampleRate.ir);
		var live = in * env * r.(input) * 0.01 * inputMul;
		var onsetOn = DKSynthUtil.lt(mode, 0.5) + DKSynthUtil.gt(mode, 1.5);
		var directOn = DKSynthUtil.gt(mode, 0.5);
		// [trigger path, direct input path, impulse out]
		^[(pluck + live) * onsetOn, in * inputGain * 0.005 * directOn, pluck + live]
	}
}

// dk.karplus~ : extended Karplus-Strong string. note in MIDI.
// returns [audio, impulse out]
DKKarplus {
	*ar { |trig, note = 60, in = 0, pickup = 33, position = 20, noise = 10, input = 35, impulse = 50,
		damping = 80, a1 = 0, a2 = 0, gain = 100, mode = 0, inputGain = 100, ramptime = 35|
		var r = { |x| DKSynthUtil.ramp(x, ramptime) };
		var ex = DKPluckInput.ar(trig, in, note * DKSynthUtil.scale(pickup, 0, 100, 1.75, 21.75), pickup, position, noise, input, impulse, mode, inputGain, 1, ramptime);
		var string = DKKarplusString.ar(ex[0] + ex[1], note.midicps, r.(damping) * 0.01, r.(a1) * -0.01, r.(a2) * 0.01);
		^[string * r.(gain) * 0.01, ex[2]]
	}
}

// dk.shaker~ : PhISEM maraca / shaker model. returns [left, right, impulse out]
DKShaker {
	*ar { |trig, in = 0, sustain = 50, frequency = 3200, objects = 25, pickup = 33, position = 20, noise = 10,
		input = 35, impulse = 50, gain = 100, mode = 0, inputGain = 100, ramptime = 35|
		var r = { |x| DKSynthUtil.ramp(x, ramptime) };
		var ex = DKPluckInput.ar(trig, in, DKSynthUtil.scale(pickup, 0, 100, 100, 1200), pickup, position, noise, input, impulse, mode, inputGain, 3, ramptime);
		var sh = DKShakerCore.ar(ex[0] + ex[1], (sustain * 0.01).clip(0, 1), frequency, objects.round);
		^(sh * r.(gain) * 0.001) ++ [ex[2]]
	}
}

// dk.snare~ : ciat-lonbarde (Plumbutter) snare inspired. decay -1..1
// returns [audio, random impulses, gate, bouncing ramp (0-1), noise]
DKSnare {
	*noise {
		var w = WhiteNoise.ar;
		var x = (w * PinkNoise.ar) + (w * 0.4);
		^x - OnePole.ar(x, exp(-2pi * 100 * SampleDur.ir))
	}

	*ar { |trig, decay = 0, gain = 100, scale = 100, offset = 0, attack = 0, release = 0, ramptime = 35|
		var r = { |x| DKSynthUtil.ramp(x, ramptime) };
		var t = DKSynthUtil.trig(trig);
		var noise = this.noise;
		var d = r.(decay);
		var downMs = DKSynthUtil.scale(d, -1, 1, 80, 1350, 1.985);
		var env = DKTwist.ar(DKRampSmooth.ar(t, 0, downMs * 0.001 * SampleRate.ir), 0.32);
		var core = DKSnareCore.ar(noise, d);
		var so = { |x| DKSynthUtil.scaleOffset(x, scale, offset, attack, release) };
		^[noise * env * r.(gain) * 0.01, so.(core[0]), so.(core[0] > 0), so.(core[1] * 0.5 + 0.5), noise]
	}
}

// dk.ultrasound~ : Plumbutter "ultrasound" switched capacitor filter (all parameters -1..1)
DKUltrasound {
	*ar { |in = 0, frequency = 0, q = -1, capacitor = 1, noise = -1, ramptime = 35|
		var r = { |x| DKSynthUtil.ramp(x, ramptime) };
		var x = in + (DKSnare.noise * DKSynthUtil.scale(r.(noise), -1, 1, 0, 0.05));
		^DKUltrasoundCore.ar(x,
			DKSynthUtil.scale(r.(frequency), -1, 1, 3.486821, 135.076232).midicps,
			DKSynthUtil.scale(r.(q), -1, 1, 50.369508, 135.076232).midicps,
			DKSynthUtil.scale(r.(capacitor), -1, 1, 0, 1))
	}
}

// dk.gongue~ : ciat-lonbarde Gongue inspired resonant drum (frequency, q, pace -1..1)
// pace = minimum time between hits. returns [audio, impulse out, paced trigger, mid trigger, ramp cv]
DKGongue {
	*ar { |trig, in = 0, frequency = 0, q = 0, pace = 0, gain = 100,
		resonance = 100, decay = 25, brightness = 0.75, sharpness = 100, position = 4, impulse = 100, input = 50, impulseOut = 50,
		mode = 0, inputGain = 100, scale = 100, offset = 0, attack = 0, release = 0, ramptime = 35|
		var r = { |x| DKSynthUtil.ramp(x, ramptime) };
		var f = r.(frequency), qq = r.(q);
		var durSec = DKSynthUtil.scale(r.(pace), -1, 1, 30, 13000, 2.45) * 0.001;
		var busy = Trig1.ar(DKSynthUtil.trig(trig), durSec);
		var paced = HPZ1.ar(busy) > 0;
		var ramp = Sweep.ar(paced, 1 / durSec).clip(0, 1) * busy;
		var mid = HPZ1.ar(ramp > 0.5) > 0;
		var ex = DKExciter.ar(paced, in, resonance, decay, brightness, sharpness, position, impulse, input, impulseOut, mode, inputGain);
		var low = DKSVF.ar(ex[0] * 2, DKSynthUtil.scale(f, -1, 1, 23, 97).midicps, DKSynthUtil.scale(qq, -1, 1, 30, 5000, 6.14))[0];
		var comp = DKSynthUtil.scale(f * 0.5 + 0.5, 0, 1, 3.5, 0.8, 0.01);
		var amt = qq.clip(0, 1).pow(5) * 0.6;
		var shaped = DKSynthUtil.tarrabia(low * comp, amt) * DKSynthUtil.scale(amt, 0, 0.6, 1, 0.6, 0.3);
		^[shaped * r.(gain) * 0.01, ex[1], paced, mid, DKSynthUtil.scaleOffset(ramp, scale, offset, attack, release)]
	}
}

// dk.avdog~ : AV Dog inspired synth voice (pitch, rate, q -1..1)
// returns [left, right, impulse out, cv left, cv right]
DKAVDog {
	*ar { |trig, in = 0, pitch = 0, rate = 0, q = 0, gain = 100,
		resonance = 100, decay = 25, brightness = 0.75, sharpness = 100, position = 4, impulse = 100, input = 50, impulseOut = 50,
		mode = 0, inputGain = 100, scale = 100, offset = 0, attack = 0, release = 0, ramptime = 35|
		var r = { |x| DKSynthUtil.ramp(x, ramptime) };
		var p = r.(pitch), rt = r.(rate);
		var phase = Phasor.ar(0, DKSynthUtil.scale(p, -1, 1, 45, 105.389, 1.01).midicps * SampleDur.ir, 0, 1);
		var osc = DKSquine.ar(phase, DKSynthUtil.scale(p, -1, 1, 0.8, 0.05, 0.8))[1];
		var ex = DKExciter.ar(trig, in, resonance, decay, brightness, sharpness, position, impulse, input, impulseOut, mode, inputGain);
		var ping = DKSVF.ar(ex[0] * 2, DKSynthUtil.scale(rt, -1, 1, -52.918, 5.31).midicps, DKSynthUtil.scale(r.(q), -1, 1, 0.7, 5, 3.105))[0];
		var od = DKSynthUtil.overdrive(ping * 5, 50) * 0.2;
		var coef = exp(-2pi * DKSynthUtil.scale(rt, -1, 1, 5, 20) * SampleDur.ir);
		var envL = OnePole.ar(od.neg.clip(0, 1).pow(0.25), coef);
		var envR = OnePole.ar(od.clip(0, 1).pow(0.25), coef);
		var g = r.(gain) * 0.01;
		^[osc * envL * g, osc * envR * g, ex[1],
			DKSynthUtil.scaleOffset(envL, scale, offset, attack, release), DKSynthUtil.scaleOffset(envR, scale, offset, attack, release)]
	}
}

// dk.waveguidesnare~ : physical model of a snare (tuning, rattle, damping 0-100)
// returns [left, right, impulse out]
DKWaveguideSnare {
	*ar { |trig, in = 0, tuning = 50, rattle = 50, damping = 50, gain = 100,
		resonance = 9, decay = 54, brightness = 100, sharpness = 3, position = 4, impulse = 100, input = 50, impulseOut = 0,
		mode = 0, inputGain = 100, ramptime = 20|
		var r = { |x| DKSynthUtil.ramp(x, ramptime) };
		var ex = DKExciter.ar(trig, in, resonance, decay, brightness, sharpness, position, impulse, input, impulseOut, mode, inputGain);
		var core = DKWaveguideSnareCore.ar(ex[0] * 10, f5: DKSynthUtil.scale(r.(tuning), 0, 100, 5, 0.6),
			damp: r.(damping) * 0.0099, rattle: r.(rattle) * 0.006);
		^(core * r.(gain) * 0.01 + ex[1]) ++ [ex[1]]
	}
}

// dk.waveguidemesh~ : physical model of a vibrating membrane (3 x 6-port waveguide mesh)
// reflectMode: 0 = none, 1 = lowpass, 2 = nonlinear allpass, 3 = both. node1-3: delay lengths in samples
// returns [left, right, impulse out]
DKWaveguideMesh {
	*ar { |trig, in = 0, reflect = 99, reflectMode = 1, damping = 47, a1 = 4, a2 = 1, node1 = 61.42857, node2 = 127.14286, node3 = 194.285721, gain = 100,
		resonance = 9, decay = 54, brightness = 100, sharpness = 3, position = 4, impulse = 100, input = 50, impulseOut = 50,
		mode = 0, inputGain = 100, ramptime = 20|
		var r = { |x| DKSynthUtil.ramp(x, ramptime) };
		var ex = DKExciter.ar(trig, in, resonance, decay, brightness, sharpness, position, impulse, input, impulseOut, mode, inputGain);
		var core = DKWaveguideMeshCore.ar(ex[0], DKSynthUtil.scale(r.(reflect), 0, 100, -0.05, -0.999999),
			r.(node1), r.(node2), r.(node3), reflectMode, damping * 0.01,
			DKSynthUtil.scale(a1, 0, 100, 0, -0.5), DKSynthUtil.scale(a2, 0, 100, 0, 0.5));
		var lim = Limiter.ar(core * r.(gain) * 0.12, 0.99, 0.002);
		^(lim + ex[1]) ++ [ex[1]]
	}
}

// dk.resonators~ : bank of resonant filters (up to 2048) playing a model (see DKResonatorModel)
// returns [left, right, impulse out]
DKResonators {
	*ar { |trig, model, in = 0, gain = 100, pickup = 33, position = 20, noise = 10, input = 35, impulse = 50,
		duration = 100, width = 50, mode = 0, inputGain = 100, ramptime = 35|
		var r = { |x| DKSynthUtil.ramp(x, ramptime) };
		var ex = DKPluckInput.ar(trig, in, DKSynthUtil.scale(pickup, 0, 100, 100, 1200), pickup, position, noise, input, impulse, mode, inputGain, 3, ramptime);
		var excite = (ex[0] * (r.(gain) * 2)) + (ex[1] * 500);
		var qScale = DKSynthUtil.select(DKSynthUtil.gt(duration, 100), DKSynthUtil.scale(duration, 10, 100, 0.1, 0.3), DKSynthUtil.scale(duration, 100, 500, 0.3, 4));
		var level = DKSynthUtil.select(DKSynthUtil.gt(duration, 100), DKSynthUtil.scale(duration, 10, 100, 0.5, 1), DKSynthUtil.scale(duration, 100, 500, 1, 3));
		var bank = DKResonBank.ar(excite, model.asUGenInput, BufFrames.kr(model) / 3, qScale) * level;
		^DKSynthUtil.widthPan(bank[0], bank[1], r.(width) * 0.01) ++ [ex[2]]
	}
}

// models for DKResonators: the 84 models of dk.resonators~ or a "Resonator Model Analysis" .json
// the buffer holds (frequency, gain, q) triplets
DKResonatorModel {
	classvar <models;

	*names { ^this.prModels.keys.asArray.sort }

	*prModels {
		^models ?? {
			var raw = DKJSON.read(DataKnot.quarkPath +/+ "Data/resonator_models.json");
			models = ();
			raw["models"].keysValuesDo { |k, v| models[k.asSymbol] = v.collect(_.asFloat) };
			models
		}
	}

	// triplets (freq, gain, decayrate) -> (freq, gain, q) as dk.resonators~ maps them
	*toBuffer { |triplets|
		^triplets.clump(3).collect { |t| [t[0], t[1], DKSynthUtil.scale(t[2].abs, 0, 20, 4000, 200)] }.flatten
	}

	// returns a Buffer (load is async: use it once the server has received it)
	*load { |server, name = \bass, action|
		var triplets = this.prModels[name.asSymbol] ?? { Error("DKResonatorModel: no model %".format(name)).throw };
		^Buffer.loadCollection(server ? Server.default, this.toBuffer(triplets), 1, action)
	}

	*read { |server, path, action|
		var raw = DKJSON.read(path);
		var triplets = raw["model"].collect(_.asFloat);
		^Buffer.loadCollection(server ? Server.default, this.toBuffer(triplets), 1, action)
	}

	*fromTriplets { |server, triplets, action|
		^Buffer.loadCollection(server ? Server.default, this.toBuffer(triplets), 1, action)
	}
}

// dk.lpg~ : vactrol low pass gate. returns [audio, vactrol envelope]
DKLPG {
	*ar { |in, trig, duration = 500, vcaness = 0, offset = 0, lowpass = 0, resonance = 0, nonlinear = 0, offsetMute = 1, upsample = 8|
		var r = { |x, ms| DKSynthUtil.ramp(x, ms) };
		var t = if(trig.isNumber) { DC.ar(trig) } { if(trig.rate == \audio) { trig } { K2A.ar(trig) } };
		^DKLPGCore.ar(in, t, r.(duration, 50), r.(vcaness, 50), r.(offset, 20), lowpass, r.(resonance, 50), nonlinear, offsetMute, upsample)
	}
}
