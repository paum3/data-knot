// Data Knot for SuperCollider - UGens
// C++ translations of the gen~ cores of the Data Knot (Max) synthesis and CV abstractions.
// Data Knot (c) Rodrigo Constanzo, BSD 3-Clause License.

#include "SC_PlugIn.hpp"
#include "DKDsp.hpp"
#include "AirTable.hpp"

#include <new>

static InterfaceTable* ft;

using namespace dk;

// -----------------------------------------------------------------------------
// helpers
// -----------------------------------------------------------------------------

struct DKUnit : public SCUnit {
    inline double ip(int i, int s) { return isAudioRateIn(i) ? (double)in(i)[s] : (double)in0(i); }
    void zeroOutputs() { for (int i = 0; i < (int)mNumOutputs; ++i) out0(i) = 0.f; }
    void clearAll(int n) { for (int i = 0; i < (int)mNumOutputs; ++i) { float* o = out(i); for (int s = 0; s < n; ++s) o[s] = 0.f; } }
    float* allocFloats(int n) {
        float* p = (float*)RTAlloc(mWorld, sizeof(float) * n);
        if (p) std::memset(p, 0, sizeof(float) * n);
        return p;
    }
    static int nextPow2(int n) { int p = 1; while (p < n) p <<= 1; return p; }
    uint32_t seedFor(int k) { return (uint32_t)((uintptr_t)this >> 4) * 2654435761u + (uint32_t)k * 40503u + 1u; }
};

static void DK_ClearCalc(Unit* unit, int inNumSamples) {
    for (uint32 i = 0; i < unit->mNumOutputs; ++i) Clear(inNumSamples, OUT(i));
}

// -----------------------------------------------------------------------------
// DKRampSmooth.ar(in, rampUpSamples, rampDownSamples) - MSP rampsmooth~
// -----------------------------------------------------------------------------
struct DKRampSmooth : public DKUnit {
    RampSmooth rs;
    DKRampSmooth() { rs.value = rs.prev = in0(0); set_calc_function<DKRampSmooth, &DKRampSmooth::next>(); out0(0) = in0(0); }
    void next(int n) {
        float* o = out(0);
        for (int s = 0; s < n; ++s) o[s] = (float)rs(ip(0, s), ip(1, s), ip(2, s));
    }
};

// -----------------------------------------------------------------------------
// DKTwist.ar(in, curve) - curves a 0..1 signal, descending ramps mirror ascending ones
// -----------------------------------------------------------------------------
struct DKTwist : public DKUnit {
    double prev = 0, dir = 1;
    DKTwist() { set_calc_function<DKTwist, &DKTwist::next>(); out0(0) = 0; }
    void next(int n) {
        float* o = out(0);
        for (int s = 0; s < n; ++s) {
            double x = clip(ip(0, s), 0, 1), c = clip(ip(1, s), -0.99, 0.99);
            if (x > prev) dir = 1; else if (x < prev) dir = -1;
            prev = x;
            double e = (1 + c) / (1 - c);
            o[s] = (float)(dir > 0 ? std::pow(x, e) : 1.0 - std::pow(1.0 - x, e));
        }
    }
};

// -----------------------------------------------------------------------------
// DKFourses.ar(slopeA..D, rateA..D, lowA, highA, ... lowD, highD, upsample)
// outputs: position A-D, square A-D, trigger A-D
// -----------------------------------------------------------------------------
struct DKFourses : public DKUnit {
    double pos[4] = {0, 0, 0, 0};
    double state[4] = {0, 0, 0, 0};
    Latch lat[4];
    double prevPos[4] = {0, 0, 0, 0}, prevSq[4] = {0, 0, 0, 0}, sq[4] = {0, 0, 0, 0};
    int os = 8;
    DKFourses() {
        os = std::max(1, (int)in0(16));
        set_calc_function<DKFourses, &DKFourses::next>();
        zeroOutputs();
    }
    static inline double incUp(double slope, double rate, double sr) {
        double lo = scale(rate, -1, 1, -80, 41), hi = scale(rate, -1, 1, 19, 142);
        double s = clip(slope, -1, 0);
        return mtof(lo + (hi - lo) * ((s + 1.0) / 1.0)) / sr;
    }
    static inline double incDown(double slope, double rate, double sr) {
        double lo = scale(rate, -1, 1, -80, 41), hi = scale(rate, -1, 1, 19, 142);
        double s = clip(slope, 0, 1);
        return -mtof(hi + (lo - hi) * s) / sr;
    }
    void next(int n) {
        double sr = sampleRate() * os;
        for (int s = 0; s < n; ++s) {
            double up[4], dn[4], lo[4], hi[4];
            for (int k = 0; k < 4; ++k) {
                double slope = ip(k, s), rate = ip(4 + k, s);
                up[k] = incUp(slope, rate, sr);
                dn[k] = incDown(slope, rate, sr);
                lo[k] = ip(8 + k * 2, s);
                hi[k] = ip(9 + k * 2, s);
            }
            double acc[4] = {0, 0, 0, 0};
            for (int o = 0; o < os; ++o) {
                for (int k = 0; k < 4; ++k) {
                    double inc = state[k] == 1 ? up[k] : (state[k] == 2 ? dn[k] : 0.0);
                    pos[k] += inc;
                }
                // bounds: A bounces between -1 and B, B between A and C, C between B and D, D between C and 1
                for (int k = 0; k < 4; ++k) {
                    double lower = (k == 0 ? -1.0 : pos[k - 1]) + lo[k];
                    double upper = (k == 3 ? 1.0 : pos[k + 1]) + hi[k];
                    double upperHit = pos[k] >= upper ? 1.0 : 0.0;
                    double lowerHit = pos[k] <= lower ? 1.0 : 0.0;
                    state[k] = lat[k](upperHit, upperHit + lowerHit) + 1.0;
                }
                for (int k = 0; k < 4; ++k) acc[k] += pos[k];
            }
            for (int k = 0; k < 4; ++k) {
                double p = acc[k] / os;
                double d = p - prevPos[k];
                if (d > 0) sq[k] = 1; else if (d < 0) sq[k] = -1;
                prevPos[k] = p;
                out(k)[s] = (float)p;
                out(4 + k)[s] = (float)sq[k];
                out(8 + k)[s] = (float)clip(sq[k] - prevSq[k], 0, 1);
                prevSq[k] = sq[k];
            }
        }
    }
};

