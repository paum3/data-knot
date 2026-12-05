/*
Data Knot CV processing for SuperCollider: ports of dk.triggershape~, dk.cvonset~, dk.cvgate~,
dk.cvscatter~, dk.cvsmear~, dk.cvcross~ and dk.cvcontrollers~. All are pseudo UGens working on
(slow) control signals at audio rate, e.g. from a CV input (SoundIn), a sensor, or another UGen.
Times are in ms, scale / offset in %.
*/

// dk.triggershape~ : attack / hold / release envelope from a trigger or gate
DKTriggerShape {
	*ar { |trig, attack = 0, hold = 0, release = 200, curve = 75, attackCurve = 0, releaseCurve = 0, scale = 100, offset = 0|
		var t = DKSynthUtil.asAr(trig);
		var sr = SampleRate.ir;
		var len = ((attack + hold) * 0.001).max(SampleDur.ir);
		var gate = Trig1.ar(t > 0, len).max(t > 0);
		var bypass = DKSynthUtil.gt((attack.abs + hold.abs + release.abs), 0);
		var env = DKRampSmooth.ar(gate, attack * 0.001 * sr, release * 0.001 * sr);
		var c = DKSynthUtil.scale(curve, 100, -100, -0.8, 0.8);
		var up = (attackCurve * 0.01) + c, down = (releaseCurve * 0.01) - c;
		var rising = HPZ1.ar(env) > 0;
		var shaped = DKTwist.ar(env, Select.ar(rising, [K2A.ar(down), K2A.ar(up)]));
		var sig = if(bypass.isNumber) { if(bypass > 0) { shaped } { gate } } { Select.ar(bypass, [gate, shaped]) };
		^sig * (scale * 0.01) + (offset * 0.01)
	}
}

// dk.cvonset~ : onset detection on CV (difference between a fast and a slow envelope follower)
// returns [trigger, trigger (shaped), gate (shaped), direction change (shaped), direction (0/1)]
DKCVOnset {
	*ar { |in, sensitivity = 75, slew = 10, lockout = 35, attack = 0, hold = 0, release = 0, curve = 0, scale = 100, offset = 0|
		var sr = SampleRate.ir, m = DataKnot.srMultiplierIr;
		var x = DKRampSmooth.ar(DKSynthUtil.asAr(in), slew * 0.001 * sr, slew * 0.001 * sr);
		var fast = DKRampSmooth.ar(x, 5 * m, 2205 * m);
		var slow = DKRampSmooth.ar(x, 4410 * m, 4410 * m);
		var diff = (fast - slow).abs;
		var on = DKSynthUtil.scale(sensitivity, 0, 100, 0.5, 0.008);
		var trig, gate, d, dir, dirChange;
		#trig, gate = DKSchmitt.ar(diff, on, 0.01, lockout);
		d = HPZ1.ar(x);
		dir = Latch.ar((d > 0) * 2 - 1, d.abs > 0);
		dirChange = HPZ1.ar(dir).abs > 0;
		^[
			trig,
			DKTriggerShape.ar(trig, attack, hold, release, curve, 0, 0, scale, offset),
			DKTriggerShape.ar(gate, attack, hold, release, curve, 0, 0, scale, offset),
			DKTriggerShape.ar(dirChange, attack, hold, release, curve, 0, 0, scale, offset),
			dir > 0
		]
	}

	// the onsets the other CV objects use: gateMode 0 = threshold (onsets), 1 = direction changes
	*triggers { |in, gateMode = 0, sensitivity = 75, lockout = 100|
		var o = this.ar(in, sensitivity, 0, lockout);
		^Select.ar(gateMode.clip(0, 1), [o[0], HPZ1.ar(o[4]).abs > 0])
	}
}

// dk.cvgate~ : sends the CV to one of two outputs, switching on every onset / direction change
// returns [main, secondary]
DKCVGate {
	*ar { |in, gateMode = 0, sensitivity = 75, lockout = 100, slew = 10, attack = 10, release = 100, scale = 100, offset = 0|
		var sr = SampleRate.ir;
		var x = DKRampSmooth.ar(DKSynthUtil.asAr(in), slew * 0.001 * sr, slew * 0.001 * sr);
		var t = DKCVOnset.triggers(x, gateMode, sensitivity, lockout);
		var idx = PulseCount.ar(t) % 2;
		^[x * (idx < 0.5), x * (idx > 0.5)].collect { |c|
			DKRampSmooth.ar(c, attack * 0.001 * sr, release * 0.001 * sr) * (scale * 0.01) + (offset * 0.01)
		}
	}
}

