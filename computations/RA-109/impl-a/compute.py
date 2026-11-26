#!/usr/bin/env python3
"""RA-109, implementation A (method 1: word counts and fitted exponents by census).

The printed claims (The Root Atlas of the Modular Neighborhood, served edition; B1-PUB.md l. 3489-3535):
  * pure and mixed traces (l. 3497-3505): in G(4) every realized trace is a rational integer or an integer
    multiple of sqrt2, never mixed, the odd integers excluded; at G(5) mixed traces occur, 3+phi and 4+3phi
    already in Prop 7.10's census; at G(6) the mixed values are excluded, the odd-integer exclusion replaced by
    a congruence modulo 3;
  * l. 3509-3513: "A finite enumeration -- matched by population rather than by word length, at syllable depths
    11, 9, 8 for q = 4, 5, 6, giving 265,719, 349,524 and 488,280 words, and counted in the Minkowski box
    |t| <= X, |t^sigma| <= X for 25 <= X <= 800 -- gives the following";
  * Table 11.1: fitted exponent in the ring 1.014 / 1.117 / 1.023; density in the hull 0.31 / 0.0005 / 0.35;
  * l. 3524-3527: "the exponent of the non-arithmetic group is not the smallest of the three"; "G(5) occupies a
    proportion smaller by a factor of about 700".
Definitions pinned (the print gives the box and the X-range only):
  * words = all sequences (a_1..a_k), a_i in 1..q-1, k = 1..K, mapped to the literal product of M_a = R^a S,
    R = TS, T = [[1, lambda_q],[0,1]] -- (5.16)-(5.17), l. 1540-1547; K = 11, 9, 8;
  * N(X) = number of DISTINCT literal traces t of those words, sign-distinguished, rotation traces left out,
    with |t| <= X and |t^sigma| <= X -- the sign convention is Remark 5.7's (l. 1626-1627), the rotation-trace
    choice and the grid are not printed: they are taken from CC-A1 (a) (correction-wave/CC-A1-...md §2), and the
    other conventions are printed beside them so a reader sees which one the table is;
  * exponent = least-squares slope of log N(X) on log X over X = 25, 50, 100, 200, 400, 800 (floats, declared:
    the fit only);
  * density in the hull = N(X) / #(hull elements in the box, 0 counted once); hulls Z u sqrt2 Z, Z[phi],
    Z u sqrt3 Z (the table's column). The print gives no single X; it is evaluated over the printed range, and
    also at CC-A1's recovered box X = rho/8 (rho = the largest |t| or |t^sigma| over the enumerated traces).
Method 1: the census programs cw/census.py and cw/run_census.py (correction-wave code, byte-identical copies,
read whole) generate every word's trace with their numpy engine (ring Z[x]/(x^2 - s x - n)); this file
counts. Every box test is the exact sign of u + v sqrt(d) with integers u, v. Floats: the least-squares fit,
decimals, and pre-screens corrected exactly.
Internal cross-check (named): a second engine in this file -- pure-Python big-int products of the same literal
matrices, built from S and T directly (not from cw/census.py's blocks) -- must give the same trace set at every q.
"""
import sys, os, time, hashlib, math, io, contextlib
from math import isqrt

T0 = time.time()
HERE = os.path.dirname(os.path.abspath(__file__)); CW = os.path.join(HERE, "cw")
sys.path.insert(0, CW)
EXPECT = {"cw/census.py": "278a3df45cd7b2e39b8085a370db7512578c366fe75902f7544c6b3c7f8175f4",
          "cw/run_census.py": "56447f27e82b4fcd5afa0f08c5eb04e0939ef3033f70bf1584018786b8adeeea"}
def sha(p): return hashlib.sha256(open(p, "rb").read()).hexdigest()
tally = {"values": 0, "reproduce": 0, "differ": 0, "undetermined": 0}
def verdict(label, printed, computed, ok, note=""):
    tally["values"] += 1
    if ok is None: tally["undetermined"] += 1; v = "NOT DETERMINED"
    elif ok: tally["reproduce"] += 1; v = "REPRODUCES"
    else: tally["differ"] += 1; v = "DIFFERS"
    print("  %-52s printed: %-10s computed: %-40s %s%s" % (label, printed, computed, v, ("  -- " + note) if note else ""))

