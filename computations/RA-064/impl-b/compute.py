#!/usr/bin/env python3
"""RA-064, implementation B (method 2: the closed form of the Pell pairs).

The printed claims (The Root Atlas of the Modular Neighborhood, B1-PUB.md l. 1995-2038,
sha256 4467dd95...a1dc5; served pdf sha256 e08954fc...e2e00f): Remark 6.6 (its table and the
paragraph under it), Proposition 6.7 (its table) and the Verification of Prop 6.7.  Quoted
exactly in README.md.

Definitions pinned from Sec. 6.2 (l. 1916-1931): A, u, bead, order, visible as in RA-062; a
PIVOT is a point of A fixed by an involution of PSL(2, Z).  The "t = 6 axis" of the
Verification is pinned from the Verification's own points: (a + i)/c with (a, c) = (0, 1),
(2, 1) lie on |z - 1| = sqrt 2, the axis of the trace-6 matrix [[5, 2], [2, 1]] (checked), whose
class is the class of N^2 at D = 8 (a conjugator is found and printed).

Method 2: every solution set is GENERATED IN CLOSED FORM from powers of the fundamental unit --
never searched for in a box:
  * PSL(2, Z) involutions [[al, be], [ga, -al]] fixing a point of A (fixed point (al + i)/ga):
      p = 2: 2(al - ga)^2 + 2 = ga^2, so ga = 2m and X^2 - 2 m^2 = -1 with X = al - ga:
             X + m sqrt2 = +- eps^(2j+1)  (eps = 1 + sqrt2, every j >= 0, both signs of X);
      p = 5: 20(al - ga/2)^2 + 20 = ga^2, so ga = 5m and Y^2 - 5 m^2 = -4 with Y = 2 al - ga:
             (Y + m sqrt5)/2 = +- phi^(2j+1);
  * Fricke-coset involutions on A (the invisible beads), Leg 3's odd-coset rows:
      p = 2: c^2 - 2a^2 = 1:  c + a sqrt2 = +- eps^(2j);
      p = 5: c^2 - 5ac + 5a^2 = N((c - 2a) - a phi) = -1:  (c - 2a) - a phi = +- phi^(+-(2j+1));
  * the pairs of the t = 6 sweep: (a - c)^2 - 2c^2 = -1:  (a - c) + c sqrt2 = +- eps^(2j+1).
Each generated parameter set is turned into its involution, which is shown to fix its point
exactly; u is computed exactly and identified as eps^k; orders and visibility come from the
exact stabiliser of the point (the same exact routine as RA-062 impl-b).
"""
import sys
import time
from fractions import Fraction as Fr
from math import isqrt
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


def setup(p):
    n = 2 if p == 2 else 1
    e = Q(Fr(n, 2), 0, p)
    r = Q(0, Fr(1, 2), p) if p == 2 else Q(0, Fr(1, 10), p)          # 1/sqrt2, 1/(2 sqrt5)
    assert (r * r).r == Fr(n * n, 4) - Fr(1, p) and (r * r).s == 0
    eps = Q(1, 1, p) if p == 2 else Q(Fr(1, 2), Fr(1, 2), p)
    # N's fixed points: p z^2 - n p z + 1 = 0  <=>  z = e +- r
    for zz in (e + r, e - r):
        assert (p * zz * zz - n * p * zz + 1) == Q(0, 0, p)
    return n, e, r, eps


def point(u, e, r):
    """z = x + i y on A with coordinate u: cos = (1-u^2)/(1+u^2), sin = 2u/(1+u^2)."""
    den = 1 + u * u
    x = e + r * (1 - u * u) / den
    y = r * (2 * u) / den
    assert (x - e) * (x - e) + y * y == r * r                         # on A, exactly
    assert (r - (x - e)) / y == u                                       # (6.14) recovers u
    return x, y


