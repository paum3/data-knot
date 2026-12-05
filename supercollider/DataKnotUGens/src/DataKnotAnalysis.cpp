// Data Knot for SuperCollider - realtime thread frame analysis
//
// DKFrameAnalysis computes the Data Knot onset analyses (descriptors, mel bands, MFCCs, spectral shape,
// sines, kitchen sink) inside the audio thread, in the control block in which the analysis window is
// complete. It uses the FluCoMa algorithms (flucoma-core) with the same framing, padding and statistics
// as the FluidBuf* chain used by dk.descriptors~ & co (FluidBufLoudness/SpectralShape/Pitch/MelBands/MFCC
// /SineFeature with padding, FluidBufScale for the loudness weights and FluidBufStats), so the values are
// the same, without the round trips through the non realtime thread.
//
// Data Knot (c) Rodrigo Constanzo, BSD 3-Clause License. FluCoMa (c) University of Huddersfield, BSD 3-Clause.

#include "SC_PlugIn.hpp"

#include <flucoma/algorithms/public/DCT.hpp>
#include <flucoma/algorithms/public/Loudness.hpp>
#include <flucoma/algorithms/public/MelBands.hpp>
#include <flucoma/algorithms/public/STFT.hpp>
#include <flucoma/algorithms/public/SineFeature.hpp>
#include <flucoma/algorithms/public/SpectralShape.hpp>
#include <flucoma/algorithms/public/YINFFT.hpp>
#include <flucoma/data/FluidMemory.hpp>
#include <flucoma/data/FluidTensor.hpp>

#include <algorithm>
#include <cmath>
#include <new>

static InterfaceTable* ft;

