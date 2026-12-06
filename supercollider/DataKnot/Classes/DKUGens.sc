/*
Low level UGens of the DataKnotUGens plugin (C++ translations of the gen~ cores of Data Knot).
You normally use the higher level classes (DKFourses, DKRungler, DKKarplus...) that take the same
parameters as the Max abstractions. See the DataKnot guide.
*/

DKRampSmooth : UGen {
	*ar { |in, rampUp = 0, rampDown = 0| ^this.multiNew('audio', in, rampUp, rampDown) }
	*kr { |in, rampUp = 0, rampDown = 0| ^this.multiNew('control', in, rampUp, rampDown) }
}

DKTwist : UGen {
	*ar { |in, curve = 0| ^this.multiNew('audio', in, curve) }
	*kr { |in, curve = 0| ^this.multiNew('control', in, curve) }
}

DKMultiOut : MultiOutUGen {
	*numOuts { ^1 }
	init { |...theInputs| inputs = theInputs; ^this.initOutputs(this.class.numOuts, rate) }
}

DKFoursesCore : DKMultiOut {
	*numOuts { ^12 }
	*ar { |slopes, rates, bounds, upsample = 8|
		^this.multiNewList(['audio'] ++ slopes.asArray ++ rates.asArray ++ bounds.asArray ++ [upsample])
	}
}

DKRunglerCore : DKMultiOut {
	*numOuts { ^5 }
	*ar { |freqA = 0, freqB = 0, runglerA = 0, runglerB = 0, pwmA = 0, pwmB = 0, rampA = 0, rampB = 0, syncA = 0, syncB = 0, runglerInputA = 0, runglerInputB = 0, upsample = 8|
		^this.multiNew('audio', freqA, freqB, runglerA, runglerB, pwmA, pwmB, rampA, rampB, syncA, syncB, runglerInputA, runglerInputB, upsample)
	}
}

DKMangroveCore : DKMultiOut {
	*numOuts { ^5 }
	*ar { |freq = 220, formant = 0, barrel = 0, curve = 0, air = 0, sync = 0, airIn = 0, constant = 0, upsample = 8|
		^this.multiNew('audio', freq, formant, barrel, curve, air, sync, airIn, constant, upsample)
	}
}

DKQuantussyCore : DKMultiOut {
	*numOuts { ^15 }
	*ar { |frequency = 0, chaos = 0, ramp = 0, curve = 0, rates = #[0, 0, 0, 0, 0], upsample = 8|
		^this.multiNewList(['audio', frequency, chaos, ramp, curve] ++ rates.asArray ++ [upsample])
	}
}

DKJustFriendsVoice : UGen {
	*ar { |freq = 110, formant = 0, ramp = 0, curve = 0, mode = 0, trig = 0, upsample = 8|
		^this.multiNew('audio', freq, formant, ramp, curve, mode, trig, upsample)
	}
}

DKLPGCore : DKMultiOut {
	*numOuts { ^2 }
	*ar { |in, trig = 0, duration = 500, vcaness = 0, offset = 0, lowpass = 0, resonance = 0, nonlinear = 0, offsetMute = 1, upsample = 8|
		^this.multiNew('audio', in, trig, duration, vcaness, offset, lowpass, resonance, nonlinear, offsetMute, upsample)
	}
}

DKKarplusString : UGen {
	*ar { |excite, freq = 261.6, damping = 0.8, a1 = 0, a2 = 0| ^this.multiNew('audio', excite, freq, damping, a1, a2) }
}

DKPluck : UGen {
	*ar { |trig, tune = 500, position = 0.2, noise = 0.1| ^this.multiNew('audio', trig, tune, position, noise) }
}

DKShakerCore : DKMultiOut {
	*numOuts { ^2 }
	*ar { |excite, sustain = 0.5, freq = 3200, objects = 25| ^this.multiNew('audio', excite, sustain, freq, objects) }
}

DKSnareCore : DKMultiOut {
	*numOuts { ^2 }
	*ar { |noise, decay = 0| ^this.multiNew('audio', noise, decay) }
}