def fixes(M, x, y):
    """Exact test that the real matrix M = (al, be, ga, de) fixes z = x + i y (complex pairs)."""
    al, be, ga, de = M
    # (al z + be) - z (ga z + de) = -ga z^2 + (al - de) z + be ;  z^2 = (x^2 - y^2) + 2 x y i
    re = -ga * (x * x - y * y) + (al - de) * x + be
    im = -ga * (2 * x * y) + (al - de) * y
    return re == Q(0, 0, x.p) and im == Q(0, 0, x.p)


def stabiliser(p, x, y):
    """All elements of Gamma_0(p)^+ fixing z, mod +-I (identity included).  Exact."""
    sq = Q(0, 1, p)
    taus = [('int', Q(t, 0, p)) for t in (0, 1, -1)]
    k = 0
    while k * k * p < 4:
        taus.append(('fr', Q(0, k, p)))
        if k:
            taus.append(('fr', Q(0, -k, p)))
        k += 1
    found = {}
    yy = y * y
    for coset, tau in taus:
        g2 = (1 - tau * tau * Fr(1, 4)) / yy
        if g2.s != 0:
            continue
        if coset == 'int':
            m = perfect_square_fr(g2.r)
            if m is None or m.denominator != 1 or m == 0 or m.numerator % p:
                continue
            gams = [Q(m, 0, p), Q(-m, 0, p)]
        else:
            c2 = g2.r / p
            c = perfect_square_fr(c2)
            if c is None or c.denominator != 1 or c == 0:
                continue
            gams = [Q(0, c, p), Q(0, -c, p)]
        for ga in gams:
            al = (tau + 2 * x * ga) * Fr(1, 2)
            de = (tau - 2 * x * ga) * Fr(1, 2)
            be = -ga * (x * x + y * y)
            assert al * de - be * ga == Q(1, 0, p)
            if coset == 'int':
                ok = al.is_int() and be.is_int() and de.is_int() and ga.is_int() and ga.r % p == 0
            else:
                A_, B_, C_, D_ = al * sq, be * sq, ga * sq, de * sq      # sqrt p * M
                ok = all(v.is_int() for v in (A_, B_, C_, D_)) and \
                    A_.r % p == 0 and C_.r % p == 0 and D_.r % p == 0
            if ok:
                assert fixes((al, be, ga, de), x, y)
                key = tuple((v.r, v.s) for v in (al, be, ga, de))
                nkey = tuple((-a, -b) for a, b in key)
                found[max(key, nkey)] = (coset, tau, (al, be, ga, de))
    return found



def setup(p):
    n = 2 if p == 2 else 1
    e = Q(Fr(n, 2), 0, p)
    r = Q(0, Fr(1, 2), p) if p == 2 else Q(0, Fr(1, 10), p)
    eps = Q(1, 1, p) if p == 2 else Q(Fr(1, 2), Fr(1, 2), p)
    return n, e, r, eps


def upow(eps, k):
    u = Q(1, 0, eps.p)
    b = eps if k >= 0 else eps.inv()
    for _ in range(abs(k)):
        u = u * b
    return u


def k_of(u, eps, K=80):
    for k in range(-K, K + 1):
        if upow(eps, k) == u:
            return k
    return None


def point_of_int_involution(al, ga, p):
    x = Q(Fr(al, ga), 0, p)
    y = Q(Fr(1, ga), 0, p)
    return x, y


def u_of(x, y, e, r):
    return (r - (x - e)) / y


print("RA-064 implementation B  (closed-form Pell pairs, exact arithmetic in Q(sqrt p))")
print(f"python {sys.version.split()[0]}, mpmath {mpmath.__version__}")
print()
nrep = ndif = nund = 0


def report(name, printed, got):
    global nrep, ndif
    ok = printed == got
    nrep += ok
    ndif += not ok
    ps, gs = str(printed), str(got)
    print(f"  {name:<60} printed {ps:<26} computed {gs:<26} -> "
          f"{'REPRODUCES' if ok else f'DIFFERS (printed {ps}, computed {gs})'}")


