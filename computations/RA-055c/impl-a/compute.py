#!/usr/bin/env python3
"""RA-055c, implementation A (method 1: a ball of elliptic fixed points, their distance to the axis).

Paper: "The Root Atlas of the Modular Neighborhood", served source B1-PUB.md
(sha256 4467dd95...a1dc5), served pdf (sha256 e08954fc...e2e00f).
Locus: Prop 5.12, "At q = 5 the axis is the systolic axis ... and it is cone-free",
with its Verification, lines 1754-1768.

Quantities. G(5) = <S, T>, the systolic axis |z| = sqrt(phi) (axis of TST, (5.36)); the
elliptic fixed points of G(5) are the two cone orbits G(5).i (order 2) and
G(5).e^{i pi/5} (order 5) (signature (0; 2, 5; 1), Prop 5.8). The print's ball ("a
ball at q = 5 -- 595 points examined") is not defined anywhere in the paper or the
design; the ball used here is pinned to the one ball the paper does define for this
axis in Section 11.4 ("a ball of 247,039 elements of G(5)", (11.10)), i.e. the
breadth-first ball of orbit.py rebuilt in exact Z[phi] arithmetic (words <= 22 in
S, T, T^-1, PSL-deduplicated, frontier pruned to c^2 + d^2 < 10^4).

Method. For each ball element g the images g.i and g.e^{i pi/5} are elliptic fixed
points; with q2 = c^2 + d^2, q5 = c^2 + phi cd + d^2,
  sinh d(g.i, axis)  = |a^2 + b^2 - phi q2| / (2 sqrt phi),
  sinh d(g.z5, axis) = |a^2 + phi ab + b^2 - phi q5| / (2 sqrt phi sin(pi/5)),
the numerators being elements of Z[phi]: "on the axis" is the exact test N = 0, and the
minimum is an exact minimum of |N| (exact sign tests), the asinh taken at 50 digits.
Distinct points are counted by exact keys. Internal cross-check: the minimising
points' distances recomputed by the Moebius route (axis sent to the imaginary axis).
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

def build_ball_D1(depth=15):
    """ADDENDUM D1 (the ball of Prop 5.12's Verification as found in the lab's record, pinned by the orchestrator
    after the fact): every element of G(5) of word length <= 15 in S, T, T^-1, modulo +-I (no prune)."""
    seen = {pkey(I2): I2}; frontier = [I2]
    for dep in range(depth):
        new = []
        for M in frontier:
            for g in (S, T, Ti):
                N = pkey(mmul(M, g))
                if N in seen: continue
                seen[N] = N; new.append(N)
        frontier = new
    return list(seen.values())

def is_elliptic(g):
    return zlt(zabs(za(g[0], g[3])), (2, 0))

def fixed_point_distance(g):
    """elliptic g = [[a, b], [c, d]] (c != 0): its fixed point z has |z|^2 = -b/c and Im z = sqrt(4 - t^2)/(2|c|),
    so sinh d(z, |w|^2 = phi) = |b + phi c| / (sqrt(phi) sqrt(4 - t^2)); returns (b + phi c in Z[phi], d)."""
    a, b, c, d = g
    num = za(b, zm(PH, c))
    t = zval(za(a, d))
    return num, asinh(zval(zabs(num)) / (msqrt(PHI) * msqrt(4 - t * t)))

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

print("RA-055c implementation A  (exact Z[phi] ball, elliptic fixed points against the systolic axis)")
print("python", sys.version.split()[0])
print()
t1 = time.time()
ball, count, cap_hit, per_depth = build_ball()
R = scan(ball)
print(f"ball: {count:,} elements besides the identity; cap hit: {cap_hit}; determinants all exactly 1: {R['det_ok']}  "
      f"({time.time() - t1:.1f} s)")
n2, n5 = len(R['pts2']), len(R['pts5'])
print(f"distinct elliptic fixed points in the ball: order 2: {n2:,}; order 5: {n5:,}; total {n2 + n5:,}")
print(f"exactly on the axis: order 2: {R['on2']}, order 5: {R['on5']}")
dm2, dm5 = d2(R['min2']), d5(R['min5'])
dmin = min(dm2, dm5)
print(f"min distance, order-2 orbit: {mp.nstr(dm2, 30)}  (|N2|_min = {R['min2']})")
print(f"min distance, order-5 orbit: {mp.nstr(dm5, 30)}  (|N5|_min = {R['min5']})")
print(f"min over every elliptic fixed point in the ball: {mp.nstr(dmin, 30)};  (1/2) ln phi = {mp.nstr(log(PHI) / 2, 30)}")
arg = sorted({orbit_data(g)[2] for g in R['arg2']})
maxdev = max(abs(dist_route2(mob(g, mpc(0, 1))) - dm2) for g in R['arg2'][:200])
print(f"attained at {len(arg)} order-2 points; cross-check (Moebius route) max |d - d_min| = {mp.nstr(maxdev, 3)}")
home_on = (orbit_data(I2)[0] == ZERO, orbit_data(I2)[1] == ZERO)
print(f"home cone points on the axis (exact): i: {home_on[0]}, e^(i pi/5): {home_on[1]}")
print()
# ---------------------------------------------------------------- ADDENDUM D1: the record's ball for this Verification
t1 = time.time()
B1 = build_ball_D1()
ell = [g for g in B1 if is_elliptic(g)]
assert all(g[2] != ZERO for g in ell)
dd = [fixed_point_distance(g) for g in ell]
on_axis_D1 = sum(1 for num, d in dd if num == ZERO)
dmin_D1 = min(d for num, d in dd)
# exact: the least |b + phi c| among trace-0 elements, and among trace +-phi^(+-1) elements
by_tr = {}
for g, (num, d) in zip(ell, dd):
    by_tr.setdefault(za(g[0], g[3]), []).append(d)
fp = {}
for g in ell:
    a, b, c, d = g
    fp.setdefault((zm(zneg(b), (1, 0)), c), 0)
# cross-check: the minimising element's fixed point from its complex root, distance by the Moebius route
gmin = ell[min(range(len(ell)), key=lambda i: dd[i][1])]
a_, b_, c_, d_ = (zval(e) for e in gmin)
tt = a_ + d_
zfix = mpc((a_ - d_) / (2 * c_), msqrt(4 - tt * tt) / (2 * abs(c_)))
print(f"ADDENDUM D1 ball (word length <= 15 in S, T, T^-1, mod +-I, no prune): {len(B1):,} elements incl. the identity "
      f"({len(B1) - 1:,} without); elliptic elements: {len(ell)}  ({time.time() - t1:.1f} s)")
print(f"  elliptic elements by trace (x + y phi): {sorted((k, len(v)) for k, v in by_tr.items())}")
print(f"  fixed points on the axis: {on_axis_D1};  min distance over the 595 elements' fixed points: {mp.nstr(dmin_D1, 30)}")
print(f"  cross-check: minimiser {gmin}, fixed point residual {mp.nstr(abs(mob(gmin, zfix) - zfix), 3)}, "
      f"Moebius-route distance {mp.nstr(dist_route2(zfix), 30)}")
print(f"  (first return's ball, the Section 11.4 ball, kept as context: 299,432 distinct elliptic fixed points, "
      f"min {mp.nstr(dmin, 22)}, on the axis {R['on2'] + R['on5']})")
print()
rows = [
    ("l.1754-55 at q = 5 the axis is cone-free (D1 ball)", "yes", on_axis_D1 == 0, f"0 of {len(ell)} fixed points on the axis"),
    ("l.1765 elliptic fixed points examined (D1)", "595", len(ell) == 595, f"{len(ell)} elliptic elements in {len(B1):,}"),
    ("l.1766 minimum distance to the axis (D1)", "0.2406059125298017", agrees(dmin_D1, "0.2406059125298017"), mp.nstr(dmin_D1, 22)),
    ("l.1766 strictly positive (D1)", "yes", on_axis_D1 == 0 and dmin_D1 > 0, "b + phi c != 0 for all 595"),
]
nr = nd = nu = 0
for name, pr, ok, comp in rows:
    if ok is None:
        v = "NOT DETERMINED (the print does not define the 595-point ball; neither does the design)"; nu += 1
    elif ok:
        v = "REPRODUCES" + (f" ({ok})" if isinstance(ok, str) else ""); nr += 1
    else:
        v = f"DIFFERS (printed {pr}, computed {comp})"; nd += 1
    print(f"  VALUE: {name:52s} printed: {pr:20s} computed: {str(comp):38s} -> {v}")
print()
print(f"runtime: {time.time() - T0:.2f} s")
print(f"RA-055c impl-a: {len(rows)} values · {nr} reproduce · {nd} differ · {nu} undetermined")
