#!/usr/bin/env python3
"""RA-105c, implementation A (method 1): the table beneath Theorem 10.5 (t = 3..12), its
Verification, Remark 10.4 and Remark 10.6, of The Root Atlas of the Modular Neighborhood (served
source B1-PUB.md sha256 4467dd95...a1dc5, lines 3346-3400), by REDUCED-FORM CYCLES PER TRACE.

For each trace t the classes are the cycles of reduced forms of discriminant t^2 - 4 (formlib):
  * h+(t^2 - 4)  = the cycles of content 1 (classes of primitive forms);
  * all classes  = all cycles (classes counted with orientation);
  * primitive    = the cycles whose class is ELEMENT-primitive (not a proper power).  Read off the cycle
                   itself: going once round the cycle gives the generator G of the stabiliser of the
                   class's axis; the class is primitive iff |tr G| = t, and otherwise M = +-G^k with
                   k >= 2 is asserted by multiplying out.
Internal cross-check, independent of the automorph: the cyclic RL word of the class (read off a
positive representative) is a proper power of a shorter word iff the class is non-primitive (asserted
at every class).  The power-trace recursion (10.5) is not used.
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
    print(f"  {label:<44} printed {str(printed):<34} computed {str(computed):<34} {verdict}")


def census(t):
    ci = F.ClassIndex(t * t - 4)
    hp = sum(1 for i in range(len(ci)) if ci.content(i) == 1)
    prim, nonprim = [], []
    for i in range(len(ci)):
        G = ci.automorph(i)
        s = abs(F.tr(G))
        w = F.class_word(ci, i, t)
        M = F.matrix_of_form(ci.cyc[i][0][0], t)
        if s == t:
            assert F.mmul(G, G) != M
            prim.append(i)
            assert not F.is_proper_power(w)
        else:
            Gp = G if F.tr(G) > 0 else tuple(tuple(-x for x in r) for r in G)
            k = next(k for k in range(2, 60) if F.mpow(Gp, k) in (M, F.minv(M)))
            nonprim.append((i, s, k, w))
            assert F.is_proper_power(w)
    return len(ci), hp, len(prim), nonprim


print("RA-105c implementation A -- h+, all classes and primitive classes, t = 3..12, by reduced-form cycles")
print("python", sys.version.split()[0])
print()
P_H = [1, 2, 2, 2, 2, 4, 2, 4, 2, 4]
P_ALL = [1, 2, 2, 3, 3, 4, 2, 6, 3, 4]
P_PRIM = [1, 2, 2, 3, 2, 4, 2, 6, 3, 4]
H, ALL, PRIM, NONP = [], [], [], {}
print(f"  {'t':>3} {'h+':>4} {'all':>4} {'prim':>5}   non-primitive classes (class, root trace s, power k, word)")
for t in range(3, 13):
    n, hp, pr, nonp = census(t)
    H.append(hp); ALL.append(n); PRIM.append(pr)
    if nonp:
        NONP[t] = nonp
    print(f"  {t:>3} {hp:>4} {n:>4} {pr:>5}   " + "; ".join(f"class {i}: s={s}, k={k}, {F.pretty_word(w)}"
                                                    for i, s, k, w in nonp))
print()
for t, a, b, c, ph, pa, pp in zip(range(3, 13), H, ALL, PRIM, P_H, P_ALL, P_PRIM):
    rec(f"t={t}: h+(t^2-4)", ph, a)
    rec(f"t={t}: all classes", pa, b)
    rec(f"t={t}: primitive", pp, c)
print()
rec("primitive differs from all at exactly one trace", 1, sum(1 for a, c in zip(ALL, PRIM) if a != c))
rec("Rem 10.4: h+ and primitive disagree at", [6, 10, 11],
    [t for t, a, c in zip(range(3, 13), H, PRIM) if a != c])
rec("Rem 10.6: traces carrying a non-primitive class", [7], sorted(NONP))
i, s, k, w = NONP[7][0]
rec("(10.7) the root: tr A = 3, tr(A^2) = 3^2 - 2 = 7", (3, 2, 7), (s, k, s * s - 2))
D0, f = F.fundamental_part(7 * 7 - 4)
rec("(10.8) t^2 - 4 = 45 = 3^2 * 5", 45, 7 * 7 - 4)
rec("(10.8) D0", 5, D0)
rec("(10.8) f", 3, f)
n_ = len(vals)
r_ = sum(1 for x in vals if x[3] == "REPRODUCES")
d_ = sum(1 for x in vals if x[3].startswith("DIFFERS"))
u_ = sum(1 for x in vals if x[3].startswith("NOT DETERMINED"))
print(f"RA-105c impl-a: {n_} values · {r_} reproduce · {d_} differ · {u_} undetermined")
print(f"runtime: {time.time() - T0:.3f} s")
