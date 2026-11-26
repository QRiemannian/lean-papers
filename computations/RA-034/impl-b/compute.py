#!/usr/bin/env python3
"""RA-034, implementation B (method 2: elements of Gamma_0(p)^+ enumerated by bounded entries).

The printed claims (The Root Atlas of the Modular Neighborhood, B1-PUB.md l. 1113-1131,
sha256 4467dd95...a1dc5; served pdf sha256 e08954fc...e2e00f): Remark 3.14 and Remark 3.15.
Quoted exactly in README.md.

Quantities (pinned from Sec. 3.1-3.2 and Sec. 5.1 of the paper):
  * the population: fundamental discriminants D, 5 <= D <= 204, whose fundamental unit
    eps_D = (u + v sqrt D)/2 has norm -1 (Thm 3.3);
  * t = u^2 + 2, t + 2 = v^2 D = p n^2 with p squarefree (Prop 3.1, Thm 3.3), the element
    N = T^n w_p of the Fricke coset, tr N = n sqrt p;
  * the systole of the floor Gamma_0(p)^+ = the least |trace| > 2 of a hyperbolic element of
    Gamma_0(p)^+ (Sec. 5.1: "the least |t| > 2 realized by a hyperbolic element");
  * "N realizes the systole of its floor" <=> (n sqrt p)^2 equals the floor's least
    hyperbolic trace squared (exact integer comparison).

Method 2 (as the brief names it): the floor's systole is found by ENUMERATING ELEMENTS with
bounded entries -- no residuosity, no Legendre symbol, no Chinese remainder theorem:
  integer coset  [[a, b], [c, d]],  c = p*kc (kc = 1, 2), |a|, |d| <= B, b = (ad - 1)/c in Z;
  Fricke coset   (1/sqrt p) [[p a, b], [p c, p d]],  c = 1, 2,  |a|, |d| <= B,
                 b = (p a d - 1)/c in Z;   trace = (a + d) sqrt p.
Every element found is rebuilt and its determinant, lower-left divisibility and trace are
asserted.  Box completeness for the traces that matter (argued in README.md, not assumed):
every |trace| below 15 > sqrt(204) that Gamma_0(p)^+ realizes is realized inside the box
B = p + 20, so the box minimum IS the floor's systolic trace whenever it is < 15 (asserted).

The fundamental unit is found by an increasing search over v (the least v >= 1 with
D v^2 - 4 or D v^2 + 4 a perfect square; at that v the smaller u is taken).
"""
import sys
import time
from math import isqrt
from fractions import Fraction

T0 = time.time()
DMAX = 204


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


def is_squarefree(m):
    return squarefree_kernel(m) == m


def is_fundamental(D):
    if D % 4 == 1:
        return is_squarefree(D)
    if D % 4 == 0:
        m = D // 4
        return m % 4 in (2, 3) and is_squarefree(m)
    return False


def fundamental_unit(D, vmax=10**6):
    for v in range(1, vmax + 1):
        best = None
        for sgn in (-4, 4):          # u^2 = D v^2 + sgn  <=>  norm (u^2 - D v^2)/4 = sgn/4
            x = D * v * v + sgn
            if x > 0:
                u = isqrt(x)
                if u * u == x and (best is None or u < best[0]):
                    best = (u, v, -1 if sgn == -4 else 1)
        if best:
            return best
    raise RuntimeError(f"no unit found for D={D} with v <= {vmax}")


def is_square(m):
    return m >= 0 and isqrt(m) ** 2 == m


def floor_systole(p, B=None, KC=(1, 2)):
    """Least hyperbolic |trace| of Gamma_0(p)^+ by bounded-entry enumeration.
    Returns (value_squared, coset, witness); value_squared = t^2 (integer coset) or k^2 p."""
    if B is None:
        B = p + 20
    best = None
    # integer coset
    for kc in KC:
        c = p * kc
        for a in range(-B, B + 1):
            for d in range(-B, B + 1):
                num = a * d - 1
                if num % c:
                    continue
                b = num // c
                t = abs(a + d)
                if t <= 2:
                    continue
                assert a * d - b * c == 1 and c % p == 0
                cand = (t * t, 'Gamma_0(p)', (a, b, c, d), t)
                if best is None or cand[0] < best[0]:
                    best = cand
    # Fricke coset: (1/sqrt p)[[p a, b],[p c, p d]], p a d - b c = 1
    for c in KC:
        for a in range(-B, B + 1):
            for d in range(-B, B + 1):
                num = p * a * d - 1
                if num % c:
                    continue
                b = num // c
                k = abs(a + d)
                if k * k * p <= 4:
                    continue
                M = (p * a, b, p * c, p * d)
                assert M[0] * M[3] - M[1] * M[2] == p    # det(M / sqrt p) = 1
                cand = (k * k * p, 'Fricke', M, k)
                if best is None or cand[0] < best[0]:
                    best = cand
    assert best[0] < 15 * 15, "box minimum above the covered range"
    return best