namespace dkan {

using fluid::index;
using fluid::Slice;
using RealVec = fluid::FluidTensor<double, 1>;
using ComplexVec = fluid::FluidTensor<std::complex<double>, 1>;

// RTAlloc based allocator for the FluCoMa algorithms (same as flucoma-sc's SCRawAllocator)
struct SCRawAlloc {
    using is_stateful = std::true_type;
    World* mWorld;
    SCRawAlloc(World* w) : mWorld(w) {}
    void* allocate_node(std::size_t size, std::size_t) {
        if (void* res = ft->fRTAlloc(mWorld, size)) return res;
        throw std::bad_alloc();
    }
    void deallocate_node(void* node, std::size_t, std::size_t) noexcept { ft->fRTFree(mWorld, node); }
};

// ---------------------------------------------------------------------------------------------
// statistics: ports of fluid::algorithm::Stats / WeightedStats / OutlierDetection / MultiStats,
// on small fixed size arrays (no heap allocation)
// ---------------------------------------------------------------------------------------------
constexpr int kMaxFrames = 512;

// out: mean, std, skewness, kurtosis, low, mid, high (low 0, mid 50, high 100 %)
static void stats(const double* x, int n, double* out) {
    double mean = 0;
    for (int i = 0; i < n; ++i) mean += x[i];
    mean /= n;
    double var = 0;
    for (int i = 0; i < n; ++i) var += (x[i] - mean) * (x[i] - mean);
    double sd = std::sqrt(var / n);
    double d = sd == 0 ? 1 : sd, sk = 0, ku = 0;
    for (int i = 0; i < n; ++i) { double z = (x[i] - mean) / d; sk += z * z * z; ku += z * z * z * z; }
    double sorted[kMaxFrames];
    std::copy(x, x + n, sorted);
    std::sort(sorted, sorted + n);
    out[0] = mean; out[1] = sd; out[2] = sk / n; out[3] = ku / n;
    out[4] = sorted[std::lrint(0.0 * (n - 1))];
    out[5] = sorted[std::lrint(0.5 * (n - 1))];
    out[6] = sorted[std::lrint(1.0 * (n - 1))];
}

static void weightedStats(const double* x, const double* w, int n, double* out) {
    const double low = 0, mid = 0.5, high = 1;
    double mean = 0;
    for (int i = 0; i < n; ++i) mean += w[i] * x[i];
    double var = 0;
    for (int i = 0; i < n; ++i) var += w[i] * (x[i] - mean) * (x[i] - mean);
    double sd = std::sqrt(var), d = sd == 0 ? 1 : sd, sk = 0, ku = 0;
    for (int i = 0; i < n; ++i) { double z = (x[i] - mean) / d; sk += w[i] * z * z * z; ku += w[i] * z * z * z * z; }
    int perm[kMaxFrames];
    for (int i = 0; i < n; ++i) perm[i] = i;
    std::sort(perm, perm + n, [&](int a, int b) { return x[a] < x[b]; });
    int level = 0;
    double lowVal = x[perm[0]];
    double midVal = x[perm[std::lrint(n - 1) / 2]];
    double hiVal = x[perm[std::lrint(n - 1)]];
    double acc = w[perm[0]], prevAcc = 0;
    for (int i = 1; i < n; i++) {
        acc += w[perm[i]];
        if (level == 0 && acc >= low) {
            lowVal = std::abs(prevAcc - low) <= std::abs(acc - low) ? x[perm[i - 1]] : x[perm[i]];
            level = 1;
        }
        if (level == 1 && acc >= mid) {
            midVal = std::abs(prevAcc - mid) < std::abs(acc - mid) ? x[perm[i - 1]] : x[perm[i]];
            level = 2;
        }
        if (level == 2 && acc >= high) {
            hiVal = std::abs(prevAcc - high) < std::abs(acc - high) ? x[perm[i - 1]] : x[perm[i]];
            break;
        }
        prevAcc = acc;
    }
    out[0] = mean; out[1] = sd; out[2] = sk; out[3] = ku; out[4] = lowVal; out[5] = midVal; out[6] = hiVal;
}

static void outliers(const double* x, int n, int* mask, double k) {
    int perm[kMaxFrames];
    for (int i = 0; i < n; ++i) perm[i] = i;
    std::sort(perm, perm + n, [&](int a, int b) { return x[a] < x[b]; });
    int q1 = (int)std::lrint(0.25 * (n - 1)), q3 = (int)std::lrint(0.75 * (n - 1));
    double margin = k * (x[perm[q3]] - x[perm[q1]]);
    double lo = x[perm[q1]] - margin, hi = x[perm[q3]] + margin;
    for (int i = 0; x[perm[i]] < lo && i <= q1; i++) mask[perm[i]] = 0;
    for (int i = n - 1; x[perm[i]] > hi && i >= q3; i--) mask[perm[i]] = 0;
}

// FluidBufStats: data[c * stride + f] (numChans channels of n frames), weights (raw, may be null)
// out[c * 7 * (numDerivs + 1) + s]. Returns false (out = 0) when the weights are invalid
static void multiStats(const double* data, int stride, int numChans, int n, int numDerivs, const double* weightsIn,
                       double cutoff, double* out) {
    int nOut = 7 * (numDerivs + 1);
    std::fill(out, out + numChans * nOut, 0.0);
    if (n <= numDerivs || n <= 0) return;
    if (weightsIn) {
        double mx = *std::max_element(weightsIn, weightsIn + n);
        if (mx <= 0) return;  // FluidBufStats: "Invalid weights", output zeros
    }
    int mask[kMaxFrames];
    for (int i = 0; i < n; ++i) mask[i] = 1;
    if (cutoff >= 0)
        for (int c = 0; c < numChans; ++c) outliers(data + c * stride, n, mask, cutoff);
    int clean = 0;
    for (int i = 0; i < n; ++i) clean += mask[i];
    if (clean <= 0) return;
    double w[kMaxFrames];
    if (weightsIn) {
        int k = 0;
        for (int i = 0; i < n; ++i) if (mask[i]) w[k++] = std::max(weightsIn[i], 0.0);
        double sum = 0;
        for (int i = 0; i < clean; ++i) sum += w[i];
        if (sum <= 0) return;
        for (int i = 0; i < clean; ++i) w[i] /= sum;
    }
    double ch[kMaxFrames], d1[kMaxFrames], d2[kMaxFrames];
    for (int c = 0; c < numChans; ++c) {
        int k = 0;
        for (int i = 0; i < n; ++i) if (mask[i]) ch[k++] = data[c * stride + i];
        double* o = out + c * nOut;
        if (weightsIn) weightedStats(ch, w, clean, o); else stats(ch, clean, o);
        if (numDerivs > 0 && clean >= 2) {
            for (int i = 0; i < clean - 1; ++i) d1[i] = ch[i + 1] - ch[i];
            if (weightsIn) weightedStats(d1, w + 1, clean - 1, o + 7); else stats(d1, clean - 1, o + 7);
            if (numDerivs > 1 && clean >= 3) {
                for (int i = 0; i < clean - 2; ++i) d2[i] = d1[i + 1] - d1[i];
                if (weightsIn) weightedStats(d2, w + 2, clean - 2, o + 14); else stats(d2, clean - 2, o + 14);
            }
        }
    }
}

// ---------------------------------------------------------------------------------------------
// framing of the FluCoMa NRT wrapper (StreamingControl) for a segment of n samples
// padding option: 0 none, 1 window / 2, 2 window - hop ("full", analysis length rounded to whole hops)
// frame m covers padded[(m + L) * hop - win, (m + L) * hop) with padded[k] = x[k - pad], L = win / hop
// ---------------------------------------------------------------------------------------------
struct Framing {
    int win, hop, pad, count, latencyHops;
    Framing(int n, int w, int h, int option) : win(w), hop(h) {
        pad = option == 0 ? 0 : option == 1 ? (w >> 1) : (w - h);
        long padded = n + w + 2 * pad;
        if (option == 2) padded = (long)(std::ceil(double(padded) / h) * h);
        long nAnalysis = 1 + (long)std::floor((padded - w) / h);
        latencyHops = w / h;
        count = (int)std::max<long>(0, std::min<long>(nAnalysis - latencyHops, kMaxFrames));
    }
    // copy frame m of x (n samples) into dst (win samples)
    void frame(const double* x, int n, int m, double* dst) const {
        long end = (long)(m + latencyHops) * hop;
        long start = end - win;
        for (int i = 0; i < win; ++i) {
            long k = start + i - pad;
            dst[i] = (start + i >= 0 && k >= 0 && k < n) ? x[k] : 0.0;
        }
    }
};

}  // namespace dkan

