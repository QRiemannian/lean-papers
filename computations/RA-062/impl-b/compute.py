#!/usr/bin/env python3
"""RA-062, implementation B (method 2: the Pell parametrisation of Thm 6.8's legs).

The printed claim (The Root Atlas of the Modular Neighborhood, B1-PUB.md l. 1938-1972,
sha256 4467dd95...a1dc5; served pdf sha256 e08954fc...e2e00f): Observation 6.4 and its two
tables.  Quoted exactly in README.md.

Definitions pinned from Sec. 6.2 (l. 1916-1931) and Prop 3.1:
  * N = T^n w_p = (1/sqrt p)[[n p, -1], [p, 0]]; at p = 2 (D = 8) n = 2, at p = 5 (D = 5) n = 1;
    its axis A is the semicircle of centre e = n/2 and radius r = sqrt(n^2/4 - 1/p);
  * the coordinate u(z) = (r - (x - e))/y on A (6.14), s = ln u;
  * a bead is an elliptic fixed point of Gamma_0(p)^+ on A; its order is the order of its
    stabiliser in Gamma_0(p)^+ / {+-I}; it is VISIBLE when the stabiliser meets Gamma_0(p).

Method 2: for every k, the point u = eps^k is placed on A in exact arithmetic in Q(sqrt p), its
Pell parameters are READ OFF u by inverting the coordinate formulas of Leg 3's table
(l. 2085-2090), the parameters are tested for integrality and against the Pell-type equation of
their coset, the involution they name is BUILT and shown to fix the point exactly.  The order and
the visibility are then decided by the full stabiliser of the point, computed exactly: an
element of trace tau fixing z = x + iy has lower-left gamma with gamma^2 = (1 - tau^2/4)/y^2 and
is then determined; it lies in Gamma_0(p) iff its entries are integers with p | gamma, and in
the Fricke coset iff sqrt(p) x (its entries) has the shape [[p a, b], [p c, p d]].  The elliptic
traces tau tried are every value the cosets can carry below 2 in absolute value (0, +-1 on the
integer coset; k sqrt p with k^2 p < 4 on the Fricke coset).  No floating point enters a decision.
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


def pell_params(p, u):
    """Invert Leg 3's coordinate formulas; return (coset, params, equation value) for the
    coset whose parameters come out integral and satisfy that coset's equation."""
    out = []
    if p == 5:
        C = 10 * u.s
        a = C / 2 - u.r
        if C.denominator == 1 and a.denominator == 1 and C * C - 5 * a * C + 5 * a * a == -5:
            out.append(('even (Gamma_0(5))', (int(a), int(C)), 'C^2 - 5aC + 5a^2 = -5'))
        c = 2 * u.r
        a = c / 2 - u.s
        if c.denominator == 1 and a.denominator == 1 and c * c - 5 * a * c + 5 * a * a == -1:
            out.append(('odd (Fricke)', (int(a), int(c)), 'c^2 - 5ac + 5a^2 = -1'))
    else:
        C = 2 * u.s
        a = -u.r
        if C.denominator == 1 and a.denominator == 1 and C * C - 2 * a * a == 2:
            out.append(('even (Gamma_0(2))', (int(a), int(C)), 'C^2 - 2a^2 = 2'))
        c = u.r
        a = -u.s
        if c.denominator == 1 and a.denominator == 1 and c * c - 2 * a * a == 1:
            out.append(('odd (Fricke)', (int(a), int(c)), 'c^2 - 2a^2 = 1'))
    return out


def involution_from_params(p, coset, prm):
    """The involution Leg 3's parameters name (matrix entries as Q elements)."""
    a, C = prm
    if p == 5 and coset.startswith('even'):
        b = Fr(-(a * a + 1), C)
        return (Q(a, 0, p), Q(b, 0, p), Q(C, 0, p), Q(-a, 0, p))
    if p == 5:
        c = C
        b = Fr(-(5 * a * a + 1), c)
        s = Q(0, Fr(1, 5), p)            # 1/sqrt5
        return (s * (5 * a), s * b, s * (5 * c), s * (-5 * a))
    if coset.startswith('even'):
        a1 = a + C                        # the table's a is shifted: a = a' - C
        b = Fr(-(a1 * a1 + 1), C)
        return (Q(a1, 0, p), Q(b, 0, p), Q(C, 0, p), Q(-a1, 0, p))
    c = C
    a1 = a + c                            # a = a' - c
    b = Fr(-(2 * a1 * a1 + 1), c)
    s = Q(0, Fr(1, 2), p)                 # 1/sqrt2
    return (s * (2 * a1), s * b, s * (2 * c), s * (-2 * a1))