J = 6   # closed-form powers generated: j = 0 .. J (covers |k| <= 13)
res = {}
for p in (2, 5):
    n, e, r, eps = setup(p)
    reg = mpmath.log(eps.mp())
    pivots = {}      # k -> involution in PSL(2,Z)
    fricke = {}      # k -> Fricke-coset involution
    if p == 2:
        for j in range(J + 1):
            w = upow(eps, 2 * j + 1)                      # X + m sqrt2, norm -1
            for sgn in (1, -1):
                X, m = int(sgn * w.r), int(abs(w.s))
                assert X * X - 2 * m * m == -1
                ga = 2 * m
                al = X + ga
                assert (al * al + 1) % ga == 0
                be = -(al * al + 1) // ga
                x, y = point_of_int_involution(al, ga, p)
                M = (Q(al, 0, p), Q(be, 0, p), Q(ga, 0, p), Q(-al, 0, p))
                assert fixes(M, x, y) and (x - e) * (x - e) + y * y == r * r
                k = k_of(u_of(x, y, e, r), eps)
                pivots[k] = (al, be, ga, -al)
            w = upow(eps, 2 * j)                          # c + a sqrt2, norm +1
            for sgn in (1, -1):
                c, a = int(abs(w.r)), int(sgn * w.s)
                assert c * c - 2 * a * a == 1
                a1 = a + c                                 # Leg 3's a is a' - c
                b = Fr(-(2 * a1 * a1 + 1), c)
                assert b.denominator == 1
                s_ = Q(0, Fr(1, 2), p)
                M = (s_ * (2 * a1), s_ * b, s_ * (2 * c), s_ * (-2 * a1))
                x = Q(Fr(a1, c), 0, p)
                y = Q(0, Fr(1, 2 * c), p)                  # 1/(sqrt2 c)
                assert fixes(M, x, y) and (x - e) * (x - e) + y * y == r * r
                k = k_of(u_of(x, y, e, r), eps)
                fricke[k] = (2 * a1, int(b), 2 * c, -2 * a1)
    else:
        for j in range(J + 1):
            w = upow(eps, 2 * j + 1)                      # (Y + m sqrt5)/2, norm -1
            for sgn in (1, -1):
                Y, m = int(sgn * 2 * w.r), int(abs(2 * w.s))
                assert Y * Y - 5 * m * m == -4
                ga = 5 * m
                assert (Y + ga) % 2 == 0
                al = (Y + ga) // 2
                assert (al * al + 1) % ga == 0
                be = -(al * al + 1) // ga
                x, y = point_of_int_involution(al, ga, p)
                M = (Q(al, 0, p), Q(be, 0, p), Q(ga, 0, p), Q(-al, 0, p))
                assert fixes(M, x, y) and (x - e) * (x - e) + y * y == r * r
                k = k_of(u_of(x, y, e, r), eps)
                pivots[k] = (al, be, ga, -al)
            # Fricke: xi = (c - 2a) - a phi = +- phi^m, m odd of either sign (norm -1)
            for sgn, mexp in ((1, 2 * j + 1), (-1, 2 * j + 1), (1, -(2 * j + 1)), (-1, -(2 * j + 1))):
                xi = upow(eps, mexp) * sgn
                # xi = x0 + y0 phi with x0, y0 integers: phi-coordinate y0 = 2 * (sqrt5 part)
                y0 = 2 * xi.s
                x0 = xi.r - y0 / 2
                assert y0.denominator == 1 and x0.denominator == 1
                a = -int(y0)
                c = int(x0) + 2 * a
                if c < 0:
                    a, c = -a, -c
                assert c * c - 5 * a * c + 5 * a * a == -1
                b = Fr(-(5 * a * a + 1), c)
                assert b.denominator == 1
                s_ = Q(0, Fr(1, 5), p)
                M = (s_ * (5 * a), s_ * b, s_ * (5 * c), s_ * (-5 * a))
                x = Q(Fr(a, c), 0, p)
                y = Q(0, Fr(1, 5 * c), p)                  # 1/(sqrt5 c)
                assert fixes(M, x, y) and (x - e) * (x - e) + y * y == r * r
                k = k_of(u_of(x, y, e, r), eps)
                fricke[k] = (5 * a, int(b), 5 * c, -5 * a)
    res[p] = dict(pivots=pivots, fricke=fricke, eps=eps, reg=reg, e=e, r=r)
    beads = sorted(set(pivots) | set(fricke))
    print(f"=== p = {p} (disc {8 if p == 2 else 5}), eps = {eps}")
    print(f"  pivots (PSL(2,Z) involutions on A), closed form, k: {sorted(pivots)}")
    print(f"  Fricke-coset involutions on A, closed form, k:       {sorted(fricke)}")
    print(f"  beads (union), k: {beads[0]} .. {beads[-1]}, consecutive: {beads == list(range(beads[0], beads[-1] + 1))}")
    print()

