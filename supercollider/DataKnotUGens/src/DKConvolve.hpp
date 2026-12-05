// DKConvolve: zero latency convolution with an impulse response that can be changed at any time
// (dk.convolver~ / dk.corpusconvolver~).
//
// - the first `partition` samples of the IR are convolved in the time domain (no latency)
// - the rest with a uniformly partitioned overlap-save FFT convolution, whose results are always ready
//   one partition in advance
// - changing the IR (bufnum input) only affects the input that comes after the change: the tail of the
//   previous IR keeps ringing with the previous input, as with an acoustic impulse response (up to 4 IRs
//   overlap). The spectra of a new IR are computed one partition per block, just in time
//
// DKConvolve.ar(in, bufnum, gain, maxSize, partition, channel, normalize)
#pragma once
#include <cmath>
#include <complex>
#include <cstring>

namespace dkconv {

using cplx = std::complex<double>;

// in place radix-2 complex FFT (n power of 2), inverse without 1/n scaling
struct FFT {
    int n = 0, logn = 0;
    cplx* tw = nullptr;  // n/2 twiddles
    int* rev = nullptr;
    void setup(int size, cplx* twMem, int* revMem) {
        n = size; tw = twMem; rev = revMem;
        logn = 0; while ((1 << logn) < n) ++logn;
        for (int i = 0; i < n / 2; ++i) tw[i] = std::polar(1.0, -2.0 * M_PI * i / n);
        for (int i = 0; i < n; ++i) {
            int r = 0;
            for (int b = 0; b < logn; ++b) if (i & (1 << b)) r |= 1 << (logn - 1 - b);
            rev[i] = r;
        }
    }
    void run(cplx* x, bool inverse) const {
        for (int i = 0; i < n; ++i) if (i < rev[i]) std::swap(x[i], x[rev[i]]);
        for (int len = 2; len <= n; len <<= 1) {
            int half = len >> 1, step = n / len;
            for (int i = 0; i < n; i += len)
                for (int j = 0; j < half; ++j) {
                    cplx w = tw[j * step];
                    if (inverse) w = std::conj(w);
                    cplx u = x[i + j], v = x[i + j + half] * w;
                    x[i + j] = u + v;
                    x[i + j + half] = u - v;
                }
        }
    }
};

struct Slot {
    float* ir = nullptr;   // time domain IR (maxSize)
    cplx* spec = nullptr;  // spectra of the partitions (Kmax * (P + 1)), partition 0 unused
    int len = 0, K = 0, computed = 0;
    long long t0 = 0;      // block index where it was set
    bool active = false;
};

}  // namespace dkconv

struct DKConvolve : public DKUnit {
    static constexpr int kSlots = 4;
    int P = 64, N = 128, B = 65, Kmax = 1, maxSize = 0, channel = 0;
    bool normalize = false;
    dkconv::FFT fft;
    dkconv::Slot slots[kSlots];
    dkconv::cplx* fdl = nullptr;  // Kmax * B
    int* fdlTag = nullptr;
    // when the IR changes, the previous block's samples in the overlap-save frame belong to the previous IR:
    // they go into a separate "spill" spectrum convolved with the previous IR
    dkconv::cplx* spill = nullptr;
    int* spillTag = nullptr;
    int prevTag = -1;
    int fdlPos = 0;               // index of the most recent entry
    dkconv::cplx* work = nullptr; // N
    dkconv::cplx* acc = nullptr;  // B
    double* prevBlock = nullptr; double* curBlock = nullptr; double* tail = nullptr;
    double* hist = nullptr; int* histTag = nullptr; int histPos = 0;
    int blockPos = 0, current = -1, lastSlot = -1;
    long long block = 0;
    float lastBuf = -2.f;
    bool ok = false;
    void* mem[16]; int nMem = 0;

    template <class T> T* get(size_t n) {
        T* p = (T*)RTAlloc(mWorld, sizeof(T) * n);
        if (p) { std::memset((void*)p, 0, sizeof(T) * n); mem[nMem++] = p; }
        return p;
    }

