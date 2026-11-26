"""zphi.py — exact arithmetic for the Hecke-group trace instrument (impl-a).

Shared library, no outputs of its own.
Ring elements are integer pairs (x, y).
  q = 5:  x + y*phi,   phi^2 = phi + 1          (Z[phi])
  q = 4:  x + y*sqrt2, sqrt2^2 = 2              (Z[sqrt2])
Floats are used ONLY in `fval` (printing / pre-screening); every reported
ordering goes through `sign5` / `cmp5`, which are exact.
"""
from functools import cmp_to_key

# ---------------------------------------------------------------- ring ops
def mul5(a, b):
    x, y = a; u, v = b
    return (x*u + y*v, x*v + y*u + y*v)

def mul4(a, b):
    x, y = a; u, v = b
    return (x*u + 2*y*v, x*v + y*u)

def add(a, b): return (a[0]+b[0], a[1]+b[1])
def sub(a, b): return (a[0]-b[0], a[1]-b[1])
def neg(a): return (-a[0], -a[1])

MUL = {5: mul5, 4: mul4}
ZERO, ONE = (0, 0), (1, 0)
LAM = (0, 1)   # phi at q=5, sqrt2 at q=4

def conj5(a):
    """sigma: phi -> 1 - phi."""
    x, y = a
    return (x + y, -y)

def matmul(A, B, q):
    m = MUL[q]
    (a, b), (c, d) = A
    (e, f), (g, h) = B
    return ((add(m(a, e), m(b, g)), add(m(a, f), m(b, h))),
            (add(m(c, e), m(d, g)), add(m(c, f), m(d, h))))

def det(A, q):
    m = MUL[q]
    (a, b), (c, d) = A
    return sub(m(a, d), m(b, c))

def tr(A):
    return add(A[0][0], A[1][1])

def I2(): return ((ONE, ZERO), (ZERO, ONE))

def S_mat(): return ((ZERO, neg(ONE)), (ONE, ZERO))

def T_mat(m=1):
    """T^m = [[1, m*lambda],[0,1]] (exact for every integer m)."""
    return ((ONE, (0, m)), (ZERO, ONE))

def R_mat(q):
    return matmul(T_mat(1), S_mat(), q)

def mpow(A, n, q):
    P = I2()
    for _ in range(n):
        P = matmul(P, A, q)
    return P

def syllables(q):
    """M_a = R^a S literal, a = 1..q-1. Returns dict a -> matrix."""
    R = R_mat(q); S = S_mat()
    return {a: matmul(mpow(R, a, q), S, q) for a in range(1, q)}

# ---------------------------------------------------------------- exact real order in Q(sqrt5)
def sign_ab5(a, b):
    """exact sign of a + b*sqrt(5) for integers a, b."""
    if a >= 0 and b >= 0:
        return 0 if (a == 0 and b == 0) else 1
    if a <= 0 and b <= 0:
        return -1
    # opposite signs
    aa, bb = a*a, 5*b*b
    if a > 0:            # b < 0
        return 1 if aa > bb else (-1 if aa < bb else 0)
    else:                # a < 0, b > 0
        return 1 if bb > aa else (-1 if bb < aa else 0)

def sign5(t):
    """exact sign of x + y*phi = (2x + y + y*sqrt5)/2."""
    x, y = t
    return sign_ab5(2*x + y, y)

def abs5(t):
    return t if sign5(t) >= 0 else neg(t)

def cmp5(s, t):
    """exact comparison of real values of s, t in Z[phi]."""
    return sign5(sub(s, t))

def fval(t, q=5):
    """FLOAT — for printing / pre-screening only."""
    if q == 5:
        return t[0] + t[1] * 1.6180339887498949
    return t[0] + t[1] * 1.4142135623730951

key_real = cmp_to_key(cmp5)

# ---------------------------------------------------------------- distance to Z (exact), values as (A,B) meaning (A + B sqrt5)/2
def nearest_int_dist(t):
    """For t = x + y*phi return (n, (A, B)) where n is the nearest integer to t
    and the distance |t - n| = (A + B*sqrt5)/2 exactly (A, B integers)."""
    x, y = t
    # 2t = (2x + y) + y sqrt5. floor of t via exact sign tests.
    n = int(fval(t))   # float pre-screen, then corrected exactly
    while sign5(sub(t, (n, 0))) < 0:
        n -= 1
    while sign5(sub(t, (n + 1, 0))) >= 0:
        n += 1
    # now n <= t < n+1 ; frac = t - n
    lo = sub(t, (n, 0))          # >= 0
    hi = sub((n + 1, 0), t)      # > 0
    if cmp5(lo, hi) <= 0:
        d, m = lo, n
    else:
        d, m = hi, n + 1
    dx, dy = d
    return m, (2*dx + dy, dy)

def cmp_half5(p, r):
    """compare (A1 + B1 sqrt5)/2 with (A2 + B2 sqrt5)/2 exactly."""
    return sign_ab5(p[0] - r[0], p[1] - r[1])

def fib_set(limit):
    s = set(); a, b = 0, 1
    while a <= limit:
        s.add(a); a, b = b, a + b
    return s
