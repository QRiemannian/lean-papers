#!/usr/bin/env python3
"""RA-062, implementation A (method 1: orbit search for beads on the axis).

Paper: "The Root Atlas of the Modular Neighborhood", served source B1-PUB.md
(sha256 4467dd95...a1dc5), served pdf (sha256 e08954fc...e2e00f).
Locus: Observation 6.4, lines 1938-1972 (definitions Section 6.2, l. 1909-1936).

Quantities, from Section 6.2's own text: the floor element N = T^n w_p of Prop 3.1
(p = 2, n = 2; p = 5, n = 1), A its axis (centre n/2, radius r, r^2 = n^2/4 - 1/p);
a bead is an elliptic fixed point of Gamma_0(p)^+ on A; visible = its stabiliser meets
Gamma_0(p); its order = the largest order of an element fixing it; position
u = (r - (x - e))/y (6.14), s = ln u.

Method. ADDENDUM (2026-11-23): the box is now D2, the record's definition pinned by the
orchestrator after the fact -- alpha (even coset, upper-left) or a (Fricke coset) in
[-60, 60], b over every divisor the determinant allows, c fixed by it. The first return's
box P1 is kept as a context line: every elliptic element of Gamma_0(p)^+
with (a, c) in [-60, 60]^2, in the forms [[a, b], [pc, d]] (even coset, trace 0, +-1)
and (1/sqrt p)[[pa, b], [pc, pd]] (Fricke coset, trace k sqrt p, |k| sqrt p < 2), b
determined by the determinant. Its fixed point (x, y) has x and y^2 rational; on-axis
is the exact rational identity (x - e)^2 + y^2 = r^2; u is computed exactly in
Q(sqrt p) and matched exactly against eps^k, |k| <= 200. Internal cross-checks: s = ln u
is computed from u and compared with k Reg (mpmath, 40 digits), and every bead's
fixed point is re-derived from one of its matrices as a complex number and its
on-axis residual printed; at p = 2 each order-4 element is squared and the square checked to be
an even-coset involution fixing the same point (visibility independent of the box).
"""
import sys, time
T0 = time.time()
# ---------------------------------------------------------------- exact Q(sqrt p) and the bead search
from fractions import Fraction as F
from math import isqrt, log as flog
from mpmath import mp, mpf, sqrt as msqrt, log as mlog
mp.dps = 40

def ratsq(fr):
    """the rational square root of fr if fr is a rational square, else None"""
    if fr < 0: return None
    a, b = isqrt(fr.numerator), isqrt(fr.denominator)
    return F(a, b) if a * a == fr.numerator and b * b == fr.denominator else None

class Q:
    """x + y sqrt(p), x, y rational (exact)"""
    __slots__ = ("x", "y", "p")
    def __init__(s, x, y, p): s.x, s.y, s.p = F(x), F(y), p
    def __add__(s, o): return Q(s.x + o.x, s.y + o.y, s.p)
    def __sub__(s, o): return Q(s.x - o.x, s.y - o.y, s.p)
    def __mul__(s, o): return Q(s.x * o.x + s.p * s.y * o.y, s.x * o.y + s.y * o.x, s.p)
    def inv(s):
        n = s.x * s.x - s.p * s.y * s.y
        return Q(s.x / n, -s.y / n, s.p)
    def __truediv__(s, o): return s * o.inv()
    def __eq__(s, o): return s.x == o.x and s.y == o.y
    def __hash__(s): return hash((s.x, s.y))
    def norm(s): return s.x * s.x - s.p * s.y * s.y
    def val(s): return mpf(s.x.numerator) / s.x.denominator + mpf(s.y.numerator) / s.y.denominator * msqrt(s.p)
    def __repr__(s):
        def f(q): return str(q.numerator) if q.denominator == 1 else f"{q.numerator}/{q.denominator}"
        if s.y == 0: return f(s.x)
        if s.x == 0: return f"{f(s.y)}*sqrt{s.p}"
        return f"{f(s.x)} {'+' if s.y > 0 else '-'} {f(abs(s.y))}*sqrt{s.p}"

def sqrt_in_field(fr, p):
    r = ratsq(fr)
    if r is not None: return Q(r, 0, p)
    r = ratsq(fr / p)
    if r is not None: return Q(0, r, p)
    return None

FLOORS = {
    # p: (n, eps)   N = T^n w_p of trace n sqrt p (Prop 3.1); eps = eps_8 = 1 + sqrt2, eps_5 = phi
    2: (2, Q(1, 1, 2)),
    5: (1, Q(F(1, 2), F(1, 2), 5)),
}

