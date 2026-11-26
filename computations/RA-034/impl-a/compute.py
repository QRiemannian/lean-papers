#!/usr/bin/env python3
"""RA-034, implementation A (method 1: t_min(p) by the residuosity criterion of
Lemma 5.2 and the Chinese remainder theorem).

Paper: "The Root Atlas of the Modular Neighborhood", served source B1-PUB.md
(sha256 4467dd95...a1dc5), served pdf (sha256 e08954fc...e2e00f).
Locus: Remarks 3.14 and 3.15, lines 1113-1131.

Quantities. The population and (u, v, t, p, n) are Theorem 3.3's (l. 787-833):
fundamental D with 5 <= D <= 204 and N(eps_D) = -1, eps_D = (u + v sqrt D)/2,
t = u^2 + 2, p = kernel(D), n = v sqrt(D/p); N = T^n w_p of trace n sqrt p
(Prop 3.1, (3.5)). "N realizes the systole of its floor" = n sqrt p is the
least hyperbolic |trace| of Gamma_0(p)^+ (Section 5.1, l. 1401-1404 defines the
systolic trace); by (5.3) the hyperbolic traces are the integer traces >= 3 of
Gamma_0(p) and the rungs k sqrt p > 2 of the Fricke coset. The norm-(+1) side of
Remark 3.14 is read with t = Tr(eps_D) = u (pinned from Prop 3.13, l. 1104-1112:
"at each of eight fundamental discriminants with N(eps_D) = +1 ... where
lambda_N = sqrt(eps_D)", instance D = 12, t = 4, lambda_N = sqrt(2 + sqrt 3)).

Method. Integer traces of Gamma_0(p), p squarefree: at each odd prime l | p,
t^2 - 4 must be 0 or a quadratic residue mod l (Lemma 5.2(a), Euler's
criterion), at l = 2 t must be even (Lemma 5.2(b)); the local roots of
a^2 - t a + 1 = 0 combine by CRT, and every trace claimed is certified by its lift
(5.7), det/trace/lower-left asserted. Rungs: k sqrt p is the trace of
(1/sqrt p)[[0,1],[-p,pk]]. All comparisons of t with k sqrt p are exact (by
squares). Internal cross-check: every residuosity decision is made by Euler's
criterion and by the Jacobi symbol (quadratic reciprocity), asserted equal.
"""
import sys, time
from decimal import Decimal, getcontext
getcontext().prec = 40
from math import isqrt
T0 = time.time()

# ---------------------------------------------------------------- arithmetic
LIM = 1000
spf = list(range(LIM + 1))
for i in range(2, isqrt(LIM) + 1):
    if spf[i] == i:
        for j in range(i * i, LIM + 1, i):
            if spf[j] == j:
                spf[j] = i

def factor(n):
    out = []
    while n > 1:
        l = spf[n] if n <= LIM else None
        if l is None:
            l = 2
            while n % l: l += 1
        e = 0
        while n % l == 0:
            n //= l; e += 1
        out.append((l, e))
    return out

def squarefree(n):
    return all(e == 1 for _, e in factor(n))

def kernel(n):
    k = 1
    for l, e in factor(n):
        if e % 2: k *= l
    return k

def jacobi(a, n):
    a %= n; r = 1
    while a:
        while a % 2 == 0:
            a //= 2
            if n % 8 in (3, 5): r = -r
        a, n = n, a
        if a % 4 == 3 and n % 4 == 3: r = -r
        a %= n
    return r if n == 1 else 0

