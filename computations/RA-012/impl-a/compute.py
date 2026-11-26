#!/usr/bin/env python3
"""RA-012, implementation A (method 1): Table 2.2 of The Root Atlas of the Modular Neighborhood
(served source B1-PUB.md sha256 4467dd95...a1dc5, lines 435-482) and the symmetric representatives
(2.13), recomputed by REDUCED-FORM CYCLES of binary quadratic forms.

  * D = t^2 - 4, D0 and f from the squarefree kernel (D = f^2 D0, (2.12)); field = Q(sqrt(kernel)).
  * h+(D)    = the number of cycles of reduced indefinite forms of discriminant D with content 1
               (narrow class number = proper classes of primitive forms).
  * oriented = the number of cycles of reduced forms of discriminant D of ANY content = the number of
               SL(2,Z)-conjugacy classes of trace t (form <-> matrix, see formlib), i.e. the number of
               oriented closed geodesics of trace t on X(1).
  * eps      = the fundamental unit of Q(sqrt D0): from the automorph obtained by going once round the
               cycle of the principal form of discriminant D0 (|trace| = Tr(eps+), eps+ the least
               totally positive unit), N(eps) = -1 iff the principal form is properly equivalent to its
               negative; cross-checked against the continued fraction of the ring generator (cflib).
  * S-rec    = some class of trace t contains a symmetric matrix (Thm 7.1 (iii)); in forms: some
               cycle carries a form (A, B, -A).  Cross-checked against Thm 7.1 (ii) (class = inverse
               class, the inverse class being the class of the negated form).
  * t = 0, 1 (D < 0): positive-definite reduced forms (|b| <= a <= c); the automorph count
               (solutions of x^2 - D y^2 = 4) shows the unit group is finite.
Exact integer arithmetic throughout; no floating point; no randomness.
"""
import os, sys, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formlib as F
import cflib as C

T0 = time.time()
vals = []          # (label, printed, computed, verdict)


def rec(label, printed, computed, verdict=None):
    if verdict is None:
        verdict = "REPRODUCES" if printed == computed else "DIFFERS"
    vals.append((label, printed, computed, verdict))
    print(f"  {label:<34} printed {str(printed):<22} computed {str(computed):<22} {verdict}")


# ---- the print, transcribed from B1-PUB.md lines 449-463 (eps as (u, v) in (u + v sqrt(D0))/2;
#      field as the squarefree d of Q(sqrt d); '-' cells are not values and are not transcribed)
FIN = "finite"
PRINT = {
    # t: (D, D0, f, field_d, hplus, oriented, eps, Neps, Srec)
    0: (-4, -4, 1, -1, 1, 1, FIN, None, "no"),
    1: (-3, -3, 1, -3, 1, 1, FIN, None, "no"),
    2: (0, None, None, None, None, "inf", None, None, None),
    3: (5, 5, 1, 5, 1, 1, (1, 1), -1, "yes"),          # phi
    4: (12, 12, 1, 3, 2, 2, (4, 1), +1, "no"),         # 2 + sqrt3 = (4 + sqrt12)/2
    5: (21, 21, 1, 21, 2, 2, (5, 1), +1, "no"),        # (5 + sqrt21)/2
    6: (32, 8, 2, 2, 2, 3, (2, 1), -1, "yes"),         # 1 + sqrt2 = (2 + sqrt8)/2
    7: (45, 5, 3, 5, 2, 3, (1, 1), -1, "yes"),         # phi
    8: (60, 60, 1, 15, 4, 4, (8, 1), +1, "no"),        # 4 + sqrt15 = (8 + sqrt60)/2
    9: (77, 77, 1, 77, 2, 2, (9, 1), +1, "no"),        # (9 + sqrt77)/2
    10: (96, 24, 2, 6, 4, 6, (10, 2), +1, "no"),       # 5 + 2 sqrt6 = (10 + 2 sqrt24)/2
    11: (117, 13, 3, 13, 2, 3, (3, 1), -1, "yes"),     # (3 + sqrt13)/2
    12: (140, 140, 1, 35, 4, 4, (12, 1), +1, "no"),    # 6 + sqrt35 = (12 + sqrt140)/2
}
PRINT_213 = {3: ((1, 1), (1, 2)), 6: ((1, 2), (2, 5)), 7: ((2, 3), (3, 5)), 11: ((1, 3), (3, 10))}

print("RA-012 implementation A -- Table 2.2 and (2.13) by reduced-form cycles (exact integers)")
print("python", sys.version.split()[0])
print()