using namespace dkan;

// ---------------------------------------------------------------------------------------------
// DKFrameAnalysis.kr(in, trig, numFrames, type, realtime, swin, shop, sfft, pwin, phop, pfft, sinePad)
// type: 0 descriptors (8), 1 mel bands (40), 2 mfcc (104), 3 spectral shape (9), 4 sines (64),
//       5 kitchen sink (152)
// outputs: values..., done trigger
// ---------------------------------------------------------------------------------------------
struct DKFrameAnalysis : public SCUnit {
    enum { kIn, kTrig, kNumFrames, kType, kRealtime, kSWin, kSHop, kSFFT, kPWin, kPHop, kPFFT, kSinePad };
    static constexpr int kMaxPending = 16;

    SCRawAlloc mRaw;
    fluid::Allocator mAlloc;

    int mNumFrames, mType, mRealtime, mSW, mSH, mSF, mPW, mPH, mPF, mSinePad;
    int mNumValues;
    bool mOK = false;

    float* mRing = nullptr;
    int64 mRingSize = 0, mTime = 0;
    int64 mPending[kMaxPending];
    int mNumPending = 0;
    float mPrevTrig = 0;
    float mDone = 0;
    double* mValues = nullptr;

    // work memory
    double* mX = nullptr;      // the analysis window
    double* mFrame = nullptr;  // one frame
    double* mFeat = nullptr;   // features [channel][frame]
    double* mLoud = nullptr;
    double* mW = nullptr;
    double* mStats = nullptr;

