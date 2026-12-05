/*
Data Knot UI for SuperCollider (Qt views): ports of dk.plotter, dk.descriptordisplay,
dk.classifierdisplay, dk.onsetdisplay~ and dk.corpuslist.
Every class can be embedded in a parent view or opened in its own window (-front).
All update methods are safe to call from any thread (they defer to the AppClock).
*/

DKColorMap {
	// perceptual "linear" map (black - blue - green - orange - yellow), rainbow, greyscale, cyclic, hsl
	*at { |value, map = \linear|
		var v = value.clip(0, 1);
		^switch(map,
			\greyscale, { Color.grey(v) },
			\rainbow, { Color.hsv((1 - v) * 0.7, 0.9, 1) },
			\cyclic, { Color.hsv(v.wrap(0, 1), 0.75, 0.95) },
			\hsl, { Color.hsv(v, 0.8, 0.5 + (v * 0.5)) },
			\colorblind, { Color(v, v * 0.85, 1 - v * 0.9) },
			{ // linear
				var stops = [Color.black, Color(0.1, 0.2, 0.9), Color(0.1, 0.75, 0.3), Color(1, 0.55, 0.1), Color(1, 0.95, 0.2)];
				var p = v * (stops.size - 1), i = p.floor.asInteger.min(stops.size - 2);
				stops[i].blend(stops[i + 1], p - i)
			}
		)
	}

	*label { |index, numLabels = 10| ^Color.hsv((index / numLabels.max(1)).wrap(0, 1) * 0.9, 0.7, 0.95) }
}


