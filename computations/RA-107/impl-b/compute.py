#!/usr/bin/env python3
"""RA-107, implementation B (the No. 1 pair's second implementation, reused).

The printed claim (B1-PUB.md l. 3459-3465, §11.1):
  "at syllable depth 12 the realized non-integer trace nearest to Z is 75023 + 121393 phi =
   271440.9999963..., whose phi-coefficient is F_26 (at depth 10 it is 4179 + 6765 phi =
   15124.999934..., with coefficient F_20), and the near misses generally are the convergents
   of phi [App. A]."

Population: the distinct literal traces (main lift, sign-distinguished) of every sequence of
syllable count k <= K (all 4^k sequences per k, rotations included), as in Remark 5.7.
Distance of x + y phi to Z: exact, as a Z[phi] element delta = t - n, compared exactly.
"""
import os
import sys
import time
from decimal import Decimal, getcontext

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from g5lib import RING, rmul, absphi, fmt_phi, nearest_int_phi, cmp_abs_phi, seq_str
from g5enum import enumerate_traces, dec, decode_word

T0 = time.time()
getcontext().prec = 50
PHI_D = (1 + Decimal(5).sqrt()) / 2
C = RING[5]
results = []


def rec(label, printed, computed, verdict):
    results.append((label, printed, computed, verdict))
    print(f"  [{verdict}] {label}\n      printed:  {printed}\n      computed: {computed}")


def dval(t):
    return Decimal(t[0]) + Decimal(t[1]) * PHI_D


F = [0, 1]
while len(F) < 60:
    F.append(F[-1] + F[-2])
FIB = set(F[1:])

print("RA-107 implementation B  (exact Z[phi]; instrument = No1-G5 phase-0 impl-b)")
print("python", sys.version.split()[0])
print()
t1 = time.time()
D, _, _, st = enumerate_traces(5, 12)
print(f"census k <= 12: {st['nodes']} sequences, det == 1 asserted at every node, {time.time() - t1:.1f} s")
V = {dec(k): v for k, v in D.items()}


def witness(v):
    return seq_str(decode_word(v >> 20, (v >> 16) & 15, 5))


def nearest_set(mask):
    vals = [t for t, v in V.items() if t[1] != 0 and v & mask]
    best = None
    for t in vals:
        dlt = nearest_int_phi(t)[1]
        if best is None or cmp_abs_phi(dlt, best) < 0:
            best = dlt
    att = sorted(t for t in vals if absphi(nearest_int_phi(t)[1]) == absphi(best))
    return vals, absphi(best), att


# cross-check of the exact minimiser by 50-digit decimals (a second, independent path)
def nearest_set_decimal(vals):
    dist = {t: abs(dval(t) - dval(t).to_integral_value()) for t in vals}
    m = min(dist.values())
    return sorted(t for t, d_ in dist.items() if d_ == m)


report = {}
for lab, mask in (("cumulative k <= 10", (1 << 10) - 1), ("exactly k = 10", 1 << 9),
                  ("cumulative k <= 12", (1 << 12) - 1), ("exactly k = 12", 1 << 11)):
    vals, best, att = nearest_set(mask)
    assert att == nearest_set_decimal(vals), "decimal cross-check failed"
    report[lab] = (vals, best, att)
    print(f"  {lab}: {len(vals)} non-integer values; min distance {fmt_phi(best)} = {format(dval(best), '.6e')}; "
          f"attained by {len(att)}: {[fmt_phi(t) for t in att]}; witnesses {[witness(V[t]) for t in att]}")
    print(f"      up to sign the attaining set is {sorted(set(fmt_phi(absphi(t)) for t in att))}")
print("  cross-check: the exact minimiser set equals the 50-digit-decimal minimiser set at all four scopes: PASS")
print()


def phi_pow_neg(j):            # phi^-j as a Z[phi] pair, phi^-1 = phi - 1 = (-1, 1)
    p = (1, 0)
    for _ in range(j):
        p = rmul(p, (-1, 1), C)
    return p


print("== depth 12 (l. 3462-3463) ==")
_, best12, att12 = report["cumulative k <= 12"]
P12 = (75023, 121393)
rec("75023 + 121393 phi is a realized non-integer trace at minimal distance to Z, depth 12",
    "75023 + 121393 phi", f"{'yes' if P12 in att12 else 'no'}; min distance {fmt_phi(best12)} = phi^-26: "
    f"{absphi(best12) == absphi(phi_pow_neg(26))}",
    "REPRODUCES" if P12 in att12 and absphi(best12) == absphi(phi_pow_neg(26)) else "DIFFERS")
