/*
Controllers: dk.gridscale, dk.boppad and dk.eraetouch for SuperCollider.
*/

// dk.gridscale : scale and offset an XY space (0-1), with curve, deadzone and circle/square transformations
DKGridScale {
	var <>inputRange, <>outputRange, <>curve, <>deadzone = 0, <>edgecase = \ignore, <>transformation = \none;

	*new { |transformation = \none| ^super.new.init(transformation) }

	init { |argT|
		transformation = argT;
		this.clear;
	}

	clear {
		inputRange = [0, 1, 0, 1];   // x low, x high, y low, y high
		outputRange = [0, 1, 0, 1];
		curve = [0, 0, 0, 0];
	}

	// returns [x, y] or nil (when outside the input range and edgecase is \ignore)
	value { |x, y|
		var xy = [x, y];
		xy = switch(transformation,
			\circ2square, { this.class.circ2square(xy) },
			\square2circ, { this.class.square2circ(xy) },
			{ xy });
		// deadzone (in %) around the center
		if(deadzone > 0) {
			var dz = deadzone * 0.005;
			xy = xy.collect { |v| if((v - 0.5).abs < dz) { 0.5 } { v - (dz * (v - 0.5).sign) / (1 - (dz * 2)) } };
		};
		xy = [
			xy[0].linlin(inputRange[0], inputRange[1], 0, 1, nil),
			xy[1].linlin(inputRange[2], inputRange[3], 0, 1, nil)
		];
		if(xy.any { |v| v < 0 or: { v > 1 } }) {
			if(edgecase == \ignore) { ^nil } { xy = xy.clip(0, 1) };
		};
		xy = xy.collect { |v, i|
			var c = curve.wrapAt(i * 2);
			if(c != 0) { v.lincurve(0, 1, 0, 1, c * 4) } { v }
		};
		^[
			xy[0].linlin(0, 1, outputRange[0], outputRange[1]),
			xy[1].linlin(0, 1, outputRange[2], outputRange[3])
		]
	}

	// map a circular (gamepad stick) input to the full square (and back)
	*circ2square { |xy|
		var u = xy[0] * 2 - 1, v = xy[1] * 2 - 1;
		var u2 = u * u, v2 = v * v, t = 2 * 2.sqrt;
		var x = 0.5 * ((2 + u2 - v2 + (t * u)).max(0).sqrt - (2 + u2 - v2 - (t * u)).max(0).sqrt);
		var y = 0.5 * ((2 - u2 + v2 + (t * v)).max(0).sqrt - (2 - u2 + v2 - (t * v)).max(0).sqrt);
		^[x.clip(-1, 1) * 0.5 + 0.5, y.clip(-1, 1) * 0.5 + 0.5]
	}

	*square2circ { |xy|
		var x = xy[0] * 2 - 1, y = xy[1] * 2 - 1;
		^[x * (1 - (y * y / 2)).sqrt * 0.5 + 0.5, y * (1 - (x * x / 2)).sqrt * 0.5 + 0.5]
	}
}


// dk.boppad : parser for a Keith McMillen BopPad loaded with Data Knot's preset (misc/boppad_preset.json)
// quadrants on MIDI channels 13-16, radius on CC 1, velocity on CC 2, pressure on CC 3
DKBopPad {
	var <>noteAction, <>xyAction, <>pressureAction, <>spread = 50;
	var <grid, midiFuncs, lastRadius, pressures, <>channels, <>baseNotes, <>angles, pending;

	*new { |noteAction, xyAction, pressureAction, spread = 50|
		^super.new.init(noteAction, xyAction, pressureAction, spread)
	}

	init { |argNote, argXY, argPressure, argSpread|
		noteAction = argNote; xyAction = argXY; pressureAction = argPressure; spread = argSpread;
		channels = [12, 13, 14, 15];         // MIDI channels 13-16 (0 based)
		baseNotes = [36, 37, 38, 39];         // + 4 per ring
		angles = [[-0.5pi, 0], [0, 0.5pi], [0.5pi, pi], [-pi, -0.5pi]];
		grid = DKGridScale(\circ2square);
		lastRadius = 0 ! 4; pressures = 0 ! 4; pending = nil ! 4;
		this.connect;
	}

	connect {
		MIDIClient.initialized.not.if { MIDIClient.init };
		MIDIIn.connectAll;
		midiFuncs = [
			MIDIFunc.cc({ |val, num, chan| this.prCC(val, num, chan) }, nil, channels)
		];
	}

	free { midiFuncs.do(_.free) }

	// radius 0-127 -> note: four rings per quadrant (split by physical dimension, not evenly)
	*radiusToNote { |radius, base|
		^case { radius < 30 } { base } { radius < 80 } { base + 4 } { radius < 127 } { base + 8 } { base + 12 }
	}

	prCC { |val, num, chan|
		var q = channels.indexOf(chan);
		q.isNil.if { ^this };
		switch(num,
			1, {
				// small random variance when the same radius repeats (the BopPad tends to get "stuck")
				var r = if(val == lastRadius[q] and: { val != 127 }) { (val + rrand(-2, 2)).clip(0, 127) } { val };
				lastRadius[q] = val;
				pending[q] = r;
			},
			2, {
				var r = pending[q] ? lastRadius[q];
				var note = this.class.radiusToNote(r, baseNotes[q]);
				var sp = spread.linlin(0, 100, 0, 0.5);
				var ang = rrand(0.5 - sp, 0.5 + sp).linlin(0, 1, angles[q][0], angles[q][1]);
				var p = Polar(r, ang).asPoint;
				var xy = [p.x.linlin(-127, 0, 0, 0.5, nil), p.y.linlin(0, 127, 0.5, 1, nil)];
				noteAction.value(note, val, q);
				grid.value(*xy) !? { |g| xyAction.value(g[0], g[1], q) };
			},
			3, { pressures[q] = val; pressureAction.value(pressures, q) }
		);
	}
}


