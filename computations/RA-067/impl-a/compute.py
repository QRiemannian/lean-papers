#!/usr/bin/env python3
"""RA-067, implementation A (method 1: the criterion of Prop 6.10 -- residuosity
of t^2 - 4 at each prime of p (Lemma 5.2) combined by the Chinese remainder theorem).

Paper: "The Root Atlas of the Modular Neighborhood", served source B1-PUB.md
(sha256 4467dd95...a1dc5), served pdf (sha256 e08954fc...e2e00f).
Locus: Prop 6.10, Verification and (6.26), lines 2161-2177 (statement 2149-2160).

Quantities (all from Prop 6.10's own text, l. 2149-2160):
  n0(p)   = min{k >= 1 : k^2 p > 4}                                 (6.22)
  tmin(p) = min{t >= 3 : t is a trace of Gamma_0(p)}                (6.23)
  criterion: the rung n is the systole of Gamma_0(p)^+  iff
             n = n0(p)  and  n0(p) sqrt p < tmin(p)                  (6.25)
The 28-member population and (u, v, t, p, n) are Theorem 3.3's (l. 787-833):
fundamental D, 5 <= D <= 204, N(eps_D) = -1; t = u^2 + 2; p = kernel(D);
n = v sqrt(D/p).

Method. "t is a trace of Gamma_0(p)" is decided, for squarefree p, prime by
prime: at an odd prime l | p, t^2 - 4 must be 0 or a quadratic residue mod l
(Lemma 5.2(a), Euler's criterion); at l = 2, t must be even (Lemma 5.2(b) and
its converse, a = 1 solving a^2 - t a + 1 = 0 mod 2 for t even); the local roots
of a^2 - t a + 1 = 0 combine by CRT into a mod p, and every claimed trace is
certified by the lift [[a, (a(t-a)-1)/p], [p, t-a]] (5.7), whose determinant,
trace and lower-left divisibility are asserted. Fricke rungs: k sqrt p is the
trace of (1/sqrt p)[[0, 1], [-p, p k]] (the element (3.20), (a,b,c,d) =
(0,1,-1,k)), asserted det 1.

The "truth" the confusion counts are taken against: N (trace n sqrt p) is the
systole of its floor iff n sqrt p is <= every hyperbolic trace of
Gamma_0(p)^+ -- computed from the list of witnessed integer traces t in
[3, ceil(n sqrt p)] and of witnessed rungs k sqrt p > 2, compared exactly
(by squares). The criterion is computed separately from its two clauses.

Internal cross-check: every residuosity decision is made twice, by Euler's
criterion and by the Jacobi symbol computed with quadratic reciprocity; the run
asserts they agree on every test.
"""
import sys, time
from decimal import Decimal, getcontext
getcontext().prec = 40
from math import isqrt
T0 = time.time()

# ---------------------------------------------------------------- arithmetic
LIM = 20000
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

# ---------------------------------------------------------------- population
print("RA-067 implementation A  (Prop 6.10 criterion: residuosity + CRT, exact integers)")
print("python", sys.version.split()[0])
print()
pop = []
for D in range(5, 205):
    if is_fund(D):
        u, v, N = fund_unit(D)
        if N == -1:
            pop.append((D, u, v))
print(f"population: fundamental D in [5, 204] with N(eps_D) = -1: {len(pop)}")
print()
print(f"{'D':>4} {'u':>6} {'v':>4} {'t':>9} {'p':>4} {'n':>3} {'n0':>3} {'tmin':>4}  "
      f"{'n sqrt p':>9}  truth  crit  rung-only  witness for tmin")
TP = FP = FN = TN = 0
pos, rung_only = [], []
info = {}
for D, u, v in pop:
    t = u * u + 2
    p = kernel(D)
    n2 = (t + 2) // p
    n = isqrt(n2)
    assert n * n * p == t + 2 == v * v * D and squarefree(p)
    m0 = n0(p)
    tm = tmin(p)
    W = witness(tm, p)
    # truth: minimum over witnessed hyperbolic traces vs n sqrt p
    bound = isqrt(n * n * p) + 1
    int_traces = [s for s in range(3, bound + 1) if is_trace(s, p)]
    for s in int_traces: witness(s, p)
    rungs = [k for k in range(1, n + 1) if k * k * p > 4]
    for k in rungs: rung_witness(k, p)
    beats_int = any(s * s < n * n * p for s in int_traces)
    beats_rung = any(k < n for k in rungs)
    truth = not beats_int and not beats_rung
    crit = (n == m0) and (m0 * m0 * p < tm * tm)
    rungtest = (n == m0)
    if truth and crit: TP += 1
    elif crit and not truth: FP += 1
    elif truth and not crit: FN += 1
    else: TN += 1
    if crit: pos.append(D)
    if rungtest and not crit: rung_only.append(D)
    info[D] = dict(p=p, n=n, n0=m0, tmin=tm, W=W)
    print(f"{D:>4} {u:>6} {v:>4} {t:>9} {p:>4} {n:>3} {m0:>3} {tm:>4}  {n * p ** 0.5:>9.4f}  "
          f"{'Y' if truth else '-':>5}  {'Y' if crit else '-':>4}  {'Y' if rungtest else '-':>9}  {W}")
