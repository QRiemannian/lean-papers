#!/usr/bin/env python3
"""RA-078b, implementation B (method 2): the scan sentence of Proposition 7.8(b) of The Root Atlas of
the Modular Neighborhood (served source B1-PUB.md sha256 4467dd95...a1dc5, lines 2426-2437, leaned on
at l. 205 and l. 2440-2441), by REDUCTION THEORY AND CONTINUED FRACTIONS.  Shares no step with impl-a
(no symmetric-matrix search, no trial-division factorisation, no least-solution search).

Method 2, both halves:
  * reciprocity (the left side of Theorem 7.4) is decided at CLASS level, by Theorem 7.1 (ii)
    [M] = [M^-1]: the SL(2,Z)-classes of trace t are the proper classes of binary quadratic forms
    of discriminant D0 = t^2 - 4 (M = ((al, be), (ga, de)) <-> (ga, de - al, -be)); each class is a
    cycle of reduced indefinite forms under the cycle operator rho; M^-1 corresponds to -f, properly
    equivalent (by S) to nu(a, b, c) = (-c, b, -a).  Trace t is reciprocal iff some cycle contains
    nu of one of its own forms.
  * the criterion of Theorem 7.4 in its parity form (7.14) is evaluated through Jacobi's two-square
    count r2(n) = 4 (d1(n) - d3(n)) on the relevant quantity n (t^2 - 4 for t odd, (t^2 - 4)/4 for
    t even), d_i counting the divisors = i mod 4 (divisor enumeration, no prime factorisation); n is
    never a square for t >= 3, so any representation has both legs non-zero (b != 0).  A "failure"
    is a trace where criterion and class-level reciprocity differ.
  * d, the squarefree part of t^2 - 4, is D0 / f^2 with f the largest integer whose square divides
    D0 (scanned down from isqrt(D0)).
  * the fundamental unit eps of the maximal order of Q(sqrt d) is the product of the complete
    quotients over one period of the continued fraction of the principal irrational omega_d
    ((1 + sqrt d)/2 for d = 1 mod 4, sqrt d otherwise), computed exactly in Q(sqrt d); N(eps) is
    read twice -- as (-1)^(period) and as the exact norm of the product.
  * the negative Pell equation x^2 - d y^2 = -1 is solvable iff the period of the continued
    fraction of sqrt d is odd (Legendre); cross-checked against N(eps) = -1 at every t.
  * the neighbouring reading (information): the same continued-fraction product for the principal
    irrational of discriminant D0 itself, i.e. the order Z[(t + sqrt(t^2 - 4))/2].
Exact integer / Fraction arithmetic; no randomness.
"""
import sys, time
from fractions import Fraction as Fr
from math import isqrt

T0 = time.time()
vals = []


def rec(label, printed, computed, verdict=None):
    if verdict is None:
        verdict = "REPRODUCES" if printed == computed else "DIFFERS"
    vals.append((label, printed, computed, verdict))
    print(f"  {label:<58} printed {str(printed):<26} computed {str(computed):<26} {verdict}")


# ---------------------------------------------------------------- reduced indefinite forms
def is_reduced(f, D, r):
    a, b, c = f
    # 0 < b < sqrt D  and  sqrt D - b < 2|a| < sqrt D + b   (all comparisons squared, r = isqrt(D))
    if not (0 < b <= r):
        return False
    A2 = 2 * abs(a)
    if not (A2 + b) ** 2 > D:
        return False
    return (A2 - b) <= 0 or (A2 - b) ** 2 < D