// -----------------------------------------------------------------------------
// DKRungler.ar(freqA, freqB, runglerA, runglerB, pwmA, pwmB, rampA, rampB, syncA, syncB,
//              runglerInputA, runglerInputB, upsample)
// outputs: triangle A, triangle B, square A, square B, rungler cv
// -----------------------------------------------------------------------------
struct EPTRPulse {
    double z0 = 0, zt = 0, zr = 0;
    Delta dlt;
    // the eptr buffer does not exist in the Max package, so peek() returns 0 in the transition regions
    static inline double eptr(double ramp, double d1, double w1) {
        double w2 = 1 - w1;
        if (ramp <= w1 - d1) return -1;
        else if (ramp < w1 + d1) return 0;
        else if (ramp <= w2 - d1) return 1;
        else if (ramp < w2 + d1) return 0;
        return -1;
    }
    inline double operator()(double inc, double snc, double pwm) {
        double w1 = scale(pwm, 0, 100, 0.0025, 0.4975);
        double r1 = snc ? 0 : wrap(inc + z0, -1, 1);
        z0 = r1;
        double r2 = r1 * 0.5 + 0.5;
        double out;
        double t0 = dlt(r2);
        if (inc < 0.125) {
            out = eptr(r2, inc * 2, w1);
        } else {
            double t1, t2;
            if (t0 > 0) { t2 = r2 - t0 * 0.6666667; t1 = r2 - t0 * 0.3333333; }
            else { t2 = wrap(zt * 0.3333333 + zr, 0, 1); t1 = wrap(zt * 0.6666667 + zr, 0, 1); }
            zt = t0; zr = r2;
            double d1 = inc;
            t2 = eptr(t2, d1, w1); t1 = eptr(t1, d1, w1); double tt = eptr(r2, d1, w1);
            if (t2 == t1 && t1 == tt) out = tt;
            else if (t2 != -1 && t1 == -1 && tt != -1) out = -1;
            else if (t2 != 1 && t1 == 1 && tt != 1) out = 1;
            else out = (t2 + t1 + tt) * 0.33333333;
        }
        return out;
    }
};

struct VarSlopeTri {
    double h1 = 0, h2 = 0;
    Delta dlt;
    // mode 1 (saw / triangle) of the oscillator codebox
    inline double operator()(double inc, double shape, double fm) {
        double ramp = wrap(inc + fm + h1, -1, 1);
        double ramp2 = ramp * 0.5 + 0.5;
        double dx = dlt(ramp2);
        double out;
        if (shape > 0.99) out = dx < 0 ? 0 : ramp;
        else if (shape < 0.01) out = dx < 0 ? 0 : -ramp;
        else {
            if (dx < 0) out = -1;
            else if (ramp2 > shape && h2 < shape) out = 1;
            else out = triangle(ramp2, shape) * 2 - 1;
        }
        h1 = ramp; h2 = ramp2;
        return out;
    }
};

struct DKRungler : public DKUnit {
    EPTRPulse pA, pB;
    VarSlopeTri tA, tB;
    Change syncChgA, syncChgB;
    Delta clk;
    double reg[8] = {0, 0, 0, 0, 0, 0, 0, 0};
    double cv = 0;
    int os = 8;
    DKRungler() { os = std::max(1, (int)in0(12)); set_calc_function<DKRungler, &DKRungler::next>(); zeroOutputs(); }
    void next(int n) {
        double sr = sampleRate() * os;
        for (int s = 0; s < n; ++s) {
            double fA = mtof(scale(ip(0, s), -1, 1, -50, 132)), fB = mtof(scale(ip(1, s), -1, 1, -50, 132));
            double rA = mtof(scale(ip(2, s), -1, 1, -50, 132)), rB = mtof(scale(ip(3, s), -1, 1, -50, 132));
            double pwmA = scale(ip(4, s), -1, 1, 0, 100), pwmB = scale(ip(5, s), -1, 1, 0, 100);
            double shA = scale(ip(6, s), -1, 1, 0, 1), shB = scale(ip(7, s), -1, 1, 0, 1);
            double syncA = ip(8, s), syncB = ip(9, s);
            double selA = ip(10, s), selB = ip(11, s);
            double acc[5] = {0, 0, 0, 0, 0};
            for (int o = 0; o < os; ++o) {
                double t4 = cv * rA;
                double incA = fA * (2.0 / sr);
                double sqA = pA(incA + incA * t4, (syncA != 0 && syncChgA(t4 > 0) > 0) ? 1 : 0, pwmA);
                double triA = tA(fA * (2.0 / sr), shA, (fA * (2.0 / sr)) * t4);
                double fmB = rB * cv;
                double incB = fB * (2.0 / sr);
                double sqB = pB(incB + incB * fmB, (syncB != 0 && syncChgB(cv > 0) > 0) ? 1 : 0, pwmB);
                double triB = tB(fB * (2.0 / sr), shB, (fB * (2.0 / sr)) * fmB);
                // shift register clocked by oscillator A, data from oscillator B
                double clock = selA > 0.5 ? triA : sqA;
                double data = selB > 0.5 ? triB : sqB;
                if (clk(clock) > 0) {
                    double in0v = ((reg[7] != 0) != (data > 0)) ? 1.0 : 0.0;
                    for (int k = 7; k > 0; --k) reg[k] = reg[k - 1];
                    reg[0] = in0v;
                }
                double dac = reg[5] * 4 + reg[6] * 2 + reg[7];
                cv = dac / 8.0;
                acc[0] += triA * kSqrt1_2; acc[1] += triB * kSqrt1_2;
                acc[2] += sqA * kSqrt1_2; acc[3] += sqB * kSqrt1_2; acc[4] += cv;
            }
            for (int k = 0; k < 5; ++k) out(k)[s] = (float)(acc[k] / os);
        }
    }
};

// -----------------------------------------------------------------------------
// DKMangrove.ar(freqHz, formant, barrel, curve, air, sync, airIn, constant, upsample)
// outputs: air (main), square, pwm, saw, sine
// -----------------------------------------------------------------------------
struct Air {
    DCBlock dc;
    inline double operator()(double x, double air) {
        double drive = std::max(1.0, dbtoa(scale(air, -1, 1, 0, 48)));
        double xx = (x * drive) * 0.686306;
        double a = 1.0 + std::exp(std::sqrt(std::fabs(xx)) * -0.75);
        double y = (std::exp(xx) - std::exp(-xx * a)) / (std::exp(xx) + std::exp(-xx));
        if (!std::isfinite(y)) y = xx > 0 ? 1 : -1;
        y = dc(y);
        double ph = scale(air, -1, 1, 0.002, 0.998) * 512.0;
        int i = (int)ph; double f = ph - i;
        double lvl = kAirLevel[i & 511] + (kAirLevel[(i + 1) & 511] - kAirLevel[i & 511]) * f;
        double wet = y * lvl * scale(air, -1, 1, 0.25, 1);
        double dry = x * scale(air, -1, 1, 1, 0.25);
        return (wet + dry) * kSqrt1_2;
    }
};

