# Data Knot for SuperCollider

A SuperCollider port of Data Knot. Like the Max version, it is built on the
[FluCoMa Toolkit](https://www.flucoma.org).

It uses the same analysis settings and the same `.json` files as Data Knot for Max. You can use corpora,
classifiers and regressors in both Max and SuperCollider, and the corpora in `media/Corpora` work as they are.

## Requirements
- SuperCollider 3.12 or higher (tested with 3.13)
- FluCoMa for SuperCollider v1.0.9 or higher ([download](https://www.flucoma.org/download/))

## Installation
1. Clone or download this repository.
2. In SuperCollider, run:
   ```supercollider
   Quarks.install("/path/to/data-knot/supercollider/DataKnot");
   ```
3. Recompile the class library and open the `Data Knot` guide in the help browser.

Keep the quark inside the repository to use the example corpora and classifiers. If you move it somewhere
else, set `DataKnot.maxPackagePath = "/path/to/data-knot"`.

## What is included

| SuperCollider | Max | |
|---|---|---|
| `DKOnset` | `dk.onset~` | amplitude based onset detection (pseudo UGen) with sensitivity, floor, lockout and input modes |
| `DKInputFilter` | (input modes) | Sensory Percussion sensor / contact mic filters |
| `DKDescriptors` | `dk.descriptors~` | loudness, centroid, flatness, pitch (+ derivatives / confidence) of 256 samples after each onset |
| `DKMFCC` | `dk.mfcc~` | 13 MFCCs + stats (104 values) after each onset |
| `DKMelBands` | `dk.melbands~` | 40 mel bands after each onset |
| `DKCorpus` | `dk.corpuscreate`, `dk.corpusmatch` | analyze folders into corpora, read/write corpus `.json`, KD-tree matching with descriptor selection, weights and filters |
| `DKCorpusSampler` | `dk.corpussampler~` | onset → analysis → match → polyphonic playback with loudness compensation and round robin |
| `DKClassifier` | `dk.classcreate`, `dk.classmatch` | KNN / MLP classification, reads/writes Data Knot classifier `.json` |
| `DKRegressor` | `dk.regressorcreate~`, `dk.regressor` | MLP regression, reads/writes Data Knot regressor `.json` |

### Synthesis, CV and UI

These need the **DataKnotUGens** plugin (see below). The plugin is a C++ translation of the gen~ code of the Max
synths, so that sample-level feedback works the way it does in Max.

| Synthesis | | CV processing | | UI / controllers | |
|---|---|---|---|---|---|
| `DKFourses` | `dk.fourses~` | `DKTriggerShape` | `dk.triggershape~` | `DKPlotter` | `dk.plotter` |
| `DKRungler` | `dk.rungler~` | `DKCVOnset` | `dk.cvonset~` | `DKDescriptorDisplay` | `dk.descriptordisplay` |
| `DKMangrove` | `dk.mangrove~` | `DKCVGate` | `dk.cvgate~` | `DKClassifierDisplay` | `dk.classifierdisplay` |
| `DKQuantussy` | `dk.quantussy~` | `DKCVScatter` | `dk.cvscatter~` | `DKOnsetDisplay` | `dk.onsetdisplay~` |
| `DKJustFriends` | `dk.justfriends~` | `DKCVSmear` | `dk.cvsmear~` | `DKCorpusList` | `dk.corpuslist` |
| `DKLPG` | `dk.lpg~` | `DKCVCross` | `dk.cvcross~` | `DKGridScale` | `dk.gridscale` |
| `DKKarplus` | `dk.karplus~` | `DKCVControllers` | `dk.cvcontrollers~` | `DKBopPad` | `dk.boppad` |
| `DKShaker` | `dk.shaker~` | | | `DKEraeTouch` | `dk.eraetouch` |
| `DKSnare` | `dk.snare~` | | | | |
| `DKUltrasound` | `dk.ultrasound~` | | | | |
| `DKGongue` | `dk.gongue~` | | | | |
| `DKAVDog` | `dk.avdog~` | | | | |
| `DKWaveguideSnare` | `dk.waveguidesnare~` | | | | |
| `DKWaveguideMesh` | `dk.waveguidemesh~` | | | | |
| `DKResonators`, `DKResonatorModel` | `dk.resonators~` | | | | |
| `DKResonatorsCreate` | `dk.resonatorscreate~` | | | | |
| `DKSinusoidPlayer`, `DKSines` | `dk.sinusoidplayer~`, `dk.sines~` | | | | |
| `DKExciter` | `dk.impulsegeneratorcomplex~` | | | | |

The synths take the same parameters (names, ranges and defaults) as in Max. `DKSynthUtil.randomize(\fourses)` gives
random presets, like the `randomize` message in Max.

### Building the DataKnotUGens plugin
You need CMake, a C++ compiler and the SuperCollider source code (only for its headers):
```
cd data-knot/supercollider/DataKnotUGens
cmake -S . -B build -DSC_PATH=/path/to/supercollider-source -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release
cmake --install build --config Release    # copies the plugin into DataKnot/Plugins
```
The GitHub workflow `.github/workflows/supercollider-ugens.yml` builds it for macOS, Windows and Linux.

### Analysis variants, data, audio processing and concatenation

The full list is in the `Data Knot: analysis variants, data, audio processing and concatenation` guide
(`HelpSource/Guides/DataKnotProcessing.schelp`) and in `Examples/09 Processing.scd`.

| | SuperCollider | Max |
|---|---|---|
| Analysis | `DKSpectralOnset`, `DKNovelty`, `DKSpectralShape`, `DKKitchenSink` | `dk.spectralonset~`, `dk.novelty~`, `dk.spectralshape~`, `dk.kitchensink~` |
| Realtime analysis | `DKDescriptorsRT`, `DKMelBandsRT`, `DKMFCCRT`, `DKSpectralShapeRT`, `DKSinesRT`, `DKKitchenSinkRT` | `dk.*rt~` |
| Analysis triggering | `DKAnalyzer.setOnsetMode` (`\amplitude`, `\spectral`, `\trigger`, `\clock`) | `@mode`, `dk.triggerframe~`, `dk.realtimeframe~` |
| Classification / clustering | `DKClassAnalyzer`, `DKClusterCreate`, `DKCorpusCluster`, `DKCorpusClusterSampler` | `dk.class*~`, `dk.clustercreate`, `dk.corpusclustermatch`, `dk.corpusclustersampler~` |
| Triggers | `DKTriggerBounce`, `DKTriggerCloud`, `DKTriggerDelay`, `DKTriggerLength`, `DKRampTrig`, `DKEnvelope`, `DKProbabilityTrig` | `dk.trigger*~`, `dk.ramp~`, `dk.envelope~`, `dk.probability~` |
| Data | `DKDataBending`, `DKDataDelay`, `DKDataGranular`, `DKDataLooper`, `DKDataTranspose`, `DKDescriptorCurves`, `DKDescriptorReplace`, `DKFilter`, `DKDataSchmitt`, `DKProbability`, `DKQuantizePitch`, `DKControllerPitch`, `DKQuantizeTime`, `DKRamp`, `DKSpeed`, `DKControllers`, `DKSliceCurve`, `DKSequenceClock`, `DKSequenceData`, `DKMetro` | `dk.databending` … `dk.metro~` |
| Audio processing | `DKCrosstalk`, `DKScatter`, `DKScramble`, `DKSift`, `DKSmear`, `DKOnsetFreeze`, `DKMelBandFilter`, `DKSpectralShapeFilter`, `DKTransientExtract`, `DKTransientReplace`, `DKConvolver`, `DKCorpusConvolver`, `DKShatter`, `DKShatterCreate`, `DKSampler`, `DKCorpusPlayer`, `DKOnsetTap` | `dk.crosstalk~` … `dk.onsettap~` |
| Concatenation / maps | `DKConcatCorpus`, `DKConcatSynth`, `DKGridMatch`, `DKControllerMatch` | `dk.concatcreate`, `dk.concatmatch`, `dk.concatsynth~`, `dk.gridmatch`, `dk.controllermatch` |

Some of these need FluCoMa objects that are not used elsewhere: `FluidOnsetFeature`, `FluidNoveltyFeature`,
`FluidTransients`, `FluidHPSS`, `FluidSines`, `FluidNMFFilter`, `FluidBufNMF`, `FluidUMAP`, `FluidGrid` (all part
of the standard FluCoMa release).

### How the analysis works
All the realtime analysis runs on the server. The input goes into a rolling buffer. When an onset is detected,
the synth itself triggers a chain of FluCoMa buffer processes (`FluidBuf*.kr`, chained with `Done.kr`).
The language is never in the audio path. `DKCorpusSampler` also does the KD-tree query (`FluidKDTree.kr`) and
the playback in the same synth.

## Quick start
```supercollider
s.options.memSize = 2 ** 16;
s.boot;

// descriptors of every onset on the first input
d = DKDescriptors(s, action: { |values, analyzer| analyzer.asEvent(values).postln });
d.free;

// play the closest drum sample for every hit
c = DKCorpus.read(s, DataKnot.corporaPath +/+ "Random Drum Samples/corpus_randomdrums.json");
p = DKCorpusSampler(s, c, action: { |id| id.postln });
p.selection = [\loudness, \centroid];
p.loudnessComp = 100;
p.free;
```

You can find more in `DataKnot/Examples` and in the help files.

## Compatibility with Max
- Corpus, classifier and regressor `.json` files work in both directions. Entry ids follow the same
  (case-insensitive alphabetical) file order.
- When a corpus is analyzed, the `short` time scale (256 samples) gives the same values as Max for the 8
  descriptors, the 40 mel bands and the MFCCs. The realtime input is matched against this time scale. The
  `medium`/`all` time scales and the time centroid are close to the Max values but not identical.
- Latency: the analysis chain needs a few round trips through the server's non-realtime thread. Use a small
  hardware buffer (`s.options.hardwareBufferSize`). With a 128 sample buffer it takes about 17 ms from onset to
  sample playback.

## Not ported (yet) / differences
- `dk.setupcreate~` and the MLP-predicted matching of longer time scales, `@select`, descriptor filtering of the
  input, spectral compensation, the zero-crossing lookback, input mode 6 (SP mic correction), corpus creation
  from a single long file (slicing), timestretching in the samplers and the `dk.shatter~` activation output.
- `DKConvolver` uses PartConv (latency of fftSize / 2) instead of the zero latency HIRT convolution.
  `DKCorpusConvolver` and `DKCorpusClusterSampler` match in the language (more latency than `DKCorpusSampler`).
- Max objects without a documented algorithm (`twist~`, `curve~`, `cross~`, `mc.mixdown~` panning, `peaklim~`, the
  `dk.onsetfreeze~` reverb, `dk.spectralshapefilter~`) are replaced by close equivalents. `DKBopPad` and
  `DKEraeTouch` are not tested with the hardware.
