#!/usr/bin/env python3
"""RA-027, implementation A (method 1): Example 3.7 (trace 6) of The Root Atlas of the Modular
Neighborhood (served source B1-PUB.md sha256 4467dd95...a1dc5, lines 960-975), by the REDUCED-FORM
CYCLES of discriminant 32.

  * (3.33): t + 2 = 8 = p n^2 with p squarefree -> (p, n), by the squarefree kernel.
  * the classes of discriminant 32: the cycles of reduced forms (formlib, exact integers); each
    printed reduced form is asserted reduced, of discriminant 32, and its cycle located; the three
    printed forms must fall in three different cycles and exhaust them.
  * content: gcd of the coefficients (a class invariant).
  * "descends from Gamma_0(2)+": read through Theorem 3.6 -- (a) a descending class has n | content,
    (b) every class with n | content descends.  This program decides the column by n | content and,
    for the class(es) with n | content, also RUNS the construction of the proof of (b) (Steps 1-4)
    and checks the element it builds: N = (1/sqrt p)[[pa, b], [pc, pd]], p a d - b c = 1, and N^2 has
    determinant 1, trace t, lower-left = 0 mod p, and fixed-point form n*(pc, p(d - a), -b) in the
    class.  It does not search Gamma_0(2)+ for descents of the other classes: their "no" rests on
    Theorem 3.6 (a).
Exact integer arithmetic; no randomness.
"""
import os, sys, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from math import gcd
import formlib as F

T0 = time.time()
vals = []


def rec(label, printed, computed, verdict=None):
    if verdict is None:
        verdict = "REPRODUCES" if printed == computed else "DIFFERS"
    vals.append((label, printed, computed, verdict))
    print(f"  {label:<48} printed {str(printed):<12} computed {str(computed):<12} {verdict}")


def egcd(a, b):
    if b == 0:
        return (a, 1, 0)
    g, s, t = egcd(b, a % b)
    return (g, t, s - (a // b) * t)


def construct_descent(Q, t, p, n):
    """Theorem 3.6 (b), Steps 1-4, for a form Q of discriminant t^2 - 4 with n | content(Q)."""
    q = (Q[0] // n, Q[1] // n, Q[2] // n)
    A, B, Cc = q
    # Step 1: coprime (x, y) with p | q(x, y): per prime l | p a local choice, glued by CRT
    primes = [l for l in range(2, p + 1) if p % l == 0 and all(l % k for k in range(2, l))]
    loc = []
    for l in primes:
        if (2 * A) % l:
            xy = (-B, 2 * A)
        elif A % l == 0:
            xy = (1, 0)
        else:                                   # l = 2, 2 does not divide A
            xy = (Cc, 1)
        assert (A * xy[0] ** 2 + B * xy[0] * xy[1] + Cc * xy[1] ** 2) % l == 0
        loc.append((l, xy))
    # CRT on each coordinate, then make the pair coprime (search the CRT lattice for a coprime lift)
    def crt(res):
        x, m = 0, 1
        for r, l in res:
            while x % l != r % l:
                x += m
            m *= l
        return x, m
    x0, m = crt([(xy[0], l) for l, xy in loc])
    y0, _ = crt([(xy[1], l) for l, xy in loc])
    found = None
    for i in range(0, 50):
        for j in range(0, 50):
            x, y = x0 + i * m, y0 + j * m
            if gcd(x, y) == 1 and (A * x * x + B * x * y + Cc * y * y) % p == 0:
                found = (x, y)
                break
        if found:
            break
    assert found
    x, y = found
    # Step 2: complete to a unimodular matrix ((x, u), (y, v)), x v - y u = 1
    g, s1, t1 = egcd(x, y)
    assert abs(g) == 1
    u, v = -t1 * g, s1 * g
    assert x * v - y * u == 1
    A2, B2, C2 = F.transform(q, ((x, u), (y, v)))
    assert A2 % p == 0 and B2 % p == 0
    # Step 3
    c, B1, b = A2 // p, B2 // p, -C2
    assert (n - B1) % 2 == 0
    a, d = (n - B1) // 2, (n + B1) // 2
    # Step 4
    assert p * a * d - b * c == 1
    N2 = ((p * a * a + b * c, b * n), (p * c * n, b * c + p * d * d))    # (3.21)
    assert F.det(N2) == 1 and F.tr(N2) == t and N2[1][0] % p == 0
    fixed = (p * c * n, p * n * (d - a), -b * n)                         # (3.22)
    assert fixed == F.form_of_matrix(N2)
    return (a, b, c, d), N2, fixed


print("RA-027 implementation A -- Example 3.7 by the reduced-form cycles of discriminant 32")
print("python", sys.version.split()[0])
print()
t = 6
D = t * t - 4
p = F.squarefree_kernel(t + 2)
n = F.isqrt((t + 2) // p)
assert p * n * n == t + 2
rec("(3.33) t + 2", 8, t + 2)
rec("(3.33) p", 2, p)
rec("(3.33) n", 2, n)
ci = F.ClassIndex(D)
print("  the cycles of reduced forms of discriminant 32:")
for i, (forms, gs) in enumerate(ci.cyc):
    print(f"    class {i}: {forms}  content {ci.content(i)}")
rec("number of classes of discriminant 32", 3, len(ci))
PRINTED = [((-4, 4, 1), 1, "no"), ((-2, 4, 2), 2, "yes"), ((-1, 4, 4), 1, "no")]
seen = []
for f, pc, pdesc in PRINTED:
    isred = F.is_reduced(f, D) and F.disc(f) == D
    i = ci.cls(f)
    seen.append(i)
    rec(f"{f}: reduced, discriminant 32", True, isred)
    rec(f"{f}: content", pc, ci.content(i))
    desc = "yes" if ci.content(i) % n == 0 else "no"
    rec(f"{f}: descends from Gamma_0(2)+ (n | content)", pdesc, desc)
    if desc == "yes":
        (a, b, c, d), N2, fixed = construct_descent(f, t, p, n)
        print(f"      Thm 3.6 (b) construction: (a,b,c,d) = {(a, b, c, d)}, N = (1/sqrt2)[[{p*a},{b}],[{p*c},{p*d}]],"
              f" N^2 = {N2}, fixed form {fixed} -> class {ci.cls(fixed)}")
        assert ci.cls(fixed) == i
rec("the three printed forms are three different classes", True, len(set(seen)) == 3 == len(ci))
rec("exactly one content is even", 1, sum(1 for i in range(len(ci)) if ci.content(i) % 2 == 0))
desc_classes = [i for i in range(len(ci)) if ci.content(i) % n == 0]
rec("exactly one class descends", 1, len(desc_classes))
sym = (-2, 4, 2)
rec("(-2,4,2) is symmetric (A = -C) and is that class", True,
    sym[0] == -sym[2] and ci.cls(sym) == desc_classes[0])
n_ = len(vals)
r_ = sum(1 for x in vals if x[3] == "REPRODUCES")
d_ = sum(1 for x in vals if x[3].startswith("DIFFERS"))
u_ = sum(1 for x in vals if x[3].startswith("NOT DETERMINED"))
print(f"RA-027 impl-a: {n_} values · {r_} reproduce · {d_} differ · {u_} undetermined")
print(f"runtime: {time.time() - T0:.3f} s")