struct DKMangrove : public DKUnit {
    double phase = 0, prevSync = 0;
    OneShotRamp ramp;
    Squine squine;
    CurveShaper curve;
    Change pwmChg;
    Air air;
    int os = 8;
    DKMangrove() { os = std::max(1, (int)in0(8)); set_calc_function<DKMangrove, &DKMangrove::next>(); zeroOutputs(); }
    void next(int n) {
        double sr = sampleRate() * os;
        for (int s = 0; s < n; ++s) {
            double freq = ip(0, s), formant = ip(1, s), barrel = ip(2, s), crv = ip(3, s), airAmt = ip(4, s);
            double sync = ip(5, s) > 0.5 ? 1 : 0, airIn = ip(6, s), constant = ip(7, s);
            double half = freq * 0.5;
            double fscale = scale(formant, 1, -1, 0.01, 10, 3.35);
            double dur = constant > 0.5 ? fscale : (half != 0 ? (1000.0 / half) * fscale : 1e9);
            double acc[5] = {0, 0, 0, 0, 0};
            for (int o = 0; o < os; ++o) {
                double trig = 0;
                if (sync > 0 && prevSync <= 0) phase = 0;
                prevSync = sync;
                double np = phase + half / sr;
                if (np >= 1.0 || np < 0.0) { trig = 1; np = wrap(np, 0, 1); }
                phase = np;
                double r = ramp(dur, trig, sync, sr);
                double tri, sine, saw;
                squine(r, barrel, sr, sr, tri, sine, saw);
                double c = curve(tri, crv);
                acc[0] += air(c + airIn, airAmt);
                acc[1] += ((phase > 0.5) ? 1.0 : -1.0) * kSqrt1_2;
                acc[2] += pwmChg(r) * kSqrt1_2;
                acc[3] += saw * kSqrt1_2;
                acc[4] += sine * kSqrt1_2;
            }
            for (int k = 0; k < 5; ++k) out(k)[s] = (float)(acc[k] / os);
        }
    }
};

// -----------------------------------------------------------------------------
// DKQuantussy.ar(frequency, chaos, ramp, curve, rateA..rateE, upsample)
// outputs: ramp A-E, sine A-E, square A-E
// -----------------------------------------------------------------------------
struct DKQuantussy : public DKUnit {
    // oscillator order A, B, C, D, E
    double ph[5] = {0, 0, 0, 0, 0};
    double sqPrev[5] = {0, 0, 0, 0, 0};
    Latch inner[5], outer[5];
    double histC = 0, histB = 0, trigAprev = 0, trigDprev = 0, trigEprev = 0;
    Squine sq[5];
    CurveShaper cs[5];
    int os = 8;
    DKQuantussy() { os = std::max(1, (int)in0(9)); set_calc_function<DKQuantussy, &DKQuantussy::next>(); zeroOutputs(); }
    static inline double tri(double p) { return triangle(p, 0.5) * 2 - 1; }
    inline double osc(int k, double f, double sr) { ph[k] = wrap(ph[k] + f / sr, 0, 1); return ph[k]; }
    inline double trig(int k) {
        double sqv = (ph[k] > 0.5) ? 1.0 : -1.0;
        double d = sqv - sqPrev[k];
        sqPrev[k] = sqv;
        return clip(d > 0 ? 1 : (d < 0 ? -1 : 0), 0, 1);
    }
    void next(int n) {
        double sr = sampleRate() * os;
        for (int s = 0; s < n; ++s) {
            double fr = ip(0, s), chaos = ip(1, s), rmp = ip(2, s), crv = ip(3, s);
            double f[5];
            for (int k = 0; k < 5; ++k) {
                double rate = ip(4 + k, s);
                double lo = scale(rate, -1, 1, -80, 41), hi = scale(rate, -1, 1, 19, 142);
                f[k] = mtof(lo + (hi - lo) * ((fr + 1) / 2));
            }
            double acc[15];
            for (double& a : acc) a = 0;
            for (int o = 0; o < os; ++o) {
                const int A = 0, B = 1, C = 2, D = 3, E = 4;
                osc(C, f[C] * (1 + histC), sr);
                osc(B, f[B] * (1 + histB), sr);
                double tC = trig(C);
                double mD = outer[D](inner[D](tri(ph[B]), tC), trigDprev) * chaos;
                osc(D, f[D] * (1 + mD), sr);
                double tD = trig(D);
                double mE = outer[E](inner[E](tri(ph[C]), tD), trigEprev) * chaos;
                osc(E, f[E] * (1 + mE), sr);
                double tE = trig(E);
                double mA = outer[A](inner[A](tri(ph[D]), tE), trigAprev) * chaos;
                osc(A, f[A] * (1 + mA), sr);
                double tB = trig(B);
                histC = outer[C](inner[C](tri(ph[A]), tB), tC) * chaos;
                double tA = trig(A);
                histB = outer[B](inner[B](tri(ph[E]), tA), tB) * chaos;
                trigAprev = tA; trigDprev = tD; trigEprev = tE;
                for (int k = 0; k < 5; ++k) {
                    double t, sn, sw;
                    sq[k](ph[k], rmp, sr, sr, t, sn, sw);
                    acc[k] += cs[k](t, crv);
                    acc[5 + k] += cycle(ph[k]);
                    acc[10 + k] += (ph[k] > 0.5) ? 1.0 : -1.0;
                }
            }
            for (int k = 0; k < 15; ++k) out(k)[s] = (float)(acc[k] / os);
        }
    }
};

// -----------------------------------------------------------------------------
// DKJustFriendsVoice.ar(freqHz, formant, ramp, curve, mode, trig, upsample)
// one voice of the Just Friends: mode 0 = cycle, 1 = transient
// -----------------------------------------------------------------------------
struct DKJustFriendsVoice : public DKUnit {
    double phase = 0, prevTrig = 0;
    OneShotRamp ramp;
    Squine squine;
    CurveShaper curve;
    int os = 8;
    DKJustFriendsVoice() { os = std::max(1, (int)in0(6)); set_calc_function<DKJustFriendsVoice, &DKJustFriendsVoice::next>(); zeroOutputs(); }
    void next(int n) {
        double sr = sampleRate() * os;
        float* o0 = out(0);
        for (int s = 0; s < n; ++s) {
            double freq = ip(0, s), formant = ip(1, s), rmp = ip(2, s), crv = ip(3, s), mode = ip(4, s);
            double tr = ip(5, s) > 0.5 ? 1 : 0;
            double fscale = scale(formant, 1, -1, -0.025, 10, 3.35);
            double dur = freq != 0 ? (1000.0 / freq) * fscale : 1e9;
            double acc = 0;
            for (int o = 0; o < os; ++o) {
                double sync = (tr > 0 && prevTrig <= 0) ? 1 : 0;
                prevTrig = tr;
                if (sync) phase = 0;
                double wrapTrig = 0;
                double np = phase + freq / sr;
                if (np >= 1.0 || np < 0.0) { wrapTrig = 1; np = wrap(np, 0, 1); }
                phase = np;
                double r = ramp(dur, mode < 0.5 ? wrapTrig : 0.0, sync, sr);
                double tri, sine, saw;
                squine(r, rmp, sr, sr, tri, sine, saw);
                acc += curve(tri, crv) * kSqrt1_2;
            }
            o0[s] = (float)(acc / os);
        }
    }
};

