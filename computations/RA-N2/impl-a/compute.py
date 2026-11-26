#!/usr/bin/env python3
"""RA-N2, implementation A (method 1, as RA-044: words over Z[sqrt 3]).

Paper: "The Root Atlas of the Modular Neighborhood", served source B1-PUB.md
(sha256 4467dd95...a1dc5), served pdf (sha256 e08954fc...e2e00f).
Locus: Section 8.4, Verification of "The realized set of G(6)", lines 2850-2852:

  "The census of Section 5.1 -- all cyclically reduced words of G(6) of syllable
   length <= 7, exhaustive, 2,125 distinct trace values, sign-distinguished as in
   Remark 5.7 (1,931 up to sign) [App. A] -- contains no mixed trace and no non-zero
   integer trace divisible by 3."

Method. G(6) = <S> * <R>, R = TS of order 6, lambda_6 = sqrt 3 (m = 3). Every cyclically reduced word of syllable length k is
W = (R^{a_1} S)(R^{a_2} S)...(R^{a_k} S), a_i in {1..q-1} (5.17). All (q-1)^k
sequences are enumerated for k = 1..K by a depth-first product, in EXACT
arithmetic: a matrix entry is a pair (x, y) meaning x + y sqrt m, x, y integers.
For every word the determinant is checked to be exactly 1 and the trace pair
(x, y) is recorded; "mixed" means x != 0 and y != 0.

Counting convention (pinned, see README): the printed counts are
sign-distinguished (Section 1.5) and include the trace values of the elliptic
rotation classes R^a, 1 <= a <= q-1 (the convention stated at Cor 5.6's
Verification, l. 1623-1624, "with the five rotation traces", and referred to at
Section 8.4's Verification, l. 2850-2851, for this very G(6) census). The
program prints the words-only count, the count with the rotation classes, and
the count with the identity class as well, so the pin is visible.
"""
import sys, time
T0 = time.time()

def mul(A, B, m):
    # 2x2 matrices with entries in Z[sqrt m]; entry = (x, y)
    def rm(u, v):
        return (u[0]*v[0] + m*u[1]*v[1], u[0]*v[1] + u[1]*v[0])
    def ad(u, v):
        return (u[0]+v[0], u[1]+v[1])
    a, b, c, d = A; e, f, g, h = B
    return (ad(rm(a, e), rm(b, g)), ad(rm(a, f), rm(b, h)),
            ad(rm(c, e), rm(d, g)), ad(rm(c, f), rm(d, h)))

def det(A, m):
    a, b, c, d = A
    x = (a[0]*d[0] + m*a[1]*d[1], a[0]*d[1] + a[1]*d[0])
    y = (b[0]*c[0] + m*b[1]*c[1], b[0]*c[1] + b[1]*c[0])
    return (x[0]-y[0], x[1]-y[1])

def tr(A):
    return (A[0][0]+A[3][0], A[0][1]+A[3][1])

def sgn(t, m):
    # exact sign of x + y sqrt m
    x, y = t
    if x >= 0 and y >= 0: return 0 if (x == 0 and y == 0) else 1
    if x <= 0 and y <= 0: return -1
    return (1 if x > 0 else -1) if x*x > m*y*y else (1 if y > 0 else -1)

def census(q, m, K):
    I = ((1, 0), (0, 0), (0, 0), (1, 0))
    S = ((0, 0), (-1, 0), (1, 0), (0, 0))
    T = ((1, 0), (0, 1), (0, 0), (1, 0))   # lambda = sqrt m = (0, 1)
    R = mul(T, S, m)
    Rp = [I]
    for a in range(1, q):
        Rp.append(mul(Rp[-1], R, m))
    # R has order q in PSL: R^q = -I
    Rq = mul(Rp[q-1], R, m)
    assert Rq == ((-1, 0), (0, 0), (0, 0), (-1, 0)), "R^q != -I"
    blocks = [mul(Rp[a], S, m) for a in range(1, q)]
    words_by_k = {}
    traces = set(); mixed = 0; nwords = 0; dets_ok = True
    # internal cross-check: the same words multiplied in floating point, trace compared
    rt = m ** 0.5
    fl = lambda A: tuple(e[0] + e[1]*rt for e in A)
    def fmul(A, B):
        a, b, c, d = A; e, f, g, h = B
        return (a*e + b*g, a*f + b*h, c*e + d*g, c*f + d*h)
    fblocks = [fl(B) for B in blocks]
    maxdev = 0.0
    stack = [(I, fl(I), 0)]
    while stack:
        M, Mf, k = stack.pop()
        if k == K: continue
        for B, Bf in zip(blocks, fblocks):
            W = mul(M, B, m)
            Wf = fmul(Mf, Bf)
            tv = W[0][0] + W[3][0] + (W[0][1] + W[3][1]) * rt
            dev = abs((Wf[0] + Wf[3]) - tv) / max(1.0, abs(tv))
            if dev > maxdev: maxdev = dev
            nwords += 1
            words_by_k[k+1] = words_by_k.get(k+1, 0) + 1
            if det(W, m) != (1, 0): dets_ok = False
            t = tr(W)
            traces.add(t)
            if t[0] != 0 and t[1] != 0: mixed += 1
            stack.append((W, Wf, k+1))
    rot = set(tr(Rp[a]) for a in range(1, q))
    return dict(nwords=nwords, by_k=words_by_k, traces=traces, mixed=mixed,
                dets_ok=dets_ok, rot=rot, maxdev=maxdev)

