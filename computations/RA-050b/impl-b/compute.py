#!/usr/bin/env python3
"""RA-050b, implementation B (the No. 1 pair's second implementation, reused).

The printed claims (B1-PUB.md l. 1625-1637, Cor 5.6 Verification and Remark 5.7):
  * 6,141 distinct realized trace values to syllable count k <= 9, sign-distinguished,
    with the five rotation traces 0, +-phi, +-phi^-1; neither sqrt5 nor 3 occurs;
    2 + phi = 3.618033988750... does not occur and lies above 2 phi;
  * a ball of 34,942 elements of G(5), "syllable length <= 14 in {S, T, T^-1}",
    408 distinct traces, no element of trace sqrt5;
  * Remark 5.7: realized integer traces {0, +-2} over all cyclically reduced words of
    syllable length <= 12, 22,369,620 words visited, 182,474 distinct traces.

Instrument: g5lib.py + g5enum.py copied UNMODIFIED from
Claude-Papers/No1-G5/phase-0/impl-b/ (sha256 in README). Exact Z[phi] pair arithmetic
throughout; floats only in one declared cross-check. No randomness, no input, no network.
"""
import os
import sys
import time
from decimal import Decimal, getcontext

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from g5lib import (RING, S_MAT, T_MAT, T_INV, I2, mmul, mtr, mdet, mpow, syllables,
                   sign_phi, absphi, fmt_phi, word_matrix, PHI_F)
from g5enum import enumerate_traces, dec

T0 = time.time()
getcontext().prec = 40
PHI_D = (1 + Decimal(5).sqrt()) / 2
C = RING[5]
results = []          # (label, printed, computed, verdict)


def rec(label, printed, computed, verdict):
    results.append((label, printed, computed, verdict))
    print(f"  [{verdict}] {label}\n      printed:  {printed}\n      computed: {computed}")


def dval(t):
    return Decimal(t[0]) + Decimal(t[1]) * PHI_D


print("RA-050b implementation B  (exact Z[phi] arithmetic; instrument = No1-G5 phase-0 impl-b)")
print("python", sys.version.split()[0])
print()

# ---------------- the census, k <= 12, one pass ----------------
t1 = time.time()
D, cnt, cands, st = enumerate_traces(5, 12)
print(f"census k <= 12: {st['nodes']} sequences, det == 1 asserted at every node, {time.time() - t1:.1f} s")
V = {dec(k): v for k, v in D.items()}          # value -> packed bits (bits 0..11 = k-mask)

syl, R = syllables(5)
assert mpow(R, 5, C) == tuple(-x if i in (0, 6) else x for i, x in enumerate(I2))  # R^5 = -I
ROT = {mtr(S_MAT)} | {mtr(mpow(R, a, C)) for a in range(1, 5)}
print("rotation traces (exact, of S and R^a, a=1..4):", sorted(fmt_phi(t) for t in ROT))
assert ROT == {(0, 0), (0, 1), (-1, 1), (1, -1), (0, -1)}
assert not (ROT & set(V)), "a rotation trace is also a word trace"


def upto(K):
    m = (1 << K) - 1
    return {t for t, v in V.items() if v & m}


# internal cross-check A: a second code path (g5lib.word_matrix, generic mmul) over every
# sequence of k <= 6 must give exactly the census's value set at k <= 6
from itertools import product
xs = set()
nseq = 0
for k in range(1, 7):
    for seq in product(range(1, 5), repeat=k):
        M = word_matrix(seq, 5)
        assert mdet(M, C) == (1, 0)
        xs.add(mtr(M))
        nseq += 1
assert xs == upto(6), "cross-check A failed"
print(f"cross-check A: generic-mmul letter path over {nseq} sequences (k <= 6) == census set at k <= 6: PASS")
print()

# ---------------- Cor 5.6 Verification, k <= 9 ----------------
print("== Cor 5.6 Verification (l. 1625-1628), cumulative syllable count k <= 9 ==")
S9 = upto(9)
S9r = S9 | ROT
rec("distinct realized trace values, k <= 9, sign-distinguished, with the 5 rotation traces",
    "6,141", f"{len(S9r)}  (= {len(S9)} word traces + {len(ROT)} rotation traces)",
    "REPRODUCES" if len(S9r) == 6141 else "DIFFERS")
SQ5 = (-1, 2)              # sqrt5 = 2 phi - 1
THREE = (3, 0)
TWOPHI1 = (2, 1)           # 2 + phi
neg = lambda t: (-t[0], -t[1])
for lab, t in (("sqrt5 (= -1 + 2 phi) occurs", SQ5), ("3 occurs", THREE)):
    hit = [fmt_phi(u) for u in (t, neg(t)) if u in S9r]
    rec(lab + " (either sign)", "no", "no" if not hit else f"yes: {hit}",
        "REPRODUCES" if not hit else "DIFFERS")
