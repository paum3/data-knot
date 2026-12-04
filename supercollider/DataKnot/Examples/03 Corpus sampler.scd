// Data Knot for SuperCollider - 03 Corpus sampler (dk.corpussampler~)
//
// Play back the sample of a corpus that is closest to every onset of the input.
// Corpora made with Data Knot in Max (media/Corpora) can be loaded directly.

s.options.memSize = 2 ** 16;
s.boot;

// 1. load a corpus (the samples are found automatically)
(
c = DKCorpus.read(s, DataKnot.corporaPath +/+ "Random Drum Samples/corpus_randomdrums.json", { |corpus|
	corpus.print;
});
)
c.entry(1);       // all the info on one entry
c.play(10);       // play an entry

// 2. sampler on the first hardware input: hit things!
(
p = DKCorpusSampler(s, c, out: 0, action: { |id, descriptors|
	"played % (input loudness %)".format(id, descriptors.loudness.round(0.1)).postln;
});
)
p.loudnessComp = 100;   // 0-100 %, how much the sample follows the loudness of the input
p.roundRobin = 0;       // allow repeating the same sample
p.sensitivity = 70;
p.rate = 0.5;

// matching settings: what to match on, how important each descriptor is, which entries to use
p.selection = [\loudness, \centroid, \flatness];
p.weights = [1, 3, 1];
p.filter = { |d| d.centroid > 70 };      // only bright samples
p.clearFilter;
p.timescale = \medium;   // \short (first 256 samples), \medium (4410), \all (whole sample)
p.free;


// 3. without a microphone: resynthesize a stream of noise bursts
(
~bus = Bus.audio(s, 1);
~src = {
	var t = Dust.ar(5);
	var sig = BPF.ar(PinkNoise.ar(6), TExpRand.ar(100, 8000, t), 0.6) * Decay2.ar(t, 0.001, TRand.ar(0.02, 0.3, t));
	Out.ar(~bus, sig);
	sig * 0.2 ! 2
}.play;
p = DKCorpusSampler(s, c, ~bus, 0, { |id| id.postln });
)
p.free; ~src.free;


// 4. language side matching (when you want to decide what to do with the match yourself)
(
d = DKDescriptors(s, action: { |values|
	c.match(values, { |ids| c.play(ids[0]) }, 1);
});
)
d.free;

c.free;