srec_computed = {}
equiv_checks = 0
for t in range(0, 13):
    D = t * t - 4
    pD, pD0, pf, pfield, ph, por, peps, pN, psrec = PRINT[t]
    print(f"t = {t}")
    rec(f"t={t} D", pD, D)
    if t == 2:
        # parabolic: forms of discriminant 0. T^n <-> the form (0, 0, -n); content is a class
        # invariant, so the classes of (0,0,-1), (0,0,-2), ... are pairwise distinct.
        fam = [F.form_of_matrix(F.mpow(F.R, n)) for n in range(1, 51)]
        assert all(F.disc(f) == 0 for f in fam)
        conts = [F.content(f) for f in fam]
        assert conts == list(range(1, 51))
        rec("t=2 oriented", "inf", f">=50 exhibited", "NOT DETERMINED (an infinite count is argued, not "
            "enumerated: T^n <-> (0,0,-n), content n, n = 1..50 pairwise distinct classes)")
        continue
    D0, f = F.fundamental_part(D)
    d = F.squarefree_kernel(D)
    rec(f"t={t} D0", pD0, D0)
    rec(f"t={t} f", pf, f)
    rec(f"t={t} field Q(sqrt d), d", pfield, d)
    if D < 0:
        red = F.reduced_definite_forms(D)
        hp = sum(1 for g in red if F.content(g) == 1)
        rec(f"t={t} h+(D) [pos. definite]", ph, hp)
        rec(f"t={t} oriented [pos. definite]", por, len(red))
        auts = [(x, y) for x in range(-2, 3) for y in range(-2, 3) if x * x - D * y * y == 4]
        rec(f"t={t} eps (unit group)", FIN, FIN if len(auts) < 10 else "?",
            None)
        print(f"      automorphs x^2 - ({D}) y^2 = 4: {len(auts)} solutions -> unit group of order {len(auts)}")
        # a symmetric-shape form (A, B, -A) has discriminant B^2 + 4A^2 >= 0: none at D < 0
        rec(f"t={t} S-rec", psrec, "no")
        continue
    ci = F.ClassIndex(D)
    equiv_checks += F.check_equivariance(ci, t, F.CONJUGATORS)
    hp = sum(1 for i in range(len(ci)) if ci.content(i) == 1)
    rec(f"t={t} h+(D)", ph, hp)
    rec(f"t={t} oriented", por, len(ci))
    # eps from the principal cycle of discriminant D0
    b0 = D0 % 2
    P = (1, b0, (b0 * b0 - D0) // 4)
    c0 = F.ClassIndex(D0)
    pc = c0.cls(P)
    A = c0.automorph(pc)
    x = abs(F.tr(A))
    y2 = (x * x - 4) // D0
    assert (x * x - 4) % D0 == 0 and F.is_square(y2)
    neg_one = (c0.cls(F.neg(P)) == pc)
    if neg_one:
        u = F.isqrt(x - 2)
        assert u * u == x - 2
        v2 = (u * u + 4) // D0
        assert (u * u + 4) % D0 == 0 and F.is_square(v2)
        v, N = F.isqrt(v2), -1
    else:
        u, v, N = x, F.isqrt(y2), +1
    cu, cv, cN, _ = C.fundamental_unit(D0)
    assert (cu, cv, cN) == (u, v, N), ("cycle and continued fraction disagree", t, (u, v, N), (cu, cv, cN))
    rec(f"t={t} eps (u,v)", peps, (u, v))
    rec(f"t={t} N(eps)", pN, N)
    sym = [i for i in range(len(ci)) if ci.has_symmetric_shape(i)]
    recip = [i for i in range(len(ci)) if ci.inverse_class(i) == i]
    assert sym == recip, ("Thm 7.1 (ii) vs (iii) disagree", t)
    srec_computed[t] = sym
    rec(f"t={t} S-rec", psrec, "yes" if sym else "no")

print()
print("(2.13) the symmetric representatives")
for t, M in PRINT_213.items():
    ci = F.ClassIndex(t * t - 4)
    ok = (M[0][1] == M[1][0] and F.det(M) == 1 and F.tr(M) == t
          and ci.cls(F.form_of_matrix(M)) in srec_computed.get(t, []))
    print(f"  t={t}: M={M}  symmetric={M[0][1] == M[1][0]} det={F.det(M)} tr={F.tr(M)} "
          f"form={F.form_of_matrix(M)} class id {ci.cls(F.form_of_matrix(M))} reciprocal classes {srec_computed.get(t)}")
    rec(f"(2.13) at t={t}", "symmetric, det 1, tr t", "symmetric, det 1, tr t" if ok else "FAILS")

print()
nhyp = sum(1 for t in range(0, 13) if t >= 3)
rec("hyperbolic rows (l. 480)", 10, nhyp)
rec("'32 checks, 32 pass, 0 fail' (l. 481)", "32/32/0", "-", "NOT DETERMINED (a record of the original "
    "instrument's checks, not a quantity of the table)")
print()
print(f"internal cross-checks: matrix<->form conjugation equivariance {equiv_checks} checks asserted; "
      f"eps by principal cycle == eps by continued fraction at all 10 hyperbolic rows; "
      f"Thm 7.1 (ii) == (iii) at all 10 hyperbolic rows")
n = len(vals)
r = sum(1 for v in vals if v[3] == "REPRODUCES")
dd = sum(1 for v in vals if v[3].startswith("DIFFERS"))
u = sum(1 for v in vals if v[3].startswith("NOT DETERMINED"))
print(f"RA-012 impl-a: {n} values · {r} reproduce · {dd} differ · {u} undetermined")
print(f"runtime: {time.time() - T0:.3f} s")
