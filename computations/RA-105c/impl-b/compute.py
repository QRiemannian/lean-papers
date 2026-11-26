#!/usr/bin/env python3
"""RA-105c, implementation B (method 2): the table of Theorem 10.5 at t = 3..12, with Remarks 10.4 and 10.6,
l. 3346-3400 of "The Root Atlas of the Modular Neighborhood" (B1-PUB.md sha256 4467dd95...a1dc5).

Method 2: the power-trace recursion (10.5)-(10.6) with matrix enumeration. The classes at each trace are the
SL(2,Z) classes of trace t found by matrix enumeration and reduced to canonical R/L words (RA-012's method 2);
h+(t^2 - 4) counts the classes of content 1. The traces t = p_k(s) (s >= 3, k >= 2) are found by the recursion
x_0 = 2, x_1 = s, x_k = s x_{k-1} - x_{k-2}; for each such (s, k) every class A of trace s is raised to A^k as a
matrix and reduced, which names the non-primitive classes at t. Internal cross-check: a class is a proper power
exactly when its canonical cyclic word is periodic. Exact integers.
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

# ===================== RA-105c =====================
def p_k(s, k):
    x0, x1 = 2, s
    if k == 0:
        return x0
    for _ in range(k - 1):
        x0, x1 = x1, s * x1 - x0
    return x1


def periodic(w):
    n = len(w)
    return any(n % d == 0 and w == w[:d] * (n // d) for d in range(1, n))


print('RA-105c implementation B  (method 2: the power-trace recursion with matrix enumeration)')
print('python', sys.version.split()[0])
print()
TMAX = 12
CL = {t: classes_at(t) for t in range(3, TMAX + 1)}
# the recursion against matrix powers, as a check of (10.5)
for s in range(3, 8):
    A = word_matrix(min(classes_at(s)))
    for k in range(0, 6):
        assert tr(mpow(A, k)) == p_k(s, k)
print('check: p_k(s) from (10.5) equals the trace of the k-th matrix power, s = 3..7, k = 0..5')
NONPRIM = {t: set() for t in range(3, TMAX + 1)}
hits = []
s = 3
while p_k(s, 2) <= TMAX:
    k = 2
    while p_k(s, k) <= TMAX:
        t = p_k(s, k)
        for w in classes_at(s):
            Ak = mpow(word_matrix(w), k)
            assert tr(Ak) == t
            NONPRIM[t].add(canonical(Ak)[1])
        hits.append((t, s, k))
        k += 1
    s += 1
print('solutions of t = p_k(s), s >= 3, k >= 2, t <= %d: %s  (t, s, k)' % (TMAX, hits))
H, ALL, PRIM = [], [], []
for t in range(3, TMAX + 1):
    cl = CL[t]
    assert NONPRIM[t] <= set(cl)
    per = {w for w in cl if periodic(w)}
    assert per == NONPRIM[t], 'periodic-word cross-check failed at t = %d' % t
    H.append(sum(1 for w in cl if content(cl[w][0]) == 1))
    ALL.append(len(cl))
    PRIM.append(len(cl) - len(NONPRIM[t]))
    print('  t=%2d classes %s ; non-primitive %s' % (t, sorted(cl), sorted(NONPRIM[t])))
print('cross-check: the non-primitive classes from the recursion are exactly the classes with a periodic word')
print()
print('Theorem 10.5 table, printed beside computed:')
PH = [1, 2, 2, 2, 2, 4, 2, 4, 2, 4]
PA = [1, 2, 2, 3, 3, 4, 2, 6, 3, 4]
PP = [1, 2, 2, 3, 2, 4, 2, 6, 3, 4]
for i, t in enumerate(range(3, TMAX + 1)):
    rep('t=%2d h+(t^2-4)' % t, PH[i], H[i])
for i, t in enumerate(range(3, TMAX + 1)):
    rep('t=%2d all classes' % t, PA[i], ALL[i])
for i, t in enumerate(range(3, TMAX + 1)):
    rep('t=%2d primitive' % t, PP[i], PRIM[i])
diff = [t for i, t in enumerate(range(3, TMAX + 1)) if PRIM[i] != ALL[i]]
rep('primitive differs from the total at exactly one trace', 'one trace', '%d trace(s): %s' % (len(diff), diff),
    ok=(len(diff) == 1))
dis = [t for i, t in enumerate(range(3, TMAX + 1)) if H[i] != PRIM[i]]
rep('Rem 10.4: h+ and primitive counts disagree at', '6, 10, 11', ', '.join(map(str, dis)))
nonp_t = [t for t in range(3, TMAX + 1) if NONPRIM[t]]
rep('Rem 10.6: the traces carrying a non-primitive class', '7', ', '.join(map(str, nonp_t)))
sq3 = {canonical(mpow(word_matrix(w), 2))[1] for w in classes_at(3)}
rep('Rem 10.6: that class is the square of the trace-3 (systolic) class', 'A^2, tr A = 3',
    'A^2, tr A = 3' if NONPRIM[7] == sq3 and len(NONPRIM[7]) == 1 else str(NONPRIM[7]),
    ok=(NONPRIM[7] == sq3 and len(NONPRIM[7]) == 1))
rep('(10.7) tr(A^2) = 3^2 - 2', 7, p_k(3, 2))
D0, f = fund_disc(45)
rep('(10.8) t^2 - 4 = 45 = 3^2 * 5', '45 = 3^2*5', '%d = %d^2*%d' % (7 * 7 - 4, f, D0))
rep('(10.8) D0', 5, D0)
rep('(10.8) f', 3, f)
summary('RA-105c')
