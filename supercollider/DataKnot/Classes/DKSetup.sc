/*
Setups and predicted matching: ports of dk.setupcreate~ and of the "predicted" time scale of dk.corpusmatch /
dk.corpussampler~.

A setup ("Setup Training" .json, e.g. misc/setup_snare.json) is made from recordings of an instrument: for
every onset the 256 sample and the 4410 sample windows are analyzed, and a small neural network learns to
predict the descriptors of the longer window from the short one. When matching a corpus with the
\predicted time scale, the query is the 256 sample analysis plus the predicted 4410 sample analysis, so
longer samples can be matched with the latency of the short analysis window.
*/

DKFits {
	// FluCoMa's rounding of percentile indices (lrint: round half to even)
	*lrint { |x| var f = x.floor, d = x - f; ^if(d == 0.5) { if(f.asInteger.even) { f } { f + 1 } } { x.round }.asInteger }

	// fluid.robustscale~ fit: (median:, range:, data_low:, data_high:) per column (low/high in %)
	*robust { |points, low = 25, high = 75|
		var cols = points[0].size, n = points.size;
		var med = Array.newClear(cols), lo = Array.newClear(cols), hi = Array.newClear(cols);
		cols.do { |c|
			var s = points.collect(_[c]).sort;
			med[c] = s[this.lrint(0.5 * (n - 1))];
			lo[c] = s[this.lrint(low / 100 * (n - 1))];
			hi[c] = s[this.lrint(high / 100 * (n - 1))];
		};
		^(median: med, range: hi - lo, data_low: lo, data_high: hi, low: low, high: high)
	}

	// fluid.normalize~ fit
	*normalize { |points|
		var cols = points[0].size;
		^(data_min: cols.collect { |c| points.collect(_[c]).minItem }, data_max: cols.collect { |c| points.collect(_[c]).maxItem }, min: 0, max: 1)
	}

	*applyRobust { |v, fit| ^(v - fit[\median]) / fit[\range].collect { |r| if(r == 0) { 1 } { r } } }
	*applyNormalize { |v, fit|
		var span = fit[\data_max] - fit[\data_min];
		^(v - fit[\data_min]) / span.collect { |r| if(r == 0) { 1 } { r } } * (fit[\max] - fit[\min]) + fit[\min]
	}

	// a fit Dictionary from a .json -> Event with Float arrays
	*fromJSON { |d|
		var e = ();
		d = DKJSON.numify(d);
		d.keysValuesDo { |k, v| e[k.asSymbol] = v };
		^e
	}
	*toJSON { |e|
		var d = Dictionary.new;
		e.keysValuesDo { |k, v| d[k.asString] = v };
		d["cols"] = (e[\median] ? e[\data_min]).size;
		^d
	}

	// the "range" option of dk.corpusmatch: matching range in % (default [25, 75]), moves and scales a robust fit
	*shift { |fit, range, weight = 1|
		var lo = range[0], hi = range[1], p = (lo + hi) / 200;
		var r = fit[\range] * (2 - ((hi - lo) / 50)) / weight.max(1e-6);
		^(median: fit[\median] + (fit[\range] * (p - 0.5)), range: r)
	}
}


