"""formlib -- exact reduction theory of binary quadratic forms (seat c1a, side a, family C1).

Integers only: no floating point is used anywhere in this module.  Every comparison with
sqrt(D) is made by squaring (D > 0 is never a square for the discriminants used here, so no
equality case arises).

Conventions (all standard, Gauss/Buell):
  * a form is a triple (a, b, c) meaning a x^2 + b x y + c y^2, discriminant b^2 - 4ac;
  * a matrix g = ((p, q), (r, s)) in SL(2, Z) acts on forms by (Q.g)(x, y) = Q(p x + q y, r x + s y),
    which is PROPER equivalence; classes below are proper (SL(2, Z)) classes;
  * an indefinite form is REDUCED when 0 < b < sqrt(D) and sqrt(D) - b < 2|a| < sqrt(D) + b;
  * rho(a, b, c) = (c, b', (b'^2 - D)/(4c)) with b' = -b (mod 2|c|) and sqrt(D) - 2|c| < b' < sqrt(D);
    it is the transformation by ((0, -1), (1, delta)), delta = (b + b')/(2c), so it is a proper
    equivalence, and on reduced forms it is a permutation whose orbits (the CYCLES) are exactly the
    proper classes;
  * a matrix M = ((a, b), (c, d)) of SL(2, Z) and trace t corresponds to its fixed-point form
    (c, d - a, -b) of discriminant t^2 - 4, and conversely the form (A, B, C) with B = t (mod 2)
    gives M = (((t - B)/2, -C), (A, (t + B)/2)).  Conjugation g^-1 M g corresponds to Q.g
    (checked numerically by `check_equivariance`), so SL(2, Z)-conjugacy classes of trace t are in
    bijection with proper classes of forms (of every content) of discriminant t^2 - 4.
"""
from math import isqrt, gcd

# ---------------------------------------------------------------- integers and sqrt comparisons

def is_square(n):
    return n >= 0 and isqrt(n) ** 2 == n


def lt_sqrt(x, D):
    """x < sqrt(D) for D > 0 not a square."""
    return x < 0 or x * x < D


def gt_sqrt(x, D):
    """x > sqrt(D) for D > 0 not a square."""
    return x > 0 and x * x > D


def squarefree_kernel(m):
    """the unique squarefree k with m = k * square (sign kept; m != 0)."""
    sgn = -1 if m < 0 else 1
    x = abs(m)
    k, p = 1, 2
    while p * p <= x:
        e = 0
        while x % p == 0:
            x //= p
            e += 1
        if e % 2:
            k *= p
        p += 1
    return sgn * k * x


def fundamental_part(D):
    """(D0, f) with D = f^2 D0, D0 a fundamental discriminant (D != 0, D = 0 or 1 mod 4)."""
    d = squarefree_kernel(D)
    D0 = d if d % 4 == 1 else 4 * d
    q = D // D0
    assert D % D0 == 0 and is_square(q), (D, D0)
    return D0, isqrt(q)