TESTS = [0]
def local_ok(t, l):
    if l == 2:
        return t % 2 == 0
    r = (t * t - 4) % l
    e = (r == 0) or pow(r, (l - 1) // 2, l) == 1
    j = (r == 0) or jacobi(r, l) == 1
    TESTS[0] += 1
    assert e == j, ("Euler/Jacobi disagree", t, l)
    return e

def is_trace(t, p):
    return all(local_ok(t, l) for l, _ in factor(p))

def sqrt_mod(r, l):
    r %= l
    if r == 0: return 0
    if l % 4 == 3: return pow(r, (l + 1) // 4, l)
    # Tonelli-Shanks
    q, s = l - 1, 0
    while q % 2 == 0: q //= 2; s += 1
    z = 2
    while pow(z, (l - 1) // 2, l) != l - 1: z += 1
    m, c, x, tt = s, pow(z, q, l), pow(r, (q + 1) // 2, l), pow(r, q, l)
    while tt != 1:
        i, t2 = 0, tt
        while t2 != 1: t2 = t2 * t2 % l; i += 1
        b = pow(c, 1 << (m - i - 1), l)
        m, c, x, tt = i, b * b % l, x * b % l, tt * b * b % l
    return x

def witness(t, p):
    """CRT lift of the local roots of a^2 - t a + 1 = 0; returns the matrix (5.7)."""
    a, mod = 0, 1
    for l, _ in factor(p):
        if l == 2:
            al = 1
        else:
            s = sqrt_mod(t * t - 4, l)
            al = (t + s) * pow(2, -1, l) % l
        assert (al * al - t * al + 1) % l == 0
        # combine a (mod mod) with al (mod l)
        k = ((al - a) * pow(mod, -1, l)) % l
        a, mod = a + mod * k, mod * l
    assert mod == p and (a * a - t * a + 1) % p == 0
    d = t - a
    b = (a * d - 1) // p
    M = (a, b, p, d)
    assert a * d - b * p == 1 and a + d == t and p % p == 0
    return M

def rung_witness(k, p):
    # (1/sqrt p) [[0, 1], [-p, p k]] : det = (0*p*k + p)/p = 1, trace = p k / sqrt p = k sqrt p
    A, B, C, D = 0, 1, -p, p * k
    assert A * D - B * C == p      # = p * det, i.e. det = 1 after the 1/sqrt p scaling
    return (A, B, C, D)

def n0(p):
    k = 1
    while k * k * p <= 4: k += 1
    return k

def tmin(p):
    t = 3
    while not is_trace(t, p): t += 1
    return t

def is_fund(D):
    if D % 4 == 1: return squarefree(D)
    if D % 4 == 0:
        m = D // 4
        return m % 4 in (2, 3) and squarefree(m)
    return False

def fund_unit(D):
    v = 1
    while True:
        for s in (-4, 4):
            u2 = D * v * v + s
            if u2 > 0 and isqrt(u2) ** 2 == u2:
                return isqrt(u2), v, (-1 if s == -4 else 1)
        v += 1

def agrees(x, printed):
    """printed decimals are read as the computed value truncated OR rounded (half-up) to the printed
    number of decimals -- the paper uses both conventions ((5.25) rounds sqrt5 to 2.236067977500...,
    (11.10) truncates 0.402359478108525093...). Returns which reading matches, or None."""
    from decimal import Decimal, ROUND_DOWN, ROUND_HALF_UP
    k = len(printed.split(".")[1])
    q = Decimal(1).scaleb(-k)
    dx = x if isinstance(x, Decimal) else Decimal(repr(x))
    tr = str(dx.quantize(q, rounding=ROUND_DOWN)); rd = str(dx.quantize(q, rounding=ROUND_HALF_UP))
    if printed == tr and printed == rd: return "both"
    if printed == tr: return "truncation"
    if printed == rd: return "rounding"
    return None

def lt_sqrt(t, k, p):
    """exact: t < k sqrt p  (t, k >= 0 integers)"""
    return t * t < k * k * p


print("RA-034 implementation A  (t_min by residuosity + CRT, exact integers)")
print("python", sys.version.split()[0])
print()
pop, plus = [], []
for D in range(5, 205):
    if is_fund(D):
        u, v, N = fund_unit(D)
        (pop if N == -1 else plus).append((D, u, v))
print(f"fundamental D in [5, 204]: N(eps) = -1: {len(pop)};  N(eps) = +1: {len(plus)}")
print()
print(f"{'D':>4} {'p':>4} {'n':>4} {'n0':>3} {'tmin':>4} {'n sqrt p':>11}  systole?  mech(1) n>=2,sqrt p>2  "
      f"mech(2) tmin < n0 sqrt p")
sysD, fails = [], []
rows = {}
lam_ok = dbl_ok = True
for D, u, v in pop:
    t = u * u + 2
    p = kernel(D); n = isqrt((t + 2) // p)
    assert n * n * p == t + 2 == v * v * D
    # Remark 3.14, norm -1 side: lambda_N = (n sqrt p + sqrt(n^2 p - 4))/2 = (v sqrt D + u)/2 = eps_D
    lam_ok &= (n * n * p == v * v * D) and (n * n * p - 4 == u * u)
    # doubling downstairs: N^2 has trace t = Tr(eps^2) = u^2 + 2  ((3.6) and (3.16))
    dbl_ok &= (n * n * p - 2 == t == u * u + 2)
    m0 = n0(p); tm = tmin(p); witness(tm, p)
    # systole of the floor: least hyperbolic trace, integer side vs rung side, exact
    int_beats = tm * tm < n * n * p                      # an integer trace below n sqrt p
    rung_beats = any(k * k * p > 4 for k in range(1, n)) # a hyperbolic rung below the n-th
    is_sys = not int_beats and not rung_beats
    m1 = (n >= 2 and p > 4)
    m2 = tm * tm < m0 * m0 * p
    rows[D] = dict(p=p, n=n, n0=m0, tmin=tm, sys=is_sys, m1=m1, m2=m2)
    (sysD if is_sys else fails).append(D)
    print(f"{D:>4} {p:>4} {n:>4} {m0:>3} {tm:>4} {n * p ** 0.5:>11.4f}  {'YES' if is_sys else 'no':>8}  "
          f"{'x' if m1 else '':>22}  {'x' if m2 else '':>24}")
print()
print(f"N realizes the systole of its floor at D = {sysD}; failures: {len(fails)}, first {fails[0]}")
unexpl = [D for D in fails if not (rows[D]['m1'] or rows[D]['m2'])]
only1 = [D for D in fails if rows[D]['m1'] and not rows[D]['m2']]
only2 = [D for D in fails if rows[D]['m2'] and not rows[D]['m1']]
both = [D for D in fails if rows[D]['m1'] and rows[D]['m2']]
print(f"failures by mechanism: (1) only {only1}; (2) only {only2}; both {both}; neither {unexpl}")
print()
# D = 17
r = rows[17]
print(f"D = 17: p = {r['p']}, n = {r['n']}: floor trace {r['n']} sqrt {r['p']}; the first rung sqrt 17 = "
      f"{17 ** 0.5:.6f} > 2, element (1/sqrt 17){rung_witness(1, 17)} -> hyperbolic, a closed geodesic of the floor")
# D = 8
r8 = rows[8]
A = (0, 1, -2, 2)  # sqrt2 * rung 1 at p = 2 : (1/sqrt 2)[[0,1],[-2,2]], trace sqrt 2
def m2x(X, Y):
    a, b, c, d = X; e, f, g, h = Y
    return (a * e + b * g, a * f + b * h, c * e + d * g, c * f + d * h)
A2 = m2x(A, A); A4 = m2x(A2, A2)
order4 = (A4 == (-4, 0, 0, -4)) and (A2 != (-2, 0, 0, -2)) and (A2 != (2, 0, 0, 2))
print(f"D = 8: p = {r8['p']}, n = {r8['n']}; first rung sqrt 2 = {2 ** 0.5:.6f} < 2: elliptic; "
      f"(sqrt2 M)^4 = {A4} = 4(-I), (sqrt2 M)^2 = {A2} != +-2I -> order 4 in PSL: {order4}")
r29 = rows[29]
print(f"D = 29: p = {r29['p']}, n = {r29['n']}, floor trace sqrt 29 = {29 ** 0.5:.6f}; tmin(29) = {r29['tmin']}, "
      f"witness {witness(3, 29)}; 5 = 3^2 - 4, 5^14 mod 29 = {pow(5, 14, 29)}, roots {[x for x in range(29) if x * x % 29 == 5]}")
print()
# Remark 3.14, norm +1 side
print("norm-(+1) side, t = Tr(eps_D) = u: lambda_N^2 = eps_D, and degree 4 iff neither t + 2 nor t - 2 is a square")
plus_rows = []
for D, u, v in plus:
    t = u
    sq = lambda x: x >= 0 and isqrt(x) ** 2 == x
    quad = sq(t + 2) or sq(t - 2)
    # lambda_N^2 + lambda_N^-2 = (t + 2) - 2 = t, so lambda_N^2 = (t + sqrt(t^2 - 4))/2 = (u + v sqrt D)/2
    ok = (t * t - 4 == v * v * D)
    plus_rows.append((D, u, v, ok, quad))
print(f"  {[(D, u, v) for D, u, v, ok, quad in plus_rows][:8]} ... ({len(plus_rows)} in all)")
print(f"  lambda_N^2 = eps_D at all of them: {all(ok for *_, ok, quad in plus_rows)}; "
      f"lambda_N quadratic (t +- 2 a square) at: {[D for D, u, v, ok, quad in plus_rows if quad]}")
print(f"  first eight: {[D for D, *_ in plus_rows[:8]]}")
print()

V = [
    ("l.1120 population size", "28", len(pop) == 28, len(pop)),
    ("l.1121-22 N realizes the systole exactly at", "{5,8,13,53}", sysD == [5, 8, 13, 53], sysD),
    ("l.1122 the first failure", "D = 17", fails[0] == 17, f"D = {fails[0]}"),
    ("l.1124-25 D=17: floor trace", "2 sqrt 17", rows[17]['n'] == 2 and rows[17]['p'] == 17, f"{rows[17]['n']} sqrt {rows[17]['p']}"),
    ("l.1125 D=17: sqrt 17 is a closed geodesic of the floor", "yes", rung_witness(1, 17) is not None and 1 * 1 * 17 > 4, "rung 1 hyperbolic, witnessed"),
    ("l.1126 D=8: n = 2", "2", rows[8]['n'] == 2, rows[8]['n']),
    ("l.1126-27 D=8: sqrt 2 < 2 elliptic, order-4 cone point", "yes", order4, "order 4" if order4 else "not order 4"),
    ("l.1128-29 D=29: floor trace sqrt 29 = 5.385", "5.385", rows[29]['n'] == 1 and agrees(Decimal(29).sqrt(), "5.385"), f"{rows[29]['n']} sqrt 29 = {29 ** 0.5:.6f} ({agrees(Decimal(29).sqrt(), '5.385')})"),
    ("l.1129 D=29: Gamma_0(29) contains trace 3", "yes", is_trace(3, 29), f"witness {witness(3, 29)}"),
    ("l.1130 since 5 is a QR mod 29", "yes", pow(5, 14, 29) == 1, f"5^14 = {pow(5, 14, 29)} mod 29"),
    ("l.1122-23 two mechanisms account for every failure", "yes", not unexpl, f"(1) {len(only1) + len(both)}, (2) {len(only2) + len(both)}, both {len(both)}, neither {len(unexpl)}"),
    ("l.1114 norm -1: lambda_N = eps_D (all 28)", "yes", lam_ok, lam_ok),
    ("l.1115-16 norm -1: doubling downstairs eps -> eps^2", "yes", dbl_ok, dbl_ok),
    ("l.1116 norm +1: lambda_N = sqrt(eps_D)", "yes", all(ok for *_, ok, quad in plus_rows), f"{len(plus_rows)} D checked"),
    ("l.1116-17 norm +1: a unit of a quartic field", "yes", not any(quad for *_, quad in plus_rows), f"quadratic at {[D for D, u, v, ok, quad in plus_rows if quad]}"),
]
nr = nd = 0
for name, pr, ok, comp in V:
    v = "REPRODUCES" if ok else f"DIFFERS (printed {pr}, computed {comp})"
    print(f"  VALUE: {name:55s} printed: {pr:12s} computed: {str(comp):34s} -> {v}")
    if ok: nr += 1
    else: nd += 1
print(f"residuosity tests made: {TESTS[0]:,}; Euler's criterion and the Jacobi symbol agreed on every one")
print()
print(f"runtime: {time.time() - T0:.2f} s")
print(f"RA-034 impl-a: {len(V)} values · {nr} reproduce · {nd} differ · 0 undetermined")
