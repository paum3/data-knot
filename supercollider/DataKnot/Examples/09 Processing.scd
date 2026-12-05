// Data Knot: analysis variants, data processing, audio processing and concatenation
s.options.memSize = 2 ** 16;
s.boot;

// --- realtime analysis (constant rate), loudness thresholded
d = DKDescriptorsRT(s, action: { |v, a| a.asEvent(v).loudness.round(0.1).postln }, threshold: -50);
d.free;

// --- spectral onsets instead of amplitude onsets
d = DKSpectralShape(s, action: { |v, a| a.asEvent(v).postln }, autoStart: false).setOnsetMode(\spectral).start;
d.free;

// --- data processing chain: transpose -> quantize -> print
(
q = DKDataTranspose(nil, pitch: 12);
q.chain(DKQuantizePitch(nil, \dorian, 2)).chain(DKFilter("loudness > -40", { |v| v.round(0.1).postln }));
d = DKDescriptors(s, action: { |v| q.value(v) });
)
d.free;

// --- triggers: bounce every onset
x = { var t = DKOnset.ar(SoundIn.ar(0))[0]; Ringz.ar(DKTriggerBounce.ar(t)[0], 3000, 0.04) ! 2 }.play;
x.free;

// --- audio processing
x = { DKOnsetFreeze.ar(SoundIn.ar(0), attack: 5, hold: 80) + SoundIn.ar(0) }.play;
x.free;
x = { Splay.ar(DKScatter.ar(SoundIn.ar(0), nil, 6, 2)) }.play;
x.free;
x = { DKTransientExtract.ar(SoundIn.ar(0), \hpss) }.play;   // left: percussive, right: harmonic
x.free;

// --- concatenative synthesis
c = DKConcatCorpus.read(s, DataKnot.corporaPath +/+ "Voice Concat/concat_voice.json");
x = DKConcatSynth(s, c);
x.set(\rate, 50, \size, 200, \loudnessComp, 80);
x.free;

// --- grid matching
k = DKCorpus.read(s, DataKnot.corporaPath +/+ "Random Drum Samples/corpus_randomdrums.json");
g = DKGridMatch(k, { "ready".postln });
k.play(g.match(1.0.rand, 1.0.rand)[0]);
