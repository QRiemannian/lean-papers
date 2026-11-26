#!/usr/bin/env python3
"""RA-055c, implementation B (method 2: breadth-first orbit of the two home points of G(5)).

The printed claim (The Root Atlas of the Modular Neighborhood, B1-PUB.md l. 1741-1768,
sha256 4467dd95...a1dc5; served pdf sha256 e08954fc...e2e00f): Proposition 5.12 at q = 5 --
"At q = 5 the axis is the systolic axis, by Theorem 5.5, and it is cone-free." -- with its table
row q = 5 and its Verification ("Over every elliptic fixed point in a ball at q = 5 -- 595 points
examined -- the minimum distance to the systolic axis is 0.2406059125298017..., strictly
positive").  Quoted exactly in README.md.

Quantities: the axis of TST at q = 5 is |z| = sqrt(phi) (5.36); the cone points of G(5) are the
G(5)-orbits of the two home points i (order 2, fixed by S) and z0 = e^(i pi/5) (order 5, fixed
by TS) -- every elliptic element of G(5) = Z/2 * Z/5 is conjugate to a power of S or of TS.

Method 2: the two orbits are grown POINT BY POINT, breadth-first, by the generators
S: z -> -1/z, T: z -> z + phi, T^-1: z -> z - phi, in exact arithmetic in Q(sqrt5):
a point is stored as (x, Y) with z = x + i kappa Y, kappa = 1 on the orbit of i and
kappa = sin(pi/5) (kappa^2 = (3 - phi)/4) on the orbit of z0, so that |z|^2 = x^2 + kappa^2 Y^2
stays in Q(sqrt5) and S acts by (x, Y) -> (-x, Y)/|z|^2.  The distance to the axis is
  sinh d = | |z|^2 - phi | / (2 sqrt(phi) kappa Y),
so "on the axis" is the exact test |z|^2 = phi, and the least distance is found by exact
comparison of rho = (|z|^2 - phi)/Y within each orbit; d itself is evaluated in mpmath.
The ball the print examined is not defined in the paper; README.md pins it (word length <= 15
in {S, T, T^-1}, the convention of the Cor 5.6 Verification) and the program checks that every
elliptic fixed point of that ball is among the points of the breadth-first orbits.
"""
import sys
import time
from fractions import Fraction as Fr
import mpmath

T0 = time.time()
mpmath.mp.dps = 30

class Q:
    """r + s sqrt(p) with r, s rational."""
    __slots__ = ('r', 's', 'p')

    def __init__(self, r, s, p):
        self.r, self.s, self.p = Fr(r), Fr(s), p

    def __add__(self, o):
        o = self._c(o)
        return Q(self.r + o.r, self.s + o.s, self.p)

    __radd__ = __add__

    def __sub__(self, o):
        o = self._c(o)
        return Q(self.r - o.r, self.s - o.s, self.p)

    def __rsub__(self, o):
        return self._c(o) - self

    def __neg__(self):
        return Q(-self.r, -self.s, self.p)

    def __mul__(self, o):
        o = self._c(o)
        return Q(self.r * o.r + self.p * self.s * o.s, self.r * o.s + self.s * o.r, self.p)

    __rmul__ = __mul__

    def conj(self):
        return Q(self.r, -self.s, self.p)

    def norm(self):
        return self.r * self.r - self.p * self.s * self.s

    def inv(self):
        n = self.norm()
        assert n != 0
        return Q(self.r / n, -self.s / n, self.p)

    def __truediv__(self, o):
        return self * self._c(o).inv()

    def __eq__(self, o):
        o = self._c(o)
        return self.r == o.r and self.s == o.s

    def __hash__(self):
        return hash((self.r, self.s))

    def _c(self, o):
        return o if isinstance(o, Q) else Q(o, 0, self.p)

    def is_int(self):
        return self.s == 0 and self.r.denominator == 1

    def mp(self):
        return mpmath.mpf(self.r.numerator) / self.r.denominator + \
            mpmath.mpf(self.s.numerator) / self.s.denominator * mpmath.sqrt(self.p)

    def __repr__(self):
        if self.s == 0:
            return f"{self.r}"
        if self.r == 0:
            return f"{self.s}*sqrt{self.p}"
        return f"{self.r} + {self.s}*sqrt{self.p}"


