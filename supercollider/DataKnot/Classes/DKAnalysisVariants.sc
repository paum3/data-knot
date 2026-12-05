/*
More analysis: spectral onset detection (dk.spectralonset~), novelty (dk.novelty~), spectral shape
(dk.spectralshape~), the combined analysis (dk.kitchensink~) and the realtime analysis variants (dk.*rt~).

Every DKAnalyzer can be triggered in four ways (setOnsetMode):
  \amplitude  dk.onset~ (default)
  \spectral   dk.spectralonset~
  \trigger    external triggers from a bus (dk.triggerframe~)
  \clock      a constant clock (dk.realtimeframe~), which is what the *RT classes use
*/

// dk.spectralonset~ : onset detection on the rectified complex domain spectral difference
// returns [trigger, gate] (audio rate). Needs FluidOnsetFeature
DKSpectralOnset {
	*ar { |in, sensitivity = 50, lockout = 30, smoothing = 1, windowSize = 256, hopSize = 64, fftSize = 512, onThreshold, offThreshold|
		var th = this.thresholds(sensitivity);
		var feature = this.feature(in, smoothing, windowSize, hopSize, fftSize);
		^DKSchmitt.ar(K2A.ar(feature), onThreshold ? th[0], offThreshold ? th[1], lockout)
	}

	*feature { |in, smoothing = 1, windowSize = 256, hopSize = 64, fftSize = 512|
		^FluidOnsetFeature.kr(in, 9, smoothing.max(1), 1, windowSize, hopSize, fftSize, fftSize)
	}

	// sensitivity (0..100) -> [on threshold, off threshold], as in dk.spectralonset~
	*thresholds { |sensitivity = 50|
		var lo = sensitivity.clip(0, 50) / 50, hi = (sensitivity.clip(50, 100) - 50) / 50;
		var sel = DKSynthUtil.gt(sensitivity, 50);
		var on = if(sensitivity.isNumber) {
			if(sensitivity > 50) { hi.linlin(0, 1, 1.35, 0.55) } { lo.linlin(0, 1, 2.5, 1.35) }
		} { Select.kr(sel, [lo.linlin(0, 1, 2.5, 1.35), hi.linlin(0, 1, 1.35, 0.55)]) };
		var off = if(sensitivity.isNumber) {
			if(sensitivity > 50) { hi.linlin(0, 1, 0.36, 0.42) } { lo.linlin(0, 1, 0.35, 0.36) }
		} { Select.kr(sel, [lo.linlin(0, 1, 0.35, 0.36), hi.linlin(0, 1, 0.36, 0.42)]) };
		^[on, off]
	}
}


// dk.novelty~ : novelty based segmentation. algorithm: 0 spectrum, 1 mfcc, 2 chroma, 3 pitch, 4 loudness
// window: kernel size in ms. returns [trigger, gate] (audio rate). Needs FluidNoveltyFeature
DKNovelty {
	*ar { |in, sensitivity = 50, algorithm = 0, window = 200, lockout = 200, smoothing = 0, onThreshold, offThreshold|
		var th = this.thresholds(sensitivity);
		var hop = 512;
		var kernel = ((window * 0.001 * 44100 / hop).round.asInteger.max(1) * 2 + 1).max(3);
		var filter = ((smoothing * 0.001 * 44100 / hop).round.asInteger * 2 + 1).max(1);
		var nov = FluidNoveltyFeature.kr(in, algorithm, kernel, filter, 1024, hop, 1024, 1024, kernel, filter);
		^DKSchmitt.ar(K2A.ar(nov), onThreshold ? th[0], offThreshold ? th[1], lockout)
	}

	*thresholds { |sensitivity = 50|
		var on = if(sensitivity.isNumber) {
			if(sensitivity > 50) { sensitivity.linlin(50, 100, 0.2, 0.07) } { sensitivity.linlin(0, 50, 1, 0.2) }
		} { Select.kr(DKSynthUtil.gt(sensitivity, 50), [sensitivity.linlin(0, 50, 1, 0.2), sensitivity.linlin(50, 100, 0.2, 0.07)]) };
		^[on, on]
	}
}