// dk.cvscatter~ : sends the CV to a different channel of a multichannel output on every onset
// direction: 0 = forward, 1 = reverse, 2 = random. trig: optional manual trigger
// returns [channels (Array of numChans), channel index, trigger, gate]
DKCVScatter {
	*ar { |in, trig = 0, numChans = 8, scatterMode = 0, direction = 0, sensitivity = 75, lockout = 100, slew = 10,
		attack = 25, release = 50, scale = 100, offset = 0|
		var sr = SampleRate.ir;
		var x = DKRampSmooth.ar(DKSynthUtil.asAr(in), slew * 0.001 * sr, slew * 0.001 * sr);
		var onsets = DKCVOnset.ar(x, sensitivity, 0, lockout);
		var t = (DKCVOnset.triggers(x, scatterMode, sensitivity, lockout) + DKSynthUtil.trig(trig)).clip(0, 1);
		var step = Select.kr(direction.clip(0, 1), [1, -1]);
		var seq = Stepper.ar(t, 0, 0, numChans - 1, step);
		var rnd = TIRand.ar(0, numChans - 1, t);
		var idx = Select.ar(DKSynthUtil.gt(direction, 1.5), [seq, rnd]);
		var chans = numChans.collect { |i|
			DKRampSmooth.ar(x * (idx |==| i), attack * 0.001 * sr, release * 0.001 * sr) * (scale * 0.01) + (offset * 0.01)
		};
		^[chans, idx, t, onsets[2] > 0]
	}
}

// dk.cvsmear~ : "smears" the CV across the channels of a multichannel output (position follows the value)
// polarity: 0 = unipolar (0..1), 1 = bipolar (-1..1). mode: 0 = step, 1 = smooth
// returns an Array of numChans channels
DKCVSmear {
	*ar { |in, numChans = 4, polarity = 0, mode = 0, curve = 0, attack = 25, release = 250, slew = 10, scale = 100, offset = 0|
		var sr = SampleRate.ir;
		var x = DKRampSmooth.ar(DKSynthUtil.asAr(in), slew * 0.001 * sr, slew * 0.001 * sr);
		var lo = DKSynthUtil.select(polarity, 0, -1);
		var norm = ((x - lo) / (1 - lo)).clip(0, 1).pow(32 ** (curve * 0.01));
		var pos = (norm * numChans).abs;
		var p = Select.ar(DKSynthUtil.gt(mode, 0.5), [pos.trunc.min(numChans - 1), pos.min(numChans - 1)]);
		var v = x + lo.abs;
		^numChans.collect { |i|
			var w = (1 - (p - i).abs).clip(0, 1);
			(DKRampSmooth.ar(v * w, attack * 0.001 * sr, release * 0.001 * sr) - (lo.abs * w)) * (scale * 0.01) + (offset * 0.01)
		}
	}
}

// dk.cvcross~ : crossover filter separating slow (low) and fast (high) movements. returns [low, high]
DKCVCross {
	*ar { |in, frequency = 10, slew = 15, attack = 25, release = 50, scale = 100, offset = 0|
		var sr = SampleRate.ir;
		var x = DKRampSmooth.ar(DKSynthUtil.asAr(in), slew * 0.001 * sr, slew * 0.001 * sr);
		var low = LPF.ar(LPF.ar(x, frequency), frequency);
		var high = x - low;
		^[low, high].collect { |c| DKRampSmooth.ar(c, attack * 0.001 * sr, release * 0.001 * sr) * (scale * 0.01) + (offset * 0.01) }
	}
}

// dk.cvcontrollers~ : meta-parameters from the onsets / direction changes of a CV
// onsetMode: 0 = threshold, 1 = direction. returns [speed (activity), distance, time, velocity, direction]
DKCVControllers {
	*ar { |in, onsetMode = 1, sensitivity = 75, lockout = 100, slew = 10, polarity = 0, speedSlew = 4410,
		attack = 25, release = 50, scale = 100, offset = 0|
		var sr = SampleRate.ir;
		var src = DKSynthUtil.asAr(in);
		var lo = DKSynthUtil.select(polarity, 0, -1);
		var x = DKRampSmooth.ar((src - lo) / (1 - lo), slew * 0.001 * sr, slew * 0.001 * sr);
		var onsets = DKCVOnset.ar(x, sensitivity, 0, lockout);
		var t = DKCVOnset.triggers(x, onsetMode, sensitivity, lockout);
		var ms = Latch.ar(Sweep.ar(Delay1.ar(t), 1000), t);
		var time = DKSynthUtil.scale(ms, 20, 1000, 1, 0).clip(0, 1);
		var val = Latch.ar(x, t);
		var dist = (val - Latch.ar(Delay1.ar(val), t)).abs.clip(0, 1);
		var vel = ((dist * 100) / ms.max(1)).clip(0, 1);
		var speed = LagUD.ar(DKRampSmooth.ar(time * t, 0, 4410) > (speedSlew * 0.2 / 4410).min(0.99),
			speedSlew * 0.5 / sr, speedSlew / sr);
		var so = { |c| DKSynthUtil.scaleOffset(c, scale, offset, attack, release) };
		^[so.(speed), so.(dist), so.(time), so.(vel), so.(onsets[4])]
	}
}
