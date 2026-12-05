/*
Clustering and the "class" analyzers:
  DKKMeans               k-means clustering (language side, k-means++ or seeded)
  DKClusterCreate        dk.clustercreate: cluster analysis frames into classes, write a classifier .json
  DKCorpusCluster        dk.corpusclustermatch: divide a corpus into clusters, pick random entries from a cluster
  DKCorpusClusterSampler dk.corpusclustersampler~: onset -> cluster of the input -> random entry of that cluster
  DKClassAnalyzer        dk.classdescriptors~, dk.classmfccs~, dk.classmelbands~, dk.classspectralshape~,
                         dk.classkitchensink~, dk.classsines~: analysis + classification in one object
*/

DKKMeans {
	// points: Array of Arrays. returns (labels: [cluster index per point], means: [...])
	*fit { |points, k = 8, seeds, maxIter = 100|
		var means, labels, changed = true, iter = 0;
		points = points.collect { |p| p.asArray.asFloat };
		k = k.min(points.size).max(1);
		means = seeds !? { seeds.collect(_.asFloat) } ?? { this.initPlusPlus(points, k) };
		labels = 0 ! points.size;
		while { changed and: { iter < maxIter } } {
			changed = false;
			points.do { |p, i|
				var l = this.nearest(p, means);
				if(l != labels[i]) { labels[i] = l; changed = true };
			};
			means = means.collect { |m, c|
				var members = points.select { |p, i| labels[i] == c };
				if(members.isEmpty) { m } { members.sum / members.size }
			};
			iter = iter + 1;
		};
		^(labels: labels, means: means, iterations: iter)
	}

	*nearest { |p, means|
		var best = 0, bestD = inf;
		means.do { |m, i| var d = (p - m).squared.sum; if(d < bestD) { bestD = d; best = i } };
		^best
	}

	*initPlusPlus { |points, k|
		var means = [points.choose];
		(k - 1).do {
			var d = points.collect { |p| means.collect { |m| (p - m).squared.sum }.minItem };
			means = means.add(points.wchoose(if(d.sum > 0) { d.normalizeSum } { (1 ! points.size).normalizeSum }));
		};
		^means
	}
}


// dk.clustercreate: add analysis frames (e.g. from DKMFCC), cluster them, and get a DKClassifier whose classes
// are the clusters ("1", "2", ...). seed: give example frames per class instead of a number of clusters.
DKClusterCreate {
	var <server, <points, <seeds, <result, <classifier;
	var <>numClusters, <>type;

	*new { |server, numClusters = 8, type = \knn| ^super.newCopyArgs(server ? Server.default, List.new, Dictionary.new).init(numClusters, type) }

	init { |k, t| numClusters = k; type = t }

	size { ^points.size }
	addPoint { |values| points.add(values.asArray.asFloat) }
	clear { points = List.new; result = nil }

	// manual seeding: example frames for a class name (dk.clustercreate seed mode)
	addSeed { |label, values| seeds[label.asString] = (seeds[label.asString] ? []).add(values.asArray.asFloat) }
	clearSeeds { seeds = Dictionary.new }

	// record frames from an analyzer (call stopListening when done)
	listen { |analyzer|
		analyzer.action = { |v| this.addPoint(v) };
		^analyzer
	}

	// cluster and build a classifier. action receives the DKClassifier
	train { |action|
		var names, seedMeans;
		if(points.isEmpty) { "DKClusterCreate: add points first".warn; ^this };
		if(seeds.notEmpty) {
			names = seeds.keys.asArray.sort;
			seedMeans = names.collect { |n| seeds[n].sum / seeds[n].size };
		};
		result = DKKMeans.fit(points.asArray, seedMeans !? (_.size) ? numClusters, seedMeans);
		names = names ?? { (1..result[\means].size).collect(_.asString) };
		classifier !? { classifier.free };
		classifier = DKClassifier(server, type);
		points.do { |p, i| classifier.addPoint(names[result[\labels][i]], p) };
		classifier.train({ action.value(classifier, this) });
		^this
	}

	labels { ^result !? { result[\labels] } }
	means { ^result !? { result[\means] } }

	write { |path, action|
		if(classifier.isNil) { this.train({ classifier.write(path, action) }) } { classifier.write(path, action) }
	}

	free { classifier !? { classifier.free }; classifier = nil }
}