print("RA-062 implementation B  (Pell parametrisation, exact arithmetic in Q(sqrt p))")
print(f"python {sys.version.split()[0]}, mpmath {mpmath.__version__}")
print()

PRINTED = {
    2: {'range': (-5, 5), 'count': 11, 'orders': 'alternating 4 / 2',
        'rows': {-3: ('-2.644121', 4, Q(-7, 5, 2), 'yes'), -2: ('-1.762747', 2, Q(3, -2, 2), 'no'),
                 -1: ('-0.881374', 4, Q(-1, 1, 2), 'yes'), 0: ('0.000000', 2, Q(1, 0, 2), 'no (= w_2)'),
                 1: ('0.881374', 4, Q(1, 1, 2), 'yes'), 2: ('1.762747', 2, Q(3, 2, 2), 'no'),
                 3: ('2.644121', 4, Q(7, 5, 2), 'yes')}},
    5: {'range': (-8, 10), 'count': 19, 'orders': 'every order 2',
        'rows': {-2: ('-0.962424', 2, Q(Fr(3, 2), Fr(-1, 2), 5), 'no'),
                 -1: ('-0.481212', 2, Q(Fr(-1, 2), Fr(1, 2), 5), 'yes'),
                 0: ('0.000000', 2, Q(1, 0, 5), 'no (= w_5)'),
                 1: ('0.481212', 2, Q(Fr(1, 2), Fr(1, 2), 5), 'yes'),
                 2: ('0.962424', 2, Q(Fr(3, 2), Fr(1, 2), 5), 'no'),
                 3: ('1.443635', 2, Q(2, 1, 5), 'yes'),
                 4: ('1.924847', 2, Q(Fr(7, 2), Fr(3, 2), 5), 'no')}},
}

nrep = ndif = nund = 0


def verdict(printed, got, note=''):
    global nrep, ndif
    if printed == got:
        nrep += 1
        return 'REPRODUCES'
    ndif += 1
    return f'DIFFERS (printed {printed}, computed {got}){note}'


