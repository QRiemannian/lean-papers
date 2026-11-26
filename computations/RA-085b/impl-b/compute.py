#!/usr/bin/env python3
"""RA-085b, implementation B (the No. 1 pair's second implementation, reused, plus a fresh
reciprocity layer).

The printed claims (B1-PUB.md l. 2570-2584, Thm 7.13 Verification, the converse's refutation,
Remark 7.14):
  * the implication (7.29) |t^sigma| > 2 holds at all five classes registered in advance;
  * over 3,360 cyclic classes of syllable length n <= 7 - 3,346 hyperbolic, 42 reciprocal -
    all 42 satisfy (7.29), 0 violations;
  * at t = 4 phi, t^sigma = -2.472135955, |t^sigma| > 2, L totally real, class not reciprocal;
  * (7.31) |t^sigma| > 2 <=> sigma(t^2 - 4) > 0 <=> L totally real, across the five registered classes.

Words: the literal syllables R^a S (R = TS literal, a = 1..4) of g5lib, i.e. U = R in Prop 7.10's
S U^{a_1} ... S U^{a_m} up to rotation. Reciprocity (Prop 7.10, l. 2493-2497): the inverse class
is the reversed sequence with a_i -> 5 - a_i; a class is reciprocal in G(5) = Z/2 * Z/5 iff that
reverse-complement is a rotation of it. Exact Z[phi] arithmetic throughout.
"""
import os
import sys
import time
from decimal import Decimal, getcontext
from itertools import product

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from g5lib import (RING, S_MAT, T_MAT, T_INV, I2, mmul, mtr, mdet, rmul, sign_phi, absphi,
                   fmt_phi, word_matrix, syllables, canon_rotation, necklaces, seq_str)
from g5enum import enumerate_traces, dec

T0 = time.time()
getcontext().prec = 40
PHI_D = (1 + Decimal(5).sqrt()) / 2
C = RING[5]
NMAX = 7
results = []


def rec(label, printed, computed, verdict):
    results.append((label, printed, computed, verdict))
    print(f"  [{verdict}] {label}\n      printed:  {printed}\n      computed: {computed}")


def conj(t):                      # sigma: phi -> 1 - phi
    return (t[0] + t[1], -t[1])


def gt2(t):                       # |t| > 2, exact
    return sign_phi((absphi(t)[0] - 2, absphi(t)[1])) > 0


def eq2(t):
    return absphi(t) == (2, 0)


def sq_minus_4(t):
    s = rmul(t, t, C)
    return (s[0] - 4, s[1])


def minv(M):                      # inverse of a det-1 matrix
    a0, a1, b0, b1, c0, c1, d0, d1 = M
    return (d0, d1, -b0, -b1, -c0, -c1, a0, a1)


def neg(M):
    return tuple(-x for x in M)


def rc(seq):
    return tuple(5 - a for a in reversed(seq))


print("RA-085b implementation B  (exact Z[phi]; words of g5lib; reciprocity by Prop 7.10's rule)")
print("python", sys.version.split()[0])
print()

# ---------------- the classes n <= 7 ----------------
classes = {}                       # canonical tuple -> n
for n in range(1, NMAX + 1):
    for seq in product(range(1, 5), repeat=n):
        c = canon_rotation(seq)
        classes.setdefault(c, n)
per_n = {n: sum(1 for c, m in classes.items() if m == n) for n in range(1, NMAX + 1)}
for n in per_n:
    assert per_n[n] == necklaces(4, n)
print("classes per n (brute-force canonical rotation == necklace formula):", per_n)

# cross-check A: the census of the reused enumerator at k <= 7 holds every class's trace
D, _, _, st = enumerate_traces(5, NMAX)
V = {dec(k): v for k, v in D.items()}

info = {}
for c, n in classes.items():
    M = word_matrix(c, 5)
    assert mdet(M, C) == (1, 0)
    t = mtr(M)
    assert t in V and (V[t] >> (n - 1)) & 1, "cross-check A failed"
    info[c] = (n, M, t)
print("cross-check A: every class trace (generic mmul) is in the reused enumerator's census at its n: PASS")

hyp = [c for c in classes if gt2(info[c][2])]
par = [c for c in classes if eq2(info[c][2])]
ell = [c for c in classes if not gt2(info[c][2]) and not eq2(info[c][2])]
print(f"  parabolic classes: {len(par)} {sorted(set(seq_str(c) for c in par if len(c) <= 2))} ... ; elliptic: {len(ell)}")
assert all(set(c) <= {1} or set(c) <= {4} for c in par) and not ell