print("RA-109 implementation A -- method 1 (word counts and fitted exponents by census)")
print("python %s" % sys.version.split()[0])
print("\n[1] reused files, digests")
for f, h in EXPECT.items():
    g = sha(os.path.join(HERE, f)); print("  %-18s %s %s" % (f, g, "== source" if g == h else "!= source")); assert g == h
assert not os.path.exists("/private/tmp/claude-501/-Users-qriemannian-Claude-projects-Orchestrator/1cbfdf96-4d96-4fe9-8752-12649b31135b/scratchpad/root-atlas-sh")
import run_census  # noqa: E402  (its sys.path line points at a folder that does not exist; census resolves to ./cw/)
assert os.path.dirname(os.path.abspath(sys.modules["census"].__file__)) == CW

# ---------------------------------------------------------------- exact real arithmetic in Q(sqrt d)
def sgn(u, v, d):
    """exact sign of u + v*sqrt(d), integers u, v, d > 0 squarefree."""
    if u >= 0 and v >= 0: return 0 if (u == 0 and v == 0) else 1
    if u <= 0 and v <= 0: return -1
    uu, vv = u * u, d * v * v
    if u > 0: return 1 if uu > vv else (-1 if uu < vv else 0)
    return 1 if vv > uu else (-1 if vv < uu else 0)
# a ring element as (x, y): q=4 x + y sqrt2 ; q=6 x + y sqrt3 ; q=5 x + y phi, phi = (1 + sqrt5)/2.
# real(t) = (U + V sqrt d) / den with integers U, V:
def uv(t, q):
    x, y = t
    return (2 * x + y, y, 5, 2) if q == 5 else (x, y, {4: 2, 6: 3}[q], 1)
def conj(t, q):
    x, y = t
    return (x + y, -y) if q == 5 else (x, -y)
def le_box(t, q, Xu, Xv=0, Xden=1):
    """exact: |t| <= X and |t^sigma| <= X, X = (Xu + Xv sqrt d)/Xden (Xv = 0 unless X is a ring value)."""
    for s in (t, conj(t, q)):
        U, V, d, den = uv(s, q)
        # X - s >= 0 and X + s >= 0, cleared of denominators: Xu*den + Xv*den*sqrt d -/+ (U + V sqrt d)*Xden
        for sign in (1, -1):
            if sgn(Xu * den - sign * U * Xden, Xv * den - sign * V * Xden, d) < 0: return False
    return True
def fval(t, q):
    U, V, d, den = uv(t, q); return (U + V * math.sqrt(d)) / den

# ---------------------------------------------------------------- [2] the census (method 1)
CASES = [(4, 0, 2, 11, math.sqrt(2)), (5, 1, 1, 9, (1 + 5 ** 0.5) / 2), (6, 0, 3, 8, math.sqrt(3))]
PRINTED_WORDS = {4: 265719, 5: 349524, 6: 488280}
PRINTED_EXP = {4: "1.014", 5: "1.117", 6: "1.023"}
PRINTED_DEN = {4: "0.31", 5: "0.0005", 6: "0.35"}
ROT = {4: [(0, 0), (0, 1), (0, -1), (0, 0)], 5: [(0, 0), (0, 1), (-1, 1), (1, -1), (0, -1)], 6: [(0, 0), (0, 1), (0, -1), (1, 0), (-1, 0)]}
# rotation traces: tr S = 0 and tr R^a, R = TS of order q in PSL: q=4: R^a traces sqrt2, 0, -sqrt2 ; q=6: sqrt3, 1, 0, -1, -sqrt3
print("\n[2] the census: cw/run_census.run(q, s, n, K, lambda) -- its own printed lines")
census = {}
for q, s, n, K, lam in CASES:
    t = time.time()
    buf = io.StringIO()
    with contextlib.redirect_stdout(buf):
        t0, t1, signed, ukey = run_census.run(q, s, n, K, lam, label="G%d" % q)
    for line in buf.getvalue().splitlines(): print("    | " + line)
    words = len(t0)
    S = set(zip(t0.tolist(), t1.tolist()))
    census[q] = (words, S)
    print("  q=%d: %d words, %d distinct signed traces (%.1f s)" % (q, words, len(S), time.time() - t))

