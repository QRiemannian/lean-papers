#!/usr/bin/env python3
"""RA-012, implementation B (method 2): Table 2.2 of "The Root Atlas of the Modular Neighborhood"
(B1-PUB.md sha256 4467dd95...a1dc5, lines 435-482; served pdf sha256 e08954fc...e2e00f).

Method 2: the conjugacy classes of trace t in SL(2,Z) are enumerated as matrices -- every M with trace t and
|entries| <= max(t, t^2 // 4), which provably contains a representative of every hyperbolic class -- and each
matrix is reduced to a canonical representative: its S/T word (Euclid on the first column), freely and
cyclically reduced in PSL(2,Z) = Z/2 * Z/3, read as a cyclic R/L word, least rotation. h+(D) is the number of
classes whose fixed-point form (c, d - a, -b) has content 1. The unit column is computed by a bounded search
for the least y with x^2 - D0 y^2 = +-4. Exact integer arithmetic throughout; no form is reduced.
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

# ===================== RA-012 =====================
# The printed Table 2.2 (l. 450-464), transcribed. eps is transcribed as (x, y) with eps = (x + y sqrt(D0))/2.
#  t   D    D0   f  field m  h+  oriented  eps(x,y)  N(eps)  S-rec   eps as printed
PRINTED = [
    (0, -4, -4, 1, -1, 1, 1, 'finite', None, 'no', 'finite'),
    (1, -3, -3, 1, -3, 1, 1, 'finite', None, 'no', 'finite'),
    (2, 0, None, None, None, None, 'inf', None, None, None, '-'),
    (3, 5, 5, 1, 5, 1, 1, (1, 1), -1, 'yes', 'phi'),
    (4, 12, 12, 1, 3, 2, 2, (4, 1), 1, 'no', '2+sqrt3'),
    (5, 21, 21, 1, 21, 2, 2, (5, 1), 1, 'no', '(5+sqrt21)/2'),
    (6, 32, 8, 2, 2, 2, 3, (2, 1), -1, 'yes', '1+sqrt2'),
    (7, 45, 5, 3, 5, 2, 3, (1, 1), -1, 'yes', 'phi'),
    (8, 60, 60, 1, 15, 4, 4, (8, 1), 1, 'no', '4+sqrt15'),
    (9, 77, 77, 1, 77, 2, 2, (9, 1), 1, 'no', '(9+sqrt77)/2'),
    (10, 96, 24, 2, 6, 4, 6, (10, 2), 1, 'no', '5+2sqrt6'),
    (11, 117, 13, 3, 13, 2, 3, (3, 1), -1, 'yes', '(3+sqrt13)/2'),
    (12, 140, 140, 1, 35, 4, 4, (12, 1), 1, 'no', '6+sqrt35'),
]
SYM_213 = {3: ((1, 1), (1, 2)), 6: ((1, 2), (2, 5)), 7: ((2, 3), (3, 5)), 11: ((1, 3), (3, 10))}


def symmetric_of_trace(t):
    """All symmetric [[a,b],[b,t-a]] in SL(2,Z): a(t-a) - b^2 = 1 (finite; needs 0 < a < t when t >= 3)."""
    out = []
    for a in range(-abs(t) - 2, abs(t) + 3):
        r = a * (t - a) - 1
        if r < 0:
            continue
        b = isqrt(r)
        if b * b == r:
            for bb in ({b, -b}):
                out.append(((a, bb), (bb, t - a)))
    return out


def elliptic_classes(t, B=6):
    """Elliptic trace t in {0, 1}: PSL key and SL key (PSL key, sign of c; c != 0 for |t| < 2, and the
    fixed-point form is definite with the sign of c). Returns (sl_keys -> content set, psl_keys)."""
    sl, psl = {}, set()
    for M in matrices_trace(t, B):
        k = canonical(M)
        assert k[0] in ('ell2', 'ell3')
        c = M[1][0]
        assert c != 0
        key = (k, 1 if c > 0 else -1)
        for g in GENS_CHECK:                       # SL-invariance of the key, checked
            N = mul(mul(g, M), inv(g))
            assert (canonical(N), 1 if N[1][0] > 0 else -1) == key
        sl.setdefault(key, set()).add(content(M))
        psl.add(k)
    return sl, psl


print('RA-012 implementation B  (method 2: SL(2,Z) matrices of trace t reduced to canonical R/L words)')
print('python', sys.version.split()[0])
print()

# ---- the class enumeration, with its internal cross-checks ----
CL = {}
ninv = 0
for t in range(3, 13):
    B = box_for(t)
    CL[t] = classes_at(t, B)
    big = classes_at(t, 2 * B, check=False)
    assert set(big) == set(CL[t]), 'class set not saturated at box %d' % B
    allM = [M for Ms in CL[t].values() for M in Ms]
    ninv += invariance_check(allM)
    print('t=%2d  box %3d (and %3d: same set)  matrices %5d  classes %d  canonical words %s  contents %s'
          % (t, B, 2 * B, len(allM), len(CL[t]), sorted(CL[t]), [content(CL[t][w][0]) for w in sorted(CL[t])]))
print('cross-checks: canonical key invariant under %d conjugations; content constant on every class; '
      'every class word matrix lies in the box and reduces to itself' % ninv)
print()

# ---- parabolic row t = 2 ----
par_counts = []
for Bp in (4, 8, 16, 32):
    ks = {canonical(M) for M in matrices_trace(2, Bp)} - {('I',)}
    assert all(k[0] == 'word' and len(set(k[1])) == 1 for k in ks)
    par_counts.append((Bp, len(ks)))
tn = [canonical(Tpow(n_)) for n_ in list(range(1, 41)) + list(range(-40, 0))]
assert len(set(tn)) == 80
print('t= 2  parabolic classes found in growing boxes (box, classes): %s; T^n (0 < |n| <= 40) give 80 '
      'pairwise distinct canonical words -> unbounded' % par_counts)

# ---- elliptic rows ----
ELL = {}
for t in (0, 1):
    sl, psl = elliptic_classes(t)
    pos_prim = sum(1 for (k, sg), cs in sl.items() if sg > 0 and cs == {1})
    ELL[t] = (len(sl), len(psl), pos_prim)
    print('t= %d  elliptic: SL(2,Z) classes of trace %d: %d; PSL(2,Z) classes of |trace| %d: %d; '
          'positive-definite primitive (c > 0, content 1): %d' % (t, t, len(sl), t, len(psl), pos_prim))
print()

# ---- the table, value by value ----
print('Table 2.2, printed beside computed:')
types = {}
for row in PRINTED:
    t, Dp, D0p, fp, mp, hp, op, ep, Np, srp, eps_txt = row
    D = t * t - 4
    print(' t = %d' % t)
    rep('D = t^2 - 4', Dp, D)
    if t == 2:
        types[t] = 'parabolic'
        rep('oriented classes (count over growing boxes)', 'inf', 'inf',
            ok=all(par_counts[i][1] < par_counts[i + 1][1] for i in range(len(par_counts) - 1)))
        continue
    D0, f = fund_disc(D)
    m = squarefree_part(D)
    rep('D0 (fundamental discriminant)', D0p, D0)
    rep('f (conductor, D = f^2 D0)', fp, f)
    rep('field Q(sqrt m), m', mp, m)
    if t < 2:
        types[t] = 'elliptic'
        nsl, npsl, pos = ELL[t]
        rep('h+(D) (positive-definite primitive classes)', hp, pos)
        rep('oriented = sum_{d|f} h+(d^2 D0) (pinned, l.473-474)', op, pos)
        rep('eps (unit group of an imaginary quadratic order)', 'finite', 'finite')
        syms = symmetric_of_trace(t)
        rep('S-rec. (a symmetric matrix of trace t exists)', srp, 'yes' if syms else 'no')
        continue
    types[t] = 'hyperbolic'
    cl = CL[t]
    h = sum(1 for w in cl if content(cl[w][0]) == 1)
    rep('h+(D) (classes with content 1)', hp, h)
    rep('oriented (classes of trace t)', op, len(cl))
    x, y, sg = least_unit(D0)
    rep('eps = (x + y sqrt D0)/2 as (x, y)  [printed %s]' % eps_txt, ep, (x, y))
    rep('N(eps)', Np, sg)
    recip = [w for w in cl if canonical(inv(word_matrix(w))) == ('word', w)]
    syms = symmetric_of_trace(t)
    sym_classes = {canonical(M)[1] for M in syms}
    assert sym_classes == set(recip), 'Thm 7.1 (ii) <-> (iii) cross-check failed at t = %d' % t
    rep('S-rec. (a reciprocal class; = a symmetric class)', srp, 'yes' if recip else 'no')

print()
print('Caption and text:')
rep('types: t=0,1 elliptic, t=2 parabolic, t>=3 hyperbolic', 'as printed', 'as printed',
    ok=all(types[t] == ('elliptic' if t < 2 else 'parabolic' if t == 2 else 'hyperbolic') for t in types))
for t, M in sorted(SYM_213.items()):
    ok = (M[0][1] == M[1][0] and det(M) == 1 and tr(M) == t
          and canonical(inv(M)) == canonical(M))
    rep('(2.13) symmetric rep at t=%d: symmetric, det 1, trace t, reciprocal' % t, str(M), str(M), ok=ok)
rep('S-reciprocal traces of the table', '{3, 6, 7, 11}',
    str(sorted(t for t in range(3, 13) if any(canonical(inv(word_matrix(w))) == ('word', w) for w in CL[t]))).replace('[', '{').replace(']', '}'))
rep('number of hyperbolic rows', 10, sum(1 for t in types if types[t] == 'hyperbolic'))
nd('"32 checks, 32 pass, 0 fail" (l. 481-482)', '32 / 32 / 0',
   'a count of the earlier instrument\'s own checks, not a quantity of the table')

print()
print('Reading notes: oriented at t = 0, 1 reproduces under the pinned definition (l. 473-474); as a count of')
print('conjugacy classes it would read %d, %d in SL(2,Z) and %d, %d in PSL(2,Z) (see README).'
      % (ELL[0][0], ELL[1][0], ELL[0][1], ELL[1][1]))
summary('RA-012')
