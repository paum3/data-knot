// Data Knot for SuperCollider - 07 Synths
// Needs the DataKnotUGens plugin (see the "Data Knot Synths, CV and UI" guide).

s.boot;

// oscillators
x = { Splay.ar(DKFourses.ar(0.2, -0.1, 0.3, 0, -0.4, -0.3, -0.2, -0.1)[0..3]) * 0.2 }.play;
x.free;
x = { DKRungler.ar(-0.1, 0.25, 0.3, 0.2, 0, 0.3, -0.5, 0.5)[0..1] * 0.3 }.play;
x.free;
x = { DKMangrove.ar(MouseX.kr(50, 500, 1), MouseY.kr(-1, 1), 0.2, 0, 0.3)[0] * 0.3 ! 2 }.play;
x.free;
x = { Splay.ar(DKQuantussy.ar(-0.2, 0.6, 0, 0, -0.3, -0.1, 0.1, 0.2, 0.35)[5..9]) * 0.2 }.play;
x.free;
x = { Splay.ar(DKJustFriends.ar(110, MouseX.kr(-1, 1), 0, 0, MouseY.kr(-1, 1))) * 0.3 }.play;
x.free;

// random presets, like the "randomize" message in Max
(
x = { |slopeA = 0, slopeB = 0, slopeC = 0, slopeD = 0, rateA = 0, rateB = 0, rateC = 0, rateD = 0|
	Splay.ar(DKFourses.ar(slopeA, slopeB, slopeC, slopeD, rateA, rateB, rateC, rateD)[0..3]) * 0.2 }.play;
)
x.set(*DKSynthUtil.randomize(\fourses).asKeyValuePairs);   // run several times
x.free;

// physical models, played by the onsets of your microphone
(
x = {
	var in = SoundIn.ar(0);
	var t = DKOnset.trig(in, 60);
	DKKarplus.ar(t, TIRand.kr(40, 70, t), in, mode: 2)[0] ! 2
}.play;
)
x.free;
x = { DKShaker.ar(Dust.ar(4))[0..1] }.play;
x.free;
x = { DKSnare.ar(Impulse.ar(4), MouseX.kr(-1, 1))[0] ! 2 }.play;
x.free;
x = { DKGongue.ar(Dust.ar(5), 0, -0.3, 0.4, -0.9)[0] ! 2 }.play;
x.free;
x = { DKAVDog.ar(Impulse.ar(1), 0, MouseX.kr(-1, 1), 0.3, 0.5)[0..1] }.play;
x.free;
x = { DKWaveguideSnare.ar(Impulse.ar(3), tuning: 40, rattle: 70)[0..1] }.play;
x.free;
x = { DKWaveguideMesh.ar(Impulse.ar(2), node1: MouseX.kr(20, 200))[0..1] }.play;
x.free;

// resonators
b = DKResonatorModel.load(s, \bigbell);
DKResonatorModel.names;
x = { DKResonators.ar(Dust.ar(2), b, duration: 300)[0..1] }.play;
x.free;

// effects
x = { DKLPG.ar(Saw.ar([110, 111]).sum, Impulse.ar(3), 400, 0, 0, 0, 30)[0] * 0.5 ! 2 }.play;
x.free;
x = { DKUltrasound.ar(Saw.ar(80) * 0.4, MouseX.kr(-1, 1), MouseY.kr(-1, 1), 0.5) ! 2 }.play;
x.free;

// resynthesis: sinusoidal analysis of every onset played back an octave up
p = DKSinusoidPlayer(s, transpose: 12, duration: 2000);
d = DKSines(s, action: { |pairs| p.play(pairs) });
d.free;