// dk.plotter : 2D scatter plot of a corpus, a classifier or any dataset
// (corpus / classifier data is reduced to 2 dimensions with PCA or UMAP, the 3rd dimension colors the points)
DKPlotter {
	var <view, <window, <points, <colors, <labels, <labelNames, <highlighted;
	var <>action, <>pointSize = 6, <>background, <>colorMap = \linear;
	var <xRange, <yRange, <sizes, <pointColors;

	*new { |parent, bounds| ^super.new.init(parent, bounds) }

	init { |parent, bounds|
		bounds = bounds ?? { Rect(0, 0, 400, 400) };
		if(parent.isNil) { window = Window("Data Knot plotter", bounds.moveTo(100, 100)); parent = window };
		background = Color.grey(0.12);
		points = Dictionary.new; colors = Dictionary.new; sizes = Dictionary.new; pointColors = Dictionary.new;
		highlighted = Set.new;
		xRange = [0, 1]; yRange = [0, 1];
		view = UserView(parent, if(window.notNil) { window.view.bounds } { bounds });
		if(window.notNil) { view.resize = 5 };
		view.drawFunc = { |v| this.prDraw(v) };
		view.mouseDownAction = { |v, x, y| this.prClick(v, x, y) };
	}

	front { window !? { window.front } }
	close { window !? { window.close } }

	prToView { |p, b|
		^Point(p[0].linlin(xRange[0], xRange[1], 6, b.width - 6), p[1].linlin(yRange[0], yRange[1], b.height - 6, 6))
	}

	prDraw { |v|
		var b = v.bounds;
		Pen.fillColor = background;
		Pen.fillRect(Rect(0, 0, b.width, b.height));
		points.keysValuesDo { |id, p|
			var c = pointColors[id] ?? { colors[id] !? { DKColorMap.at(colors[id], colorMap) } } ?? {
				labels !? { labels[id] !? { |l| DKColorMap.label(labelNames.indexOf(l) ? 0, labelNames.size) } }
			} ?? { Color.grey(0.8) };
			var sz = sizes[id] ? pointSize;
			var pt = this.prToView(p, b);
			Pen.fillColor = c;
			Pen.fillOval(Rect.aboutPoint(pt, sz * 0.5, sz * 0.5));
		};
		highlighted.do { |id|
			points[id] !? { |p|
				var pt = this.prToView(p, b);
				Pen.strokeColor = Color.white; Pen.width = 2;
				Pen.strokeOval(Rect.aboutPoint(pt, pointSize * 1.3, pointSize * 1.3));
			}
		};
		labelNames !? {
			labelNames.do { |l, i|
				Pen.fillColor = DKColorMap.label(i, labelNames.size);
				Pen.stringAtPoint(l.asString, Point(8, 6 + (i * 14)), Font.sansSerif(10));
			}
		};
	}

	prClick { |v, x, y|
		var b = v.bounds, best, bestD = inf;
		points.keysValuesDo { |id, p|
			var d = this.prToView(p, b).dist(Point(x, y));
			if(d < bestD) { bestD = d; best = id };
		};
		if(best.notNil and: { bestD < 30 }) {
			this.highlight(best);
			action.value(best, this);
		}
	}

	refresh { { view.refresh }.defer }

	// set points directly: Dictionary of id -> [x, y] or [x, y, colorValue (0-1)]
	points_ { |dict, autoRange = true|
		points = Dictionary.new; colors = Dictionary.new;
		dict.keysValuesDo { |id, v| points[id] = v[0..1]; if(v.size > 2) { colors[id] = v[2] } };
		if(autoRange and: { points.size > 0 }) {
			var xs = points.values.collect(_[0]), ys = points.values.collect(_[1]);
			xRange = [xs.minItem, xs.maxItem + 1e-9]; yRange = [ys.minItem, ys.maxItem + 1e-9];
		};
		this.refresh;
	}

	// labels: Dictionary of id -> class name (as in a labelset)
	labels_ { |dict|
		labels = dict;
		labelNames = dict !? { dict.values.asSet.asArray.sort };
		this.refresh;
	}

	xRange_ { |lo, hi| xRange = [lo, hi]; this.refresh }
	yRange_ { |lo, hi| yRange = [lo, hi]; this.refresh }
	setColor { |id, color| pointColors[id] = color; this.refresh }
	setSize { |id, size| sizes[id] = size; this.refresh }

	highlight { |...ids| highlighted = ids.flatten.collect { |i| i.asString }.asSet; this.refresh }

	clear { points = Dictionary.new; colors = Dictionary.new; labels = labelNames = nil; highlighted = Set.new; this.refresh }

	// reduce a dataset (Dictionary of id -> values) to 3 dimensions and plot it
	plotData { |server, data, algorithm = \pca, action|
		forkIfNeeded {
			var cond = CondVar(), done = false, result;
			var go = { |f| done = false; f.value({ done = true; cond.signalOne }); cond.wait { done } };
			var ds = FluidDataSet(server), norm = FluidDataSet(server), red = FluidDataSet(server);
			var dims = data.values.asArray.first.size;
			var target = dims.min(3);
			var model;
			server.sync;
			go.({ |a| ds.load(DKJSON.datasetDict(data), a) });
			go.({ |a| FluidNormalize(server).fitTransform(ds, norm, a) });
			if(dims > 3) {
				model = if(algorithm == \umap) { FluidUMAP(server, target, 15, 0.1) } { FluidPCA(server, target) };
				go.({ |a| model.fitTransform(norm, red, a) });
			} { red = norm };
			go.({ |a| red.dump { |d| result = d; a.value } });
			result = result["data"] ?? { result[\data] };
			{
				var pts = Dictionary.new, mins, maxs, arr;
				arr = result.values.asArray;
				mins = arr.flop.collect(_.minItem); maxs = arr.flop.collect(_.maxItem);
				result.keysValuesDo { |id, v|
					var n = v.collect { |x, i| x.linlin(mins[i], maxs[i] + 1e-9, 0, 1) };
					pts[id.asString] = n;
				};
				this.points_(pts);
				action.value(this);
			}.defer;
			[ds, norm, red].do(_.free);
		}
	}

	// plot a DKCorpus (descriptors at a time scale). Clicking plays the entry by default
	plotCorpus { |corpus, timescale = \short, algorithm = \pca, play = true, action|
		var data = corpus.datasets["descriptors_" ++ corpus.tsKey(timescale)];
		if(play) { this.action = { |id| corpus.play(id) } };
		this.plotData(corpus.server, data, algorithm, action);
	}

	// plot a DKClassifier's training data, colored by class
	plotClassifier { |classifier, algorithm = \pca, action|
		this.plotData(classifier.server, classifier.points, algorithm, { this.labels_(classifier.labels); action.value(this) });
	}
}