    fluid::algorithm::Loudness* mLoudness = nullptr;
    fluid::algorithm::STFT* mSTFT = nullptr;    // spectral settings
    fluid::algorithm::STFT* mPSTFT = nullptr;   // pitch settings
    fluid::algorithm::SpectralShape* mShape = nullptr;
    fluid::algorithm::YINFFT* mYin = nullptr;
    fluid::algorithm::MelBands* mMel = nullptr;      // dk.melbands~ (200 - 10k)
    fluid::algorithm::MelBands* mMfccMel = nullptr;  // dk.mfcc~ (200 - 12k)
    fluid::algorithm::DCT* mDCT = nullptr;
    fluid::algorithm::SineFeature* mSines = nullptr;
    fluid::algorithm::STFT* mSineSTFT = nullptr;
    ComplexVec* mSpec = nullptr;
    RealVec* mMags = nullptr;

    // (sampleRate() is the control rate for a control rate unit)
    double audioRate() const { return mWorld->mFullRate.mSampleRate; }

    static int valuesFor(int type) {
        switch (type) { case 0: return 8; case 1: return 40; case 2: return 104; case 3: return 9; case 4: return 64; default: return 152; }
    }

    template <class T, class... A>
    T* make(A&&... a) {
        void* p = RTAlloc(mWorld, sizeof(T));
        if (!p) throw std::bad_alloc();
        return new (p) T(std::forward<A>(a)...);
    }
    template <class T>
    void destroy(T*& p) { if (p) { p->~T(); RTFree(mWorld, p); p = nullptr; } }
    double* dalloc(size_t n) {
        double* p = (double*)RTAlloc(mWorld, sizeof(double) * n);
        if (!p) throw std::bad_alloc();
        std::fill(p, p + n, 0.0);
        return p;
    }

    DKFrameAnalysis() : mRaw(mWorld), mAlloc(mRaw) {
        mNumFrames = std::max(16, (int)in0(kNumFrames));
        mType = (int)in0(kType);
        mRealtime = (int)in0(kRealtime);
        mSW = (int)in0(kSWin); mSH = (int)in0(kSHop); mSF = (int)in0(kSFFT);
        mPW = (int)in0(kPWin); mPH = (int)in0(kPHop); mPF = (int)in0(kPFFT);
        mSinePad = (int)in0(kSinePad);
        mNumValues = valuesFor(mType);
        try {
            int64 need = mNumFrames + 4 * mWorld->mFullRate.mBufLength + 64;
            mRingSize = 1;
            while (mRingSize < need) mRingSize <<= 1;
            mRing = (float*)RTAlloc(mWorld, sizeof(float) * mRingSize);
            if (!mRing) throw std::bad_alloc();
            std::fill(mRing, mRing + mRingSize, 0.f);
            mValues = dalloc(mNumValues);
            int maxW = std::max({mSW, mPW, mSF, mPF, 1024});
            mX = dalloc(mNumFrames);
            mFrame = dalloc(maxW);
            mFeat = dalloc((size_t)64 * kMaxFrames);
            mLoud = dalloc(kMaxFrames);
            mW = dalloc(kMaxFrames);
            mStats = dalloc((size_t)64 * 14);
            mSpec = make<ComplexVec>(maxW / 2 + 1, mAlloc);
            mMags = make<RealVec>(maxW / 2 + 1, mAlloc);
            mLoudness = make<fluid::algorithm::Loudness>(maxW, mAlloc);
            bool desc = mType == 0 || mType == 5;
            if (mType != 4) mSTFT = make<fluid::algorithm::STFT>(mSW, mSF, mSH, 0, mAlloc);
            if (desc) {
                mPSTFT = make<fluid::algorithm::STFT>(mPW, mPF, mPH, 0, mAlloc);
                mYin = make<fluid::algorithm::YINFFT>(mPF / 2 + 1, mAlloc);
            }
            if (desc || mType == 3) mShape = make<fluid::algorithm::SpectralShape>(mAlloc);
            if (mType == 1 || mType == 5) {
                mMel = make<fluid::algorithm::MelBands>(40, mSF, mAlloc);
                mMel->init(200, 10000, 40, mSF / 2 + 1, audioRate(), mSW, mAlloc);
            }
            if (mType == 2 || mType == 5) {
                mMfccMel = make<fluid::algorithm::MelBands>(40, mSF, mAlloc);
                mMfccMel->init(200, 12000, 40, mSF / 2 + 1, audioRate(), mSW, mAlloc);
                mDCT = make<fluid::algorithm::DCT>(40, 14, mAlloc);
                mDCT->init(40, 14, mAlloc);
            }
            if (mType == 4) {
                mSineSTFT = make<fluid::algorithm::STFT>(mSW, mSF, mSH, 0, mAlloc);
                mSines = make<fluid::algorithm::SineFeature>(mAlloc);
                mSines->init(mSW, mSF);
            }
            mOK = true;
        } catch (...) {
            Print("DKFrameAnalysis: not enough real time memory (increase s.options.memSize)\n");
            mOK = false;
        }
        // no initial calc call: it would consume a block of not yet computed input
        mCalcFunc = make_calc_function<DKFrameAnalysis, &DKFrameAnalysis::next>();
        for (int i = 0; i < (int)mNumOutputs; ++i) out0(i) = 0.f;
    }

