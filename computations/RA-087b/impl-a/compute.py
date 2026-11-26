#!/usr/bin/env python3
"""RA-087b, implementation A (method 1): the class-census table in the Verification of Theorem 8.1
(t = 3..6) of The Root Atlas of the Modular Neighborhood (served source B1-PUB.md sha256
4467dd95...a1dc5, lines 2647-2679; the table at 2671-2676), by REDUCED FORMS OF DISCRIMINANT t^2 - 4.

  * classes: the conjugacy classes of trace t of SL(2,Z) -- equivalently the hyperbolic classes of
    PSL(2,Z) with |trace| t -- are the cycles of reduced forms of discriminant t^2 - 4 (formlib);
  * cyclic word: the matrix of a reduced form of the cycle with first coefficient > 0 has all entries
    positive; it is factored uniquely in R = [[1,1],[0,1]] and L = [[1,0],[1,1]] (the letters of §7.2
    and §8.2) and the word is taken up to rotation;
  * unoriented closed geodesics: classes up to inversion; the inverse class is the class of the
    negated form (M^-1 <-> -Q).  A class equal to its inverse is "reciprocal" (§7.1); two classes
    exchanged by inversion are an "inverse pair".
Internal cross-check: the word read off each cycle is multiplied back out and its fixed-point form is
reduced and located -- it must land in the same cycle; and the reciprocal classes are asserted to be
exactly the cycles carrying a symmetric-shape form (A, B, -A) (Theorem 7.1 (ii) <=> (iii)).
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
    print(f"  {label:<36} printed {str(printed):<34} computed {str(computed):<34} {verdict}")


# the print (lines 2673-2676); words written out letter by letter, compared up to rotation
PRINT = {
    3: (["RL"], 1, 1, ["reciprocal"]),
    4: (["RRL", "RLL"], 2, 1, ["inverse pair"]),
    5: (["RRRL", "RLLL"], 2, 1, ["inverse pair"]),
    6: (["RRRRL", "RLLLL", "RRLL"], 3, 2, ["inverse pair", "reciprocal"]),
}

print("RA-087b implementation A -- the class census t = 3..6 by reduced forms of discriminant t^2 - 4")
print("python", sys.version.split()[0])
print()
for t, (pw, pn, pu, plab) in PRINT.items():
    D = t * t - 4
    ci = F.ClassIndex(D)
    words = []
    for i in range(len(ci)):
        w = F.class_word(ci, i, t)
        W = F.word_matrix(w)
        assert F.tr(W) == t and ci.cls(F.form_of_matrix(W)) == i      # the word lands back in its cycle
        words.append(w)
    inv = [ci.inverse_class(i) for i in range(len(ci))]
    recip = [i for i in range(len(ci)) if inv[i] == i]
    assert recip == [i for i in range(len(ci)) if ci.has_symmetric_shape(i)]
    orbits = sorted({tuple(sorted({i, inv[i]})) for i in range(len(ci))})
    labels = sorted("reciprocal" if len(o) == 1 else "inverse pair" for o in orbits)
    print(f"t = {t}: D = {D}")
    for i in range(len(ci)):
        print(f"    class {i}: cycle {ci.cyc[i][0]}  word {F.pretty_word(words[i])}  inverse class {inv[i]}")
    rec(f"t={t}: cyclic words", sorted(F.canonical_cyclic(w) for w in pw), sorted(words))
    rec(f"t={t}: classes", pn, len(ci))
    rec(f"t={t}: unoriented closed geodesics", pu, len(orbits))
    rec(f"t={t}: their kinds", sorted(plab), labels)
n_ = len(vals)
r_ = sum(1 for x in vals if x[3] == "REPRODUCES")
d_ = sum(1 for x in vals if x[3].startswith("DIFFERS"))
u_ = sum(1 for x in vals if x[3].startswith("NOT DETERMINED"))
print(f"RA-087b impl-a: {n_} values · {r_} reproduce · {d_} differ · {u_} undetermined")
print(f"runtime: {time.time() - T0:.3f} s")
