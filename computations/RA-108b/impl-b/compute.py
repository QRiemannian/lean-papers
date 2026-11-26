#!/usr/bin/env python3
"""RA-108b, implementation B (the No. 1 pair's second implementation, reused, plus a fresh
exact-arithmetic pass over the 87,380 sequences of syllable length <= 8).

The printed claim (B1-PUB.md l. 3480-3485, §11.1, after (11.4)):
  "of the 182,471 distinct non-integer trace values at syllable depth 12, exactly 68,758 arise
   from classes that also satisfy (11.4) [App. A]. Adjoining the analogous congruences at the
   further inert primes 3, 7 and 13 narrows the survivors without emptying them - 32 classes of
   syllable length at most 8 pass all four, each of them removed instead by exact arithmetic in
   Z[phi] [App. A]."

(11.4): tr(w) in Z  ==>  the image of w in A_5 = PSL(2, F_4) has order 1, 2 or 3, never 5.
The analogous congruence at an odd inert prime p (necessary condition for tr(w) in Z):
  trace form   tr(w) mod p lies in F_p          <=>  p | y   (tr = x + y phi)
  order form   the order o of w mod p in SL(2, F_{p^2}) satisfies o | p-1, o | p+1 or o in {p, 2p}
(at p = 2 the order form reads o in {1, 2, 3}, i.e. (11.4)). The method here is the TRACE form,
exact in Z[phi]; the order form is computed independently, by repeated multiplication of the
reduced matrix, as the cross-check.
"""
import os
import sys
import time
from itertools import product

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from g5lib import (RING, S_MAT, I2, mmul, mtr, mdet, mpow, syllables, fmt_phi, seq_str,
                   canon_rotation, necklaces, forder, f4_code, f4_order_table, fmul)
from g5enum import enumerate_traces, dec

T0 = time.time()
C = RING[5]
results = []


def rec(label, printed, computed, verdict):
    results.append((label, printed, computed, verdict))
    print(f"  [{verdict}] {label}\n      printed:  {printed}\n      computed: {computed}")


print("RA-108b implementation B  (exact Z[phi]; instrument = No1-G5 phase-0 impl-b)")
print("python", sys.version.split()[0])
print()

# ---------------- F_4 exhaustion: the trace fixes the order stratum (the premise of (11.4)) ----------------
OT = f4_order_table()
assert len(OT) == 60
strata = {}
for code, o in OT.items():
    M = tuple((code >> i) & 1 for i in range(8))
    tr = ((M[0] + M[6]) % 2, (M[1] + M[7]) % 2)
    strata.setdefault(o, set()).add(tr)
print("SL(2, F_4): 60 elements; reduced traces by order:", {o: sorted(s) for o, s in sorted(strata.items())})
assert strata == {1: {(0, 0)}, 2: {(0, 0)}, 3: {(1, 0)}, 5: {(0, 1), (1, 1)}}
print()

# ---------------- depth 12: the ceiling of (11.4) ----------------
t1 = time.time()
D, cnt, _, st = enumerate_traces(5, 12)
print(f"census k <= 12: {st['nodes']} sequences, det == 1 asserted at every node, {time.time() - t1:.1f} s")
V = {dec(k): v for k, v in D.items()}
syl, R = syllables(5)
ROT = {mtr(S_MAT)} | {mtr(mpow(R, a, C)) for a in range(1, 5)}
rot_orders = {fmt_phi(mtr(mpow(R, a, C))): OT[f4_code(mpow(R, a, C))] for a in range(1, 5)}
print("  orders of the rotations R^a mod 2:", rot_orders, "; S mod 2 has order", OT[f4_code(S_MAT)])

NONINT_ROT = {t for t in ROT if t[1] != 0}
nonint = {t: v for t, v in V.items() if t[1] != 0}
pass114 = {t for t, v in nonint.items() if v & ((1 << 12) | (1 << 13) | (1 << 14))}   # some class of order 1,2,3
all114 = {t for t, v in nonint.items() if not (v & (1 << 15))}                       # no class of order 5
yeven = {t for t in nonint if t[1] % 2 == 0}
assert pass114 == all114 == yeven, "order stratum and trace parity disagree"
print("  cross-check: per value, 'some class passes (11.4)' == 'every class passes' == 'y even': PASS")
rec("distinct non-integer trace values at syllable depth 12 (sign-distinguished, rotation traces included as at l. 1626)",
    "182,471", f"{len(nonint) + len(NONINT_ROT)}  (= {len(nonint)} word values + {len(NONINT_ROT)} rotation values phi, -phi, +-phi^-1)",
    "REPRODUCES" if len(nonint) + len(NONINT_ROT) == 182471 else "DIFFERS")
