// Data Knot for SuperCollider - 02 Onset based descriptor analysis (dk.descriptors~)
//
// DKDescriptors listens to an audio bus, and for every onset analyzes the first 256 samples
// (at 44.1/48k, 5.8 ms) for: loudness, loudness derivative, centroid, centroid derivative,
// flatness, flatness derivative, pitch and pitch confidence.
// The analysis runs entirely on the server, the language only receives the result.

s.boot;

// 1. analyze the first hardware input (default) and post the results
(
d = DKDescriptors(s, action: { |values, analyzer|
	analyzer.asEvent(values).postln;
});
)
d.sensitivity = 70;
d.free;


// 2. the same with a synthetic input on a private bus
(
~bus = Bus.audio(s, 1);
~src = {
	var t = Impulse.ar(3);
	var f = Demand.ar(t, 0, Dseq([150, 600, 2500, 7000], inf));
	var sig = BPF.ar(WhiteNoise.ar, f, 0.3) * 4 + SinOsc.ar(f, 0, 0.3);
	Out.ar(~bus, sig * Decay2.ar(t, 0.001, 0.15));
}.play;
d = DKDescriptors(s, ~bus, { |v, a|
	"loudness: % dB  centroid: % (midi)  pitch: % (conf %)".format(
		v[0].round(0.1), v[2].round(0.1), v[6].round(0.1), v[7].round(0.01)).postln;
});
)
d.free; ~src.free;


// 3. using the results on the server, without going through the language:
// - d.outBuffer always holds the latest 8 values
// - d.readyBus (audio) gets a trigger as soon as new values are available
(
d = DKDescriptors(s);
)
(
x = {
	var ready = In.ar(d.readyBus);
	var vals = BufRd.kr(1, d.outBuffer, (0..7), 0, 1);
	var freq = vals[2].midicps.clip(50, 8000);           // centroid
	var amp = vals[0].dbamp.clip(0, 1);                  // loudness
	SinOsc.ar(Latch.ar(K2A.ar(freq), ready)) * Decay2.ar(ready, 0.002, 0.3) * amp ! 2
}.play(addAction: \addToTail);
)
x.free; d.free;


// 4. other analyzers, same interface
m = DKMFCC(s, action: { |v| "13 mfccs + stats: % values".format(v.size).postln });      // 104 values (for classification)
b = DKMelBands(s, action: { |v| "40 melbands, first 4: %".format(v[0..3]).postln });    // 40 values
m.free; b.free;

// 5. input modes (same as Data Knot):
// 0 = mic, 1 = SP sensor, 2 = contact mic, 3 = SP sensor (onsets) + mic on in2 (analysis),
// 4 = contact mic (onsets) + mic on in2, 5 = in (onsets) + in2 (analysis)
d = DKDescriptors(s, in: s.options.numOutputBusChannels, in2: s.options.numOutputBusChannels + 1, inputMode: 4);
d.free;