recip = [c for c in hyp if canon_rotation(rc(c)) == c]
print()
print(f"== Theorem 7.13 Verification (l. 2570-2572), n <= {NMAX} ==")
rec("cyclic classes of syllable length n <= 7", "3,360", f"{len(classes)}",
    "REPRODUCES" if len(classes) == 3360 else "DIFFERS")
rec("of which hyperbolic (|t| > 2, exact)", "3,346", f"{len(hyp)}  (the {len(par)} others: constant words, |t| = 2)",
    "REPRODUCES" if len(hyp) == 3346 else "DIFFERS")
rec("of which reciprocal (reverse-complement is a rotation)", "42",
    f"{len(recip)}  per n: { {n: sum(1 for c in recip if len(c) == n) for n in range(1, NMAX + 1)} }",
    "REPRODUCES" if len(recip) == 42 else "DIFFERS")


# cross-check B: the complementary-palindrome characterization (7.27) on some rotation
def comp_pal(c):
    m = len(c)
    for j in range(m):
        r = c[j:] + c[:j]
        if all(r[i] + r[m - 1 - i] == 5 for i in range(m)):
            return True
    return False


assert set(recip) == {c for c in hyp if comp_pal(c)}
print("  cross-check B: reciprocal set == classes with a complementary-palindromic rotation (7.27): PASS")

# cross-check C: an explicit inverting conjugator for every reciprocal class, exact matrices
syl, R = syllables(5)
for c in recip:
    n, W, t = info[c]
    r = rc(c)
    j = next(j for j in range(n) if c[j:] + c[:j] == r)
    P = I2
    for a in c[:j]:
        P = mmul(P, syl[a], C)
    g = mmul(S_MAT, minv(P), C)
    lhs = mmul(mmul(g, W, C), minv(g), C)
    assert lhs in (minv(W), neg(minv(W))), ("conjugator failed", c)
print(f"  cross-check C: g = S P^-1 inverts W exactly (g W g^-1 = +-W^-1) for all {len(recip)} reciprocal classes: PASS")

# (7.29) on the reciprocal classes
viol = [c for c in recip if not gt2(conj(info[c][2]))]
rec("reciprocal classes satisfying (7.29) |t^sigma| > 2", "all 42", f"{len(recip) - len(viol)} of {len(recip)}",
    "REPRODUCES" if len(recip) == 42 and not viol else "DIFFERS")
rec("violations", "0", f"{len(viol)}", "REPRODUCES" if not viol else "DIFFERS")
print("  the 42 reciprocal classes, trace, t^sigma:")
for c in sorted(recip, key=lambda c: (len(c), c)):
    t = info[c][2]
    ts = conj(t)
    print(f"    {seq_str(c):<18} t = {fmt_phi(t):<12} t^sigma = {fmt_phi(ts):<10} = {float(Decimal(ts[0]) + Decimal(ts[1]) * PHI_D):+.6f}")

# ---------------- the converse at 4 phi ----------------
print()
print("== the converse's refutation (l. 2574-2577) ==")
c112 = (1, 1, 2)
t = info[c112][2]
print(f"  class (1,1,2): trace {fmt_phi(t)} (literal lift; up to sign 4 phi = {fmt_phi(absphi(t))})")
assert absphi(t) == (0, 4)
ts = conj((0, 4))
ts_dec = Decimal(ts[0]) + Decimal(ts[1]) * PHI_D
rec("t^sigma at t = 4 phi (rule: rounded to the printed 9 decimals)", "-2.472135955",
    f"{fmt_phi(ts)} = {format(ts_dec, '.20f')} -> {format(ts_dec, '.9f')}",
    "REPRODUCES" if format(ts_dec, ".9f") == "-2.472135955" else "DIFFERS")
rec("|t^sigma| > 2 at t = 4 phi (exact)", "yes", "yes" if gt2(ts) else "no", "REPRODUCES" if gt2(ts) else "DIFFERS")
d = conj(sq_minus_4((0, 4)))
tot_real = sign_phi(sq_minus_4((0, 4))) > 0 and sign_phi(d) > 0
rec("L totally real at t = 4 phi (read as: t^2 - 4 > 0 at both real places)", "yes",
    f"t^2-4 = {fmt_phi(sq_minus_4((0, 4)))}, sigma(t^2-4) = {fmt_phi(d)} > 0: {tot_real}",
    "REPRODUCES" if tot_real else "DIFFERS")
