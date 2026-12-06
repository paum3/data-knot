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

### Building the plugins
`DataKnotUGens` builds two plugins:
- **DataKnotUGens**: the synthesis and CV cores and `DKConvolve` (zero latency convolution);
- **DataKnotAnalysis**: `DKFrameAnalysis`, the onset analyses computed in the audio thread with the FluCoMa
  algorithms (lowest latency, see below). CMake downloads flucoma-core (needs git), or set
  `-DFLUID_PATH=/path/to/flucoma-core`. `-DDK_BUILD_ANALYSIS=OFF` skips it.

You need CMake, a C++ compiler, git and the SuperCollider source code (only for its headers; `SC_PATH` is the
folder that contains `include/plugin_interface`). Without `SC_PATH`, installed headers are used if found
(Debian/Ubuntu: `sudo apt install supercollider-dev`).
```
git clone --depth 1 --branch Version-3.13.0 https://github.com/supercollider/supercollider.git ~/supercollider-src
cd data-knot/supercollider/DataKnotUGens
cmake -S . -B build -DSC_PATH=$HOME/supercollider-src -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release
cmake --install build --config Release    # copies the plugins into DataKnot/Plugins
```
The server (scsynth) only loads plugins from the Extensions folders, not from the folders added with
`Quarks.install`. If the quark is not inside your Extensions folder, link its `Plugins` folder there and reboot
the server (`DKFrameAnalysis.available` warns when this is needed):
```
ln -s /path/to/data-knot/supercollider/DataKnot/Plugins ~/.local/share/SuperCollider/Extensions/DataKnotPlugins
```
(macOS: `~/Library/Application Support/SuperCollider/Extensions`, Windows: `Platform.userExtensionDir`.)

The plugins are `.scx` files on macOS and Windows. On Linux, SuperCollider 3.15 uses `.scx` too (`.so` is deprecated),
older versions only load `.so`: CMake chooses from the version of the source in `SC_PATH`, or set
`-DDK_PLUGIN_SUFFIX=.scx` (or `.so`). Don't keep both in `Plugins`.
The GitHub workflow `.github/workflows/supercollider-ugens.yml` builds them for macOS, Windows and Linux.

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
| Setups / predicted matching | `DKSetup`, `DKSetupCreate`, `DKCorpus.setup` + timescale `\predicted` | `dk.setupcreate~`, `match predicted` |

Some of these need FluCoMa objects that are not used elsewhere: `FluidOnsetFeature`, `FluidNoveltyFeature`,
`FluidTransients`, `FluidHPSS`, `FluidSines`, `FluidNMFFilter`, `FluidBufNMF`, `FluidUMAP`, `FluidGrid` (all part
of the standard FluCoMa release).

### How the analysis works (latency)
Everything runs on the server, the language is never in the audio path. With the DataKnotAnalysis plugin, the
analysis of the window after an onset is computed in the audio thread (`DKFrameAnalysis`), in the control block
in which the window is complete, with the same FluCoMa algorithms and settings as the Max version (the values are
identical). Matching (`FluidKDTree.kr`), classification (`FluidKNNClassifier.kr` / `FluidMLPClassifier.kr`),
prediction (`FluidMLPRegressor.kr`) and playback happen in the same control block. Measured from onset to the start
of playback: 222-254 samples at 48k (the 256 sample window, quantized to control blocks); before, with the chain of
`FluidBuf*` processes, it was 730-830 samples. Without the plugin the analyzers fall back to that chain
(`DKAnalyzer.engine = \flucoma` forces it).

Convolution (`DKConvolver`, `DKCorpusConvolver`, input mode 6) has no latency either (`DKConvolve`).

## Quick start
```supercollider
s.options.memSize = 2 ** 17;
s.options.numWireBufs = 512;  // for the spectral compensation of DKCorpusSampler
s.options.hardwareBufferSize = 64;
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
- Setup (`setup_*.json`), shatter (`shatter_*.json`), concat corpus and single file (segmented) corpus files are
  read and written in the Max formats too.
- Big `.json` files are read in pieces (`DKJSON`): parsing a big file in one call can crash sclang 3.13.

## Differences with the Max version
- The analyses give the same values as Max for the 256 sample window (descriptors, mel bands, MFCCs, spectral
  shape, sines). The `medium`/`all` time scales of corpus analysis and the time centroid are close but not identical.
- Equivalents, not exact translations (no documented algorithm): `twist~`, `curve~`, `cross~`, `mc.mixdown~`
  panning, `peaklim~`, the `dk.onsetfreeze~` reverb, `dk.spectralshapefilter~`, the amount mapping of the spectral
  compensation and the timestretch modes (granular, `Warp1`).
- `DKBopPad` and `DKEraeTouch` are not tested with the hardware.
