#!/usr/bin/env python3
"""RA-027, implementation B (method 2): Example 3.7 (3.33), l. 960-975 of "The Root Atlas of the Modular
Neighborhood" (B1-PUB.md sha256 4467dd95...a1dc5).

Method 2: the matrix descent search of Theorem 3.6(a). Fricke-coset elements N = (1/sqrt p)[[pa, b], [pc, pd]],
p a d - b c = 1, a + d = n, are enumerated over growing boxes; each N^2 (an integer matrix of trace t) is reduced
to its canonical class (the R/L-word reduction of RA-012's method 2), and the classes reached are the classes
that descend. The identity (3.22) -- the fixed-point form of N^2 is n times an integer form -- is checked
symbolically (sympy) and on every N found, which is what makes the "no" cells exact rather than search-bounded.
The printed forms are carried to matrices by the inverse of (3.3) and placed in their classes the same way.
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

# ===================== RA-027 =====================
import sympy

print('RA-027 implementation B  (method 2: the matrix descent search of Thm 3.6(a), classes by R/L words)')
print('python', sys.version.split()[0], ' sympy', sympy.__version__)
print()
t = 6
p = squarefree_part(t + 2)
n = isqrt((t + 2) // p)
assert p * n * n == t + 2

# (3.22) symbolically
a_, b_, c_, d_, p_ = sympy.symbols('a b c d p')
nn = a_ + d_
N2 = sympy.Matrix([[p_ * a_ ** 2 + b_ * c_, b_ * nn], [p_ * c_ * nn, b_ * c_ + p_ * d_ ** 2]])
Nm = sympy.Matrix([[p_ * a_, b_], [p_ * c_, p_ * d_]])
assert sympy.simplify(Nm * Nm / p_ - N2) == sympy.zeros(2, 2)                      # (3.21)
ff = (N2[1, 0], N2[1, 1] - N2[0, 0], -N2[0, 1])
target = (nn * p_ * c_, nn * p_ * (d_ - a_), -nn * b_)
assert all(sympy.expand(x - y) == 0 for x, y in zip(ff, target))                    # (3.22)
print('symbolic: (3.21) N^2 = [[pa^2+bc, bn],[pcn, bc+pd^2]] and (3.22) form(N^2) = n (pc, p(d-a), -b): identities hold')
print()


def descent_search(K):
    found = {}
    nN = 0
    for a in range(-K, K + 1):
        d = n - a
        rhs = p * a * d - 1                       # = b c
        if rhs == 0:
            pairs = [(0, c) for c in range(-K, K + 1)] + [(b, 0) for b in range(-K, K + 1) if b]
        else:
            pairs = [(b, rhs // b) for b in divisors_bounded(rhs, K)]
        for b, c in pairs:
            Mi = ((p * a, b), (p * c, p * d))     # sqrt(p) * N
            Q = mul(Mi, Mi)
            assert all(x % p == 0 for r in Q for x in r)
            N2m = tuple(tuple(x // p for x in r) for r in Q)
            assert det(N2m) == 1 and tr(N2m) == t and N2m[1][0] % p == 0
            assert content(N2m) % n == 0          # (3.22) on this instance
            k = canonical(N2m)
            found.setdefault(k[1], 0)
            found[k[1]] += 1
            nN += 1
    return found, nN


cl = classes_at(t)
print('classes of trace %d (discriminant %d): %d  %s' % (t, t * t - 4, len(cl), sorted(cl)))
desc_sets = []
for K in (2, 4, 8, 16, 32):
    found, nN = descent_search(K)
    desc_sets.append(set(found))
    print('  descent search box |a|,|b|,|c| <= %2d: %5d Fricke-coset elements N, classes of N^2 reached: %s' % (K, nN, sorted(found)))
assert all(s_ == desc_sets[-1] for s_ in desc_sets[1:])
DESC = desc_sets[-1]
print('  (the set is the same in every box; by (3.22) no N^2 has odd content, so no content-1 class can be reached)')
print()

PRINTED_ROWS = [((-4, 4, 1), 1, 'no'), ((-2, 4, 2), 2, 'yes'), ((-1, 4, 4), 1, 'no')]


def gauss_reduced(form, Dsc):
    A, B, C = form
    r = sympy.sqrt(Dsc)
    return bool(0 < B < r and r - B < 2 * abs(A) < r + B)


print('Example 3.7, printed beside computed:')
rep('(3.33) t + 2 = 8 = p n^2', '8 = 2*2^2', '%d = %d*%d^2' % (t + 2, p, n))
rep('(3.33) p', 2, p)
rep('(3.33) n', 2, n)
rep('classes of discriminant 32', 3, len(cl))
keys = []
for form, cont, dsc in PRINTED_ROWS:
    A, B, C = form
    assert B * B - 4 * A * C == 32
    M = form_to_matrix(form, t)
    k = canonical(M)[1]
    keys.append(k)
    rep('form %s: content' % (form,), cont, content(M))
    rep('form %s: descends from Gamma0(2)+' % (form,), dsc, 'yes' if k in DESC else 'no')
    rep('form %s: reduced (Gauss: 0<B<sqrt D, sqrt D-B<2|A|<sqrt D+B)' % (form,), 'reduced',
        'reduced' if gauss_reduced(form, 32) else 'not reduced')
rep('the three printed forms are the three classes', 'yes', 'yes' if sorted(keys) == sorted(cl) and len(set(keys)) == 3 else 'no')
rep('exactly one content is even', 1, sum(1 for k in cl if content(cl[k][0]) % 2 == 0))
rep('exactly one class descends', 1, len(DESC))
Ms = form_to_matrix((-2, 4, 2), t)
rep('(-2,4,2) is the symmetric class: matrix [[1,-2],[-2,5]] symmetric', 'symmetric',
    'symmetric' if Ms[0][1] == Ms[1][0] else 'not symmetric')
summary('RA-027')