for p in (2, 5):
    n, e, r, eps = setup(p)
    reg = mpmath.log(eps.mp())
    lo, hi = PRINTED[p]['range']
    print(f"=== p = {p}: N = (1/sqrt{p})[[{n * p}, -1], [{p}, 0]], axis A: centre {e}, radius {r} "
          f"(= sqrt({n}^2/4 - 1/{p})), eps = {eps}, Reg = {mpmath.nstr(reg, 12)}")
    # the elliptic traces each coset carries (Leg 2, re-derived by direct search): integer coset
    # trace +-1 needs a(+-1 - a) = 1 mod p
    t1 = any((a * (1 - a) - 1) % p == 0 for a in range(p))
    print(f"  integer coset has an element of trace 1: {t1};  Fricke traces k sqrt{p} with k^2 {p} < 4: "
          f"{[k for k in range(0, 3) if k * k * p < 4]}  -> elliptic orders "
          f"{'{2, 4}' if p == 2 else '{2}'} (all even)")
    rows = {}
    for k in range(lo - 3, hi + 4):
        u = Q(1, 0, p)
        base = eps if k >= 0 else eps.inv()
        for _ in range(abs(k)):
            u = u * base
        x, y = point(u, e, r)
        pr = pell_params(p, u)
        assert len(pr) == 1, (k, pr)
        coset, prm, eq = pr[0]
        inv = involution_from_params(p, coset, prm)
        assert fixes(inv, x, y)
        tr = inv[0] + inv[3]
        assert tr == Q(0, 0, p)
        stab = stabiliser(p, x, y)
        order = len(stab) + 1
        visible = any(v[0] == 'int' for v in stab.values())
        # Pell: the norm of u = eps^k is (-1)^k
        rows[k] = dict(u=u, coset=coset, prm=prm, eq=eq, order=order, visible=visible, stab=stab,
                       s=mpmath.nstr(k * reg, 7) if k else '0.000000', x=x, y=y)
    print("   k   s = k Reg     u = eps^k             Pell coset / parameters / equation               order visible")
    for k in range(lo, hi + 1):
        R_ = rows[k]
        print(f"  {k:>3}  {float(k * reg):>10.6f}  {str(R_['u']):<22} {R_['coset']:<18} {str(R_['prm']):<12} "
              f"{R_['eq']:<24} {R_['order']:>3}   {'yes' if R_['visible'] else 'no'}")
    print("  table rows against the print:")
    for k, (ps, po, pu, pv) in PRINTED[p]['rows'].items():
        R_ = rows[k]
        sv = f"{float(k * reg):.6f}"
        if k == 0:
            sv = '0.000000'
        v1 = verdict(ps, sv)
        v2 = verdict(po, R_['order'])
        v3 = verdict(str(pu), str(R_['u']))
        vis = 'yes' if R_['visible'] else 'no'
        if k == 0:
            # the cell reads "no (= w_p)": visibility, and the identification of the stabiliser with w_p
            v4 = verdict('no', vis)
            gens = [m for m in R_['stab'].values()]
            # w_p = (1/sqrt p)[[0, -1], [p, 0]]
            s_ = Q(0, Fr(1, p), p)
            wpM = (Q(0, 0, p), s_ * (-1), s_ * p, Q(0, 0, p))
            wp_fixes = fixes(wpM, R_['x'], R_['y'])
            gen = gens[0][2]
            gs = tuple(str(g * Q(0, 1, p)) for g in gen)
            v5 = verdict('= w_' + str(p), 'w_p fixes the k = 0 bead' if wp_fixes else
                         f'w_{p} does not fix it; its stabiliser is generated by (1/sqrt{p})*[[{gs[0]}, {gs[1]}], [{gs[2]}, {gs[3]}]]',
                         ' [RC-03]')
            print(f"    k = {k:>2}: s {v1}; order {v2}; u {v3}; visible {v4}; '(= w_{p})' {v5}")
            # second, independent check: the fixed point of w_p is i/sqrt p; is it on A at all?
            on_A = (e * e + Fr(1, p)) == r * r          # |i/sqrt p - e|^2 = e^2 + 1/p  vs  r^2
            print(f"      cross-check: w_{p}'s fixed point i/sqrt{p} lies on A: {on_A} "
                  f"(|i/sqrt p - e|^2 = {e * e + Fr(1, p)}, r^2 = {r * r}); stabiliser elements found at u = 1: "
                  f"{len(R_['stab'])}")
        else:
            v4 = verdict(pv, vis)
            print(f"    k = {k:>2}: s {v1}; order {v2}; u {v3}; visible {v4}")
    # the range: a bead with the stated order pattern at every k in the printed window
    ks = list(range(lo, hi + 1))
    if p == 2:
        pattern_ok = all(rows[k]['order'] == (4 if k % 2 else 2) for k in ks)
    else:
        pattern_ok = all(rows[k]['order'] == 2 for k in ks)
    vis_ok = all(rows[k]['visible'] == (k % 2 != 0) for k in ks)
    print(f"  beads at every k in [{lo}, {hi}] ({len(ks)} consecutive k), u = eps^k:  "
          f"{verdict(PRINTED[p]['count'], len(ks))}")
    print(f"  order pattern '{PRINTED[p]['orders']}' over the window: {verdict(True, pattern_ok)}")
    print(f"  visibility alternating (odd k visible) over the window: {verdict(True, vis_ok)}")
    # per period of N^2 = 4 Reg: beads with 0 <= s < 4 Reg are k = 0, 1, 2, 3
    per = [k for k in range(0, 4)]
    print(f"  beads per period 4 Reg: {verdict(4, len(per))};  visible among them: "
          f"{verdict(2, sum(rows[k]['visible'] for k in per))}")
    # no bead off the ladder: every solution of the two Pell-type equations with |params| <= 400
    # gives a u that is a power of eps (closed check, exact)
    off = 0
    nsol = 0
    powers = {}
    u = Q(1, 0, p)
    for k in range(0, 60):
        powers[u] = k
        powers[u.inv()] = -k
        u = u * eps
    for a in range(-400, 401):
        for C in range(1, 401):
            cands = []
            if p == 5:
                if C * C - 5 * a * C + 5 * a * a == -5:
                    cands.append(Q(Fr(C, 2) - a, Fr(C, 10), p))
                if C * C - 5 * a * C + 5 * a * a == -1:
                    cands.append(Q(Fr(C, 2), Fr(C, 2) - a, p))
            else:
                if C * C - 2 * a * a == 2:
                    cands.append(Q(-a, Fr(C, 2), p))
                if C * C - 2 * a * a == 1:
                    cands.append(Q(C, -a, p))
            for uu in cands:
                nsol += 1
                if uu not in powers:
                    off += 1
    box = sorted({powers[uu] for a in range(-60, 61) for C in range(1, 61)
                  for uu in ((([Q(Fr(C, 2) - a, Fr(C, 10), p)] if C * C - 5 * a * C + 5 * a * a == -5 else []) +
                              ([Q(Fr(C, 2), Fr(C, 2) - a, p)] if C * C - 5 * a * C + 5 * a * a == -1 else []))
                             if p == 5 else
                             (([Q(-a, Fr(C, 2), p)] if C * C - 2 * a * a == 2 else []) +
                              ([Q(C, -a, p)] if C * C - 2 * a * a == 1 else [])))})
    print(f"  for the record: a +-60 box over Leg 3's own parameters (|a| <= 60, 1 <= C <= 60) returns "
          f"{len(box)} k: {box}")
    print(f"  control: all {nsol} solutions of the two Pell-type equations with |a| <= 400, 1 <= C <= 400 "
          f"land on u = eps^k: off-ladder {off}")
    print()