DKSetup {
	var <server, <path, <datasets, <fits, <mlp, <inBuffer, <outBuffer, <isReady = false, <meta, rawDict;

	*read { |server, path, action| ^super.new.init(server).read(path, action) }
	*new { |server| ^super.new.init(server) }

	init { |argServer|
		server = argServer ? Server.default;
		datasets = Dictionary.new;
		fits = Dictionary.new;
	}

	read { |argPath, action|
		forkIfNeeded {
			var raw, cond = CondVar(), done = false;
			path = argPath.standardizePath;
			raw = DKJSON.read(path);
			if(raw["meta"] !? { raw["meta"]["header"] } != "Setup Training") { "DKSetup: % is not a setup file".format(path).warn };
			meta = raw["meta"];
			datasets = Dictionary.new;
			raw["data"]["datasets"].keysValuesDo { |name, ds|
				var d = Dictionary.new;
				ds["data"].keysValuesDo { |id, v| d[id] = v.collect(_.asFloat) };
				datasets[name] = d;
			};
			fits = Dictionary.new;
			fits[\normalized] = DKFits.fromJSON(raw["fits"]["normalized"]["descriptors_256"]);
			fits[\predictedScaler] = DKFits.fromJSON(raw["fits"]["normalized_robustscaled"]);
			fits[\raw] = raw["fits"];
			this.prMakeObjects;
			server.sync;
			mlp.load(Dictionary["layers" -> DKJSON.numify(raw["fits"]["mlp_regressor"]["layers"])], { done = true; cond.signalOne });
			cond.wait { done };
			isReady = true;
			"DKSetup: loaded % (% entries)".format(PathName(path).fileName, datasets["descriptors_256"] !? (_.size) ? 0).postln;
			action.value(this);
		}
	}

	prMakeObjects {
		mlp = mlp ?? { FluidMLPRegressor(server, [6, 4, 2, 4, 6], 1, 1, 0, -1, 100, 0.2, 0.9, 1, 0) };
		inBuffer = inBuffer ?? { Buffer.alloc(server, 8) };
		outBuffer = outBuffer ?? { Buffer.alloc(server, 8) };
	}

	// 8 descriptors of the 256 sample window -> predicted 8 descriptors of the 4410 window
	// (normalized space of the setup). action receives the prediction
	predict { |values, action|
		isReady.not.if { "DKSetup: not ready".warn; ^this };
		inBuffer.setn(0, DKFits.applyNormalize(values.asArray, fits[\normalized]));
		mlp.predictPoint(inBuffer, outBuffer, { outBuffer.getn(0, 8, { |p| action.value(p) }) });
	}

	// the prediction scaled for matching: robust scaled with the setup's fit, its weight in the matching set
	// by predictedWeight (0..1), and moved by the matching range
	scalePredicted { |prediction, predictedWeight = 0.5, range = #[25, 75]|
		^DKFits.applyRobust(prediction, DKFits.shift(fits[\predictedScaler], range, predictedWeight))
	}

	// server side: returns [scaled prediction (8 control rate values), trigger] in the control block of `trig`
	kr { |trig, values, predictedWeight = 0.5, range = #[25, 75], inBuf, outBuf|
		var norm = fits[\normalized], sc = DKFits.shift(fits[\predictedScaler], range, 1);
		var span = (norm[\data_max] - norm[\data_min]).collect { |r| if(r == 0) { 1 } { r } };
		var writes = values.collect { |v, i| BufWr.kr((v - norm[\data_min][i]) / span[i], inBuf ? inBuffer, i, 0) };
		var found = mlp.kr(trig + writes.collect { |w| w.abs.min(0) }.sum, inBuf ? inBuffer, outBuf ? outBuffer);
		var pred = 8.collect { |i| BufRd.kr(1, outBuf ? outBuffer, i + found.min(0), 0, 0) };
		^[(pred - sc[\median]) / sc[\range].collect { |r| if(r == 0) { 1 } { r } } * predictedWeight, trig]
	}

	prSetTrained { |dict, normFit, predScaler|
		fits = Dictionary[\normalized -> normFit, \predictedScaler -> predScaler, \raw -> dict["fits"]];
		meta = dict["meta"];
		datasets = Dictionary.new;
		dict["data"]["datasets"].keysValuesDo { |n, d| datasets[n] = d["data"] };
		rawDict = dict;
		isReady = true;
	}

	write { |argPath|
		var d = rawDict ?? { "DKSetup: only setups made with DKSetupCreate can be written".warn; ^this };
		argPath = argPath.standardizePath;
		if(argPath.endsWith(".json").not) { argPath = argPath ++ ".json" };
		DKJSON.write(d, argPath);
		path = argPath;
		"DKSetup: wrote %".format(argPath).postln;
	}

	free {
		[mlp, inBuffer, outBuffer].do { |x| x !? { x.free } };
		mlp = inBuffer = outBuffer = nil;
		isReady = false;
	}
}