nr = canon_rotation(rc(c112)) != canon_rotation(c112)
rec("the class (1,1,2) of trace 4 phi is not reciprocal", "not reciprocal",
    f"reverse-complement {seq_str(rc(c112))}, not a rotation of (1,1,2): {nr}",
    "REPRODUCES" if nr else "DIFFERS")
others = [seq_str(c) for c in hyp if absphi(info[c][2]) == (0, 4)]
print(f"  every class of n <= 7 with trace +-4 phi: {others} (none reciprocal: "
      f"{all(canon_rotation(rc(c)) != c for c in hyp if absphi(info[c][2]) == (0, 4))})")

# cross-check D (recall-bounded): no inverting conjugator in a PSL ball for the non-reciprocal
# hyperbolic classes of n <= 3; positive control: the reciprocal ones of n <= 3 do find one
def pkey(M):
    return min(M, neg(M))


gens = (S_MAT, T_MAT(), T_INV())
seen = {pkey(I2): I2}
front = [I2]
for L in range(1, 11):
    nf = []
    for M in front:
        for g in gens:
            N = mmul(M, g, C)
            k = pkey(N)
            if k not in seen:
                seen[k] = N
                nf.append(N)
    front = nf
ball = list(seen.values())


def inverted_in_ball(W):
    Wi = minv(W)
    targets = (Wi, neg(Wi))
    for g in ball:
        if mmul(mmul(g, W, C), minv(g), C) in targets:
            return True
    return False


small = [c for c in hyp if len(c) <= 3]
found = {c: inverted_in_ball(info[c][1]) for c in small}
assert all(found[c] == (c in recip) for c in small), "cross-check D failed"
print(f"  cross-check D: PSL ball of {len(ball)} elements (word length <= 10 in S, T, T^-1): an inverting conjugator")
print(f"    is found for exactly the reciprocal classes among the {len(small)} hyperbolic classes of n <= 3 "
      f"({[seq_str(c) for c in small if found[c]]}): PASS")

# ---------------- (7.31) and the five registered classes ----------------
print()
print("== (7.31) and the 'five classes registered in advance' (l. 2570, 2579-2584) ==")
bad = [c for c in hyp if gt2(conj(info[c][2])) != (sign_phi(conj(sq_minus_4(info[c][2]))) > 0)]
print(f"  (7.31), first equivalence, |t^sigma| > 2 <=> sigma(t^2-4) > 0, exact, over all {len(hyp)} hyperbolic classes: "
      f"{len(bad)} failures")
named = [(2,), (3,), (1, 4), (2, 3), (1, 1, 2), (1, 3, 1, 4, 2, 4)]
print("  the six classes the section names (Prop 7.10, 7.12), as a stand-in for the unnamed five:")
for c in named:
    W = word_matrix(c, 5)
    t = mtr(W)
    ts = conj(t)
    rcp = canon_rotation(rc(c)) == canon_rotation(c)
    a = gt2(ts)
    b = sign_phi(conj(sq_minus_4(t))) > 0
    print(f"    {seq_str(c):<15} t = {fmt_phi(t):<10} reciprocal {str(rcp):<5} |t^sigma|>2 {str(a):<5} "
          f"sigma(t^2-4)>0 {str(b):<5} (7.29) {'holds' if (not rcp or a) else 'FAILS'}  (7.31) {'holds' if a == b else 'FAILS'}")
rec("(7.29) holds at all five classes registered in advance", "holds at all five",
    "the page does not name the five; at the six classes §7 names: holds (above)",
    "NOT DETERMINED (the five registered classes are not identified on the page)")
rec("(7.31) holds as an identity across the five registered classes", "an identity across all five",
    f"the page does not name the five; holds at the six named classes and at all {len(hyp)} hyperbolic classes n <= 7 ({len(bad)} failures)",
    "NOT DETERMINED (the five registered classes are not identified on the page)")

n_ = len(results)
r_ = sum(1 for x in results if x[3] == "REPRODUCES")
d_ = sum(1 for x in results if x[3] == "DIFFERS")
u_ = sum(1 for x in results if x[3].startswith("NOT DETERMINED"))
print()
print(f"RA-085b impl-b: {n_} values · {r_} reproduce · {d_} differ · {u_} undetermined")
print(f"runtime (in-program): {time.time() - T0:.1f} s")
