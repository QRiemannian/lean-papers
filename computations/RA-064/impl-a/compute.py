#!/usr/bin/env python3
"""RA-064, implementation A (method 1: pivot and order patterns by scan).

Paper: "The Root Atlas of the Modular Neighborhood", served source B1-PUB.md
(sha256 4467dd95...a1dc5), served pdf (sha256 e08954fc...e2e00f).
Locus: Remark 6.6 and Proposition 6.7 with its Verification, lines 1995-2038
(definitions Section 6.2, l. 1909-1936).

Quantities, from Section 6.2: A = the axis of the floor element N = T^n w_p
(p = 2, n = 2: "disc 8"; p = 5, n = 1: "disc 5"); bead = elliptic fixed point of
Gamma_0(p)^+ on A, its order the largest order of an element fixing it, visible = its
stabiliser meets Gamma_0(p); pivot = a point of A fixed by an involution of
PSL(2, Z); u = (r - (x - e))/y (6.14). "Per period" = per 4 Reg, the length of the
geodesic on X(1) (l. 1970-1971, Rem 6.6's row label).

Method. Beads: box P1, every elliptic element of Gamma_0(p)^+ with enumerating
parameters (a, c) in [-60, 60]^2 (forms as in RA-062), fixed points exact, on-axis
exact, u exact in Q(sqrt p), k by exact match with eps^k. Pivots: every involution
[[a, b], [c, -a]] of PSL(2, Z) (a^2 + bc = -1, c >= 1, b determined) in a box, its
fixed point (a + i)/c tested on A exactly. Two pivot boxes are run: P2, |a| <= 60 and
c <= 60 (the size of the bead box), and W, |a| <= 1500 and c <= 1500 (wide). The
print does not give the scan's box, so the printed pivot LISTS are read two ways:
every printed k is a pivot (box-free claim, checked in W), and "the scan returns
exactly this list" (box-dependent; ADDENDUM 2026-11-23: now computed under the record's scan,
D2: |a| <= 80, b and c unbounded; P2 and W kept as context). Internal
cross-checks: each pivot's point is matched to a bead's point (x, y^2) exactly, and at
disc 8 every order-4 element is squared and the square checked to be the pivot
involution (an even-coset element of trace 0) fixing the same point.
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

print("RA-064 implementation A  (bead orders and pivots by scan, exact arithmetic in Q(sqrt p))")
print("python", sys.version.split()[0])
print()
REG = {2: mlog(1 + msqrt(2)), 5: mlog((1 + msqrt(5)) / 2)}
D = {}
for p in (2, 5):
    n, e, r2, r, eps = axis(p)
    b = bead_scan(p, 60)
    ks = sorted(k for k in b if isinstance(k, int))
    bad = [k for k in b if not isinstance(k, int)]
    # box-free visibility: an even-coset element in the box, or the square of an order-4 element
    vis = {}
    sq_of = {}
    for k in ks:
        d = b[k]
        v = d['visible']
        f4 = [M for cs, o, M in d['els'] if o == 4]
        if f4:
            a_, b_, c_, d_ = f4[0]
            sq = tuple(x // 2 for x in (a_ * a_ + b_ * c_, a_ * b_ + b_ * d_, c_ * a_ + d_ * c_, c_ * b_ + d_ * d_))
            okq = (sq[0] + sq[3] == 0 and sq[0] * sq[3] - sq[1] * sq[2] == 1 and sq[2] % p == 0
                   and F(sq[0] - sq[3], 2 * sq[2]) == d['x'] and F(4, 4 * sq[2] * sq[2]) == d['y2'])
            assert okq
            sq_of[k] = sq
            v = True
        vis[k] = v
    P2 = pivot_scan(p, 60, 60)
    t1 = time.time()
    W = pivot_scan(p, 1500, 1500)
    PD = pivot_scan_D2(p, 80)                                   # ADDENDUM D2: Prop 6.7's scan, |a| <= 80
    tW = time.time() - t1
    pk2 = sorted(k for k in P2 if isinstance(k, int)); pkW = sorted(k for k in W if isinstance(k, int))
    badW = [k for k in W if not isinstance(k, int)]
    pkD = sorted(k for k in PD if isinstance(k, int))
    D[p] = dict(pkD=pkD, b=b, ks=ks, bad=bad, vis=vis, sq_of=sq_of, P2=P2, W=W, pk2=pk2, pkW=pkW, badW=badW, eps=eps)
    print(f"disc {8 if p == 2 else 5} (p = {p}): beads in P1: k = {ks[0]}..{ks[-1]} ({len(ks)}; off the ladder {len(bad)})")
    print(f"  orders by k: {[(k, b[k]['order']) for k in ks]}")
    print(f"  visible by k (box-free): {[(k, 'v' if vis[k] else '-') for k in ks]}")
    print(f"  pivots, box P2 (|a| <= 60, c <= 60): k = {pk2}")
    print(f"  pivots, box W (|a| <= 1500, c <= 1500, {tW:.2f} s): k = {pkW}; off the ladder {len(badW)}")
    print(f"  ADDENDUM pivots, scan D2 (|a| <= 80, b and c unbounded): k = {pkD}; "
          f"involutions {[(k, PD[k][1]) for k in pkD]}")
    if p == 2:
        print(f"    the k = -5 pivot's involution is {W[-5][1] if -5 in W else 'absent'} (|a| = {abs(W[-5][1][0]) if -5 in W else '-'}), "
              f"so it lies outside |a| <= 80 under the form ((a, b), (c, -a)) with fixed point (a + i)/c")
    print(f"  pivot coordinates u (W): {[(k, str(W[k][0])) for k in pkW]}")
    print(f"  pivot involutions (W): {[(k, W[k][1]) for k in pkW]}")
    print()

def spacing_eps(p):
    b, ks, eps = D[p]['b'], D[p]['ks'], D[p]['eps']
    return all(b[k + 1]['u'] == b[k]['u'] * eps for k in ks if k + 1 in b)

def window(p):
    ks, pk = D[p]['ks'], D[p]['pkW']
    lo, hi = max(min(ks), min(pk)), min(max(ks), max(pk))
    return lo, hi

def piv_equals_odd_beads(p):
    b, ks, W, pk = D[p]['b'], D[p]['ks'], D[p]['W'], D[p]['pkW']
    lo, hi = window(p)
    beads_odd = {k for k in ks if lo <= k <= hi and k % 2}
    piv = {k for k in pk if lo <= k <= hi}
    # each pivot point IS the bead point of the same k (exact x, y^2)
    same_pt = all(F(W[k][1][0], W[k][1][2]) == b[k]['x'] and F(1, W[k][1][2] ** 2) == b[k]['y2'] for k in piv)
    return piv == beads_odd and same_pt, (lo, hi)

def per_period(p, which):
    if which == "beads": return sum(1 for k in D[p]['ks'] if 0 <= k < 4)
    return sum(1 for k in D[p]['pkW'] if 0 <= k < 4)

rows = []
def add(name, pr, ok, comp): rows.append((name, pr, ok, comp))
b2, b5 = D[2], D[5]
odd2 = [k for k in b2['ks'] if k % 2]; even2 = [k for k in b2['ks'] if not k % 2]
odd5 = [k for k in b5['ks'] if k % 2]; even5 = [k for k in b5['ks'] if not k % 2]
# Remark 6.6 table
add("6.6 disc 8 bead spacing Reg = ln(1+sqrt2)", "Reg Q(sqrt2)", spacing_eps(2), "u_{k+1}/u_k = 1 + sqrt2 exactly")
add("6.6 disc 5 bead spacing Reg = ln phi", "Reg Q(sqrt5)", spacing_eps(5), "u_{k+1}/u_k = phi exactly")
add("6.6 disc 8 positions k Reg, u = eps_8^k", "eps_8^k", not b2['bad'], f"{len(b2['ks'])} beads, all eps^k")
add("6.6 disc 5 positions k Reg, u = phi^k", "phi^k", not b5['bad'], f"{len(b5['ks'])} beads, all phi^k")
add("6.6 disc 8 odd k: order 4", "4", all(b2['b'][k]['order'] == 4 for k in odd2), sorted({b2['b'][k]['order'] for k in odd2}))
add("6.6 disc 8 odd k: stabiliser meets Gamma_0(2)", "yes", all(b2['vis'][k] for k in odd2), "all" if all(b2['vis'][k] for k in odd2) else "not all")
add("6.6 disc 5 odd k: order 2", "2", all(b5['b'][k]['order'] == 2 for k in odd5), sorted({b5['b'][k]['order'] for k in odd5}))
add("6.6 disc 5 odd k: stabiliser in Gamma_0(5)", "yes", all(b5['b'][k]['visible'] for k in odd5), "all" if all(b5['b'][k]['visible'] for k in odd5) else "not all")
add("6.6 disc 8 even k: order 2", "2", all(b2['b'][k]['order'] == 2 for k in even2), sorted({b2['b'][k]['order'] for k in even2}))
add("6.6 disc 8 even k: stabiliser wholly Fricke (box)", "yes", not any(b2['vis'][k] for k in even2), "no even-coset fixer in P1")
add("6.6 disc 5 even k: order 2", "2", all(b5['b'][k]['order'] == 2 for k in even5), sorted({b5['b'][k]['order'] for k in even5}))
add("6.6 disc 5 even k: stabiliser wholly Fricke (box)", "yes", not any(b5['vis'][k] for k in even5), "no even-coset fixer in P1")
add("6.6 disc 8 order pattern alternating 4/2", "alternating", all(b2['b'][k]['order'] == (4 if k % 2 else 2) for k in b2['ks']), "4/2 by parity of k")
add("6.6 disc 5 order pattern uniform 2", "uniform 2", all(b5['b'][k]['order'] == 2 for k in b5['ks']), "all 2")
add("6.6 disc 8 visibility alternating", "alternating", all(b2['vis'][k] == bool(k % 2) for k in b2['ks']), "visible iff k odd")
add("6.6 disc 5 visibility alternating", "alternating", all(b5['vis'][k] == bool(k % 2) for k in b5['ks']), "visible iff k odd")
add("6.6 disc 8 beads per X(1) period 4 Reg", "4", per_period(2, "beads") == 4, per_period(2, "beads"))
add("6.6 disc 5 beads per X(1) period 4 Reg", "4", per_period(5, "beads") == 4, per_period(5, "beads"))
add("6.6 disc 8 pivots seen from X(1) per period", "2", per_period(2, "pivots") == 2, per_period(2, "pivots"))
add("6.6 disc 5 pivots seen from X(1) per period", "2", per_period(5, "pivots") == 2, per_period(5, "pivots"))
# Remark 6.6 prose
ok21 = all(k in b2['W'] and b2['W'][k][1][2] % 2 == 0 and
           (b2['W'][k][1] == b2['sq_of'][k] or b2['W'][k][1] == tuple(-x for x in b2['sq_of'][k]))
           for k in odd2 if k in b2['W'])
add("6.6 disc 8: PSL2Z reaches the order-4 bead only via its square, an order-2 element of Gamma_0(2)",
    "yes", ok21, "pivot involution = (order-4 element)^2, lower-left even")
ok22 = all(b5['W'][k][1][2] % 5 == 0 for k in odd5 if k in b5['W'])
add("6.6 disc 5: an order-2 point outright (involution in Gamma_0(5))", "yes", ok22, "pivot involutions have 5 | c")
# an order-4 element of trace sqrt2 in the odd coset of Gamma_0(2)^+: (1/sqrt2)[[0,1],[-2,2]], its 4th power -I
A = (0, 1, -2, 2)
def mm(X, Y):
    a, b_, c, d_ = X; e_, f, g, h = Y
    return (a * e_ + b_ * g, a * f + b_ * h, c * e_ + d_ * g, c * f + d_ * h)
A4 = mm(mm(A, A), mm(A, A))
add("6.6 odd coset of Gamma_0(2)^+ has trace sqrt2 = 2cos(pi/4) < 2, order 4", "yes",
    A4 == (-4, 0, 0, -4) and mm(A, A) not in ((2, 0, 0, 2), (-2, 0, 0, -2)), "(1/sqrt2)(0,1,-2,2), M^4 = -I")
# odd coset of Gamma_0(5)^+: traces k sqrt5; elliptic iff k^2 * 5 < 4 iff k = 0; k = 1 realized by (1/sqrt5)(0,1,-5,5)
add("6.6 smallest nonzero odd-coset trace of Gamma_0(5)^+ is sqrt5 > 2", "yes",
    (0 * 5 - 1 * (-5)) == 5 and 1 * 1 * 5 > 4, "(1/sqrt5)(0,1,-5,5): det 1, trace sqrt5")
add("6.6 its only elliptic odd-coset trace is 0", "yes", [k for k in range(-3, 4) if k * k * 5 < 4] == [0], "k sqrt5 elliptic iff k = 0")
# Proposition 6.7
for p, lst in ((2, [-5, -3, -1, 1, 3, 5]), (5, [-7, -5, -3, -1, 1, 3, 5, 7, 9])):
    dd = D[p]; disc = 8 if p == 2 else 5
    add(f"6.7 disc {disc}: each listed k is a pivot", str(lst), all(k in dd['W'] for k in lst),
        "all in W" if all(k in dd['W'] for k in lst) else [k for k in lst if k not in dd['W']])
    if p == 2:
        PF = pivot_scan_frame(2, "program", 80)
        pkF = sorted(k for k in PF if isinstance(k, int))
        print(f"ADDENDUM 2, disc 8 pivots by k -- page frame (centre 1): {dd['pkD']}; program frame (centre 0): {pkF}")
        print(f"  program-frame involutions: {[(k, PF[k]) for k in pkF]}")
        add(f"6.7 disc 8: the scan returns exactly this list (|a| <= 80, program frame)", str(lst), pkF == lst,
            f"{pkF} (page frame: {dd['pkD']})")
    else:
        add(f"6.7 disc {disc}: the scan returns exactly this list (D2, |a| <= 80)", str(lst), dd['pkD'] == lst, f"{dd['pkD']} under D2")
    pk = dd['pkW']
    add(f"6.7 disc {disc}: spacing 2", "2", all(b - a == 2 for a, b in zip(pk, pk[1:])), "consecutive odd k" if all(b - a == 2 for a, b in zip(pk, pk[1:])) else pk)
    add(f"6.7 disc {disc}: per period", "2", per_period(p, "pivots") == 2, per_period(p, "pivots"))
for p in (2, 5):
    ok, (lo, hi) = piv_equals_odd_beads(p)
    add(f"6.7 disc {8 if p == 2 else 5}: the pivots are precisely the odd-k beads", "yes", ok, f"on k in [{lo}, {hi}]")
# Verification coordinates at disc 8
W2 = D[2]['W']
for k, u in ((1, Q(1, 1, 2)), (-1, Q(-1, 1, 2)), (3, Q(7, 5, 2)), (-3, Q(-7, 5, 2)), (5, Q(41, 29, 2)), (-5, Q(-41, 29, 2))):
    add(f"6.7 Verif. disc 8 pivot at u = {u}", str(u), k in W2 and W2[k][0] == u, f"k = {k}, {W2[k][1] if k in W2 else 'absent'}")

nr = nd = nu = 0
for name, pr, ok, comp in rows:
    if ok is None:
        v = "NOT DETERMINED (the print gives no scan box; P2 and W shown)"; nu += 1
    elif ok:
        v = "REPRODUCES"; nr += 1
    else:
        v = f"DIFFERS (printed {pr}, computed {comp})"; nd += 1
    print(f"  VALUE: {name:62s} printed: {pr:30s} computed: {str(comp):40s} -> {v}")
print()
print(f"runtime: {time.time() - T0:.2f} s")
print(f"RA-064 impl-a: {len(rows)} values · {nr} reproduce · {nd} differ · {nu} undetermined")
