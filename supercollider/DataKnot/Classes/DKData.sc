/*
Data Knot data processing for SuperCollider (language side).
Ports of dk.databending, dk.datadelay, dk.datagranular, dk.datalooper~, dk.datatranspose,
dk.descriptorcurves, dk.descriptorreplace, dk.filter, dk.schmitt, dk.probability~, dk.quantizepitch,
dk.controllerpitch, dk.quantizetime~, dk.ramp, dk.speed, dk.controllers, dk.slicecurve,
dk.sequenceclock~, dk.sequencedata~ and dk.metro~.

They all work on lists (Arrays) of values, typically the output of DKDescriptors, DKMFCC, DKMelBands,
DKSpectralShape... Send values with -value (so they can be used as an analyzer's action:
`DKDescriptors(s, action: myProcessor)`) and get the results in -action.
*/

DKDataProcessor {
	var <>action;

	// so a processor can be used directly as an action function
	value { |...args| this.process(*args) }
	process { |list| this.output(list) }
	output { |list| action.value(list, this) }

	// chain processors: a.chain(b) sends the output of a to b (returns b)
	chain { |next| this.action = this.action.addFunc { |v| next.value(v) }; ^next }

	// index of the 4 main descriptors in the different list types
	*indexOf { |name, size|
		^switch(size,
			8, { (loudness: 0, loudness_derivative: 1, centroid: 2, centroid_derivative: 3, flatness: 4, flatness_derivative: 5, pitch: 6, pitch_confidence: 7)[name] },
			9, { (centroid: 0, spread: 1, skewness: 2, kurtosis: 3, rolloff_low: 4, rolloff_mid: 5, rolloff_high: 6, flatness: 7, crest: 8)[name] },
			{ nil }
		)
	}

	*names { |size|
		^switch(size,
			8, { DataKnot.descriptorNames },
			9, { #[\centroid, \spread, \skewness, \kurtosis, \rolloff_low, \rolloff_mid, \rolloff_high, \flatness, \crest] },
			{ nil })
	}
}

// dk.databending : dropouts, timing jitter, repeats, resolution (bit crushing), rotation and scrambling
DKDataBending : DKDataProcessor {
	classvar <lofi;
	var <>dropouts = 0, <>jitter = 0, <>repeat = 0, <>resolution = 0, <>rotation = 0, <>scramble = 0;
	var repeated;

	*initClass { lofi = [1e-06, 3e-06, 6e-06, 1e-05, 3e-05, 6e-05, 0.0001, 0.0003, 0.0006, 0.001, 0.003, 0.006, 0.01, 0.03, 0.06, 0.1, 0.2, 0.3, 0.4, 0.5] }

	*new { |action, dropouts = 0, jitter = 0, repeat = 0, resolution = 0, rotation = 0, scramble = 0|
		^super.newCopyArgs(action).dropouts_(dropouts).jitter_(jitter).repeat_(repeat).resolution_(resolution).rotation_(rotation).scramble_(scramble)
	}

	process { |list|
		var v = list.asArray.copy;
		// dropouts: up to 90 % of the input ignored
		if(1.0.rand < dropouts.linlin(0, 100, 0, 0.9)) { ^this };
		// repeats (with a 10 % chance to go back to the previously repeated value)
		if(repeated.notNil and: { 1.0.rand < (repeat * 0.01) }) { v = repeated.copy } {
			if(repeated.isNil or: { 1.0.rand >= 0.1 }) { repeated = v.copy }
		};
		if(resolution > 0) {
			var step = lofi[resolution.linlin(0, 100, 0, 19).round.asInteger];
			v = v.collect { |x| x.round(step) };
		};
		if(rotation > 0 and: { v.size > 1 }) {
			var r = rotation * 0.01 * v.size, i = r.floor.asInteger, f = r.frac;
			var a = v.rotate(i), b = v.rotate(i + 1);
			v = a.collect { |x, k| x.blend(b[k], f) };
		};
		if(scramble > 0 and: { v.size > 1 }) {
			var pairs = ((scramble * 0.01 * v.size) / 2).round.asInteger;
			pairs.do { v.swap(v.size.rand, v.size.rand) };
		};
		if(jitter > 0) {
			SystemClock.sched(jitter.rand * 0.001, { this.output(v); nil })
		} { this.output(v) };
	}
}

// dk.datadelay : a lossy "analog" delay for descriptor data (delay in ms, feedback and rolloff in %)
// each repeat gets quieter (loudness / mel bands) and darker (centroid / high mel bands)
DKDataDelay : DKDataProcessor {
	var <>delay = 130, <>feedback = 50, <>rolloff = 80, <>threshold = -70, generation = 0;

	*new { |action, delay = 130, feedback = 50, rolloff = 80|
		^super.newCopyArgs(action).delay_(delay).feedback_(feedback).rolloff_(rolloff).init
	}
	init { generation = 0 }

	process { |list|
		var v = this.darken(list.asArray, 1);
		this.output(v);
		this.prRepeat(v);
	}

	prRepeat { |v|
		var next = this.prFeedback(v);
		var gen = generation;
		next !? {
			SystemClock.sched(delay * 0.001, { if(gen == generation) { this.output(next); this.prRepeat(next) }; nil });
		}
	}

	darken { |v, amount|
		var r = rolloff * 0.01 * amount;
		^case
		{ v.size == 8 } { v.copy.put(2, v[2] - (r * 6)) }
		{ v.size == 9 } { v.copy.put(0, v[0] - (r * 6)) }
		{ v.size == 40 } { v.collect { |x, i| x * (1 - (r * (i / 40) * 0.25)) } }
		{ v }
	}

	prFeedback { |v|
		var fb = feedback * 0.01;
		var out;
		if(fb <= 0) { ^nil };
		out = case
		{ v.size == 8 } {
			var loud = ((v[0] + 100) * fb) - 100;
			if(loud < threshold) { ^nil };
			this.darken(v.copy.put(0, loud), 1)
		}
		{ v.size == 40 } {
			var m = v * fb;
			if(m.maxItem.ampdb < threshold) { ^nil };
			this.darken(m, 1)
		}
		{ if(fb < 0.01) { ^nil }; v * fb };
		^out
	}

	// stops all the repeats
	clear { generation = generation + 1 }
}

// dk.datagranular : repeats the last input every `rate` ms (with random timing and value variation)
DKDataGranular : DKDataProcessor {
	var <active = false, <>rate = 50, <>random = false, <>variation = 0, last, routine;

	*new { |action, rate = 50, random = false| ^super.newCopyArgs(action).rate_(rate).random_(random) }

	process { |list| last = list.asArray; if(active.not) { this.output(last) } }

	active_ { |bool|
		active = bool.asBoolean;
		routine !? { routine.stop };
		if(active) {
			routine = Routine {
				loop {
					last !? {
						var v = if(variation > 0) { last.collect { |x| x + (x.abs.max(1) * variation * 0.001).rand2 } } { last };
						this.output(v)
					};
					(rate.max(1) * 0.001 * if(random) { rrand(0.5, 1.5) } { 1 }).wait;
				}
			}.play(SystemClock);
		};
	}
}

// dk.datalooper~ : record, loop and overdub descriptor data
DKDataLooper : DKDataProcessor {
	var <events, <length, <>speed = 100, <state = \stopped, startTime, routine, <>positionAction;

	*new { |action| ^super.newCopyArgs(action).clear }

	clear { this.stop; events = List.new; length = nil; state = \stopped }

	record { events = List.new; startTime = Main.elapsedTime; state = \recording }
	overdub { if(length.notNil) { state = \overdubbing; if(routine.isNil) { this.play } } }

	end {
		if(state == \recording) {
			length = Main.elapsedTime - startTime;
			state = \stopped;
			this.play;
		} { if(state == \overdubbing) { state = \playing } }
	}

	process { |list|
		var now = Main.elapsedTime;
		switch(state,
			\recording, { events.add([now - startTime, list.asArray]) },
			\overdubbing, { events.add([this.position * length, list.asArray]); events = events.sort { |a, b| a[0] < b[0] }.asList }
		);
		this.output(list);
	}

	position { ^if(length.notNil and: { startTime.notNil }) { ((Main.elapsedTime - startTime) * speed * 0.01 / length).frac } { 0 } }

	play {
		length.isNil.if { ^this };
		this.stop;
		if(state != \overdubbing) { state = \playing };
		routine = Routine {
			loop {
				var prev = 0;
				startTime = Main.elapsedTime;
				events.copy.do { |e|
					((e[0] - prev) / (speed * 0.01).max(0.01)).wait;
					prev = e[0];
					action.value(e[1], this);
					positionAction.value(this.position, this);
				};
				((length - prev) / (speed * 0.01).max(0.01)).max(0.001).wait;
			}
		}.play(SystemClock);
	}

	stop { routine !? { routine.stop; routine = nil }; if(state != \recording) { state = \stopped } }
}

// dk.datatranspose : transposes loudness (dB), centroid / pitch (MIDI) and flatness (dB)
DKDataTranspose : DKDataProcessor {
	var <>loudness = 0, <>centroid = 0, <>flatness = 0, <>pitch = 0;

	*new { |action, loudness = 0, centroid = 0, flatness = 0, pitch = 0|
		^super.newCopyArgs(action).loudness_(loudness).centroid_(centroid).flatness_(flatness).pitch_(pitch)
	}

	process { |list|
		var v = list.asArray.copy;
		[\loudness, \centroid, \flatness, \pitch].do { |n|
			var i = this.class.indexOf(n, v.size);
			i !? { v[i] = v[i] + this.perform(n) };
		};
		if(v.size == 64) { v = v.collect { |x, i| if(i.even) { x * pitch.midiratio } { x * loudness.dbamp } } };
		this.output(v);
	}
}

// dk.descriptorcurves : per descriptor scaling, curve (-100..100) and units
// loudness / flatness units: \db, \amplitude, \velocity. centroid / pitch units: \midi, \mtof
DKDescriptorCurves : DKDataProcessor {
	var <>settings;

	*new { |action| ^super.newCopyArgs(action).init }

	init {
		settings = ();
		[\loudness, \centroid, \flatness, \pitch].do { |n|
			settings[n] = (curve: 0, scale: nil, units: if([\centroid, \pitch].includes(n)) { \midi } { \db })
		}
	}

	curve { |name, value| settings[name][\curve] = value }
	scale { |name, inLo, inHi, outLo, outHi| settings[name][\scale] = [inLo, inHi, outLo, outHi] }
	units { |name, value| settings[name][\units] = value }

	process { |list|
		var v = list.asArray.copy;
		settings.keysValuesDo { |n, set|
			var i = this.class.indexOf(n, v.size);
			i !? {
				var x = v[i];
				set[\scale] !? { |s| x = x.linlin(s[0], s[1], s[2], s[3], nil) };
				if(set[\curve] != 0) {
					var lo = set[\scale] !? { |s| s[2] } ? 0, hi = set[\scale] !? { |s| s[3] } ? 1;
					x = x.lincurve(lo, hi, lo, hi, set[\curve] * 0.08, nil);
				};
				x = switch(set[\units],
					\amplitude, { x.dbamp },
					\velocity, { x.linlin(-60, 0, 0, 127).round },
					\mtof, { x.midicps },
					{ x });
				v[i] = x;
			}
		};
		this.output(v);
	}
}

// dk.descriptorreplace : replace loudness / centroid / flatness / pitch with the ones of another list
DKDescriptorReplace : DKDataProcessor {
	var <>replace, <>replacement;

	*new { |action, replace = #[\pitch]| ^super.newCopyArgs(action).replace_(replace.asArray) }

	process { |list|
		var v = list.asArray.copy;
		replacement !? {
			replace.do { |n|
				var i = this.class.indexOf(n.asSymbol, v.size);
				i !? { v[i] = replacement[i]; if(v.size == 8 and: { i.even } and: { i < 6 }) { v[i + 1] = replacement[i + 1] } };
			}
		};
		this.output(v);
	}
}

// dk.filter : routes lists depending on conditions, e.g. "loudness > -30 and centroid < 80"
// operators: == != < <= > >=, conditions joined with and / or (evaluated left to right)
DKFilter : DKDataProcessor {
	var <conditions, <>failAction;

	*new { |filter, action, failAction| ^super.newCopyArgs(action).filter_(filter).failAction_(failAction) }

	filter_ { |string|
		conditions = nil;
		if(string.notNil and: { string.asString != "reset" }) {
			var toks = string.asString.split($ ).reject(_.isEmpty);
			conditions = List.new;
			toks.clump(4).do { |c|
				conditions.add((name: c[0].asSymbol, op: c[1].asSymbol, value: c[2].asFloat, join: c[3] !? (_.asSymbol)));
			};
		}
	}

	test { |list|
		var v = list.asArray, result = nil, join = nil;
		conditions.isNil.if { ^true };
		conditions.do { |c|
			var i = this.class.indexOf(c[\name], v.size);
			var x = i !? { v[i] };
			var r = x.notNil and: {
				switch(c[\op], '==', { x == c[\value] }, '!=', { x != c[\value] }, '<', { x < c[\value] },
					'<=', { x <= c[\value] }, '>', { x > c[\value] }, '>=', { x >= c[\value] }, { false })
			};
			result = if(result.isNil) { r } { if(join == \or) { result or: r } { result and: r } };
			join = c[\join];
		};
		^result
	}

	process { |list, target|
		var out = target ? list;
		if(this.test(list)) { this.output(out) } { failAction.value(out, this) };
	}

	// the same test on the server: vals is an Array of control rate values (8 descriptors or 9 spectral
	// shape values), returns 1 when they pass, 0 otherwise. Used to filter the input of the samplers
	kr { |vals|
		var result = nil, join = nil;
		conditions.isNil.if { ^1 };
		conditions.do { |c|
			var i = this.class.indexOf(c[\name], vals.size);
			var x = i !? { vals[i] };
			var r = if(x.isNil) { 0 } {
				switch(c[\op], '==', { x |==| c[\value] }, '!=', { 1 - (x |==| c[\value]) }, '<', { x < c[\value] },
					'<=', { x <= c[\value] }, '>', { x > c[\value] }, '>=', { x >= c[\value] }, { 0 })
			};
			result = if(result.isNil) { r } { if(join == \or) { (result + r) > 0 } { result * r } };
			join = c[\join];
		};
		^result
	}
}

// dk.schmitt : like DKFilter but with hysteresis: "loudness -30 -15" passes once loudness goes above -15
// and keeps passing until it goes below -30. Conditions can be joined with and / or.
DKDataSchmitt : DKFilter {
	var states;

	filter_ { |string|
		conditions = nil; states = nil;
		if(string.notNil and: { string.asString != "reset" }) {
			var toks = string.asString.split($ ).reject(_.isEmpty);
			conditions = List.new;
			toks.clump(4).do { |c|
				conditions.add((name: c[0].asSymbol, low: c[1].asFloat, high: c[2].asFloat, join: c[3] !? (_.asSymbol)));
			};
			states = false ! conditions.size;
		}
	}

	test { |list|
		var v = list.asArray, result = nil, join = nil;
		conditions.isNil.if { ^true };
		conditions.do { |c, k|
			var i = this.class.indexOf(c[\name], v.size);
			var x = i !? { v[i] };
			x !? {
				if(states[k].not and: { x > c[\high] }) { states[k] = true };
				if(states[k] and: { x < c[\low] }) { states[k] = false };
			};
			result = if(result.isNil) { states[k] } { if(join == \or) { result or: states[k] } { result and: states[k] } };
			join = c[\join];
		};
		^result
	}
}

// dk.probability~ (messages): lets `probability` % of the input through, and only every nth one
DKProbability : DKDataProcessor {
	var <>probability = 100, <>every = 1, <>failAction, count = 0;

	*new { |action, probability = 100, every = 1, failAction|
		^super.newCopyArgs(action).probability_(probability).every_(every).failAction_(failAction)
	}

	reset { count = 0 }

	process { |list|
		count = count + 1;
		if((count % every.max(1) == 0) and: { 100.0.rand < probability }) { this.output(list) } { failAction.value(list, this) };
	}
}

// scales / modes / chords of dk.quantizepitch, as pitch classes
DKScales {
	classvar <all;

	*initClass {
		all = (
			ionian: [0, 2, 4, 5, 7, 9, 11], dorian: [0, 2, 3, 5, 7, 9, 10], phrygian: [0, 1, 3, 5, 7, 8, 10],
			lydian: [0, 2, 4, 6, 7, 9, 11], mixolydian: [0, 2, 4, 5, 7, 9, 10], aeolian: [0, 2, 3, 5, 7, 8, 10],
			locrian: [0, 1, 3, 5, 6, 8, 10], chromatic: (0..11), 'harmonic-minor': [0, 2, 3, 5, 7, 8, 11],
			'melodic-minor': [0, 2, 3, 5, 7, 9, 11], 'major-pentatonic': [0, 2, 4, 7, 9], 'minor-pentatonic': [0, 3, 5, 7, 10],
			'lydian-augmented': [0, 2, 4, 6, 8, 9, 11], 'major-bebop': [0, 2, 4, 5, 7, 8, 9, 11], 'half-diminished': [0, 2, 3, 5, 6, 8, 10],
			'lydian-dominant': [0, 2, 4, 6, 7, 9, 10], 'mixolydian-b6': [0, 2, 4, 5, 7, 8, 10], altered: [0, 1, 3, 4, 6, 8, 10],
			'dorian-b2': [0, 1, 3, 5, 7, 9, 10], blues: [0, 3, 5, 6, 7, 10], '5th-mode-of-harmonic-minor': [0, 1, 4, 5, 7, 8, 10],
			'5th-mode-of-harmonic-major': [0, 1, 4, 5, 7, 9, 10], 'dominant-bebop': [0, 2, 4, 5, 7, 9, 10, 11],
			'dominant-diminished': [0, 1, 3, 4, 6, 7, 9, 10], 'whole-tone': [0, 2, 4, 6, 8, 10],
			'major-triad': [0, 4, 7], 'minor-triad': [0, 3, 7], 'augmented-triad': [0, 4, 8], 'diminished-triad': [0, 3, 6],
			'major-major-seventh': [0, 4, 7, 11], 'dominant-seventh': [0, 4, 7, 10], 'minor-seventh': [0, 3, 7, 10],
			'half-diminished-seventh': [0, 3, 6, 10], 'fully-diminished-seventh': [0, 3, 6, 9], 'neopolitan-sixth': [1, 5, 8],
			'french-augmented-sixth': [0, 4, 6, 10], '+': [0, 4, 8], '11': [0, 2, 4, 5, 7, 10], '13': [0, 2, 4, 7, 9, 10],
			'2': [0, 2, 4, 7], '5': [0, 7], '6': [0, 4, 7, 9], '6/9': [0, 2, 4, 7, 9], '6add9': [0, 2, 4, 7, 9], '6sus4': [0, 5, 7, 9],
			'7maj5': [0, 4, 8, 10], '7sus': [0, 5, 7, 10], '7sus4': [0, 5, 7, 10], '9': [0, 2, 4, 7, 10], '9sus4': [0, 2, 5, 7, 10],
			add2: [0, 2, 4, 7], add9: [0, 2, 4, 7], aug: [0, 4, 8], dim: [0, 3, 6], dim7: [0, 3, 6, 9], dom13: [0, 2, 4, 7, 9, 10],
			dom7: [0, 4, 7, 10], 'dom7(9)': [0, 2, 4, 7, 10], 'dom7#11': [0, 4, 6, 7, 10], 'dom7#5': [0, 4, 8, 10],
			'dom7#5#9': [0, 3, 4, 8, 10], 'dom7#9': [0, 3, 4, 7, 10], dom7b5: [0, 4, 6, 10], 'dom7b5#9': [0, 3, 4, 6, 10],
			dom7b5b9: [0, 1, 4, 6, 10], dom7b9b13: [0, 1, 4, 7, 8, 10], dom9: [0, 2, 4, 7, 10], m6: [0, 3, 7, 9], m9: [0, 2, 3, 7, 10],
			maj: [0, 4, 7], maj6: [0, 4, 7, 9], maj7: [0, 4, 7, 11], 'maj7(9)': [0, 2, 4, 7, 11], 'maj7(9 13)': [0, 2, 4, 7, 9, 11],
			maj9: [0, 2, 4, 7, 11], M9: [0, 2, 4, 7, 11], M11: [0, 2, 4, 5, 7, 11], M13: [0, 2, 4, 7, 9, 11], min: [0, 3, 7],
			min9: [0, 2, 3, 7, 10], min11: [0, 2, 3, 5, 7, 10], min13: [0, 2, 3, 7, 9, 10], min6: [0, 3, 7, 9], min7: [0, 3, 7, 10],
			min7b5: [0, 3, 6, 10], m7b5: [0, 3, 6, 10], sus: [0, 5, 7], sus2: [0, 2, 7], sus4: [0, 5, 7]
		);
	}

	*names { ^all.keys.asArray.sort }

	*keyNumber { |key| ^if(key.isNumber) { key } { ['C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B'].indexOf(key.asString.toUpper.replace("DB", "C#").replace("EB", "D#").replace("GB", "F#").replace("AB", "G#").replace("BB", "A#").asSymbol) ? 0 } }

	// nearest note of the scale (scale: name or Array of pitch classes)
	*quantize { |note, scale = \ionian, key = 0|
		var pcs = (if(scale.isArray) { scale } { all[scale.asSymbol] ?? { (0..11) } } + this.keyNumber(key)) % 12;
		var base = note.floor;
		var cands = (-12, 0..12).collect { |o| pcs.collect { |p| (base - (base % 12)) + p + o } }.flatten;
		^cands.minItem { |c| (c - note).abs }
	}
}

// dk.quantizepitch : quantize notes (or the pitch of descriptor lists) to a scale and key
DKQuantizePitch : DKDataProcessor {
	var <>scale = \ionian, <>key = 7, <>amount = 100;

	*new { |action, scale = \ionian, key = 7, amount = 100| ^super.newCopyArgs(action).scale_(scale).key_(key).amount_(amount) }

	quantize { |note| var q = DKScales.quantize(note, scale, key); ^note.blend(q, amount * 0.01) }

	process { |input|
		var v = if(input.isNumber) { this.quantize(input) } {
			var l = input.asArray.copy, i = this.class.indexOf(\pitch, l.size);
			if(i.notNil) { l[i] = this.quantize(l[i]); l } { l.collect { |x| this.quantize(x) } }
		};
		this.output(v);
	}
}

// dk.controllerpitch : maps values (0-1) to notes in a range, quantized to a scale and key
DKControllerPitch : DKQuantizePitch {
	var <>range, <>active = true;

	*new { |action, range = #[60, 84], scale = \ionian, key = 7| ^super.new(action, scale, key, 100).range_(range) }

	process { |x|
		active.not.if { ^this };
		this.output(DKScales.quantize(x.asFloat.clip(0, 1).linlin(0, 1, range[0], range[1]), scale, key).round.asInteger);
	}
}

// dk.quantizetime~ (messages): delays the input to the next subdivision of a TempoClock ("16n", "8nt"...)
DKQuantizeTime : DKDataProcessor {
	classvar <values;
	var <>quantize = "16n", <>clock;

	*initClass {
		values = ('1n': 4, '1nt': 2.666667, '2n': 2, '4n': 1, '4nt': 0.666667, '8n': 0.5, '8nt': 0.333333, '16n': 0.25, '16nt': 0.166667,
			'32n': 0.125, '32nt': 0.083333, '64n': 0.0625, '64nt': 0.041667, '128n': 0.03125, '128nt': 0.020833)
	}

	*new { |action, quantize = "16n", clock| ^super.newCopyArgs(action).quantize_(quantize).clock_(clock) }

	process { |list|
		var c = clock ? TempoClock.default;
		var q = values[quantize.asSymbol] ? 0.25;
		c.schedAbs(c.beats.roundUp(q), { this.output(list); nil });
	}
}

// dk.ramp : steps through a ramp, one step per event. returns [forwards, backwards, palindrome, position]
DKRamp : DKDataProcessor {
	var <>events = 50, <>loop = true, <>paused = false, <>speed = 1, <position = 0;

	*new { |action, events = 50, loop = true| ^super.newCopyArgs(action).events_(events).loop_(loop) }

	reset { position = 0 }
	jump { |pos| position = pos.clip(0, 1) }

	process {
		var f;
		if(paused.not) {
			position = position + (speed / events.max(1));
			if(position > 1) { position = if(loop) { position - 1 } { 1 } };
		};
		f = position;
		this.output([f, 1 - f, 1 - ((f * 2) - 1).abs, f]);
	}
}

// dk.speed : timing parameters from onsets (call -value / -onset on every onset)
// outputs [speed, tempo, slope, variance, direction], all 0-1
DKSpeed : DKDataProcessor {
	var <>history = 7, deltas, last, prevDelta;

	*new { |action, history = 7| ^super.newCopyArgs(action).history_(history) }

	*scaleDelta { |ms| ^ms.linlin(20, 1000, 1, 0).pow(3) }

	*sd { |vals| var m = vals.mean; ^(vals.collect { |x| (x - m).squared }.sum / vals.size.max(1)).sqrt }

	*slope { |vals|
		var n = vals.size, xs = (0..n - 1), mx = xs.mean, my = vals.mean;
		var den = ((xs - mx) ** 2).sum;
		^if(den == 0) { 0 } { ((xs - mx) * (vals - my)).sum / den }
	}

	process {
		var now = Main.elapsedTime, d, speed, tempo, slope, variance, dir;
		if(last.isNil) { last = now; ^this };
		d = (now - last) * 1000; last = now;
		deltas = (deltas ?? { (500 ! history) }).addFirst(d).keep(history);
		speed = this.class.scaleDelta(d);
		tempo = this.class.scaleDelta(deltas.copy.sort.drop(1).drop(-1).median ? d);
		slope = (this.class.slope(deltas.reverse.collect { |x| this.class.scaleDelta(x) }) * 4).clip(-1, 1) * 0.5 + 0.5;
		variance = ((DKSpeed.sd(deltas.collect { |x| this.class.scaleDelta(x) }) * 2).clip(0, 1) - 1).pow(3) + 1;
		dir = if(prevDelta.notNil and: { d < prevDelta }) { 1 } { 0 };
		prevDelta = d;
		this.output([speed, tempo, slope, variance, dir]);
	}
}

// dk.controllers : meta-parameters from descriptor lists: for loudness and centroid
// [normalized, mean, slope, variance, direction] (auto-calibrated between the 5th and 95th centiles)
DKControllers : DKDataProcessor {
	var <>history = 7, hist, ranges, <calibrating = false;

	*new { |action, history = 7| ^super.newCopyArgs(action).history_(history).reset }

	reset { hist = (loudness: List.new, centroid: List.new); ranges = (loudness: List.new, centroid: List.new) }
	calibrate { |bool = true| calibrating = bool; if(bool) { ranges = (loudness: List.new, centroid: List.new) } }

	process { |list|
		var v = list.asArray, out = List.new;
		[\loudness, \centroid].do { |n|
			var i = this.class.indexOf(n, v.size) ? 0;
			var x = v[i], r = ranges[n], h = hist[n], lo, hi, norm;
			r.add(x); if(r.size > 1000) { r.removeAt(0) };
			lo = r.copy.sort.percentile(0.05) ? x; hi = r.copy.sort.percentile(0.95) ? x;
			norm = if(hi > lo) { x.linlin(lo, hi, 0, 1) } { 0.5 };
			h.addFirst(norm); while { h.size > history } { h.pop };
			out.addAll([norm, h.mean, (DKSpeed.slope(h.reverse.asArray) * 4).clip(-1, 1) * 0.5 + 0.5,
				(DKSpeed.sd(h.asArray) * 2).clip(0, 1), if(h.size > 1 and: { h[0] > h[1] }) { 1 } { 0 }]);
		};
		this.output(out.asArray);
	}
}


// dk.slicecurve : maps an index to a position with equal or curved spacing
DKSliceCurve : DKDataProcessor {
	var <>steps = 8, <>curve = 0, <>base = 0, <>scale = 1;

	*new { |action, steps = 8, curve = 0, base = 0, scale = 1| ^super.newCopyArgs(action).steps_(steps).curve_(curve).base_(base).scale_(scale) }

	positions { ^(0..steps - 1).collect { |i| (i / steps).lincurve(0, 1, 0, 1, curve * -0.08) * scale } }

	process { |index| this.output(this.positions.clipAt((index - base).asInteger)) }
}

// dk.sequenceclock~ : rhythm sequencer. sequence: list of times (ms) between steps
// action receives (step index, position 0-1). Steps can be skipped or rested with probabilities
DKSequenceClock : DKDataProcessor {
	var <>sequence, <>rate = 100, <>direction = \forward, <>skipProb, <>restProb, <index = 0, routine, recording, lastTap;

	*new { |action, sequence, rate = 100, direction = \forward|
		^super.newCopyArgs(action).sequence_(sequence ? [250, 250, 500]).rate_(rate).direction_(direction)
	}

	nextIndex {
		var n = sequence.size;
		^switch(direction, \reverse, { (index - 1).wrap(0, n - 1) }, \random, { n.rand }, { (index + 1) % n })
	}

	play {
		this.stop;
		routine = Routine {
			loop {
				var dur = sequence.wrapAt(index) * 0.001 * 100 / rate.max(1);
				var skip = skipProb !? { 100.0.rand < skipProb.wrapAt(index) } ? false;
				var rest = restProb !? { 100.0.rand < restProb.wrapAt(index) } ? false;
				if(skip.not) {
					if(rest.not) { action.value(index, index / sequence.size, this) };
					dur.max(0.001).wait;
				};
				index = this.nextIndex;
			}
		}.play(SystemClock);
	}

	stop { routine !? { routine.stop; routine = nil } }
	reset { index = 0 }
	jump { |pos| index = (pos * sequence.size).floor.asInteger.clip(0, sequence.size - 1) }

	// record a rhythm from taps (call -tap on every onset), -record(false) sets the sequence
	record { |bool = true|
		if(bool) { recording = List.new; lastTap = nil } {
			if(recording.notNil and: { recording.size > 0 }) { sequence = recording.asArray };
			recording = nil;
		}
	}
	tap { var now = Main.elapsedTime; recording !? { lastTap !? { recording.add((now - lastTap) * 1000) } }; lastTap = now }

	write { |path| DKJSON.write(Dictionary["sequence" -> sequence, "skipprob" -> skipProb, "restprob" -> restProb], path) }
	read { |path|
		var d = DKJSON.numify(DKJSON.read(path));
		sequence = d["sequence"]; skipProb = d["skipprob"]; restProb = d["restprob"];
	}
}

// dk.sequencedata~ : steps through a sequence of values (numbers or lists) on every -value call
// action receives (value, step index, position)
DKSequenceData : DKSequenceClock {
	*new { |action, sequence, direction = \forward| ^super.new(action, sequence ? [], 100, direction) }

	point { |value| sequence = sequence.add(value) }
	clear { sequence = [] }

	process {
		var rest = restProb !? { 100.0.rand < restProb.wrapAt(index) } ? false;
		if(sequence.isEmpty) { ^this };
		if(rest.not) { action.value(sequence.wrapAt(index), index, index / sequence.size, this) };
		index = this.nextIndex;
	}
}

// dk.metro~ : metronome with random timing and "glitch" (skipping CD) timing variations
DKMetro : DKDataProcessor {
	var <>rate = 140, <>random = false, <>glitch = false, <active = false, routine, glitchCount = 0;

	*new { |action, rate = 140, random = false, glitch = false| ^super.newCopyArgs(action).rate_(rate).random_(random).glitch_(glitch) }

	active_ { |bool|
		active = bool.asBoolean;
		routine !? { routine.stop; routine = nil };
		if(active) {
			routine = Routine {
				loop {
					var t = rate;
					if(random) { t = t * rrand(0.5, 1.5) };
					if(glitch) {
						// a skipping CD: from time to time repeat a few very short intervals
						if(glitchCount > 0) { t = t * [0.0625, 0.125, 0.25].choose; glitchCount = glitchCount - 1 } {
							if(0.1.coin) { glitchCount = rrand(2, 8) }
						}
					};
					action.value(this);
					(t.max(1) * 0.001).wait;
				}
			}.play(SystemClock);
		}
	}

	start { this.active = true }
	stop { this.active = false }
}

+ SequenceableCollection {
	percentile { |p| ^if(this.isEmpty) { nil } { this.blendAt((this.size - 1) * p) } }
}