# ---------------------------------------------------------------- [3] internal cross-check: second engine
print("\n[3] internal cross-check: pure-Python big-int products from S and T (not from cw/census.py's blocks)")
def rmul(a, b, q):
    x, y = a; u, v = b
    if q == 5: return (x * u + y * v, x * v + y * u + y * v)
    d = {4: 2, 6: 3}[q]; return (x * u + d * y * v, x * v + y * u)
def mm(A, B, q):
    (a, b), (c, d) = A; (e, f), (g, h) = B
    ad = lambda p, r: (p[0] + r[0], p[1] + r[1])
    return ((ad(rmul(a, e, q), rmul(b, g, q)), ad(rmul(a, f, q), rmul(b, h, q))),
            (ad(rmul(c, e, q), rmul(d, g, q)), ad(rmul(c, f, q), rmul(d, h, q))))
for q, s, n, K, lam in CASES:
    t = time.time()
    Sm = (((0, 0), (-1, 0)), ((1, 0), (0, 0))); Tm = (((1, 0), (0, 1)), ((0, 0), (1, 0)))
    R = mm(Tm, Sm, q); M = []; P = Sm
    Ra = (((1, 0), (0, 0)), ((0, 0), (1, 0)))
    for a in range(1, q):
        Ra = mm(Ra, R, q); M.append(mm(Ra, Sm, q))
    lvl = [(((1, 0), (0, 0)), ((0, 0), (1, 0)))]; S2 = set(); nw = 0
    for k in range(1, K + 1):
        lvl = [mm(P_, Ma, q) for P_ in lvl for Ma in M]
        nw += len(lvl)
        for A in lvl: S2.add((A[0][0][0] + A[1][1][0], A[0][0][1] + A[1][1][1]))
    del lvl
    same = (nw == census[q][0] and S2 == census[q][1])
    print("  q=%d: %d words, %d distinct traces, sets equal to the census: %s (%.1f s)" % (q, nw, len(S2), same, time.time() - t))
    assert same

# ---------------------------------------------------------------- [4] box counts, exponents
GRID = [25, 50, 100, 200, 400, 800]
def lsq(xs, ys):
    lx = [math.log(x) for x in xs]; ly = [math.log(y) for y in ys]; m = len(xs)
    mx = sum(lx) / m; my = sum(ly) / m
    return sum((a - mx) * (b - my) for a, b in zip(lx, ly)) / sum((a - mx) ** 2 for a in lx)
def upto_sign(S, q):
    out = set()
    for t in S:
        U, V, d, _ = uv(t, q)
        out.add(t if sgn(U, V, d) >= 0 else (-t[0], -t[1]))
    return out
print("\n[4] N(X) in the box |t| <= X, |t^sigma| <= X (exact), and the least-squares exponent over X = %s" % GRID)
NX = {}; EXP = {}
for q in (4, 5, 6):
    S = census[q][1]
    variants = {"signed, rot out": S, "signed, rot in": S | set(ROT[q]), "up to sign, rot out": upto_sign(S, q)}
    for name, V in variants.items():
        Ns = [sum(1 for t in V if le_box(t, q, X)) for X in GRID]
        e = lsq(GRID, Ns)
        if name == "signed, rot out": NX[q] = Ns; EXP[q] = e
        print("  q=%d %-20s N = %-42s exponent %.4f" % (q, name, Ns, e))
    sat = [round(n_ / len(S), 4) for n_ in NX[q]]
    print("  q=%d saturation N(X)/%d (signed, rot out): %s" % (q, len(S), sat))

# ---------------------------------------------------------------- [5] hull counts and densities
def hull_count(q, Xu, Xv=0, Xden=1):
    """number of hull elements t with |t| <= X, |t^sigma| <= X, X = (Xu + Xv sqrt d)/Xden, 0 counted once. exact."""
    d = {4: 2, 5: 5, 6: 3}[q]
    Xf = (Xu + Xv * math.sqrt(d)) / Xden
    if q in (4, 6):
        a = int(Xf) + 2
        while not le_box((a, 0), q, Xu, Xv, Xden): a -= 1
        b = int(Xf / math.sqrt(d)) + 2
        while not le_box((0, b), q, Xu, Xv, Xden): b -= 1
        assert le_box((a, 0), q, Xu, Xv, Xden) and not le_box((a + 1, 0), q, Xu, Xv, Xden)
        assert le_box((0, b), q, Xu, Xv, Xden) and not le_box((0, b + 1), q, Xu, Xv, Xden)
        return (2 * a + 1) + 2 * b
    # q = 5: the whole ring Z[phi]; |t - t^sigma| = |y| sqrt5 <= 2X
    tot = 0; Y = int(2 * Xf / math.sqrt(5)) + 2
    PH = (1 + 5 ** 0.5) / 2
    for y in range(-Y, Y + 1):
        lo = math.ceil(max(-Xf - y * PH, -Xf - y + y * PH)) - 2
        hi = math.floor(min(Xf - y * PH, Xf - y + y * PH)) + 2
        while lo <= hi and not le_box((lo, y), 5, Xu, Xv, Xden): lo += 1
        while hi >= lo and not le_box((hi, y), 5, Xu, Xv, Xden): hi -= 1
        if hi >= lo:
            assert not le_box((lo - 1, y), 5, Xu, Xv, Xden) and not le_box((hi + 1, y), 5, Xu, Xv, Xden)
            tot += hi - lo + 1
    return tot