// -----------------------------------------------------------------------------
// DKLPG.ar(in, trig, duration, vcaness, offset, lowpass, resonance, nonlinear, offsetMute, upsample)
// low pass gate with vactrol model (Parker & D'Angelo). outputs: audio, vactrol envelope
// -----------------------------------------------------------------------------
struct DKLPG : public DKUnit {
    // vactrol
    double s1 = 0;
    RampSmooth hold;
    Slide muteSlide;
    // filter state
    double so = 0, sx = 0, sd = 0, xo = 0;
    int os = 8;
    DKLPG() { os = std::max(1, (int)in0(9)); set_calc_function<DKLPG, &DKLPG::next>(); zeroOutputs(); }

    static double rfMap(double Vb, double offsetIn) {
        Vb = clip(Vb, -10.0, 50.0);
        double offset = 0.9999 * offsetIn + 0.0001;
        double scl = 0.48;
        const double A = 3.4645912, B = 1136.2129956, Ifmin = 10.1e-6, Ifmax = 40e-3, R2max = 10e3, R6max = 20e3;
        const double R7 = 33e3, R3 = 150e3, R5 = 100e3, R8 = 4.7e3, R9 = 470, VB = 3.9, VT = 26e-3;
        const double nn = 3.9696, kl = 6.3862, G = 2e5, Vs = 15, k0 = 1.468e2, k1 = 4.9202e-1, k2 = 4.1667e-4, k3 = 7.3915e-9, gamma = 0.0001;
        double R6 = scl * R6max, R1 = (1 - offset) * R2max, R2 = offset * R2max;
        double alpha = 1 + (R6 + R7) * (1 / R3 + 1 / R5);
        double beta = ((1 / alpha) - 1) / (R6 + R7) - 1 / R8;
        double bound1 = 600 * alpha * nn * VT / (G * (R6 + R7 - 1 / (alpha * beta)));
        double Ia = Vb / R5 + Vs / (R3 * (1 + R1 / R2));
        double V3;
        if (Ia <= -bound1) V3 = -Ia / (alpha * beta);
        else if (Ia < bound1) {
            double x = G * Ia * (R6 + R7 - 1 / (alpha * beta)) / (alpha * nn * VT);
            double w = k0 + k1 * x + k2 * x * x + k3 * x * x * x;
            V3 = -(alpha / G) * nn * VT * w - Ia / (alpha * beta);
        } else V3 = kl * alpha / G * nn * VT - Ia * (R6 + R7);
        double Ifb1 = alpha * (Ifmin - beta * V3), Ifb2 = VB / (R6 + R7);
        double Ifb3 = (gamma * G * VB + alpha * R9 * (VB * beta + Ifmax)) / (gamma * G * (R6 + R7) + R9);
        double If;
        if (Ia <= Ifb1) If = Ifmin;
        else if (Ia <= Ifb2) If = beta * V3 + Ia / alpha;
        else if (Ia <= Ifb3) If = gamma * G * (Ia * (R6 + R7) - VB) / (alpha * R9) - beta * VB + Ia / alpha;
        else If = Ifmax;
        return B + A / std::pow(If, 1.4);
    }

    inline double filter(double x, double rf, double r3, double a, bool lowpass, bool nonlinear, double sr) {
        double c1 = 1e-09, c2 = 2.2e-10, c3 = lowpass ? 0.0 : 4.7e-09;
        double max_res = (2 * c1 * r3 + (c2 + c3) * (r3 + rf)) / (c3 > 0 ? c3 * r3 : 1e-30);
        a = clip(a, 0.0, max_res);
        double f = 0.5 / sr;
        double a1 = 1 / (c1 * rf), a2 = -(1 / rf + 1 / r3) / c1;
        double b1 = 1 / (rf * c2), b2 = -2 / (rf * c2), b3 = 1 / (rf * c2), b4 = c3 / c2;
        double d1 = a, d2 = -1;
        double Dx = 1 / (1 - b2 * f), Do = 1 / (1 - a2 * f);
        double yo, yx, yd;
        if (nonlinear) {
            double th = std::tanh(xo), dth = 1 - th * th;
            double Dmas = 1 / (1 - Dx * (f * f * b3 * Do * a1 + b4 * f * d1 * dth * Do * a1 + b4 * d2));
            yx = (sx + f * b1 * x + f * b3 * Do * so + f * b4 * (sd + (1 / f) * d1 * (th - xo * dth)) + b4 * d1 * dth * Do * so) * Dx * Dmas;
            yo = (so + f * a1 * yx) * Do;
            yd = (sd + (1 / f) * d1 * (th - xo * dth)) + (1 / f) * (d1 * dth * yo + d2 * yx);
            sx = sx + 2 * f * (b1 * x + b2 * yx + b3 * yo + b4 * yd);
            so = so + 2 * f * (a1 * yx + a2 * yo);
            sd = -(sd + (2 / f) * d1 * (th - xo * dth)) - (2 / f) * (d1 * dth * yo + d2 * yx);
            xo = yo;
        } else {
            double Dmas = 1 / (1 - Dx * (f * f * b3 * Do * a1 + b4 * f * d1 * Do * a1 + b4 * d2));
            yx = (sx + f * b1 * x + f * b3 * Do * so + f * b4 * sd + b4 * d1 * Do * so) * Dx * Dmas;
            yo = (so + f * a1 * yx) * Do;
            yd = sd + (1 / f) * (d1 * yo + d2 * yx);
            sx = sx + 2 * f * (b1 * x + b2 * yx + b3 * yo + b4 * yd);
            so = so + 2 * f * (a1 * yx + a2 * yo);
            sd = -sd - (2 / f) * (d1 * yo + d2 * yx);
        }
        if (!std::isfinite(yo)) { so = sx = sd = xo = 0; yo = 0; }
        return yo;
    }

