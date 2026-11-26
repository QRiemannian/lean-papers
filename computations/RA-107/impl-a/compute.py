#!/usr/bin/env python3
"""RA-107, implementation A (method 1: depth 12 with the Claude Paper No. 1 pair's FIRST implementation).

The printed claim (The Root Atlas of the Modular Neighborhood, served edition; B1-PUB.md l. 3459-3465):
  "The computed record bears the mechanism out -- at syllable depth 12 the realized non-integer trace
   nearest to Z is 75023 + 121393phi = 271440.9999963..., whose phi-coefficient is F_26 (at depth 10 it is
   4179 + 6765phi = 15124.999934..., with coefficient F_20), and the near misses generally are the
   convergents of phi [App. A]."
Quantity, pinned from the paper: the population is Remark 5.7's -- all cyclically reduced words of
syllable length <= 12 (resp. <= 10), "depth 12" read cumulatively (l. 1634-1636, l. 3481 "at syllable depth
12" for the same census); "non-integer" = phi-coefficient y != 0 in x + y*phi; distance to Z = |t - n|, n the
nearest integer, exact in Q(sqrt5). Rotation traces (+-phi, +-phi^-1) are irrelevant to the minimum (their
distance is phi^-2). F_j with F_1 = F_2 = 1.
Method 1: pair/census.py (byte-identical to No1-G5/phase-0/impl-a/census.py) is re-run unmodified to k = 12;
its C1(f) near-miss report ranks every distinct non-integer value exactly (zphi.nearest_int_dist, cmp_half5).
This file then (i) recomputes each named value's trace from its witness word with pair/zphi.py, (ii) its exact
distance, (iii) its decimal with mpmath at 40 digits (printing only), (iv) the Fibonacci indices.
Internal cross-check (named): the Atlas's earlier program cw/extra.py (correction-wave code, byte-identical,
read whole; numpy meet-in-the-middle engine cw/census.py, FLOAT distances) is re-run; its depth records at
<= 10 and <= 12 must name the same phi-coefficients.
"""
import sys, os, json, time, hashlib, subprocess, re

T0 = time.time()
HERE = os.path.dirname(os.path.abspath(__file__))
PAIR = os.path.join(HERE, "pair"); CW = os.path.join(HERE, "cw"); RUN = os.path.join(HERE, "run")
sys.path.insert(0, PAIR)
from zphi import syllables, matmul, det, tr, I2, ONE, nearest_int_dist, cmp_half5  # noqa: E402
from mpmath import mp, mpf, sqrt, nstr  # noqa: E402
mp.dps = 40
PHI = (1 + sqrt(5)) / 2

EXPECT = {"pair/zphi.py": "ded2f4604e62516af5d100ec125270f13e2eb1c93c5f294e5330d063e0d1d906",
          "pair/census.py": "02372dc6639460c0fd05bc3b4fd5d4497ecb7431eca31289568b7fa49bd31ff9",
          "cw/census.py": "278a3df45cd7b2e39b8085a370db7512578c366fe75902f7544c6b3c7f8175f4",
          "cw/run_census.py": "56447f27e82b4fcd5afa0f08c5eb04e0939ef3033f70bf1584018786b8adeeea",
          "cw/extra.py": "8a3990e1f515876689eee7f0b33591d74c4679f9ddf3895cd852641917cdfce7"}
tally = {"values": 0, "reproduce": 0, "differ": 0, "undetermined": 0}
def verdict(label, printed, computed, ok, note=""):
    tally["values"] += 1
    if ok is None: tally["undetermined"] += 1; v = "NOT DETERMINED"
    elif ok: tally["reproduce"] += 1; v = "REPRODUCES"
    else: tally["differ"] += 1; v = "DIFFERS"
    print("  %-54s printed: %-20s computed: %-30s %s%s" % (label, printed, computed, v, ("  -- " + note) if note else ""))
def sha(p): return hashlib.sha256(open(p, "rb").read()).hexdigest()

print("RA-107 implementation A -- method 1 (depth 12, the pair's first implementation, re-run)")
print("python %s, mpmath dps %d (decimals only)" % (sys.version.split()[0], mp.dps))
print("\n[1] reused files, digests")
for f, h in EXPECT.items():
    g = sha(os.path.join(HERE, f)); print("  %-18s %s %s" % (f, g, "== source" if g == h else "!= source")); assert g == h

print("\n[2] re-running pair/census.py to k = 12 (outputs in ./run/)")
os.makedirs(RUN, exist_ok=True)
t = time.time()
r = subprocess.run([sys.executable, "-I", "-B", os.path.join(PAIR, "census.py"), RUN, "12"], capture_output=True, text=True)
assert r.returncode == 0, r.stderr
print("  census.py exit 0, %.1f s" % (time.time() - t))
NM = json.load(open(os.path.join(RUN, "c1_f_near_misses.json")))["results"]

FIB = [0, 1]
while len(FIB) < 80: FIB.append(FIB[-1] + FIB[-2])
def fib_index(n):
    n = abs(n)
    return max(i for i, f in enumerate(FIB) if f == n) if n in FIB else None
MS = syllables(5)
def trace_of(w):
    P = I2()
    for a in w: P = matmul(P, MS[a], 5)
    assert det(P, 5) == ONE
    return tr(P)
def dec(t): return nstr(mpf(t[0]) + mpf(t[1]) * PHI, 20)

