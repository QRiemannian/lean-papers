#!/usr/bin/env python3
"""RA-013, implementation B (method 2): the conductor sum of narrow class numbers, §2.2 text l. 473-479 and
Remark 2.5 (2.14), l. 484-492, of "The Root Atlas of the Modular Neighborhood" (B1-PUB.md sha256 4467dd95...a1dc5).

Method 2: the oriented class count at trace t is the number of SL(2,Z) classes of trace t (RA-012's method 2:
matrices reduced to canonical R/L words). Each narrow class number h+(Delta), Delta = d^2 D0 with d | f, is
evaluated separately by the same matrix method at the least solution (s, u) of s^2 - Delta u^2 = 4: primitive
forms of discriminant Delta correspond bijectively, class for class, to SL(2,Z) classes of trace s whose
fixed-point form has content exactly u (form (A,B,C) <-> [[(s - Bu)/2, -Cu], [Au, (s + Bu)/2]]). The sum is then
compared with the count. Exact integer arithmetic; no form is reduced.
"""
import sys
import time

T0 = time.time()
# ===================== core (side b, seat c1b): SL(2,Z) conjugacy by matrix reduction =====================
# Method: a matrix M in SL(2,Z) is written as a word in S, T by the Euclidean algorithm on its first column;
# in PSL(2,Z) = <S> * <U> (S^2 = 1, U^3 = 1, U = TS) that word is freely and cyclically reduced; a hyperbolic
# class's cyclically reduced word is (U^e1 S)(U^e2 S)...(U^ek S), unique up to rotation (the conjugacy
# theorem for free products), and U S = R, U^-1 S = L in PSL(2,Z) with R = [[1,1],[0,1]], L = [[1,0],[1,1]].
# The canonical representative of a class is the lexicographically least rotation of its R/L word.
# No binary quadratic form is reduced anywhere in this core.
from math import gcd, isqrt

I2 = ((1, 0), (0, 1))
S = ((0, -1), (1, 0))
T = ((1, 1), (0, 1))
R = T
L = ((1, 0), (1, 1))


def mul(X, Y):
    (a, b), (c, d) = X
    (e, f), (g, h) = Y
    return ((a * e + b * g, a * f + b * h), (c * e + d * g, c * f + d * h))


def det(M):
    return M[0][0] * M[1][1] - M[0][1] * M[1][0]


def tr(M):
    return M[0][0] + M[1][1]


def inv(M):
    (a, b), (c, d) = M
    assert det(M) == 1
    return ((d, -b), (-c, a))


def neg(M):
    return tuple(tuple(-x for x in r) for r in M)


def mpow(M, k):
    assert k >= 0
    P = I2
    for _ in range(k):
        P = mul(P, M)
    return P


def Tpow(q):
    return ((1, q), (0, 1))


def content(M):
    """gcd of the fixed-point form (c, d - a, -b) of M (paper (3.3)); a conjugation invariant."""
    (a, b), (c, d) = M
    return gcd(gcd(abs(c), abs(d - a)), abs(b))


def fixed_form(M):
    (a, b), (c, d) = M
    return (c, d - a, -b)


