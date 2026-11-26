#!/usr/bin/env python3
"""RA-078b, implementation A (method 1): the scan sentence of Proposition 7.8(b) of The Root Atlas of
the Modular Neighborhood (served source B1-PUB.md sha256 4467dd95...a1dc5, lines 2426-2437, leaned on
at l. 205 and l. 2440-2441), by SEARCH.

Method 1, both halves:
  * reciprocity (the left side of Theorem 7.4, "some class of trace t threads the orbit of i") is
    decided by an explicit search for a symmetric matrix ((a, b), (b, t - a)) of determinant 1 in
    SL(2, Z) (Theorem 7.1 (iii)), i.e. a(t - a) - b^2 = 1, a over 0..t -- the search of the reused
    program check78.py (seat V2 of the QuadInt unit; copied beside this file, re-run);
  * the criterion of Theorem 7.4 is evaluated in its third, factorisation form (l. 2326-2327): no
    prime = 3 (mod 4) divides the relevant quantity of (7.14) to an odd power, the quantity being
    t^2 - 4 for t odd and (t^2 - 4)/4 for t even, factored by trial division.  A "failure" of the
    criterion at t is a trace where the two decisions differ (the paper's own check of Theorem 7.4,
    l. 2337-2338: "the exhaustive search ... with the factorisation criterion");
  * the fundamental unit eps of the maximal order of Q(sqrt d), d the squarefree part of t^2 - 4
    (trial division), is found as the least solution (x, y), y >= 1, of x^2 - d y^2 = +-4, eps =
    (x + y sqrt d)/2 -- the search of check78.py's fund(); N(eps) is the sign of the right-hand side;
  * the negative Pell equation x^2 - d y^2 = -1: when N(eps) = -1 a solution is exhibited (eps or
    eps^3, computed exactly, lies in Z[sqrt d]); when N(eps) = +1 it is unsolvable because every
    unit of the maximal order is +-eps^k, of norm +1, and a solution would be such a unit of norm -1.
    A bounded search up to the y-coordinate of eps^3 is run beside it as a corroboration.
  * the neighbouring reading (information, not a verdict): the order Z[(t + sqrt(t^2 - 4))/2] of
    discriminant D0 = t^2 - 4, its fundamental unit the least (x, y), y >= 1, of x^2 - D0 y^2 = +-4
    (re-run of the reused program order78.py beside it).
Exact integer / Fraction arithmetic; no randomness.
"""
import os, sys, time, io, runpy, contextlib
from fractions import Fraction as Fr
from math import isqrt

HERE = os.path.dirname(os.path.abspath(__file__))
T0 = time.time()
vals = []


def rec(label, printed, computed, verdict=None):
    if verdict is None:
        verdict = "REPRODUCES" if printed == computed else "DIFFERS"
    vals.append((label, printed, computed, verdict))
    print(f"  {label:<58} printed {str(printed):<26} computed {str(computed):<26} {verdict}")


def is_sq(n):
    return n >= 0 and isqrt(n) ** 2 == n


def factor(n):
    """trial division: {p: e}"""
    out, p, m = {}, 2, n
    while p * p <= m:
        while m % p == 0:
            out[p] = out.get(p, 0) + 1
            m //= p
        p += 1
    if m > 1:
        out[m] = out.get(m, 0) + 1
    return out


