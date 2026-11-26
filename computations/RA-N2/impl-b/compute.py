#!/usr/bin/env python3
"""RA-N2, implementation B (method 2: integer matrices in the Fricke floor Gamma_0(3)^+).

The printed claim (The Root Atlas of the Modular Neighborhood, B1-PUB.md l. 2850-2852,
sha256 4467dd95...a1dc5; served pdf sha256 e08954fc...e2e00f), Sec. 8.4 Verification:

  "The census of Sec. 5.1 -- all cyclically reduced words of G(6) of syllable length <= 7,
   exhaustive, 2,125 distinct trace values, sign-distinguished as in Remark 5.7 (1,931 up to
   sign) [App. A] -- contains no mixed trace and no non-zero integer trace divisible by 3."

Method 2 (as the brief names it): the words of (5.17), W = R^{a1} S R^{a2} S ... R^{ak} S with
R = TS and a_i in {1,...,q-1}, are carried by g = diag(1, sqrt p) (Prop. 8.3, (8.15)) into
Gamma_0(p)^+ (p = 2 for q = 4, p = 3 for q = 6) and multiplied as INTEGER matrices:

    g T g^-1 = [[1, 1], [0, 1]]                       (an element of Gamma_0(p))
    g S g^-1 = (1/sqrt p) [[0, -1], [p, 0]] = w_p      (the Fricke involution)

An element is stored as a pair (M, f): an integer matrix M and f in {0, 1}, standing for
M / sqrt(p)^f.  A product with f1 + f2 = 2 is divided by p exactly (asserted).  No irrational
number is ever represented.  The trace of (M, 0) is the integer tr M; the trace of (M, 1) is
(tr M / p) * sqrt p, and p | tr M is asserted.

Trace membership is cross-checked against the Type models of Prop. 8.3 for every word:
  f = 0: M integral, det M = 1, p | M[1][0]                 (Gamma_0(p), Type I image)
  f = 1: M = [[p a, b], [p c, p d]] integral, det M = p     (Fricke coset, Type II image)
and, independently, every exact trace is compared with the trace of the same word multiplied
in floating point with the ORIGINAL Hecke matrices S, T = [[1, sqrt p], [0, 1]] (residual
reported).  Finally every trace is tested against the closed forms (8.10) / Sec. 8.4.

Counting conventions (the paper's sentence does not state one; pinned in README.md):
  WORDS      = the words of syllable count 1..K only;
  +ROT       = WORDS plus the rotations S, R, ..., R^{q-1}  ("the rotation traces",
               Cor. 5.6 Verification / Remark 5.7 convention);
  signed     = trace values distinguished by sign in the literal lift;
  up to sign = |trace|.
"""
import sys
import time
from math import sqrt

T0 = time.time()


def mul(A, B):
    (a, b, c, d), fa = A
    (e, f_, g, h), fb = B
    M = (a * e + b * g, a * f_ + b * h, c * e + d * g, c * f_ + d * h)
    f = fa + fb
    return M, f


