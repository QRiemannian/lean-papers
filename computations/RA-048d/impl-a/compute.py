#!/usr/bin/env python3
"""RA-048d, implementation A (method 1: elliptic fixed points on the axis by ball search).

Paper: "The Root Atlas of the Modular Neighborhood", served source B1-PUB.md
(sha256 4467dd95...a1dc5), served pdf (sha256 e08954fc...e2e00f).
Locus: Theorem 5.5, Verification, lines 1595-1611 -- the element W0 = TST of (5.24)
"together with ... its count of 0 cone points per period".

Quantities. W0 = TST = [[phi, phi], [1, phi]] (5.24); its axis is the semicircle
|z| = sqrt(phi) (fixed points z^2 = phi). A cone point on the axis is an elliptic fixed
point of G(5) lying on it; the elliptic fixed points are the orbits G(5).i (order 2) and
G(5).e^{i pi/5} (order 5) (signature (0; 2, 5; 1), Prop 5.8); "per period" = on a
fundamental segment of the axis under <W0>, so a count of 0 per period is a count of 0
on the whole axis. The print gives no ball for this count; the ball used is pinned to
the one ball the paper defines for this axis, Section 11.4's "ball of 247,039 elements
of G(5)" -- the breadth-first ball of orbit.py (words <= 22 in S, T, T^-1,
PSL-deduplicated, frontier pruned to Im(g.i) > 1e-4) -- rebuilt in exact Z[phi]
arithmetic. The count is therefore bounded by that ball, as the method is.

Method. g.i lies on |z|^2 = phi iff a^2 + b^2 = phi (c^2 + d^2); g.e^{i pi/5} lies on it
iff a^2 + phi ab + b^2 = phi (c^2 + phi cd + d^2) -- both identities in Z[phi], tested
exactly for every ball element. Internal cross-check: the same incidence is re-tested
numerically (50 digits) from the complex images, | |w|^2 - phi | at the closest point.
"""
import sys, time
T0 = time.time()
# ---------------------------------------------------------------- exact Z[phi] and the G(5) ball
# An element of Z[phi] is a pair (x, y) meaning x + y*phi, phi^2 = phi + 1.
from mpmath import mp, mpf, sqrt as msqrt, asinh, sin, pi, log, mpc, acosh, fabs
mp.dps = 50
PHI = (1 + msqrt(5)) / 2

def zm(u, v):
    return (u[0] * v[0] + u[1] * v[1], u[0] * v[1] + u[1] * v[0] + u[1] * v[1])
def za(u, v): return (u[0] + v[0], u[1] + v[1])
def zs(u, v): return (u[0] - v[0], u[1] - v[1])
def zneg(u): return (-u[0], -u[1])
def zsign(u):
    """exact sign of x + y phi: 2(x + y phi) = (2x + y) + y sqrt5"""
    A, B = 2 * u[0] + u[1], u[1]
    if A >= 0 and B >= 0: return 0 if (A == 0 and B == 0) else 1
    if A <= 0 and B <= 0: return -1
    return (1 if A > 0 else -1) if A * A > 5 * B * B else (1 if B > 0 else -1)
def zabs(u): return zneg(u) if zsign(u) < 0 else u
def zlt(u, v): return zsign(zs(u, v)) < 0
def zval(u): return mpf(u[0]) + mpf(u[1]) * PHI

ZERO, ONE, PH = (0, 0), (1, 0), (0, 1)

def mmul(A, B):
    a, b, c, d = A; e, f, g, h = B
    return (za(zm(a, e), zm(b, g)), za(zm(a, f), zm(b, h)),
            za(zm(c, e), zm(d, g)), za(zm(c, f), zm(d, h)))
def mdet(A):
    a, b, c, d = A
    return zs(zm(a, d), zm(b, c))
def pkey(A):
    """PSL normalisation: the first non-zero entry made positive (exact)."""
    for e in A:
        s = zsign(e)
        if s != 0:
            return A if s > 0 else tuple(zneg(x) for x in A)
    raise ValueError