def kernel(n):
    """n = f^2 d, d squarefree, from the factorisation"""
    f = d = 1
    for p, e in factor(n).items():
        f *= p ** (e // 2)
        d *= p ** (e % 2)
    assert f * f * d == n
    return f, d


def symmetric_witness(t):
    """a(t - a) - b^2 = 1, b != 0: a symmetric SL(2,Z) matrix of trace t (Thm 7.1 (iii))."""
    for a in range(0, t + 1):
        r = a * (t - a) - 1
        if r > 0 and is_sq(r):
            b = isqrt(r)
            M = ((a, b), (b, t - a))
            assert M[0][0] * M[1][1] - M[0][1] * M[1][0] == 1 and M[0][0] + M[1][1] == t
            return M
    return None


def criterion_factorisation(t):
    """Theorem 7.4, third form: no prime = 3 mod 4 to an odd power in the relevant quantity (7.14)."""
    q = t * t - 4 if t % 2 else (t * t - 4) // 4
    return all(not (p % 4 == 3 and e % 2 == 1) for p, e in factor(q).items())


def least_unit(D):
    """least (x, y), x, y >= 1, with x^2 - D y^2 = +-4  -> ((x, y), sign)."""
    y = 1
    while True:
        for s in (-4, 4):
            v = D * y * y + s
            if v > 0 and is_sq(v):
                return (isqrt(v), y), (-1 if s == -4 else +1)
        y += 1


def qmul(u, v, d):
    return (u[0] * v[0] + d * u[1] * v[1], u[0] * v[1] + u[1] * v[0])


def neg_pell(d, eps, sign):
    """(solvable, witness) for x^2 - d y^2 = -1, with the corroborating bounded search."""
    e1 = (Fr(eps[0], 2), Fr(eps[1], 2))
    e3 = qmul(qmul(e1, e1, d), e1, d)
    assert e3[0].denominator == 1 and e3[1].denominator == 1   # eps^3 lies in Z[sqrt d]
    Y = int(e3[1])
    found = None
    for y in range(1, Y + 1):
        if is_sq(d * y * y - 1):
            found = (isqrt(d * y * y - 1), y)
            break
    if sign == -1:
        w = e1 if (e1[0].denominator == 1 and e1[1].denominator == 1) else e3
        x, y = int(w[0]), int(w[1])
        assert x * x - d * y * y == -1
        assert found is not None and found[1] <= y
        return True, (x, y)
    assert found is None
    return False, None


print("RA-078b implementation A -- Proposition 7.8(b)'s scan, 3 <= t <= 60, by search")
print("python", sys.version.split()[0])
print()
print("   t    t^2-4    f    d   d%8  recip  crit   eps=(x+y sqrt d)/2  N(eps)  negPell  order-unit (x,y) N")
rows = []
for t in range(3, 61):
    D0 = t * t - 4
    f, d = kernel(D0)
    W = symmetric_witness(t)
    recip = W is not None
    crit = criterion_factorisation(t)
    eps, N = least_unit(d)
    if d % 4 != 1:
        assert eps[0] % 2 == 0 and eps[1] % 2 == 0
    npell, npw = neg_pell(d, eps, N)
    assert npell == (N == -1)
    ou, oN = least_unit(D0)
    rows.append(dict(t=t, D0=D0, f=f, d=d, recip=recip, W=W, crit=crit, eps=eps, N=N,
                     npell=npell, npw=npw, ou=ou, oN=oN))
    print(f"  {t:>3} {D0:>7} {f:>4} {d:>5} {d % 8:>4}  {str(recip):<5}  {str(crit):<5}  {str(eps):<18}  {N:>+3}    "
          f"{str(npell):<5}    {str(ou):<12} {oN:+d}")
print()
R = [r["t"] for r in rows if r["recip"]]
crit_fail = [r["t"] for r in rows if r["recip"] != r["crit"]]
eq_fail = [r["t"] for r in rows if r["recip"] != r["npell"]]
a_viol = [r["t"] for r in rows if r["npell"] and not r["recip"]]
ord_fail = [r["t"] for r in rows if r["recip"] != (r["oN"] == -1)]
print(f"  reciprocal traces 3..60 ({len(R)}): {R}")
print(f"  criterion failures (search vs factorisation): {crit_fail}")
print(f"  equivalence failures, reciprocal vs x^2 - d y^2 = -1 solvable (field, d squarefree): {eq_fail}")
print(f"  of these, reciprocal and not norm -1: {[t for t in eq_fail if rows[t-3]['recip']]}; "
      f"norm -1 and not reciprocal (would contradict (a)): {a_viol}")
print(f"  negative Pell witnesses (N(eps) = -1): {[(r['t'], r['d'], r['npw']) for r in rows if r['npell']]}")
print()
r15 = rows[15 - 3]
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
M = ((2, 5), (5, 13))
rec("(7.20) det M = 26 - 25 = 1", (26, 25, 1), (M[0][0] * M[1][1], M[0][1] * M[1][0], M[0][0] * M[1][1] - M[0][1] * M[1][0]))
rec("(7.20) M has trace 15 and is symmetric", (15, True), (M[0][0] + M[1][1], M[0][1] == M[1][0]))
rec("(7.20) M realised through the second rep. (2a-t)^2+(2b)^2", (11 ** 2, 10 ** 2),
    ((2 * M[0][0] - 15) ** 2, (2 * M[0][1]) ** 2))
rec("t = 15 is reciprocal (search finds a symmetric matrix)", True, r15["recip"])
rec("(7.21) eps_221 = (15 + sqrt 221)/2  [(x, y)]", (15, 1), r15["eps"])
rec("(7.21) N(eps_221) = (225 - 221)/4 = +1", (225, 221, 1), (15 * 15, 221, (15 * 15 - 221 * 1) // 4))
rec("(7.21) its sign from the least-solution search", +1, r15["N"])
rec("(7.21) x^2 - 221 y^2 = -1 not solvable", False, r15["npell"])
rec("both prime factors of 221 are = 1 mod 4", [(13, 1), (17, 1)], [(p, p % 4) for p in sorted(factor(221))])
print()
print("information beside the verdicts (not printed values)")
for t in (15, 39, 43):
    r = rows[t - 3]
    print(f"  t = {t}: t^2 - 4 = {r['D0']} = {r['f']}^2 * {r['d']}, d = {factor(r['d'])}, "
          f"symmetric witness {r['W']}, eps = ({r['eps'][0]} + {r['eps'][1]} sqrt {r['d']})/2, N(eps) = {r['N']:+d}")
print(f"  NEIGHBOURING READING -- the order Z[(t + sqrt(t^2-4))/2] (discriminant t^2 - 4), its fundamental unit:")
print(f"    norm -1 at t in {[r['t'] for r in rows if r['oN'] == -1]}; the order's unit is (t + sqrt(t^2-4))/2 itself "
      f"(norm +1) at every other t: {all(r['ou'] == (r['t'], 1) for r in rows if r['oN'] == 1)}")
print(f"    equivalence 'reciprocal <=> N(order unit) = -1' fails at {len(ord_fail)} traces: {ord_fail}")
print(f"    -> the three-trace claim holds for the maximal order of Q(sqrt d); on the order it would read {len(ord_fail)} failures")
print()
print("  re-run of the reused programs (copied beside this file), their own output:")
outs = {}
for name in ("check78.py", "order78.py"):
    buf = io.StringIO()
    with contextlib.redirect_stdout(buf):
        runpy.run_path(os.path.join(HERE, name), run_name="__main__")
    outs[name] = buf.getvalue().splitlines()
    for ln in outs[name]:
        print(f"    {name} | {ln}")
exp = [(r["t"], r["d"], True, 4) for r in rows if r["recip"] and r["N"] == +1]
assert outs["check78.py"][0] == "fails(field reading): " + str(exp)
assert outs["order78.py"][0] == f"order-reading failures: {ord_fail} {len(ord_fail)}"
for ln, t in zip(outs["check78.py"][1:4], (15, 39, 43)):
    r = rows[t - 3]
    assert ln.split()[0] == str(t) and f"fund= ({r['eps'][0]}, {r['eps'][1]}, 4)" in ln
print("  check78.py's failure list and units, and order78.py's failure list, equal this program's (asserted)")
n_ = len(vals)
r_ = sum(1 for x in vals if x[3] == "REPRODUCES")
d_ = sum(1 for x in vals if x[3].startswith("DIFFERS"))
u_ = sum(1 for x in vals if x[3].startswith("NOT DETERMINED"))
print(f"RA-078b impl-a: {n_} values · {r_} reproduce · {d_} differ · {u_} undetermined")
print(f"runtime: {time.time() - T0:.3f} s")