hit = [fmt_phi(u) for u in (TWOPHI1, neg(TWOPHI1)) if u in S9r]
rec("2 + phi occurs in that sample (either sign)", "no (failed to occur)",
    "no" if not hit else f"yes: {hit}", "REPRODUCES" if not hit else "DIFFERS")
dec_s = format(dval(TWOPHI1), ".20f")
dec_r = format(dval(TWOPHI1), ".12f")       # rule: the printed 12 decimals = the value rounded to 12 decimals
rec("decimal of 2 + phi (rule: rounded to the printed 12 decimals)", "3.618033988750...",
    f"{dec_s}  -> rounded to 12 decimals {dec_r}",
    "REPRODUCES" if dec_r == "3.618033988750" else "DIFFERS")
above = sign_phi((TWOPHI1[0] - 0, TWOPHI1[1] - 2)) > 0       # (2 + phi) - 2 phi = 2 - phi
rec("2 + phi lies above 2 phi (exact sign of 2 - phi)", "above", "above" if above else "not above",
    "REPRODUCES" if above else "DIFFERS")
# declared float cross-check: no k<=9 trace within 1e-9 of +-sqrt5, +-3, +-(2+phi)
fl = [t[0] + t[1] * PHI_F for t in S9r]
for tgt in (5 ** 0.5, 3.0, 2 + PHI_F):
    assert all(abs(abs(f) - tgt) > 1e-9 for f in fl)
print("  cross-check B (floats, declared): no k <= 9 trace within 1e-9 of |sqrt5|, |3|, |2+phi|: PASS")
print()

# ---------------- the ball ----------------
print("== the ball (l. 1629-1631) ==")
print("  reading (pinned from l. 1630 'syllable length <= 14 in {S, T, T^-1}'): the distinct elements of")
print("  PSL(2, Z[phi]) (matrices up to sign) at word length <= 14 in the letters S, T, T^-1,")
print("  grown breadth-first from I; traces counted up to sign (the trace of a PSL element).")


def pkey(M):
    n = tuple(-x for x in M)
    return min(M, n)


gens = (S_MAT, T_MAT(), T_INV())
seen = {pkey(I2)}
frontier = [I2]
sizes = [1]
for L in range(1, 15):
    nf = []
    for M in frontier:
        for g in gens:
            N = mmul(M, g, C)
            k = pkey(N)
            if k not in seen:
                assert mdet(N, C) == (1, 0)
                seen.add(k)
                nf.append(N)
    frontier = nf
    sizes.append(len(seen))
print("  cumulative ball sizes, word length 0..14:", sizes)
ball_tr = {absphi(mtr(M)) for M in seen}
rec("ball size (distinct PSL elements, word length <= 14 in S, T, T^-1)", "34,942", f"{len(seen)}",
    "REPRODUCES" if len(seen) == 34942 else "DIFFERS")
rec("distinct traces in the ball (up to sign)", "408", f"{len(ball_tr)}",
    "REPRODUCES" if len(ball_tr) == 408 else "DIFFERS")
sq = absphi(SQ5) in ball_tr
rec("an element of trace sqrt5 in the ball", "none returned", "none" if not sq else "present",
    "REPRODUCES" if not sq else "DIFFERS")
print()

# ---------------- Remark 5.7, k <= 12 ----------------
print("== Remark 5.7 (l. 1633-1637), cumulative syllable count k <= 12 ==")
S12 = upto(12)
S12r = S12 | ROT
closed = (4 ** 13 - 4) // 3
rec("words visited (all sequences, k = 1..12)", "22,369,620",
    f"{st['nodes']} (closed form sum 4^k = {closed})",
    "REPRODUCES" if st["nodes"] == 22369620 == closed else "DIFFERS")
rec("distinct traces, k <= 12 (sign-distinguished, with the 5 rotation traces, as at l. 1626)",
    "182,474", f"{len(S12r)}  (= {len(S12)} word traces + {len(ROT)} rotation traces)",
    "REPRODUCES" if len(S12r) == 182474 else "DIFFERS")
ints = sorted(t[0] for t in S12r if t[1] == 0)
rec("realized integer traces, k <= 12 (rotation traces included)", "{0, +-2}", "{" + ", ".join(map(str, ints)) + "}",
    "REPRODUCES" if ints == [-2, 0, 2] else "DIFFERS")
wint = sorted(t[0] for t in S12 if t[1] == 0)
print(f"      (word traces alone: {wint}; 0 is the trace of S; every sequence of the census is a cyclically")
print("       reduced word and all rotations of each class are visited, so the census covers every")
print("       conjugacy class of syllable length <= 12)")
print()

n = len(results)
r = sum(1 for x in results if x[3] == "REPRODUCES")
d = sum(1 for x in results if x[3] == "DIFFERS")
u = sum(1 for x in results if x[3].startswith("NOT DETERMINED"))
print(f"RA-050b impl-b: {n} values · {r} reproduce · {d} differ · {u} undetermined")
print(f"runtime (in-program): {time.time() - T0:.1f} s")