// dk.corpusclustermatch: divides a corpus into clusters (by its descriptors), then picks entries per cluster
DKCorpusCluster {
	var <corpus, <numClusters, <timescale, <selection, <clusters, <means, <labels, <scaled;
	var <>action;

	*new { |corpus, numClusters = 8, timescale = \short, selection, action|
		^super.new.init(corpus, numClusters, timescale, selection, action)
	}

	init { |c, k, ts, sel, act|
		corpus = c; numClusters = k; timescale = ts; action = act;
		selection = sel ? (0..7);
		this.fit;
	}

	numClusters_ { |k| numClusters = k; this.fit }
	timescale_ { |ts| timescale = ts; this.fit }
	selection_ { |sel| selection = sel.collect { |s| if(s.isNumber) { s } { DataKnot.descriptorNames.indexOf(s.asSymbol) } }; this.fit }

	fit { |seeds|
		var ids = corpus.ids.select { |id| corpus.descriptorsFor(id, timescale).notNil };
		var raw = ids.collect { |id| corpus.descriptorsFor(id, timescale) };
		var stats = DKCorpus.robustStats(raw);
		var res;
		scaled = (median: stats[0], range: stats[1].collect { |r| r.abs.max(1e-9) });
		res = DKKMeans.fit(raw.collect { |v| this.scale(v) }, numClusters, seeds !? { seeds.collect { |s| this.scale(s) } });
		labels = Dictionary.new;
		clusters = Array.fill(res[\means].size, { List.new });
		ids.do { |id, i| labels[id] = res[\labels][i]; clusters[res[\labels][i]].add(id.asInteger) };
		means = res[\means];
	}

	scale { |values| ^selection.collect { |c| (values[c] - scaled[\median][c]) / scaled[\range][c] } }

	// random entry of a cluster (counting from 1, like the int message in Max)
	choose { |cluster|
		var c = clusters[(cluster.asInteger - 1).clip(0, clusters.size - 1)];
		var id = c.choose;
		action.value(id, this);
		^id
	}

	// cluster selected by a 0..1 value (the float message)
	chooseNormalized { |x| ^this.choose((x.clip(0, 1) * (clusters.size - 1)).round.asInteger + 1) }

	// cluster (from 1) closest to 8 raw descriptors
	clusterOf { |values| ^DKKMeans.nearest(this.scale(values), means) + 1 }

	// random entry of the cluster closest to the descriptors
	match { |values| ^this.choose(this.clusterOf(values)) }

	clusterSizes { ^clusters.collect(_.size) }
	print { clusters.do { |c, i| "cluster %: % entries %".format(i + 1, c.size, c.asArray.sort).postln } }
}