// dk.setupcreate~ : record onsets of an instrument and train a setup
//   s = DKSetupCreate(s, in); ... play ...; s.train({ |setup| }); s.write("~/setup.json")
DKSetupCreate {
	var <server, <in, <synth, <entries, <setup, oscFunc, uid, <>action, <isRecording = false;
	var <>sensitivity = 50, <>inputMode = 0;

	*new { |server, in, action, autoStart = true| ^super.new.init(server, in, action, autoStart) }

	init { |argServer, argIn, argAction, autoStart|
		server = argServer ? Server.default; in = argIn; action = argAction;
		entries = List.new;
		uid = UniqueID.next;
		if(autoStart) { this.start };
	}

	size { ^entries.size }

	start {
		isRecording = true;
		forkIfNeeded {
			var mult = DataKnot.srMultiplier(server.sampleRate);
			var def = SynthDef("dk_setupcreate_%".format(uid).asSymbol, { |in = 0, sensitivity = 50, inputMode = 0, replyID = 0|
				var sig = InFeedback.ar(in), recSig, trig, gate, v32, d32, v256, d256, v4410, d4410, sh256, shd;
				#recSig, trig, gate = DKAnalyzer.buildFront(sig, sig, inputMode, sensitivity, -70, 30, 1);
				// tiny window: descriptors with 32 8 64
				#v32, d32 = DKFrameAnalysis.kr(recSig, trig, 32 * mult, 0, 1, [32, 8, 64] * mult, [32, 8, 64] * mult);
				// short window: descriptors, mel bands, mfcc (dk.kitchensink~ settings)
				#v256, d256 = DKFrameAnalysis.kr(recSig, trig, 256 * mult, 5, 1, [256, 64, 512] * mult, [256, 64, 256] * mult);
				// medium window
				#v4410, d4410 = DKFrameAnalysis.kr(recSig, trig, 4410 * mult, 5, 1, [512, 64, 1024] * mult, [512, 64, 512] * mult);
				v32 = DKDescriptors.postFrame(v32);
				v256 = DKKitchenSink.postFrame(v256);
				v4410 = DKKitchenSink.postFrame(v4410);
				SendReply.kr(d4410, '/dk/setupcreate', Latch.kr(v32, d32) ++ Latch.kr(v256, d256) ++ v4410, replyID);
			}).add;
			server.sync;
			in = in ?? { server.options.numOutputBusChannels };
			oscFunc = OSCFunc({ |m|
				var v;
				if(m[2] == uid and: { isRecording }) {
					v = m[3..];
					entries.add((d32: v[0..7], d256: v[8..15], m256: v[16..55], mfcc256: v[56..159],
						d4410: v[160..167], m4410: v[168..207], mfcc4410: v[208..311]));
					action.value(entries.size, this);
				}
			}, '/dk/setupcreate', server.addr);
			synth = Synth(def.name, [in: in.asBus.index, sensitivity: sensitivity, inputMode: inputMode, replyID: uid],
				server.defaultGroup, \addToTail);
		}
	}

	stop { isRecording = false }
	resume { isRecording = true }
	clear { entries = List.new }

	// fits + neural network. action receives the DKSetup
	train { |action, iterations = 20|
		forkIfNeeded {
			var src, tgt, cond = CondVar(), done = false, loss, net, names, dsets, normFits, robFits;
			var norm256, norm4410, predScaler;
			if(entries.size < 4) { "DKSetupCreate: record more onsets first".warn; ^nil };
			names = [\d32, \d256, \m256, \mfcc256, \d4410, \m4410, \mfcc4410];
			dsets = names.collect { |n| entries.collect(_[n]).asArray };
			normFits = dsets.collect { |pts| DKFits.normalize(pts) };
			robFits = dsets.collect { |pts| DKFits.robust(pts) };
			norm256 = dsets[1].collect { |v| DKFits.applyNormalize(v, normFits[1]) };
			norm4410 = dsets[4].collect { |v| DKFits.applyNormalize(v, normFits[4]) };
			setup !? { setup.free };
			setup = DKSetup(server);
			setup.prMakeObjects;
			src = FluidDataSet(server); tgt = FluidDataSet(server);
			server.sync;
			src.load(DKJSON.datasetDict(norm256.collect { |v, i| [i.asString, v] }.flatten(1).asDict), { done = true; cond.signalOne });
			cond.wait { done }; done = false;
			tgt.load(DKJSON.datasetDict(norm4410.collect { |v, i| [i.asString, v] }.flatten(1).asDict), { done = true; cond.signalOne });
			cond.wait { done };
			net = setup.mlp;
			iterations.do { |i|
				done = false;
				net.fit(src, tgt, { |l| loss = l; done = true; cond.signalOne });
				cond.wait { done };
				if(i % 5 == 4) { "DKSetupCreate: training % / %, loss %".format(i + 1, iterations, loss.round(0.0001)).postln };
			};
			predScaler = DKFits.robust(norm4410);
			done = false;
			net.dump { |d| setup.prSetTrained(this.prDict(dsets, normFits, robFits, predScaler, d), normFits[1], predScaler); done = true; cond.signalOne };
			cond.wait { done };
			[src, tgt].do(_.free);
			action.value(setup, loss);
		}
	}

	prDict { |dsets, normFits, robFits, predScaler, mlpDump|
		var names = ["descriptors_32", "descriptors_256", "melbands_256", "mfccs_256", "descriptors_4410", "melbands_4410", "mfccs_4410"];
		var ds = Dictionary.new, nds = Dictionary.new, sds = Dictionary.new, nf = Dictionary.new, rf = Dictionary.new;
		var toDS = { |pts| DKJSON.datasetDict(pts.collect { |v, i| [i.asString, v] }.flatten(1).asDict) };
		names.do { |n, i|
			ds[n] = toDS.(dsets[i]);
			nds[n] = toDS.(dsets[i].collect { |v| DKFits.applyNormalize(v, normFits[i]) });
			sds[n] = toDS.(dsets[i].collect { |v| DKFits.applyRobust(v, robFits[i]) });
			nf[n] = DKFits.toJSON(normFits[i]);
			rf[n] = DKFits.toJSON(robFits[i]);
		};
		^Dictionary[
			"meta" -> Dictionary["header" -> "Setup Training", "date_analyzed" -> DataKnot.timeStamp,
				"setttings" -> Dictionary[
					"fftsettings" -> "32 8 64 for descriptors in the tiny analysis window, 256 64 512 for melbands and spectral shape, 256 64 256 for everything else for the short analysis window, and  512 64 1024 for the medium windows (relative to a 44.1k sample rate)",
					"numframes" -> "32, 256, 4410 (relative to a 44.1k sample rate)",
					"comment" -> "made with Data Knot for SuperCollider"]],
			"data" -> Dictionary["datasets" -> ds, "normalized_datasets" -> nds, "scaled_datasets" -> sds],
			"fits" -> Dictionary["normalized" -> nf, "robustscaled" -> rf, "normalized_robustscaled" -> DKFits.toJSON(predScaler),
				"mlp_regressor" -> this.prPlain(mlpDump)]
		]
	}

	prPlain { |obj|
		^case
		{ obj.isKindOf(Dictionary) } { var d = Dictionary.new; obj.keysValuesDo { |k, v| d[k.asString] = this.prPlain(v) }; d }
		{ obj.isArray and: { obj.isString.not } } { obj.collect { |x| this.prPlain(x) } }
		{ obj }
	}

	write { |path|
		setup.isNil.if { "DKSetupCreate: train first".warn; ^this };
		setup.write(path);
	}

	free { oscFunc !? { oscFunc.free }; synth !? { synth.free }; synth = nil }
}
