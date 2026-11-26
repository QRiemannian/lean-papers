"""survivors.py — impl-a: C3 (a)-(d) of DEFINITIONS.md §4: the inert-prime congruence conditions at
p = 2, 3, 7, 13 (and 17) over ALL sequences of syllable count k <= 8 at q = 5 (4^k at each k).

Condition at p (derived in RESULTS.md): Z[phi]/(p) = F_{p^2} with basis {1, phi-bar};
  tr W in Z  ==>  tr W mod p in F_p  <=>  y = 0 (mod p).
Order-stratum form (odd p), verified here directly on every word by exponentiation of the reduced
matrix in SL(2, F_{p^2}):  y = 0 mod p  <=>  A^((p-1)/2) = +-I or A^((p+1)/2) = +-I or A^p = +-I
(i.e. the image in PSL(2,F_{p^2}) has order dividing (p-1)/2, (p+1)/2, or p).
At p = 2: image order (by repeated multiplication) != 5  <=>  y even.
Also: trace invariance under reversal / flip / inversion of the sequence (k <= 8).
Also: the image group of G(5) mod p (closure of S, R mod p) for p = 2, 3, 7, 13 by breadth-first search.
Pure-Python big-int enumeration (independent of census.py's numpy engine). det asserted on every product.

Command line that produced the pinned output:
  /opt/homebrew/bin/python3 -I -B survivors.py <outdir>      -> <outdir>/c3_survivors.json
"""
import sys, os, json, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from zphi import *

T0 = time.time()
outdir = sys.argv[1]; os.makedirs(outdir, exist_ok=True)
KMAX = 8
PRIMES = [2, 3, 7, 13, 17]
MS = syllables(5)

def canon(seq): return min(seq[i:] + seq[:i] for i in range(len(seq)))

def factor(n):
    n = abs(n); f = []; d = 2
    while d * d <= n:
        while n % d == 0: f.append(d); n //= d
        d += 1
    if n > 1: f.append(n)
    return f

# ---------------------------------------------------------------- F_{p^2} matrices
def fmul(a, b, p):
    x, y = a; u, v = b
    return ((x * u + y * v) % p, (x * v + y * u + y * v) % p)
def fadd(a, b, p): return ((a[0] + b[0]) % p, (a[1] + b[1]) % p)
def mmul(A, B, p):
    return (fadd(fmul(A[0], B[0], p), fmul(A[1], B[2], p), p), fadd(fmul(A[0], B[1], p), fmul(A[1], B[3], p), p),
            fadd(fmul(A[2], B[0], p), fmul(A[3], B[2], p), p), fadd(fmul(A[2], B[1], p), fmul(A[3], B[3], p), p))
def mred(A, p):
    (a, b), (c, d) = A
    r = lambda t: (t[0] % p, t[1] % p)
    return (r(a), r(b), r(c), r(d))
def mpowp(A, n, p):
    Rm = ((1, 0), (0, 0), (0, 0), (1, 0)); B = A
    while n:
        if n & 1: Rm = mmul(Rm, B, p)
        B = mmul(B, B, p); n >>= 1
    return Rm
def is_pm_I(A, p):
    I = ((1, 0), (0, 0), (0, 0), (1, 0)); mI = (((p - 1) % p, 0), (0, 0), (0, 0), ((p - 1) % p, 0))
    return A == I or A == mI
def order_direct(A, p):
    I = ((1, 0), (0, 0), (0, 0), (1, 0)); mI = (((p - 1) % p, 0), (0, 0), (0, 0), ((p - 1) % p, 0))
    P, n = A, 1
    while P != I and P != mI:
        P = mmul(P, A, p); n += 1
    return n   # order in PSL
