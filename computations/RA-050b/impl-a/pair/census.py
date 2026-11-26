"""census.py — impl-a: C1 (a)-(f) and C2 (a)-(c) of DEFINITIONS.md §4 over all cyclic words,
syllable count k = 1..KMAX (default 12), at q = 5.

Engine: level-by-level exact products. Level k (4^k sequences, index = base-4 number with a_1 most
significant, digit = a-1) is formed from level k-1 by one 2x2 Z[phi] product per node with the literal
syllable matrix M_a = R^a S. Integer pairs held in numpy int64 with an asserted guard |entry| < 2^29
(so every intermediate of a ring product or determinant stays < 2^62: exact). numpy elementwise only,
one process, one core. Independent pure-Python big-int DFS recomputes every trace for k <= 9 and is
compared element-for-element (control X).
Asserted on every product: det = (1,0) (C-i).
Floats: only to print decimals and to pre-screen candidates for an exact comparison (zphi.cmp5).

Command line that produced the pinned outputs:
  /opt/homebrew/bin/python3 -I -B census.py <outdir> 12
Outputs (in <outdir>): c1_a_counts.json c1_b_integer_traces.json c1_c_noninteger_counts.json
  c1_d_ladder.json c1_e_small_depth.json c1_f_near_misses.json c2_a_orders.json
  c2_b_trace_function.json c2_c_counts.json census_controls.json
  c1_a_digests.json observations.json
"""
import sys, os, json, time, hashlib
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from zphi import *

T0 = time.time()
outdir = sys.argv[1]
KMAX = int(sys.argv[2]) if len(sys.argv) > 2 else 12
os.makedirs(outdir, exist_ok=True)
def log(*a): print("[%7.1fs]" % (time.time() - T0), *a, file=sys.stderr, flush=True)

GUARD = 1 << 29
KEYB = 1 << 32
HALF = 1 << 31
PHI_F = 1.6180339887498949
ROT_TRACES = [(0, 0), (0, 1), (-1, 1), (1, -1), (0, -1)]   # 0, phi, phi^-1, -phi^-1, -phi

def enc(x, y):           # exact, |y| < 2^31
    return x * KEYB + y
def dec(key):
    key = np.asarray(key, dtype=np.int64)
    y = ((key + HALF) % KEYB) - HALF
    x = (key - y) // KEYB
    return x, y
