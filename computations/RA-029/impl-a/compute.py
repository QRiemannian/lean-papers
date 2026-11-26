#!/usr/bin/env python3
"""RA-029, implementation A (method 1): Proposition 3.9 (multiplicity at trace 6), (3.36)-(3.40), of
The Root Atlas of the Modular Neighborhood (served source B1-PUB.md sha256 4467dd95...a1dc5, lines
984-1021), by ENUMERATION.

  * the trace equation (3.37) Q n^2 = t + 2 enumerated over the printed box Q <= 500, n <= 59, at t = 3
    and t = 6 (and, for RC-12, over all positive (Q, n): Q n^2 = t + 2 <= 8 bounds both);
  * the group search, over the printed box: every integer matrix A = ((al, be), (ga, de)) with all four
    entries in [-12, 12] and an Atkin-Lehner shape at some level N <= 60 and exact divisor Q || N
    (Q | al, Q | de, N | ga, det A = Q), whose normalised square A^2/Q (an element of Gamma_0(N)) has
    trace t; for each the fixed-point form (c, d - a, -b) of A^2/Q and its content;
  * the explicit matrices (3.38)-(3.40), multiplied out exactly.
The paper does not say what counts as ONE witness.  The program first prints the counts under seven
readings of its own (none gives the printed 4 and 2), and then counts under THE PINNED DEFINITION --
supplied by the orchestrator from the lab's record (ADDENDUM-c1-witness-levels.md, sha256 eb4e6d21...),
not on the page: one witness is one LEVEL PAIR (N, Q), 2 <= N <= 60, Q || N, Q >= 2, at which some
A = ((Q a, b), (N c, Q d)) exists with the PARAMETERS a, b, c, d in [-12, 12], Q a d - (N/Q) b c = 1,
Q (a + d)^2 = t + 2 = 8, and A^2/Q integral of determinant 1 and trace +-6.  For each level it reports
the number of admissible A, the distinct A^2/Q, and the content of the fixed-point form of A^2/Q for
EVERY admissible A (not only the first found).
Exact integer arithmetic; no randomness.
"""
import os, sys, time, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from math import gcd
import formlib as F

T0 = time.time()
vals = []


def rec(label, printed, computed, verdict=None):
    if verdict is None:
        verdict = "REPRODUCES" if printed == computed else "DIFFERS"
    vals.append((label, printed, computed, verdict))
    print(f"  {label:<50} printed {str(printed):<18} computed {str(computed):<18} {verdict}")


print("RA-029 implementation A -- Proposition 3.9 by enumeration (exact integers)")
print("python", sys.version.split()[0])
print()
sol = {}
for t in (3, 6):
    sol[t] = [(Q, n) for Q in range(1, 501) for n in range(1, 60) if Q * n * n == t + 2]
    allsol = [(Q, n) for Q in range(1, t + 3) for n in range(1, t + 3) if Q * n * n == t + 2]
    assert allsol == sol[t]
    print(f"  t = {t}: solutions of Q n^2 = {t + 2} in the box: {sol[t]}  (over all positive (Q, n): {allsol})")
rec("(3.37) at t = 3: the unique solution", [(5, 1)], sol[3])
rec("(3.37) at t = 6: exactly two solutions", [(2, 2), (8, 1)], sol[6])
print()

