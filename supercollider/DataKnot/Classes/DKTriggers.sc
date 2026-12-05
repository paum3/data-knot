/*
Data Knot trigger / envelope processing on the server: ports of dk.triggerbounce~, dk.triggercloud~,
dk.triggerdelay~, dk.triggerlength~, dk.ramp~, dk.envelope~ and the signal side of dk.probability~.
Inputs are triggers or gates (audio or control rate), outputs are audio rate.
*/

// dk.triggerbounce~ : a bouncing ball pattern of triggers after each input
// duration (ms), bounces and curve (-100 speeding up .. 100 slowing down) are set when the SynthDef is built
// returns [triggers, done trigger]
DKTriggerBounce {
	*ar { |trig, duration = 400, bounces = 12, curve = 70|
		var t = DKSynthUtil.trig(trig);
		var n = bounces.asInteger.max(1);
		var times = (0..n).collect { |i| (i / n).lincurve(0, 1, 0, 1, curve * -0.08) } * duration * 0.001;
		var intervals = times.differentiate.drop(1).max(0.0005);
		var window = Trig1.ar(t, duration * 0.001 + 0.002);
		var trigs = TDuty.ar(Dseq(intervals, 1), t, Dseq(1 ! n, 1)) * window;
		var done = TDelay.ar(t, duration * 0.001);
		^[trigs, done]
	}
}

// dk.triggercloud~ : a flurry of random triggers after each input
// activity: density (%), rate: duration of the cloud (ms). returns [triggers, done trigger]
DKTriggerCloud {
	*ar { |trig, activity = 40, rate = 200|
		var t = DKSynthUtil.trig(trig);
		var dur = rate * 0.001;
		var window = Trig1.ar(t, dur);
		var density = activity.linexp(0, 100, 2, 200);
		^[Dust.ar(density) * window, TDelay.ar(t, dur)]
	}
}

// dk.triggerdelay~ : echoes of the incoming triggers. delay (ms), feedback (% chance of every repeat)
// range (%): random variation of the delay time. returns [triggers, dry + echoes]
DKTriggerDelay {
	*ar { |trig, delay = 125, feedback = 10, range = 0|
		var t = DKSynthUtil.trig(trig);
		var d = (delay * 0.001 * (1 + (LFNoise0.kr(10) * range * 0.01))).clip(0.002, 4);
		var fb = (feedback * 0.01).clip(0, 0.9999);
		// echoes of the impulse: the k-th echo has amplitude fb^k, and is kept with that probability
		var echo = CombN.ar(t, 4, d, d * log(0.001) / log(fb.max(1e-4))) * DKSynthUtil.gt(fb, 0);
		var on = echo > 1e-6;
		var kept = on * (echo > TRand.ar(0, 1, on));
		^[kept, (t + kept).clip(0, 1)]
	}
}

// dk.triggerlength~ : lengthens triggers / gates by `length` %
DKTriggerLength {
	*ar { |trig, length = 150, minLength = 10|
		var g = DKSynthUtil.asAr(trig) > 0;
		var rise = HPZ1.ar(g) > 0;
		var dur = Latch.ar(Sweep.ar(rise), HPZ1.ar(g) < 0);
		var target = (dur.max(minLength * 0.001) * (1 + (length * 0.01)));
		^Trig1.ar(rise, Latch.ar(target, rise).max(minLength * 0.001 * (1 + (length * 0.01)))).max(g)
	}
}

// dk.ramp~ : ramps started by onsets. returns [forwards, backwards, palindrome, position]
DKRampTrig {
	*ar { |trig, duration = 5000, loop = 0, retrigger = 1|
		var t = DKSynthUtil.trig(trig);
		var dur = duration.max(1) * 0.001;
		var busy = Trig1.ar(t, dur);
		var start = Select.ar(DKSynthUtil.gt(retrigger, 0.5), [HPZ1.ar(busy) > 0, t]);
		var raw = Sweep.ar(start, 1 / dur);
		var pos = Select.ar(DKSynthUtil.gt(loop, 0.5), [raw.clip(0, 1), raw.wrap(0, 1)]);
		^[pos, 1 - pos, 1 - ((pos * 2) - 1).abs, pos]
	}
}

// dk.envelope~ : envelope follower with gate and inverted gate outputs
// mode: 0 none, 1 fold, 2 wrap, 3 clip (when the envelope exceeds 1). returns [envelope, gate, inverted gate]
DKEnvelope {
	*ar { |in, attack = 5, decay = 200, linear = 0, scale = 100, offset = 0, mode = 0, slew = 0,
		threshold = -20, hold = 20, attackGate = 0, decayGate = 40, depth = 100, invert = 1, invertOffset = 0|
		var sr = SampleRate.ir, ms = sr * 0.001;
		var x = in.abs;
		var follow = { |sig, up, down|
			if(linear.isNumber) {
				if(linear > 0) { DKRampSmooth.ar(sig, up, down) } { LagUD.ar(sig, up / sr * 6.9, down / sr * 6.9) }
			} { Select.ar(linear > 0, [LagUD.ar(sig, up / sr * 6.9, down / sr * 6.9), DKRampSmooth.ar(sig, up, down)]) }
		};
		var env = follow.(x, attack * ms, decay * ms) * (scale * 0.01) + (offset * 0.01);
		var shaped = Select.ar(mode.clip(0, 3), [env, env.fold(0, 1), env.wrap(0, 1), env.clip(0, 1)]);
		var out = DKRampSmooth.ar(shaped, slew * ms, slew * ms);
		var g0 = (out / threshold.dbamp).clip(0, 1);
		var held = DKRampSmooth.ar(g0 >= 1, 0, hold * ms);
		var g = ((held > 0) + DKSynthUtil.scale(depth, 0, 100, 1, 0)).clip(0, 1);
		var gate = follow.(g, attackGate * ms, decayGate * ms);
		var inv = Select.ar(DKSynthUtil.gt(invert, 0.5), [follow.(1 - g, attackGate * ms, decayGate * ms), 1 - gate]);
		^[out, gate, (inv + (invertOffset * 0.01)).clip(0, 1)]
	}
}

// signal side of dk.probability~ : lets `probability` % of the triggers through, and only every nth one
// returns [passed, not passed]
DKProbabilityTrig {
	*ar { |trig, probability = 100, every = 1|
		var t = DKSynthUtil.trig(trig);
		var nth = PulseDivider.ar(t, every.max(1), every.max(1) - 1);
		var pass = CoinGate.ar(probability * 0.01, nth);
		^[pass, (t - pass).clip(0, 1)]
	}
}
