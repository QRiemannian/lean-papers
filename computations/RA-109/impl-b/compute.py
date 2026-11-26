#!/usr/bin/env python3
"""RA-109, implementation B: Table 11.1 and the pure/mixed paragraph of §11.1.

Method 2 as the brief names it: at q = 4 and q = 6 the CLOSED FORMS of Theorem 8.2 and §8.4
(the realized sets themselves, counted exactly in the Minkowski box); at q = 5 the No. 1 pair's
second implementation (g5lib.py + g5enum.py, copied unmodified) enumerating the 349,524 words.

The printed claim (B1-PUB.md l. 3489-3535): see README.md for the exact quotation. Exact
arithmetic for every count and every box membership; floats only in the least-squares exponent
fits (declared) and in printed ratios.
"""
import math
import os
import sys
import time
from bisect import bisect_right

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from g5lib import (RING, S_MAT, T_MAT, T_INV, I2, mmul, mtr, mdet, sign_phi, absphi, cmp_phi,
                   fmt_phi, word_matrix, PHI_F)
from g5enum import enumerate_traces, dec

T0 = time.time()
results = []
GRID = [25, 50, 100, 200, 400, 800]


def rec(label, printed, computed, verdict):
    results.append((label, printed, computed, verdict))
    print(f"  [{verdict}] {label}\n      printed:  {printed}\n      computed: {computed}")


def fit(pts):
    xs = [math.log(a) for a, b in pts]
    ys = [math.log(b) for a, b in pts]
    m = len(xs)
    mx = sum(xs) / m
    my = sum(ys) / m
    return sum((a - mx) * (b - my) for a, b in zip(xs, ys)) / sum((a - mx) ** 2 for a in xs)


print("RA-109 implementation B  (closed forms at q = 4, 6; the pair's second implementation at q = 5;")
print("  section E, added on the addendum: the q = 4, 6 census by integer matrices in the Fricke floors)")
print("python", sys.version.split()[0])
print()

# =============== A. the populations: geometric sums ===============
print("== A. the enumerated populations (l. 3509-3511) ==")
for q, K, pr in ((4, 11, 265719), (5, 9, 349524), (6, 8, 488280)):
    n = q - 1
    s = (n ** (K + 1) - n) // (n - 1)
    assert s == sum(n ** k for k in range(1, K + 1))
    rec(f"words at q = {q}, syllable depth {K}: sum_(k=1..{K}) {n}^k", f"{pr:,}", f"{s}",
        "REPRODUCES" if s == pr else "DIFFERS")
print()

# =============== B. q = 5, the second implementation ===============
print("== B. q = 5: the 349,524 words, the second implementation ==")
t1 = time.time()
D, _, _, st = enumerate_traces(5, 9)
assert st["nodes"] == 349524
W5 = sorted(dec(k) for k in D)                    # signed literal traces of the words
print(f"  enumerated: {st['nodes']} words, {len(W5)} distinct literal traces (sign-distinguished), {time.time() - t1:.1f} s")
assert all(sign_phi((absphi(t)[0] - 2, absphi(t)[1])) >= 0 for t in W5)    # no |t| < 2: no rotation trace arises
ROT = [(0, 0), (0, 1), (-1, 1), (1, -1), (0, -1)]


def conj5(t):
    return (t[0] + t[1], -t[1])


# exact box with X = (X0 + X1 phi)/m:  m|z| <= X and m|z^sigma| <= X  (first-embedding values)
def in_box5(z, Xe, m):
    x, y = z
    X0, X1 = Xe
    return (sign_phi((X0 - m * x, X1 - m * y)) >= 0 and sign_phi((X0 + m * x, X1 + m * y)) >= 0 and
            sign_phi((X0 - m * (x + y), X1 + m * y)) >= 0 and sign_phi((X0 + m * (x + y), X1 - m * y)) >= 0)