I2 = (ONE, ZERO, ZERO, ONE)
S = (ZERO, (-1, 0), ONE, ZERO)
T = (ONE, PH, ZERO, ONE)
Ti = (ONE, (0, -1), ZERO, ONE)

def build_ball(depth=22, prune_bound=10 ** 4, cap=400000):
    """The breadth-first ball of orbit.py, in exact arithmetic: words in S, T, T^-1 of length
    <= depth, deduplicated in PSL(2), the frontier pruned to elements with Im(g.i) > 1e-4,
    i.e. c^2 + d^2 < 10^4 (exact), and capped at `cap` (the cap is reported if it bites)."""
    seen = {pkey(I2): I2}
    frontier = [I2]
    count = 0; cap_hit = False; per_depth = []
    for dep in range(depth):
        new = []
        for M in frontier:
            for g in (S, T, Ti):
                N = pkey(mmul(M, g))
                if N in seen: continue
                seen[N] = N; new.append(N); count += 1
        per_depth.append(len(new))
        fr = []
        for N in new:
            a, b, c, d = N
            q = za(zm(c, c), zm(d, d))
            if zlt(q, (prune_bound, 0)): fr.append(N)
        if len(fr) > cap:
            cap_hit = True; fr = fr[:cap]
        frontier = fr
    return list(seen.values()), count, cap_hit, per_depth

def orbit_data(A):
    """For g = (a, b, c, d): the exact invariants of g.i and g.z5 against the axis |z|^2 = phi.
    N2 = a^2 + b^2 - phi (c^2 + d^2)        sinh d(g.i,  axis) = |N2| / (2 sqrt phi)
    N5 = a^2 + phi ab + b^2 - phi (c^2 + phi cd + d^2)
                                            sinh d(g.z5, axis) = |N5| / (2 sqrt phi sin(pi/5))
    point keys (exact): g.i  = (ac + bd + i) / (c^2 + d^2)
                        g.z5 = ((ac + bd) + (ad + bc) phi/2 + i sin(pi/5)) / (c^2 + phi cd + d^2)"""
    a, b, c, d = A
    cc, dd, aa, bb = zm(c, c), zm(d, d), zm(a, a), zm(b, b)
    q2 = za(cc, dd)
    N2 = zs(za(aa, bb), zm(PH, q2))
    q5 = za(za(cc, zm(PH, zm(c, d))), dd)
    N5 = zs(za(za(aa, zm(PH, zm(a, b))), bb), zm(PH, q5))
    acbd = za(zm(a, c), zm(b, d))
    k2 = (acbd, q2)
    k5 = (za(zm((2, 0), acbd), zm(PH, za(zm(a, d), zm(b, c)))), q5)
    return N2, N5, k2, k5

def mob(A, z):
    a, b, c, d = (zval(e) for e in A)
    return (a * z + b) / (c * z + d)

def dist_route2(w):
    """cross-check route, sharing no formula with N2/N5: the Moebius map z -> (z - R)/(z + R)
    sends the geodesic |z| = R to the positive imaginary axis; then sinh d = |Re w'| / Im w'."""
    R = msqrt(PHI)
    w2 = (w - R) / (w + R)
    return asinh(fabs(w2.real) / w2.imag)

Z5 = mpc(PHI / 2, sin(pi / 5))   # e^{i pi/5}
def d2(N2): return asinh(zval(zabs(N2)) / (2 * msqrt(PHI)))
def d5(N5): return asinh(zval(zabs(N5)) / (2 * msqrt(PHI) * sin(pi / 5)))

def agrees(x, printed):
    """printed 'x...' is read as the computed value truncated OR rounded (half-up) to the printed
    number of decimals -- the paper uses both: (5.25) rounds sqrt5 to 2.236067977500..., while
    (11.10)'s 0.402359478108525093... truncates. Returns which reading matches, or None."""
    from decimal import Decimal, ROUND_DOWN, ROUND_HALF_UP
    k = len(printed.split(".")[1])
    q = Decimal(1).scaleb(-k)
    dx = Decimal(mp.nstr(x, 45, strip_zeros=False))
    tr = str(dx.quantize(q, rounding=ROUND_DOWN)); rd = str(dx.quantize(q, rounding=ROUND_HALF_UP))
    if printed == tr and printed == rd: return "both"
    if printed == tr: return "truncation"
    if printed == rd: return "rounding"
    return None