def floor_systole_int_below(p, n0):
    """Does Gamma_0(p) realize an integer trace t >= 3 with t^2 < n0^2 p?  (bounded-entry search)"""
    B = p + 20
    c = p
    for a in range(0, p):
        for t in range(3, B):
            if t * t >= n0 * n0 * p:
                break
            d = t - a
            if (a * d - 1) % c == 0:
                return True
    return False


def fmt_trace(sq, p):
    r = isqrt(sq)
    if r * r == sq:
        return str(r)
    k2 = sq // p
    k = isqrt(k2)
    return f"{k}*sqrt{p}" if k != 1 else f"sqrt{p}"


print("RA-034 implementation B  (bounded-entry enumeration of Gamma_0(p)^+, exact integers)")
print(f"python {sys.version.split()[0]}")
print()

pop = []
plus = []
for D in range(5, DMAX + 1):
    if not is_fundamental(D):
        continue
    u, v, nrm = fundamental_unit(D)
    assert (u * u - D * v * v) == 4 * nrm
    (pop if nrm == -1 else plus).append((D, u, v))

print(f"fundamental D in [5, {DMAX}] with N(eps_D) = -1: {len(pop)}")
print(f"  {[D for D, _, _ in pop]}")
print()
print("  D      u     v      t    p   n   tr N      floor systole (coset, witness)              N systolic?  mechanism")
realize = []
fails = []
mech = {}
rem314_ok = 0
boxcheck_fail = []
overlap = []
for D, u, v in pop:
    t = u * u + 2
    p = squarefree_kernel(t + 2)
    n2 = (t + 2) // p
    n = isqrt(n2)
    assert n * n * p == t + 2 == v * v * D
    assert p == squarefree_kernel(D)
    # Rem 3.14 / (3.14): lambda_N = (n sqrt p + sqrt(n^2 p - 4))/2 = eps_D  <=>  n^2 p = v^2 D and n^2 p - 4 = u^2
    if n * n * p == v * v * D and n * n * p - 4 == u * u:
        rem314_ok += 1
    sq, coset, W, val = floor_systole(p)
    # internal cross-check: a box twice as wide with three lower-left multiples gives the same minimum
    if floor_systole(p, B=2 * p + 40, KC=(1, 2, 3))[0] != sq:
        boxcheck_fail.append(D)
    systolic = (n * n * p == sq)
    if systolic:
        realize.append(D)
        m = '-'
    else:
        fails.append(D)
        n0 = min(k for k in range(1, 10) if k * k * p > 4)
        tmin_lt = (coset == 'Gamma_0(p)') or floor_systole_int_below(p, n0)
        if n > n0 and tmin_lt:
            overlap.append(D)
        if n > n0:
            m = '(1) n > n0: a lower rung is hyperbolic and shorter'
        elif coset == 'Gamma_0(p)':
            m = '(2) an integer trace beats n0 sqrt p'
        else:
            m = '(?)'
        mech[D] = m
    trN = f"{n}*sqrt{p}" if n > 1 else f"sqrt{p}"
    print(f"{D:>4} {u:>6} {v:>5} {t:>7} {p:>4} {n:>3}  {trN:<9} {fmt_trace(sq, p):<8} {coset:<11} {str(W):<28} "
          f"{'YES' if systolic else 'no':<5}  {m}")

print()
nrep = ndif = nund = 0


def report(name, printed, got):
    global nrep, ndif
    ok = printed == got
    nrep += ok
    ndif += not ok
    print(f"  {name:<64} printed {str(printed):<18} computed {str(got):<18} -> "
          f"{'REPRODUCES' if ok else f'DIFFERS (printed {printed}, computed {got})'}")


