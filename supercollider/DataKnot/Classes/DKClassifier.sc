/*
DKClassifier
Port of dk.classcreate + dk.classmatch.

Train classes from analysis frames (usually DKMFCC, 104 values, which is what Data Knot uses), then
classify new frames with a KNN classifier (FluidKNNClassifier) or a neural network (FluidMLPClassifier).
Reads and writes the same .json format as the Max version ("Classifier Training Analysis"),
so classifiers trained in Max can be used in SuperCollider and vice versa.
*/

DKClassifier {
	var <server, <type, <numNeighbours;
	var <points, <labels, <classNames, <counter = 0;
	var <dataSet, <labelSet, <knn, <mlp, <queryBuffer, <isTrained = false, <mlpTrained = false;
	var <>hiddenLayers, <>analysisInfo;
	var <lastLoss;

	*new { |server, type = \knn, numNeighbours = 3|
		^super.new.init(server, type, numNeighbours)
	}

	*read { |server, path, action, type|
		^this.new(server, type ? \knn).read(path, action, type.isNil)
	}

	init { |argServer, argType, argK|
		server = argServer ? Server.default;
		type = argType.asSymbol;
		numNeighbours = argK;
		points = Dictionary.new;
		labels = Dictionary.new;
		classNames = List.new;
		analysisInfo = (descriptors: "mfcc", fftsettings: [256, 64, 512], numframes: 256);
	}

	size { ^points.size }
	numClasses { ^classNames.size }
	dims { ^points.values.asArray.first !? (_.size) ? 0 }

	// add an example of a class (values: a list, e.g. from DKMFCC)
	addPoint { |label, values|
		var id = counter.asString;
		label = label.asString;
		counter = counter + 1;
		points[id] = values.asArray.collect(_.asFloat);
		labels[id] = label;
		if(classNames.includesEqual(label).not) { classNames.add(label) };
		isTrained = false;
		^id
	}

	removeClass { |label|
		label = label.asString;
		labels.keys.asArray.do { |id| if(labels[id] == label) { labels.removeAt(id); points.removeAt(id) } };
		classNames.remove(classNames.detect { |c| c == label });
		isTrained = false;
	}

	clear {
		points = Dictionary.new;
		labels = Dictionary.new;
		classNames = List.new;
		counter = 0;
		isTrained = mlpTrained = false;
	}

	type_ { |t| type = t.asSymbol }

	prEnsureObjects {
		dataSet = dataSet ?? { FluidDataSet(server) };
		labelSet = labelSet ?? { FluidLabelSet(server) };
		knn = knn ?? { FluidKNNClassifier(server, numNeighbours) };
		// FluCoMa wants a query buffer of exactly the number of dimensions
		if(queryBuffer.isNil or: { queryBuffer.numFrames != this.dims }) {
			queryBuffer !? { queryBuffer.free };
			queryBuffer = Buffer.alloc(server, this.dims.max(1));
		};
	}

	prMakeMLP {
		var layers = hiddenLayers ?? { DataKnot.hiddenLayersFor(this.dims.max(1), classNames.size.max(1)) };
		^FluidMLPClassifier(server, hiddenLayers: layers, activation: 3, maxIter: 100,
			learnRate: 0.1, momentum: 0.1, batchSize: 50, validation: 0)
	}

	prUpload {
		var cond = CondVar(), count = 0;
		this.prEnsureObjects;
		server.sync;
		dataSet.load(DKJSON.datasetDict(points), { count = count + 1; cond.signalOne });
		labelSet.load(this.prLabelDict, { count = count + 1; cond.signalOne });
		cond.wait { count == 2 };
	}

	prLabelDict {
		var d = Dictionary.new;
		labels.keysValuesDo { |id, l| d[id] = [l] };
		^Dictionary["cols" -> 1, "data" -> d]
	}

	// KNN: fits immediately. MLP: runs `iterations` rounds of training (100 epochs each),
	// action receives the loss; call again to keep training
	train { |action, iterations = 10|
		forkIfNeeded {
			var cond = CondVar(), done = false;
			points.isEmpty.if { Error("DKClassifier: nothing to train, add points first").throw };
			this.prUpload;
			done = false;
			knn.fit(dataSet, labelSet, { done = true; cond.signalOne });
			cond.wait { done };
			if(type == \mlp) {
				mlp = mlp ?? { this.prMakeMLP };
				iterations.do { |i|
					done = false;
					mlp.fit(dataSet, labelSet, { |loss| lastLoss = loss; done = true; cond.signalOne });
					cond.wait { done };
					"DKClassifier: training % / %, loss %".format(i + 1, iterations, lastLoss.round(0.0001)).postln;
				};
				mlpTrained = true;
			};
			isTrained = true;
			action.value(lastLoss, this);
		}
	}

	// language side prediction: action receives the class name (String)
	predict { |values, action|
		var model;
		isTrained.not.if { "DKClassifier: train or read a classifier first".warn; ^this };
		model = if(type == \mlp and: { mlpTrained }) { mlp } { knn };
		values = values.asArray;
		if(values.size != queryBuffer.numFrames) {
			"DKClassifier: expected % values, got %".format(queryBuffer.numFrames, values.size).warn; ^this
		};
		queryBuffer.setn(0, values);
		model.predictPoint(queryBuffer, { |label|
			action.value(label.asString, classNames.indexOfEqual(label.asString), this)
		});
	}

	// ---------------------------------------------------------------------------------
	// server side classification (no round trip through the language)

	// the model used on the server
	model { ^if(type == \mlp and: { mlpTrained }) { mlp } { knn } }

	// class names in the order of the indices the server side query outputs (action receives the Array)
	serverLabels { |action|
		forkIfNeeded {
			var order, cond = CondVar(), done = false;
			if(type == \mlp and: { mlpTrained }) {
				mlp.dump { |d| order = d["labels"]["labels"].collect(_.asString); done = true; cond.signalOne };
				cond.wait { done };
			} {
				// FluidLabelSetEncoder: labels in order of first appearance, ids in (string) sorted order
				order = List.new;
				labels.keys.asArray.sort { |a, b| a.asString < b.asString }.do { |id|
					if(order.includesEqual(labels[id]).not) { order.add(labels[id]) }
				};
				order = order.asArray;
			};
			action.value(order);
		}
	}

	// the query UGen: writes the class index (see serverLabels) into outBuffer (1 frame) when triggered
	kr { |trig, inBuffer, outBuffer| ^this.model.kr(trig, inBuffer, outBuffer) }

	// classify every result of an analyzer, e.g. DKClassifier.listen(DKMFCC(s), { |label| label.postln })
	listen { |analyzer, action|
		analyzer.action = { |values| this.predict(values, action) };
		^analyzer
	}

	// mean of every class (as Data Knot stores it in the .json)
	classMeans {
		var out = Dictionary.new;
		classNames.do { |c|
			var rows = labels.keys.select { |id| labels[id] == c }.collect { |id| points[id] }.asArray;
			out[c] = rows.sum / rows.size;
		};
		^out
	}

	// ---------------------------------------------------------------------------------

	read { |path, action, useStoredType = true|
		forkIfNeeded {
			var raw, info, dsRaw, lsRaw, mlpRaw, cond = CondVar(), done = false;
			path = path.standardizePath;
			raw = DKJSON.read(path);
			info = raw["meta"] !? { raw["meta"]["info"] };
			this.clear;
			dsRaw = raw["dataset"]["data"];
			lsRaw = raw["labelset"]["data"];
			dsRaw.keysValuesDo { |id, v|
				points[id] = v.collect(_.asFloat);
				labels[id] = lsRaw[id][0].asString;
			};
			counter = (dsRaw.keys.asArray.collect(_.asInteger).maxItem ? -1) + 1;
			classNames = List.newFrom((info !? { info["class_names"] } ?? { labels.values.asSet.asArray.sort }).collect(_.asString));
			raw["meta"] !? { raw["meta"]["setttings"] !? { |s| analysisInfo = s } };
			this.prUpload;
			knn.fit(dataSet, labelSet, { done = true; cond.signalOne });
			cond.wait { done };
			mlpRaw = raw["mlpclassifier"];
			if(mlpRaw.notNil and: { info.notNil and: { info["mlp_trained"].asString.asInteger == 1 } }) {
				var dict = Dictionary[
					"labels" -> Dictionary[
						"labels" -> mlpRaw["labels"]["labels"].collect(_.asString),
						"rows" -> mlpRaw["labels"]["rows"].asInteger
					],
					"mlp" -> DKJSON.numify(mlpRaw["mlp"])
				];
				mlp = FluidMLPClassifier(server);
				done = false;
				mlp.load(dict, { done = true; cond.signalOne });
				cond.wait { done };
				mlpTrained = true;
				if(useStoredType) { type = \mlp };
			};
			isTrained = true;
			"DKClassifier: loaded % entries, % classes (%)".format(points.size, classNames.size, classNames.asArray).postln;
			action.value(this);
		}
	}

	write { |path, action|
		forkIfNeeded {
			var cond = CondVar(), done = false, knnDump, mlpDump, means = this.classMeans, perClass = Dictionary.new, indices = Dictionary.new;
			var dict;
			path = path.standardizePath;
			if(path.endsWith(".json").not) { path = path ++ ".json" };
			if(isTrained.not) { this.train; while { isTrained.not } { 0.05.wait } };
			knn.dump { |d| knnDump = d; done = true; cond.signalOne };
			cond.wait { done };
			if(mlpTrained) {
				done = false;
				mlp.dump { |d| mlpDump = d; done = true; cond.signalOne };
				cond.wait { done };
			};
			classNames.do { |c, i|
				perClass[c] = [labels.values.count { |l| l == c }];
				indices[c] = [i];
			};
			dict = Dictionary[
				"meta" -> Dictionary[
					"header" -> "Classifier Training Analysis",
					"info" -> Dictionary[
						"date_analyzed" -> DataKnot.timeStamp,
						"num_entries" -> points.size,
						"num_classes" -> classNames.size,
						"class_names" -> classNames.asArray,
						"num_entries_per_class" -> perClass,
						"class_indices" -> indices,
						"class_means" -> means,
						"mlp_trained" -> mlpTrained.binaryValue,
						"python_trained" -> 0,
						"scaler" -> "none"
					],
					"setttings" -> Dictionary[
						"descriptors" -> (analysisInfo[\descriptors] ? analysisInfo["descriptors"] ? "mfcc"),
						"fftsettings" -> (analysisInfo[\fftsettings] ? analysisInfo["fftsettings"] ? [256, 64, 512]),
						"numframes" -> (analysisInfo[\numframes] ? analysisInfo["numframes"] ? 256),
						"comment" -> "analyzed at % sampling rate".format(server.sampleRate.asInteger)
					]
				],
				"dataset" -> DKJSON.datasetDict(points),
				"labelset" -> this.prLabelDict,
				"classifier" -> this.prPlain(knnDump)
			];
			mlpDump !? { dict["mlpclassifier"] = this.prPlain(mlpDump) };
			DKJSON.write(dict, path);
			"DKClassifier: wrote %".format(path).postln;
			action.value(path);
		}
	}

	prPlain { |obj|
		^case
		{ obj.isKindOf(Dictionary) } {
			var d = Dictionary.new;
			obj.keysValuesDo { |k, v| d[k.asString] = this.prPlain(v) };
			d
		}
		{ obj.isArray and: { obj.isString.not } } { obj.collect { |x| this.prPlain(x) } }
		{ obj }
	}

	print {
		"DKClassifier (%) - % entries, % classes".format(type, points.size, classNames.size).postln;
		classNames.do { |c| "  %: % entries".format(c, labels.values.count { |l| l == c }).postln };
	}

	free {
		[dataSet, labelSet, knn, mlp, queryBuffer].do { |x| x !? { x.free } };
		dataSet = labelSet = knn = mlp = queryBuffer = nil;
		isTrained = mlpTrained = false;
	}
}