    ~DKFrameAnalysis() {
        destroy(mLoudness); destroy(mSTFT); destroy(mPSTFT); destroy(mShape); destroy(mYin);
        destroy(mMel); destroy(mMfccMel); destroy(mDCT); destroy(mSines); destroy(mSineSTFT);
        destroy(mSpec); destroy(mMags);
        for (double* p : {mValues, mX, mFrame, mFeat, mLoud, mW, mStats}) if (p) RTFree(mWorld, p);
        if (mRing) RTFree(mWorld, mRing);
    }

    void next(int) {
        if (!mOK) { for (int i = 0; i < (int)mNumOutputs; ++i) out0(i) = 0.f; return; }
        // control rate unit with an audio rate input: a whole block of audio per call
        const int n = mWorld->mFullRate.mBufLength;
        const float* x = in(kIn);
        bool trigAudio = isAudioRateIn(kTrig);
        const float* t = in(kTrig);
        int64 mask = mRingSize - 1;
        for (int s = 0; s < n; ++s) {
            mRing[(mTime + s) & mask] = x[s];
            float tv = trigAudio ? t[s] : (s == 0 ? t[0] : mPrevTrig);
            if (tv > 0.f && mPrevTrig <= 0.f && mNumPending < kMaxPending) mPending[mNumPending++] = mTime + s;
            mPrevTrig = tv;
        }
        mTime += n;
        // analyze the most recent complete window, drop the older complete ones
        int64 latest = -1;
        int keep = 0;
        for (int i = 0; i < mNumPending; ++i) {
            if (mPending[i] + mNumFrames <= mTime) latest = std::max(latest, mPending[i]);
            else mPending[keep++] = mPending[i];
        }
        mNumPending = keep;
        float done = 0.f;
        if (latest >= 0) {
            for (int i = 0; i < mNumFrames; ++i) mX[i] = mRing[(latest + i) & mask];
            try { analyze(); done = 1.f; } catch (std::exception& e) { Print("DKFrameAnalysis: analysis failed %s\n", e.what()); } catch (...) { Print("DKFrameAnalysis: analysis failed\n"); }
        }
        for (int i = 0; i < mNumValues; ++i) out0(i) = (float)mValues[i];
        out0(mNumValues) = done;
    }

    // ---------------------------------------------------------------------------------
    // loudness frames (FluidBufLoudness kWeighting 1 truePeak 0), returns the number of frames
    int loudness(int win, int hop, int padOption) {
        Framing fr(mNumFrames, win, hop, padOption);
        mLoudness->init(win, audioRate(), mAlloc);
        double out2[2];
        fluid::FluidTensorView<double, 1> outView(out2, 0, 2);
        for (int m = 0; m < fr.count; ++m) {
            fr.frame(mX, mNumFrames, m, mFrame);
            fluid::FluidTensorView<double, 1> frameView(mFrame, 0, win);
            mLoudness->processFrame(frameView, outView, true, false, mAlloc);
            mLoud[m] = (float)out2[0];
        }
        // FluidBufScale -100..0 dB -> 0..1, clipped
        for (int m = 0; m < fr.count; ++m) mW[m] = (float)std::min(1.0, std::max(0.0, (mLoud[m] + 100.0) / 100.0));
        return fr.count;
    }

