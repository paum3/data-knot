// Data Knot for SuperCollider - 06 Regression (dk.regressorcreate~ / dk.regressor)
//
// Map a few control dimensions (here: mouse x/y) to many synth parameters with a neural network.

s.boot;

(
SynthDef(\dk_regr_demo, { |out = 0, freq = 200, ratio = 1.5, index = 1, cutoff = 2000, amp = 0.1|
	var mod = SinOsc.ar(freq * ratio) * freq * index;
	var sig = RLPF.ar(Saw.ar(freq + mod), cutoff.lag(0.05), 0.3);
	Out.ar(out, sig * amp ! 2);
}).add;
)

// 1. a regressor: 2 inputs -> 4 outputs (0-1)
r = DKRegressor(s, 2, 4, [\freq, \ratio, \index, \cutoff]);
x = Synth(\dk_regr_demo);

// a mapping from 0-1 parameters to the synth
~apply = { |p| x.set(\freq, p[0].linexp(0, 1, 50, 800), \ratio, p[1].linlin(0, 1, 0.5, 4), \index, p[2] * 8, \cutoff, p[3].linexp(0, 1, 200, 10000)) };

// 2. add some examples: input position -> random sound you like
(
~p = { 1.0.rand } ! 4; ~apply.(~p);
)
r.addPoint([0, 0], ~p);   // repeat the 2 lines above for different corners / positions
r.addPoint([1, 0], ~p);
r.addPoint([0, 1], ~p);
r.addPoint([1, 1], ~p);
r.addPoint([0.5, 0.5], ~p);

// 3. train
r.train({ |loss| "loss: %".format(loss).postln }, 20);

// 4. play with the mouse
(
~task = Task {
	loop {
		r.predict([~mx ? 0.5, ~my ? 0.5], { |vals| ~apply.(vals.clip(0, 1)) });
		0.05.wait;
	}
}.play;
~mouse = { SendReply.kr(Impulse.kr(20), '/mouse', [MouseX.kr, MouseY.kr]) }.play;
OSCdef(\mouse, { |m| ~mx = m[3]; ~my = m[4] }, '/mouse');
)
~task.stop; ~mouse.free; x.free;

// save / load (Data Knot "Regressor Analysis" format)
r.write("~/Desktop/my_regressor.json");
r = DKRegressor.read(s, "~/Desktop/my_regressor.json");

// a regressor made in Max
r = DKRegressor.read(s, DataKnot.miscPath +/+ "regressor_fourses_gamepad16.json", { |reg| reg.print });
r.predict([0.2, -0.5], { |vals, named| named.postln });
r.free;
