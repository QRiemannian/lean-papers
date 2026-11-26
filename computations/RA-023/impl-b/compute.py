#!/usr/bin/env python3
"""RA-023, implementation B (method 2): Theorem 3.3's Verification, l. 828-833 of "The Root Atlas of the
Modular Neighborhood" (B1-PUB.md sha256 4467dd95...a1dc5).

Method 2: for every fundamental discriminant 5 <= D <= 204, the least solution of x^2 - D y^2 = +-4 with y >= 1
is found by a bounded search in y (the least such y is the fundamental unit eps_D = (x + y sqrt D)/2, and the
sign is N(eps_D)); no continued fraction is computed. On the population N(eps_D) = -1 the four identities
(3.11)-(3.14) (and (3.10)) are checked in exact integers. Exact integer arithmetic throughout.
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

# ===================== RA-023 =====================
def is_fundamental(D):
    if D <= 1 or D % 4 not in (0, 1) or isqrt(D) ** 2 == D:
        return False
    return fund_disc(D) == (D, 1)


print('RA-023 implementation B  (method 2: least solution of x^2 - D y^2 = +-4 by bounded search)')
print('python', sys.version.split()[0])
print()
YBOUND = 3 * 10 ** 5
FUND = [D for D in range(5, 205) if is_fundamental(D)]
print('fundamental discriminants 5 <= D <= 204: %d' % len(FUND))
rows = []
ymax_all = 0
for D in FUND:
    x, y, sg = least_unit(D, ybound=10 ** 7)
    ymax_all = max(ymax_all, y)
    if sg == -1:
        rows.append((D, x, y))
print('largest y over all of them (either sign): %d' % ymax_all)
print()
print('population N(eps_D) = -1, with (u, v, t, p, n) and the identities:')
print('    D        u        v              t        p        n   (3.10) (3.11) (3.12) (3.13) (3.14)')
fails = {k: 0 for k in ('3.10', '3.11', '3.12', '3.13', '3.14')}
for D, u, v in rows:
    t = u * u + 2
    # (3.10): Tr(eps^2) = eps^2 + eps'^2 = (u^2 + v^2 D)/2
    num = u * u + v * v * D
    ok10 = (num % 2 == 0 and num // 2 == t)
    # (3.11): t + 2 = u^2 + 4 = v^2 D
    ok11 = (t + 2 == u * u + 4 == v * v * D)
    # (3.12): p = kernel(D); the decomposition t + 2 = p n^2 with p squarefree
    p = squarefree_part(D)
    p_tp2 = squarefree_part(t + 2)
    ok12 = (p == p_tp2)
    # (3.13): n = v sqrt(D/p) is an integer, and t + 2 = p n^2
    q, r = divmod(D, p)
    k = isqrt(q)
    n = v * k
    ok13 = (r == 0 and k * k == q and p * n * n == t + 2)
    # (3.14): lambda_N = (n sqrt p + sqrt(n^2 p - 4))/2 = (v sqrt D + u)/2: n^2 p = v^2 D and n^2 p - 4 = u^2
    ok14 = (n * n * p == v * v * D and n * n * p - 4 == u * u and u > 0 and n > 0 and v > 0)
    for key, ok in (('3.10', ok10), ('3.11', ok11), ('3.12', ok12), ('3.13', ok13), ('3.14', ok14)):
        fails[key] += (not ok)
    print('  %3d %8d %8d %14d %8d %8d   %s %s %s %s %s' % (D, u, v, t, p, n, *(('ok' if o else 'FAIL').rjust(6) for o in (ok10, ok11, ok12, ok13, ok14))))
# cross-check: every unit found really is a unit of norm -1, and no smaller y gives any +-4 solution
for D, u, v in rows:
    assert u * u - D * v * v == -4
    assert all(isqrt(D * yy * yy + 4) ** 2 != D * yy * yy + 4 and
               (D * yy * yy - 4 <= 0 or isqrt(D * yy * yy - 4) ** 2 != D * yy * yy - 4) for yy in range(1, v))
print('cross-check (same scan, re-run): each (u, v) satisfies u^2 - D v^2 = -4 and no y < v solves x^2 - D y^2 = +-4')
# independent necessary condition: N(eps_D) = -1 forces -1 to be a norm, so no prime = 3 (mod 4) divides D
# and 4 || D or 2 does not divide D/4 to the wrong residue (D = 4m needs m = 2 mod 4 here)
nec = [D for D, _, _ in rows if any(q % 4 == 3 for q in factor(D)) or (D % 4 == 0 and (D // 4) % 4 != 2)]
assert not nec, nec
cand = [D for D in FUND if not any(q % 4 == 3 for q in factor(D)) and not (D % 4 == 0 and (D // 4) % 4 != 2)]
print('cross-check (necessary condition, independent of the scan): every D of the population is free of primes')
print('  = 3 (mod 4); of the %d fundamental D passing that condition, those with N(eps) = +1 are %s'
      % (len(cand), sorted(set(cand) - {D for D, _, _ in rows})))
print()
print('Verification, l. 828-833, printed beside computed:')
rep('population: fundamental D, 5 <= D <= 204, N(eps_D) = -1', 28, len(rows))
for key in ('3.11', '3.12', '3.13', '3.14'):
    rep('identity (%s) failures over the population' % key, 0, fails[key])
d73 = [r for r in rows if r[0] == 73]
rep('D = 73: u', 2136, d73[0][1] if d73 else None)
rep('D = 73: v', 250, d73[0][2] if d73 else None)
vmax = max(v for _, _, v in rows)
rep('every unit within the printed search bound v <= 3*10^5', 'yes', 'yes (largest v = %d)' % vmax,
    ok=(vmax <= YBOUND))
nd('"eleven of its rows (u,v,t,p,n)" reproduced by two further instruments', '11 rows',
   'the eleven rows are not printed (only D = 73); the full population is listed above')
print()
print('population: %s' % [D for D, _, _ in rows])
print('(3.10) Tr(eps^2) = u^2 + 2 failures (not among the four, checked in passing): %d' % fails['3.10'])
summary('RA-023')