# brute-force check of hull_count at small X (cross-check of the counting routine)
for q in (4, 5, 6):
    for X in (10, 25):
        if q == 5:
            bf = sum(1 for x in range(-3 * X, 3 * X + 1) for y in range(-3 * X, 3 * X + 1) if le_box((x, y), 5, X))
        else:
            bf = len({(x, 0) for x in range(-X, X + 1) if le_box((x, 0), q, X)} | {(0, y) for y in range(-X, X + 1) if le_box((0, y), q, X)})
        assert bf == hull_count(q, X), (q, X, bf, hull_count(q, X))
print("\n[5] hull counts (exact; brute force agrees at X = 10, 25 for every q) and densities N/H")
DEN_RANGE = {}
for q in (4, 5, 6):
    H = [hull_count(q, X) for X in GRID]
    D = [NX[q][i] / H[i] for i in range(len(GRID))]
    DEN_RANGE[q] = D
    print("  q=%d over the printed range: H = %s ; density = %s" % (q, H, ["%.6f" % x for x in D]))
# CC-A1's recovered box X = rho/8
RHO = {}; DEN_RHO = {}
for q in (4, 5, 6):
    S = census[q][1]; d = {4: 2, 5: 5, 6: 3}[q]
    absvals = set()
    for t in S:
        for s_ in (t, conj(t, q)):
            U, V, _, _ = uv(s_, q)
            absvals.add(s_ if sgn(U, V, d) >= 0 else (-s_[0], -s_[1]))
    fmax = max(fval(a, q) for a in absvals)                      # float pre-screen, then exact
    cands = [a for a in absvals if fval(a, q) > fmax - 1e-3]
    best = cands[0]
    for a in cands[1:]:
        U, V, _, _ = uv(a, q); U2, V2, _, _ = uv(best, q)
        if sgn(U - U2, V - V2, d) > 0: best = a
    U2, V2, _, _ = uv(best, q)
    assert all(sgn(U2 - uv(a, q)[0], V2 - uv(a, q)[1], d) >= 0 for a in absvals)   # exact: best is the maximum
    RHO[q] = best
    U, V, _, den = uv(best, q)          # rho = (U + V sqrt d)/den ; X = rho/8 = (U + V sqrt d)/(8 den)
    Nr = sum(1 for t in S if le_box(t, q, U, V, 8 * den))
    Hr = hull_count(q, U, V, 8 * den)
    DEN_RHO[q] = (Nr, Hr, Nr / Hr, Nr / len(S), fval(best, q) / 8)
    print("  q=%d rho = (%d, %d) = %.4f ; X = rho/8 = %.2f ; N = %d ; H = %d ; density %.6f ; saturation %.3f"
          % (q, best[0], best[1], fval(best, q), fval(best, q) / 8, Nr, Hr, Nr / Hr, Nr / len(S)))

# ---------------------------------------------------------------- [6] pure / mixed
print("\n[6] pure and mixed traces in the census populations")
mixed = {}; odd4 = None; div3_6 = None
for q in (4, 5, 6):
    S = census[q][1]
    mixed[q] = [t for t in S if t[0] != 0 and t[1] != 0]
    print("  q=%d: mixed values (x != 0 and y != 0): %d" % (q, len(mixed[q])))
