#!/usr/bin/env python3
"""RA-075, implementation A (method 1): §7.2, (7.16) and the traces t = 7 and t = 34, of The Root
Atlas of the Modular Neighborhood (served source B1-PUB.md sha256 4467dd95...a1dc5, lines 2357-2375),
by a THREADING SEARCH OVER REDUCED FORMS.

For each SL(2,Z)-conjugacy class of trace t (= a cycle of reduced forms of discriminant t^2 - 4, see
formlib) the program decides "threads the orbit of i" by Theorem 7.1 (iii): the class contains a
symmetric matrix ((a, b), (b, d)), i.e. the cycle carries a form (A, B, -A).  It cross-checks each
decision against Theorem 7.1 (ii): the class equals the class of its inverse (the negated form).
For every threading class it then reads the primitive root off the cycle: going once round the cycle
gives the generator of the class's stabiliser (an automorph); its |trace| s and the relation
M = +-(generator)^k identify the class as a k-th power of a class of trace s.  The root class is
located among the classes of trace s, and its RL word is read off a positive representative (the
matrix of a reduced form with first coefficient > 0, factored in R = [[1,1],[0,1]], L = [[1,0],[1,1]]).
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
    print(f"  {label:<58} printed {str(printed):<16} computed {str(computed):<16} {verdict}")


def threading_classes(t):
    ci = F.ClassIndex(t * t - 4)
    thr = [i for i in range(len(ci)) if ci.has_symmetric_shape(i)]
    assert thr == [i for i in range(len(ci)) if ci.inverse_class(i) == i], "Thm 7.1 (ii) vs (iii)"
    return ci, thr


def root_of(ci, i, t):
    """(s, k, root class index at trace s, its ClassIndex) with M = +-G^k, G the cycle generator."""
    G = ci.automorph(i)
    if F.tr(G) < 0:
        G = tuple(tuple(-x for x in r) for r in G)
    s = F.tr(G)
    M = F.matrix_of_form(ci.cyc[i][0][0], t)
    k = None
    P = F.I2
    for kk in range(1, 50):
        P = F.mmul(P, G)
        if P == M or P == F.minv(M):
            k = kk
            break
    assert k is not None
    if P == F.minv(M):
        G = F.minv(G)            # orient the generator along M
        assert F.mpow(G, k) == M
    cs = F.ClassIndex(s * s - 4)
    j = cs.cls(F.form_of_matrix(G))
    return s, k, j, cs


print("RA-075 implementation A -- t = 7 and t = 34: threading search over reduced forms")
print("python", sys.version.split()[0])
print()
EXPECT = {7: (3, "LR", ((1, 0), (1, 1)), "(LR)^2"), 34: (6, "LLRR", None, "(L^2R^2)^2")}
for t, n_p, word_p in ((7, 3, "LR"), (34, 6, "LLRR")):
    D = t * t - 4
    p = F.squarefree_kernel(t + 2)
    n = F.isqrt((t + 2) // p)
    print(f"t = {t}:  t^2 - 4 = {D},  t - 2 = {t - 2},  t + 2 = {t + 2} = {p}*{n}^2")
    rec(f"t={t}: (7.16) t^2 - 4 = (t - 2) n^2 with n^2 = t + 2", (D, n_p), ((t - 2) * n * n, n))
    rec(f"t={t}: level p of (3.4) (the p = 1 branch)", 1, p)
    ci, thr = threading_classes(t)
    print(f"    classes of trace {t}: {len(ci)};  threading (symmetric-shape cycle): {thr}")
    for i in range(len(ci)):
        print(f"      class {i}: content {ci.content(i)}, word {F.pretty_word(F.class_word(ci, i, t))}, "
              f"symmetric-shape forms {[f for f in ci.cyc[i][0] if f[2] == -f[0]]}")
    rec(f"t={t}: the criterion of Thm 7.4 is met (some class threads)", True, len(thr) > 0)
    squares = []
    for i in thr:
        s, k, j, cs = root_of(ci, i, t)
        rw = F.class_word(cs, j, s)
        w = F.class_word(ci, i, t)
        print(f"    threading class {i}: = (class {j} of trace {s})^{k};  root word {F.pretty_word(rw)};"
              f"  class word {F.pretty_word(w)};  root reciprocal: {cs.inverse_class(j) == j}")
        assert w == F.canonical_cyclic(rw * k)
        squares.append((s, k, rw))
    rec(f"t={t}: every threading class is the square of a trace-{n_p} class", True,
        all(s == n_p and k == 2 for s, k, rw in squares))
    rec(f"t={t}: number of threading classes", 1, len(thr))
    rec(f"t={t}: the root's word (cyclic)", F.canonical_cyclic(word_p),
        squares[0][2] if len(squares) == 1 else [x[2] for x in squares])
print()
LR = F.mmul(F.L, F.R)
for t, W, name in ((7, F.mpow(LR, 2), "(LR)^2"),
                   (34, F.mpow(F.mmul(F.mmul(F.L, F.L), F.mmul(F.R, F.R)), 2), "(L^2R^2)^2")):
    ci, thr = threading_classes(t)
    print(f"  {name} = {W}")
    rec(f"{name}: trace", t, F.tr(W))
    rec(f"{name}: symmetric and in the threading class", True,
        W[0][1] == W[1][0] and ci.cls(F.form_of_matrix(W)) in thr)
rec("trace of the root, s^2 - 2 = t at s = 3, 6", (7, 34), (3 * 3 - 2, 6 * 6 - 2))
n_ = len(vals)
r_ = sum(1 for x in vals if x[3] == "REPRODUCES")
d_ = sum(1 for x in vals if x[3].startswith("DIFFERS"))
u_ = sum(1 for x in vals if x[3].startswith("NOT DETERMINED"))
print(f"RA-075 impl-a: {n_} values · {r_} reproduce · {d_} differ · {u_} undetermined")
print(f"runtime: {time.time() - T0:.3f} s")