# ---- the group search
B = 12
wit = {}
for al, be, ga, de in itertools.product(range(-B, B + 1), repeat=4):
    Q = al * de - be * ga
    if Q < 1 or al % Q or de % Q:
        continue
    levels = [N for N in range(1, 61) if N % Q == 0 and gcd(Q, N // Q) == 1 and ga % N == 0]
    if not levels:
        continue
    A = ((al, be), (ga, de))
    A2 = F.mmul(A, A)
    if any(x % Q for row in A2 for x in row):
        continue
    S = ((A2[0][0] // Q, A2[0][1] // Q), (A2[1][0] // Q, A2[1][1] // Q))
    t = F.tr(S)
    if t not in (3, 6):
        continue
    assert F.det(S) == 1 and all(S[1][0] % N == 0 for N in levels)
    fx = F.form_of_matrix(S)
    wit.setdefault((t, Q), []).append((A, S, fx, levels))

for (t, Q), L in sorted(wit.items()):
    print(f"  t = {t}, Q = {Q}: {len(L)} matrices A in the box (levels used: {sorted(set(N for w in L for N in w[3]))})")
    for A, S, fx, lev in L:
        print(f"      A = {A}  A^2/Q = {S}  fixed form {fx} content {F.content(fx)}")
print()
print("  the witness count under several readings (t = 6):")
readings = {
    "every matrix A": lambda L: L,
    "pairs (N, A)": lambda L: [(N, w) for w in L for N in w[3]],
    "A up to sign (A ~ -A)": lambda L: [w for w in L if F.tr(w[0]) > 0],
    "distinct A^2/Q": lambda L: list({w[1] for w in L}),
    "A up to sign, lower-left > 0": lambda L: [w for w in L if F.tr(w[0]) > 0 and w[0][1][0] > 0],
    "distinct fixed form of A, up to sign": lambda L: list({min(F.form_of_matrix(w[0]), F.neg(F.form_of_matrix(w[0]))) for w in L}),
    "A^2/Q with entries also in [-12, 12], A up to sign": lambda L: [w for w in L if F.tr(w[0]) > 0 and max(abs(x) for r in w[1] for x in r) <= 12],
}
table = {}
for name, fn in readings.items():
    c2, c8 = len(fn(wit.get((6, 2), []))), len(fn(wit.get((6, 8), [])))
    table[name] = (c2, c8)
    print(f"      {name:<52} Q = 2: {c2:>3}   Q = 8: {c8:>3}   total {c2 + c8:>3}")
hit = [k for k, v in table.items() if v == (4, 2)]
print(f"  readings of this program's own giving the printed (4, 2): {hit or 'none'}")
print()
print("  THE PINNED DEFINITION (orchestrator, from the lab's record; not on the page): one witness = one")
print("  level pair (N, Q), 2 <= N <= 60, Q || N, Q >= 2, carrying some A = ((Q a, b), (N c, Q d)) with")
print("  a, b, c, d in [-12, 12], Q a d - (N/Q) b c = 1, Q (a + d)^2 = 8, A^2/Q integral, det 1, trace +-6.")
LEV = []
for N in range(2, 61):
    for Q in range(2, N + 1):
        if N % Q or gcd(Q, N // Q) != 1:
            continue
        hits = []
        for a in range(-B, B + 1):
            for d in range(-B, B + 1):
                if Q * (a + d) ** 2 != 6 + 2:
                    continue
                for b in range(-B, B + 1):
                    for c in range(-B, B + 1):
                        if Q * a * d - (N // Q) * b * c != 1:
                            continue
                        A = ((Q * a, b), (N * c, Q * d))
                        assert F.det(A) == Q
                        A2 = F.mmul(A, A)
                        if any(x % Q for row in A2 for x in row):
                            continue
                        S = ((A2[0][0] // Q, A2[0][1] // Q), (A2[1][0] // Q, A2[1][1] // Q))
                        if F.det(S) != 1 or abs(F.tr(S)) != 6:
                            continue
                        assert S[1][0] % N == 0
                        hits.append((A, S, F.content(F.form_of_matrix(S))))
        if hits:
            LEV.append((N, Q, hits))
allS = set()
for N, Q, hits in LEV:
    Ss = {h[1] for h in hits}
    allS |= Ss
    print(f"    (N, Q) = ({N:>2}, {Q}): {len(hits):>3} admissible A, {len(Ss):>2} distinct A^2/Q, "
          f"contents over EVERY admissible A: {sorted({h[2] for h in hits})}; first found A = {hits[0][0]}")
print(f"  levels: {len(LEV)}; distinct A^2/Q carried by the levels between them: {len(allS)}")
lev2 = [N for N, Q, h in LEV if Q == 2]
lev8 = [N for N, Q, h in LEV if Q == 8]
pin = "(under the pinned definition)"
rec(f"six witnesses {pin}", 6, len(LEV))
rec(f"four at Q = 2: levels N {pin}", [2, 14, 34, 46], lev2)
rec(f"two at Q = 8: levels N {pin}", [8, 56], lev8)
rec("Q = 2 levels: content 2 for EVERY admissible A", True,
    all({h[2] for h in hits} == {2} for N, Q, hits in LEV if Q == 2))
rec("Q = 8 levels: content 1 for EVERY admissible A", True,
    all({h[2] for h in hits} == {1} for N, Q, hits in LEV if Q == 8))
rec("both solutions realised by group elements", True, bool(wit.get((6, 2))) and bool(wit.get((6, 8))))
rec("entry-box search: every Q = 2 A, content 2", {2}, {F.content(w[2]) for w in wit[(6, 2)]})
rec("entry-box search: every Q = 8 A, content 1", {1}, {F.content(w[2]) for w in wit[(6, 8)]})
print()

# ---- the explicit matrices
A = ((8, -1), (8, 0))
A2 = F.mmul(A, A)
S = ((A2[0][0] // 8, A2[0][1] // 8), (A2[1][0] // 8, A2[1][1] // 8))
fx = F.form_of_matrix(S)
rec("(3.38) det A", 8, F.det(A))
rec("(3.38) A is in the search set at Q = 8", True, any(w[0] == A for w in wit[(6, 8)]))
rec("(3.39) A^2", ((56, -8), (64, -8)), A2)
rec("(3.39) A^2/8", ((7, -1), (8, -1)), S)
rec("(3.39) A^2/8 in Gamma_0(8): lower-left = 0 mod 8", True, S[1][0] % 8 == 0)
rec("(3.39) det, trace of A^2/8", (1, 6), (F.det(S), F.tr(S)))
rec("(3.39) fixed-point form", (8, -8, 1), fx)
rec("(3.39) its discriminant", 32, F.disc(fx))
rec("(3.39) its content", 1, F.content(fx))
A = ((5, -1), (5, 0))
A2 = F.mmul(A, A)
S = ((A2[0][0] // 5, A2[0][1] // 5), (A2[1][0] // 5, A2[1][1] // 5))
fx = F.form_of_matrix(S)
rec("(3.40) control: A is in the search set at t = 3, Q = 5", True, any(w[0] == A for w in wit[(3, 5)]))
rec("(3.40) A^2/5", ((4, -1), (5, -1)), S)
rec("(3.40) A^2/5 in Gamma_0(5), det 1", (True, 1), (S[1][0] % 5 == 0, F.det(S)))
rec("(3.40) fixed form", (5, -5, 1), fx)
rec("(3.40) content", 1, F.content(fx))
rec("'10 checks, 10 pass, 0 fail'", "10/10/0", "-", "NOT DETERMINED (a record of the original "
    "instrument's checks, not a quantity)")
print()
print("  RC-12 (CANDIDATES-root-atlas-2026-11-23): the range Q <= 500, n <= 59 is idle -- the solution")
print("  sets above equal the solution sets over all positive (Q, n) (asserted).")
n_ = len(vals)
r_ = sum(1 for x in vals if x[3] == "REPRODUCES")
d_ = sum(1 for x in vals if x[3].startswith("DIFFERS"))
u_ = sum(1 for x in vals if x[3].startswith("NOT DETERMINED"))
print(f"RA-029 impl-a: {n_} values · {r_} reproduce · {d_} differ · {u_} undetermined")
print(f"runtime: {time.time() - T0:.3f} s")