odd4 = sorted({t[0] for t in census[4][1] if t[1] == 0 and t[0] % 2})
div3_6 = sorted({t[0] for t in census[6][1] if t[1] == 0 and t[0] % 3 == 0})
ints6 = sorted({abs(t[0]) for t in census[6][1] if t[1] == 0})
print("  q=4: odd integer traces: %s" % odd4)
print("  q=6: integer traces divisible by 3: %s ; smallest |integer traces|: %s" % (div3_6, ints6[:12]))
m5 = set(mixed[5])
has = lambda t: t in m5 or (-t[0], -t[1]) in m5
print("  q=5: 3+phi present %s, 4+3phi present %s" % (has((3, 1)), has((4, 3))))

# ---------------------------------------------------------------- [7] verdicts
print("\n[7] the printed values beside the computed ones")
verdict("G(4): mixed traces a + b sqrt2, ab != 0 (depth 11)", "none", str(len(mixed[4])), len(mixed[4]) == 0,
        "proved by Thm 8.2; the census is a bounded control")
verdict("G(4): odd integer traces (depth 11)", "none", str(len(odd4)), len(odd4) == 0)
verdict("G(5): mixed traces occur; 3+phi and 4+3phi among them", "yes", "yes (%d mixed values)" % len(mixed[5]) if has((3, 1)) and has((4, 3)) else "no",
        has((3, 1)) and has((4, 3)) and len(mixed[5]) > 0)
verdict("G(6): mixed traces (depth 8)", "none", str(len(mixed[6])), len(mixed[6]) == 0)
verdict("G(6): integer traces obey a congruence mod 3 (3 | t never)", "yes", "yes" if not div3_6 else "no: %s" % div3_6[:5], not div3_6,
        "the congruence read as 3 does not divide t, per §8.4")
for q in (4, 5, 6):
    verdict("Table 11.1 q=%d: words" % q, "{:,}".format(PRINTED_WORDS[q]), "{:,}".format(census[q][0]), census[q][0] == PRINTED_WORDS[q])
for q in (4, 5, 6):
    e = "%.3f" % EXP[q]
    verdict("Table 11.1 q=%d: fitted exponent in the ring" % q, PRINTED_EXP[q], e, e == PRINTED_EXP[q],
            "signed, rot out, X = 25..800 doubling (pinned from CC-A1 (a))")
for q in (4, 5, 6):
    lo, hi = min(DEN_RANGE[q]), max(DEN_RANGE[q])
    Nr, Hr, dr, sr, Xr = DEN_RHO[q]
    sig = PRINTED_DEN[q]
    ndp = len(sig.split(".")[1])
    in_range = any(("%.*f" % (ndp, x)) == sig for x in DEN_RANGE[q])
    verdict("Table 11.1 q=%d: density in the hull" % q, sig, "%.4f..%.4f over 25<=X<=800" % (lo, hi), in_range,
            "CC-A1: at X = rho/8 = %.2f the density is %.6f (%d/%d), which rounds to %s" % (Xr, dr, Nr, Hr, "%.*f" % (ndp, dr)))
notmin = EXP[5] > min(EXP[4], EXP[6])
verdict("the non-arithmetic group's exponent is not the smallest", "yes", "yes" if notmin else "no", notmin)
fr = [DEN_RANGE[4][i] / DEN_RANGE[5][i] for i in range(len(GRID))]
fr6 = [DEN_RANGE[6][i] / DEN_RANGE[5][i] for i in range(len(GRID))]
fr_rho = (DEN_RHO[4][2] / DEN_RHO[5][2], DEN_RHO[6][2] / DEN_RHO[5][2])
print("  ratios of densities at a common X over the range: q4/q5 %s ; q6/q5 %s" % (["%.1f" % x for x in fr], ["%.1f" % x for x in fr6]))
ok700 = any(600 <= x <= 800 for x in fr + fr6)
verdict("G(5)'s proportion smaller by a factor of about 700", "~700", "%.0f..%.0f (q4), %.0f..%.0f (q6) over the range" % (min(fr), max(fr), min(fr6), max(fr6)),
        ok700, "CC-A1 (c): at the table's boxes X = rho/8 the factors are %.1f and %.1f" % fr_rho)

print("\nRA-109 impl-a: %d values · %d reproduce · %d differ · %d undetermined"
      % (tally["values"], tally["reproduce"], tally["differ"], tally["undetermined"]))
print("wall-clock seconds: %.1f" % (time.time() - T0))