# ---- ADDENDUM (ADDENDUM-c2-pinned-definitions.md, D2): the +-60 box, pinned after the fact ------
# The box is not on the page; it was found in the lab's record and pinned by the orchestrator.
# Gamma_0(p): elements [[al, b], [c, t - al]] with t in {0, +1, -1}, |al| <= 60, b over EVERY divisor
# (both signs) of the determinant condition b c = al (t - al) - 1, c = that / b, kept when p | c.
# Fricke coset: (1/sqrt p)[[p a, b], [p c, p d]] with |a| <= 60, elliptic trace k sqrt p (k^2 p < 4),
# d = k - a, b over every divisor of b c = p a d - 1, c fixed by it.  Each element's fixed point is
# tested ON A exactly, and its u identified as eps^k.
print("ADDENDUM D2 (pinned after the fact by the orchestrator from the lab's record; not on the page):")


def divisors(n):
    n = abs(n)
    out = []
    i = 1
    while i * i <= n:
        if n % i == 0:
            out += [i, n // i]
        i += 1
    return sorted(set(out))


def bead_k_of_element(p, M, e, r, powers):
    """M = (A, B, C, D) real entries as Q; returns k if the fixed point is on A, else None."""
    A_, B_, C_, D_ = M
    if C_ == Q(0, 0, p):
        return None
    t = A_ + D_
    x = (A_ - D_) / (2 * C_)
    four_minus = 4 - t * t
    assert four_minus.s == 0 and four_minus.r > 0
    root = {4: Q(2, 0, p), 2: Q(0, 1, 2), 3: Q(0, 1, 3)}.get(four_minus.r)   # sqrt(4 - t^2) in Q(sqrt p)
    assert root is not None and root * root == four_minus
    Cabs = C_ if C_.mp() > 0 else -C_
    y = root / (2 * Cabs)
    if (x - e) * (x - e) + y * y != r * r:
        return None
    assert fixes(M, x, y)
    u = (r - (x - e)) / y
    return powers.get(u, 'OFF-LADDER')


def d2_box(p, e, r, powers):
    """The D2 box on the axis of centre e, radius r: beads by k (merged by fixed point), and the
    trace-0-Fricke control."""
    ks, ks_tr0, nelem = set(), set(), 0
    for al in range(-60, 61):
        for t in (0, 1, -1):
            nn = al * (t - al) - 1
            for dv in divisors(nn):
                for b in (dv, -dv):
                    c = nn // b
                    if c % p:
                        continue
                    M = (Q(al, 0, p), Q(b, 0, p), Q(c, 0, p), Q(t - al, 0, p))
                    kk = bead_k_of_element(p, M, e, r, powers)
                    if kk is not None:
                        nelem += 1
                        ks.add(kk)
                        ks_tr0.add(kk)
    sq = Q(0, Fr(1, p), p)            # 1/sqrt p
    kmax = 0
    while (kmax + 1) ** 2 * p < 4:
        kmax += 1
    for a in range(-60, 61):
        for kr in range(-kmax, kmax + 1):
            d = kr - a
            nn = p * a * d - 1
            for dv in divisors(nn):
                for b in (dv, -dv):
                    c = nn // b
                    M = (sq * (p * a), sq * b, sq * (p * c), sq * (p * d))
                    kk = bead_k_of_element(p, M, e, r, powers)
                    if kk is not None:
                        nelem += 1
                        ks.add(kk)
                        if kr == 0:
                            ks_tr0.add(kk)
    assert 'OFF-LADDER' not in ks
    return ks, ks_tr0, nelem


def pivot_scan(p, e, r, powers, A=80):
    """Prop 6.7's scan as the record defines it: PSL(2,Z) involutions [[a, b], [c, -a]], |a| <= A,
    b over every divisor of -(a^2 + 1), c fixed; kept when the fixed point is on the axis."""
    ks = set()
    for a in range(-A, A + 1):
        nn = -(a * a + 1)
        for dv in divisors(nn):
            for b in (dv, -dv):
                c = nn // b
                M = (Q(a, 0, p), Q(b, 0, p), Q(c, 0, p), Q(-a, 0, p))
                kk = bead_k_of_element(p, M, e, r, powers)
                if kk is not None:
                    ks.add(kk)
    assert 'OFF-LADDER' not in ks
    return ks


def longest_run(ks):
    best, cur = [], []
    for k in sorted(ks):
        cur = cur + [k] if cur and k == cur[-1] + 1 else [k]
        if len(cur) > len(best):
            best = cur
    return best


# ADDENDUM 2 (ADDENDUM-c2-frame.md): the record's search ran at p = 2 on the axis of
# T^-1 N T = (1/sqrt2)[[2, 1], [2, 2]] (centre 0, radius 1/sqrt2); at p = 5 on N's own axis.
# The coordinate u = (r - (x - e))/y is invariant under the translation, so k names the same bead.
TiNT = (Q(0, 1, 2), Q(0, Fr(1, 2), 2), Q(0, 1, 2), Q(0, 1, 2))      # (1/sqrt2)[[2,1],[2,2]]
# its fixed points: (2/sqrt2) z^2 + 0 z - 1/sqrt2 = 0  <=>  z^2 = 1/2: centre 0, radius 1/sqrt2
assert TiNT[2] * Q(Fr(1, 2), 0, 2) - TiNT[1] == Q(0, 0, 2) and TiNT[3] - TiNT[0] == Q(0, 0, 2)
for p, printed_rng in ((2, (-5, 5)), (5, (-8, 10))):
    n, e, r, eps = setup(p)
    powers = {}
    u = Q(1, 0, p)
    for k in range(0, 80):
        powers[u] = k
        powers[u.inv()] = -k
        u = u * eps
    frames = [('page frame (axis of N, centre ' + str(e) + ')', e)]
    if p == 2:
        frames.append(('program frame (axis of T^-1 N T, centre 0)', Q(0, 0, p)))
    lo, hi = printed_rng
    word = {2: 'eleven', 5: 'nineteen'}[p]
    for idx, (fname, ef) in enumerate(frames):
        ks, ks_tr0, nelem = d2_box(p, ef, r, powers)
        piv = pivot_scan(p, ef, r, powers)
        run = longest_run(ks)
        print(f"  p = {p}, {fname}: {nelem} elliptic elements on the axis; beads by k: {sorted(ks)}")
        print(f"      longest run of consecutive k: {len(run)}, {run[0]}..{run[-1]};  "
              f"control (Fricke trace 0 only): {sorted(ks_tr0)}")
        print(f"      pivots (|a| <= 80 involutions of PSL(2,Z) on the axis), by k: {sorted(piv)}")
        counted = (idx == len(frames) - 1)        # the record's frame carries the cell
        if counted:
            v = verdict((hi - lo + 1, lo, hi), (len(run), run[0], run[-1]))
            print(f"  p = {p}: printed '{word} consecutive k, {lo} <= k <= {hi}, from a search box of +-60' "
                  f"[{fname}] -> {v}")
        else:
            print(f"      (page-frame figure kept for the record, not counted: {len(run)} consecutive k)")
print(f"elapsed in program: {time.time() - T0:.2f} s")
print(f"RA-062 impl-b: {nrep + ndif + nund} values · {nrep} reproduce · {ndif} differ · {nund} undetermined")