def axis(p):
    """A = the axis of N = (1/sqrt p)[[np, -1], [p, 0]]: fixed points p z^2 - n p z + 1 = 0, so the
    semicircle of centre e = n/2 and radius r, r^2 = n^2/4 - 1/p."""
    n, eps = FLOORS[p]
    e = F(n, 2); r2 = F(n * n, 4) - F(1, p)
    return n, e, r2, sqrt_in_field(r2, p), eps

def kindex(u, eps, kmax=200):
    one = Q(1, 0, u.p)
    if u == one: return 0
    a = one; b = one
    for k in range(1, kmax + 1):
        a = a * eps; b = b / eps
        if a == u: return k
        if b == u: return -k
    return None

def elliptic_elements(p, B):
    """Box P1: every elliptic element of Gamma_0(p)^+ with enumerating parameters (a, c) in [-B, B]^2.
    Even coset: [[a, b], [p c, d]], a d - p b c = 1, trace t = a + d in {0, +-1}; b is determined.
    Fricke coset: (1/sqrt p)[[p a, b], [p c, p d]], p a d - b c = 1, trace (a + d) sqrt p with
    |a + d| sqrt p < 2; b is determined. Yields (coset, order, matrix-as-integers, x, y^2) where
    (x, y) is the fixed point in the upper half plane, x and y^2 rational."""
    out = []
    ks = [k for k in range(-2, 3) if k * k * p < 4]
    for a in range(-B, B + 1):
        for c in range(-B, B + 1):
            if c == 0: continue
            for t in (0, 1, -1):
                d = t - a
                num = a * d - 1
                if num % (p * c) == 0:
                    b = num // (p * c)
                    assert a * d - b * p * c == 1
                    C = p * c
                    out.append(("even", 2 if t == 0 else 3, (a, b, p * c, d),
                                F(a - d, 2 * C), F(4 - t * t, 4 * C * C)))
            for k in ks:
                d = k - a
                num = p * a * d - 1
                if num % c == 0:
                    b = num // c
                    assert p * a * d - b * c == 1
                    out.append(("fricke", 2 if k == 0 else 4, (p * a, b, p * c, p * d),
                                F(a - d, 2 * c), F(4 - k * k * p, 4 * p * c * c)))
    return out

def bead_scan(p, B):
    n, e, r2, r, eps = axis(p)
    pts = {}
    for coset, order, M, x, y2 in elliptic_elements(p, B):
        pts.setdefault((x, y2), []).append((coset, order, M))
    beads = {}
    for (x, y2), els in pts.items():
        if (x - e) ** 2 + y2 == r2:                       # on A, exact
            y = sqrt_in_field(y2, p)
            assert y is not None
            u = (r - Q(x - e, 0, p)) / y                  # (6.14)
            k = kindex(u, eps)
            beads[k if k is not None else ("not a power", u)] = dict(
                u=u, x=x, y2=y2, order=max(o for _, o, _ in els),
                visible=any(cs == "even" for cs, _, _ in els), els=els)
    return beads

def pivot_scan(p, Amax, Cmax):
    """involutions [[a, b], [c, -a]] of PSL(2, Z), a^2 + b c = -1, c >= 1 (b determined), |a| <= Amax,
    c <= Cmax; fixed point (a + i)/c; returns {k: (u, matrix)} for those on A."""
    n, e, r2, r, eps = axis(p)
    out = {}
    for c in range(1, Cmax + 1):
        y2 = F(1, c * c)
        for a in range(-Amax, Amax + 1):
            if (-1 - a * a) % c: continue
            x = F(a, c)
            if (x - e) ** 2 + y2 == r2:
                b = (-1 - a * a) // c
                u = (r - Q(x - e, 0, p)) / Q(F(1, c), 0, p)
                k = kindex(u, eps)
                out[k if k is not None else ("not a power", u)] = (u, (a, b, c, -a))
    return out