    void next(int n) {
        double sr = sampleRate();
        double holdSamps = 4.535147 * sr / 1000.0;
        for (int s = 0; s < n; ++s) {
            double x = ip(0, s), tr = ip(1, s), duration = ip(2, s), vca = ip(3, s), offset = ip(4, s);
            bool lowpass = ip(5, s) > 0.5, nonlinear = ip(6, s) > 0.5;
            double res = ip(7, s), offMute = ip(8, s);
            // minimum ping length then vactrol behaviour
            double g = hold(tr, 0, holdSamps) > 0 ? 1.0 : 0.0;
            double a_base = 1000 * kPi / sr;
            double t_down = 3e3 * (duration * 0.0005) + 20;
            t_down = 10 + t_down * (1 - 0.9 * s1);
            double a_down = a_base / t_down;
            double t_up = 1 + 20 * (1 - 0.999 * s1);
            double a_up = a_base / t_up;
            double ds = g - s1;
            double xx = (ds < 0) ? ds * a_down / (1 + a_down) : ds * a_up / (1 + a_up);
            double y = xx + s1;
            s1 = y + xx;
            double env = y;
            double rf = rfMap(env * 10, offset * 0.01);
            double r3 = (1 - vca * 0.01) * 5e6 + 10e3;
            double a = res * 0.02;
            double acc = 0;
            for (int o = 0; o < os; ++o) acc += filter(x, rf, r3, a, lowpass, nonlinear, sr * os);
            double thr = (offset > 999.0 * offMute) ? -99.0 : 0.1;
            double mute = muteSlide(env >= thr ? 1.0 : 0.0, 1, std::max(1.0, duration * sr / 1000.0));
            out(0)[s] = (float)(acc / os * mute);
            out(1)[s] = (float)env;
        }
    }
};

// -----------------------------------------------------------------------------
// DKKarplusString.ar(excite, freq, damping, a1, a2) - extended Karplus-Strong string
// -----------------------------------------------------------------------------
struct DKKarplusString : public DKUnit {
    DelayLine dl;
    float* mem = nullptr;
    DCBlock dc;
    Smoother sm1, sm2;
    NonlinearAllpass ap;
    double hist = 0;
    DKKarplusString() {
        int sz = nextPow2((int)(sampleRate() * 1.0) + 8);
        mem = allocFloats(sz);
        if (!mem) { mCalcFunc = DK_ClearCalc; zeroOutputs(); return; }
        dl.attach(mem, sz);
        set_calc_function<DKKarplusString, &DKKarplusString::next>();
        zeroOutputs();
    }
    ~DKKarplusString() { if (mem) RTFree(mWorld, mem); }
    void next(int n) {
        double sr = sampleRate();
        for (int s = 0; s < n; ++s) {
            double ex = ip(0, s), freq = std::max(1.0, ip(1, s)), damp = ip(2, s), a1 = ip(3, s), a2 = ip(4, s);
            double m = ftom(freq);
            double s1 = sm1(clip(scale(m, 36, 72, 1.0, 0.125), 0.125, 1.0), 0.995);
            double s2 = sm2(clip(scale(m, 24, 72, 1.15, 0.75), 0.75, 1.0), 0.999);
            double a1c = a1 * s1, a2c = a2 * s1;
            double comp = std::pow(std::fabs(a1c) * 0.75 + a2c * 0.25, 8) * 0.8;
            double dt = std::max(0.0, (1.0 / (freq - comp)) * sr - 1);
            double d = dl.read(dt);
            double t3 = mix(ap(d, a1c, a2c), hist, clip(damp * s2, 0.01, 0.98));
            hist = t3;
            dl.write(dc(ex) + t3 * 0.998);
            out(0)[s] = (float)d;
        }
    }
};

// -----------------------------------------------------------------------------
// DKPluck.ar(trig, tune, position, noise) - the impulse ("triggerThing") of karplus~/shaker~/resonators~
// triggers on the falling edge of trig, like Max's click~
// -----------------------------------------------------------------------------
struct DKPluck : public DKUnit {
    double count = 0, countstart = 0;
    Delta dlt;
    Slide slide;
    Noise nz;
    DKPluck() { nz.seed(seedFor(1)); set_calc_function<DKPluck, &DKPluck::next>(); zeroOutputs(); }
    void next(int n) {
        double sr = sampleRate();
        float* o = out(0);
        for (int s = 0; s < n; ++s) {
            double tr = ip(0, s), tune = std::max(0.001, ip(1, s)), position = clip(ip(2, s), 0, 1), noisedepth = ip(3, s);
            bool reset = dlt(tr) < 0;
            if (reset) count = 0; else count += countstart;
            double kcnt = count;
            double ides = sr / tune;
            double seg1 = position * ides * 0.5, seg2 = (1 - position) * ides, seg3 = seg1;
            double env = 0;
            if (kcnt < ides) {
                if (kcnt <= seg1) env = seg1 > 0 ? (1 - (kcnt / seg1)) - 1 : 0;
                else if (kcnt < seg1 + seg2) env = ((kcnt - seg1) / seg2) * 2 - 1;
                else if (kcnt < seg1 + seg2 + seg3) env = 1 - ((kcnt - (seg1 + seg2)) / seg3);
            }
            if (reset) countstart = 1;
            double en = noisedepth > 0 ? mix(env, env * nz.next(), noisedepth * noisedepth) : env;
            o[s] = (float)slide(en, 0, 4);
        }
    }
};

// -----------------------------------------------------------------------------
// DKShakerCore.ar(excite, sustain(0-1), freq, objects) - PhISEM maraca, 2 outputs
// -----------------------------------------------------------------------------
struct DKShakerCore : public DKUnit {
    double energy = 0, level = 0, gain = 10, c0 = -1.72, lastN = -1, lastF = -1;
    double o0[2] = {0, 0}, o1[2] = {0, 0};
    Noise nz[3];
    DKShakerCore() { for (int i = 0; i < 3; ++i) nz[i].seed(seedFor(10 + i)); set_calc_function<DKShakerCore, &DKShakerCore::next>(); zeroOutputs(); }
    void next(int n) {
        double sr = sampleRate();
        for (int s = 0; s < n; ++s) {
            double ex = ip(0, s), damp = clip(ip(1, s), 0, 1), f = ip(2, s), num = std::max(1.0, ip(3, s));
            if (num != lastN) { gain = std::log(num) / std::log(4.0) * 120.0 / num; lastN = num; }
            if (f != lastF) { c0 = -0.96 * 2.0 * std::cos(f * kTwoPi / sr); lastF = f; }
            const double c1 = 0.9216;
            double sysDecay = 0.998 + damp * 0.002;
            energy = clip(energy + ex * 0.001, -1, 1);
            if (nz[2].next() * 1024 < num) level += gain * energy;
            for (int k = 0; k < 2; ++k) {
                double input = level * nz[k].next();
                input = input - o0[k] * c0;
                input = input - o1[k] * c1;
                o1[k] = o0[k]; o0[k] = input;
                out(k)[s] = (float)(o0[k] - o1[k]);
            }
            energy *= sysDecay;
            level *= 0.95;
        }
    }
};