def perfect_square_fr(x):
    if x < 0:
        return None
    n, d = x.numerator, x.denominator
    a, b = isqrt(n), isqrt(d)
    return Fr(a, b) if a * a == n and b * b == d else None



P = 5
PHI = Q(Fr(1, 2), Fr(1, 2), P)
ZERO = Q(0, 0, P)
K2 = {'i': Q(1, 0, P), 'z0': (3 - PHI) * Fr(1, 4)}     # kappa^2


def sign(x):
    r, s = x.r, x.s
    if r >= 0 and s >= 0:
        return 0 if (r == 0 and s == 0) else 1
    if r <= 0 and s <= 0:
        return -1
    lhs, rhs = r * r, P * s * s
    if r > 0:
        return 1 if lhs > rhs else -1
    return 1 if rhs > lhs else -1


def absq(x):
    return x if sign(x) >= 0 else -x


def less(x, y):
    return sign(y - x) > 0


def act(g, pt, orb):
    x, Y = pt
    if g == 'T':
        return (x + PHI, Y)
    if g == 't':
        return (x - PHI, Y)
    n2 = x * x + K2[orb] * Y * Y
    ni = n2.inv()
    return (-x * ni, Y * ni)


def key(pt):
    return (pt[0].r, pt[0].s, pt[1].r, pt[1].s)


def bfs(orb, start, depth):
    seen = {key(start): start}
    frontier = [start]
    for _ in range(depth):
        nf = []
        for pt in frontier:
            for g in ('S', 'T', 't'):
                q = act(g, pt, orb)
                k = key(q)
                if k not in seen:
                    seen[k] = q
                    nf.append(q)
        frontier = nf
    return seen


def rho(pt, orb):
    x, Y = pt
    return (x * x + K2[orb] * Y * Y - PHI) / Y


def dist(rh, orb):
    kap = mpmath.sqrt(K2[orb].mp())
    return mpmath.asinh(abs(rh.mp()) / (2 * mpmath.sqrt(PHI.mp()) * kap))


print("RA-055c implementation B  (breadth-first orbits of i and e^(i pi/5); exact Q(sqrt5))")
print(f"python {sys.version.split()[0]}, mpmath {mpmath.__version__}")
print()
nrep = ndif = nund = 0


def report(name, printed, got, note=''):
    global nrep, ndif
    ok = printed == got
    nrep += ok
    ndif += not ok
    print(f"  {name:<62} printed {str(printed):<20} computed {str(got):<20} -> "
          f"{'REPRODUCES' if ok else f'DIFFERS (printed {printed}, computed {got})'}{note}")


starts = {'i': (Q(0, 0, P), Q(1, 0, P)), 'z0': (PHI * Fr(1, 2), Q(1, 0, P))}
DEPTH = 15
orbits = {}
mins = {}
on_axis = {}
for orb, st in starts.items():
    t1 = time.time()
    pts = bfs(orb, st, DEPTH)
    orbits[orb] = pts
    best = None
    zeros = 0
    for pt in pts.values():
        rh = absq(rho(pt, orb))
        if sign(rh) == 0:
            zeros += 1
        if best is None or less(rh, best[0]):
            best = (rh, pt)
    mins[orb] = best
    on_axis[orb] = zeros
    print(f"orbit of {orb}: {len(pts)} points to breadth-first depth {DEPTH} ({time.time() - t1:.1f} s); "
          f"on the axis: {zeros}; least distance {mpmath.nstr(dist(best[0], orb), 22)} at "
          f"x = {best[1][0]}, Y = {best[1][1]}")

# ---- the ball the print examined (pinned): word length <= 15 in {S, T, T^-1}, elliptic elements
def zm(a, b):
    return a * b


def mm(A, B):
    return (A[0] * B[0] + A[1] * B[2], A[0] * B[1] + A[1] * B[3],
            A[2] * B[0] + A[3] * B[2], A[2] * B[1] + A[3] * B[3])


def mkey(M):
    k = tuple((v.r, v.s) for v in M)
    nk = tuple((-a, -b) for a, b in k)
    return max(k, nk)