def divisors(n):
    n = abs(n); out = set(); i = 1
    while i * i <= n:
        if n % i == 0: out |= {i, n // i}
        i += 1
    return sorted(out | {-x for x in out})

def elliptic_elements_D2(p, B=60):
    """ADDENDUM D2 (the box of Obs 6.4 as found in the lab's record, pinned by the orchestrator after the fact):
    one bounded parameter per coset, in [-B, B] -- for Gamma_0(p) the upper-left entry alpha (trace 0 or +-1), for
    the Fricke coset the parameter a of (1/sqrt p)((pa, b), (pc, pd)); b runs over EVERY divisor the determinant
    condition allows and c is then fixed by the determinant (b, c unbounded)."""
    out = []
    ks = [k for k in range(-2, 3) if k * k * p < 4]
    for al in range(-B, B + 1):
        for t in (0, 1, -1):
            d = t - al; num = al * d - 1            # alpha d - p b c = 1  ->  p b c = num
            for b in divisors(num):
                if (num // b) % p: continue
                c = num // (p * b); C = p * c
                assert al * d - b * C == 1
                out.append(("even", 2 if t == 0 else 3, (al, b, C, d), F(al - d, 2 * C), F(4 - t * t, 4 * C * C)))
        for k in ks:
            d = k - al; num = p * al * d - 1        # p a d - b c = 1  ->  b c = num
            for b in divisors(num):
                c = num // b
                assert p * al * d - b * c == 1
                out.append(("fricke", 2 if k == 0 else 4, (p * al, b, p * c, p * d), F(al - d, 2 * c), F(4 - k * k * p, 4 * p * c * c)))
    return out

def bead_scan_from(p, elements):
    n, e, r2, r, eps = axis(p)
    pts = {}
    for coset, order, M, x, y2 in elements:
        pts.setdefault((x, y2), []).append((coset, order, M))
    beads = {}
    for (x, y2), els in pts.items():
        if (x - e) ** 2 + y2 == r2:
            y = sqrt_in_field(y2, p)
            u = (r - Q(x - e, 0, p)) / y
            k = kindex(u, eps)
            beads[k if k is not None else ("not a power", u)] = dict(
                u=u, x=x, y2=y2, order=max(o for _, o, _ in els),
                visible=any(cs == "even" for cs, _, _ in els), els=els)
    return beads

def pivot_scan_D2(p, A=80):
    """ADDENDUM D2, Prop 6.7's scan: involutions ((a, b), (c, -a)) of PSL(2, Z) with |a| <= A, b and c unbounded
    (c runs over the positive divisors of 1 + a^2, b = -(1 + a^2)/c)."""
    n, e, r2, r, eps = axis(p)
    out = {}
    for a in range(-A, A + 1):
        for c in [x for x in divisors(1 + a * a) if x > 0]:
            x = F(a, c)
            if (x - e) ** 2 + F(1, c * c) == r2:
                u = (r - Q(x - e, 0, p)) / Q(F(1, c), 0, p)
                k = kindex(u, eps)
                out[k if k is not None else ("not a power", u)] = (u, (a, -(1 + a * a) // c, c, -a))
    return out

def frame_centre(p, frame):
    """ADDENDUM 2 (the record's frame, pinned by the orchestrator after the fact): at p = 2 the drafting-time search ran
    on the axis of (1/sqrt2)((2, 1), (2, 2)) = T^-1 N T, centre 0, same radius; at p = 5 on the page's own axis.
    Translation by T preserves the coordinate u of (6.14), so k labels the same bead in both frames."""
    n, e, r2, r, eps = axis(p)
    return e - 1 if (frame == "program" and p == 2) else e

def bead_scan_frame(p, elements, frame):
    n, e, r2, r, eps = axis(p)
    e = frame_centre(p, frame)
    pts = {}
    for coset, order, M, x, y2 in elements:
        pts.setdefault((x, y2), []).append((coset, order, M))
    beads = {}
    for (x, y2), els in pts.items():
        if (x - e) ** 2 + y2 == r2:
            y = sqrt_in_field(y2, p)
            k = kindex((r - Q(x - e, 0, p)) / y, eps)
            beads[k if k is not None else ("not a power", x)] = dict(x=x, y2=y2, els=els,
                order=max(o for _, o, _ in els), visible=any(cs == "even" for cs, _, _ in els))
    return beads

def pivot_scan_frame(p, frame, A=80):
    n, e, r2, r, eps = axis(p)
    e = frame_centre(p, frame)
    out = {}
    for a in range(-A, A + 1):
        for c in [x for x in divisors(1 + a * a) if x > 0]:
            x = F(a, c)
            if (x - e) ** 2 + F(1, c * c) == r2:
                k = kindex((r - Q(x - e, 0, p)) / Q(F(1, c), 0, p), eps)
                out[k if k is not None else ("not a power", x)] = (a, -(1 + a * a) // c, c, -a)
    return out

def longest_run(ks):
    ks = sorted(k for k in ks if isinstance(k, int)); best = cur = []
    for k in ks:
        cur = cur + [k] if cur and k == cur[-1] + 1 else [k]
        if len(cur) > len(best): best = cur
    return best

def agrees(x, printed):
    """printed decimals are read as the computed value truncated OR rounded (half-up) to the printed
    number of decimals (the paper uses both conventions); returns which reading matches, or None."""
    from decimal import Decimal, ROUND_DOWN, ROUND_HALF_UP
    k = len(printed.split(".")[1])
    q = Decimal(1).scaleb(-k)
    dx = Decimal(mp.nstr(x, 45, strip_zeros=False))
    tr = str(dx.quantize(q, rounding=ROUND_DOWN)); rd = str(dx.quantize(q, rounding=ROUND_HALF_UP))
    if printed == tr and printed == rd: return "both"
    if printed == tr: return "truncation"
    if printed == rd: return "rounding"
    return None

print("RA-062 implementation A  (bead search on the axis, exact arithmetic in Q(sqrt p))")
print("python", sys.version.split()[0])
print()
B = 60
REG = {2: mlog(1 + msqrt(2)), 5: mlog((1 + msqrt(5)) / 2)}
res = {}
resP1 = {}
for p in (2, 5):
    n, e, r2, r, eps = axis(p)
    t1 = time.time()
    bP1 = bead_scan(p, B)
    ksP1 = sorted(k for k in bP1 if isinstance(k, int))
    b = bead_scan_from(p, elliptic_elements_D2(p, B))          # ADDENDUM D2: the record's box, primary from here on
    bad = [k for k in b if not isinstance(k, int)]
    ks = sorted(k for k in b if isinstance(k, int))
    res[p] = (b, ks, bad)
    resP1[p] = ksP1
    print(f"p = {p}: N = T^{n} w_{p}, axis A: centre {e}, radius^2 {r2} (r = {r}); eps = {eps}; Reg = {mp.nstr(REG[p], 12)}")
    print(f"  first return's box P1 ((a, c) in [-{B}, {B}]^2): k = {ksP1[0]}..{ksP1[-1]} ({len(ksP1)} beads)")
    print(f"  ADDENDUM box D2 (alpha / a in [-{B}, {B}], b over every allowed divisor): {len(ks) + len(bad)} beads; "
          f"not a power of eps: {len(bad)}; k found: {ks[0]}..{ks[-1]} consecutive: "
          f"{ks == list(range(ks[0], ks[-1] + 1))}  ({time.time() - t1:.2f} s)")
    for k in ks:
        if not (ksP1[0] <= k <= ksP1[-1]):
            print(f"    k = {k} (outside P1): fixed by {b[k]['els']}")
    print(f"  {'k':>3} {'s = ln u':>11} {'k Reg':>11} {'order':>5} {'visible':>7}  u = eps^k              one fixing element (int matrix; Fricke ones carry 1/sqrt p)")
    maxres = mpf(0)
    for k in ks:
        d = b[k]
        s = mlog(d['u'].val())
        cs, o, M = d['els'][0]
        A_, B_, C_, D_ = (mpf(v) for v in M)
        tr = A_ + D_
        if cs == "fricke": tr = tr / msqrt(p)
        Cn = C_ / msqrt(p) if cs == "fricke" else C_
        An, Dn = (A_ / msqrt(p), D_ / msqrt(p)) if cs == "fricke" else (A_, D_)
        x = (An - Dn) / (2 * Cn); y = msqrt(4 - tr * tr) / (2 * abs(Cn))
        resid = abs((x - mpf(e.numerator) / e.denominator) ** 2 + y * y - mpf(r2.numerator) / r2.denominator)
        maxres = max(maxres, resid)
        print(f"  {k:>3} {mp.nstr(s, 9):>11} {mp.nstr(k * REG[p], 9):>11} {d['order']:>5} {'yes' if d['visible'] else 'no':>7}  "
              f"{str(d['u']):22s} {cs} {M}")
    print(f"  cross-check: |s - k Reg| max = {mp.nstr(max(abs(mlog(b[k]['u'].val()) - k * REG[p]) for k in ks), 3)}; "
          f"on-axis residual of the float-recomputed fixed points max = {mp.nstr(maxres, 3)}")
    # box-free visibility for order-4 beads: the square of a Fricke element of trace +-sqrt2 is an
    # even-coset involution fixing the same point (cross-check; also covers beads at the box edge)
    for k in ks:
        d = b[k]
        f4 = [M for cs, o, M in d['els'] if o == 4]
        if f4:
            a_, b_, c_, d_ = f4[0]
            sq = (a_ * a_ + b_ * c_, a_ * b_ + b_ * d_, c_ * a_ + d_ * c_, c_ * b_ + d_ * d_)
            assert all(v % 2 == 0 for v in sq)
            sq = tuple(v // 2 for v in sq)                 # (1/sqrt2)^2 = 1/2
            ok = (sq[0] + sq[3] == 0 and sq[0] * sq[3] - sq[1] * sq[2] == 1 and sq[2] % p == 0
                  and F(sq[0] - sq[3], 2 * sq[2]) == d['x'] and F(4, 4 * sq[2] * sq[2]) == d['y2'])
            if not d['visible']:
                print(f"  k = {k}: order 4, no even-coset element in the box (D2); the square of (1/sqrt2){f4[0]} is "
                      f"{sq} in Gamma_0(2), trace 0, fixing the same point: {ok} -> visible (box edge)")
            assert ok
    # the k = 0 bead and w_p
    k0 = b[0]
    wp_on_axis = (F(0) - e) ** 2 + F(1, p) == r2          # w_p fixes i/sqrt p: x = 0, y^2 = 1/p
    print(f"  k = 0 bead: fixed by {[(cs, M) for cs, o, M in k0['els']]}; w_{p} = (1/sqrt {p})(0, -1, {p}, 0) "
          f"fixes i/sqrt {p}, on A: {wp_on_axis}; w_{p} among the fixing elements: "
          f"{any(M in ((0, -1, p, 0), (0, 1, -p, 0)) for cs, o, M in k0['els'])}")
    if p == 2:
        # T w2 T^-1 = (1/sqrt2)[[1,1],[0,1]][[0,-1],[2,0]][[1,-1],[0,1]]
        def mm(X, Y):
            a, b_, c, d_ = X; e_, f, g, h = Y
            return (a * e_ + b_ * g, a * f + b_ * h, c * e_ + d_ * g, c * f + d_ * h)
        F0 = mm(mm((1, 1, 0, 1), (0, -1, 2, 0)), (1, -1, 0, 1))
        print(f"  T w_2 T^-1 = (1/sqrt 2){F0}; it fixes the k = 0 bead: "
              f"{any(M in (F0, tuple(-v for v in F0)) for cs, o, M in k0['els'])}")
    print()

def per_period(b, ks, p):
    # one period of N^2 = 4 Reg: the beads with s in [0, 4 Reg), i.e. k = 0, 1, 2, 3
    w = [k for k in ks if 0 <= k < 4]
    return len(w), sum(1 for k in w if b[k]['visible'])

# length check: the period 4 Reg is the length of the geodesic on X(1): 2 arccosh(t/2), t = 6 (p=2), 3 (p=5)
from mpmath import acosh
print(f"period check: 2 arccosh(6/2) / Reg(sqrt2) = {mp.nstr(2 * acosh(3) / REG[2], 15)}; "
      f"2 arccosh(3/2) / ln phi = {mp.nstr(2 * acosh(mpf(3) / 2) / REG[5], 15)}")
print()

TABLE = {
    2: [(-3, "-2.644121", 4, Q(-7, 5, 2), "yes"), (-2, "-1.762747", 2, Q(3, -2, 2), "no"),
        (-1, "-0.881374", 4, Q(-1, 1, 2), "yes"), (0, "0.000000", 2, Q(1, 0, 2), "no"),
        (1, "0.881374", 4, Q(1, 1, 2), "yes"), (2, "1.762747", 2, Q(3, 2, 2), "no"),
        (3, "2.644121", 4, Q(7, 5, 2), "yes")],
    5: [(-2, "-0.962424", 2, Q(F(3, 2), F(-1, 2), 5), "no"), (-1, "-0.481212", 2, Q(F(-1, 2), F(1, 2), 5), "yes"),
        (0, "0.000000", 2, Q(1, 0, 5), "no"), (1, "0.481212", 2, Q(F(1, 2), F(1, 2), 5), "yes"),
        (2, "0.962424", 2, Q(F(3, 2), F(1, 2), 5), "no"), (3, "1.443635", 2, Q(2, 1, 5), "yes"),
        (4, "1.924847", 2, Q(F(7, 2), F(3, 2), 5), "no")],
}
rows = []   # (label, printed, verdict-or-None-for-ND, computed)
for p in (2, 5):
    b, ks, bad = res[p]
    for k, s_pr, o_pr, u_pr, v_pr in TABLE[p]:
        d = b.get(k)
        if d is None:
            rows.append((f"p={p} k={k} row", "row", False, "bead not found")); continue
        s = mlog(d['u'].val())
        how = agrees(s, s_pr)
        rows.append((f"p={p} k={k:>2} s", s_pr, bool(how), f"{mp.nstr(s, 10)} ({how})"))
        rows.append((f"p={p} k={k:>2} order", str(o_pr), d['order'] == o_pr, d['order']))
        rows.append((f"p={p} k={k:>2} u", str(u_pr), d['u'] == u_pr, d['u']))
        rows.append((f"p={p} k={k:>2} visible", v_pr, ('yes' if d['visible'] else 'no') == v_pr, 'yes' if d['visible'] else 'no'))
        if k == 0:
            isw = any(M in ((0, -1, p, 0), (0, 1, -p, 0)) for cs, o, M in d['els'])
            fx = [M for cs, o, M in d['els'] if cs == 'fricke'][0]
            rows.append((f"p={p} k= 0 the stabiliser is w_{p}", f"(= w_{p})", isw,
                         f"(1/sqrt {p}){fx}, not w_{p}; w_{p}'s fixed point i/sqrt {p} is not on A [RC-03]"))
    two = 2 if p == 2 else 5
    rows.append((f"p={p} every bead found at k Reg with u = eps^k", "yes", not bad and len(ks) > 0, f"{len(ks)} beads, {len(bad)} off the ladder"))
    if p == 2:
        alt = all(b[k]['order'] == (4 if k % 2 else 2) for k in ks)
        rows.append(("p=2 orders alternate 4 and 2", "yes", alt, "4 at odd k, 2 at even k" if alt else "no"))
        bF = bead_scan_frame(2, elliptic_elements_D2(2, 60), "program")
        run = longest_run(bF)
        print(f"ADDENDUM 2, p = 2 beads by k -- page frame (centre 1): {ks}")
        print(f"                              program frame (centre 0): {sorted(k for k in bF if isinstance(k, int))}"
              f"; off the ladder {[k for k in bF if not isinstance(k, int)]}")
        vfree = lambda d: d['visible'] or d['order'] == 4     # at p = 2 an order-4 element's square is an even-coset involution
        same = all(bF[k]['order'] == b[k]['order'] and vfree(bF[k]) == vfree(b[k]) for k in bF if k in b)
        boxv = [k for k in bF if k in b and bF[k]['visible'] != b[k]['visible']]
        print(f"  on the common k the two frames agree on order and on box-free visibility: {same}"
              f" (box-limited visibility differs only at k = {boxv}: the even-coset involution is outside the box in one frame)")
        okr = run == list(range(-5, 6))
        rows.append(("p=2 eleven consecutive k, -5..5, box +-60 (D2, program frame)", "11, -5..5", okr,
                     f"{len(run)}, {run[0]}..{run[-1]} (page frame: {len(ks)}, {ks[0]}..{ks[-1]})"))
    else:
        rows.append(("p=5 every order is 2", "yes", all(b[k]['order'] == 2 for k in ks), sorted(set(b[k]['order'] for k in ks))))
        okr = ks == list(range(-8, 11))
        rows.append(("p=5 nineteen consecutive k, -8..10, same box (D2)", "19, -8..10", okr, f"{len(ks)}, {ks[0]}..{ks[-1]} under D2"))
    nb, nv = per_period(b, ks, p)
    rows.append((f"p={p} beads per period 4 Reg", "4", nb == 4, nb))
    rows.append((f"p={p} of which visible", "2", nv == 2, nv))

nr = nd = nu = 0
for name, pr, ok, comp in rows:
    if ok is None:
        v = "NOT DETERMINED (the print does not say which parameters the +-60 box bounds; box P1's result is shown)"; nu += 1
    elif ok:
        v = "REPRODUCES"; nr += 1
    else:
        v = f"DIFFERS (printed {pr}, computed {comp})"; nd += 1
    print(f"  VALUE: {name:44s} printed: {pr:12s} computed: {str(comp):34s} -> {v}")
print()
print(f"runtime: {time.time() - T0:.2f} s")
print(f"RA-062 impl-a: {len(rows)} values · {nr} reproduce · {nd} differ · {nu} undetermined")