// dk.descriptordisplay : bars showing incoming descriptors
// type: \descriptors, \mfcc, \melbands, \spectralshape, \sines... (ranges from dk_descriptor_ranges.json)
DKDescriptorDisplay {
	classvar ranges;
	var <view, <window, <type, <names, <mins, <maxs, <values, <size;

	*new { |parent, bounds, type = \descriptors, size = \medium| ^super.new.init(parent, bounds, type, size) }

	*ranges {
		^ranges ?? {
			var raw = DKJSON.read(DataKnot.quarkPath +/+ "Data/dk_descriptor_ranges.json");
			ranges = ();
			raw.keysValuesDo { |k, v|
				ranges[k.asSymbol] = (names: v["names"], ranges: v["names"].collect { |n| v["ranges"][n].collect(_.asFloat) })
			};
			ranges
		}
	}

	init { |parent, bounds, argType, argSize|
		var w = (small: 169, medium: 235, large: 350, xl: 600)[argSize] ? 235;
		size = argSize;
		bounds = bounds ?? { Rect(0, 0, w, w * 0.6) };
		if(parent.isNil) { window = Window("Data Knot descriptors", bounds.moveTo(100, 100)); parent = window };
		view = UserView(parent, if(window.notNil) { window.view.bounds } { bounds });
		if(window.notNil) { view.resize = 5 };
		view.drawFunc = { |v| this.prDraw(v) };
		this.type_(argType);
	}

	type_ { |t|
		var r = this.class.ranges[t.asSymbol];
		type = t;
		if(r.notNil) {
			names = r[\names]; mins = r[\ranges].collect(_[0]); maxs = r[\ranges].collect(_[1]);
		} { names = nil; mins = nil; maxs = nil };
		this.refresh;
	}

	front { window !? { window.front } }
	close { window !? { window.close } }
	refresh { { view.refresh }.defer }

	// show new values (list)
	update { |vals| values = vals.asArray; this.refresh }
	value_ { |vals| this.update(vals) }

	// show everything an analyzer (DKDescriptors, DKMFCC...) produces
	attach { |analyzer|
		analyzer.action = analyzer.action.addFunc { |vals| this.update(vals) };
		^analyzer
	}

	prDraw { |v|
		var b = v.bounds, n, bw;
		Pen.fillColor = Color.grey(0.15); Pen.fillRect(Rect(0, 0, b.width, b.height));
		values.isNil.if { ^this };
		n = values.size;
		bw = b.width / n.max(1);
		values.do { |x, i|
			var lo = mins !? { mins.wrapAt(i) } ?? { values.minItem.min(0) };
			var hi = maxs !? { maxs.wrapAt(i) } ?? { values.maxItem.max(1e-9) };
			var h = x.linlin(lo, hi, 0, b.height - 16);
			Pen.fillColor = Color.hsv(0.55 - (i / n * 0.5), 0.6, 0.9);
			Pen.fillRect(Rect(i * bw + 1, b.height - 14 - h, (bw - 2).max(1), h));
			if(n <= 16) {
				Pen.fillColor = Color.white;
				Pen.stringCenteredIn(x.round(0.01).asString, Rect(i * bw, b.height - 14, bw, 14), Font.sansSerif(9));
				names !? { Pen.stringCenteredIn(names.wrapAt(i).asString.split($()[0].replace("_derivative", " d").replace("_deriv", " d").keep(12), Rect(i * bw, 0, bw, 12), Font.sansSerif(8)) };
			}
		};
	}
}


// dk.classifierdisplay : shows which class was matched last
DKClassifierDisplay {
	classvar <spLabels;
	var <view, <window, <classes, <active, <levels, task;
	var <>fadeTime = 0.5;

	*initClass {
		spLabels = ["center", "edge", "rim shoulder", "rim tip", "rimshot center", "rimshot edge", "cross stick", "damped", "stickshot", "shell"];
	}

	*new { |parent, bounds, classes| ^super.new.init(parent, bounds, classes) }

	init { |parent, bounds, argClasses|
		bounds = bounds ?? { Rect(0, 0, 300, 200) };
		if(parent.isNil) { window = Window("Data Knot classes", bounds.moveTo(100, 100)); parent = window };
		view = UserView(parent, if(window.notNil) { window.view.bounds } { bounds });
		if(window.notNil) { view.resize = 5 };
		view.drawFunc = { |v| this.prDraw(v) };
		levels = Dictionary.new;
		this.classes_(argClasses ? []);
		task = SkipJack({
			var changed = false;
			levels.keysValuesChange { |k, l| var nl = (l - (0.05 / fadeTime.max(0.01))).max(0); if(nl != l) { changed = true }; nl };
			if(changed) { view.refresh };
		}, 0.05, { view.isClosed }, "DKClassifierDisplay");
	}

	classes_ { |names| classes = names.asArray.collect(_.asString); { view.refresh }.defer }
	sensoryPercussion { this.classes_(spLabels) }

	// classes from a DKClassifier, and light up every prediction of an analyzer
	attach { |classifier| this.classes_(classifier.classNames.asArray) }

	match { |label|
		label = label.asString;
		if(classes.includesEqual(label).not) { classes = classes.add(label) };
		active = label;
		levels[label] = 1;
		{ view.refresh }.defer;
	}

	front { window !? { window.front } }
	close { window !? { window.close } }

	prDraw { |v|
		var b = v.bounds, n = classes.size.max(1);
		var cols = n.sqrt.ceil.asInteger, rows = (n / cols).ceil.asInteger.max(1);
		var cw = b.width / cols, ch = b.height / rows;
		Pen.fillColor = Color.grey(0.12); Pen.fillRect(Rect(0, 0, b.width, b.height));
		classes.do { |c, i|
			var r = Rect((i % cols) * cw + 2, (i div: cols) * ch + 2, cw - 4, ch - 4);
			var l = levels[c] ? 0;
			Pen.fillColor = Color.grey(0.25).blend(DKColorMap.label(i, n), l);
			Pen.fillRect(r);
			Pen.fillColor = if(c == active) { Color.white } { Color.grey(0.75) };
			Pen.stringCenteredIn(c, r, Font.sansSerif((ch * 0.2).min(cw / (c.size.max(4) * 0.62)).clip(7, 18)));
		};
	}
}


// dk.onsetdisplay~ : live view of the onset detection (differential envelope vs. thresholds) with controls.
// Runs its own detector on `in` and sends onsets to `action` and to an audio bus (trigBus: trigger, gate).
DKOnsetDisplay {
	var <server, <in, <window, <view, <plot, <synth, <trigBus, osc, oscOn;
	var <sensitivity = 50, <floor = -70, <lockout = 30, <inputMode = 0;
	var <>action, <>targets, history, flash = 0, sliders;

	*new { |server, in, action, parent, bounds| ^super.new.init(server, in, action, parent, bounds) }

	init { |argServer, argIn, argAction, parent, bounds|
		var ctl;
		server = argServer ? Server.default;
		in = argIn;
		action = argAction;
		targets = List.new;
		history = Array.fill(200, -10);
		bounds = bounds ?? { Rect(0, 0, 420, 260) };
		if(parent.isNil) { window = Window("Data Knot onset display", bounds.moveTo(100, 100)); parent = window };
		view = View(parent, if(window.notNil) { window.view.bounds } { bounds });
		if(window.notNil) { view.resize = 5 };
		plot = UserView(view, Rect(0, 0, view.bounds.width, view.bounds.height - 70)).resize_(5);
		plot.drawFunc = { |v| this.prDraw(v) };
		sliders = ();
		ctl = { |name, spec, x, y, init|
			var ez = EZSlider(view, Rect(x, view.bounds.height - y, view.bounds.width / 2 - 8, 30), name, spec, { |sl| this.set(name.asSymbol, sl.value) }, init, layout: \line2, labelWidth: 70, numberWidth: 45);
			sliders[name.asSymbol] = ez;
		};
		ctl.("sensitivity", ControlSpec(0, 100, \lin, 0.1), 4, 68, sensitivity);
		ctl.("floor", ControlSpec(-120, 0, \lin, 0.1), view.bounds.width / 2 + 4, 68, floor);
		ctl.("lockout", ControlSpec(1, 500, \exp, 1), 4, 34, lockout);
		PopUpMenu(view, Rect(view.bounds.width / 2 + 4, view.bounds.height - 34, view.bounds.width / 2 - 8, 26))
			.items_(["0: microphone", "1: SP sensor", "2: contact mic"]).action_({ |m| this.set(\inputMode, m.value) });
		if(window.notNil) { window.onClose = { this.free } };
		this.start;
	}

	start {
		forkIfNeeded {
			trigBus = Bus.audio(server, 2);
			SynthDef(\dk_onsetdisplay, { |in, out, sensitivity = 50, floor = -70, lockout = 30, inputMode = 0|
				var sig = InFeedback.ar(in);
				var feat = DKOnset.feature(sig, floor, inputMode);
				var th = DataKnot.sensitivityToThresholds(sensitivity);
				var trig, gate;
				#trig, gate = DKSchmitt.ar(feat, th[0], th[1], lockout);
				Out.ar(out, [trig, gate]);
				SendReply.kr(Impulse.kr(60), '/dk/onsetdisplay', [RunningMax.ar(feat, Impulse.ar(60)), th[0], th[1]]);
				SendReply.ar(trig, '/dk/onsetdisplay/onset', 1);
			}).add;
			server.sync;
			in = in ?? { server.options.numOutputBusChannels };
			synth = Synth.tail(server.defaultGroup, \dk_onsetdisplay, [in: in.asBus.index, out: trigBus,
				sensitivity: sensitivity, floor: floor, lockout: lockout, inputMode: inputMode]);
			osc = OSCFunc({ |m|
				if(m[1] == synth.nodeID) {
					history = history.rotate(-1).put(history.size - 1, [m[3], m[4], m[5]]);
					{ plot.refresh }.defer;
				}
			}, '/dk/onsetdisplay', server.addr);
			oscOn = OSCFunc({ |m| if(m[1] == synth.nodeID) { flash = 1; action.value(this) } }, '/dk/onsetdisplay/onset', server.addr);
		}
	}

	// parameters are also forwarded to every object added with -addTarget (e.g. DKDescriptors, DKCorpusSampler)
	set { |key, value|
		switch(key, \sensitivity, { sensitivity = value }, \floor, { floor = value }, \lockout, { lockout = value }, \inputMode, { inputMode = value });
		synth !? { synth.set(key, value) };
		targets.do { |t| t.set(key, value) };
	}

	addTarget { |obj| targets.add(obj); [\sensitivity, \floor, \lockout, \inputMode].do { |k| obj.set(k, this.perform(k)) } }

	front { window !? { window.front } }

	prDraw { |v|
		var b = v.bounds;
		var toY = { |db| db.linlin(-10, 50, b.height, 0) };
		Pen.fillColor = Color.grey(0.12).blend(Color(0.9, 0.5, 0.1), flash * 0.5); Pen.fillRect(Rect(0, 0, b.width, b.height));
		flash = (flash - 0.15).max(0);
		Pen.strokeColor = Color(0.3, 0.8, 1); Pen.width = 1.5;
		history.do { |h, i|
			var y = toY.(h.asArray[0]);
			var x = i.linlin(0, history.size - 1, 0, b.width);
			if(i == 0) { Pen.moveTo(Point(x, y)) } { Pen.lineTo(Point(x, y)) };
		};
		Pen.stroke;
		history.last !? { |h|
			if(h.isArray) {
				Pen.strokeColor = Color(1, 0.4, 0.3); Pen.line(Point(0, toY.(h[1])), Point(b.width, toY.(h[1]))); Pen.stroke;
				Pen.strokeColor = Color(0.4, 1, 0.4); Pen.line(Point(0, toY.(h[2])), Point(b.width, toY.(h[2]))); Pen.stroke;
				Pen.fillColor = Color.white;
				Pen.stringAtPoint("on %  off % dB".format(h[1].round(0.1), h[2].round(0.1)), Point(6, 4), Font.sansSerif(10));
			}
		};
	}

	free {
		osc !? { osc.free }; oscOn !? { oscOn.free };
		synth !? { synth.free; synth = nil };
		trigBus !? { trigBus.free; trigBus = nil };
	}
}


// dk.corpuslist : list of the samples of a corpus with a waveform of the selected one (click / select plays)
DKCorpusList {
	var <corpus, <window, <view, <list, <wave, <>playOnSelect = true, <>action;

	*new { |corpus, parent, bounds| ^super.new.init(corpus, parent, bounds) }

	init { |argCorpus, parent, bounds|
		corpus = argCorpus;
		bounds = bounds ?? { Rect(0, 0, 500, 300) };
		if(parent.isNil) { window = Window("Data Knot corpus: %".format(corpus.title), bounds.moveTo(100, 100)); parent = window };
		view = View(parent, if(window.notNil) { window.view.bounds } { bounds });
		if(window.notNil) { view.resize = 5 };
		list = ListView(view, Rect(0, 0, 180, view.bounds.height)).resize_(4);
		wave = SoundFileView(view, Rect(184, 0, view.bounds.width - 184, view.bounds.height)).resize_(5);
		wave.gridOn = false; wave.timeCursorOn = false;
		list.items = corpus.ids.collect { |id, i| "% %".format(id, PathName(corpus.files[i] ? "").fileName) };
		list.action = { |l| this.prSelect(l.value, playOnSelect) };
	}

	front { window !? { window.front } }
	close { window !? { window.close } }

	// select (and show) an entry by id, e.g. from DKCorpusSampler's action
	select { |id, play = false| { var i = corpus.indexOf(id); i !? { list.value = i; this.prSelect(i, play) } }.defer }

	prSelect { |index, play|
		var file = corpus.files[index];
		var sf = file !? { SoundFile.openRead(file) };
		sf !? { wave.soundfile = sf; wave.read(0, sf.numFrames); wave.refresh; sf.close };
		if(play) { corpus.play(corpus.idAt(index)) };
		action.value(corpus.idAt(index).asInteger, this);
	}
}