def ring_count5(Xe, m):
    """# z in Z[phi] in the box (all signs, 0 once), exact, row by row in y with exact ends."""
    Xf = (Xe[0] + Xe[1] * PHI_F) / m
    ymax = int(2 * Xf / math.sqrt(5)) + 2
    tot = 0

    def ok_hi1(x, y):  # m(x + y phi) <= X
        return sign_phi((Xe[0] - m * x, Xe[1] - m * y)) >= 0

    def ok_hi2(x, y):  # m(x + y - y phi) <= X
        return sign_phi((Xe[0] - m * (x + y), Xe[1] + m * y)) >= 0

    def ok_lo1(x, y):  # -X <= m(x + y phi)
        return sign_phi((Xe[0] + m * x, Xe[1] + m * y)) >= 0

    def ok_lo2(x, y):
        return sign_phi((Xe[0] + m * (x + y), Xe[1] - m * y)) >= 0

    def last_true(pred, est, y):       # pred monotone decreasing in x
        x = est
        while pred(x + 1, y):
            x += 1
        while not pred(x, y):
            x -= 1
        return x

    def first_true(pred, est, y):      # pred monotone increasing in x
        x = est
        while pred(x - 1, y):
            x -= 1
        while not pred(x, y):
            x += 1
        return x

    for y in range(-ymax, ymax + 1):
        h1 = last_true(ok_hi1, math.floor(Xf - y * PHI_F), y)
        h2 = last_true(ok_hi2, math.floor(Xf - y + y * PHI_F), y)
        l1 = first_true(ok_lo1, math.ceil(-Xf - y * PHI_F), y)
        l2 = first_true(ok_lo2, math.ceil(-Xf - y + y * PHI_F), y)
        lo, hi = max(l1, l2), min(h1, h2)
        if hi >= lo:
            assert in_box5((lo, y), Xe, m) and in_box5((hi, y), Xe, m)
            tot += hi - lo + 1
    for y in (ymax + 1, -ymax - 1):                 # outer rows empty: |y| sqrt5 <= 2X
        assert 5 * y * y * m * m > 4 * Xf * Xf * 1.0000001
    return tot


# internal cross-check of ring_count5: brute force at small integer X
for X in (3, 7, 12, 25):
    bf = sum(1 for y in range(-3 * X, 3 * X + 1) for x in range(-4 * X, 4 * X + 1) if in_box5((x, y), (X, 0), 1))
    assert bf == ring_count5((X, 0), 1), X
print("  cross-check: exact row-count of Z[phi] in the box == brute force at X = 3, 7, 12, 25: PASS")
for X in (400, 800):                                 # and against the lattice-area estimate 4 X^2 / sqrt5 (covolume sqrt5)
    assert abs(ring_count5((X, 0), 1) / (4 * X * X / math.sqrt(5)) - 1) < 1e-3
print("  cross-check: ring count / (4 X^2 / sqrt5) within 1e-3 of 1 at X = 400, 800: PASS")


# radius r(t) = least integer X with t in the box
def int_radius(t):
    X = max(0, math.floor(max(abs(t[0] + t[1] * PHI_F), abs(t[0] + t[1] - t[1] * PHI_F))) - 1)
    while not in_box5(t, (X, 0), 1):
        X += 1
    return X


def counts(vals):
    r = sorted(int_radius(t) for t in vals)
    return lambda X: bisect_right(r, X)


N_s = counts(W5)
N_sr = counts(W5 + ROT)
up = sorted({absphi(t) for t in W5})
N_u = counts(up)
for X in GRID:                                     # spot check the radius shortcut against the direct box
    assert N_s(X) == sum(1 for t in W5 if in_box5(t, (X, 0), 1))
rows = [(X, N_s(X), N_sr(X), N_u(X), ring_count5((X, 0), 1)) for X in GRID]
print("  X | N signed (no rotation traces arise) | N signed + 5 rotation traces | N up to sign | ring Z[phi] in box (all signs, 0 once)")
for r_ in rows:
    print("   ", r_)
e_s = fit([(X, n) for X, n, *_ in rows])
e_sr = fit([(X, n) for X, _, n, *_ in rows])
e_u = fit([(X, n) for X, _, _, n, _ in rows])
e_R = fit([(X, R) for X, *_, R in rows])
fine = sorted({int(round(25 * 2 ** (j / 4))) for j in range(0, 21)} | set(GRID))
e_fine = fit([(X, N_s(X)) for X in fine])
print(f"  fitted exponents, six-point grid 25..800: signed {e_s:.4f} · signed + rotation {e_sr:.4f} · up to sign {e_u:.4f} · "
      f"the ring itself {e_R:.4f};  signed on the fine grid X = round(25*2^(j/4)), 21 points: {e_fine:.4f}")