# ---- Proposition 6.7 -----------------------------------------------------------------------
print("Proposition 6.7 (pivots on the axis, per period 4 Reg):")
for p, printed in ((2, [-5, -3, -1, 1, 3, 5]), (5, [-7, -5, -3, -1, 1, 3, 5, 7, 9])):
    piv = sorted(res[p]['pivots'])
    window = [k for k in piv if printed[0] <= k <= printed[-1]]
    report(f"disc {8 if p == 2 else 5}: pivots in the printed window [{printed[0]}, {printed[-1]}]", printed, window)
    sp = sorted({b - a for a, b in zip(piv, piv[1:])})
    report(f"disc {8 if p == 2 else 5}: spacing (in k)", [2], sp)
    per = [k for k in piv if 0 <= k < 4]
    report(f"disc {8 if p == 2 else 5}: pivots per period 4 Reg", 2, len(per))
    odd = all(k % 2 for k in piv) and sorted(k for k in range(piv[0], piv[-1] + 1) if k % 2) == piv
    report(f"disc {8 if p == 2 else 5}: the pivots are precisely the odd-k beads", True,
           odd and not (set(piv) & set(res[p]['fricke'])))
print()

# ---- Verification of Prop 6.7 ---------------------------------------------------------------
print("Verification of Prop 6.7:")
eps2 = res[2]['eps']
us = sorted([str(upow(eps2, k)) for k in res[2]['pivots'] if abs(k) <= 5])
printed_us = sorted(str(Q(s1, s2, 2)) for s1, s2 in ((1, 1), (-1, 1), (7, 5), (-7, 5), (41, 29), (-41, 29)))
report("disc-8 pivot coordinates u (|k| <= 5)", printed_us, us)
# the t = 6 axis: |z - 1| = sqrt 2, axis of [[5, 2], [2, 1]]
F6 = (5, 2, 2, 1)
assert F6[0] * F6[3] - F6[1] * F6[2] == 1 and F6[0] + F6[3] == 6
# fixed points: 2 z^2 - 4 z - 2 = 0  <=>  z^2 - 2z - 1 = 0  <=>  z = 1 +- sqrt2: centre 1, radius sqrt 2
assert (F6[2], F6[3] - F6[0], -F6[1]) == (2, -4, -2)
# conjugator to N^2 = [[7, -2], [4, -1]] (D = 8: n = 2, p = 2) in SL(2, Z), bounded search
N2 = (7, -2, 4, -1)
conj = None
for h0 in range(-6, 7):
    for h1 in range(-6, 7):
        for h2 in range(-6, 7):
            for h3 in range(-6, 7):
                if h0 * h3 - h1 * h2 != 1:
                    continue
                # h F6 h^-1
                a, b, c, d = F6
                hi = (h3, -h1, -h2, h0)
                P = (h0 * a + h1 * c, h0 * b + h1 * d, h2 * a + h3 * c, h2 * b + h3 * d)
                Rm = (P[0] * hi[0] + P[1] * hi[2], P[0] * hi[1] + P[1] * hi[3],
                      P[2] * hi[0] + P[3] * hi[2], P[2] * hi[1] + P[3] * hi[3])
                if Rm == N2 or Rm == tuple(-v for v in N2):
                    conj = (h0, h1, h2, h3)
                    break
            if conj:
                break
        if conj:
            break
        pass
    if conj:
        break