print("Remark 3.15:")
report("population size (N(eps_D) = -1, fundamental, 5 <= D <= 204)", 28, len(pop))
report("D at which N realizes the systole of its floor", [5, 8, 13, 53], realize)
report("first failure", 17, fails[0] if fails else None)
# D = 17: floor trace 2 sqrt 17 and sqrt 17 a closed geodesic of Gamma_0(17)^+
D17 = [r for r in pop if r[0] == 17][0]
t17 = D17[1] ** 2 + 2
p17, n17 = squarefree_kernel(t17 + 2), isqrt((t17 + 2) // squarefree_kernel(t17 + 2))
report("D = 17: floor trace n sqrt p", "2*sqrt17", f"{n17}*sqrt{p17}")
sq17 = floor_systole(17)
report("D = 17: sqrt17 is a closed geodesic of Gamma_0(17)^+ (hyperbolic, in group)",
       True, sq17[0] == 17 and 17 > 4)
# D = 8: n = 2, sqrt 2 < 2 elliptic of order 4 (trace 2 cos(pi/4)); second rung wins
D8 = [r for r in pop if r[0] == 8][0]
t8 = D8[1] ** 2 + 2
report("D = 8: n", 2, isqrt((t8 + 2) // squarefree_kernel(t8 + 2)))
# first rung trace sqrt 2: 2 < 4 so elliptic; order 4 since (sqrt2)^2 = 2 = 2 + 2 cos(pi/2): M^2 has trace 0
# realized by (1/sqrt2)[[0,-1],[2,2]] (a=0, d=1, b=-1, c=1); check M^2 has trace 0 and M^4 = -I
M = (0, -1, 2, 2)   # times 1/sqrt 2
M2 = tuple(x // 2 for x in (M[0] * M[0] + M[1] * M[2], M[0] * M[1] + M[1] * M[3],
                             M[2] * M[0] + M[3] * M[2], M[2] * M[1] + M[3] * M[3]))
M4 = (M2[0] * M2[0] + M2[1] * M2[2], M2[0] * M2[1] + M2[1] * M2[3],
      M2[2] * M2[0] + M2[3] * M2[2], M2[2] * M2[1] + M2[3] * M2[3])
report("D = 8: first rung sqrt2 elliptic of order 4 (M^2 trace 0, M^4 = -I)", True,
       M2[0] + M2[3] == 0 and M4 == (-1, 0, 0, -1) and 2 < 4)
report("D = 8: the second rung (2 sqrt 2) is the floor systole", True,
       floor_systole(2)[0] == 8)
# D = 29: floor trace sqrt 29 ~ 5.385; Gamma_0(29) has trace 3; 5 a square mod 29
D29 = [r for r in pop if r[0] == 29][0]
t29 = D29[1] ** 2 + 2
report("D = 29: floor trace", "sqrt29", "sqrt29" if (t29 + 2) == 29 else f"t+2={t29 + 2}")
# "sqrt 29 ~ 5.385": three decimals, rounded (exact test: 5.3845^2 < 29 < 5.3855^2)
report("D = 29: sqrt 29 ~ 5.385 (three decimals, rounded; exact bracket)", True,
       Fraction(53845, 10000) ** 2 < 29 < Fraction(53855, 10000) ** 2)
s29 = floor_systole(29)
report("D = 29: Gamma_0(29) contains an element of trace 3", True,
       s29[0] == 9 and s29[1] == 'Gamma_0(p)')
roots = [x for x in range(29) if (x * x - 5) % 29 == 0]
report("D = 29: 5 is a square mod 29 (roots by direct search)", True, bool(roots))
print(f"    witness of trace 3 in Gamma_0(29): {s29[2]};  x^2 = 5 mod 29 at x = {roots}")
n1 = sum(1 for m in mech.values() if m.startswith('(1)'))
n2_ = sum(1 for m in mech.values() if m.startswith('(2)'))
nq = sum(1 for m in mech.values() if m.startswith('(?)'))
print(f"    failures: {len(fails)};  mechanism (1): {n1}   mechanism (2): {n2_}   other: {nq}")
report("two mechanisms account for the failures (failures outside (1) u (2))", 0, nq)
print(f"    failures carrying BOTH mechanisms (n > n0 and an integer trace below n0 sqrt p): {overlap}")
print(f"    internal cross-check, wider box (B = 2p + 40, lower-left multiples 1..3) disagrees at: {boxcheck_fail or 'none'}")
print(f"    mechanism (2) failures: {[D for D, m in mech.items() if m.startswith('(2)')]}")
print()
print("Remark 3.14:")
report("norm -1 side: eigenvalue on the floor = eps_D ((3.11), (3.18) exact), of 28", 28, rem314_ok)
quartic = 0
for D, u, v in plus:
    t = u           # trace of eps_D (norm +1)
    p = squarefree_kernel(t + 2)
    n = isqrt((t + 2) // p)
    assert n * n * p == t + 2
    # lambda_N^2 = (2t + 2 sqrt(t^2 - 4))/4 = eps_D  exactly when t^2 - 4 = v^2 D  (always here)
    sq_ok = (t * t - 4 == v * v * D)
    deg4 = not is_square(t + 2) and not is_square(t - 2)
    quartic += sq_ok and deg4
report(f"norm +1 side: lambda_N = sqrt(eps_D) of degree 4, over all {len(plus)} +1 D in range",
       len(plus), quartic)
print(f"    (+1 discriminants in range: {[D for D, _, _ in plus]})")
print()
print(f"elapsed in program: {time.time() - T0:.2f} s")
print(f"RA-034 impl-b: {nrep + ndif + nund} values · {nrep} reproduce · {ndif} differ · {nund} undetermined")
