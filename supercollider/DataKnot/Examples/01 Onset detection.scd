// Data Knot for SuperCollider - 01 Onset detection (dk.onset~)
// DKOnset is a pseudo UGen: use it inside any SynthDef / function.
// It returns [trigger, gate] (audio rate).

s.boot;

// 1. hit something in front of your microphone (first hardware input)
(
x = {
	var in = SoundIn.ar(0);
	var trig, gate;
	#trig, gate = DKOnset.ar(in,
		sensitivity: 50,   // 0-100 %, how "nervous" the detection is
		floor: -60,        // absolute noise floor in dB
		lockout: 30,       // ms before it can trigger again
		inputMode: 0       // 0 = microphone, 1 = Sensory Percussion sensor, 2 = contact mic / drum trigger
	);
	// a blip on every onset
	SinOsc.ar(1500) * Decay2.ar(trig, 0.001, 0.05) * 0.2 ! 2
}.play;
)
x.free;


// 2. no microphone? the same with a synthetic input
(
x = {
	var t = Dust.ar(4);
	var in = BPF.ar(PinkNoise.ar(4), TExpRand.ar(200, 5000, t), 0.5) * Decay2.ar(t, 0.001, 0.2);
	var trig = DKOnset.ar(in, sensitivity: 60)[0];
	[in, SinOsc.ar(2000) * Decay2.ar(trig, 0.001, 0.03) * 0.2]
}.play;
)
x.free;


// 3. sensitivity can be modulated (it is a macro for the on/off thresholds),
// on/off thresholds (in dB of the differential envelope) can also be set directly
(
x = { |sens = 50|
	var in = SoundIn.ar(0);
	var trig = DKOnset.ar(in, sensitivity: sens, onThreshold: nil, offThreshold: nil)[0];
	SendTrig.ar(trig, 0, 1);
	Silent.ar
}.play;
o = OSCFunc({ "onset!".postln }, '/tr');
)
x.set(\sens, 80);
x.free; o.free;