rec("q = 5 fitted exponent in the ring (pinned: the words' own literal traces, sign-distinguished; six points X = 25..800 doubling)",
    "1.117", f"{e_s:.4f} -> {e_s:.3f}  (other conventions: +rotation {e_sr:.3f}, up to sign {e_u:.3f}; fine grid {e_fine:.3f})",
    "REPRODUCES" if f"{e_s:.3f}" == "1.117" else "DIFFERS")

# density in the hull (= the ring at q = 5)
print("  density in the hull Z[phi], as printed: 'counted in the Minkowski box ... for 25 <= X <= 800'")
t2 = time.time()
Xs = list(range(25, 802))
Rint = {X: ring_count5((X, 0), 1) for X in Xs}
dens = {X: N_s(X) / Rint[X] for X in Xs if X <= 800}
lower = min(min(N_s(n) / Rint[n + 1] for n in range(25, 800)), dens[800])     # inf over real X in [25, 800]
upper = max(N_s(n + 1) / Rint[n] for n in range(25, 800))                     # sup over real X in [25, 800]
print(f"    over every integer X in 25..800: density from {dens[25]:.5f} (X = 25) to {dens[800]:.5f} (X = 800); "
      f"min {min(dens.values()):.5f}, max {max(dens.values()):.5f}  ({time.time() - t2:.1f} s)")
print(f"    over every REAL X in [25, 800] (bounds N(n)/R(n+1), N(n+1)/R(n)): density lies in [{lower:.5f}, {upper:.5f}]")
print(f"    (denominator up to sign instead: doubles every figure; min {2 * lower:.5f})")
# CC-A1's recovered box X = rho/8
rho = None
for t in W5:
    for u in (absphi(t), absphi(conj5(t))):
        if rho is None or cmp_phi(u, rho) > 0:
            rho = u
Nrho = sum(1 for t in W5 if in_box5(t, rho, 8))
Rrho = ring_count5(rho, 8)
Xrho = (rho[0] + rho[1] * PHI_F) / 8
print(f"    at CC-A1's recovered box X = rho/8: rho = {fmt_phi(rho)} = {rho[0] + rho[1] * PHI_F:.4f} (largest |t| or |t^sigma|), "
      f"X = {Xrho:.2f}; N = {Nrho}, ring = {Rrho}, density = {Nrho / Rrho:.6f}, saturation {Nrho / len(W5):.3f}")
rec("q = 5 density in the hull, over the printed box range 25 <= X <= 800",
    "0.0005", f"{lower:.5f} ... {upper:.5f} over the whole range (no X in it gives a value rounding to 0.0005); "
    f"at X = rho/8 = {Xrho:.2f} (outside the printed range): {Nrho}/{Rrho} = {Nrho / Rrho:.6f} -> {Nrho / Rrho:.4f}",
    "REPRODUCES" if 0.00045 <= lower and upper < 0.00055 else "DIFFERS")
print()

# =============== C. q = 4, 6: the closed forms ===============
print("== C. q = 4, 6: the closed forms of Theorem 8.2 (8.10) and §8.4, counted exactly ==")
print("  Theta(G(4)) = 2Z u sqrt2 Z ; Theta(G(6)) = {t in Z : 3 does not divide t} u sqrt3 Z ; both signs ('up to sign' in the")
print("  statements, every value of the right-hand side realized), 0 once; t^sigma = +-t on both lines, so the box is |t| <= X.")


def in_theta(q, z):
    x, y = z
    if q == 4:
        return (y == 0 and x % 2 == 0) or x == 0
    return (y == 0 and x % 3 != 0) or x == 0