// 9 spectral shape features: centroid, spread, skewness, kurtosis, rolloff (5%, 50%, 95%), flatness, crest
// loudness weighted mean of the frames (dk.spectralshape~)
DKSpectralShape : DKAnalyzer {

	type { ^\spectralshape }
	numValues { ^9 }
	*frameType { ^3 }
	valueNames { ^this.class.names }
	*names { ^#[\centroid, \spread, \skewness, \kurtosis, \rolloff_low, \rolloff_mid, \rolloff_high, \flatness, \crest] }

	*bufferSpecs { ^[\loudBuf, nil, \weightBuf, nil, \shapeBuf, nil, \r50Buf, nil, \r95Buf, nil,
		\shapeStats, [1, 7], \r50Stats, [1, 1], \r95Stats, [1, 1]] }

	*fftSettings { |numFrames, mult = 1| ^(spectral: [256, 64, 512] * mult, pitch: [256, 64, 256] * mult) }

	*buildChain { |rec, start, numFrames, trig, bufs, fft, realtime = true|
		var sw = fft[\spectral];
		var loud, weights, shape, r50, r95, stats, done, s, args;
		args = { |dest, select, roll|
			FluidBufSpectralShape.kr(rec, start, numFrames, 0, 1, dest, select: select,
				minFreq: 0, maxFreq: 20000, rolloffPercent: roll, unit: 1, power: 1,
				windowSize: sw[0], hopSize: sw[1], fftSize: sw[2], padding: 2, trig: trig, blocking: 1)
		};
		loud = FluidBufLoudness.kr(rec, start, numFrames, 0, 1, bufs[\loudBuf], select: [\loudness],
			kWeighting: 1, truePeak: 0, windowSize: sw[0], hopSize: sw[1], padding: 2, trig: trig, blocking: 1);
		shape = args.(bufs[\shapeBuf], [\centroid, \spread, \skewness, \kurtosis, \rolloff, \flatness, \crest], 5);
		r50 = args.(bufs[\r50Buf], [\rolloff], 50);
		r95 = args.(bufs[\r95Buf], [\rolloff], 95);
		weights = FluidBufScale.kr(bufs[\loudBuf], destination: bufs[\weightBuf],
			inputLow: -100, inputHigh: 0, clipping: 3, trig: Done.kr(loud), blocking: 1);
		stats = [[shape, \shapeBuf, \shapeStats], [r50, \r50Buf, \r50Stats], [r95, \r95Buf, \r95Stats]].collect { |x|
			FluidBufStats.kr(bufs[x[1]], stats: bufs[x[2]], select: [\mean], weights: bufs[\weightBuf],
				trig: Done.kr(weights) * Done.kr(x[0]), blocking: 1)
		};
		done = this.once(stats.collect(Done.kr(_)).reduce('*'), trig);
		s = BufRd.kr(7, bufs[\shapeStats], 0, 0, 1);
		^[[s[0], s[1], s[2], s[3], s[4], BufRd.kr(1, bufs[\r50Stats], 0, 0, 1), BufRd.kr(1, bufs[\r95Stats], 0, 0, 1), s[5], s[6]], done]
	}

	asEvent { |vals|
		vals = vals ? values;
		^vals !? { this.valueNames.collect { |n, i| [n, vals[i]] }.flatten.asEvent }
	}
}


// several analyses of the same window in one synth. dk.kitchensink~ = DKKitchenSink
// (8 descriptors + 40 mel bands + 104 MFCC values = 152 values)
DKMultiAnalyzer : DKAnalyzer {
	*components { ^this.subclassResponsibility(thisMethod) }

	type { ^this.class.name.asString.toLower.asSymbol }
	numValues { ^this.class.components.sum { |c| c.new(autoStart: false).numValues } }

	*bufferSpecs {
		^this.components.collect { |c, i|
			c.bufferSpecs.clump(2).collect { |kv| ["c%_%".format(i, kv[0]).asSymbol, kv[1]] }.flatten
		}.flatten
	}

	*buildChain { |rec, start, numFrames, trig, bufs, fft, realtime = true|
		var vals = [], flags = [];
		this.components.do { |c, i|
			var sub = Dictionary.new, res;
			c.bufferKeys.do { |k| sub[k] = bufs["c%_%".format(i, k).asSymbol] };
			res = c.buildChain(rec, start, numFrames, trig, sub, c.fftSettings(numFrames / fft[\mult], fft[\mult]), realtime);
			vals = vals ++ res[0];
			flags = flags.add(SetResetFF.kr(res[1], trig));
		};
		^[vals, this.once(flags.reduce('*'), trig)]
	}

	*fftSettings { |numFrames, mult = 1| ^(mult: mult, spectral: [256, 64, 512] * mult) }

	// split a flat list of values into one array per component
	split { |vals|
		var sizes = this.class.components.collect { |c| c.new(autoStart: false).numValues };
		vals = vals ? values;
		^vals !? { vals.clumps(sizes) }
	}
}

DKKitchenSink : DKMultiAnalyzer {
	*components { ^[DKDescriptors, DKMelBands, DKMFCC] }
	*frameType { ^5 }
	*postFrame { |v| ^v.copy.put(6, Select.kr(v[6] < 0, [v[6], DataKnot.pitchFloor])) }
	loudnessIndex { ^0 }

	// (descriptors: [...8], melbands: [...40], mfcc: [...104])
	asEvent { |vals|
		var parts = this.split(vals);
		^parts !? { (descriptors: parts[0], melbands: parts[1], mfcc: parts[2]) }
	}
}


// realtime variants (dk.descriptorsrt~, dk.melbandsrt~, dk.mfccrt~, dk.spectralshapert~, dk.sinesrt~,
// dk.kitchensinkrt~): the last numFrames samples are analyzed every `rate` samples, and the values are
// averaged over the last `history` frames. Frames quieter than `threshold` dB (descriptors only) are dropped.
DKRealtimeAnalyzer {
	*setup { |a, rate, history, threshold, autoStart|
		a.setOnsetMode(\clock, nil, rate);
		a.history = history;
		a.threshold = threshold;
		if(autoStart) { a.start };
		^a
	}
}

DKDescriptorsRT : DKDescriptors {
	*new { |server, in, action, numFrames = 256, rate = 512, history = 6, threshold = -120, target, addAction = \addToTail, autoStart = true|
		^DKRealtimeAnalyzer.setup(super.new(server, in, action, numFrames: numFrames, target: target, addAction: addAction, autoStart: false),
			rate, history, threshold, autoStart)
	}
	*fftSettings { |numFrames, mult = 1| ^(spectral: [512, 128, 512] * mult, pitch: [512, 128, 512] * mult) }
}

DKMelBandsRT : DKMelBands {
	*new { |server, in, action, numFrames = 256, rate = 512, history = 6, target, addAction = \addToTail, autoStart = true|
		^DKRealtimeAnalyzer.setup(super.new(server, in, action, numFrames: numFrames, target: target, addAction: addAction, autoStart: false),
			rate, history, -120, autoStart)
	}
	*fftSettings { |numFrames, mult = 1| ^(spectral: [512, 128, 512] * mult, pitch: [512, 128, 512] * mult) }
}

DKMFCCRT : DKMFCC {
	*new { |server, in, action, numFrames = 256, rate = 512, history = 6, target, addAction = \addToTail, autoStart = true|
		^DKRealtimeAnalyzer.setup(super.new(server, in, action, numFrames: numFrames, target: target, addAction: addAction, autoStart: false),
			rate, history, -120, autoStart)
	}
	*fftSettings { |numFrames, mult = 1| ^(spectral: [512, 128, 512] * mult, pitch: [512, 128, 512] * mult) }
}

DKSpectralShapeRT : DKSpectralShape {
	*new { |server, in, action, numFrames = 256, rate = 512, history = 6, target, addAction = \addToTail, autoStart = true|
		^DKRealtimeAnalyzer.setup(super.new(server, in, action, numFrames: numFrames, target: target, addAction: addAction, autoStart: false),
			rate, history, -120, autoStart)
	}
	*fftSettings { |numFrames, mult = 1| ^(spectral: [512, 128, 512] * mult, pitch: [512, 128, 512] * mult) }
}

DKSinesRT : DKSines {
	*new { |server, in, action, numFrames = 512, rate = 512, history = 6, target, addAction = \addToTail, autoStart = true|
		^DKRealtimeAnalyzer.setup(super.new(server, in, action, numFrames: numFrames, target: target, addAction: addAction, autoStart: false),
			rate, history, -120, autoStart)
	}
	*fftSettings { |numFrames, mult = 1| ^(spectral: [1024, 512, 1024] * mult, pitch: [1024, 512, 1024] * mult) }
}

DKKitchenSinkRT : DKKitchenSink {
	*new { |server, in, action, numFrames = 256, rate = 512, history = 6, threshold = -120, target, addAction = \addToTail, autoStart = true|
		^DKRealtimeAnalyzer.setup(super.new(server, in, action, numFrames: numFrames, target: target, addAction: addAction, autoStart: false),
			rate, history, threshold, autoStart)
	}
}