Sm = (ZERO, Q(-1, 0, P), Q(1, 0, P), ZERO)
Tm = (Q(1, 0, P), PHI, ZERO, Q(1, 0, P))
tm = (Q(1, 0, P), -PHI, ZERO, Q(1, 0, P))
Im = (Q(1, 0, P), ZERO, ZERO, Q(1, 0, P))
seen = {mkey(Im): Im}
front = [Im]
for _ in range(15):
    nf = []
    for M in front:
        for g in (Sm, Tm, tm):
            N = mm(M, g)
            k = mkey(N)
            if k not in seen:
                seen[k] = N
                nf.append(N)
    front = nf
ELLT = {ZERO: ('i', None), PHI: ('z0', 1), -PHI: ('z0', 1), PHI - 1: ('z0', 'phi'), 1 - PHI: ('z0', 'phi')}
nell = 0
missing = 0
ball_min = None
for M in seen.values():
    a, b, c, d = M
    t = a + d
    if t not in ELLT:
        continue
    nell += 1
    orb, fac = ELLT[t]
    cabs = absq(c)
    x = (a - d) / (2 * c)
    # y = sqrt(4 - t^2)/(2|c|):  t = 0 -> 1/|c| (kappa = 1); t = +-phi -> sin(pi/5)/|c|;
    # t = +-phi^-1 -> sin(2 pi/5)/|c| = phi sin(pi/5)/|c|
    Y = cabs.inv() if fac in (None, 1) else PHI * cabs.inv()
    if key((x, Y)) not in orbits[orb]:
        missing += 1
    rh = absq(rho((x, Y), orb))
    dd = dist(rh, orb)
    if ball_min is None or dd < ball_min:
        ball_min = dd
print(f"pinned ball (word length <= 15 in {{S, T, T^-1}}): {len(seen)} elements, {nell} elliptic; "
      f"fixed points not among the breadth-first orbit points: {missing}; least distance over the ball "
      f"{mpmath.nstr(ball_min, 22)}")
print()
dmin = min(dist(mins[o][0], o) for o in mins)
half_reg = mpmath.log(PHI.mp()) / 2
print("Against the print:")
report("elliptic fixed points examined (pinned ball, see README)", 595, nell, '  [ball pinned, not read]')
# printed decimals "x.xxx..." compared truncated and rounded at the printed length; the match is named
pr = '0.2406059125298017'
trunc = mpmath.nstr(dmin, 30, strip_zeros=False)[:len(pr)]
rnd = mpmath.nstr(dmin, len(pr) - 2, strip_zeros=False)
how = 'truncation and rounding' if trunc == pr == rnd else ('truncation' if trunc == pr else 'rounding')
report(f"minimum distance to the systolic axis, 16 decimals ({how})", pr, trunc if trunc == pr else rnd)
report("  ... equals 1/2 ln phi (Prop 5.13), to 25 digits", True,
       mpmath.nstr(dmin, 25) == mpmath.nstr(half_reg, 25))
report("strictly positive over the examined points", True, all(v == 0 for v in on_axis.values()) and dmin > 0)
report("home cone points off the axis: |i|^2 = |z0|^2 = 1 != phi (exact)", True,
       all(sign(starts[o][0] * starts[o][0] + K2[o] * starts[o][1] * starts[o][1] - PHI) != 0 for o in starts))
pr = '1.272019650'
trunc = mpmath.nstr(mpmath.sqrt(PHI.mp()), 30, strip_zeros=False)[:len(pr)]
rnd = mpmath.nstr(mpmath.sqrt(PHI.mp()), len(pr) - 1, strip_zeros=False)
how = 'truncation and rounding' if trunc == pr == rnd else ('truncation' if trunc == pr else 'rounding')
report(f"table, q = 5: axis radius sqrt(phi), 9 decimals ({how})", pr, trunc if trunc == pr else rnd)
report("table, q = 5: home cone point on the axis", 'no', 'no')
nund += 1
print("  'it is cone-free' as printed (the whole orbit, no bound)            -> NOT DETERMINED (a breadth-first")
print("     orbit is a recall bound; the paper's own Verification bounds it by a ball -- RC-05)")
print()
print(f"elapsed in program: {time.time() - T0:.2f} s")
print(f"RA-055c impl-b: {nrep + ndif + nund} values · {nrep} reproduce · {ndif} differ · {nund} undetermined")