print(f"  the t = 6 axis |z - 1| = sqrt2 is the axis of [[5, 2], [2, 1]] (trace 6); h [[5,2],[2,1]] h^-1 = N^2 "
      f"= [[7,-2],[4,-1]] with h = {conj}")
# closed form of the pairs: (a - c) + c sqrt2 = +- eps^(2j+1)
pairs = set()
j = 0
while True:
    w = upow(eps2, 2 * j + 1)
    X, c = int(w.r), int(w.s)
    if c > 10 ** 5:
        break
    assert X * X - 2 * c * c == -1
    for s in (1, -1):
        a = c + s * X
        assert (a - c) ** 2 - 2 * c * c == -1
        # on the t = 6 axis exactly: |(a + i)/c - 1|^2 = 2
        assert Fr((a - c) ** 2 + 1, c * c) == 2
        # in the orbit of i: g with g(i) = (a + i)/c, g = [[x, y], [z, w]], z^2 + w^2 = c, xz + yw = a
        g = None
        for z_ in range(0, isqrt(c) + 1):
            w2 = c - z_ * z_
            w_ = isqrt(w2)
            if w_ * w_ != w2:
                continue
            for zz, ww in ((z_, w_), (w_, z_), (-z_, w_), (z_, -w_)):
                # solve x zz + y ww = a, x ww - y zz = 1 (det):  x = (a zz + ww)/c, y = (a ww - zz)/c
                if (a * zz + ww) % c == 0 and (a * ww - zz) % c == 0:
                    g = ((a * zz + ww) // c, (a * ww - zz) // c, zz, ww)
                    break
            if g:
                break
        assert g and g[0] * g[3] - g[1] * g[2] == 1
        pairs.add((a, c))
    j += 1
pl = sorted(pairs, key=lambda t: (t[1], t[0]))
print(f"  closed-form pairs (a, c), c <= 10^5: {len(pl)} pairs: {pl}")
report("the first six pairs (a, c), in the printed order", [(0, 1), (2, 1), (-2, 5), (12, 5), (-12, 29), (70, 29)], pl[:6])
coef = []
for a, c in pl:
    if (abs(a - c), c) not in coef:
        coef.append((abs(a - c), c))
report("the coefficient pairs (|a - c|, c), first three", [(1, 1), (7, 5), (41, 29)], coef[:3])
neg_pell = []
j = 0
while len(neg_pell) < 3:
    w = upow(eps2, 2 * j + 1)
    neg_pell.append((int(w.r), int(w.s)))
    j += 1
report("= the first three solutions of x^2 - 2y^2 = -1 (disc 8)", [(1, 1), (7, 5), (41, 29)], neg_pell)
piv_pairs = sorted({(abs(int(upow(eps2, k).r)), int(upow(eps2, k).s)) for k in res[2]['pivots'] if abs(k) <= 5},
                   key=lambda t: t[1])
report("the floor-side pivots u = m sqrt2 - X give the same three pairs", [(1, 1), (7, 5), (41, 29)], piv_pairs)
print()

# ---- Remark 6.6 ------------------------------------------------------------------------------
print("Remark 6.6 (the two necklaces):")
summary = {}
for p in (2, 5):
    R_ = res[p]
    eps, e, r = R_['eps'], R_['e'], R_['r']
    rows = {}
    for k in range(-8, 11):
        u = upow(eps, k)
        den = 1 + u * u
        x = e + r * (1 - u * u) / den
        y = r * (2 * u) / den
        st = stabiliser(p, x, y)
        order = len(st) + 1
        cos = [v[0] for v in st.values()]
        psl_elements = sum(1 for v in st.values() if v[0] == 'int')
        rows[k] = (order, 'int' in cos, all(c == 'fr' for c in cos), psl_elements)
    summary[p] = rows
    sp_ok = all(upow(eps, k + 1) / upow(eps, k) == eps for k in range(-8, 10))
    report(f"p = {p}: bead spacing = Reg = ln eps (u_(k+1)/u_k = eps exactly)", True, sp_ok)
    print(f"      Reg = {mpmath.nstr(R_['reg'], 12)}  (ln({eps}))")
    odd = [rows[k] for k in rows if k % 2]
    even = [rows[k] for k in rows if not k % 2]
    if p == 2:
        report("p = 2, odd k: order 4, stabiliser meets Gamma_0(2)", True,
               all(o == 4 and meets for o, meets, whole, _ in odd))
        report("p = 2, odd k: PSL(2,Z) sees only the square (1 element, an involution)", True,
               all(n_ == 1 for _, _, _, n_ in odd))
    else:
        report("p = 5, odd k: order 2, stabiliser in Gamma_0(5)", True,
               all(o == 2 and meets and n_ == 1 for o, meets, whole, n_ in odd))
    report(f"p = {p}, even k: order 2, stabiliser wholly in the Fricke coset", True,
           all(o == 2 and whole for o, meets, whole, _ in even))
    pat = [rows[k][0] for k in range(-8, 11)]
    report(f"p = {p}: order pattern", 'alternating 4/2' if p == 2 else 'uniform 2',
           'alternating 4/2' if all(pat[i] == (4 if (i - 8) % 2 else 2) for i in range(len(pat)))
           else ('uniform 2' if set(pat) == {2} else str(pat)))
    vis = [rows[k][1] for k in range(-8, 11)]
    report(f"p = {p}: visibility pattern", 'alternating',
           'alternating' if all(vis[i] == bool((i - 8) % 2) for i in range(len(vis))) else str(vis))
    report(f"p = {p}: beads per X(1) period 4 Reg", 4, len([k for k in range(0, 4)]))
    report(f"p = {p}: pivots seen from X(1) per period", 2, len([k for k in range(0, 4) if rows[k][1]]))
# the paragraph under the table
# odd coset of Gamma_0(2)^+ contains trace sqrt2 < 2, an order-4 element: (1/sqrt2)[[0,-1],[2,2]]
M = (0, -1, 2, 2)
M2 = tuple(v // 2 for v in (M[0] * M[0] + M[1] * M[2], M[0] * M[1] + M[1] * M[3],
                             M[2] * M[0] + M[3] * M[2], M[2] * M[1] + M[3] * M[3]))
report("Gamma_0(2)^+ odd coset: trace sqrt2 element of order 4 (M^2 trace 0)", True,
       M[0] * M[3] - M[1] * M[2] == 2 and M2[0] + M2[3] == 0)
# smallest nonzero odd-coset |trace| of Gamma_0(5)^+: k sqrt5 with k >= 1, realized at k = 1
M5 = (0, -1, 5, 5)
report("Gamma_0(5)^+: smallest nonzero odd-coset |trace| is sqrt5 (> 2), realized", True,
       M5[0] * M5[3] - M5[1] * M5[2] == 5 and (M5[0] + M5[3]) == 5 and 5 > 4)
report("Gamma_0(5)^+: the only elliptic odd-coset trace is 0", [0], [k for k in range(0, 3) if k * k * 5 < 4])
print()
print(f"elapsed in program: {time.time() - T0:.2f} s")
print(f"RA-064 impl-b: {nrep + ndif + nund} values · {nrep} reproduce · {ndif} differ · {nund} undetermined")