// dk.corpusclustersampler~ : every onset is analyzed, the nearest cluster is found and a random entry of that
// cluster is played. Everything runs in one synth on the server (analysis in the audio thread with the
// DataKnotAnalysis plugin), so the latency is the analysis window, like DKCorpusSampler.
DKCorpusClusterSampler {
	classvar <maxClusters = 32;
	var <server, <corpus, <cluster, <in, <in2, <>out, <amp, <>action, <synth, <isRunning = false;
	var <tableBuffer, <entryBuffer, <recBuffer, <buffers, <trigBus, oscFunc, uid, maxPer;
	var <sensitivity = 50, <loudnessComp = 50, <numVoices = 8;

	*new { |server, corpus, numClusters = 8, in, out = 0, amp = 1, action, timescale = \short, in2|
		^super.new.init(server, corpus, numClusters, in, out, amp, action, timescale, in2)
	}

	init { |argServer, argCorpus, k, argIn, argOut, argAmp, argAction, ts, argIn2|
		server = argServer ? Server.default;
		corpus = argCorpus; in = argIn; in2 = argIn2; out = argOut; amp = argAmp; action = argAction;
		uid = UniqueID.next;
		cluster = DKCorpusCluster(corpus, k.min(maxClusters), ts);
		this.start;
	}

	numClusters_ { |k| cluster.numClusters = k.min(maxClusters); this.prUpdate }
	// re-cluster from seeds (lists of 8 descriptors)
	seed { |seeds| cluster.fit(seeds); this.prUpdate }

	// cluster table: per cluster [count, entry indices...], entries: [bufnum, loudness] per corpus index
	prTables {
		var t = Array.fill(maxClusters * (maxPer + 1), 0);
		cluster.clusters.do { |c, i|
			t[i * (maxPer + 1)] = c.size;
			c.do { |id, j| t[i * (maxPer + 1) + 1 + j] = corpus.indexOf(id) };
		};
		^t
	}

	prEntries { ^corpus.ids.collect { |id| [corpus.bufferFor(id) !? (_.bufnum) ? -1, corpus.coll[id] !? { corpus.coll[id][40] } ? -20] }.flatten }

	prMeans {
		var m = Array.fill(maxClusters * 8, 1e9);
		cluster.means.do { |mean, i| mean.do { |v, j| m[i * 8 + cluster.selection[j]] = v } };
		^m
	}

	prScale {
		var med = 0 ! 8, rng = 1 ! 8, used = 0 ! 8;
		cluster.selection.do { |c| med[c] = cluster.scaled[\median][c]; rng[c] = cluster.scaled[\range][c]; used[c] = 1 };
		^[med, rng, used]
	}

	prUpdate {
		var sc = this.prScale;
		synth.isNil.if { ^this };
		tableBuffer.sendCollection(this.prTables);
		synth.setn(\means, this.prMeans, \median, sc[0], \range, sc[1], \used, sc[2]);
	}

	makeDef {
		var mult = DataKnot.srMultiplier(server.sampleRate), nF = 256 * mult, nv = numVoices, mp = maxPer, kmax = maxClusters;
		var silentBuf = corpus.buffers !? { corpus.buffers.first.bufnum } ? 0;
		var fft = DKDescriptors.fftSettings(256, mult);
		^SynthDef("dk_clustersampler_%".format(uid).asSymbol, { |in = 0, in2 = 0, out = 0, trigOut, rec, table, entries,
			sensitivity = 50, floor = -70, lockout = 30, inputMode = 0, active = 1, loudnessComp = 50, amp = 1, rate = 1, replyID = 0|
			var means = NamedControl.kr(\means, 1e9 ! (kmax * 8));
			var median = NamedControl.kr(\median, 0 ! 8), range = NamedControl.kr(\range, 1 ! 8), used = NamedControl.kr(\used, 1 ! 8);
			var recSig, trig, gate, vals, done, q, dists, best, count, pick, entry, bufnum, sampleLoud, gain, play, voices, n, bufs = Dictionary.new;
			DKDescriptors.bufferKeys.do { |key| bufs[key] = NamedControl.kr(key, 0) };
			#recSig, trig, gate = DKAnalyzer.buildFront(InFeedback.ar(in), InFeedback.ar(in2), inputMode, sensitivity, floor, lockout, active);
			if(DKDescriptors.useFrameAnalysis) {
				#vals, done = DKDescriptors.buildFrame(recSig, trig, nF, 256, mult);
			} {
				var startK, goK;
				#startK, goK = DKAnalyzer.buildRecorder(recSig, trig, rec, nF);
				#vals, done = DKDescriptors.buildChain(rec, startK, nF, goK, bufs, fft);
			};
			q = 8.collect { |j| (vals[j] - median[j]) / range[j] * used[j] };
			dists = kmax.collect { |c| 8.collect { |j| (q[j] - (means[c * 8 + j] * used[j])).squared }.sum };
			// index of the smallest distance
			best = dists.collect { |d, c| [d, c] }.reduce { |a, b| var lt = b[0] < a[0]; [Select.kr(lt, [a[0], b[0]]), Select.kr(lt, [a[1], b[1]])] }[1];
			count = BufRd.kr(1, table, best * (mp + 1), 0, 0);
			play = done * (count > 0);
			pick = TIRand.kr(0, (count - 1).max(0), play);
			entry = BufRd.kr(1, table, best * (mp + 1) + 1 + pick, 0, 0);
			bufnum = BufRd.kr(1, entries, entry * 2, 0, 0);
			sampleLoud = BufRd.kr(1, entries, entry * 2 + 1, 0, 0);
			gain = ((vals[0] - sampleLoud) * loudnessComp * 0.01).clip(-36, 24).dbamp;
			n = PulseCount.kr(play);
			voices = nv.collect { |v|
				var vt = play * (((n - 1) % nv) |==| v);
				var b = Select.kr(PulseCount.kr(vt) > 0, [silentBuf, Latch.kr(bufnum, vt)]), g = Latch.kr(gain, vt), r = Latch.kr(rate, vt);
				var dur = (BufDur.kr(b) / r.abs.max(0.01)).max(0.01);
				var env = EnvGen.kr(Env([0, 1, 1, 0], [0.001, (dur - 0.006).max(0), 0.005]), vt);
				PlayBuf.ar(2, b, r * BufRateScale.kr(b), vt) * env * g
			};
			Out.ar(out, voices.sum * amp);
			Out.ar(trigOut, [trig, gate, T2A.ar(play)]);
			SendReply.kr(play, '/dk/clustersampler', [entry, best] ++ vals, replyID);
		})
	}

	start {
		if(isRunning) { ^this };
		isRunning = true;
		forkIfNeeded {
			var def, sc;
			while { corpus.isReady.not } { 0.05.wait };
			maxPer = corpus.size;
			in = in ?? { server.options.numOutputBusChannels };
			in2 = in2 ?? { in.asBus.index + 1 };
			tableBuffer = Buffer.alloc(server, maxClusters * (maxPer + 1), 1);
			entryBuffer = Buffer.alloc(server, corpus.size * 2, 1);
			trigBus = Bus.audio(server, 3);
			if(DKDescriptors.useFrameAnalysis.not) {
				recBuffer = Buffer.alloc(server, (server.sampleRate * 5).asInteger * 2, 1);
				buffers = DKDescriptors.allocBuffers(server);
			} { buffers = Dictionary.new };
			server.sync;
			tableBuffer.sendCollection(this.prTables);
			entryBuffer.sendCollection(this.prEntries);
			def = this.makeDef;
			def.add;
			server.sync;
			oscFunc = OSCFunc({ |m|
				var id;
				if(m[2] == uid) {
					id = corpus.idAt(m[3].asInteger);
					action.value(id !? (_.asInteger), m[4].asInteger + 1, m[5..], this);
				}
			}, '/dk/clustersampler', server.addr);
			sc = this.prScale;
			synth = Synth(def.name, [in: in.asBus.index, in2: in2.asBus.index, out: out, trigOut: trigBus, rec: recBuffer ? 0,
				table: tableBuffer, entries: entryBuffer, sensitivity: sensitivity, loudnessComp: loudnessComp, amp: amp, replyID: uid]
				++ buffers.asKeyValuePairs.collect(_.asUGenInput), server.defaultGroup, \addToTail);
			synth.setn(\means, this.prMeans, \median, sc[0], \range, sc[1], \used, sc[2]);
		}
	}

	set { |...args| synth !? { synth.set(*args) } }
	amp_ { |a| amp = a; this.set(\amp, a) }
	loudnessComp_ { |v| loudnessComp = v; this.set(\loudnessComp, v) }
	sensitivity_ { |v| sensitivity = v; this.set(\sensitivity, v) }
	onsetBus { ^trigBus !? { Bus(\audio, trigBus.index, 1, server) } }
	playBus { ^trigBus !? { Bus(\audio, trigBus.index + 2, 1, server) } }

	free {
		isRunning = false;
		oscFunc !? { oscFunc.free };
		synth !? { synth.free };
		[tableBuffer, entryBuffer, recBuffer, trigBus].do { |x| x !? { x.free } };
		buffers !? { buffers.do(_.free) };
		synth = nil;
	}
}


