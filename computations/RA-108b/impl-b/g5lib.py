"""g5lib.py — exact arithmetic for the impl-b instrument (seat P0-B).

Ring Z[w] with w^2 = c0 + c1*w, elements as integer pairs (x, y) <-> x + y*w.
  q = 5: w = phi,     w^2 = 1 + w   (c0, c1) = (1, 1)
  q = 4: w = sqrt(2), w^2 = 2       (c0, c1) = (2, 0)
Product: (x + y w)(u + v w) = (x u + c0 y v) + (x v + y u + c1 y v) w.
At q = 5 this is the sheet's (xu + yv) + (xv + yu + yv) phi.

2x2 matrices as 8-tuples (a0,a1, b0,b1, c0,c1, d0,d1) for [[a, b], [c, d]].
No floats inside any identity; floats only in `approx` (printing / pre-ordering).
"""
import math

RING = {5: (1, 1), 4: (2, 0)}
PHI_F = (1.0 + math.sqrt(5.0)) / 2.0
SQRT2_F = math.sqrt(2.0)


def rmul(p, q_, c):
    x, y = p
    u, v = q_
    c0, c1 = c
    return (x * u + c0 * y * v, x * v + y * u + c1 * y * v)


def radd(p, q_):
    return (p[0] + q_[0], p[1] + q_[1])


def rneg(p):
    return (-p[0], -p[1])


def mmul(M, N, c):
    """Generic exact 2x2 product over Z[w]."""
    a = (M[0], M[1]); b = (M[2], M[3]); cc = (M[4], M[5]); d = (M[6], M[7])
    e = (N[0], N[1]); f = (N[2], N[3]); g = (N[4], N[5]); h = (N[6], N[7])
    A = radd(rmul(a, e, c), rmul(b, g, c))
    B = radd(rmul(a, f, c), rmul(b, h, c))
    C = radd(rmul(cc, e, c), rmul(d, g, c))
    D = radd(rmul(cc, f, c), rmul(d, h, c))
    return A + B + C + D


def mdet(M, c):
    ad = rmul((M[0], M[1]), (M[6], M[7]), c)
    bc = rmul((M[2], M[3]), (M[4], M[5]), c)
    return (ad[0] - bc[0], ad[1] - bc[1])


def mtr(M):
    return (M[0] + M[6], M[1] + M[7])


I2 = (1, 0, 0, 0, 0, 0, 1, 0)
NEG_I2 = (-1, 0, 0, 0, 0, 0, -1, 0)
S_MAT = (0, 0, -1, 0, 1, 0, 0, 0)          # [[0,-1],[1,0]]


def T_MAT():
    return (1, 0, 0, 1, 0, 0, 1, 0)          # [[1, w],[0, 1]]  (w = lambda_q)


def T_INV():
    return (1, 0, 0, -1, 0, 0, 1, 0)


def mpow(M, n, c):
    R = I2
    for _ in range(n):
        R = mmul(R, M, c)
    return R


def syllables(q):
    """Literal R = T S; returns {a: R^a S} for a = 1..q-1 (literal powers)."""
    c = RING[q]
    R = mmul(T_MAT(), S_MAT, c)
    return {a: mmul(mpow(R, a, c), S_MAT, c) for a in range(1, q)}, R


# ---------------- exact real comparisons in Z[phi] ----------------

def sign_p_q_sqrt5(p, q_):
    """Exact sign of p + q*sqrt(5), p, q integers."""
    if p >= 0 and q_ >= 0:
        return 0 if (p == 0 and q_ == 0) else 1
    if p <= 0 and q_ <= 0:
        return -1
    if p > 0:   # q < 0
        return 1 if p * p > 5 * q_ * q_ else -1
    return 1 if 5 * q_ * q_ > p * p else -1   # p < 0 < q


def sign_phi(t):
    """Exact sign of x + y*phi = ((2x + y) + y sqrt5)/2."""
    x, y = t
    return sign_p_q_sqrt5(2 * x + y, y)


def sign_phi_conj(t):
    """Exact sign of the conjugate x + y - y*phi = ((2x + y) - y sqrt5)/2."""
    x, y = t
    return sign_p_q_sqrt5(2 * x + y, -y)


def absphi(t):
    return t if sign_phi(t) >= 0 else (-t[0], -t[1])


def cmp_phi(s, t):
    """Exact comparison of real values s, t in Z[phi]: -1, 0, 1."""
    return sign_phi((s[0] - t[0], s[1] - t[1]))


def cmp_abs_phi(s, t):
    return cmp_phi(absphi(s), absphi(t))


def approx(t):
    return t[0] + t[1] * PHI_F


def approx_conj(t):
    return t[0] + t[1] - t[1] * PHI_F


def canon_sign(t):
    """Canonical representative of {t, -t}: the one with real value >= 0 (exact)."""
    return absphi(t)


