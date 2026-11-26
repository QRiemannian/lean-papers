#!/usr/bin/env python3
"""RA-067, implementation B (method 2: direct t_min search in Gamma_0(p), with the rung comparison).

The printed claim (The Root Atlas of the Modular Neighborhood, B1-PUB.md l. 2161-2177,
sha256 4467dd95...a1dc5; served pdf sha256 e08954fc...e2e00f): the Verification of
Proposition 6.10, ending in the list (6.26).  Quoted exactly in README.md.

Quantities (pinned from Prop. 6.10's own definitions, (6.22)-(6.25)):
  n0(p)   = min{k >= 1 : k^2 p > 4}
  t_min(p) = min{t >= 3 : t is a trace of Gamma_0(p)}
  the floor-is-systole criterion (6.25): n = n0(p) and n0(p) sqrt p < t_min(p).

Method 2 (as the brief names it): t_min(p) is found by a DIRECT SEARCH FOR ELEMENTS, never by
a residuosity criterion, a Legendre symbol or the Chinese remainder theorem.  For t = 3, 4, ...
the program looks for a in {0, ..., p-1} with p | a(t - a) - 1 and, on success, builds the
witness  [[a, (a(t-a) - 1)/p], [p, t - a]]  and asserts det = 1, trace = t, p | lower-left.
Completeness of the search (README.md): if [[a, b], [c, d]] in Gamma_0(p) has trace t then
ad - bc = 1 with p | c gives p | a(t - a) - 1, and then a mod p passes the test -- so a failed
search at t proves that no element of Gamma_0(p) has trace t.

The rung comparison is exact: n0 sqrt p < t  <=>  n0^2 p < t^2 (no tie, sqrt p irrational for
squarefree p > 1).  The Fricke rung k sqrt p is realized for every k by the element
(1/sqrt p)[[0, -1], [p, p k]] (asserted), so (6.24) is evaluated from witnesses on both cosets.

The p-sweep over every squarefree p in [2, 20000] uses numpy only to vectorize the search over
a (the same test p | a(t - a) - 1, integer arithmetic, int64 with headroom asserted).
"""
import sys
import time
from math import isqrt
import numpy as np

T0 = time.time()
PMAX = 20000
PRINTED_LIST = [2, 3, 5, 6, 7, 10, 13, 14, 15, 17, 21, 30, 34, 38, 42, 53, 58, 65, 130, 186, 246,
                370, 390, 966, 2046]


def squarefree_kernel(m):
    k, q = 1, 2
    while q * q <= m:
        e = 0
        while m % q == 0:
            m //= q
            e += 1
        if e % 2:
            k *= q
        q += 1
    return k * m


def is_fundamental(D):
    if D % 4 == 1:
        return squarefree_kernel(D) == D
    if D % 4 == 0:
        m = D // 4
        return m % 4 in (2, 3) and squarefree_kernel(m) == m
    return False


def fundamental_unit(D, vmax=10**6):
    for v in range(1, vmax + 1):
        best = None
        for sgn in (-4, 4):
            x = D * v * v + sgn
            if x > 0:
                u = isqrt(x)
                if u * u == x and (best is None or u < best[0]):
                    best = (u, v, -1 if sgn == -4 else 1)
        if best:
            return best
    raise RuntimeError(D)


def n0(p):
    k = 1
    while k * k * p <= 4:
        k += 1
    return k


def has_trace(p, t):
    """Direct search: an element [[a, b], [p, t - a]] of Gamma_0(p) with trace t, or None."""
    for a in range(p):
        if (a * (t - a) - 1) % p == 0:
            b = (a * (t - a) - 1) // p
            M = (a, b, p, t - a)
            assert M[0] * M[3] - M[1] * M[2] == 1 and M[2] % p == 0 and M[0] + M[3] == t
            return M
    return None


def t_min(p):
    t = 3
    while True:
        W = has_trace(p, t)
        if W:
            return t, W
        t += 1


def fricke_rung(p, k):
    M = (0, -1, p, p * k)       # times 1/sqrt p
    assert M[0] * M[3] - M[1] * M[2] == p and M[0] % p == 0 and M[2] % p == 0 and M[3] % p == 0
    return M


print("RA-067 implementation B  (direct t_min search in Gamma_0(p); exact rung comparison)")
print(f"python {sys.version.split()[0]}, numpy {np.__version__}")
print()

nrep = ndif = nund = 0


def report(name, printed, got):
    global nrep, ndif
    ok = printed == got
    nrep += ok
    ndif += not ok
    print(f"  {name:<58} printed {str(printed):<22} computed {str(got):<22} -> "
          f"{'REPRODUCES' if ok else f'DIFFERS (printed {printed}, computed {got})'}")


# ---- 1. the 28-member population and the confusion matrix -------------------------------
pop = []
for D in range(5, 205):
    if is_fundamental(D):
        u, v, nrm = fundamental_unit(D)
        if nrm == -1:
            pop.append((D, u, v))
