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
	var <corpus, <numClusters, <timescale, <selection, <clusters, <means, <labels, scaled;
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


// dk.corpusclustersampler~ : every onset is analyzed (DKDescriptors), matched to a cluster, and a random entry
// of that cluster is played. (The matching happens in the language, so latency is higher than DKCorpusSampler.)
DKCorpusClusterSampler {
	var <cluster, <analyzer, <>out, <>amp, <>action;

	*new { |server, corpus, numClusters = 8, in, out = 0, amp = 1, action, timescale = \short|
		^super.new.init(server, corpus, numClusters, in, out, amp, action, timescale)
	}

	init { |server, corpus, k, in, argOut, argAmp, argAction, ts|
		out = argOut; amp = argAmp; action = argAction;
		cluster = DKCorpusCluster(corpus, k, ts);
		DKCorpus.addPlayDef;
		analyzer = DKDescriptors(server, in, { |v|
			var c = cluster.clusterOf(v);
			var id = cluster.choose(c);
			id !? { corpus.play(id, out, amp) };
			action.value(id, c, v);
		});
	}

	numClusters_ { |k| cluster.numClusters = k }
	set { |...args| analyzer.set(*args) }
	free { analyzer.free }
}


// analysis + classification (dk.class*~): action receives (label, index, values)
// output: \symbol (label), \index (from 0) or \normalized (index / (numClasses - 1))
DKClassAnalyzer {
	var <classifier, <analyzer, <>action, <>output;

	*new { |server, classifier, analyzerClass, in, action, output = \symbol ...analyzerArgs|
		^super.new.init(server, classifier, analyzerClass ? DKMFCC, in, action, output, analyzerArgs)
	}

	init { |server, argClassifier, cls, in, argAction, argOutput, args|
		classifier = argClassifier;
		action = argAction;
		output = argOutput;
		analyzer = cls.new(server, in, { |v| this.prClassify(v) }, *args);
	}

	prClassify { |values|
		classifier.predict(values, { |label, index|
			var o = switch(output,
				\index, { index },
				\normalized, { index / (classifier.numClasses - 1).max(1) },
				{ label }
			);
			action.value(o, index, values, this);
		});
	}

	set { |...args| analyzer.set(*args) }
	free { analyzer.free }
}
