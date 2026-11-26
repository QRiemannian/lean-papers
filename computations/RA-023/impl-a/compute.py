#!/usr/bin/env python3
"""RA-023, implementation A (method 1): the Verification of Theorem 3.3 (the level law) of The Root
Atlas of the Modular Neighborhood (served source B1-PUB.md sha256 4467dd95...a1dc5, lines 828-833),
by CONTINUED FRACTIONS.

  * population: fundamental discriminants 5 <= D <= 204 with N(eps_D) = -1, where N(eps_D) is read off
    the PARITY OF THE CONTINUED-FRACTION PERIOD of sqrt(d), d = kernel(D) the squarefree kernel
    (period odd <=> x^2 - d y^2 = -1 solvable <=> N = -1; for D = 1 mod 4 the unit index
    [O_K^x : Z[sqrt d]^x] is 1 or 3, odd, so the norm of the field's unit is the same).
    "sqrt D" in the method's name is read as sqrt(kernel(D)): for D = 4m the period of sqrt(4m) is
    the period of the order of conductor 2 and can be even when N(eps_D) = -1 (D = 8: sqrt 8 = [2; 1, 4]).
  * the unit eps_D = (u + v sqrt D)/2 itself: the first convergent with norm +-1 of the continued
    fraction of the ring generator (cflib.fundamental_unit); its norm is asserted equal to the
    parity reading (internal cross-check: two continued fractions, one per reading).
  * the four identities of Theorem 3.3, exactly in integers, with the level p and the rung n taken
    from the decomposition (3.4) of Proposition 3.1, t + 2 = p n^2 with p squarefree:
      (3.11) t + 2 = u^2 + 4 = v^2 D  with t = u^2 + 2 (3.10);
      (3.12) p = kernel(D);
      (3.13) n = v sqrt(D/p), D/p a perfect square;
      (3.14) lambda_N = (n sqrt p + sqrt(n^2 p - 4))/2 = eps_D = (v sqrt D + u)/2, i.e. n^2 p = v^2 D
             and n^2 p - 4 = u^2 (both square roots taken positive).
The helpers sqfree, kernel, is_fund are copied verbatim from correction-wave/code/root-atlas/arith.py
(sha256 09b04a1d...ad7c7); that file's fund_unit (a bounded search for u^2 - D v^2 = +-4) is not used.
Exact integer arithmetic; no randomness.
"""
import os, sys, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from math import isqrt
import cflib as C

T0 = time.time()

# ---- copied verbatim from arith.py (lines 2-18) ------------------------------------------------
def sqfree(m):
    d=2
    while d*d<=m:
        if m%(d*d)==0: return False
        d+=1
    return True
def kernel(m):
    x=m;d=2
    while d*d<=x:
        while x%(d*d)==0: x//=d*d
        d+=1
    return x
def is_fund(D):
    if D%4==1: return sqfree(D)
    if D%4==0:
        m=D//4; return m%4 in (2,3) and sqfree(m)
    return False
# ------------------------------------------------------------------------------------------------

vals = []


def rec(label, printed, computed, verdict=None):
    if verdict is None:
        verdict = "REPRODUCES" if printed == computed else "DIFFERS"
    vals.append((label, printed, computed, verdict))
    print(f"  {label:<52} printed {str(printed):<14} computed {str(computed):<14} {verdict}")


print("RA-023 implementation A -- the population of Theorem 3.3 by continued-fraction period parity")
print("python", sys.version.split()[0])
print()
print(f"{'D':>4} {'d':>4} {'per':>4} {'N':>3} {'u':>10} {'v':>8} {'t=u^2+2':>14} {'p':>4} {'n':>7}  identities")
fund = [D for D in range(5, 205) if is_fund(D)]
pop = []
fails = 0
checks = 0
for D in fund:
    d = kernel(D)
    a0, per = C.cf_sqrt_period(d)
    Npar = -1 if len(per) % 2 else +1
    u, v, Nunit, _ = C.fundamental_unit(D)
    assert Nunit == Npar, ("parity and unit norm disagree", D)
    if Npar != -1:
        continue
    t = u * u + 2
    # the level and the rung as Proposition 3.1 (3.4) defines them: t + 2 = p n^2, p squarefree
    p = kernel(t + 2)
    n = isqrt((t + 2) // p)
    assert p * n * n == t + 2 and sqfree(p)
    ok311 = (t + 2 == u * u + 4 == v * v * D)
    ok312 = (p == kernel(D))
    q = D // p
    ok313 = (D % p == 0 and isqrt(q) ** 2 == q and n == v * isqrt(q))
    ok314 = (n * n * p - 4 == u * u) and (n * n * p == v * v * D)
    for ok in (ok311, ok312, ok313, ok314):
        checks += 1
        fails += (not ok)
    pop.append((D, u, v, t, p, n))
    print(f"{D:>4} {d:>4} {len(per):>4} {Npar:>3} {u:>10} {v:>8} {t:>14} {p:>4} {n:>7}  "
          f"{'(3.11) (3.12) (3.13) (3.14) hold' if all((ok311, ok312, ok313, ok314)) else 'FAIL'}")
print()
print(f"fundamental discriminants in [5, 204]: {len(fund)}; with N(eps) = -1: {len(pop)}")
print(f"the population: {[r[0] for r in pop]}")
print()
rec("population: fundamental 5<=D<=204, N(eps_D)=-1", 28, len(pop))
r73 = [r for r in pop if r[0] == 73]
rec("D = 73: (u, v)", (2136, 250), (r73[0][1], r73[0][2]) if r73 else None)
rec("the four identities: failures over the population", 0, fails)
print(f"      ({checks} identity checks = 4 x {len(pop)})")
vmax = max(r[2] for r in pop)
Dmax = [r[0] for r in pop if r[2] == vmax][0]
rec("search bound v <= 3*10^5 covers every unit", True, vmax <= 3 * 10 ** 5)
print(f"      (largest v in the population: {vmax} at D = {Dmax})")
rec("'eleven of its rows ... reproduced by two further instruments'", "11 rows", "-",
    "NOT DETERMINED (a record of other instruments, not a quantity)")
n_ = len(vals)
r_ = sum(1 for x in vals if x[3] == "REPRODUCES")
d_ = sum(1 for x in vals if x[3].startswith("DIFFERS"))
u_ = sum(1 for x in vals if x[3].startswith("NOT DETERMINED"))
print(f"RA-023 impl-a: {n_} values · {r_} reproduce · {d_} differ · {u_} undetermined")
print(f"runtime: {time.time() - T0:.3f} s")