def scan(ball):
    """one pass over the ball: exact N2, N5, the point keys, the minima, the on-axis incidences"""
    det_ok = True
    pts2, pts5 = {}, {}
    min2 = min5 = None; arg2 = []; arg5 = []
    on2 = on5 = 0
    for g in ball:
        if mdet(g) != ONE: det_ok = False
        N2, N5, k2, k5 = orbit_data(g)
        pts2.setdefault(k2, (N2, g)); pts5.setdefault(k5, (N5, g))
        if N2 == ZERO: on2 += 1
        if N5 == ZERO: on5 += 1
        a2, a5 = zabs(N2), zabs(N5)
        if min2 is None or zlt(a2, min2): min2, arg2 = a2, [g]
        elif a2 == min2: arg2.append(g)
        if min5 is None or zlt(a5, min5): min5, arg5 = a5, [g]
        elif a5 == min5: arg5.append(g)
    return dict(det_ok=det_ok, pts2=pts2, pts5=pts5, min2=min2, min5=min5, arg2=arg2, arg5=arg5, on2=on2, on5=on5)

print("RA-048d implementation A  (exact Z[phi] ball search for cone points on the axis of W0 = TST)")
print("python", sys.version.split()[0])
print()
W0 = mmul(mmul(T, S), T)
okW0 = W0 == (PH, PH, ONE, PH)
print(f"W0 = TST = {W0} = [[phi, phi], [1, phi]]: {okW0}; trace 2 phi: {za(W0[0], W0[3]) == (0, 2)}; "
      f"fixed points z^2 = phi, axis |z| = sqrt(phi) = {mp.nstr(msqrt(PHI), 15)}")
t1 = time.time()
ball, count, cap_hit, per_depth = build_ball()
R = scan(ball)
print(f"ball: {count:,} elements besides the identity; cap hit: {cap_hit}; determinants all exactly 1: {R['det_ok']}  "
      f"({time.time() - t1:.1f} s)")
n2, n5 = len(R['pts2']), len(R['pts5'])
print(f"distinct elliptic fixed points in the ball: order 2: {n2:,}; order 5: {n5:,}")
print(f"exact incidences with the axis: order-2 points on it: {R['on2']}; order-5 points on it: {R['on5']}")
near = sum(1 for N2, g in R['pts2'].values() if zlt(zabs(N2), (2, 0))) + \
       sum(1 for N5, g in R['pts5'].values() if zlt(zabs(N5), (2, 0)))
print(f"(for scale: points with |N| < 2, i.e. sinh d below about 0.79 / 1.34: {near:,})")
# numerical cross-check: | |w|^2 - phi | at the closest points of each orbit
mins = []
for g in R['arg2'][:50]:
    w = mob(g, mpc(0, 1)); mins.append(abs(abs(w) ** 2 - PHI))
for g in R['arg5'][:50]:
    w = mob(g, Z5); mins.append(abs(abs(w) ** 2 - PHI))
print(f"cross-check: numerically, the closest points have | |w|^2 - phi | >= {mp.nstr(min(mins), 6)} (> 0)")
print()
cones = R['on2'] + R['on5']
rows = [("l.1609 cone points per period on the axis of W0 (ball)", "0", cones == 0 and okW0, f"{cones} on the axis among {n2 + n5:,} points")]
nr = nd = 0
for name, pr, ok, comp in rows:
    v = "REPRODUCES" if ok else f"DIFFERS (printed {pr}, computed {comp})"
    print(f"  VALUE: {name:56s} printed: {pr:4s} computed: {comp:40s} -> {v}")
    if ok: nr += 1
    else: nd += 1
print()
print(f"runtime: {time.time() - T0:.2f} s")
print(f"RA-048d impl-a: {len(rows)} values · {nr} reproduce · {nd} differ · 0 undetermined")
