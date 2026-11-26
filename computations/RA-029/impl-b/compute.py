#!/usr/bin/env python3
"""RA-029, implementation B (method 2): Proposition 3.9 (3.36)-(3.40), l. 984-1021 of "The Root Atlas of the
Modular Neighborhood" (B1-PUB.md sha256 4467dd95...a1dc5).

Method 2: the solutions of the trace equation Q n^2 = t + 2 (3.37) are read off the divisors of t + 2: n runs
over the integers with n^2 | t + 2 and Q = (t + 2)/n^2. The printed range Q <= 500, n <= 59 is then applied as a
filter. The explicit witnesses (3.38)-(3.40) are checked in exact integer matrix arithmetic. Exact integers.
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

# ===================== RA-029 =====================
def trace_eq_solutions(t):
    m = t + 2
    sols = []
    for nn in range(1, isqrt(m) + 1):
        if m % (nn * nn) == 0:
            sols.append((m // (nn * nn), nn))
    # cross-check: the number of n with n^2 | m is prod(floor(e/2) + 1) over the factorisation of m
    cnt = 1
    for q, e in factor(m).items():
        cnt *= e // 2 + 1
    assert cnt == len(sols)
    return sorted(sols)


def in_range(sols):
    return [(Q, nn) for Q, nn in sols if Q <= 500 and nn <= 59]


print('RA-029 implementation B  (method 2: the divisors of t + 2)')
print('python', sys.version.split()[0])
print()
for t in (3, 6):
    s_all = trace_eq_solutions(t)
    print('t = %d: t + 2 = %d = %s ; all positive solutions (Q, n): %s ; inside Q <= 500, n <= 59: %s'
          % (t, t + 2, factor(t + 2), s_all, in_range(s_all)))
print('cross-check: the count of square divisors n^2 | t + 2 equals prod(floor(e/2)+1) from the factorisation')
print()
print('Proposition 3.9, printed beside computed:')
rep('t = 3: the solutions in range (unique)', '[(5, 1)]', str(in_range(trace_eq_solutions(3))))
rep('t = 6: the solutions in range (exactly two)', '[(2, 2), (8, 1)]', str(in_range(trace_eq_solutions(6))))


# ---- the witness levels (definition from the lab's record, pinned by the orchestrator 2026-11-23, ADDENDUM
# sha256 eb4e6d21...; not on the page). A witness is a LEVEL PAIR (N, Q), 2 <= N <= 60, Q || N, Q >= 2, carrying at
# least one A = ((Q a, b), (N c, Q d)) with parameters a, b, c, d in [-12, 12], Q a d - (N/Q) b c = 1 (det A = Q),
# Q (a + d)^2 = t + 2, and A^2/Q an integer matrix of det 1 and trace +-6. The admissible Q and |a + d| = n are
# taken from the divisor solutions of (3.37) at t = 6 (method 2): Q (a + d)^2 = 8 forces (Q, n) in that set.
def div_mat(M, k):
    assert all(x % k == 0 for r in M for x in r)
    return tuple(tuple(x // k for x in r) for r in M)


def witness_levels(t=6, Nmax=60, E=12):
    sols = trace_eq_solutions(t)
    levels = {}
    for N in range(2, Nmax + 1):
        for Q, nn in sols:
            if Q < 2 or N % Q or gcd(Q, N // Q) != 1:
                continue
            adm = []
            for a in range(-E, E + 1):
                for d in (nn - a, -nn - a):
                    if abs(d) > E:
                        continue
                    assert Q * (a + d) ** 2 == t + 2
                    rhs = Q * a * d - 1                      # = (N/Q) b c
                    if rhs % (N // Q):
                        continue
                    bc = rhs // (N // Q)
                    for b in range(-E, E + 1):
                        if b == 0:
                            cs = range(-E, E + 1) if bc == 0 else []
                        else:
                            cs = [bc // b] if bc % b == 0 and abs(bc // b) <= E else []
                        for c in cs:
                            A = ((Q * a, b), (N * c, Q * d))
                            assert det(A) == Q
                            A2 = mul(A, A)
                            G = div_mat(A2, Q)
                            assert det(G) == 1 and abs(tr(G)) == t
                            adm.append((A, G, content(G)))
            if adm:
                levels[(N, Q)] = adm
    return levels


LEV = witness_levels()
print()
print('  witness levels (N, Q) at t = 6 under the pinned definition (number of admissible A, contents of')
print('  their fixed-point forms over EVERY admissible A, distinct A^2/Q at the level):')
for (N, Q), adm in sorted(LEV.items(), key=lambda kv: (kv[0][1], kv[0][0])):
    print('    N = %2d, Q = %d: %3d matrices A, contents %s, %2d distinct A^2/Q; first A found %s'
          % (N, Q, len(adm), sorted({x[2] for x in adm}), len({x[1] for x in adm}), adm[0][0]))
allG = {x[1] for adm in LEV.values() for x in adm}
print('  distinct matrices A^2/Q over all six levels together: %d (sum of per-level counts %d)'
      % (len(allG), sum(len({x[1] for x in adm}) for adm in LEV.values())))
L2 = sorted(N for (N, Q) in LEV if Q == 2)
L8 = sorted(N for (N, Q) in LEV if Q == 8)
uni = all(len({x[2] for x in adm}) == 1 for adm in LEV.values())
c2 = sorted({x[2] for (N, Q), adm in LEV.items() if Q == 2 for x in adm})
c8 = sorted({x[2] for (N, Q), adm in LEV.items() if Q == 8 for x in adm})
print('  content is the same for every admissible A at every level: %s' % uni)
rep('witness levels (N, Q) in the box  [definition pinned from the record]', 6, len(LEV))
rep('levels at Q = 2', 4, len(L2))
rep('levels at Q = 2: N', '2, 14, 34, 46 (record)', ', '.join(map(str, L2)) + ' (record)')
rep('Q = 2: fixed form content 2 (every admissible A)', '[2]', str(c2))
rep('levels at Q = 8', 2, len(L8))
rep('levels at Q = 8: N', '8, 56 (record)', ', '.join(map(str, L8)) + ' (record)')
rep('Q = 8: fixed form content 1 (every admissible A)', '[1]', str(c8))


def al_shape(A, N, Q):
    """A = [[Qx, y], [Nz, Qw]] with det A = Q and Q || N (an Atkin-Lehner element at Q for level N)."""
    (a, b), (c, d) = A
    return (N % Q == 0 and gcd(Q, N // Q) == 1 and a % Q == 0 and d % Q == 0 and c % N == 0 and det(A) == Q)


A8 = ((8, -1), (8, 0))
A8sq = mul(A8, A8)
G8 = div_mat(A8sq, 8)
rep('(3.38) det A, A = [[8,-1],[8,0]]', 8, det(A8))
rep('(3.38) A is an Atkin-Lehner element at Q = 8 || N = 8', 'yes', 'yes' if al_shape(A8, 8, 8) else 'no')
rep('(3.39) A^2', str(((56, -8), (64, -8))), str(A8sq))
rep('(3.39) A^2 / 8', str(((7, -1), (8, -1))), str(G8))
rep('(3.39) A^2/8 in Gamma0(8) (lower-left = 0 mod 8)', 'yes', 'yes' if G8[1][0] % 8 == 0 else 'no')
rep('(3.39) det(A^2/8)', 1, det(G8))
rep('(3.39) trace(A^2/8)', 6, tr(G8))
rep('(3.39) fixed-point form (c, d - a, -b)', str((8, -8, 1)), str(fixed_form(G8)))
ff = fixed_form(G8)
rep('(3.39) its discriminant', 32, ff[1] ** 2 - 4 * ff[0] * ff[2])
rep('(3.39) its content', 1, content(G8))
A5 = ((5, -1), (5, 0))
G5 = div_mat(mul(A5, A5), 5)
rep('(3.40) A = [[5,-1],[5,0]]: Atkin-Lehner at Q = 5 || N = 5', 'yes', 'yes' if al_shape(A5, 5, 5) else 'no')
rep('(3.40) A^2 / 5', str(((4, -1), (5, -1))), str(G5))
rep('(3.40) A^2/5 in Gamma0(5), det 1, trace 3', 'yes',
    'yes' if (G5[1][0] % 5 == 0 and det(G5) == 1 and tr(G5) == 3) else 'no')
rep('(3.40) fixed-point form', str((5, -5, 1)), str(fixed_form(G5)))
rep('(3.40) its content', 1, content(G5))
nd('"10 checks, 10 pass, 0 fail" (l. 1019-1020)', '10 / 10 / 0', "a count of the earlier instrument's own checks")
summary('RA-029')