res = {}
for K in (10, 12):
    R = NM["k<=%d" % K]
    near = R["nearest"]; best = tuple(near["dist_exact_(A+B*sqrt5)/2"])
    tied = [v for v in R["ten_nearest_values"] if tuple(v["dist_exact_(A+B*sqrt5)/2"]) == best]
    print("\n[3.%d] depth <= %d: %d distinct non-integer values, %d distinct y" % (K, K, R["n_values"], R["n_distinct_y"]))
    print("  minimal distance to Z (exact, (A + B sqrt5)/2): %s = %s" % (list(best), near["dist_decimal"]))
    print("  values at that distance (from the ten nearest, ranked exactly):")
    for v in tied:
        tw = trace_of(tuple(v["witness"]))
        assert list(tw) == v["trace"]
        _, d = nearest_int_dist(tuple(v["trace"]))
        assert cmp_half5(d, best) == 0
        print("    %-20s = %s  nearest integer %d  first at k=%d  witness %s (trace recomputed: equal)"
              % ("%d + %d phi" % tuple(v["trace"]), dec(v["trace"]), v["nearest_integer"], v["first_k"], v["witness"]))
    assert len(tied) < 10   # all tied values are inside the ten listed
    print("  ten nearest distinct |y|: %s ; all Fibonacci: %s" % ([e["y"] for e in R["ten_nearest_distinct_y"]], R["all_ten_nearest_y_Fibonacci"]))
    res[K] = (best, tied, R)

print("\n[4] internal cross-check: cw/extra.py re-run (numpy meet-in-the-middle engine, float distances)")
assert not os.path.exists("/private/tmp/claude-501/-Users-qriemannian-Claude-projects-Orchestrator/1cbfdf96-4d96-4fe9-8752-12649b31135b/scratchpad/root-atlas-sh")
t = time.time()
r = subprocess.run([sys.executable, "-E", "-s", "-B", "extra.py"], cwd=CW, capture_output=True, text=True)
assert r.returncode == 0, r.stderr
print("  exit 0, %.1f s; its record lines:" % (time.time() - t))
rec = {}
for line in r.stdout.splitlines():
    m = re.match(r"depth<=(\d+) record: (-?\d+) \+ (-?\d+) phi", line)
    if m:
        print("    | " + line); rec[int(m.group(1))] = (int(m.group(2)), int(m.group(3)))
for K in (10, 12):
    ys = {tuple(v["trace"])[1] for v in res[K][1]}
    ok = rec[K][1] in ys
    print("  depth<=%d: extra.py's record has y = %d ; the census's tied values have y in %s : %s" % (K, rec[K][1], sorted(ys), "agree" if ok else "DISAGREE"))
    assert ok

print("\n[5] the printed values beside the computed ones")
for K, (px, py, pdec, pF) in ((12, (75023, 121393, "271440.9999963", 26)), (10, (4179, 6765, "15124.999934", 20))):
    best, tied, R = res[K]
    vals = [tuple(v["trace"]) for v in tied]
    verdict("depth %d: %d + %d phi is a nearest non-integer trace" % (K, px, py), "yes",
            "yes" if (px, py) in vals else "no (nearest: %s)" % vals, (px, py) in vals)
    places = len(pdec.split(".")[1])
    rounded = nstr(mpf(px) + mpf(py) * PHI, len(pdec) - 1, strip_zeros=False)
    trunc = dec((px, py))[:len(pdec)]
    verdict("depth %d: its decimal (rounded to the printed %d places)" % (K, places), pdec + "...", rounded, rounded == pdec,
            "" if trunc == pdec else "the printed last digit is rounded, not truncated (truncated: %s)" % trunc)
    fi = fib_index(py)
    verdict("depth %d: its phi-coefficient is F_%d" % (K, pF), "F_%d = %d" % (pF, FIB[pF]), "F_%s" % fi, fi == pF)
    verdict("depth %d: number of realized traces at that distance" % K, "one ('the ... nearest')",
            "%d: %s" % (len(vals), ", ".join("%d+%dphi" % v for v in vals)), len(vals) == 1, "W-F8 (CC-A1 §3) names the tie")
# convergents: for every one of the ten nearest VALUES at depth 12, y = +-F_j and the nearest integer n has n - x = +-F_(j+1)
conv_ok = True; lines = []
for v in res[12][2]["ten_nearest_values"]:
    x, y = v["trace"]; n = v["nearest_integer"]; j = fib_index(y)
    good = j is not None and abs(n - x) == FIB[j + 1] and (n - x) * y > 0
    conv_ok &= good; lines.append("%d+%dphi: y=F_%s, n-x=%d" % (x, y, j, n - x))
print("  ten nearest values at depth 12 -> (n - x)/y = F_(j+1)/F_j: " + "; ".join(lines))
dy = res[12][2]["ten_nearest_distinct_y"]
nfy = sum(1 for e in dy if fib_index(e["y"]) is not None)
print("  ten nearest DISTINCT y at depth 12: %s -> Fibonacci: %d of 10 (non-Fibonacci: %s)"
      % ([e["y"] for e in dy], nfy, [e["y"] for e in dy if fib_index(e["y"]) is None]))
verdict("depth 12: the near misses are convergents of phi", "generally",
        "%s; distinct y %d/10" % ("10/10 nearest values" if conv_ok else "not all nearest values", nfy),
        conv_ok and nfy >= 6, "'generally' is not a count: read as the ten nearest values (all) and a majority of the ten nearest distinct y")

print("\nRA-107 impl-a: %d values · %d reproduce · %d differ · %d undetermined"
      % (tally["values"], tally["reproduce"], tally["differ"], tally["undetermined"]))
print("wall-clock seconds: %.1f" % (time.time() - T0))