rec("of these, values arising from classes that satisfy (11.4)", "68,758",
    f"{len(pass114)}  (the rotation values have image order 5 and do not pass)",
    "REPRODUCES" if len(pass114) == 68758 else "DIFFERS")
print()

# ---------------- the four inert primes, syllable length <= 8, fresh exact pass ----------------
print("== the four inert primes 2, 3, 7, 13 at syllable length <= 8 (fresh DFS, generic mmul) ==")
PR = (2, 3, 7, 13)
seqs = []                       # (seq, trace)


def dfs(M, seq):
    for a in range(1, 5):
        N = mmul(M, syl[a], C)
        s2 = seq + (a,)
        seqs.append((s2, N))
        if len(s2) < 8:
            dfs(N, s2)


dfs(I2, ())
assert len(seqs) == sum(4 ** k for k in range(1, 9)) == 87380
for s, M in seqs:
    assert mdet(M, C) == (1, 0)
# agreement with the reused enumerator (a different multiplication path)
V8 = {t for t, v in V.items() if v & ((1 << 8) - 1)}
assert {mtr(M) for s, M in seqs} == V8
print(f"  {len(seqs)} sequences (k = 1..8), det == 1 each; value set == the reused census at k <= 8: PASS")
shr = []
surv = []
for i in range(1, 5):
    mod = 1
    for p in PR[:i]:
        mod *= p
    ss = [(s, M) for s, M in seqs if mtr(M)[1] % mod == 0 and mtr(M)[1] != 0]   # non-integer survivors
    shr.append((PR[:i], len(ss), len({canon_rotation(s) for s, M in ss}), len({mtr(M) for s, M in ss})))
    surv = ss
print("  non-integer survivors (primes imposed, sequences, classes, distinct values):", shr)
ints8 = [s for s, M in seqs if mtr(M)[1] == 0]
print(f"  integer-trace sequences at k <= 8 (all pass every congruence, as they must): {len(ints8)}, "
      f"traces {sorted({mtr(M)[0] for s, M in seqs if mtr(M)[1] == 0})}")

# cross-check: the order form at each prime, over every class at k <= 8
classes = {}
for s, M in seqs:
    classes.setdefault(canon_rotation(s), M if canon_rotation(s) == s else None)
for c in classes:
    if classes[c] is None:
        classes[c] = next(M for s, M in seqs if s == c)
assert len(classes) == sum(necklaces(4, k) for k in range(1, 9))
mism = {}
for p in PR:
    bad = 0
    for c, M in classes.items():
        y = mtr(M)[1]
        tform = (y % p == 0)
        if p == 2:
            o = OT[f4_code(M)]
            oform = o in (1, 2, 3)
        else:
            o = forder(p, M)
            oform = ((p - 1) % o == 0) or ((p + 1) % o == 0) or o in (p, 2 * p)
        bad += (tform != oform)
    mism[p] = bad
print(f"  cross-check: trace form == order form on all {len(classes)} classes of k <= 8 at each prime; mismatches {mism}")
assert all(v == 0 for v in mism.values())
print()

cls = sorted({canon_rotation(s) for s, M in surv})
vals = sorted({mtr(M) for s, M in surv})
rec("'32 classes of syllable length at most 8 pass all four'", "32 classes",
    f"{len(surv)} sequences = {len(cls)} classes (cyclic words up to rotation) {[seq_str(c) for c in cls]}, "
    f"{len(vals)} value(s) {[fmt_phi(v) for v in vals]}",
    "REPRODUCES" if len(cls) == 32 else "DIFFERS")
rec("the congruences narrow the survivors without emptying them", "non-empty",
    "non-empty" if surv else "empty", "REPRODUCES" if surv else "DIFFERS")
y = vals[0][1] if vals else None
fac = []
m = y
for p in range(2, 200):
    while m and m % p == 0:
        fac.append(p)
        m //= p
rec("each survivor removed by exact arithmetic in Z[phi] (its trace is not an integer)", "each removed",
    f"all {len(surv)} survivors have trace {fmt_phi(vals[0])}, phi-coefficient y = {y} = {'*'.join(map(str, fac))} != 0",
    "REPRODUCES" if vals and all(v[1] != 0 for v in vals) else "DIFFERS")

n_ = len(results)
r_ = sum(1 for x in results if x[3] == "REPRODUCES")
d_ = sum(1 for x in results if x[3] == "DIFFERS")
u_ = sum(1 for x in results if x[3].startswith("NOT DETERMINED"))
print()
print(f"RA-108b impl-b: {n_} values · {r_} reproduce · {d_} differ · {u_} undetermined")
print(f"runtime (in-program): {time.time() - T0:.1f} s")