def enc1(t): return t[0] * KEYB + t[1]
def dec1(k):
    y = ((k + HALF) % KEYB) - HALF
    return ((k - y) // KEYB, y)

# ---------------------------------------------------------------- syllables (exact, from zphi)
MS = syllables(5)
for a in MS: assert det(MS[a], 5) == ONE

def rmul_scalar(x, y, u, v):
    """(x + y phi)(u + v phi) with arrays x,y and python ints u,v."""
    return x * u + y * v, x * v + y * u + y * v

def level_times(P, a):
    """P: (n,8) int64 [ax,ay,bx,by,cx,cy,dx,dy]; returns P @ M_a."""
    (e, f), (g, h) = MS[a]
    ax, ay, bx, by, cx, cy, dx, dy = (P[:, i] for i in range(8))
    out = np.empty_like(P)
    def ent(x1, y1, s1, x2, y2, s2):
        p1 = rmul_scalar(x1, y1, *s1); p2 = rmul_scalar(x2, y2, *s2)
        return p1[0] + p2[0], p1[1] + p2[1]
    out[:, 0], out[:, 1] = ent(ax, ay, e, bx, by, g)
    out[:, 2], out[:, 3] = ent(ax, ay, f, bx, by, h)
    out[:, 4], out[:, 5] = ent(cx, cy, e, dx, dy, g)
    out[:, 6], out[:, 7] = ent(cx, cy, f, dx, dy, h)
    return out

def check_det_guard(P):
    assert np.abs(P).max() < GUARD, "overflow guard"
    ax, ay, bx, by, cx, cy, dx, dy = (P[:, i] for i in range(8))
    adx = ax * dx + ay * dy; ady = ax * dy + ay * dx + ay * dy
    bcx = bx * cx + by * cy; bcy = bx * cy + by * cx + by * cy
    assert np.all(adx - bcx == 1) and np.all(ady - bcy == 0), "C-i FAIL: det != 1"
    return P.shape[0]

# ---------------------------------------------------------------- PSL(2,F4) by direct multiplication
# F4 element code c = (x mod 2) + 2*(y mod 2), basis {1, w}, w^2 = w + 1 (w = phi mod 2)
def f4mul(p, r):
    x, y = p & 1, p >> 1; u, v = r & 1, r >> 1
    X = (x * u + y * v) & 1; Y = (x * v + y * u + y * v) & 1
    return X + 2 * Y
def f4add(p, r): return p ^ r
def m4mul(A, B):
    return (f4add(f4mul(A[0], B[0]), f4mul(A[1], B[2])), f4add(f4mul(A[0], B[1]), f4mul(A[1], B[3])),
            f4add(f4mul(A[2], B[0]), f4mul(A[3], B[2])), f4add(f4mul(A[2], B[1]), f4mul(A[3], B[3])))
ID4 = (1, 0, 0, 1)
ORDER4 = np.zeros(256, dtype=np.int64)    # code = a + 4b + 16c + 64d ; 0 = not in SL
nsl = 0
for code in range(256):
    A = (code & 3, (code >> 2) & 3, (code >> 4) & 3, (code >> 6) & 3)
    dt = f4add(f4mul(A[0], A[3]), f4mul(A[1], A[2]))
    if dt != 1: continue
    nsl += 1
    P, n = A, 1
    while P != ID4:
        P = m4mul(P, A); n += 1
    ORDER4[code] = n
assert nsl == 60
def order_mod2(P):
    code = np.zeros(P.shape[0], dtype=np.int64)
    for i in range(4):
        c = (P[:, 2 * i] & 1) + 2 * (P[:, 2 * i + 1] & 1)
        code |= c << (2 * i)
    o = ORDER4[code]
    assert np.all(o > 0)
    return o

# ---------------------------------------------------------------- canonical rotations
def canon_idx(k):
    idx = np.arange(4 ** k, dtype=np.int64)
    best = idx.copy()
    for r in range(1, k):
        hi = 4 ** (k - r)
        rot = (idx % hi) * (4 ** r) + idx // hi
        np.minimum(best, rot, out=best)
    return idx, best

def word_of(idx, k):
    w = []
    for _ in range(k):
        w.append(int(idx % 4) + 1); idx //= 4
    return w[::-1]

def necklaces(k, n=4):
    from math import gcd
    def phi_e(d): return sum(1 for i in range(1, d + 1) if gcd(i, d) == 1)
    return sum(phi_e(d) * n ** (k // d) for d in range(1, k + 1) if k % d == 0) // k

# ---------------------------------------------------------------- pure-Python reference (control X)
def ref_traces(K):
    out = {}
    lvl = [I2()]
    for k in range(1, K + 1):
        nl = []
        for P in lvl:
            for a in (1, 2, 3, 4):
                nl.append(matmul(P, MS[a], 5))
        lvl = nl
        out[k] = [tr(A) for A in lvl]
    return out

# ---------------------------------------------------------------- main enumeration
per_k = {}           # k -> dict of stuff
lvl_keys = {}        # k -> (sorted unique keys, first index)
cum_keys = np.zeros(0, dtype=np.int64)
cum_int_first = {}   # integer value -> (k, word)
orders_seq = {}; orders_cls = {}
c2b_viol_y = 0; c2b_viol_rot = 0
pass_keys_k = {}; fail_keys_k = {}
ladder = {}
ndet = 0
between = 0
seqs_total = 0
xcheck = {}
digest_k = {}
obs_sign_viol = 0; obs_dih_viol = 0
REFK = min(9, KMAX)
log("reference DFS to k=%d" % REFK)
REF = ref_traces(REFK)
log("reference done")

P = np.array([[1, 0, 0, 0, 0, 0, 1, 0]], dtype=np.int64)
for k in range(1, KMAX + 1):
    n = 4 ** k
    tx = np.empty(n, dtype=np.int64); ty = np.empty(n, dtype=np.int64); od = np.empty(n, dtype=np.int64)
    newP = None if k == KMAX else np.empty((n, 8), dtype=np.int64)
    for a in (1, 2, 3, 4):
        C = level_times(P, a)
        ndet += check_det_guard(C)
        tx[a - 1::4] = C[:, 0] + C[:, 6]
        ty[a - 1::4] = C[:, 1] + C[:, 7]
        od[a - 1::4] = order_mod2(C)
        if newP is not None:
            newP[a - 1::4] = C
        del C
    P = newP
    seqs_total += n
    # control X
    if k <= REFK:
        rx = np.array([t[0] for t in REF[k]], dtype=np.int64); ry = np.array([t[1] for t in REF[k]], dtype=np.int64)
        xcheck[k] = bool(np.array_equal(rx, tx) and np.array_equal(ry, ty))
        assert xcheck[k], "reference mismatch at k=%d" % k
    keys = enc(tx, ty)
    uk, first = np.unique(keys, return_index=True)
    lvl_keys[k] = (uk, first)
    _dx, _dy = dec(uk)
    digest_k[k] = {"n": int(uk.size), "sha256": hashlib.sha256("".join("%d,%d\n" % (int(a_), int(b_)) for a_, b_ in zip(_dx, _dy)).encode()).hexdigest()}
    cum_keys = np.union1d(cum_keys, uk)
    # canonical rotations / classes
    idx, can = canon_idx(k)
    iscan = idx == can
    ncls = int(iscan.sum())
    assert ncls == necklaces(k)
    # trace & order are class functions: check
    assert np.array_equal(keys, keys[can]), "trace not rotation invariant"
    assert np.array_equal(od, od[can]), "order not rotation invariant"
    # C2 (a)
    vals, cnts = np.unique(od, return_counts=True)
    orders_seq[k] = {int(v): int(c) for v, c in zip(vals, cnts)}
    vals, cnts = np.unique(od[iscan], return_counts=True)
    orders_cls[k] = {int(v): int(c) for v, c in zip(vals, cnts)}
    # observations: (O1) sign of literal trace = (-1)^k ; (O2) mod-2 image dihedral: odd k -> order 2,
    # even k -> order 1 iff alternating sum a1-a2+a3-... = 0 mod 5, else 5
    tf = tx.astype(np.float64) + ty.astype(np.float64) * PHI_F        # FLOAT: sign only, |t| >= 2 asserted above
    obs_sign_viol += int(np.count_nonzero(np.sign(tf) != (-1) ** k))
    alt = np.zeros(n, dtype=np.int64); idx_all = np.arange(n, dtype=np.int64)
    for i in range(k):
        dig = (idx_all // (4 ** (k - 1 - i))) % 4 + 1
        alt += dig if i % 2 == 0 else -dig
    if k % 2 == 1:
        obs_dih_viol += int(np.count_nonzero(od != 2))
    else:
        obs_dih_viol += int(np.count_nonzero((od == 1) != (alt % 5 == 0)))
        obs_dih_viol += int(np.count_nonzero((od != 1) & (od != 5)))
    del tf, alt, idx_all
    # C2 (b): order != 5  <=>  y even ; and per trace value agreement
    passes = od != 5
    c2b_viol_y += int(np.count_nonzero(passes != (ty % 2 == 0)))
    pk = np.unique(keys[passes]); fk = np.unique(keys[~passes])
    pass_keys_k[k] = pk; fail_keys_k[k] = fk
    # C1 (b) integer traces
    ints = uk[dec(uk)[1] == 0]
    per_int = []
    for key in ints:
        j = int(first[np.searchsorted(uk, key)])
        x, _ = dec1(int(key))
        per_int.append({"value": int(x), "witness": word_of(j, k)})
        if int(x) not in cum_int_first:
            cum_int_first[int(x)] = {"value": int(x), "first_k": k, "witness": word_of(j, k)}
    # C1 (d) ladder: min hyperbolic |t| (exclude the two constant words)
    hyp = np.ones(n, dtype=bool); hyp[0] = False; hyp[n - 1] = False
    absf = np.abs(tx.astype(np.float64) + ty.astype(np.float64) * PHI_F)   # FLOAT pre-screen
    assert np.all(absf[hyp] > 2.0 - 1e-9)
    mf = absf[hyp].min()
    cand = np.nonzero(hyp & (absf <= mf + 1e-6))[0]
    best = None; bestw = []
    for j in cand:
        t = abs5((int(tx[j]), int(ty[j])))
        c = 1 if best is None else cmp5(t, best)
        if best is None or c < 0: best, bestw = t, [int(can[j])]
        elif c == 0: bestw.append(int(can[j]))
    # exact recheck that nothing below 'best' escaped the float screen: values within 1e-6 all checked;
    # any value smaller than best would have float < mf (impossible) -> exact by construction of the screen margin.
    bestw = sorted(set(bestw))
    ladder[k] = {"min_abs_trace_pair": list(best), "decimal": "%.12f" % fval(best),
                 "minimizing_classes": [word_of(j, k) for j in bestw],
                 "n_minimizing_classes": len(bestw)}
    # C-iii at this depth: exact count of 2 < |t| < 2phi (float screen with margin then exact)
    sc = np.nonzero(hyp & (absf < 2 * PHI_F + 1e-6))[0]
    for j in sc:
        t = abs5((int(tx[j]), int(ty[j])))
        if cmp5(t, (2, 0)) > 0 and cmp5(t, (0, 2)) < 0: between += 1
        assert cmp5(t, (2, 0)) > 0
    # counts
    ux, uy = dec(uk)
    neg_keys = enc(-ux, -uy)
    upto = np.union1d(uk, neg_keys)
    z = int(np.any(uk == 0))
    rk = np.array([enc1(t) for t in ROT_TRACES], dtype=np.int64)
    ukw = np.union1d(uk, rk)
    wx, wy = dec(ukw); uptow = np.union1d(ukw, enc(-wx, -wy)); zw = int(np.any(ukw == 0))
    per_k[k] = {
        "k": k, "sequences": n, "classes": ncls, "hyperbolic_classes": ncls - 2,
        "distinct_sign_distinguished_without_rot": int(uk.size),
        "distinct_up_to_sign_without_rot": int((upto.size - z) // 2 + z),
        "distinct_sign_distinguished_with_rot": int(ukw.size),
        "distinct_up_to_sign_with_rot": int((uptow.size - zw) // 2 + zw),
        "distinct_integer_values": int(ints.size),
        "distinct_noninteger_values": int(np.count_nonzero(uy != 0)),
        "distinct_mixed_values": int(np.count_nonzero((uy != 0) & (ux != 0))),
        "distinct_pure_phi_multiple_values_(x=0,y!=0)": int(np.count_nonzero((uy != 0) & (ux == 0))),
        "integer_traces": per_int,
    }
    # cumulative
    cx_, cy_ = dec(cum_keys)
    cup = np.union1d(cum_keys, enc(-cx_, -cy_)); cz = int(np.any(cum_keys == 0))
    cw = np.union1d(cum_keys, rk); wx, wy = dec(cw); cupw = np.union1d(cw, enc(-wx, -wy)); czw = int(np.any(cw == 0))
    per_k[k]["cum"] = {
        "sequences": seqs_total, "classes": sum(per_k[i]["classes"] for i in range(1, k + 1)),
        "distinct_sign_distinguished_without_rot": int(cum_keys.size),
        "distinct_up_to_sign_without_rot": int((cup.size - cz) // 2 + cz),
        "distinct_sign_distinguished_with_rot": int(cw.size),
        "distinct_up_to_sign_with_rot": int((cupw.size - czw) // 2 + czw),
        "distinct_integer_values": int(np.count_nonzero(cy_ == 0)),
        "distinct_noninteger_values": int(np.count_nonzero(cy_ != 0)),
    }
    # (noninteger values are closed under t -> -t only if realized so; count up to sign exactly:)
    nz = cum_keys[cy_ != 0]; nx, ny = dec(nz)
    per_k[k]["cum"]["distinct_noninteger_up_to_sign"] = int(np.union1d(nz, enc(-nx, -ny)).size // 2)
    per_k[k]["cum"]["integer_values"] = sorted(int(v) for v in cx_[cy_ == 0])
    log("k=%2d seq=%d classes=%d distinct=%d cum_distinct=%d" % (k, n, ncls, uk.size, cum_keys.size))
    del tx, ty, od, keys, idx, can, iscan, absf

assert c2b_viol_y == 0

# ---------------------------------------------------------------- C1 (e): all distinct traces at k<=3 with their words
small = []
for k in range(1, 4):
    lvl = [((), I2())]
    for kk in range(1, k + 1):
        lvl = [(s + (a,), matmul(A, MS[a], 5)) for s, A in lvl for a in (1, 2, 3, 4)]
    byt = {}
    for s, A in lvl:
        c = min(s[i:] + s[:i] for i in range(k))
        byt.setdefault(tr(A), set()).add(c)
    for t in sorted(byt, key=key_real):
        x, y = t
        small.append({"k": k, "trace": [x, y], "decimal": "%.10f" % fval(t),
                      "kind": "integer" if y == 0 else ("mixed" if x != 0 else "pure phi-multiple"),
                      "classes": sorted(list(c) for c in byt[t])})

# ---------------------------------------------------------------- C1 (f): near misses
FIB = fib_set(10 ** 12)
def first_witness(key, upto):
    for k in range(1, upto + 1):
        uk, first = lvl_keys[k]
        i = np.searchsorted(uk, key)
        if i < uk.size and uk[i] == key:
            return k, word_of(int(first[i]), k)
    return None

def near_misses(K):
    ck = np.zeros(0, dtype=np.int64)
    for k in range(1, K + 1): ck = np.union1d(ck, lvl_keys[k][0])
    x, y = dec(ck)
    m = y != 0
    x, y, ck = x[m], y[m], ck[m]
    uy = np.unique(y)
    fr = uy.astype(np.float64) * PHI_F                  # FLOAT pre-screen of distance to Z
    df = np.abs(fr - np.round(fr))
    order = np.argsort(df, kind="stable")[:400]
    cands = [int(v) for v in uy[order]]
    dists = {}
    for yy in cands:
        _, d = nearest_int_dist((0, yy)); dists[yy] = d
    from functools import cmp_to_key
    cands.sort(key=cmp_to_key(lambda a, b: cmp_half5(dists[a], dists[b]) or (abs(a) - abs(b)) or (a - b)))
    # safety: the 400th float distance must exceed the 10th exact distance with margin
    d10 = dists[cands[min(9, len(cands) - 1)]]
    assert df[order[-1]] > (d10[0] + d10[1] * 5 ** 0.5) / 2 + 1e-9 or len(uy) <= 400
    top_y = cands[:10]
    def row(t, key):
        n_, d = nearest_int_dist(t)
        w = first_witness(key, K)
        return {"trace": list(t), "decimal": "%.12f" % fval(t), "nearest_integer": n_,
                "dist_exact_(A+B*sqrt5)/2": list(d), "dist_decimal": "%.6e" % ((d[0] + d[1] * 5 ** 0.5) / 2),
                "y": t[1], "|y|_is_Fibonacci": abs(t[1]) in FIB, "first_k": w[0], "witness": w[1]}
    # ten nearest trace VALUES: rank by exact distance, then by exact |t|, then pair
    vals = []
    for yy in cands[:40]:
        sel = np.nonzero(y == yy)[0]
        for i in sel: vals.append((int(x[i]), int(y[i])))
    def cmpv(s, t):
        c = cmp_half5(nearest_int_dist(s)[1], nearest_int_dist(t)[1])
        if c: return c
        c = cmp5(abs5(s), abs5(t))
        if c: return c
        return (s > t) - (s < t)
    vals.sort(key=cmp_to_key(cmpv))
    ten_vals = [row(t, enc1(t)) for t in vals[:10]]
    ten_y = []
    for yy in top_y:
        _, d = nearest_int_dist((0, yy))
        cnt = int(np.count_nonzero(y == yy))
        ten_y.append({"y": yy, "|y|_is_Fibonacci": abs(yy) in FIB, "dist_exact_(A+B*sqrt5)/2": list(d),
                      "dist_decimal": "%.6e" % ((d[0] + d[1] * 5 ** 0.5) / 2),
                      "n_trace_values_with_this_y": cnt})
    return {"population": "distinct non-integer trace values, cumulative k<=%d, sign-distinguished, without rotation traces" % K,
            "n_values": int(ck.size), "n_distinct_y": int(uy.size),
            "nearest": ten_vals[0], "ten_nearest_values": ten_vals, "ten_nearest_distinct_y": ten_y,
            "all_ten_nearest_y_Fibonacci": all(r["|y|_is_Fibonacci"] for r in ten_y)}

nm = {}
for K in (8, 10, 12):
    if K <= KMAX: nm["k<=%d" % K] = near_misses(K)
log("near misses done")

# ---------------------------------------------------------------- C2 (c)
def c2c(ks):
    pk = np.zeros(0, dtype=np.int64); fk = np.zeros(0, dtype=np.int64)
    for k in ks:
        pk = np.union1d(pk, pass_keys_k[k]); fk = np.union1d(fk, fail_keys_k[k])
    allk = np.union1d(pk, fk)
    ni = lambda arr: int(np.count_nonzero(dec(arr)[1] != 0))
    some = pk; allpass = np.setdiff1d(pk, fk)
    mixed = np.intersect1d(pk, fk)
    return {"distinct_noninteger_values": ni(allk),
            "noninteger_values_from_at_least_one_passing_class": ni(some),
            "noninteger_values_from_classes_all_passing": ni(allpass),
            "values_with_both_passing_and_failing_classes": int(mixed.size),
            "noninteger_values_failing": ni(np.setdiff1d(fk, pk))}

c2 = {"k=%d" % KMAX: c2c([KMAX]), "cum k<=%d" % KMAX: c2c(range(1, KMAX + 1))}

# ---------------------------------------------------------------- write
def W(name, obj):
    with open(os.path.join(outdir, name), "w") as f:
        json.dump(obj, f, indent=1, sort_keys=True); f.write("\n")

W("c1_a_counts.json", {
    "definition": "per syllable count k and cumulatively: sequences (4^k), classes up to rotation (necklaces), distinct literal-trace values in Z[phi] (sign-distinguished and up to sign), without and with the rotation traces {0,+-phi,+-phi^-1}",
    "per_k": [{kk: v for kk, v in per_k[k].items() if kk not in ("integer_traces", "cum")} for k in sorted(per_k)],
    "cumulative": [dict({"k<=": k}, **{kk: v for kk, v in per_k[k]["cum"].items() if kk != "integer_values"}) for k in sorted(per_k)]})
W("c1_b_integer_traces.json", {
    "definition": "integer traces (y=0) realized by syllable words, per k and cumulatively, with one witness word (smallest sequence = canonical rotation at the first k)",
    "per_k": [{"k": k, "integer_traces": per_k[k]["integer_traces"]} for k in sorted(per_k)],
    "cumulative": [{"k<=": k, "integer_values": per_k[k]["cum"]["integer_values"]} for k in sorted(per_k)],
    "first_witness": [cum_int_first[v] for v in sorted(cum_int_first)]})
W("c1_c_noninteger_counts.json", {
    "definition": "number of distinct non-integer (y != 0) trace values, per k and cumulatively (sign-distinguished; cumulative also up to sign); without rotation traces (with: add 4 values, sign-distinguished, 2 up to sign)",
    "per_k": [{"k": k, "distinct_noninteger_values": per_k[k]["distinct_noninteger_values"],
               "distinct_mixed_values": per_k[k]["distinct_mixed_values"],
               "distinct_pure_phi_multiple_values": per_k[k]["distinct_pure_phi_multiple_values_(x=0,y!=0)"]} for k in sorted(per_k)],
    "cumulative": [{"k<=": k, "distinct_noninteger_values": per_k[k]["cum"]["distinct_noninteger_values"],
                    "distinct_noninteger_up_to_sign": per_k[k]["cum"]["distinct_noninteger_up_to_sign"]} for k in sorted(per_k)]})
W("c1_d_ladder.json", {
    "definition": "minimal |trace| over hyperbolic classes (the two constant words excluded) at each syllable count k, exact, with all minimizing classes (canonical rotations)",
    "ladder": [dict({"k": k}, **ladder[k]) for k in sorted(ladder)]})
W("c1_e_small_depth.json", {"definition": "all distinct traces at k<=3 with every class realizing them (canonical rotations), sorted by real value",
                            "rows": small})
W("c1_f_near_misses.json", {"definition": "non-integer traces nearest to an integer (distance = dist(y*phi, Z), exact in Q(sqrt5)); ties among values ranked by exact |t| then pair",
                            "results": nm})
W("c2_a_orders.json", {"definition": "order of the image of W in PSL(2,F4)=SL(2,F4) (reduction mod 2, order by repeated multiplication), histogram per k over sequences and over classes",
                       "per_k_sequences": [{"k": k, "order_counts": {str(o): c for o, c in sorted(orders_seq[k].items())}} for k in sorted(orders_seq)],
                       "per_k_classes": [{"k": k, "order_counts": {str(o): c for o, c in sorted(orders_cls[k].items())}} for k in sorted(orders_cls)]})
W("c2_b_trace_function.json", {
    "definition": "is 'image order != 5' a function of the trace? tested: (order != 5) == (y even) on every sequence k<=%d" % KMAX,
    "sequences_tested": seqs_total, "violations_of_(order!=5 <=> y even)": c2b_viol_y,
    "trace_values_with_both_passing_and_failing_words": {k: c2c([k])["values_with_both_passing_and_failing_classes"] for k in [KMAX]},
    "statement": "image order != 5  <=>  tr W mod 2 in F2  <=>  y = 0 mod 2",
    "PASS": c2b_viol_y == 0})
W("c2_c_counts.json", {"definition": "distinct non-integer trace values arising from >=1 class passing (11.4) [order != 5], and from classes that all pass", "counts": c2})
W("census_controls.json", {
    "C-i": {"determinants_checked": ndet, "all_equal_(1,0)": True, "PASS": True},
    "C-ii_depth": KMAX, "C-ii": {"ladder_k1": ladder[1], "all_k>=2_strictly_above_2phi": all(cmp5(tuple(ladder[k]["min_abs_trace_pair"]), (0, 2)) > 0 for k in ladder if k >= 2),
                                 "PASS": ladder[1]["min_abs_trace_pair"] == [0, 2] and ladder[1]["minimizing_classes"] == [[2], [3]] and all(cmp5(tuple(ladder[k]["min_abs_trace_pair"]), (0, 2)) > 0 for k in ladder if k >= 2)},
    "C-iii": {"count_2<|t|<2phi_over_all_sequences": between,
              "sqrt5_present": bool(np.any(cum_keys == enc1((-1, 2)))) or bool(np.any(cum_keys == enc1((1, -2)))),
              "3_present": bool(np.any(cum_keys == enc1((3, 0)))) or bool(np.any(cum_keys == enc1((-3, 0)))),
              "PASS": between == 0 and not np.any(np.isin(cum_keys, [enc1((-1, 2)), enc1((1, -2)), enc1((3, 0)), enc1((-3, 0))]))},
    "X_reference_crosscheck": {"k_range": "1..%d" % REFK, "elementwise_equal_traces": xcheck, "PASS": all(xcheck.values())},
    "classes_equal_necklace_formula": True,
    "trace_and_order_rotation_invariant": True})
W("c1_a_digests.json", {"definition": "per k: sha256 of the sorted list of distinct trace pairs, one 'x,y' line each (sign-distinguished, without rotation traces); compared against crosscheck.py",
    "per_k": {str(k): digest_k[k] for k in sorted(digest_k)}})
W("observations.json", {
    "O1_sign": {"statement": "the literal trace of a k-syllable word has sign (-1)^k (each -M_a = -R^a S has nonnegative real entries and diagonal >= 1, so tr prod(-M_a) > 0)",
                "sequences_tested": seqs_total, "violations": obs_sign_viol,
                "consequence": "per k, sign-distinguished count = up-to-sign count; cumulatively t and -t are both realized iff |t| is realized at both parities of k"},
    "O2_mod2_image_dihedral": {"statement": "mod 2, S R S^-1 = R^-1 (S R S^-1 = [[0,-1],[1,phi]] vs R^-1 = [[0,1],[-1,phi]], equal mod 2), so the image of G(5) in PSL(2,F4) is dihedral of order 10; a k-syllable word maps to a reflection (order 2) for odd k, and for even k to R^(a1-a2+a3-...-ak), order 1 iff the alternating sum = 0 mod 5, else 5",
                               "sequences_tested": seqs_total, "violations": obs_dih_viol,
                               "consequence": "(11.4) at p=2: passes for every odd-k word; for even k passes iff a1-a2+...-ak = 0 mod 5; order 3 never occurs"}})
log("done")
