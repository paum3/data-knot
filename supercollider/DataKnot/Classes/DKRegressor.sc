/*
DKRegressor
Port of dk.regressorcreate~ + dk.regressor.

Map any input (descriptors, controller data, x/y positions...) to any number of synth parameters
with a neural network (FluidMLPRegressor). Add input -> output pairs, train, then predict.
Reads and writes Data Knot "Regressor Analysis" .json files (the fits/input_regressor network,
its output normalization and the parameter names), so regressors made in Max work here as well.
*/

DKRegressor {
	var <server, <inDims, <outDims, <>outputNames;
	var <inputs, <outputs, <counter = 0;
	var <inputSet, <outputSet, <mlp, <inBuffer, <outBuffer;
	var <>hiddenLayers, <outputNorm, <isTrained = false, <lastLoss;
	var <>info;

	*new { |server, inDims = 2, outDims = 2, outputNames, hiddenLayers|
		^super.new.init(server, inDims, outDims, outputNames, hiddenLayers)
	}

	*read { |server, path, action|
		^this.new(server).read(path, action)
	}

	init { |argServer, argIn, argOut, argNames, argLayers|
		server = argServer ? Server.default;
		inDims = argIn;
		outDims = argOut;
		outputNames = argNames ?? { (1..outDims).collect { |i| ("param" ++ i).asSymbol } };
		hiddenLayers = argLayers;
		inputs = Dictionary.new;
		outputs = Dictionary.new;
		info = ();
	}

	size { ^inputs.size }

	addPoint { |input, output|
		var id = counter.asString;
		input = input.asArray;
		output = output.asArray;
		if(input.size != inDims) { Error("DKRegressor: input needs % values".format(inDims)).throw };
		if(output.size != outDims) { Error("DKRegressor: output needs % values".format(outDims)).throw };
		counter = counter + 1;
		inputs[id] = input.collect(_.asFloat);
		outputs[id] = output.collect(_.asFloat);
		isTrained = false;
		^id
	}

	removePoint { |id| inputs.removeAt(id.asString); outputs.removeAt(id.asString) }

	clear {
		inputs = Dictionary.new;
		outputs = Dictionary.new;
		counter = 0;
		isTrained = false;
		mlp !? { mlp.clear };
	}

	prEnsureObjects {
		inputSet = inputSet ?? { FluidDataSet(server) };
		outputSet = outputSet ?? { FluidDataSet(server) };
		inBuffer = inBuffer ?? { Buffer.alloc(server, inDims) };
		outBuffer = outBuffer ?? { Buffer.alloc(server, outDims) };
		mlp = mlp ?? {
			FluidMLPRegressor(server,
				hiddenLayers: hiddenLayers ?? { DataKnot.hiddenLayersFor(inDims, outDims) },
				activation: 3, outputActivation: 0, maxIter: 100,
				learnRate: 0.1, momentum: 0.1, batchSize: 50, validation: 0)
		};
	}

	// runs `iterations` rounds of training (100 epochs each), call again to keep training
	train { |action, iterations = 10|
		forkIfNeeded {
			var cond = CondVar(), count = 0, done = false;
			inputs.isEmpty.if { Error("DKRegressor: nothing to train, add points first").throw };
			this.prEnsureObjects;
			server.sync;
			inputSet.load(DKJSON.datasetDict(inputs), { count = count + 1; cond.signalOne });
			outputSet.load(DKJSON.datasetDict(outputs), { count = count + 1; cond.signalOne });
			cond.wait { count == 2 };
			iterations.do { |i|
				done = false;
				mlp.fit(inputSet, outputSet, { |loss| lastLoss = loss; done = true; cond.signalOne });
				cond.wait { done };
				"DKRegressor: training % / %, loss %".format(i + 1, iterations, lastLoss.round(0.00001)).postln;
			};
			isTrained = true;
			action.value(lastLoss, this);
		}
	}

	prDenormalize { |vals|
		^outputNorm !? {
			vals.collect { |v, i|
				v.linlin(outputNorm[\min], outputNorm[\max], outputNorm[\dataMin][i], outputNorm[\dataMax][i], nil)
			}
		} ?? { vals }
	}

	// action receives the predicted output values (Array) and an Event of name -> value
	predict { |input, action|
		isTrained.not.if { "DKRegressor: train or read a regressor first".warn; ^this };
		inBuffer.setn(0, input.asArray);
		mlp.predictPoint(inBuffer, outBuffer, {
			outBuffer.getn(0, outDims, { |vals|
				vals = this.prDenormalize(vals);
				action.value(vals, outputNames.collect { |n, i| [n.asSymbol, vals[i]] }.flatten.asEvent, this)
			})
		});
	}

	// ---------------------------------------------------------------------------------

	read { |path, action|
		forkIfNeeded {
			var raw, metaInfo, fits, mlpDict, cond = CondVar(), done = false;
			path = path.standardizePath;
			raw = DKJSON.read(path);
			metaInfo = raw["meta"] !? { raw["meta"]["info"] } ?? { Dictionary.new };
			fits = raw["fits"] ? Dictionary.new;
			this.clear;
			raw["data"]["datasets"]["input"]["data"].keysValuesDo { |id, v| inputs[id] = v.collect(_.asFloat) };
			raw["data"]["datasets"]["output"]["data"].keysValuesDo { |id, v| outputs[id] = v.collect(_.asFloat) };
			counter = (inputs.keys.asArray.collect(_.asInteger).maxItem ? -1) + 1;
			inDims = inputs.values.asArray.first.size;
			outDims = outputs.values.asArray.first.size;
			outputNames = (metaInfo["output_parameter_names"] ?? { (1..outDims).collect { |i| "param" ++ i } }).collect(_.asSymbol);
			info = (title: metaInfo["title"], description: metaInfo["description"], comment: metaInfo["comment"]);
			fits["input_normalization"] !? { |n|
				n = DKJSON.numify(n);
				outputNorm = (min: n["min"], max: n["max"], dataMin: n["data_min"], dataMax: n["data_max"]);
			};
			this.prEnsureObjects;
			server.sync;
			mlpDict = fits["input_regressor"];
			if(mlpDict.notNil) {
				mlp.load(Dictionary["layers" -> DKJSON.numify(mlpDict["layers"])], { done = true; cond.signalOne });
				cond.wait { done };
				isTrained = true;
			} {
				"DKRegressor: no trained network in %, call -train".format(path).warn;
			};
			"DKRegressor: loaded % (% -> % dims, % points)".format(info[\title], inDims, outDims, inputs.size).postln;
			action.value(this);
		}
	}

	write { |path, action|
		forkIfNeeded {
			var cond = CondVar(), done = false, mlpDump, dict, fits;
			path = path.standardizePath;
			if(path.endsWith(".json").not) { path = path ++ ".json" };
			if(isTrained.not) { "DKRegressor: writing an untrained regressor".warn } {
				mlp.dump { |d| mlpDump = d; done = true; cond.signalOne };
				cond.wait { done };
			};
			fits = Dictionary.new;
			mlpDump !? { fits["input_regressor"] = this.prPlain(mlpDump) };
			outputNorm !? {
				fits["input_normalization"] = Dictionary[
					"cols" -> outDims, "min" -> outputNorm[\min], "max" -> outputNorm[\max],
					"data_min" -> outputNorm[\dataMin], "data_max" -> outputNorm[\dataMax]
				]
			};
			dict = Dictionary[
				"meta" -> Dictionary[
					"header" -> "Regressor Analysis",
					"info" -> Dictionary[
						"title" -> (info[\title] ? "*"),
						"description" -> (info[\description] ? "*"),
						"comment" -> (info[\comment] ? "Created with Data Knot for SuperCollider"),
						"date_created" -> DataKnot.timeStamp,
						"num_entries" -> inputs.size,
						"input_dimensions" -> [inDims],
						"output_dimensions" -> [outDims],
						"output_parameter_names" -> outputNames.collect(_.asString),
						"synth_descriptors_analyzed" -> 0,
						"python_trained" -> 0,
						"scaler" -> "none",
						"feature_select" -> 0
					]
				],
				"data" -> Dictionary[
					"datasets" -> Dictionary[
						"input" -> DKJSON.datasetDict(inputs),
						"output" -> DKJSON.datasetDict(outputs)
					]
				],
				"fits" -> fits
			];
			DKJSON.write(dict, path);
			"DKRegressor: wrote %".format(path).postln;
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
		"DKRegressor: % -> % dims, % points, trained: %".format(inDims, outDims, inputs.size, isTrained).postln;
		"  outputs: %".format(outputNames).postln;
	}

	free {
		[inputSet, outputSet, mlp, inBuffer, outBuffer].do { |x| x !? { x.free } };
		inputSet = outputSet = mlp = inBuffer = outBuffer = nil;
		isTrained = false;
	}
}
