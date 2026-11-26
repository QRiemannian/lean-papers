"""cflib -- exact continued fractions of quadratic irrationals (seat c1a, side a, family C1).

Integers only.  A quadratic irrational is held as (P + sqrt(d)) / Q with Q | d - P^2, d > 0 not a
square; the standard recurrence a = floor((P + sqrt d)/Q), P' = a Q - P, Q' = (d - P'^2)/Q keeps that
shape.  floor((P + sqrt d)/Q) is computed exactly from s = isqrt(d): for Q > 0 it is (P + s)//Q, and
for Q < 0 it is -((P + s)//|Q|) - 1 (sqrt d is irrational, so (P + sqrt d)/Q is never an integer).
"""
from math import isqrt


def floor_quad(P, d, Q):
    s = isqrt(d)
    if Q > 0:
        return (P + s) // Q
    return -((P + s) // (-Q)) - 1


def cf_sqrt_period(d):
    """the regular continued fraction of sqrt(d): (a0, [a1, ..., a_l]) with a_l = 2 a0 (the period)."""
    a0 = isqrt(d)
    assert a0 * a0 != d
    m, q, a = 0, 1, a0
    period = []
    while True:
        m = q * a - m
        q = (d - m * m) // q
        a = (a0 + m) // q
        period.append(a)
        if a == 2 * a0:
            return a0, period


def cf_terms(P, d, Q, n):
    """the first n partial quotients of (P + sqrt d)/Q (requires Q | d - P^2), with the states."""
    assert (d - P * P) % Q == 0
    out = []
    for _ in range(n):
        a = floor_quad(P, d, Q)
        out.append((a, P, Q))
        P = a * Q - P
        Q = (d - P * P) // Q
    return out


def fundamental_unit(D0, max_terms=100000):
    """the fundamental unit eps = (u + v sqrt(D0))/2 > 1 of the maximal order of discriminant D0 > 0,
    found as the first convergent p/q (q >= 1) of theta with |N| = 1, where
      D0 = 1 mod 4: theta = (-1 + sqrt D0)/2, eps = p + q*omega, omega = (1 + sqrt D0)/2,
                    N(p + q omega) = p^2 + p q - q^2 (D0 - 1)/4,  (u, v) = (2p + q, q);
      D0 = 4m     : theta = sqrt m,          eps = p + q sqrt m,  N = p^2 - m q^2,     (u, v) = (2p, q).
    returns (u, v, N, number of terms used)."""
    if D0 % 4 == 1:
        d, P, Q = D0, -1, 2
        norm = lambda p, q: p * p + p * q - q * q * ((D0 - 1) // 4)
        uv = lambda p, q: (2 * p + q, q)
    else:
        assert D0 % 4 == 0
        m = D0 // 4
        d, P, Q = m, 0, 1
        norm = lambda p, q: p * p - m * q * q
        uv = lambda p, q: (2 * p, q)
    pm2, pm1 = 0, 1
    qm2, qm1 = 1, 0
    for k in range(max_terms):
        a = floor_quad(P, d, Q)
        p = a * pm1 + pm2
        q = a * qm1 + qm2
        if q >= 1 and norm(p, q) in (1, -1):
            u, v = uv(p, q)
            N = norm(p, q)
            assert u * u - D0 * v * v == 4 * N
            return u, v, N, k + 1
        pm2, pm1, qm2, qm1 = pm1, p, qm1, q
        P = a * Q - P
        Q = (d - P * P) // Q
    raise RuntimeError("no unit within max_terms")