def form_to_matrix(form, t):
    """Inverse of fixed_form at trace t: (alpha, beta, gamma) -> [[(t-beta)/2, -gamma], [alpha, (t+beta)/2]]."""
    al, be, ga = form
    assert (t - be) % 2 == 0
    M = (((t - be) // 2, -ga), (al, (t + be) // 2))
    assert det(M) == 1 and tr(M) == t and fixed_form(M) == form
    return M


def st_tokens(M):
    """M = e * T^q1 S T^q2 S ... (tokens ('T', q) and 'S'), e = +-1; reconstruction is asserted."""
    assert det(M) == 1
    toks = []
    X = M
    while X[1][0] != 0:
        (a, b), (c, d) = X
        q = a // c
        if q:
            toks.append(('T', q))
        X = ((a - q * c, b - q * d), (c, d))          # T^-q X
        (a, b), (c, d) = X
        toks.append('S')
        X = ((c, d), (-a, -b))                        # S^-1 X
    (e, k), (z, e2) = X
    assert z == 0 and e == e2 and e in (1, -1)
    if k:
        toks.append(('T', e * k))                     # X = e * T^(e k)
    P = I2
    for tk in toks:
        P = mul(P, S if tk == 'S' else Tpow(tk[1]))
    assert (P == M) if e == 1 else (neg(P) == M), "S/T word does not reconstruct M"
    return toks, e


def su_word(toks):
    """PSL(2,Z): T = U S, T^-1 = S U^2 (U = TS, U^3 = 1, S^2 = 1)."""
    out = []
    for tk in toks:
        if tk == 'S':
            out.append('S')
        else:
            q = tk[1]
            if q > 0:
                out += [('U', 1), 'S'] * q
            else:
                out += ['S', ('U', 2)] * (-q)
    return out


def free_reduce(word):
    st = []
    for x in word:
        if st and x == 'S' and st[-1] == 'S':
            st.pop()
            continue
        if st and x != 'S' and st[-1] != 'S':
            e = (st[-1][1] + x[1]) % 3
            st.pop()
            if e:
                st.append(('U', e))
            continue
        st.append(x)
    return st


def cyc_reduce(w):
    w = list(w)
    while len(w) >= 2:
        f, l = w[0], w[-1]
        if f == 'S' and l == 'S':
            w = w[1:-1]
        elif f != 'S' and l != 'S':
            e = (f[1] + l[1]) % 3
            w = w[1:-1]
            if e:
                w = [('U', e)] + w
        else:
            break
    return w


def min_rotation(s):
    return min(s[i:] + s[:i] for i in range(len(s))) if s else s


def canonical(M):
    """PSL(2,Z) conjugacy class key of M: ('word', least rotation of the R/L word) for hyperbolic and
    parabolic classes, ('ell2',) / ('ell3', e) for elliptic, ('I',) for +-I."""
    toks, _ = st_tokens(M)
    w = cyc_reduce(free_reduce(su_word(toks)))
    if not w:
        return ('I',)
    if w == ['S']:
        return ('ell2',)
    if len(w) == 1:
        return ('ell3', w[0][1])
    assert len(w) % 2 == 0
    if w[0] == 'S':
        w = w[1:] + w[:1]
    letters = []
    for i in range(0, len(w), 2):
        u, s = w[i], w[i + 1]
        assert u != 'S' and s == 'S'
        letters.append('R' if u[1] == 1 else 'L')
    return ('word', min_rotation(''.join(letters)))


def word_matrix(s):
    P = I2
    for ch in s:
        P = mul(P, R if ch == 'R' else L)
    return P


def is_hyperbolic_key(k):
    return k[0] == 'word' and 'R' in k[1] and 'L' in k[1]


def divisors_bounded(n, B):
    """Signed divisors b of n != 0 with |b| <= B and |n/b| <= B."""
    out = []
    an = abs(n)
    for b in range(1, min(B, an) + 1):
        if an % b == 0 and an // b <= B:
            out += [b, -b]
    return out


def matrices_trace(t, B):
    """Every M in SL(2,Z) with trace t and all |entries| <= B (exhaustive over that box)."""
    out = []
    for a in range(-B, B + 1):
        d = t - a
        if abs(d) > B:
            continue
        n = a * d - 1                                 # = b c
        if n == 0:
            for x in range(-B, B + 1):
                out.append(((a, 0), (x, d)))
                if x != 0:
                    out.append(((a, x), (0, d)))
            continue
        for b in divisors_bounded(n, B):
            out.append(((a, b), (n // b, d)))
    return out


def box_for(t):
    """Every hyperbolic class of trace t >= 3 contains its R/L word matrix [[a,b],[c,d]] with a,d >= 0,
    a + d = t, b,c >= 1, bc = ad - 1 <= t^2/4 - 1: all entries <= max(t, t^2 // 4)."""
    return max(t, t * t // 4)


def classes_at(t, B=None, check=True):
    """Hyperbolic trace t >= 3: dict canonical word -> list of the enumerated matrices in that class."""
    if B is None:
        B = box_for(t)
    cl = {}
    for M in matrices_trace(t, B):
        k = canonical(M)
        assert is_hyperbolic_key(k)
        cl.setdefault(k[1], []).append(M)
    if check:
        for w, Ms in cl.items():
            W = word_matrix(w)
            assert tr(W) == t and det(W) == 1
            assert max(abs(x) for r in W for x in r) <= box_for(t)
            assert canonical(W) == ('word', w)
            cs = {content(M) for M in Ms}
            assert len(cs) == 1, "content not constant on a class"
    return cl


GENS_CHECK = [S, T, inv(T), L, inv(L), ((2, 1), (1, 1)), ((1, 2), (3, 7)), ((5, -2), (-7, 3))]


def invariance_check(Ms):
    """canonical(g M g^-1) == canonical(M) for a fixed list of conjugators g; returns the number of checks."""
    n = 0
    for M in Ms:
        k = canonical(M)
        for g in GENS_CHECK:
            assert canonical(mul(mul(g, M), inv(g))) == k
            n += 1
    return n


def squarefree_part(n):
    """Signed squarefree kernel: n = sqf * (square)."""
    sgn = -1 if n < 0 else 1
    n = abs(n)
    m, p = 1, 2
    while p * p <= n:
        e = 0
        while n % p == 0:
            n //= p
            e += 1
        if e % 2:
            m *= p
        p += 1
    return sgn * m * n


def fund_disc(D):
    """D != 0 a discriminant: (D0, f) with D = f^2 D0, D0 fundamental."""
    m = squarefree_part(D)
    D0 = m if m % 4 == 1 else 4 * m
    f2, r = divmod(D, D0)
    assert r == 0
    f = isqrt(f2)
    assert f * f == f2 and f * f * D0 == D
    return D0, f


def factor(n):
    n = abs(n)
    fs = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            fs[p] = fs.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        fs[n] = fs.get(n, 0) + 1
    return fs


def least_unit(D0, ybound=10 ** 7):
    """Least y >= 1 with x^2 - D0 y^2 = +-4 (D0 > 0 fundamental): (x, y, sign) -- the fundamental unit
    (x + y sqrt D0)/2 and its norm. Bounded search in y."""
    for y in range(1, ybound + 1):
        base = D0 * y * y
        for sgn in (-1, 1):
            x2 = base + 4 * sgn
            if x2 > 0:
                x = isqrt(x2)
                if x * x == x2:
                    return x, y, sgn
    raise RuntimeError("no unit below the bound")
# ===================== end core =====================
# ===================== reporting =====================
TALLY = {'n': 0, 'r': 0, 'd': 0, 'u': 0}


def rep(label, printed, computed, ok=None):
    """One printed value beside its computed value; exact equality unless ok is given."""
    if ok is None:
        ok = (printed == computed)
    TALLY['n'] += 1
    if ok:
        TALLY['r'] += 1
        v = 'REPRODUCES'
    else:
        TALLY['d'] += 1
        v = 'DIFFERS (printed %s, computed %s)' % (printed, computed)
    print('  %-58s printed: %-28s computed: %-28s %s' % (label, printed, computed, v))


def nd(label, printed, reason):
    TALLY['n'] += 1
    TALLY['u'] += 1
    print('  %-58s printed: %-28s NOT DETERMINED (%s)' % (label, printed, reason))


def summary(leg):
    print()
    print('%s impl-b: %d values · %d reproduce · %d differ · %d undetermined'
          % (leg, TALLY['n'], TALLY['r'], TALLY['d'], TALLY['u']))
# ===================== end reporting =====================

# ===================== RA-013 =====================
def least_pell4(Delta):
    """Least u >= 1 with s^2 - Delta u^2 = 4 (Delta > 0, not a square): (s, u)."""
    u = 1
    while True:
        s2 = 4 + Delta * u * u
        s = isqrt(s2)
        if s * s == s2:
            return s, u
        u += 1


_CL = {}


def classes(t):
    if t not in _CL:
        _CL[t] = classes_at(t)
    return _CL[t]


def h_plus(Delta):
    """Narrow class number of primitive forms of discriminant Delta > 0, by trace-s matrices of content u."""
    s, u = least_pell4(Delta)
    cl = classes(s)
    return sum(1 for w in cl if content(cl[w][0]) == u), (s, u)


def h_plus_direct(t, g):
    """Cross-check: classes at trace t with content g (= primitive forms of discriminant (t^2-4)/g^2)."""
    cl = classes(t)
    return sum(1 for w in cl if content(cl[w][0]) == g)


print('RA-013 implementation B  (method 2: conductor sum, each h+ evaluated by matrices at its least Pell trace)')
print('python', sys.version.split()[0])
print()
print('Per trace t = 3..12: count of classes, and sum over d | f of h+(d^2 D0) (each at its own least (s, u)):')
SUMOK = True
HPLUS = {}
for t in range(3, 13):
    D = t * t - 4
    D0, f = fund_disc(D)
    cnt = len(classes(t))
    parts = []
    tot = 0
    for d in range(1, f + 1):
        if f % d:
            continue
        Delta = d * d * D0
        h, su = h_plus(Delta)
        hd = h_plus_direct(t, f // d)
        assert h == hd, 'cross-check: h+(%d) at least Pell trace %s = %d but at trace %d content %d = %d' % (
            Delta, su, h, t, f // d, hd)
        HPLUS[Delta] = h
        parts.append('h+(%d)=%d [s=%d,u=%d]' % (Delta, h, su[0], su[1]))
        tot += h
    SUMOK &= (tot == cnt)
    print('  t=%2d D=%3d D0=%3d f=%d  count %d  sum %d  %s' % (t, D, D0, f, cnt, tot, ' + '.join(parts)))
print('cross-check: every h+(Delta) at its least Pell trace equals the content count at trace t')
print()
print('Second cross-check -- each h+ of the printed instances re-evaluated at the SECOND Pell solution')
print('(s2, u2) = ((s^2 + Delta u^2)/2, s u), a different trace in every case:')
for Delta in (5, 8, 13, 24, 32, 45, 96, 117):
    h1, (s, u) = h_plus(Delta)
    s2n = s * s + Delta * u * u
    assert s2n % 2 == 0
    s2, u2 = s2n // 2, s * u
    assert s2 * s2 - Delta * u2 * u2 == 4
    cl2 = classes(s2)
    h2 = sum(1 for w in cl2 if content(cl2[w][0]) == u2)
    assert h2 == h1, 'second-Pell cross-check failed at Delta = %d' % Delta
    print('  h+(%3d): at (s, u) = (%3d, %2d) -> %d ;  at (s2, u2) = (%3d, %3d) -> %d' % (Delta, s, u, h1, s2, u2, h2))
print()

print('Text l. 473-479, the four instances (count = h+(D) + h+(D0)):')
INST = {6: (3, 32, 2, 8, 1), 7: (3, 45, 2, 5, 1), 10: (6, 96, 4, 24, 2), 11: (3, 117, 2, 13, 1)}
for t, (c, D, hD, D0, hD0) in sorted(INST.items()):
    rep('t=%d oriented class count' % t, c, len(classes(t)))
    rep('t=%d h+(%d)' % (t, D), hD, h_plus(D)[0])
    rep('t=%d h+(%d)' % (t, D0), hD0, h_plus(D0)[0])
fprime = []
for t in range(3, 13):
    D0, f = fund_disc(t * t - 4)
    if f > 1 and all(f % q for q in range(2, f)):
        fprime.append(t)
exc_ok = all(len(classes(t)) - h_plus(t * t - 4)[0] == h_plus(fund_disc(t * t - 4)[0])[0] for t in fprime)
rep('f prime -> count exceeds h+(D) by h+(D0), traces in range', 'holds at 6,7,10,11',
    ('holds at ' + ','.join(map(str, fprime))) if exc_ok else 'fails', ok=exc_ok and fprime == [6, 7, 10, 11])
rep('count = sum_{d|f} h+(d^2 D0), t = 3..12', 'holds', 'holds' if SUMOK else 'fails')

print()
print('Remark 2.5:')
for t, c in zip((3, 4, 5, 6), (1, 2, 2, 3)):
    rep('oriented class count at t=%d' % t, c, len(classes(t)))
rep('(2.14) count at t=6', 3, len(classes(6)))
rep('(2.14) h+(32)', 2, h_plus(32)[0])
rep('(2.14) h+(8)', 1, h_plus(8)[0])
cl6 = classes(6)
imp = [w for w in cl6 if content(cl6[w][0]) > 1]
desc = 'none'
if len(imp) == 1:
    g = content(cl6[imp[0]][0])
    desc = 'one class, content %d, primitive part disc %d (fundamental: %s)' % (
        g, 32 // (g * g), fund_disc(32 // (g * g)) == (32 // (g * g), 1))
rep('third class at t=6: imprimitive, disc 32 over fundamental 8', 'one class, content 2, primitive part disc 8 (fundamental: True)', desc)

summary('RA-013')