# --------------- distance of x + y*phi to the nearest integer (exact) ---------------

def nearest_int_phi(t):
    """Exact nearest integer n to x + y*phi (y != 0 so never a half-integer tie).
    Returns (n, delta) with delta = t - n as a pair, |delta| < 1/2."""
    x, y = t
    if y == 0:
        return x, (0, 0)
    # y*phi = (y + y sqrt5)/2 ; floor of (y + 1 + y sqrt5)/2 = (y + 1 + floor(y sqrt5)) // 2
    ay = abs(y)
    fl = math.isqrt(5 * ay * ay)            # floor(|y| sqrt5), irrational so strict
    if y > 0:
        fys5 = fl
    else:
        fys5 = -fl - 1                     # floor(-|y| sqrt5)
    m = (y + 1 + fys5) // 2                # nearest integer to y*phi
    n = x + m
    return n, (x - n, y)


def dist_key_cmp(d1, d2):
    """Compare |d1| vs |d2| exactly for d in Z[phi]."""
    return cmp_abs_phi(d1, d2)


# ---------------- finite fields F_{p^2} = F_p[phi]/(phi^2 - phi - 1), p inert ----------------

def fmul(p_, a, b):
    x, y = a
    u, v = b
    return ((x * u + y * v) % p_, (x * v + y * u + y * v) % p_)


def fmatmul(p_, M, N):
    a = (M[0], M[1]); b = (M[2], M[3]); c = (M[4], M[5]); d = (M[6], M[7])
    e = (N[0], N[1]); f = (N[2], N[3]); g = (N[4], N[5]); h = (N[6], N[7])
    def ad(u, v):
        return ((u[0] + v[0]) % p_, (u[1] + v[1]) % p_)
    A = ad(fmul(p_, a, e), fmul(p_, b, g))
    B = ad(fmul(p_, a, f), fmul(p_, b, h))
    C = ad(fmul(p_, c, e), fmul(p_, d, g))
    D = ad(fmul(p_, c, f), fmul(p_, d, h))
    return A + B + C + D


def fred(p_, M):
    return tuple(v % p_ for v in M)


def forder(p_, M, cap=100000):
    """Order of M in SL(2, F_{p^2}) by repeated multiplication."""
    Id = (1, 0, 0, 0, 0, 0, 1, 0)
    M = fred(p_, M)
    X = M
    n = 1
    while X != Id:
        X = fmatmul(p_, X, M)
        n += 1
        if n > cap:
            raise RuntimeError("order cap exceeded")
    return n


def fneg_is(p_, M, N):
    return fred(p_, M) == tuple((-v) % p_ for v in N)


def f4_code(M):
    """8-bit code of the mod-2 reduction of an exact matrix."""
    code = 0
    for i, v in enumerate(M):
        code |= (v & 1) << i
    return code


def f4_order_table():
    """{code: order} for every element of SL(2, F_4) (det = 1 over F_4), by repeated
    multiplication; also returns the list of all codes with det 1 and a power table."""
    table = {}
    for code in range(256):
        M = tuple((code >> i) & 1 for i in range(8))
        a = (M[0], M[1]); b = (M[2], M[3]); c = (M[4], M[5]); d = (M[6], M[7])
        ad_ = fmul(2, a, d); bc_ = fmul(2, b, c)
        det = ((ad_[0] - bc_[0]) % 2, (ad_[1] - bc_[1]) % 2)
        if det != (1, 0):
            continue
        table[code] = forder(2, M)
    return table


def f4_pow_code(code, n):
    M = tuple((code >> i) & 1 for i in range(8))
    X = (1, 0, 0, 0, 0, 0, 1, 0)
    for _ in range(n):
        X = fmatmul(2, X, M)
    return f4_code(X)


# ---------------- sequences ----------------

def canon_rotation(seq):
    k = len(seq)
    return min(tuple(seq[i:] + seq[:i]) for i in range(k))


def necklaces(n, k):
    """Number of cyclic words of length k over n letters (necklace formula)."""
    tot = 0
    for d in range(1, k + 1):
        if k % d == 0:
            tot += euler_phi(k // d) * n ** d
    assert tot % k == 0
    return tot // k


def euler_phi(n):
    r = n
    m = n
    p = 2
    while p * p <= m:
        if m % p == 0:
            while m % p == 0:
                m //= p
            r -= r // p
        p += 1
    if m > 1:
        r -= r // m
    return r


def word_matrix(seq, q):
    syl, _ = syllables(q)
    c = RING[q]
    M = I2
    for a in seq:
        M = mmul(M, syl[a], c)
    return M


def fmt_phi(t):
    x, y = t
    if y == 0:
        return str(x)
    if x == 0:
        return f"{y}φ"
    return f"{x}{'+' if y > 0 else '-'}{abs(y)}φ"


def seq_str(seq):
    return "(" + ",".join(str(a) for a in seq) + ")"