// -----------------------------------------------------------------------------
// DKSnareCore.ar(noise, decay) - the two gen~ of dk.snare~. outputs: sparse impulses, bouncing triangle
// -----------------------------------------------------------------------------
struct DKSnareCore : public DKUnit {
    double pos = 0, state = 0, prevSparse = 0;
    Latch lat, upperL, lowerL;
    Noise nz;
    DKSnareCore() { nz.seed(seedFor(3)); set_calc_function<DKSnareCore, &DKSnareCore::next>(); zeroOutputs(); }
    void next(int n) {
        double sr = sampleRate();
        for (int s = 0; s < n; ++s) {
            double noise = ip(0, s), decay = ip(1, s);
            double t1 = scale(decay, -1, 1, 0.05, 220, 3.7) / sr;
            double an = std::fabs(noise);
            double sparse = (an * (an < t1 ? 1 : 0)) * ((t1 > 0) ? 1.0 / t1 : 0.0);
            double up = mtof(scale(decay, -1, 1, 37, 144, 0.4)) / sr;
            double dn = -mtof(scale(decay, -1, 1, -65, 41, 0.5)) / sr;
            double inc = state == 1 ? up : (state == 2 ? dn : 0);
            pos = clip(pos + inc, -1, 1);
            double upper = upperL(scale(nz.next(), -1, 1, 0, 1), prevSparse);
            double lower = lowerL(scale(nz.next(), -1, 1, -1, 0), prevSparse);
            double uh = pos >= upper ? 1 : 0, lh = pos <= lower ? 1 : 0;
            state = lat(uh, lh + uh) + 1;
            prevSparse = sparse;
            out(0)[s] = (float)sparse;
            out(1)[s] = (float)pos;
        }
    }
};

// -----------------------------------------------------------------------------
// DKUltrasound.ar(in, freqHz, clockHz, capacitor) - Plumbutter "ultrasound" switched filter
// -----------------------------------------------------------------------------
struct DKUltrasound : public DKUnit {
    double prev = 0, trainPhase = 0;
    Slide sA, sB;
    DKUltrasound() { set_calc_function<DKUltrasound, &DKUltrasound::next>(); zeroOutputs(); }
    void next(int n) {
        double sr = sampleRate();
        float* o = out(0);
        for (int s = 0; s < n; ++s) {
            double x = ip(0, s), f = std::max(0.001, ip(1, s)), q = std::max(0.001, ip(2, s)), cap = ip(3, s);
            double t1 = std::pow(sr / f, 2.0);
            double period = sr / q;
            trainPhase += 1.0 / std::max(1.0, period);
            if (trainPhase >= 1) trainPhase -= std::floor(trainPhase);
            bool train = trainPhase < 0.5;
            double sig = x + std::tanh(prev * cap);
            double y = std::tanh(sA(train ? sig : 0.0, t1, t1) + sB(train ? 0.0 : sig, 1, 1));
            if (!std::isfinite(y)) { y = 0; sA.y = sB.y = 0; }
            prev = y;
            o[s] = (float)y;
        }
    }
};

// -----------------------------------------------------------------------------
// DKImpulse.ar(trig, decayMs, brightness, sharpness, bpres, positionMs)
// gen~ core of dk.impulsegeneratorcomplex~ + its comb~ and dc blocking.
// outputs: impulse (gen out), positioned impulse (comb + dcblock, * 0.05)
// -----------------------------------------------------------------------------
struct DKImpulse : public DKUnit {
    double e = 0;
    Delta dlt;
    ZDF lp, bp;
    DCBlock dc1, dc2;
    Noise nz;
    DelayLine cx, cy;
    float* mem = nullptr;
    double b1x = 0, b1y = 0, b2x = 0, b2y = 0, b3x = 0, b3y = 0;
    DKImpulse() {
        nz.seed(seedFor(5));
        int sz = nextPow2((int)(sampleRate() * 0.002) + 8);
        mem = allocFloats(sz * 2);
        if (!mem) { mCalcFunc = DK_ClearCalc; zeroOutputs(); return; }
        cx.attach(mem, sz); cy.attach(mem + sz, sz);
        set_calc_function<DKImpulse, &DKImpulse::next>();
        zeroOutputs();
    }
    ~DKImpulse() { if (mem) RTFree(mWorld, mem); }
    void next(int n) {
        double sr = sampleRate();
        for (int s = 0; s < n; ++s) {
            double tr = ip(0, s), decay = ip(1, s), bright = ip(2, s), sharp = ip(3, s), bpres = ip(4, s), pos = ip(5, s);
            double trigger = dlt(tr) < 0 ? 1.0 : 0.0;
            e = trigger + t60(std::max(1.0, decay * sr / 1000.0)) * e;
            double t2 = std::pow(1.0 - std::max(1.0, decay + 0.001) * 0.001, 2.0);
            double t3 = e * e;
            double cutoff = 500 + t3 * (sharp * 12000);
            double L, B;
            lp(t3 * nz.next(), cutoff, 0.25, sr, L, B);
            double gainv = std::pow(scale(clip(cutoff, 500, 16000), 500, 16000, 1, 0.0001), 2.0) * (t2 * 10) + 0.5;
            double L2, B2;
            bp(dc1(L) * gainv, bright * 16000, bpres, sr, L2, B2);
            double g = dc2(B2) * 5;
            // comb~ 1 1 1 1 0.2 : y = x + x[n-D] + 0.2 y[n-D]
            double D = std::max(1.0, pos * sr / 1000.0);
            double y = g + cx.read(D) + 0.2 * cy.read(D);
            cx.write(g); cy.write(y);
            // 3 x biquad~ 1 -1 0 -0.99997 0 (dc block)
            double z = y - b1x + 0.99997 * b1y; b1x = y; b1y = z;
            double z2 = z - b2x + 0.99997 * b2y; b2x = z; b2y = z2;
            double z3 = z2 - b3x + 0.99997 * b3y; b3x = z2; b3y = z3;
            out(0)[s] = (float)g;
            out(1)[s] = (float)(z3 * 0.05);
        }
    }
};

// -----------------------------------------------------------------------------
// DKSVF.ar(in, freq, q) - outputs low, high, band, notch
// -----------------------------------------------------------------------------
struct DKSVF : public DKUnit {
    SVF2 f;
    DKSVF() { set_calc_function<DKSVF, &DKSVF::next>(); zeroOutputs(); }
    void next(int n) {
        double sr = sampleRate();
        for (int s = 0; s < n; ++s) {
            double L, H, B, N;
            f(ip(0, s), ip(1, s), ip(2, s), sr, L, H, B, N);
            if (!std::isfinite(L)) { f.d1 = f.d2 = 0; L = H = B = N = 0; }
            out(0)[s] = (float)L; out(1)[s] = (float)H; out(2)[s] = (float)B; out(3)[s] = (float)N;
        }
    }
};