// analysis + classification (dk.class*~): action receives (output, index, values, this)
// output: \symbol (label), \index (from 0, in the order of classifier.classNames) or \normalized
// The classification runs on the server in the same synth as the analysis (FluidKNNClassifier.kr /
// FluidMLPClassifier.kr), so the class is known in the control block in which the analysis is done.
// The class index is also written to classBus (control rate), and a trigger to readyBus.
DKClassAnalyzer {
	var <classifier, <analyzer, <>action, <>output, <classBus, <queryBuffer, <resultBuffer, order, uid;

	*new { |server, classifier, analyzerClass, in, action, output = \symbol ...analyzerArgs|
		^super.new.init(server, classifier, analyzerClass ? DKMFCC, in, action, output, analyzerArgs)
	}

	init { |server, argClassifier, cls, in, argAction, argOutput, args|
		server = server ? Server.default;
		classifier = argClassifier;
		action = argAction;
		output = argOutput;
		uid = UniqueID.next;
		// analyzerArgs: keyword pairs for the analyzer, e.g. \sensitivity, 40
		analyzer = cls.performKeyValuePairs(\new, [server: server, in: in, autoStart: false] ++ args);
		forkIfNeeded {
			var dims, cond = CondVar(), done = false;
			while { classifier.isTrained.not } { 0.05.wait };
			dims = classifier.dims;
			if(dims != analyzer.numValues) {
				"DKClassAnalyzer: the classifier has % dimensions, % gives %".format(dims, cls.name, analyzer.numValues).warn;
			};
			classifier.serverLabels { |o| order = o; done = true; cond.signalOne };
			cond.wait { done };
			queryBuffer = Buffer.alloc(server, dims);
			resultBuffer = Buffer.alloc(server, 1);
			classBus = Bus.control(server, 1);
			server.sync;
			analyzer.serverKey = "class%".format(uid);
			analyzer.serverFunc = { |vals, done|
				var writes = vals.keep(dims).collect { |v, i| BufWr.kr(v, queryBuffer, i, 0) };
				var qTrig = done + writes.collect { |w| w.abs.min(0) }.sum;
				var found = classifier.kr(qTrig, queryBuffer, resultBuffer);
				var idx = BufRd.kr(1, resultBuffer, 0 + found.min(0), 0, 0);
				var ready = done;
				Out.kr(classBus, Latch.kr(idx, ready));
				[[idx] ++ vals, ready]
			};
			analyzer.action = { |v| this.prClassified(v) };
			analyzer.start;
		}
	}

	prClassified { |v|
		var serverIdx = v[0].asInteger, label, index, o;
		label = order !? { order[serverIdx] } ? serverIdx.asString;
		index = classifier.classNames.indexOfEqual(label) ? serverIdx;
		o = switch(output,
			\index, { index },
			\normalized, { index / (classifier.numClasses - 1).max(1) },
			{ label }
		);
		action.value(o, index, v[1..], this);
	}

	readyBus { ^analyzer.readyBus }
	onsetBus { ^analyzer.onsetBus }
	set { |...args| analyzer.set(*args) }
	free {
		analyzer.free;
		[queryBuffer, resultBuffer, classBus].do { |x| x !? { x.free } };
	}
}