def N_cf(q, X):
    d = {4: 2, 6: 3}[q]
    m = math.isqrt(X * X // d)                        # #{y >= 1 : d y^2 <= X^2}
    if q == 4:
        return (2 * (X // 2) + 1) + 2 * m
    return (2 * X + 1) - (2 * (X // 3) + 1) + (2 * m + 1)


def H(q, X):                                          # hull Z u sqrt(d) Z in the box, 0 once
    d = {4: 2, 6: 3}[q]
    return (2 * X + 1) + 2 * math.isqrt(X * X // d)


def in_box_d(z, X, d):                                # |x + y sqrt d| <= X and |x - y sqrt d| <= X, exact
    x, y = z
    if y == 0:
        return abs(x) <= X
    if x == 0:
        return d * y * y <= X * X
    raise ValueError


for q in (4, 6):                                      # cross-check: closed counts == brute force
    d = {4: 2, 6: 3}[q]
    for X in range(1, 61):
        pts = [(x, 0) for x in range(-X - 1, X + 2)] + [(0, y) for y in range(-X - 1, X + 2) if y != 0]
        assert sum(1 for z in pts if in_theta(q, z) and in_box_d(z, X, d)) == N_cf(q, X)
        assert sum(1 for z in pts if in_box_d(z, X, d)) == H(q, X)
print("  cross-check: closed-form counts == brute-force membership counts, X = 1..60, both q: PASS")

# cross-check: the witnesses of the closed forms (realization half, encoded) for every value with |t| <= 25
for q in (4, 6):
    d = {4: 2, 6: 3}[q]
    c = (d, 0)
    for z in [(x, 0) for x in range(-25, 26)] + [(0, y) for y in range(-25, 26)]:
        if not in_theta(q, z):
            continue
        x, y = z
        if q == 4 and y == 0:                         # (8.13): [[1, k s2], [s2, 2k+1]] trace 2k+2; sign by -M
            k = (abs(x) - 2) // 2
            Mw = (1, 0, 0, k, 0, 1, 2 * k + 1, 0) if abs(x) >= 2 else (1, 0, 0, 1, 0, -1, -1, 0)
            if x < 0:
                Mw = tuple(-v for v in Mw)
        elif q == 6 and y == 0 and x != 0:            # Type I lift [[a, s3], [c s3, t - a]], a(t-a) - 3c = 1
            a = next(a for a in range(3) if (a * (x - a) - 1) % 3 == 0)
            cc = (a * (x - a) - 1) // 3
            Mw = (a, 0, 0, 1, 0, cc, x - a, 0)
        else:                                         # (8.14) / §8.4: [[0, 1], [-1, m sqrt d]] trace m sqrt d
            Mw = (0, 0, 1, 0, -1, 0, 0, y)
        assert mdet(Mw, c) == (1, 0) and mtr(Mw) == z, (q, z)
print("  cross-check: a det-1 Type-shaped witness of exactly that trace exists for every closed-form value |t| <= 25, both q: PASS")

# cross-check: containment on a PSL ball of each group (word length <= 12 in S, T, T^-1)
for q in (4, 6):
    d = {4: 2, 6: 3}[q]
    c = (d, 0)
    seen = {min(I2, tuple(-v for v in I2))}
    front = [I2]
    for L in range(12):
        nf = []
        for M in front:
            for g in (S_MAT, T_MAT(), T_INV()):
                N = mmul(M, g, c)
                k = min(N, tuple(-v for v in N))
                if k not in seen:
                    seen.add(k)
                    nf.append(N)
        front = nf
    trs = {mtr(M) for M in seen}
    mixed = [z for z in trs if z[0] != 0 and z[1] != 0]
    outside = [z for z in trs if not in_theta(q, z)]
    assert not mixed and not outside
    print(f"  cross-check: G({q}) ball of {len(seen)} PSL elements (word length <= 12): {len(trs)} traces, "
          f"none mixed, none outside the closed form: PASS")

for q, pe, pd in ((4, "1.014", "0.31"), (6, "1.023", "0.35")):
    rows_cf = [(X, N_cf(q, X), H(q, X)) for X in GRID]
    e_cf = fit([(X, n) for X, n, _ in rows_cf])
    lim = 1 / math.sqrt(2) if q == 4 else (3 + math.sqrt(3)) / 6
    print(f"  q = {q}: X, N_closed, hull: {rows_cf}")
    print(f"     closed-form exponent on the six points {e_cf:.4f}; density in the hull at the six points "
          f"{[round(n / h, 4) for X, n, h in rows_cf]}; at X = 10^6: {N_cf(q, 10 ** 6) / H(q, 10 ** 6):.6f}; limit {lim:.6f}")
    print(f"     (the q = {q} cells of Table 11.1 are figures of the enumeration: decided in section E below)")
lim4 = N_cf(4, 10 ** 6) / H(4, 10 ** 6)
lim6 = N_cf(6, 10 ** 6) / H(6, 10 ** 6)
lin = all(abs(N_cf(q, 2 * X) / N_cf(q, X) - 2) < 0.01 for q in (4, 6) for X in (10 ** 4, 10 ** 5))
rec("q = 4, 6: count in the box grows linearly in X and the density in the hull tends to a positive constant",
    "linear; positive constant", f"N(2X)/N(X) -> 2: {lin}; density at X = 10^6: {lim4:.6f} (1/sqrt2 = {1 / math.sqrt(2):.6f}), "
    f"{lim6:.6f} ((3+sqrt3)/6 = {(3 + math.sqrt(3)) / 6:.6f})",
    "REPRODUCES" if lin and abs(lim4 - 1 / math.sqrt(2)) < 1e-5 and abs(lim6 - (3 + math.sqrt(3)) / 6) < 1e-5 else "DIFFERS")
print("     (the printed q = 4, 6 cells 0.31 and 0.35 lie below these constants, as 'the enumerated figures in those")
print("      two rows measure the truncation' says)")
print()

# =============== D. pure and mixed traces ===============
print("== D. pure and mixed traces (l. 3497-3505) ==")
rec("G(4): every realized trace a rational integer or an integer multiple of sqrt2, never mixed", "never mixed",
    "the closed form (8.10) has no mixed element; ball control above: none mixed", "REPRODUCES")
rec("G(6): no mixed traces", "none", "the closed form of §8.4 has no mixed element; ball control above: none mixed", "REPRODUCES")
t14 = mtr(word_matrix((1, 4), 5))
t23 = mtr(word_matrix((2, 3), 5))
ok = absphi(t14) == (3, 1) and absphi(t23) == (4, 3)
rec("G(5): mixed traces 3 + phi and 4 + 3 phi occur (classes SU^1SU^4, SU^2SU^3 of Prop 7.10)", "3+phi, 4+3phi occur",
    f"tr(1,4) = {fmt_phi(t14)}, tr(2,3) = {fmt_phi(t23)} (exact; both in the q = 5 enumeration: "
    f"{t14 in set(W5) and t23 in set(W5)})", "REPRODUCES" if ok and t14 in set(W5) and t23 in set(W5) else "DIFFERS")

# =============== E. q = 4, 6: the census in the Fricke floors (addendum, 2026-11-23) ===============
print()
print("== E. q = 4, 6: the census by the Fricke-floor method (ADDENDUM-c3b-table-11-1.md) ==")
print("  the words W = R^a1 S ... R^ak S of G(q) carried by diag(1, sqrt p) into Gamma_0(p)^+ (p = 2, 3) and multiplied as")
print("  integer matrices; helpers mul / reduce / check_type / trace_key reused unmodified from side b's RA-044 program")
import contextlib
import importlib.util
import io

_spec = importlib.util.spec_from_file_location("fricke_ra044", os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                                                           "fricke_ra044.py"))
FR = importlib.util.module_from_spec(_spec)
_buf = io.StringIO()
with contextlib.redirect_stdout(_buf):
    _spec.loader.exec_module(FR)                   # runs the copy's own census (RA-044's claim) silently
_last = [l for l in _buf.getvalue().splitlines() if l.startswith("RA-044 impl-b:")]
assert _last and "4 reproduce" in _last[0]
print(f"  the reused copy, re-run in this folder, prints its own summary: '{_last[0]}'")


def fricke_census(q, p, K):
    S = ((0, -1, p, 0), 1)
    T = ((1, 1, 0, 1), 0)
    R = FR.reduce(FR.mul(T, S), p)
    Rp = [((1, 0, 0, 1), 0)]
    for a in range(1, q):
        Rp.append(FR.reduce(FR.mul(Rp[-1], R), p))
    assert FR.reduce(FR.mul(Rp[-1], R), p) == ((-1, 0, 0, -1), 0)        # R^q = -I
    blocks = [FR.reduce(FR.mul(Rp[a], S), p) for a in range(1, q)]
    rot = {FR.trace_key(S, p)} | {FR.trace_key(Rp[a], p) for a in range(1, q)}
    keys = set()
    nwords = 0
    stack = [(((1, 0, 0, 1), 0), 0)]
    while stack:
        Xm, k = stack.pop()
        if k:
            nwords += 1
            assert FR.check_type(Xm, p)
            keys.add(FR.trace_key(Xm, p))
        if k < K:
            for B in blocks:
                stack.append((FR.reduce(FR.mul(Xm, B), p), k + 1))
    return nwords, keys, rot


def sq(key, p):                                   # the square of the real value: v^2 or p v^2 (exact integer)
    return key[1] ** 2 if key[0] == 'Z' else p * key[1] ** 2


def Ncnt(keys, p, X2n, X2d=1):                    # # keys with |t| <= X, X^2 = X2n / X2d   (|t^sigma| = |t| here)
    return sum(1 for k in keys if sq(k, p) * X2d <= X2n)


def Hcnt(p, X2n, X2d=1):                          # hull Z u sqrt(p) Z in the box, 0 once
    return 2 * math.isqrt(X2n // X2d) + 1 + 2 * math.isqrt(X2n // (X2d * p))


RING[6] = (3, 0)                                  # runtime only, for the second path at q = 6
CENS = {}
for q, p, K in ((4, 2, 11), (6, 3, 8)):
    t3 = time.time()
    nw, keys, rot = fricke_census(q, p, K)
    assert nw == sum((q - 1) ** k for k in range(1, K + 1))
    # second path: the reused Z[sqrt p] enumerator on the original Hecke matrices
    Dq, _, _, _ = enumerate_traces(q, K)
    lit = {dec(k) for k in Dq}
    as_pairs = {(k[1], 0) if k[0] == 'Z' else (0, k[1]) for k in keys}
    assert as_pairs == lit, "Fricke-floor census != literal Z[sqrt p] census"
    assert all(in_theta(q, z) for z in as_pairs)
    words_only = keys - rot
    CENS[q] = (p, K, keys, rot, words_only)
    print(f"  q = {q}: {nw} words (integer matrices, Type model asserted per word), {len(keys)} distinct signed traces; "
          f"equal to the literal Z[sqrt{p}] census of g5enum (second path): PASS; all inside the closed form: PASS "
          f"({time.time() - t3:.1f} s)")
    print(f"     rotation trace values {sorted(rot)}; of them realized by words: {sorted(rot & keys)}; "
          f"words' traces with rotation values left out: {len(words_only)}")

FACT = {}
for q, pe, pd in ((4, "1.014", "0.31"), (6, "1.023", "0.35")):
    p, K, keys, rot, wo = CENS[q]
    conv = {"signed, rotation values left out": wo,
            "signed, all word traces": keys,
            "signed, words + rotation traces": keys | rot,
            "up to sign, rotation values left out": {(k[0], abs(k[1])) for k in wo}}
    print(f"  q = {q}, depth {K}: N(X) on the six points, per convention, and the fitted exponent")
    ex = {}
    for lab, ks in conv.items():
        ns = [Ncnt(ks, p, X * X) for X in GRID]
        ex[lab] = fit(list(zip(GRID, ns)))
        print(f"     {lab:<38} {len(ks):>5} values  N = {ns}  e = {ex[lab]:.4f}")
    prim = "signed, rotation values left out"
    reach = [lab for lab, e in ex.items() if f"{e:.3f}" == pe]
    rec(f"q = {q} fitted exponent in the ring (census, depth {K}; the box range 25..800 is the page's, so readings (i) and "
        f"(ii) coincide for this cell)", pe,
        f"{ex[prim]:.4f} -> {ex[prim]:.3f} ({prim}, CC-A1's convention); conventions reaching the print: {reach}",
        "REPRODUCES" if f"{ex[prim]:.3f}" == pe else "DIFFERS")
    # density, reading (i): the page's box range 25 <= X <= 800
    N_ = {X: Ncnt(wo, p, X * X) for X in range(25, 802)}
    H_ = {X: Hcnt(p, X * X) for X in range(25, 802)}
    lo_i = min(min(N_[n] / H_[n + 1] for n in range(25, 800)), N_[800] / H_[800])
    hi_i = max(N_[n + 1] / H_[n] for n in range(25, 800))
    # reading (ii): X = rho/8, rho = the largest |t| (= |t^sigma|) over the enumerated traces
    rho = max(wo, key=lambda k: sq(k, p))
    r2 = sq(rho, p)
    Nr, Hr = Ncnt(wo, p, r2, 64), Hcnt(p, r2, 64)
    Xr = math.sqrt(r2) / 8
    pv = float(pd)
    lo_r, hi_r = pv - 0.005, pv + 0.005
    ok_i = lo_r <= lo_i and hi_i < hi_r
    print(f"     density, reading (i), every real X in [25, 800]: [{lo_i:.4f}, {hi_i:.4f}] (X = 25: {N_[25] / H_[25]:.4f}, "
          f"X = 800: {N_[800] / H_[800]:.4f}); up-to-sign denominator doubles these")
    print(f"     density, reading (ii), X = rho/8: rho = {('' if rho[0] == 'Z' else '')}{abs(rho[1])}{'' if rho[0] == 'Z' else '*sqrt' + str(p)}"
          f" = {math.sqrt(r2):.4f}, X = {Xr:.2f}: N = {Nr}, hull = {Hr}, density = {Nr / Hr:.6f}, saturation {Nr / len(wo):.3f}")
    other = {lab: Ncnt(ks, p, r2, 64) / Hcnt(p, r2, 64) for lab, ks in conv.items()}
    reach_d = [lab for lab, v in other.items() if f"{v:.2f}" == pd]
    print(f"     reading (ii) under the other conventions: { {k: round(v, 4) for k, v in other.items()} }; reaching the print: {reach_d}")
    rec(f"q = {q} density in the hull: (i) over the printed range 25 <= X <= 800 · (ii) at CC-A1's X = rho/8", pd,
        f"(i) {lo_i:.4f} ... {hi_i:.4f} (no X in the range gives {pd}) · (ii) {Nr}/{Hr} = {Nr / Hr:.6f} -> {Nr / Hr:.2f}",
        "REPRODUCES" if ok_i else "DIFFERS")
    FACT[q] = (Nr / Hr, {X: N_[X] / H_[X] for X in range(25, 801)})

# the factor 'about 700' (l. 3526-3527): q = 4, 6 density over the q = 5 density
d5ii = Nrho / Rrho
f4ii, f6ii = FACT[4][0] / d5ii, FACT[6][0] / d5ii
com = {X: (FACT[4][1][X] / dens[X], FACT[6][1][X] / dens[X]) for X in range(25, 801)}
f_lo = min(min(a, b) for a, b in com.values())
f_hi = max(max(a, b) for a, b in com.values())
print(f"  the factor, reading (i), common integer box X in 25..800: q4/q5 from {com[25][0]:.1f} to {com[800][0]:.1f}, "
      f"q6/q5 from {com[25][1]:.1f} to {com[800][1]:.1f} (overall {f_lo:.1f} ... {f_hi:.1f})")
print(f"  the factor, reading (ii), each row at its own X = rho/8: q4/q5 = {f4ii:.1f}, q6/q5 = {f6ii:.1f}")
print("  rule for 'about 700': the factor rounds to 700 at the hundreds (650 <= f < 750)")
ok700 = all(650 <= f < 750 for f in (f4ii, f6ii))
rec("'G(5) occupies a proportion smaller by a factor of about 700' (both G(4) and G(6))", "about 700",
    f"(i) {f_lo:.0f} ... {f_hi:.0f} at common boxes in the printed range · (ii) {f4ii:.1f} (q = 4) and {f6ii:.1f} (q = 6) "
    f"at the rows' own boxes — {'both round' if ok700 else 'only q = 6 rounds' if 650 <= f6ii < 750 else 'neither rounds'} to 700",
    "REPRODUCES" if ok700 else "DIFFERS")
print()
n_ = len(results)
r_ = sum(1 for x in results if x[3] == "REPRODUCES")
d_ = sum(1 for x in results if x[3] == "DIFFERS")
u_ = sum(1 for x in results if x[3].startswith("NOT DETERMINED"))
print()
print(f"RA-109 impl-b: {n_} values · {r_} reproduce · {d_} differ · {u_} undetermined")
print(f"runtime (in-program): {time.time() - T0:.1f} s")