def stratum_ok(A, p):
    if p == 2:
        return order_direct(A, 2) != 5
    return is_pm_I(mpowp(A, (p - 1) // 2, p), p) or is_pm_I(mpowp(A, (p + 1) // 2, p), p) or is_pm_I(mpowp(A, p, p), p)

# ---------------------------------------------------------------- enumeration
rows = []   # (k, seq, trace)
lvl = [((), I2())]
for k in range(1, KMAX + 1):
    nl = []
    for s, P in lvl:
        for a in (1, 2, 3, 4):
            A = matmul(P, MS[a], 5)
            assert det(A, 5) == ONE
            nl.append((s + (a,), A))
    lvl = nl
    for s, A in lvl:
        rows.append((k, s, tr(A), A))
NSEQ = len(rows)
assert NSEQ == sum(4 ** k for k in range(1, KMAX + 1))

# stratum-form verification at every p, every sequence
strat = {}
for p in PRIMES:
    viol = 0; npass = 0
    for k, s, t, A in rows:
        cond = (t[1] % p == 0)
        if stratum_ok(mred(A, p), p) != cond: viol += 1
        npass += cond
    strat[p] = {"sequences": NSEQ, "pass_trace_in_Fp": npass, "violations_of_stratum_equivalence": viol}
    print("[%6.1fs] stratum p=%d viol=%d" % (time.time() - T0, p, viol), file=sys.stderr, flush=True)

# symmetry of the trace under reversal / flip a -> 5-a / both (inversion), all sequences k <= KMAX
trmap = {s: t for k, s, t, A in rows}
symm = {}
for name, f in [("reversal", lambda s: s[::-1]), ("flip_a->5-a", lambda s: tuple(5 - a for a in s)),
                ("reversal+flip (inverse class)", lambda s: tuple(5 - a for a in s[::-1]))]:
    eq = sum(1 for s, t in trmap.items() if trmap[f(s)] == t)
    neg_ = sum(1 for s, t in trmap.items() if trmap[f(s)] == neg(t))
    symm[name] = {"sequences": len(trmap), "trace_equal": eq, "trace_negated": neg_, "other": len(trmap) - eq - neg_}

def counts(mod):
    seqs = [(k, s, t) for k, s, t, A in rows if t[1] != 0 and t[1] % mod == 0]
    cls = sorted({(k, canon(s)) for k, s, t in seqs})
    vals = {t for k, s, t in seqs}
    return seqs, cls, vals

steps = {}
for name, primes in [("p=2", [2]), ("p=2,3", [2, 3]), ("p=2,3,7", [2, 3, 7]), ("p=2,3,7,13", [2, 3, 7, 13]), ("p=2,3,7,13,17", [2, 3, 7, 13, 17])]:
    m = 1
    for p in primes: m *= p
    seqs, cls, vals = counts(m)
    steps[name] = {"modulus_y_divisible_by": m, "noninteger_sequences": len(seqs), "noninteger_classes": len(cls),
                   "noninteger_distinct_values": len(vals)}
# per-k breakdown for p=2,3,7,13
seqs, cls, vals = counts(2 * 3 * 7 * 13)
perk = {}
for k, c in cls: perk[k] = perk.get(k, 0) + 1
tbyc = {}
for k, s, t in seqs: tbyc[(k, canon(s))] = t
surv = []
for (k, c) in cls:
    t = tbyc[(k, c)]
    surv.append({"k": k, "class": list(c), "trace": list(t), "decimal": "%.6f" % fval(t),
                 "reason_not_integer": "y = %d != 0" % t[1], "y_factorization": factor(t[1]),
                 "y_mod_546": t[1] % 546, "passes_17": t[1] % 17 == 0})
surv.sort(key=lambda r: (r["k"], r["class"]))

# ---------------------------------------------------------------- image group mod p (closure)
def closure(p, cap=3_000_000):
    S = mred(S_mat(), p); R = mred(R_mat(5), p)
    def norm(A):   # PSL: identify A and -A
        mA = tuple(((p - x) % p, (p - y) % p) for (x, y) in A)
        return min(A, mA)
    seen = {norm(((1, 0), (0, 0), (0, 0), (1, 0)))}
    frontier = list(seen)
    while frontier:
        nf = []
        for A in frontier:
            for G in (S, R):
                B = norm(mmul(A, G, p))
                if B not in seen:
                    seen.add(B); nf.append(B)
                    if len(seen) > cap: return None
        frontier = nf
    return len(seen)
img = {}
for p in (2, 3, 7, 13):
    n = closure(p)
    q2 = p * p
    psl = q2 * (q2 * q2 - 1) // (2 if p > 2 else 1)
    pslp = p * (p * p - 1) // (2 if p > 2 else 1)
    img[p] = {"image_order": n, "|PSL(2,p^2)|": psl, "|PSL(2,p)|": pslp}
    print("[%6.1fs] image p=%d size=%s" % (time.time() - T0, p, n), file=sys.stderr, flush=True)
img[17] = "NOT COMPUTED (|PSL(2,289)| = %d; closure too large for this seat's budget)" % (289 * (289 * 289 - 1) // 2)

out = {
    "definition": "C3: over all sequences k<=8 (87380), words of NON-integer trace (y != 0) passing the inert-prime conditions y = 0 mod p",
    "condition_at_p": "tr W mod p in F_p (subfield of F_{p^2} = Z[phi]/(p))  <=>  y = 0 mod p",
    "stratum_form_check": {str(p): v for p, v in strat.items()},
    "shrinking": steps,
    "survivors_p2_3_7_13": {"per_k_classes": {str(k): v for k, v in sorted(perk.items())},
                            "sequences": len(seqs), "classes": len(cls), "distinct_values": len(vals), "list": surv},
    "trace_symmetries_k<=8": symm,
    "empties_with_17_at_depth8": steps["p=2,3,7,13,17"]["noninteger_sequences"] == 0,
    "image_of_G5_mod_p": {str(p): v for p, v in img.items()},
}
with open(os.path.join(outdir, "c3_survivors.json"), "w") as f:
    json.dump(out, f, indent=1, sort_keys=True); f.write("\n")
print("[%6.1fs] done" % (time.time() - T0), file=sys.stderr)