print(f"Population of Thm 3.3 (fundamental D in [5, 204], N(eps_D) = -1): {len(pop)} discriminants")
print("  D    p    n  n0  t_min  witness in Gamma_0(p)        systole (from witnesses)  truth  criterion")
TP = FP = FN = TN = 0
rung_admits = []
rejected_by_second = {}
for D, u, v in pop:
    t = u * u + 2
    p = squarefree_kernel(t + 2)
    n = isqrt((t + 2) // p)
    assert n * n * p == t + 2
    k0 = n0(p)
    fricke_rung(p, k0)
    tm, W = t_min(p)
    sys_sq = min(tm * tm, k0 * k0 * p)                 # (6.24) from witnesses on both cosets
    truth = (n * n * p == sys_sq)                      # N realizes the systole
    crit = (n == k0) and (k0 * k0 * p < tm * tm)       # (6.25)
    TP += truth and crit
    FP += (not truth) and crit
    FN += truth and (not crit)
    TN += (not truth) and (not crit)
    if n == k0:
        rung_admits.append(D)
        if not (k0 * k0 * p < tm * tm):
            rejected_by_second[D] = (tm, p)
    sysv = (f"{tm}" if tm * tm < k0 * k0 * p else (f"{k0}*sqrt{p}" if k0 > 1 else f"sqrt{p}"))
    print(f"{D:>4} {p:>4} {n:>4} {k0:>3} {tm:>5}  {str(W):<28} {sysv:<25} {str(truth):<6} {crit}")
print()
print("Proposition 6.10 Verification, on the population:")
report("true positives", 4, TP)
report("false positives", 0, FP)
report("false negatives", 0, FN)
report("true negatives", 24, TN)
report("the four positives", [5, 8, 13, 53],
       [D for D, u, v in pop if (lambda t, p: isqrt((t + 2) // p) == n0(p) and
                                n0(p) ** 2 * p < t_min(p)[0] ** 2)(u * u + 2, squarefree_kernel(u * u + 4))])
report("D admitted by rung geometry alone, rejected by the 2nd clause",
       [29, 85, 173], sorted(rejected_by_second))
report("D = 29: the integer trace that beats sqrt 29", 3, rejected_by_second.get(29, (None,))[0])
report("D = 85: the integer trace that beats sqrt 85", 5, rejected_by_second.get(85, (None,))[0])
report("D = 173: the integer trace that beats sqrt 173", 5, rejected_by_second.get(173, (None,))[0])
roots = [x for x in range(29) if (x * x - 5) % 29 == 0]
report("D = 29: 5 is a quadratic residue mod 29 (x^2 = 5 by search)", True, bool(roots))
import mpmath
mpmath.mp.dps = 30
# A printed decimal "x.xxx..." is compared with the computed value BOTH truncated and rounded at the
# printed length (the paper uses both conventions: 2 sqrt2 = 2.828427125... and sqrt 29 = 5.3852...
# are roundings, (11.10)'s 0.402359478108525093... a truncation); the matching one is named.
for D, pr in ((29, '5.3852'), (85, '9.2195'), (173, '13.1529')):
    rounded = mpmath.nstr(mpmath.sqrt(D), len(pr) - 1, strip_zeros=False)
    trunc = mpmath.nstr(mpmath.sqrt(D), 25)[:len(pr)]
    how = ('truncation and rounding' if trunc == pr == rounded else 'truncation' if trunc == pr
           else ('rounding' if rounded == pr else 'neither'))
    report(f"sqrt {D} to the printed digits ({how}; trunc {trunc}, round {rounded})", pr,
           trunc if trunc == pr else rounded)
print()

# ---- 2. the p-sweep, every squarefree p in [2, 20000] ------------------------------------
print(f"The sweep: every squarefree p, 2 <= p <= {PMAX}, criterion n0 sqrt p < t_min(p)")
assert PMAX * (isqrt(4 * PMAX) + 3) < 2 ** 62
hits = []
nsf = 0
for p in range(2, PMAX + 1):
    if squarefree_kernel(p) != p:
        continue
    nsf += 1
    k0 = n0(p)
    tmax = isqrt(k0 * k0 * p)               # t <= floor(n0 sqrt p) must all fail
    a = np.arange(p, dtype=np.int64)
    ok = True
    for t in range(3, tmax + 1):
        if t * t >= k0 * k0 * p:
            break
        if np.any((a * (t - a) - 1) % p == 0):
            ok = False
            break
    if ok:
        hits.append(p)
print(f"  squarefree p examined: {nsf}")
print(f"  levels passing: {hits}")
report("number of levels", 25, len(hits))
report("the list (6.26)", PRINTED_LIST, hits)
report("the largest", 2046, max(hits))
# internal cross-check: the pure-Python element search agrees with the vectorized one on every hit
# and on the squarefree p <= 3000 (t_min against n0 sqrt p, witnesses built)
mism = []
for p in range(2, 3001):
    if squarefree_kernel(p) != p:
        continue
    tm, W = t_min(p)
    passes = n0(p) ** 2 * p < tm * tm
    if passes != (p in hits):
        mism.append(p)
for p in hits:
    tm, W = t_min(p)
    if not (n0(p) ** 2 * p < tm * tm):
        mism.append(p)
print(f"  internal cross-check (scalar witness search vs vectorized sweep, p <= 3000 and every hit): "
      f"mismatches {mism or 'none'}")
print("  t_min at the 25 levels, with witnesses:")
for p in hits:
    tm, W = t_min(p)
    print(f"    p = {p:>5}  n0 = {n0(p)}  n0 sqrt p = {float(n0(p) * mpmath.sqrt(p)):9.4f}  "
          f"t_min = {tm:>3}  witness {W}")
print()
print("Not checked here: the complexity statement O(sqrt p * omega(p) * p), and that the list is")
print("complete beyond p = 20000 (the paper does not claim it).")
print(f"elapsed in program: {time.time() - T0:.2f} s")
print(f"RA-067 impl-b: {nrep + ndif + nund} values · {nrep} reproduce · {ndif} differ · {nund} undetermined")