// -----------------------------------------------------------------------------
// DKSquine.ar(phase, skew) - squinewave shaper. outputs: triangle (0..1), sine, saw
// -----------------------------------------------------------------------------
struct DKSquine : public DKUnit {
    Squine sq;
    DKSquine() { set_calc_function<DKSquine, &DKSquine::next>(); zeroOutputs(); }
    void next(int n) {
        double sr = sampleRate();
        for (int s = 0; s < n; ++s) {
            double t, si, sw;
            sq(ip(0, s), ip(1, s), sr, sr, t, si, sw);
            out(0)[s] = (float)t; out(1)[s] = (float)si; out(2)[s] = (float)sw;
        }
    }
};

// -----------------------------------------------------------------------------
// DKWaveguideSnare.ar(in, f1, f2, f3, f4, f5, theta2, theta3, damp, rattle)
// -----------------------------------------------------------------------------
struct DKWaveguideSnare : public DKUnit {
    DelayLine d[5];
    float* mem = nullptr;
    double h66 = 0, h73 = 0, h77 = 0, h97 = 0;
    DCBlock dcA1, dcA2, dcB1, dcB2;
    Noise nz;
    DKWaveguideSnare() {
        nz.seed(seedFor(7));
        int sz = nextPow2((int)(sampleRate() * 0.1) + 8);
        mem = allocFloats(sz * 5);
        if (!mem) { mCalcFunc = DK_ClearCalc; zeroOutputs(); return; }
        for (int i = 0; i < 5; ++i) d[i].attach(mem + sz * i, sz);
        set_calc_function<DKWaveguideSnare, &DKWaveguideSnare::next>();
        zeroOutputs();
    }
    ~DKWaveguideSnare() { if (mem) RTFree(mWorld, mem); }
    static inline void rot(double a, double b, double th, double& o1, double& o2) {
        double c = std::cos(th), s = std::sin(th);
        o1 = a * c - b * s; o2 = b * c + a * s;
    }
    void next(int n) {
        double sr = sampleRate(), ms = sr / 1000.0;
        for (int s = 0; s < n; ++s) {
            double x = ip(0, s), f1 = ip(1, s), f2 = ip(2, s), f3 = ip(3, s), f4 = ip(4, s), f5 = ip(5, s);
            double th2 = ip(6, s), th3 = ip(7, s), damp = ip(8, s), rattle = ip(9, s);
            double th1 = h66 = mix(nz.next(), h66, rattle);
            double th4 = h73 = mix(nz.next(), h73, rattle);
            double v4 = h77 = mix(nz.next(), h77, rattle);
            double v5 = h97 = mix(d[4].read((f5 + scale(v4, -1, 1, 0, 0.32)) * ms), h97, damp);
            double x0 = x + v5, a, b;
            rot(x0, d[0].read(f1 * ms), th1, a, b); d[0].write(b);
            double r2a, r2b; rot(a, d[1].read(f2 * ms), th2, r2a, r2b); d[1].write(r2b);
            double t2 = r2a;
            double r3a, r3b; rot(t2, d[2].read(f3 * ms), th3, r3a, r3b); d[2].write(r3b);
            double r4a, r4b; rot(r3a, d[3].read(f4), th4, r4a, r4b); d[3].write(r4b);
            double t4 = r4a;
            d[4].write(-t4);
            double o1 = dcA2(dcA1(clip(t4, -1, 1))), o2 = dcB2(dcB1(clip(t2, -1, 1)));
            if (!std::isfinite(o1) || !std::isfinite(o2)) { o1 = o2 = 0; }
            out(0)[s] = (float)o1; out(1)[s] = (float)o2;
        }
    }
};

// -----------------------------------------------------------------------------
// DKWaveguideMesh.ar(in, reflect, node1, node2, node3, reflectMode, damp, a1, a2)
// three 6-port scattering junctions with 12 reflecting terminations (dk.waveguidemesh~)
// -----------------------------------------------------------------------------
struct DKWaveguideMesh : public DKUnit {
    enum { NDEL = 18, NREF = 12 };
    DelayLine d[NDEL];
    float* mem = nullptr;
    NonlinearAllpass ap[NREF];
    double lpA[NREF] = {0}, lpB[NREF] = {0};
    Smoother smA1, smA2, smDamp;
    DCBlock dcIn, dcO1, dcO2;
    DKWaveguideMesh() {
        int sz = nextPow2((int)std::max(2048.0, sampleRate() * 0.1) + 8);
        mem = allocFloats(sz * NDEL);
        if (!mem) { mCalcFunc = DK_ClearCalc; zeroOutputs(); return; }
        for (int i = 0; i < NDEL; ++i) d[i].attach(mem + sz * i, sz);
        set_calc_function<DKWaveguideMesh, &DKWaveguideMesh::next>();
        zeroOutputs();
    }
    ~DKWaveguideMesh() { if (mem) RTFree(mWorld, mem); }
    inline double reflector(int k, double x, int mode, double damp, double a1, double a2) {
        double t1 = ap[k](x, a1, a2);
        double t3 = lpA[k] = mix(t1, lpA[k], damp);
        double t4 = lpB[k] = mix(x, lpB[k], damp);
        switch (mode) { case 0: return x; case 1: return t4; case 2: return t1; default: return t3; }
    }
    static inline void junction(const double* in, double* outv) {
        double v = (in[0] + in[1] + in[2] + in[3] + in[4] + in[5]) / 3.0;
        for (int i = 0; i < 6; ++i) outv[i] = v - in[i];
    }
    void next(int n) {
        // delay indices
        enum { D21, D22, D27, D32, D33, D36, D40, D41, D46, D47, D48, D53, D54, D55, D66, D67, D68, D72 };
        for (int s = 0; s < n; ++s) {
            double x = ip(0, s), reflect = ip(1, s), n1 = ip(2, s), n2 = ip(3, s), n3 = ip(4, s);
            int mode = (int)clip(ip(5, s), 0, 3);
            double dampP = ip(6, s), a1p = ip(7, s), a2p = ip(8, s);
            double damp = smDamp(dampP, 0.99), a1 = smA1(a1p, 0.99), a2 = smA2(a2p, 0.99);
            double nl = 1.0 - 0.085 * std::pow((std::fabs(a1p) + std::fabs(a2p)) * 0.5, 1.25);
            double g = reflect * nl;
            double r[NDEL];
            const double t1n = n1, t2n = n2, t3n = n3;
            r[D21] = d[D21].read(t1n); r[D22] = d[D22].read(t1n); r[D27] = d[D27].read(t1n);
            r[D32] = d[D32].read(t1n); r[D36] = d[D36].read(t1n); r[D40] = d[D40].read(t1n);
            r[D33] = d[D33].read(t2n); r[D48] = d[D48].read(t2n); r[D66] = d[D66].read(t2n);
            r[D67] = d[D67].read(t2n); r[D68] = d[D68].read(t2n); r[D72] = d[D72].read(t2n);
            r[D41] = d[D41].read(t3n); r[D46] = d[D46].read(t3n); r[D47] = d[D47].read(t3n);
            r[D53] = d[D53].read(t3n); r[D54] = d[D54].read(t3n); r[D55] = d[D55].read(t3n);
            double j20i[6] = {r[D21], r[D22], r[D27], r[D32], r[D40], r[D36]}, j20[6];
            double j25i[6] = {r[D33], r[D68], r[D67], r[D66], r[D72], r[D48]}, j25[6];
            double j26i[6] = {r[D46], r[D41], r[D47], r[D55], r[D54], r[D53]}, j26[6];
            junction(j20i, j20); junction(j25i, j25); junction(j26i, j26);
            double w[NDEL];
            w[D21] = g * reflector(0, j20[0], mode, damp, a1, a2);
            w[D22] = g * reflector(1, j20[1], mode, damp, a1, a2);
            w[D27] = g * reflector(2, j20[2], mode, damp, a1, a2);
            w[D36] = g * reflector(3, j20[5], mode, damp, a1, a2);
            w[D33] = j20[3];
            w[D41] = j20[4] + dcIn(x);
            w[D32] = j25[0];
            w[D68] = g * reflector(4, j25[1], mode, damp, a1, a2);
            w[D67] = g * reflector(5, j25[2], mode, damp, a1, a2);
            w[D66] = g * reflector(6, j25[3], mode, damp, a1, a2);
            w[D72] = g * reflector(7, j25[4], mode, damp, a1, a2);
            w[D47] = j25[5];
            w[D46] = g * reflector(8, j26[0], mode, damp, a1, a2);
            w[D40] = j26[1];
            w[D48] = j26[2];
            w[D55] = g * reflector(9, j26[3], mode, damp, a1, a2);
            w[D54] = g * reflector(10, j26[4], mode, damp, a1, a2);
            w[D53] = g * reflector(11, j26[5], mode, damp, a1, a2);
            bool bad = false;
            for (int i = 0; i < NDEL; ++i) if (!std::isfinite(w[i])) bad = true;
            for (int i = 0; i < NDEL; ++i) d[i].write(bad ? 0.0 : w[i]);
            out(0)[s] = (float)dcO1(r[D33]);
            out(1)[s] = (float)dcO2(r[D48]);
        }
    }
};

