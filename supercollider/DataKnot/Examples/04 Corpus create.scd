// Data Knot for SuperCollider - 04 Creating a corpus (dk.corpuscreate)
//
// Analyze a folder of sound files (one-shots) into a corpus and save it as .json.
// The .json uses the same format as Data Knot for Max, so it can be loaded there as well.
// Every file gets analyzed at 3 time scales (first 256 samples, first 4410 samples, whole file)
// for 8 descriptors, 40 mel bands and 13 MFCCs + stats.

s.options.memSize = 2 ** 16;
s.boot;

(
~folder = DataKnot.corporaPath +/+ "Toy Piano";   // any folder with sound files
c = DKCorpus.analyze(s, ~folder,
	action: { |corpus| corpus.print },
	savePath: "~/Desktop/corpus_toypiano_sc.json",
	info: (title: "Toy Piano", artist: "Me", description: "Toy piano one-shots"),
	progress: { |amount, index, file| "% %".format((amount * 100).round, PathName(file).fileName).postln }
);
)

// use it straight away
p = DKCorpusSampler(s, c);
p.free;

// or later
c = DKCorpus.read(s, "~/Desktop/corpus_toypiano_sc.json");

// the analysis data
c.datasets.keys;                       // descriptors_256, melbands_4410, mfccs_all...
c.descriptorsFor(1, \short);           // 8 descriptors of entry 1
c.datasets["mfccs_256"]["1"].size;     // 104
c.free;