    // magnitude spectra of every frame, f(m, mags)
    template <class F>
    int spectra(fluid::algorithm::STFT& stft, int win, int hop, int fft, int padOption, F&& f) {
        Framing fr(mNumFrames, win, hop, padOption);
        int bins = fft / 2 + 1;
        auto spec = (*mSpec)(Slice(0, bins));
        auto mags = (*mMags)(Slice(0, bins));
        for (int m = 0; m < fr.count; ++m) {
            fr.frame(mX, mNumFrames, m, mFrame);
            fluid::FluidTensorView<double, 1> frameView(mFrame, 0, win);
            stft.processFrame(frameView, spec);
            fluid::algorithm::STFT::magnitude(spec, mags);
            f(m, spec, mags);
        }
        return fr.count;
    }

    // 8 descriptors (dk.descriptors~)
    void descriptors(double* out) {
        int nl = loudness(mSW, mSH, 2);
        double* cen = mFeat;
        double* flat = mFeat + kMaxFrames;
        double* pitch = mFeat + 2 * kMaxFrames;  // pitch, confidence contiguous (stride kMaxFrames)
        double shape7[7];
        fluid::FluidTensorView<double, 1> shapeView(shape7, 0, 7);
        double sr = audioRate();
        int ns = spectra(*mSTFT, mSW, mSH, mSF, 2, [&](int m, auto&, auto& mags) {
            mShape->processFrame(mags, shapeView, sr, 0, 20000, 95, true, true, mAlloc);
            cen[m] = (float)shape7[0];
            flat[m] = (float)shape7[5];
        });
        double p2[2];
        fluid::FluidTensorView<double, 1> pView(p2, 0, 2);
        int np = spectra(*mPSTFT, mPW, mPH, mPF, 2, [&](int m, auto&, auto& mags) {
            mYin->processFrame(mags, pView, 40, 10000, sr, mAlloc);
            pitch[m] = (float)(p2[0] == 0 ? -999 : (69 + (12 * std::log2(p2[0] / 440.0))));
            pitch[kMaxFrames + m] = (float)p2[1];
        });
        // loudness: mean + derivative mean (unweighted)
        multiStats(mLoud, kMaxFrames, 1, nl, 1, nullptr, -1, mStats);
        out[0] = mStats[0]; out[1] = mStats[7];
        // centroid / flatness: loudness weighted, with derivative
        if (ns == nl) {
            multiStats(mFeat, kMaxFrames, 2, ns, 1, mW, -1, mStats);
            out[2] = mStats[0]; out[3] = mStats[7]; out[4] = mStats[14]; out[5] = mStats[21];
        }
        // pitch: weighted median with outlier rejection (1.5)
        if (np == nl) {
            multiStats(pitch, kMaxFrames, 2, np, 0, mW, 1.5, mStats);
            out[6] = mStats[5]; out[7] = mStats[7 + 5];
        }
    }

    void melbands(double* out) {
        int nl = loudness(mSW, mSH, 2);
        int ns = spectra(*mSTFT, mSW, mSH, mSF, 2, [&](int m, auto&, auto& mags) {
            double bands[40];
            fluid::FluidTensorView<double, 1> bv(bands, 0, 40);
            mMel->processFrame(mags, bv, true, false, false, mAlloc);
            for (int b = 0; b < 40; ++b) mFeat[b * kMaxFrames + m] = (float)bands[b];
        });
        if (ns != nl) return;
        multiStats(mFeat, kMaxFrames, 40, ns, 0, mW, -1, mStats);
        for (int b = 0; b < 40; ++b) out[b] = mStats[b * 7];
    }

