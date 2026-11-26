#!/usr/bin/env python3
"""RA-044, implementation A (method 1: words over Z[sqrt 2], Z[sqrt 3]).

Paper: "The Root Atlas of the Modular Neighborhood", served source B1-PUB.md
(sha256 4467dd95...a1dc5), served pdf (sha256 e08954fc...e2e00f).
Locus: Section 5.1, Verification, lines 1431-1434:

  "Every trace of G(4) was found to be an integer or an integer multiple of sqrt2
   over all cyclically reduced words of syllable length <= 8 -- exhaustive at that
   depth, 335 distinct traces -- and likewise for G(6) with sqrt3 at syllable
   length <= 7, 2,125 distinct traces [App. A]."

Method. G(q) = <S> * <R>, R = TS of order q, lambda_q = sqrt m (q = 4: m = 2;
q = 6: m = 3). Every cyclically reduced word of syllable length k is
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

print("RA-044 implementation A  (exact arithmetic in Z[sqrt m], integer pairs)")
print("python", sys.version.split()[0])
print()
n_values = 0; n_rep = 0; n_diff = 0; n_und = 0
results = []
for (label, q, m, K, printed) in (("G(4)", 4, 2, 8, 335), ("G(6)", 6, 3, 7, 2125)):
    c = census(q, m, K)
    ts = c["traces"]
    print(f"{label}: q = {q}, lambda = sqrt {m}, syllable length k = 1..{K}")
    print(f"  words per k: {[c['by_k'][k] for k in range(1, K+1)]}  total {c['nwords']}"
          f"  (expected sum (q-1)^k = {sum((q-1)**k for k in range(1, K+1))})")
    print(f"  every word has determinant exactly 1: {c['dets_ok']}")
    print(f"  cross-check (float products vs exact trace): max relative deviation {c['maxdev']:.2e}")
    assert c['dets_ok'] and c['maxdev'] < 1e-9
    rot_new = sorted(c["rot"] - ts)
    with_rot = ts | c["rot"]
    with_id = with_rot | {(2, 0)}
    print(f"  distinct signed traces, words only            : {len(ts)}")
    print(f"  rotation-class traces R^a (a = 1..{q-1}) as (x, y): {sorted(c['rot'])};"
          f" not already among the words: {rot_new}")
    print(f"  distinct signed traces, words + rotation classes: {len(with_rot)}   <- the pinned convention")
    print(f"  ... + the identity class (trace 2)              : {len(with_id)}")
    print(f"  distinct up to sign, words + rotation classes   : {len(upto_sign(with_rot, m))}")
    mixed_vals = sorted(t for t in with_rot if t[0] != 0 and t[1] != 0)
    print(f"  words with a mixed trace a + b sqrt{m}, ab != 0 : {c['mixed']};  mixed values: {mixed_vals}")
    print(f"  integer traces present (|t| <= 30): "
          f"{sorted(set(abs(t[0]) for t in with_rot if t[1] == 0 and abs(t[0]) <= 30))}")
    print(f"  sqrt{m}-multiples present (|k| <= 30): "
          f"{sorted(set(abs(t[1]) for t in with_rot if t[0] == 0 and abs(t[1]) <= 30))}")
    ok1 = (c["mixed"] == 0 and not mixed_vals)
    v1 = "REPRODUCES" if ok1 else f"DIFFERS (printed: none mixed, computed {c['mixed']} mixed)"
    ok2 = (len(with_rot) == printed)
    v2 = "REPRODUCES" if ok2 else f"DIFFERS (printed {printed}, computed {len(with_rot)})"
    print(f"  VALUE: every trace in Z u sqrt{m}.Z (syllable <= {K})  printed: yes   computed: "
          f"{'yes' if ok1 else 'no'}   -> {v1}")
    print(f"  VALUE: distinct traces  printed: {printed:,}   computed: {len(with_rot):,} "
          f"(words only {len(ts):,})   -> {v2}")
    print()
    for ok in (ok1, ok2):
        n_values += 1
        if ok: n_rep += 1
        else: n_diff += 1

print(f"runtime: {time.time() - T0:.2f} s")
print(f"RA-044 impl-a: {n_values} values · {n_rep} reproduce · {n_diff} differ · {n_und} undetermined")