def upto_sign(ts, m):
    out = set()
    for t in ts:
        s = sgn(t, m)
        out.add((-t[0], -t[1]) if s < 0 else t)
    return out

print("RA-N2 implementation A  (exact arithmetic in Z[sqrt 3], integer pairs)")
print("python", sys.version.split()[0])
print()
q, m, K = 6, 3, 7
c = census(q, m, K)
ts = c["traces"]
print(f"G(6): q = {q}, lambda = sqrt {m}, syllable length k = 1..{K}")
print(f"  words per k: {[c['by_k'][k] for k in range(1, K+1)]}  total {c['nwords']}"
      f"  (expected sum 5^k = {sum(5**k for k in range(1, K+1))})")
print(f"  every word has determinant exactly 1: {c['dets_ok']}")
print(f"  cross-check (float products vs exact trace): max relative deviation {c['maxdev']:.2e}")
assert c['dets_ok'] and c['maxdev'] < 1e-9
with_rot = ts | c["rot"]
print(f"  distinct signed traces, words only             : {len(ts)}")
print(f"  rotation-class traces R^a (a = 1..5) as (x, y)  : {sorted(c['rot'])}; not among the words: {sorted(c['rot'] - ts)}")
print(f"  distinct signed traces, words + rotation classes: {len(with_rot)}   <- the pinned convention")
up = upto_sign(with_rot, m)
print(f"  distinct up to sign, words + rotation classes   : {len(up)}  (words only: {len(upto_sign(ts, m))})")
mixed_vals = sorted(t for t in with_rot if t[0] != 0 and t[1] != 0)
div3 = sorted(t[0] for t in with_rot if t[1] == 0 and t[0] != 0 and t[0] % 3 == 0)
print(f"  mixed trace values a + b sqrt3 (ab != 0)        : {len(mixed_vals)} {mixed_vals[:10]}")
print(f"  non-zero integer traces divisible by 3          : {len(div3)} {div3[:10]}")
# control on the closed form (not a printed value): which integers prime to 3 and which sqrt3-multiples occur
ints = sorted(set(abs(t[0]) for t in with_rot if t[1] == 0))
mults = sorted(set(abs(t[1]) for t in with_rot if t[0] == 0))
print(f"  integer |traces| present <= 40: {[x for x in ints if x <= 40]}")
print(f"  integers prime to 3, 1..40, absent from the census: {[x for x in range(1, 41) if x % 3 and x not in ints]}")
print(f"  sqrt3-multiples |k| present <= 40: {[x for x in mults if x <= 40]}")
print()
rows = [
    ("distinct trace values, sign-distinguished", "2,125", len(with_rot) == 2125, f"{len(with_rot):,}"),
    ("distinct up to sign", "1,931", len(up) == 1931, f"{len(up):,}"),
    ("no mixed trace", "none", len(mixed_vals) == 0 and c["mixed"] == 0, f"{len(mixed_vals)} mixed values"),
    ("no non-zero integer trace divisible by 3", "none", len(div3) == 0, f"{len(div3)} such values"),
]
n_rep = n_diff = 0
for name, pr, ok, comp in rows:
    v = "REPRODUCES" if ok else f"DIFFERS (printed {pr}, computed {comp})"
    print(f"  VALUE: {name:44s} printed: {pr:6s} computed: {comp:18s} -> {v}")
    if ok: n_rep += 1
    else: n_diff += 1
print()
print(f"runtime: {time.time() - T0:.2f} s")
print(f"RA-N2 impl-a: {len(rows)} values · {n_rep} reproduce · {n_diff} differ · 0 undetermined")