def divisors(n):
    n = abs(n)
    out = []
    i = 1
    while i * i <= n:
        if n % i == 0:
            out.append(i)
            if i * i != n:
                out.append(n // i)
        i += 1
    return sorted(out)

# ---------------------------------------------------------------- forms

def disc(f):
    a, b, c = f
    return b * b - 4 * a * c


def content(f):
    return gcd(gcd(abs(f[0]), abs(f[1])), abs(f[2]))


def neg(f):
    return (-f[0], -f[1], -f[2])


def transform(f, g):
    """Q.g for g = ((p, q), (r, s))."""
    a, b, c = f
    (p, q), (r, s) = g
    A = a * p * p + b * p * r + c * r * r
    B = 2 * a * p * q + b * (p * s + q * r) + 2 * c * r * s
    C = a * q * q + b * q * s + c * s * s
    return (A, B, C)


def is_reduced(f, D):
    a, b, c = f
    if not (b > 0 and b * b < D):
        return False
    A2 = 2 * abs(a)
    return gt_sqrt(A2 + b, D) and lt_sqrt(A2 - b, D)


def reduced_forms(D):
    """all reduced forms of discriminant D > 0 (non-square), any content."""
    out = []
    s = isqrt(D)
    for b in range(1, s + 1):
        if b * b >= D or (D - b * b) % 4:
            continue
        m = (D - b * b) // 4          # ac = -m < 0
        for a in divisors(m):
            for f in ((a, b, -(m // a)), (-a, b, m // a)):
                if is_reduced(f, D):
                    out.append(f)
    return out


def rho(f, D):
    """one step of the cycle on a form with c != 0; returns (new form, g) with f.g = new form."""
    a, b, c = f
    C = abs(c)
    s = isqrt(D)
    bp = s - ((s + b) % (2 * C))            # the unique b' = -b mod 2C in [s - 2C + 1, s]
    assert (bp + b) % (2 * c) == 0
    delta = (bp + b) // (2 * c)
    g = ((0, -1), (1, delta))
    nf = transform(f, g)
    assert nf[0] == c and nf[1] == bp and disc(nf) == D
    return nf, g


def cycles(D):
    """the proper classes of discriminant D > 0 as cycles of reduced forms.
    returns a list of (forms, gs) with forms[i].gs[i] = forms[i+1] (cyclically)."""
    red = reduced_forms(D)
    redset = set(red)
    assert len(redset) == len(red)
    seen = set()
    out = []
    for f in sorted(red):
        if f in seen:
            continue
        forms, gs = [], []
        g0 = f
        while True:
            assert g0 in redset and g0 not in seen, "rho left the reduced set or re-entered a cycle"
            seen.add(g0)
            forms.append(g0)
            nf, g = rho(g0, D)
            gs.append(g)
            if nf == f:
                break
            g0 = nf
        out.append((forms, gs))
    assert seen == redset
    return out


def reduce_form(f, D):
    """reduce an arbitrary indefinite form of discriminant D; returns (reduced form, G) with f.G = it."""
    G = ((1, 0), (0, 1))
    for _ in range(100000):
        if is_reduced(f, D):
            return f, G
        a, b, c = f
        C = abs(c)
        if gt_sqrt(C, D):
            r = (-b) % (2 * C)
            if r > C:
                r -= 2 * C                  # b' in (-C, C]
            bp = r
        else:
            s = isqrt(D)
            bp = s - ((s + b) % (2 * C))    # b' in (sqrt D - 2C, sqrt D)
        assert (bp + b) % (2 * c) == 0
        g = ((0, -1), (1, (bp + b) // (2 * c)))
        f = transform(f, g)
        G = mmul(G, g)
    raise RuntimeError("reduction did not terminate")


class ClassIndex:
    """the proper classes of discriminant D with a lookup from any form to its class id."""

    def __init__(self, D):
        self.D = D
        self.cyc = cycles(D)
        self.idx = {}
        for i, (forms, gs) in enumerate(self.cyc):
            for f in forms:
                self.idx[f] = i

    def __len__(self):
        return len(self.cyc)

    def cls(self, f):
        assert disc(f) == self.D
        r, G = reduce_form(f, self.D)
        assert transform(f, G) == r
        return self.idx[r]

    def content(self, i):
        return content(self.cyc[i][0][0])

    def automorph(self, i):
        """product of the rho matrices once round the cycle: an automorph of every form in it."""
        forms, gs = self.cyc[i]
        A = ((1, 0), (0, 1))
        for g in gs:
            A = mmul(A, g)
        assert transform(forms[0], A) == forms[0]
        return A

    def has_symmetric_shape(self, i):
        """does the cycle carry a form (A, B, -A)?  (reduced: B > 0 automatically)"""
        return any(f[2] == -f[0] for f in self.cyc[i][0])

    def inverse_class(self, i):
        """the class of the negated form (= the class of M^-1, see matrix_of_form)."""
        return self.cls(neg(self.cyc[i][0][0]))

# ---------------------------------------------------------------- definite forms (D < 0)

def reduced_definite_forms(D):
    """positive definite reduced forms of discriminant D < 0: |b| <= a <= c, b >= 0 if |b| = a or a = c."""
    out = []
    a = 1
    while 3 * a * a <= -D:
        for b in range(-a + 1, a + 1):
            if (b * b - D) % (4 * a):
                continue
            c = (b * b - D) // (4 * a)
            if c < a:
                continue
            if b < 0 and a == c:
                continue
            out.append((a, b, c))
        a += 1
    return out

# ---------------------------------------------------------------- matrices

def mmul(X, Y):
    (a, b), (c, d) = X
    (e, f), (g, h) = Y
    return ((a * e + b * g, a * f + b * h), (c * e + d * g, c * f + d * h))


def mpow(X, k):
    P = ((1, 0), (0, 1))
    for _ in range(k):
        P = mmul(P, X)
    return P


def tr(X):
    return X[0][0] + X[1][1]


def det(X):
    return X[0][0] * X[1][1] - X[0][1] * X[1][0]


def minv(X):
    (a, b), (c, d) = X
    assert det(X) == 1
    return ((d, -b), (-c, a))


def form_of_matrix(M):
    (a, b), (c, d) = M
    return (c, d - a, -b)


def matrix_of_form(f, t):
    A, B, C = f
    assert (t - B) % 2 == 0
    M = (((t - B) // 2, -C), (A, (t + B) // 2))
    assert det(M) == 1 and tr(M) == t
    return M


R = ((1, 1), (0, 1))
L = ((1, 0), (1, 1))
I2 = ((1, 0), (0, 1))


def word_matrix(w):
    P = I2
    for ch in w:
        P = mmul(P, R if ch == "R" else L)
    return P


def rl_factor(P):
    """factor a determinant-1 matrix with non-negative entries as a word in R and L (unique)."""
    word = []
    Q = P
    while Q != I2:
        (a, b), (c, d) = Q
        assert min(a, b, c, d) >= 0
        if a >= b and c >= d:
            Q = ((a - b, b), (c - d, d))
            word.append("L")
        elif b >= a and d >= c:
            Q = ((a, b - a), (c, d - c))
            word.append("R")
        else:
            raise AssertionError("not a non-negative SL(2,Z) matrix")
    w = "".join(reversed(word))
    assert word_matrix(w) == P
    return w


def canonical_cyclic(w):
    return min(w[i:] + w[:i] for i in range(len(w)))


def is_proper_power(w):
    n = len(w)
    return any(n % k == 0 and w == w[: n // k] * k for k in range(2, n + 1))


def pretty_word(w):
    """'RRLL' -> 'R^2L^2'."""
    out, i = [], 0
    while i < len(w):
        j = i
        while j < len(w) and w[j] == w[i]:
            j += 1
        out.append(w[i] + ("^%d" % (j - i) if j - i > 1 else ""))
        i = j
    return "".join(out)


def class_word(ci, i, t):
    """the cyclic RL word of class i of ClassIndex ci at trace t: the matrix of a reduced form of the
    cycle with first coefficient > 0 has all entries positive; factor it."""
    for f in ci.cyc[i][0]:
        if f[0] > 0:
            M = matrix_of_form(f, t)
            assert min(M[0][0], M[0][1], M[1][0], M[1][1]) > 0
            return canonical_cyclic(rl_factor(M))
    raise AssertionError("cycle without a positive first coefficient")


def check_equivariance(ci, t, conjugators):
    """for every class representative M and every g in the list: g^-1 M g lies in the class of Q.g.
    returns the number of checks made (each one asserted)."""
    n = 0
    for i, (forms, gs) in enumerate(ci.cyc):
        M = matrix_of_form(forms[0], t)
        for g in conjugators:
            Mg = mmul(minv(g), mmul(M, g))
            assert form_of_matrix(Mg) == transform(forms[0], g)
            assert ci.cls(form_of_matrix(Mg)) == i
            n += 1
    return n


CONJUGATORS = [((1, 1), (0, 1)), ((1, 0), (1, 1)), ((0, -1), (1, 0)), ((2, 1), (1, 1)),
               ((3, -2), (2, -1)), ((5, 2), (7, 3)), ((-4, 7), (-3, 5))]