// dk.eraetouch : Embodme Erae Touch API (sysex). Needs a full size "API zone" set to zone 0 in EraeLab.
// xyzAction receives (x 0-1, y 0-1, z pressure 0-1). LEDs can show a dataset / corpus as colors.
DKEraeTouch {
	classvar <prefix;
	var <>xyzAction, <midiOut, <deviceName, sysexFunc, buffer;
	var <>colorMap = \linear;

	*initClass { prefix = [240, 0, 33, 80, 0, 1, 0, 1, 1, 1, 4] }

	*new { |xyzAction, deviceName = "Erae Touch"| ^super.new.init(xyzAction, deviceName) }

	init { |argAction, argName|
		xyzAction = argAction;
		deviceName = argName;
		buffer = List.new;
		this.connect;
	}

	connect {
		var dest;
		MIDIClient.initialized.not.if { MIDIClient.init };
		MIDIIn.connectAll;
		dest = MIDIClient.destinations.detect { |d| d.device.contains(deviceName) or: { d.name.contains(deviceName) } };
		if(dest.isNil) { "DKEraeTouch: no MIDI destination named '%' found".format(deviceName).warn } {
			midiOut = MIDIOut.newByName(dest.device, dest.name);
			midiOut.latency = 0;
			// enable the API, answering to receiver prefix 125 1
			this.sendSysex(prefix ++ [1, 125, 1, 247]);
		};
		sysexFunc = MIDIFunc.sysex({ |data| this.parse(data) });
	}

	sendSysex { |bytes| midiOut !? { midiOut.sysex(Int8Array.newFrom(bytes)) } }

	clear { this.sendSysex(prefix ++ [32, 0, 247]) }

	// light one pixel of the 42 x 24 surface (color as Color)
	pixel { |x, y, color|
		var c = [color.red, color.green, color.blue].collect { |v| (v * 127).round.asInteger.clip(0, 127) };
		this.sendSysex(prefix ++ [33, 0, x.asInteger.clip(0, 41), y.asInteger.clip(0, 23)] ++ c ++ [247]);
	}

	// show points ([x, y, value] in 0-1) on the LEDs, e.g. from DKPlotter.points
	paint { |points|
		this.clear;
		points.do { |p| this.pixel(p[0] * 41, (1 - p[1]) * 23, DKColorMap.at(p[2] ? 0.5, colorMap)) };
	}

	// decode a finger message: 3 little-endian floats packed in 7 bit sysex bytes
	parse { |data|
		var bytes = data.asArray.collect { |b| b.asInteger & 255 };
		var payload, unpacked, floats;
		if(bytes.size < 19 or: { bytes[3] != 0 }) { ^this };
		payload = bytes.drop(5).keep(14);
		unpacked = this.class.unbitize(payload.keep(8)) ++ this.class.unbitize(payload.drop(8));
		if(unpacked.size < 12) { ^this };
		floats = unpacked.clump(4).keep(3).collect { |b4| this.class.float32(b4) };
		xyzAction.value((floats[0] - 1) / 41, floats[1] / 24, floats[2].linlin(0.4, 1, 0, 1));
	}

	// first byte holds the most significant bits of the following (up to) 7 bytes
	*unbitize { |chunk|
		var msbs = chunk[0];
		^chunk.drop(1).collect { |b, i| b | ((msbs << (i + 1)) & 128) }
	}

	*float32 { |b4|
		var bits = b4[0] | (b4[1] << 8) | (b4[2] << 16) | (b4[3] << 24);
		var mant = (bits & 8388607) | 8388608;
		var expo = ((bits >> 23) & 255) - 150;
		var sign = 1 - (((bits >> 31) & 1) * 2);
		^mant * (2 ** expo) * sign
	}

	free { sysexFunc !? { sysexFunc.free } }
}