rec("'the' nearest: the minimiser is unique at depth 12", "one value (definite article)",
    f"{len(att12)} values tie: {[fmt_phi(t) for t in att12]}",
    "REPRODUCES" if len(att12) == 1 else "DIFFERS")
v = dval(P12)
rec("decimal (rule: rounded to the printed 7 decimals)", "271440.9999963...",
    f"{format(v, '.20f')} -> {format(v, '.7f')}", "REPRODUCES" if format(v, ".7f") == "271440.9999963" else "DIFFERS")
rec("phi-coefficient is F_26", "F_26", f"y = {P12[1]}, F_26 = {F[26]}", "REPRODUCES" if P12[1] == F[26] else "DIFFERS")
print()
print("== depth 10 (l. 3463-3464) ==")
_, best10, att10 = report["cumulative k <= 10"]
P10 = (4179, 6765)
rec("4179 + 6765 phi is a realized non-integer trace at minimal distance to Z, depth 10",
    "4179 + 6765 phi", f"{'yes' if P10 in att10 else 'no'}; min distance {fmt_phi(best10)} = phi^-20: "
    f"{absphi(best10) == absphi(phi_pow_neg(20))}",
    "REPRODUCES" if P10 in att10 and absphi(best10) == absphi(phi_pow_neg(20)) else "DIFFERS")
rec("'it is': the minimiser is unique at depth 10", "one value",
    f"{len(att10)} values tie: {[fmt_phi(t) for t in att10]}",
    "REPRODUCES" if len(att10) == 1 else "DIFFERS")
v = dval(P10)
rec("decimal (rule: rounded to the printed 6 decimals)", "15124.999934...",
    f"{format(v, '.20f')} -> {format(v, '.6f')}", "REPRODUCES" if format(v, ".6f") == "15124.999934" else "DIFFERS")
rec("coefficient is F_20", "F_20", f"y = {P10[1]}, F_20 = {F[20]}", "REPRODUCES" if P10[1] == F[20] else "DIFFERS")
print()
print("== 'the near misses generally are the convergents of phi' (l. 3464-3465) ==")
vals12 = report["cumulative k <= 12"][0]
ys = sorted({abs(t[1]) for t in vals12})
# distance depends on |y| only: exact order of the distinct |y| by distance
from functools import cmp_to_key
dy = {y: absphi(nearest_int_phi((0, y))[1]) for y in ys}
order = sorted(ys, key=cmp_to_key(lambda a, b: cmp_abs_phi(dy[a], dy[b])))
top = order[:20]
print("  the 20 distinct |y| nearest to Z at depth <= 12 (Fibonacci = a convergent denominator of phi):")
print("   ", [(y, 'F' if y in FIB else '-') for y in top])
minfib = []
for K in range(1, 13):
    _, b, a = nearest_set((1 << K) - 1)
    minfib.append((K, sorted({abs(t[1]) for t in a}), all(abs(t[1]) in FIB for t in a)))
print("  per cumulative depth K, the |y| of the minimisers and whether Fibonacci:", minfib)
nf10 = sum(1 for y in order[:10] if y in FIB)
nf20 = sum(1 for y in top if y in FIB)
rec("the near misses generally are the convergents of phi", "generally (no count printed)",
    f"the minimiser at every depth K = 1..12 has Fibonacci |y|: {all(m[2] for m in minfib)}; "
    f"of the 10 / 20 nearest distinct |y| at depth <= 12, {nf10} / {nf20} are Fibonacci",
    "NOT DETERMINED (qualitative: 'generally' carries no count; the data are printed beside)")

n_ = len(results)
r_ = sum(1 for x in results if x[3] == "REPRODUCES")
d_ = sum(1 for x in results if x[3] == "DIFFERS")
u_ = sum(1 for x in results if x[3].startswith("NOT DETERMINED"))
print()
print(f"RA-107 impl-b: {n_} values · {r_} reproduce · {d_} differ · {u_} undetermined")
print(f"runtime (in-program): {time.time() - T0:.1f} s")
