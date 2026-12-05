// Data Knot for SuperCollider - DSP building blocks
// Small re-implementations of the gen~ operators used by the Data Knot (Max) synths,
// so the gen~ code can be translated line by line.
#pragma once

#include <cmath>
#include <cstdint>
#include <cstring>
#include <algorithm>

namespace dk {

constexpr double kPi = 3.14159265358979323846;
constexpr double kTwoPi = 6.28318530717958647692;
constexpr double kSqrt1_2 = 0.70710678118654752440;

inline double clip(double x, double lo, double hi) { return x < lo ? lo : (x > hi ? hi : x); }
inline double mtof(double m) { return 440.0 * std::pow(2.0, (m - 69.0) / 12.0); }
inline double ftom(double f) { return f > 0 ? 69.0 + 12.0 * std::log2(f / 440.0) : -999.0; }
inline double mix(double a, double b, double t) { return a + (b - a) * t; }
inline double wrap(double x, double lo, double hi) {
    double r = hi - lo;
    if (r <= 0) return lo;
    double v = std::fmod(x - lo, r);
    if (v < 0) v += r;
    return v + lo;
}
// [scale] / scale~ (optionally with exponent, "modern" mode)
inline double scale(double x, double inLo, double inHi, double outLo, double outHi, double expo = 1.0) {
    double t = (x - inLo) / (inHi - inLo);
    if (expo != 1.0) {
        // Max's exponential scaling keeps the sign of the normalized value
        t = (t >= 0) ? std::pow(t, expo) : -std::pow(-t, expo);
    }
    return outLo + (outHi - outLo) * t;
}
inline double t60(double samples) { return std::exp(-6.907755278982137 / samples); }
inline double dbtoa(double db) { return std::pow(10.0, db / 20.0); }

// xorshift noise, uniform -1..1
struct Noise {
    uint32_t s = 0x9E3779B9u;
    void seed(uint32_t v) { s = v ? v : 0x12345678u; }
    inline double next() {
        s ^= s << 13; s ^= s >> 17; s ^= s << 5;
        return (double)s * (2.0 / 4294967295.0) - 1.0;
    }
};

// gen dcblock
struct DCBlock {
    double x1 = 0, y1 = 0;
    inline double operator()(double x) { double y = x - x1 + 0.9997 * y1; x1 = x; y1 = y; return y; }
};

// gen delta / change
struct Delta {
    double prev = 0;
    inline double operator()(double x) { double d = x - prev; prev = x; return d; }
};
struct Change {
    double prev = 0;
    inline double operator()(double x) { double d = x - prev; prev = x; return d > 0 ? 1.0 : (d < 0 ? -1.0 : 0.0); }
};

// gen latch(value, control)
struct Latch {
    double held = 0;
    inline double operator()(double v, double c) { if (c != 0) held = v; return held; }
};

// gen slide(x, up, down)
struct Slide {
    double y = 0;
    inline double operator()(double x, double up, double down) {
        double s = (x > y) ? up : down;
        if (s < 1) s = 1;
        y += (x - y) / s;
        return y;
    }
};

// smoother used by Data Knot's gen patches: mix(in, history, amount)
struct Smoother {
    double h = 0; bool init = false;
    inline double operator()(double x, double amount) {
        if (!init) { h = x; init = true; }
        h = mix(x, h, amount);
        return h;
    }
};

// gen triangle(phase, duty)
inline double triangle(double p, double duty) {
    p = wrap(p, 0, 1);
    if (duty <= 0) return 1.0 - p;
    if (duty >= 1) return p;
    return p < duty ? p / duty : (1.0 - p) / (1.0 - duty);
}

// gen cycle with @index phase (Max's cycle is a cosine)
inline double cycle(double phase) { return std::cos(kTwoPi * phase); }

// MSP rampsmooth~ (port of the genRampsmooth codebox used in Data Knot)
struct RampSmooth {
    double value = 0, prev = 0, increment = 1, prevUp = -1, prevDown = -1;
    long stepcounter = 0;
    inline double operator()(double input, double rampup, double rampdown) {
        rampup = std::max(0.0, rampup); rampdown = std::max(0.0, rampdown);
        if (input != prev || rampup != prevUp || rampdown != prevDown) {
            double direction = input - value;
            if (direction > 0) {
                stepcounter = (long)rampup;
                increment = rampup > 0 ? direction / rampup : direction;
            } else {
                stepcounter = (long)rampdown;
                increment = rampdown > 0 ? direction / rampdown : direction;
            }
            prev = input; prevUp = rampup; prevDown = rampdown;
        }
        if (stepcounter > 0) { stepcounter -= 1; value += increment; }
        else value = input;
        return value;
    }
};

// delay line with cubic (Catmull-Rom) interpolation, read before write
struct DelayLine {
    float* buf = nullptr;
    int size = 0;     // power of two
    int mask = 0;
    int w = 0;
    void attach(float* mem, int pow2size) { buf = mem; size = pow2size; mask = size - 1; w = 0; std::memset(buf, 0, sizeof(float) * size); }
    inline double tap(int i) const { return buf[(w - i) & mask]; }
    // delay in samples (>= 1 when used in feedback)
    // tap(0) is the last written sample (x[n-1] when reading before writing), so a delay of
    // 1 sample reads tap(0), like gen's delay in a feedback loop
    inline double read(double d) const {
        if (d < 1.0) d = 1.0;
        if (d > size - 4) d = size - 4;
        double p = d - 1.0;
        int i = (int)p;
        double f = p - i;
        double y0 = tap(i), y1 = tap(i + 1), y2 = tap(i + 2);
        double ym1 = (i >= 1) ? tap(i - 1) : y0;
        double c0 = y0;
        double c1 = 0.5 * (y1 - ym1);
        double c2 = ym1 - 2.5 * y0 + 2.0 * y1 - 0.5 * y2;
        double c3 = 0.5 * (y2 - ym1) + 1.5 * (y0 - y1);
        return ((c3 * f + c2) * f + c1) * f + c0;
    }
    inline void write(double x) { w = (w + 1) & mask; buf[w] = (float)x; }
};

// one-shot ramp of the Mangrove / Just Friends cores (gen accum @init 1, post reset)
struct OneShotRamp {
    double acc = 1.0;
    double idle = 1.0;
    Latch latch;
    inline double operator()(double durMs, double trig, double sync, double sr) {
        double inc = (durMs != 0) ? (1000.0 / durMs) / sr : 0.0;
        double reset = latch(trig, idle) + sync;
        double out = acc + inc;
        acc = (reset != 0) ? 0.0 : out;
        double t1 = clip(out, 0, 1);
        double t2 = (t1 == 1.0) ? 0.0 : t1;
        idle = (t2 == 0.0) ? 1.0 : 0.0;
        return t2;
    }
};

// squinewave (CSound squinewave re-implementation used by Data Knot)
struct Squine {
    double freq = 0;
    Delta delta;
    // returns tri (0..1), sine (cos), saw (-1..1)
    inline void operator()(double phase, double skew, double sr, double freqlimit, double& tri, double& sine, double& saw) {
        double t1 = 0.5 - (-skew * 0.5);
        double t2 = std::fabs(wrap(delta(phase), -0.5, 0.5) * sr);
        double f = (t2 > freq) ? t2 : mix(t2, freq, 0.999);
        freq = f;
        double t3 = clip((f / freqlimit) * 0.5, 0, 0.5);
        double t4 = clip(t1, t3, 1 - t3);
        double t5 = clip(1 - t1, t3, 1 - t3);
        double t6 = clip(t1, t4, 1 - t5);
        double t7 = t5 > 0 ? clip((phase - t6) / t5, 0, 1) : 0;
        saw = t7 * 2 - 1;
        double t8 = (phase <= t6) ? (t4 > 0 ? clip(phase / t4, 0, 1) : 0) : 1 - t7;
        tri = t8;
        sine = std::cos(t8 * kPi);
    }
};

// "curve" gen of the Mangrove / Quantussy / Just Friends (in: 0..1, out: -1..1)
struct CurveShaper {
    Delta delta;
    inline double operator()(double x, double curve) {
        double p = std::pow(10.0, curve);
        bool t1 = p < 1;
        double e = t1 ? 1.0 / p : p;
        bool rising = delta(x) > 0;
        double y = (rising != t1) ? std::pow(clip(x, 0, 1), e) : 1.0 - std::pow(clip(1.0 - x, 0, 1), e);
        return y * 2 - 1;
    }
};

// Chamberlin state variable filter of the Gongue / AV Dog (two stage delay)
struct SVF2 {
    double d1 = 0, d2 = 0;
    inline void operator()(double in, double freq, double Q, double sr, double& L, double& H, double& B, double& N) {
        double q1 = 1.0 / (Q != 0 ? Q : 1e-6);
        double f1 = std::sin(kTwoPi * freq / sr);
        L = d2 + f1 * d1;
        H = in - L - q1 * d1;
        B = f1 * H + d1;
        N = H + L;
        d1 = B; d2 = L;
    }
};

// Zavalishin zero delay feedback SVF (from the impulse generator)
struct ZDF {
    double z1 = 0, z2 = 0;
    inline void operator()(double input, double cutoff, double Q, double sr, double& LP, double& BP) {
        cutoff = clip(cutoff, 0, 21000);
        Q = std::max(Q, 0.01);
        double T = 1.0 / sr;
        double wd = cutoff * kTwoPi;
        double wa = (2.0 / T) * std::tan(wd * T / 2.0);
        double g = wa * T / 2.0;
        double R = 1.0 / (2.0 * Q);
        double HP = (input - (2.0 * R + g) * z1 - z2) / (1.0 + (2.0 * R * g) + g * g);
        BP = HP * g + z1;
        LP = BP * g + z2;
        z1 = g * HP + BP;
        z2 = g * BP + LP;
    }
};

// "switched" nonlinear allpass (karplus~ / waveguidemesh~)
struct NonlinearAllpass {
    double h5 = 0, h7 = 0;
    inline double operator()(double in, double a1, double a2) {
        double t1 = in + h5;
        double t2 = t1 * ((t1 >= 0) ? a2 : a1);
        double out = t2 + h7;
        h7 = t1;
        h5 = -t2;
        return out;
    }
};

inline double tanhd(double x) { return std::tanh(x); }

} // namespace dk