print()
print(f"confusion against the witnessed-trace truth: TP {TP}  FP {FP}  FN {FN}  TN {TN};  positives {pos}")
print(f"admitted by the rung-geometry clause n = n0 alone, rejected by n0 sqrt p < tmin: {rung_only}")
for D in rung_only:
    I = info[D]
    print(f"  D = {D}: p = {I['p']}, tmin = {I['tmin']} (witness {I['W']}), "
          f"sqrt p = {I['p'] ** 0.5:.10f}, tmin < sqrt p: {lt_sqrt(I['tmin'], 1, I['p'])}")
r29 = (3 * 3 - 4) % 29
print(f"  D = 29: t = 3 gives t^2 - 4 = 5; 5^14 mod 29 = {pow(5, 14, 29)}; square roots of 5 mod 29: "
      f"{[x for x in range(29) if x * x % 29 == 5]}")
print()

# ---------------------------------------------------------------- the 25 levels
t1 = time.time()
levels = []
nsf = 0
for p in range(2, LIM + 1):
    if not squarefree(p): continue
    nsf += 1
    m0 = n0(p)
    top = isqrt(m0 * m0 * p)          # floor(n0 sqrt p); n0 sqrt p is irrational for p > 1
    if all(not is_trace(t, p) for t in range(3, top + 1)):
        levels.append(p)
print(f"levels: squarefree p, 2 <= p <= {LIM} ({nsf} of them), where n0(p) sqrt p < tmin(p): "
      f"{len(levels)}")
print(f"  {levels}")
for p in levels:
    tm = tmin(p); witness(tm, p)
print(f"  (each level's tmin certified by its CRT lift; scan {time.time() - t1:.1f} s)")
print(f"residuosity tests made: {TESTS[0]:,}; Euler's criterion and the Jacobi symbol agreed on every one")
print()

# ---------------------------------------------------------------- the printed values
L626 = [2, 3, 5, 6, 7, 10, 13, 14, 15, 17, 21, 30, 34, 38, 42, 53, 58, 65, 130, 186, 246, 370, 390, 966, 2046]
I29, I85, I173 = info.get(29), info.get(85), info.get(173)
rows = [
    ("l.2161 true positives", "4", TP == 4, TP),
    ("l.2161-62 false positives", "0", FP == 0, FP),
    ("l.2162 false negatives", "0", FN == 0, FN),
    ("l.2162 true negatives", "24", TN == 24, TN),
    ("l.2163 the positives", "{5,8,13,53}", pos == [5, 8, 13, 53], pos),
    ("l.2164-65 admitted by the rung-geometry test alone", "{29,85,173}", rung_only == [29, 85, 173], rung_only),
    ("l.2165 each rejected by the second clause", "yes", all(info[D]['tmin'] ** 2 < info[D]['n0'] ** 2 * info[D]['p'] for D in rung_only), "yes"),
    ("l.2165-66 D=29: Gamma_0(29) has a trace-3 element", "yes", I29 and is_trace(3, 29) and I29['tmin'] == 3, f"tmin(29) = {I29['tmin']}, witness {witness(3, 29)}"),
    ("l.2166 D=29: because 5 is a QR mod 29", "yes", pow(5, 14, 29) == 1, f"5^14 = {pow(5, 14, 29)} mod 29"),
    ("l.2167 sqrt 29", "5.3852", agrees(Decimal(29).sqrt(), "5.3852"), f"{29 ** 0.5:.10f} ({agrees(Decimal(29).sqrt(), '5.3852')})"),
    ("l.2167 D=85: the integer trace 5 beats sqrt 85", "yes", is_trace(5, 85) and lt_sqrt(5, 1, 85), f"tmin(85) = {I85['tmin']}, witness {witness(5, 85)}"),
    ("l.2167 sqrt 85", "9.2195", agrees(Decimal(85).sqrt(), "9.2195"), f"{85 ** 0.5:.10f} ({agrees(Decimal(85).sqrt(), '9.2195')})"),
    ("l.2168 D=173: 5 beats sqrt 173", "yes", is_trace(5, 173) and lt_sqrt(5, 1, 173), f"tmin(173) = {I173['tmin']}, witness {witness(5, 173)}"),
    ("l.2168 sqrt 173", "13.1529", agrees(Decimal(173).sqrt(), "13.1529"), f"{173 ** 0.5:.10f} ({agrees(Decimal(173).sqrt(), '13.1529')})"),
    ("l.2169-70 number of levels, 2 <= p <= 20,000", "25", len(levels) == 25, len(levels)),
    ("(6.26) the list of levels", "(6.26)", levels == L626, levels if levels != L626 else "= (6.26)"),
    ("l.2175 the largest level", "2046", max(levels) == 2046, max(levels)),
]
nr = nd = 0
for name, pr, ok, comp in rows:
    v = "REPRODUCES" if ok else f"DIFFERS (printed {pr}, computed {comp})"
    print(f"  VALUE: {name:48s} printed: {pr:12s} computed: {str(comp):40s} -> {v}")
    if ok: nr += 1
    else: nd += 1
print()
print(f"runtime: {time.time() - T0:.2f} s")
print(f"RA-067 impl-a: {len(rows)} values · {nr} reproduce · {nd} differ · 0 undetermined")