    DKConvolve() {
        maxSize = std::max(64, (int)in0(3));
        int p = std::max(16, (int)in0(4));
        P = 1; while (P < p) P <<= 1;
        N = 2 * P; B = P + 1;
        channel = std::max(0, (int)in0(5));
        normalize = mNumInputs > 6 && in0(6) > 0.5f;
        Kmax = (maxSize + P - 1) / P + 1;
        ok = true;
        fdl = get<dkconv::cplx>((size_t)Kmax * B); fdlTag = get<int>(Kmax);
        spill = get<dkconv::cplx>((size_t)Kmax * B); spillTag = get<int>(Kmax);
        work = get<dkconv::cplx>(N); acc = get<dkconv::cplx>(B);
        prevBlock = get<double>(P); curBlock = get<double>(P); tail = get<double>(P);
        hist = get<double>(P); histTag = get<int>(P);
        dkconv::cplx* tw = get<dkconv::cplx>(N / 2); int* rv = get<int>(N);
        for (int i = 0; i < nMem; ++i) if (!mem[i]) ok = false;
        if (ok) {
            fft.setup(N, tw, rv);
            for (int k = 0; k < Kmax; ++k) fdlTag[k] = spillTag[k] = -1;
            for (int i = 0; i < P; ++i) histTag[i] = -1;
            for (auto& s : slots) {
                s.ir = (float*)RTAlloc(mWorld, sizeof(float) * maxSize);
                s.spec = (dkconv::cplx*)RTAlloc(mWorld, sizeof(dkconv::cplx) * (size_t)Kmax * B);
                if (!s.ir || !s.spec) ok = false;
            }
        }
        if (!ok) Print("DKConvolve: not enough real time memory (increase s.options.memSize)\n");
        // no initial calc call (it would shift the input by one sample)
        mCalcFunc = make_calc_function<DKConvolve, &DKConvolve::next>();
        out0(0) = 0.f;
    }
    ~DKConvolve() {
        for (int i = 0; i < nMem; ++i) if (mem[i]) RTFree(mWorld, mem[i]);
        for (auto& s : slots) { if (s.ir) RTFree(mWorld, s.ir); if (s.spec) RTFree(mWorld, s.spec); }
    }

    // spectrum of partition k of slot s
    void computePartition(dkconv::Slot& s, int k) {
        for (int i = 0; i < N; ++i) {
            int idx = k * P + i;
            work[i] = (i < P && idx < s.len) ? dkconv::cplx(s.ir[idx], 0.0) : dkconv::cplx(0.0, 0.0);
        }
        fft.run(work, false);
        std::memcpy((void*)(s.spec + (size_t)k * B), (void*)work, sizeof(dkconv::cplx) * B);
    }

    void setIR(float bufnum) {
        int bn = (int)bufnum;
        if (bn < 0 || bn >= (int)mWorld->mNumSndBufs) { current = -1; return; }
        SndBuf* buf = mWorld->mSndBufs + bn;
        if (!buf->data || buf->frames <= 0) { current = -1; return; }
        int s = (lastSlot + 1) % kSlots;
        lastSlot = s;
        // the oldest IR stops for the input it was still convolving
        for (int k = 0; k < Kmax; ++k) { if (fdlTag[k] == s) fdlTag[k] = -1; if (spillTag[k] == s) spillTag[k] = -1; }
        if (prevTag == s) prevTag = -1;
        for (int i = 0; i < P; ++i) if (histTag[i] == s) histTag[i] = -1;
        dkconv::Slot& sl = slots[s];
        int ch = std::min(channel, buf->channels - 1);
        sl.len = std::min(maxSize, buf->frames);
        double energy = 0;
        for (int i = 0; i < sl.len; ++i) { float v = buf->data[(size_t)i * buf->channels + ch]; sl.ir[i] = v; energy += (double)v * v; }
        // normalize: unit energy, so that IRs of different loudness give similar levels
        if (normalize && energy > 1e-12) {
            float g = (float)(1.0 / std::sqrt(energy));
            for (int i = 0; i < sl.len; ++i) sl.ir[i] *= g;
        }
        sl.K = (sl.len + P - 1) / P;
        sl.t0 = block;
        sl.computed = 1;
        sl.active = true;
        current = s;
    }