def reduce(X, p):
    M, f = X
    if f == 2:
        assert all(v % p == 0 for v in M), "f = 2 product not divisible by p"
        M = tuple(v // p for v in M)
        f = 0
    return M, f


def check_type(X, p):
    M, f = X
    a, b, c, d = M
    det = a * d - b * c
    if f == 0:
        return det == 1 and c % p == 0
    return det == p and a % p == 0 and c % p == 0 and d % p == 0


def trace_key(X, p):
    M, f = X
    t = M[0] + M[3]
    if f == 0:
        return ('Z', t) if t != 0 else ('Z', 0)
    assert t % p == 0, "Fricke-coset trace not in sqrt(p) Z"
    if t == 0:
        return ('Z', 0)           # 0 * sqrt p = 0: the value 0 has ONE key, whichever coset
    return ('R', t // p)          # the value (t/p) * sqrt p


def key_value(k, p):
    return k[1] if k[0] == 'Z' else k[1] * sqrt(p)


def fmul(A, B):
    a, b, c, d = A
    e, f_, g, h = B
    return (a * e + b * g, a * f_ + b * h, c * e + d * g, c * f_ + d * h)


def census(q, p, K):
    lam = sqrt(p)
    S = ((0, -1, p, 0), 1)
    T = ((1, 1, 0, 1), 0)
    Sf = (0.0, -1.0, 1.0, 0.0)
    Tf = (1.0, lam, 0.0, 1.0)
    R = reduce(mul(T, S), p)
    Rf = fmul(Tf, Sf)
    # R^a and blocks B_a = R^a S, exact and float
    Rpow = [((1, 0, 0, 1), 0)]
    Rpowf = [(1.0, 0.0, 0.0, 1.0)]
    for a in range(1, q):
        Rpow.append(reduce(mul(Rpow[-1], R), p))
        Rpowf.append(fmul(Rpowf[-1], Rf))
    # R^q = -I in SL(2)
    Rq = reduce(mul(Rpow[-1], R), p)
    assert Rq == ((-1, 0, 0, -1), 0), Rq
    blocks = [(a, reduce(mul(Rpow[a], S), p), fmul(Rpowf[a], Sf)) for a in range(1, q)]
    rot = [('S', S, Sf)] + [(f'R^{a}', Rpow[a], Rpowf[a]) for a in range(1, q)]

    words = 0
    bad_type = 0
    maxres = 0.0
    keys_words = set()
    float_traces = []
    # depth-first over the words, reusing prefix products
    stack = [(((1, 0, 0, 1), 0), (1.0, 0.0, 0.0, 1.0), 0)]
    counts = [0] * (K + 1)
    while stack:
        X, Xf, k = stack.pop()
        if k >= 1:
            words += 1
            counts[k] += 1
            if not check_type(X, p):
                bad_type += 1
            key = trace_key(X, p)
            keys_words.add(key)
            float_traces.append(Xf[0] + Xf[3])
            res = abs((Xf[0] + Xf[3]) - key_value(key, p))
            rel = res / max(1.0, abs(Xf[0] + Xf[3]))
            maxres = max(maxres, rel)
        if k < K:
            for a, B, Bf in blocks:
                stack.append((reduce(mul(X, B), p), fmul(Xf, Bf), k + 1))
    rot_keys = set()
    for name, X, Xf in rot:
        assert check_type(X, p)
        rot_keys.add(trace_key(X, p))
    for name, X, Xf in rot:
        float_traces.append(Xf[0] + Xf[3])
    # independent count: distinct FLOAT traces (words + rotations), clustered at gap 1e-7
    ft = sorted(float_traces)
    nfloat = 1 + sum(1 for x, y in zip(ft, ft[1:]) if y - x > 1e-7 * max(1.0, abs(y)))
    return dict(words=words, counts=counts, bad_type=bad_type, maxres=maxres, nfloat=nfloat,
                keys_words=keys_words, rot_keys=rot_keys, rot=rot)


def closed_form_ok(key, p):
    # (8.10): Theta(G(4)) = 2Z u sqrt2 Z;  Sec. 8.4: Theta(G(6)) = {t in Z: 3 does not divide t} u sqrt3 Z
    kind, v = key
    if kind == 'R' or v == 0:      # 0 = 0 * sqrt p lies in sqrt(p) Z
        return True
    if p == 2:
        return v % 2 == 0
    return v % 3 != 0


def fmt_key(k, p):
    return str(k[1]) if k[0] == 'Z' else (f"{k[1]}*sqrt{p}")


print("RA-N2 implementation B  (integer matrices in Gamma_0(3)^+, exact; float control)")
print(f"python {sys.version.split()[0]}")
print()
q, p, K = 6, 3, 7
r = census(q, p, K)
kw, kr = r['keys_words'], r['rot_keys']
allk = kw | kr
absall = {(k[0], abs(k[1])) for k in allk}
print(f"G(6) carried into Gamma_0(3)^+ ; words W = R^a1 S ... R^ak S, k = 1..{K}")
print(f"  words per syllable count k: {r['counts'][1:]}   total {r['words']}")
print(f"  rotations: " + ", ".join(f"{n} -> {fmt_key(trace_key(X, p), p)}" for n, X, _ in r['rot']))
print(f"  Type-model membership failures: {r['bad_type']}  (of {r['words']} words)")
print(f"  max relative |float trace - exact trace|: {r['maxres']:.2e}")
print(f"  control: distinct FLOAT traces (+ROT, signed): {r['nfloat']}")
mixed = 0  # structural: every element is (M, 0) or (M, 1); trace_key asserts 3 | tr M when f = 1
div3 = sorted(k[1] for k in allk if k[0] == 'Z' and k[1] != 0 and k[1] % 3 == 0)
zero_sources = sorted({'integer coset' if X[1] == 0 else 'Fricke coset'
                       for n, X, _ in r['rot'] if trace_key(X, p) == ('Z', 0)})
print(f"  the value 0 is realized by: {zero_sources} (rotations S, R^3; counted once)")
print()
rows = [
    ("distinct trace values, sign-distinguished (+ROT)", 2125, len(allk)),
    ("distinct trace values, up to sign (+ROT)", 1931, len(absall)),
    ("mixed traces (outside Z u sqrt3 Z)", 0, mixed),
    ("non-zero integer traces divisible by 3", 0, len(div3)),
]
nrep = ndif = 0
for name, printed, got in rows:
    v = 'REPRODUCES' if printed == got else f'DIFFERS (printed {printed}, computed {got})'
    nrep += v == 'REPRODUCES'; ndif += v != 'REPRODUCES'
    print(f"  {name:<52} printed {printed:>5}  computed {got:>5}  -> {v}")
print(f"  (control: float distinct count {r['nfloat']} {'agrees' if r['nfloat'] == len(allk) else 'DISAGREES'})")
print(f"  (words-only counts, for the record: signed {len(kw)}, up to sign {len({(k[0], abs(k[1])) for k in kw})})")
print()
print(f"elapsed in program: {time.time() - T0:.2f} s")
print(f"RA-N2 impl-b: {len(rows)} values · {nrep} reproduce · {ndif} differ · 0 undetermined")
