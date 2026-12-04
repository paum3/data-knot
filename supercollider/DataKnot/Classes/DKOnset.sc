/*
DKInputFilter / DKSchmitt / DKOnset
Port of dk.onset~ (amplitude based onset detection, tuned for low latency)
*/

// Optional pre-filtering of the input used by Data Knot's "input" modes:
// 0 = unfiltered, 1 = 5k bump for a Sensory Percussion sensor, 2 = contact mic / drum trigger
DKInputFilter {

	*ar { |in, mode = 0|
		var sensor, contact;
		if(mode.isNumber) {
			^case
			{ mode == 1 } { this.sensor(in) }
			{ mode == 2 } { this.contactMic(in) }
			{ in }
		};
		sensor = this.sensor(in);
		contact = this.contactMic(in);
		^Select.ar(mode.clip(0, 2), [in, sensor, contact])
	}

	// pick the coefficient row for the running sample rate
	*prCoeffs { |table|
		var rates = table.collect(_.key);
		var mids = rates.drop(-1) + rates.drop(1) * 0.5;
		var sr = SampleRate.ir;
		var index = mids.collect { |m| sr > m }.sum;
		var rows = table.collect(_.value);
		^rows[0].size.collect { |i| Select.kr(index, rows.collect(_[i])) }
	}

	// Max's biquad~ uses y = a0x + a1x1 + a2x2 - b1y1 - b2y2, SOS adds the feedback terms
	*prBiquad { |in, a0, a1, a2, b1, b2|
		^SOS.ar(in, a0, a1, a2, b1.neg, b2.neg)
	}

	*sensor { |in|
		var c = this.prCoeffs(DataKnot.sensorCoeffs);
		^this.prBiquad(in, *c)
	}

	*contactMic { |in|
		var c = this.prCoeffs(DataKnot.contactMicCoeffs);
		var sig = this.prBiquad(in, *c[0..4]);
		^this.prBiquad(sig, *c[5..9])
	}
}


// Schmitt trigger with a lockout, equivalent to the gen~ code inside dk.onset~
// returns [trigger, gate] (audio rate)
DKSchmitt {
	*ar { |in, onThreshold = 19, offThreshold = 8, lockout = 30|
		var state = Schmidt.ar(in, offThreshold, onThreshold);
		var rising = HPZ1.ar(state) > 0;
		var falling = HPZ1.ar(state) < 0;
		var locked = Trig1.ar(rising, (lockout * 0.001).max(SampleDur.ir));
		var trig = HPZ1.ar(locked) > 0;
		var gate = SetResetFF.ar(trig, falling);
		^[trig, gate]
	}
}


// Amplitude based onset detection (dk.onset~)
// returns [trigger, gate] as audio rate signals
DKOnset {

	*ar { |in, sensitivity = 50, floor = -70, lockout = 30, inputMode = 0, highPassFreq = 2000, onThreshold, offThreshold|
		var feature = this.feature(in, floor, inputMode, highPassFreq);
		var th = DataKnot.sensitivityToThresholds(sensitivity);
		^DKSchmitt.ar(feature, onThreshold ? th[0], offThreshold ? th[1], lockout)
	}

	*trig { |in, sensitivity = 50, floor = -70, lockout = 30, inputMode = 0, highPassFreq = 2000|
		^this.ar(in, sensitivity, floor, lockout, inputMode, highPassFreq)[0]
	}

	// the differential envelope used for detection (fast envelope - slow envelope, in dB)
	*feature { |in, floor = -70, inputMode = 0, highPassFreq = 2000|
		var mult = DataKnot.srMultiplierIr;
		var sig = DKInputFilter.ar(in, inputMode);
		^FluidAmpFeature.ar(sig,
			fastRampUp: 3 * mult, fastRampDown: 383 * mult,
			slowRampUp: 2205 * mult, slowRampDown: 2205 * mult,
			floor: floor.clip(-120, 0), highPassFreq: highPassFreq
		)
	}
}