// -----------------------------------------------------------------------------
// DKResonBank.ar(in, bufnum, numResonators, qScale) - bank of reson~ filters
// buffer: one frame per value, triplets of (freq, gain, q). even resonators left, odd right.
// -----------------------------------------------------------------------------
struct DKResonBank : public DKUnit {
    enum { MAXR = 2048 };
    double* st = nullptr;  // x1, x2, y1, y2 per resonator
    DKResonBank() {
        st = (double*)RTAlloc(mWorld, sizeof(double) * MAXR * 4);
        if (!st) { mCalcFunc = DK_ClearCalc; zeroOutputs(); return; }
        std::memset(st, 0, sizeof(double) * MAXR * 4);
        set_calc_function<DKResonBank, &DKResonBank::next>();
        zeroOutputs();
    }
    ~DKResonBank() { if (st) RTFree(mWorld, st); }
    void next(int n) {
        int numR = std::min((int)in0(2), (int)MAXR);
        double qScale = in0(3);
        uint32 bufnum = (uint32)std::max(0.f, in0(1));
        World* world = mWorld;
        if (bufnum >= world->mNumSndBufs) bufnum = 0;
        SndBuf* buf = world->mSndBufs + bufnum;
        LOCK_SNDBUF_SHARED(buf);
        const float* bufData = buf->data;
        uint32 bufFrames = buf->frames, bufChannels = buf->channels;
        float* L = out(0); float* R = out(1);
        for (int s = 0; s < n; ++s) { L[s] = 0; R[s] = 0; }
        if (!bufData) return;
        int total = (int)(bufFrames * bufChannels);
        numR = std::min(numR, total / 3);
        double sr = sampleRate();
        const float* x = in(0);
        for (int k = 0; k < numR; ++k) {
            double f = bufData[k * 3], g = bufData[k * 3 + 1], q = std::max(0.01, bufData[k * 3 + 2] * qScale);
            double* z = st + k * 4;
            if (f <= 0 || f >= sr * 0.49 || g == 0) { z[0] = z[1] = z[2] = z[3] = 0; continue; }
            double bw = f / q;
            double r = std::exp(-kPi * bw / sr);
            double c1 = 2 * r * std::cos(kTwoPi * f / sr), c2 = -r * r;
            double x1 = z[0], x2 = z[1], y1 = z[2], y2 = z[3];
            float* o = (k & 1) ? R : L;
            for (int s = 0; s < n; ++s) {
                double xi = isAudioRateIn(0) ? x[s] : x[0];
                double y = g * (1 - r) * (xi - r * x2) + c1 * y1 + c2 * y2;
                x2 = x1; x1 = xi; y2 = y1; y1 = y;
                o[s] += (float)y;
            }
            if (!std::isfinite(y1)) { x1 = x2 = y1 = y2 = 0; }
            z[0] = x1; z[1] = x2; z[2] = y1; z[3] = y2;
        }
    }
};

#include "DKConvolve.hpp"

PluginLoad(DataKnotUGens) {
    ft = inTable;
    registerUnit<DKRampSmooth>(ft, "DKRampSmooth");
    registerUnit<DKTwist>(ft, "DKTwist");
    registerUnit<DKFourses>(ft, "DKFoursesCore");
    registerUnit<DKRungler>(ft, "DKRunglerCore");
    registerUnit<DKMangrove>(ft, "DKMangroveCore");
    registerUnit<DKQuantussy>(ft, "DKQuantussyCore");
    registerUnit<DKJustFriendsVoice>(ft, "DKJustFriendsVoice");
    registerUnit<DKLPG>(ft, "DKLPGCore");
    registerUnit<DKKarplusString>(ft, "DKKarplusString");
    registerUnit<DKPluck>(ft, "DKPluck");
    registerUnit<DKShakerCore>(ft, "DKShakerCore");
    registerUnit<DKSnareCore>(ft, "DKSnareCore");
    registerUnit<DKUltrasound>(ft, "DKUltrasoundCore");
    registerUnit<DKImpulse>(ft, "DKImpulse");
    registerUnit<DKSVF>(ft, "DKSVF");
    registerUnit<DKSquine>(ft, "DKSquine");
    registerUnit<DKWaveguideSnare>(ft, "DKWaveguideSnareCore");
    registerUnit<DKWaveguideMesh>(ft, "DKWaveguideMeshCore");
    registerUnit<DKResonBank>(ft, "DKResonBank", true);
    registerUnit<DKConvolve>(ft, "DKConvolve", true);
}
