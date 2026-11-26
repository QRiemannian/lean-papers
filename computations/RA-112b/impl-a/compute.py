#!/usr/bin/env python3
"""RA-112b, implementation A (method 1: the breadth-first ball of the order-5 orbit).

Paper: "The Root Atlas of the Modular Neighborhood", served source B1-PUB.md
(sha256 4467dd95...a1dc5), served pdf (sha256 e08954fc...e2e00f).
Locus: Section 11.4, (11.10) and its sentence, lines 3650-3661.

Quantities. G(5) = <S, T>, T = [[1, phi], [0, 1]]; the systolic axis is the axis of
W0 = TST = [[phi, phi], [1, phi]] ((5.24), (5.36)), the semicircle |z| = sqrt(phi); the
order-5 cone orbit is G(5) . e^{i pi/5} (e^{i pi/5} fixed by R = TS, Prop 5.12). The
ball: the print says only "a ball of 247,039 elements of G(5)"; it is pinned to the
breadth-first ball of the existing program orbit.py (read and re-run, see README):
words of length <= 22 in S, T, T^-1, deduplicated in PSL(2), the frontier pruned to
Im(g.i) > 1e-4. Here it is rebuilt in EXACT arithmetic over Z[phi]: the prune
Im(g.i) = 1/(c^2 + d^2) > 1e-4 is the exact comparison c^2 + d^2 < 10^4.

Method. For g = [[a, b], [c, d]] in the ball, with |e^{i pi/5}| = 1 and
2 Re e^{i pi/5} = phi, the image w = g.e^{i pi/5} has |w|^2 = (a^2 + phi ab + b^2)/q5
and Im w = sin(pi/5)/q5, q5 = c^2 + phi cd + d^2, so the distance formula
sinh d(w, |z| = R) = ||w|^2 - R^2| / (2 R Im w) (the sinh form of (5.39)) becomes
sinh d = |N5(g)| / (2 sqrt(phi) sin(pi/5)), N5 = a^2 + phi ab + b^2 - phi q5, an element
of Z[phi]. The minimum over the ball is therefore an exact minimum of |N5| (real
embedding, exact sign tests); only the final asinh is numerical (mpmath, 50 digits).
Internal cross-check: at every minimising point the distance is recomputed by a route
sharing no formula with N5 -- the Moebius map z -> (z - R)/(z + R) sends the axis to
the imaginary axis, where sinh d = |Re w'| / Im w' -- from the complex image of
e^{i pi/5}; and the determinant of every ball element is checked to be exactly 1.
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

print("RA-112b implementation A  (exact Z[phi] ball, the order-5 orbit against the systolic axis)")
print("python", sys.version.split()[0])
print()
W0 = mmul(mmul(T, S), T)
print(f"W0 = TST = {W0}  (entries x + y phi as (x, y)); trace 2 phi: {za(W0[0], W0[3]) == (0, 2)}")
print(f"  fixed points: c z^2 + (d - a) z - b = 0 -> z^2 = phi (c = 1, d = a, b = phi): axis |z| = sqrt(phi): "
      f"{W0[2] == ONE and W0[0] == W0[3] and W0[1] == PH}")
t1 = time.time()
ball, count, cap_hit, per_depth = build_ball()
print(f"ball: {count:,} elements besides the identity ({len(ball):,} with it); new elements per depth {per_depth}; "
      f"frontier cap 400,000 hit: {cap_hit}  ({time.time() - t1:.1f} s)")
t1 = time.time()
R = scan(ball)
print(f"every ball element has determinant exactly 1: {R['det_ok']}  (scan {time.time() - t1:.1f} s)")
home5 = orbit_data(I2)[3]
print(f"order-5 orbit: {len(R['pts5']):,} distinct points in the ball; exactly on the axis: {R['on5']}")
print(f"  min |N5| over the ball = {R['min5']} (as x + y phi) = {mp.nstr(zval(R['min5']), 30)}; phi - 1 = (-1, 1)")
argpts = sorted({orbit_data(g)[3] for g in R['arg5']})
print(f"  attained by {len(R['arg5'])} elements at {len(argpts)} distinct points; the home point e^(i pi/5) among them: "
      f"{home5 in argpts}")
dmin = d5(R['min5'])
print(f"  d_min = asinh(|N5|_min / (2 sqrt(phi) sin(pi/5))) = {mp.nstr(dmin, 40)}")
f1 = (PHI - 1) / (2 * msqrt(PHI) * sin(pi / 5))
f2 = 1 / (2 * PHI ** mpf(1.5) * sin(pi / 5))
print(f"  (11.10) forms: (phi-1)/(2 sqrt(phi) sin(pi/5)) = {mp.nstr(f1, 40)}")
print(f"                 1/(2 phi^(3/2) sin(pi/5))      = {mp.nstr(f2, 40)}   |difference| {mp.nstr(abs(f1 - f2), 3)}")
print(f"  exact: (phi - 1) * phi = {zm((-1, 1), PH)} = 1, so the two forms agree identically")
maxdev = mpf(0)
for g in R['arg5'][:200]:
    w = mob(g, Z5)
    maxdev = max(maxdev, abs(dist_route2(w) - dmin))
print(f"  cross-check (Moebius route, {min(200, len(R['arg5']))} minimisers): max |d - d_min| = {mp.nstr(maxdev, 3)}")
second = None
for k, (N5, g) in R['pts5'].items():
    a5 = zabs(N5)
    if a5 != R['min5'] and (second is None or zlt(a5, second)): second = a5
print(f"  the next distance in the ball: {mp.nstr(d5(second), 20)}")
print()
rows = [
    ("l.3652-53 min distance to the order-5 orbit", "0.402359478108525093", agrees(dmin, "0.402359478108525093"), mp.nstr(dmin, 25)),
    ("l.3653-54 attained at the home point e^(i pi/5)", "yes", home5 in argpts, f"home point among {len(argpts)} minimising points"),
    ("(11.10) sinh d = (phi-1)/(2 sqrt(phi) sin(pi/5))", "form 1", R['min5'] == (-1, 1) and abs(f1 - mp.sinh(dmin)) < mpf(10) ** -45, "|N5|_min = phi - 1 exactly"),
    ("(11.10) = 1/(2 phi^(3/2) sin(pi/5))", "form 2", zm((-1, 1), PH) == ONE and abs(f1 - f2) < mpf(10) ** -45, "(phi-1) phi = 1"),
    ("l.3659 the ball has 247,039 elements", "247,039", count == 247039, f"{count:,}"),
    ("l.3659-60 no point of the orbit comes closer", "yes", not any(zlt(zabs(N5), R['min5']) for N5, g in R['pts5'].values()), "min |N5| over the ball = phi - 1"),
]
nr = nd = 0
for name, pr, ok, comp in rows:
    v = ("REPRODUCES" + (f" ({ok})" if isinstance(ok, str) else "")) if ok else f"DIFFERS (printed {pr}, computed {comp})"
    print(f"  VALUE: {name:52s} printed: {pr:22s} computed: {str(comp):40s} -> {v}")
    if ok: nr += 1
    else: nd += 1
print()
print(f"runtime: {time.time() - T0:.2f} s")
print(f"RA-112b impl-a: {len(rows)} values · {nr} reproduce · {nd} differ · 0 undetermined")
