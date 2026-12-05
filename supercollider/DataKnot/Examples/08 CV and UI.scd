// Data Knot for SuperCollider - 08 CV processing and UI

s.boot;

// CV onsets: here a random CV, use SoundIn with a DC coupled interface for real CV
(
x = {
	var cv = LFNoise1.ar(2).range(0, 1);
	var o = DKCVOnset.ar(cv, sensitivity: 75);
	var env = DKTriggerShape.ar(o[0], 5, 20, 300);
	SinOsc.ar(cv.linexp(0, 1, 200, 2000)) * env * 0.2 ! 2
}.play;
)
x.free;

// meta-parameters of a CV
x = { var c = DKCVControllers.ar(LFNoise1.ar(1).range(0, 1)); c.poll(4); 0 }.play;
x.free;

// UI
c = DKCorpus.read(s, DataKnot.corporaPath +/+ "Random Drum Samples/corpus_randomdrums.json");
p = DKPlotter().front;
p.plotCorpus(c);                       // click points to play them
l = DKCorpusList(c).front;
(
// show what the sampler plays
z = DKCorpusSampler(s, c, action: { |id| p.highlight(id); l.select(id) });
)
z.free;

// descriptors
v = DKDescriptorDisplay(size: \large).front;
d = v.attach(DKDescriptors(s));
d.free;

// onset tuning, forwarding the settings to an analyzer
o = DKOnsetDisplay(s).front;
d = DKDescriptors(s, action: { |vals| vals.postln });
o.addTarget(d);

// classes
k = DKClassifier.read(s, DataKnot.miscPath +/+ "snaretrainingcomplete.json");
w = DKClassifierDisplay().front;
w.attach(k);
k.listen(DKMFCC(s), { |label| w.match(label) });