    void mfcc(double* out) {
        int nl = loudness(mSW, mSH, 2);
        int ns = spectra(*mSTFT, mSW, mSH, mSF, 2, [&](int m, auto&, auto& mags) {
            double bands[40], coefs[14];
            fluid::FluidTensorView<double, 1> bv(bands, 0, 40), cv(coefs, 0, 14);
            mMfccMel->processFrame(mags, bv, false, false, true, mAlloc);
            mDCT->processFrame(bv, cv);
            for (int c = 0; c < 13; ++c) mFeat[c * kMaxFrames + m] = (float)coefs[c + 1];
        });
        if (mRealtime && ns != nl) return;
        multiStats(mFeat, kMaxFrames, 13, ns, 1, mRealtime ? mW : nullptr, -1, mStats);
        // [mean, std, low, high] of the coefficients then of their derivative, 13 values each
        static const int sel[8] = {0, 1, 4, 6, 7, 8, 11, 13};
        for (int f = 0; f < 8; ++f)
            for (int c = 0; c < 13; ++c) out[f * 13 + c] = mStats[c * 14 + sel[f]];
    }

    void spectralShape(double* out) {
        int nl = loudness(mSW, mSH, 2);
        double sr = audioRate();
        double s7[7];
        fluid::FluidTensorView<double, 1> sv(s7, 0, 7);
        int ns = spectra(*mSTFT, mSW, mSH, mSF, 2, [&](int m, auto&, auto& mags) {
            mShape->processFrame(mags, sv, sr, 0, 20000, 5, true, true, mAlloc);
            for (int c = 0; c < 7; ++c) mFeat[c * kMaxFrames + m] = (float)s7[c];
            mShape->processFrame(mags, sv, sr, 0, 20000, 50, true, true, mAlloc);
            mFeat[7 * kMaxFrames + m] = (float)s7[4];
            mShape->processFrame(mags, sv, sr, 0, 20000, 95, true, true, mAlloc);
            mFeat[8 * kMaxFrames + m] = (float)s7[4];
        });
        if (ns != nl) return;
        multiStats(mFeat, kMaxFrames, 9, ns, 0, mW, -1, mStats);
        // centroid, spread, skewness, kurtosis, rolloff 5, 50, 95, flatness, crest
        static const int order[9] = {0, 1, 2, 3, 4, 7, 8, 5, 6};
        for (int i = 0; i < 9; ++i) out[i] = mStats[order[i] * 7];
    }

    void sines(double* out) {
        int nl = loudness(mSW, mSH, mSinePad);
        double sr = audioRate();
        double freqs[32], mags[32];
        fluid::FluidTensorView<double, 1> fv(freqs, 0, 32), mv(mags, 0, 32);
        int ns = spectra(*mSineSTFT, mSW, mSH, mSF, mSinePad, [&](int m, auto& spec, auto&) {
            fluid::index found = mSines->processFrame(spec, fv, mv, sr, -96, 1, mAlloc);
            for (int p = 0; p < 32; ++p) {
                bool ok = p < found;
                mFeat[p * kMaxFrames + m] = ok ? (float)freqs[p] : 0.0;
                mFeat[(32 + p) * kMaxFrames + m] = ok ? (float)std::pow(10.0, mags[p] / 20.0) : 0.0;
            }
        });
        if (ns != nl) return;
        multiStats(mFeat, kMaxFrames, 64, ns, 0, mW, -1, mStats);
        for (int p = 0; p < 32; ++p) { out[p * 2] = mStats[p * 7]; out[p * 2 + 1] = mStats[(32 + p) * 7]; }
    }

    void analyze() {
        switch (mType) {
        case 0: descriptors(mValues); break;
        case 1: melbands(mValues); break;
        case 2: mfcc(mValues); break;
        case 3: spectralShape(mValues); break;
        case 4: sines(mValues); break;
        default:
            descriptors(mValues);
            melbands(mValues + 8);
            mfcc(mValues + 48);
        }
    }
};

PluginLoad(DataKnotAnalysis) {
    ft = inTable;
    registerUnit<DKFrameAnalysis>(ft, "DKFrameAnalysis", false);
}