DKUltrasoundCore : UGen {
	*ar { |in, freq = 1000, clock = 5000, capacitor = 0.5| ^this.multiNew('audio', in, freq, clock, capacitor) }
}

DKImpulse : DKMultiOut {
	*numOuts { ^2 }
	*ar { |trig, decay = 54, brightness = 1, sharpness = 0.03, bpres = 0.25, position = 0.04|
		^this.multiNew('audio', trig, decay, brightness, sharpness, bpres, position)
	}
}

DKSVF : DKMultiOut {
	*numOuts { ^4 }
	*ar { |in, freq = 1000, q = 1| ^this.multiNew('audio', in, freq, q) }
}

DKSquine : DKMultiOut {
	*numOuts { ^3 }
	*ar { |phase, skew = 0| ^this.multiNew('audio', phase, skew) }
}

DKWaveguideSnareCore : DKMultiOut {
	*numOuts { ^2 }
	*ar { |in, f1 = 4, f2 = 2.2, f3 = 2.5, f4 = 1, f5 = 3.04, theta2 = 3.14, theta3 = 0.879, damp = 0.62, rattle = 0|
		^this.multiNew('audio', in, f1, f2, f3, f4, f5, theta2, theta3, damp, rattle)
	}
}

DKWaveguideMeshCore : DKMultiOut {
	*numOuts { ^2 }
	*ar { |in, reflect = -0.5, node1 = 61, node2 = 127, node3 = 194, reflectMode = 1, damp = 0.47, a1 = 0, a2 = 0|
		^this.multiNew('audio', in, reflect, node1, node2, node3, reflectMode, damp, a1, a2)
	}
}

DKResonBank : DKMultiOut {
	*numOuts { ^2 }
	*ar { |in, bufnum, numResonators = 0, qScale = 1| ^this.multiNew('audio', in, bufnum, numResonators, qScale) }
}


// Data Knot onset analyses computed in the audio thread (DataKnotAnalysis plugin), same values as the
// FluidBuf* chains of DKDescriptors / DKMelBands / DKMFCC / DKSpectralShape / DKSines / DKKitchenSink.
// type: 0 descriptors (8 values), 1 mel bands (40), 2 mfcc (104), 3 spectral shape (9), 4 sines (64),
// 5 kitchen sink (152). The analysis runs in the control block where the numFrames samples after the
// trigger have been received. Returns [values (Array), done trigger]
DKFrameAnalysis : MultiOutUGen {
	*kr { |in, trig, numFrames = 256, type = 0, realtime = 1, spectral = #[256, 64, 512], pitch = #[256, 64, 256], sinePad = 2|
		var outs = this.multiNew('control', in, trig, numFrames, type, realtime, *(spectral ++ pitch ++ [sinePad]));
		^[outs.drop(-1), outs.last]
	}
	*numValuesFor { |type| ^#[8, 40, 104, 9, 64, 152][type] }
	init { |...args|
		inputs = args;
		^this.initOutputs(this.class.numValuesFor(args[3].asInteger) + 1, rate)
	}
	checkInputs {
		if(inputs[0].rate != \audio) { ^"DKFrameAnalysis: the input must be audio rate" };
		^this.checkValidInputs
	}
	// the plugin is installed and the server can load it
	*available {
		var exists = (DataKnot.quarkPath +/+ "Plugins/DataKnotAnalysis.*").pathMatch.notEmpty;
		if(exists and: { DataKnot.pluginsVisible.not }) { DataKnot.warnPluginsPath; ^false };
		^exists
	}
}


// zero latency convolution, the impulse response (a Buffer, bufnum can change at any time) is applied to
// the input that arrives after the change while the previous IR keeps ringing (dk.convolver~)
// maxSize: longest IR in samples (fixed), partition: size of the time domain head / FFT partitions
DKConvolve : UGen {
	// normalize: scale every IR to unit energy
	*ar { |in, bufnum, gain = 1, maxSize = 48000, partition = 256, channel = 0, normalize = 0|
		^this.multiNew('audio', in, bufnum, gain, maxSize, partition, channel, normalize)
	}
	checkInputs { ^this.checkSameRateAsFirstInput }
}