def reduced_forms(D):
    r = isqrt(D)
    out = set()
    for b in range(1, r + 1):
        if (b * b - D) % 4:
            continue
        N = (D - b * b) // 4              # a c = -N
        for a0 in range(1, N + 1):
            if N % a0:
                continue
            for a in (a0, -a0):
                f = (a, b, -N // a)
                assert f[1] ** 2 - 4 * f[0] * f[2] == D
                if is_reduced(f, D, r):
                    out.add(f)
    return out


def rho(f, D, r):
    a, b, c = f
    m = 2 * abs(c)
    lo = r - m + 1                       # b' in [r - 2|c| + 1, r], b' = -b mod 2|c|
    bp = lo + ((-b - lo) % m)
    assert lo <= bp <= r and (bp + b) % m == 0
    num = bp * bp - D
    assert num % (4 * c) == 0
    return (c, bp, num // (4 * c))


def cycles(D):
    r = isqrt(D)
    red = reduced_forms(D)
    seen, cyc = {}, []
    for f in sorted(red):
        if f in seen:
            continue
        C, g = [], f
        while g not in seen:
            assert g in red, ("rho left the reduced set", g)
            seen[g] = len(cyc)
            C.append(g)
            g = rho(g, D, r)
        assert g == f, "rho is not a permutation of the reduced forms"
        cyc.append(C)
    return cyc, seen


def nu(f):
    a, b, c = f
    return (-c, b, -a)


def reciprocal_by_classes(t):
    D = t * t - 4
    cyc, idx = cycles(D)
    recips = []
    for k, C in enumerate(cyc):
        g = nu(C[0])
        assert g in idx, "nu of a reduced form is reduced"
        if idx[g] == k:
            recips.append(k)
    return len(cyc), recips, cyc


def form_of(M):
    (al, be), (ga, de) = M
    return (ga, de - al, -be)


# ---------------------------------------------------------------- Jacobi's two-square count
def divisors(n):
    return [k for k in range(1, n + 1) if n % k == 0]


def r2(n):
    ds = divisors(n)
    return 4 * (sum(1 for k in ds if k % 4 == 1) - sum(1 for k in ds if k % 4 == 3))


def criterion_jacobi(t):
    n = t * t - 4 if t % 2 else (t * t - 4) // 4
    assert isqrt(n) ** 2 != n
    return r2(n) > 0


# ---------------------------------------------------------------- squarefree part, by largest square divisor
def kernel(D):
    for f in range(isqrt(D), 0, -1):
        if D % (f * f) == 0:
            return f, D // (f * f)


# ---------------------------------------------------------------- continued fractions
def floor_q(P, Q, r):
    """floor((P + sqrt D)/Q), r = isqrt(D), D non-square."""
    m = P + r
    return m // Q if Q > 0 else -(m // (-Q)) - 1


def cf_unit(D, P0, Q0):
    """Continued fraction of (P0 + sqrt D)/Q0 (Q0 | D - P0^2); returns (period, eps) with eps the
    product of the complete quotients over the first period, as (u, v) meaning u + v sqrt D."""
    assert (D - P0 * P0) % Q0 == 0
    r = isqrt(D)
    states, P, Q = [], P0, Q0
    pos = {}
    while (P, Q) not in pos:
        pos[(P, Q)] = len(states)
        states.append((P, Q))
        a = floor_q(P, Q, r)
        P = a * Q - P
        Q = (D - P * P) // Q
        assert (D - P * P) % (Q if Q else 1) == 0 and Q != 0
    i, j = pos[(P, Q)], len(states)
    eps = (Fr(1), Fr(0))
    for (Pk, Qk) in states[i:j]:
        w = (Fr(Pk, Qk), Fr(1, Qk))
        eps = (eps[0] * w[0] + D * eps[1] * w[1], eps[0] * w[1] + eps[1] * w[0])
    if eps[1] < 0:      # orient to eps > 1 (the product of complete quotients > 1 is positive)
        eps = (-eps[0], -eps[1])
    return j - i, eps


def norm(e, D):
    return e[0] * e[0] - D * e[1] * e[1]


def field_unit(d):
    P0, Q0 = (1, 2) if d % 4 == 1 else (0, 1)
    ell, e = cf_unit(d, P0, Q0)
    Ne = norm(e, d)
    assert Ne in (1, -1) and Ne == (-1) ** ell
    x, y = 2 * e[0], 2 * e[1]                 # eps = (x + y sqrt d)/2
    assert x.denominator == 1 and y.denominator == 1 and x > 0 and y > 0
    return ell, (int(x), int(y)), int(Ne)


def sqrt_period(D):
    ell, e = cf_unit(D, 0, 1)
    return ell, e


def order_unit(D0):
    P0 = D0 % 2
    ell, e = cf_unit(D0, P0, 2)
    Ne = norm(e, D0)
    assert Ne in (1, -1) and Ne == (-1) ** ell
    x, y = 2 * e[0], 2 * e[1]
    assert x.denominator == 1 and y.denominator == 1
    return ell, (int(x), int(y)), int(Ne)


print("RA-078b implementation B -- Proposition 7.8(b)'s scan, 3 <= t <= 60, by reduction theory and continued fractions")
print("python", sys.version.split()[0])
print()
print("   t    t^2-4    f    d  classes recipcls recip  r2(n) crit  per(w_d) eps=(x+y sqrt d)/2  N  per(sqrt d) negPell  order-unit N")
rows = []
for t in range(3, 61):
    D0 = t * t - 4
    f, d = kernel(D0)
    ncls, rc, cyc = reciprocal_by_classes(t)
    recip = len(rc) > 0
    n = D0 if t % 2 else D0 // 4
    crit = criterion_jacobi(t)
    ell, eps, N = field_unit(d)
    pell_per, _ = sqrt_period(d)
    npell = pell_per % 2 == 1
    assert npell == (N == -1), ("Legendre parity vs N(eps)", t)
    oell, ou, oN = order_unit(D0)
    rows.append(dict(t=t, D0=D0, f=f, d=d, ncls=ncls, rc=len(rc), recip=recip, r2=r2(n), crit=crit, ell=ell,
                     eps=eps, N=N, pper=pell_per, npell=npell, ou=ou, oN=oN, cyc=cyc))
    print(f"  {t:>3} {D0:>7} {f:>4} {d:>5} {ncls:>6} {len(rc):>7}   {str(recip):<5} {r2(n):>5}  {str(crit):<5} {ell:>5}   "
          f"{str(eps):<20} {N:+d}  {pell_per:>6}      {str(npell):<5}   {str(ou):<11} {oN:+d}")
print()
R = [r["t"] for r in rows if r["recip"]]
crit_fail = [r["t"] for r in rows if r["recip"] != r["crit"]]
eq_fail = [r["t"] for r in rows if r["recip"] != r["npell"]]
a_viol = [r["t"] for r in rows if r["npell"] and not r["recip"]]
ord_fail = [r["t"] for r in rows if r["recip"] != (r["oN"] == -1)]
print(f"  reciprocal traces 3..60, by classes ({len(R)}): {R}")
print(f"  control: reciprocal traces <= 40 = {[t for t in R if t <= 40]} (the set printed at l. 2354 and l. 2390)")
print(f"  criterion failures (class-level reciprocity vs Jacobi r2): {crit_fail}")
print(f"  equivalence failures, reciprocal vs x^2 - d y^2 = -1 solvable (field, d squarefree): {eq_fail}")
print(f"  norm -1 and not reciprocal (would contradict (a)): {a_viol}")
print(f"  Legendre parity (sqrt d) and the omega_d period parity agree at all {len(rows)} traces (asserted)")
print()
r15 = rows[15 - 3]
M = ((2, 5), (5, 13))
S, Si = ((0, -1), (1, 0)), ((0, 1), (-1, 0))


def mm(A, B):
    return tuple(tuple(sum(A[i][k] * B[k][j] for k in range(2)) for j in range(2)) for i in range(2))


Minv = ((M[1][1], -M[0][1]), (-M[1][0], M[0][0]))
fM = form_of(M)
cyc15, idx15 = cycles(221)
print("verdicts")
rec("the scan's range", (3, 60), (rows[0]["t"], rows[-1]["t"]))
rec("criterion of Thm 7.4: number of failures over the scan", 0, len(crit_fail))
rec("equivalence with negative Pell fails at t = 15", True, 15 in eq_fail)
rec("equivalence with negative Pell fails at t = 39", True, 39 in eq_fail)
rec("equivalence with negative Pell fails at t = 43", True, 43 in eq_fail)
rec("no fourth failing trace in 3..60 (the set is exactly)", [15, 39, 43], eq_fail)
rec("t = 15 is the first trace where they come apart (l. 205, 2440)", 15, min(eq_fail))
rec("(7.19) 221 = 13*17", 221, 13 * 17)
rec("(7.19) 221 = 5^2 + 14^2", 221, 5 ** 2 + 14 ** 2)
rec("(7.19) 221 = 11^2 + 10^2", 221, 11 ** 2 + 10 ** 2)
rec("(7.19) two representations, by Jacobi r2(221)/8", 2, r2(221) // 8)
rec("(7.20) det M = 26 - 25 = 1", (26, 25, 1), (M[0][0] * M[1][1], M[0][1] * M[1][0], M[0][0] * M[1][1] - M[0][1] * M[1][0]))
rec("(7.20) M has trace 15 and S M S^-1 = M^-1", (15, True), (M[0][0] + M[1][1], mm(mm(S, M), Si) == Minv))
rec("(7.20) M realised through the second rep. (2a-t)^2+(2b)^2", (11 ** 2, 10 ** 2),
    ((2 * M[0][0] - 15) ** 2, (2 * M[0][1]) ** 2))
rec("t = 15 is reciprocal (a class equal to its inverse)", True, r15["recip"])
rec("(7.21) eps_221 = (15 + sqrt 221)/2  [(x, y)]", (15, 1), r15["eps"])
rec("(7.21) N(eps_221) = (225 - 221)/4 = +1", (225, 221, 1), (15 * 15, 221, (15 * 15 - 221 * 1) // 4))
rec("(7.21) its sign from the CF period, (-1)^period", +1, (-1) ** r15["ell"])
rec("(7.21) x^2 - 221 y^2 = -1 not solvable (period of sqrt 221 odd?)", False, r15["npell"])
primes221 = [k for k in divisors(221) if k > 1 and divisors(k) == [1, k]]
rec("both prime factors of 221 are = 1 mod 4", [(13, 1), (17, 1)], [(p, p % 4) for p in primes221])
print()
print("information beside the verdicts (not printed values)")
print(f"  M = {M} <-> form {fM}; its reduced cycle at D = 221: "
      f"{[C for C in cyc15 if fM in C]} (nu-fixed: {nu(fM) == fM})")
print(f"  cycles at D = 221 ({len(cyc15)}): {cyc15}")
for t in (15, 39, 43):
    r = rows[t - 3]
    print(f"  t = {t}: t^2 - 4 = {r['D0']} = {r['f']}^2 * {r['d']}; {r['ncls']} classes of trace t, {r['rc']} reciprocal; "
          f"CF period of omega_d = {r['ell']}, eps = ({r['eps'][0]} + {r['eps'][1]} sqrt {r['d']})/2, N = {r['N']:+d}; "
          f"period of sqrt d = {r['pper']}")
print("  NEIGHBOURING READING -- the order Z[(t + sqrt(t^2-4))/2] (discriminant t^2 - 4), unit from the CF of its principal irrational:")
print(f"    norm -1 at t in {[r['t'] for r in rows if r['oN'] == -1]}; the order's unit is (t + sqrt(t^2-4))/2 at every other t: "
      f"{all(r['ou'] == (r['t'], 1) for r in rows if r['oN'] == 1)}")
print(f"    equivalence 'reciprocal <=> N(order unit) = -1' fails at {len(ord_fail)} traces: {ord_fail}")
print(f"    -> the three-trace claim holds for the maximal order of Q(sqrt d); on the order it would read {len(ord_fail)} failures")
n_ = len(vals)
r_ = sum(1 for x in vals if x[3] == "REPRODUCES")
d_ = sum(1 for x in vals if x[3].startswith("DIFFERS"))
u_ = sum(1 for x in vals if x[3].startswith("NOT DETERMINED"))
print(f"RA-078b impl-b: {n_} values · {r_} reproduce · {d_} differ · {u_} undetermined")
print(f"runtime: {time.time() - T0:.3f} s")
