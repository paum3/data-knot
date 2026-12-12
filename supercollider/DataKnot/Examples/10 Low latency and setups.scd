// Data Knot: low latency analysis, predicted matching, spectral compensation, zero latency convolution
(
s.options.memSize = 2 ** 17;
s.options.numWireBufs = 512;
s.options.hardwareBufferSize = 64;
s.boot;
)

// the analysis runs in the audio thread when the DataKnotAnalysis plugin is installed
DKFrameAnalysis.available;

// --- corpus sampler with predicted matching (a setup made from snare recordings)
c = DKCorpus.read(s, DataKnot.corporaPath +/+ "Random Drum Samples/corpus_randomdrums.json");
c.setup = DataKnot.packagePath +/+ "misc/setup_snare.json";
c.timescale = \predicted;
p = DKCorpusSampler(s, c, action: { |id| id.postln });
p.spectralComp = 50;              // EQ the samples towards the input
p.inputFilter = "loudness > -40";  // ignore soft hits
p.free;

// --- make your own setup: play your instrument for a minute
x = DKSetupCreate(s, action: { |n| n.postln });
x.train({ |setup| "trained".postln }, 50);
x.write("~/my_setup.json");
x.stop
// --- classification in the analysis synth
k = DKClassifier.read(s, DataKnot.packagePath +/+ "misc/snaretraining.json");
a = DKClassAnalyzer(s, k, DKMFCC, action: { |label| label.postln });
a.free;

// --- zero latency convolution, the impulse response follows the input
c.timescale = \short;
v = DKCorpusConvolver(s, c, impulse: 30);
v.free;

// --- a corpus from one long recording (cut at its onsets)
d = DKCorpus.analyze(s, DataKnot.mediaPath +/+ "Musical Examples/KaizoSnare.wav", { "done".postln }, "~/kaizo_corpus.json");

// --- shatter with the bases of the Max version
b = DKShatter.readBases(s, DataKnot.packagePath +/+ "misc/shatter_casio.json");
y = { DKScramble.ar(DKShatter.ar(SoundIn.ar(0), b, 3)) }.play;
y.free;