    void startBlock() {
        // IR change
        float bn = in0(1);
        if (bn != lastBuf) { lastBuf = bn; setIR(bn); }
        // spectra needed from now on (partition k is first used at block t0 + k)
        for (auto& s : slots) {
            if (!s.active) continue;
            long long need = std::min<long long>(s.K - 1, block - s.t0 + 1);
            while (s.computed <= need) { computePartition(s, s.computed); s.computed++; }
        }
        // tail: sum over k >= 1 of X[block - k] * H_k
        bool any = false;
        for (int b = 0; b < B; ++b) acc[b] = 0;
        for (int k = 1; k < Kmax; ++k) {
            int e = fdlPos - (k - 1); if (e < 0) e += Kmax;
            for (int pass = 0; pass < 2; ++pass) {
                int tag = pass == 0 ? fdlTag[e] : spillTag[e];
                if (tag < 0) continue;
                dkconv::Slot& s = slots[tag];
                if (k >= s.K || k >= s.computed) continue;
                const dkconv::cplx* X = (pass == 0 ? fdl : spill) + (size_t)e * B;
                const dkconv::cplx* H = s.spec + (size_t)k * B;
                for (int b = 0; b < B; ++b) acc[b] += X[b] * H[b];
                any = true;
            }
        }
        if (!any) { for (int i = 0; i < P; ++i) tail[i] = 0; return; }
        for (int b = 0; b < B; ++b) work[b] = acc[b];
        for (int b = B; b < N; ++b) work[b] = std::conj(acc[N - b]);
        fft.run(work, true);
        double scale = 1.0 / N;
        for (int i = 0; i < P; ++i) tail[i] = work[P + i].real() * scale;
    }

    void endBlock() {
        bool changed = prevTag != current;
        fdlPos = (fdlPos + 1) % Kmax;
        for (int i = 0; i < P; ++i) { work[i] = changed ? 0.0 : prevBlock[i]; work[P + i] = curBlock[i]; }
        fft.run(work, false);
        std::memcpy((void*)(fdl + (size_t)fdlPos * B), (void*)work, sizeof(dkconv::cplx) * B);
        fdlTag[fdlPos] = current;
        spillTag[fdlPos] = -1;
        if (changed && prevTag >= 0) {
            for (int i = 0; i < P; ++i) { work[i] = prevBlock[i]; work[P + i] = 0.0; }
            fft.run(work, false);
            std::memcpy((void*)(spill + (size_t)fdlPos * B), (void*)work, sizeof(dkconv::cplx) * B);
            spillTag[fdlPos] = prevTag;
        }
        prevTag = current;
        std::memcpy(prevBlock, curBlock, sizeof(double) * P);
        block++;
    }

    void next(int n) {
        float* o = out(0);
        if (!ok) { for (int i = 0; i < n; ++i) o[i] = 0.f; return; }
        const float* x = in(0);
        for (int i = 0; i < n; ++i) {
            if (blockPos == 0) startBlock();
            double xv = x[i];
            histPos = (histPos + 1) % P;
            hist[histPos] = xv;
            histTag[histPos] = current;
            // head: first P taps, each input sample with the IR that was current when it arrived
            double y = 0;
            int hp = histPos;
            for (int t = 0; t < P; ++t) {
                int tag = histTag[hp];
                if (tag >= 0 && t < slots[tag].len) y += slots[tag].ir[t] * hist[hp];
                if (--hp < 0) hp = P - 1;
            }
            curBlock[blockPos] = xv;
            o[i] = (float)((y + tail[blockPos]) * ip(2, i));
            if (++blockPos == P) { endBlock(); blockPos = 0; }
        }
    }
};
