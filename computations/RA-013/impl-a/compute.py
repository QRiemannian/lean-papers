#!/usr/bin/env python3
"""RA-013, implementation A (method 1): the oriented class counts by conductor -- the text of §2.2
after Table 2.2 and Remark 2.5 with (2.14) of The Root Atlas of the Modular Neighborhood (served
source B1-PUB.md sha256 4467dd95...a1dc5, lines 473-492) -- by REDUCED-FORM CYCLES.

Method: every cycle (proper class) of reduced forms of discriminant D = t^2 - 4 = f^2 D0 has a content
g; its primitive part has discriminant D/g^2 = (f/g)^2 D0, i.e. it sits at conductor d = f/g.  The
oriented class count is the number of cycles; sorting the cycles by d gives the conductor decomposition
directly.  Independently, h+(d^2 D0) is counted as the number of content-1 cycles of discriminant
d^2 D0 (its own reduced forms), and the per-conductor tallies are asserted equal to it (scaling a
primitive class of discriminant d^2 D0 by g = f/d is a bijection onto the content-g classes of D).
Exact integer arithmetic; no randomness.
"""
import os, sys, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formlib as F

T0 = time.time()
vals = []


def rec(label, printed, computed, verdict=None):
    if verdict is None:
        verdict = "REPRODUCES" if printed == computed else "DIFFERS"
    vals.append((label, printed, computed, verdict))
    print(f"  {label:<46} printed {str(printed):<14} computed {str(computed):<14} {verdict}")


def hplus(D):
    ci = F.ClassIndex(D)
    return sum(1 for i in range(len(ci)) if ci.content(i) == 1)


def by_conductor(t):
    """oriented count, {conductor d: number of cycles whose primitive part has discriminant d^2 D0}."""
    D = t * t - 4
    D0, f = F.fundamental_part(D)
    ci = F.ClassIndex(D)
    tally = {}
    for i in range(len(ci)):
        g = ci.content(i)
        assert f % g == 0, "a content not dividing the conductor"
        d = f // g
        assert D // (g * g) == d * d * D0
        tally[d] = tally.get(d, 0) + 1
    for d in F.divisors(f):
        assert tally.get(d, 0) == hplus(d * d * D0), ("conductor tally != h+(d^2 D0)", t, d)
    return len(ci), tally, D0, f, ci


print("RA-013 implementation A -- oriented classes by conductor, reduced-form cycles (exact integers)")
print("python", sys.version.split()[0])
print()
print("The general identity  oriented(t) = sum_{d | f} h+(d^2 D0)  over 3 <= t <= 12 (and, as a wider")
print("control not printed in the paper, over 3 <= t <= 60):")
for t in range(3, 61):
    n, tally, D0, f, _ = by_conductor(t)
    assert n == sum(hplus(d * d * D0) for d in F.divisors(f))
    if t <= 12:
        print(f"  t={t:>2} D={t*t-4:>4} = {f}^2*{D0:<4} oriented {n}  by conductor d: "
              + ", ".join(f"d={d}: {tally.get(d, 0)} = h+({d*d*D0})" for d in F.divisors(f)))
print("  identity holds at every t in 3..60 (asserted)")
# 'where f > 1 with f prime the oriented count exceeds h+(D) and the excess is h+(D0)'
prime_f = []
for t in range(3, 13):
    n, tally, D0, f, _ = by_conductor(t)
    if f > 1 and all(f % p for p in range(2, f)):
        prime_f.append(t)
        assert n - hplus(t * t - 4) == hplus(D0)
print(f"  traces t <= 12 with f > 1 prime: {prime_f}; at each, oriented - h+(D) = h+(D0) (asserted)")
print()

# printed instances, lines 475-478 and (2.14)
PRINT = {6: (3, 32, 2, 8, 1), 7: (3, 45, 2, 5, 1), 10: (6, 96, 4, 24, 2), 11: (3, 117, 2, 13, 1)}
for t, (pn, pD, phD, pD0, phD0) in PRINT.items():
    n, tally, D0, f, _ = by_conductor(t)
    rec(f"t={t}: oriented count", pn, n)
    rec(f"t={t}: h+({pD})", phD, hplus(pD))
    rec(f"t={t}: h+({pD0})", phD0, hplus(pD0))
    rec(f"t={t}: second discriminant is D0", pD0, D0)
    rec(f"t={t}: count = h+(D) + h+(D0)", pn, hplus(pD) + hplus(pD0))
print()
print("Remark 2.5")
for t, pc in zip((3, 4, 5, 6), (1, 2, 2, 3)):
    n, *_ = by_conductor(t)
    rec(f"oriented count at t={t}", pc, n)
n6, tally6, D06, f6, ci6 = by_conductor(6)
imp = [i for i in range(len(ci6)) if ci6.content(i) > 1]
rec("(2.14) 3 = h+(32) + h+(8) = 2 + 1", (3, 2, 1), (n6, hplus(32), hplus(8)))
rec("t=6: number of imprimitive classes", 1, len(imp))
g = ci6.content(imp[0])
prim_disc = 32 // (g * g)
print(f"      the imprimitive class: cycle {ci6.cyc[imp[0]][0]}, content {g}, primitive part of discriminant {prim_disc}")
rec("t=6: the imprimitive class sits over disc", 8, prim_disc)
rec("t=6: 8 is fundamental, 32 is not", (True, False),
    (F.fundamental_part(8) == (8, 1), F.fundamental_part(32) == (32, 1)))
print()
print("(lines 478-482, the recomputation record '32 checks', are carried by RA-012's program)")
n = len(vals)
r = sum(1 for v in vals if v[3] == "REPRODUCES")
dd = sum(1 for v in vals if v[3].startswith("DIFFERS"))
u = sum(1 for v in vals if v[3].startswith("NOT DETERMINED"))
print(f"RA-013 impl-a: {n} values · {r} reproduce · {dd} differ · {u} undetermined")
print(f"runtime: {time.time() - T0:.3f} s")
