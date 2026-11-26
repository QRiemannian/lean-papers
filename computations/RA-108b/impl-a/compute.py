#!/usr/bin/env python3
"""RA-108b, implementation A (method 1: the Claude Paper No. 1 pair's counts, first implementation).

The printed claim (The Root Atlas of the Modular Neighborhood, served edition; B1-PUB.md l. 3467-3487):
  "... in characteristic 2 the trace fixes the order stratum, elements of order 1 or 2 having trace 0, of
   order 3 trace 1, and of order 5 trace omega or omega^2 ... Hence  tr(w) in Z ==> the image of w in A_5 has
   order 1, 2 or 3, never 5. (11.4)"
  "of the 182,471 distinct non-integer trace values at syllable depth 12, exactly 68,758 arise from classes
   that also satisfy (11.4) [App. A]. Adjoining the analogous congruences at the further inert primes 3, 7 and
   13 narrows the survivors without emptying them -- 32 classes of syllable length at most 8 pass all four,
   each of them removed instead by exact arithmetic in Z[phi] [App. A]."
Quantities, pinned from the paper: the population is Remark 5.7's (all cyclically reduced words of syllable
length <= 12, sign-distinguished, the five rotation traces counted, l. 1634-1636 and l. 1625-1627); 182,471 =
Remark 5.7's 182,474 less its three integer traces. "Satisfy (11.4)" = the image in PSL(2, F4) has order
1, 2 or 3. "The analogous congruence at an odd inert p" = tr(w) mod p lies in the prime field F_p inside
Z[phi]/(p) = F_{p^2} (the natural reading of "analogous"; equivalently y = 0 mod p, and equivalently an
order-stratum condition -- the pair's survivors.py verifies the equivalence on every word). "Classes" =
cyclic words up to rotation (5.17).
Method 1: the pair's first implementation, re-run unmodified from byte-identical copies in ./pair/:
  pair/census.py    -- C2: the image of every word mod 2, its order by repeated multiplication in SL(2, F4),
                       the count of non-integer values from passing classes, k <= 12;
  pair/survivors.py -- C3: every sequence of syllable count <= 8, conditions at 2, 3, 7, 13 (and 17), the
                       survivors as sequences, classes (necklaces) and values, each with its exact y.
This file adds: (a) the order/trace table of all of SL(2, F4) for (11.4)'s stratum sentence; (b) the rotation
traces' standing under (11.4); (c) the named internal cross-check -- a second engine (pure-Python big-int DFS
over all 22,369,620 sequences with pair/zphi.py) builds the depth-12 value set and counts the non-integer values
with y even (the trace form of (11.4), proved in census.py's C2(b) and asserted there on every sequence).
"""
import sys, os, json, time, hashlib, subprocess

T0 = time.time()
HERE = os.path.dirname(os.path.abspath(__file__))
PAIR = os.path.join(HERE, "pair"); RUN = os.path.join(HERE, "run")
sys.path.insert(0, PAIR)
from zphi import syllables, matmul, det, I2, ONE, R_mat  # noqa: E402

EXPECT = {"pair/zphi.py": "ded2f4604e62516af5d100ec125270f13e2eb1c93c5f294e5330d063e0d1d906",
          "pair/census.py": "02372dc6639460c0fd05bc3b4fd5d4497ecb7431eca31289568b7fa49bd31ff9",
          "pair/survivors.py": "e4396d4232e53d48cf78f75fd88d74f9bd81200702d9148b8c51e89cc1f665ee"}
ROT = [(0, 0), (0, 1), (-1, 1), (1, -1), (0, -1)]
tally = {"values": 0, "reproduce": 0, "differ": 0, "undetermined": 0}
def verdict(label, printed, computed, ok, note=""):
    tally["values"] += 1
    if ok is None: tally["undetermined"] += 1; v = "NOT DETERMINED"
    elif ok: tally["reproduce"] += 1; v = "REPRODUCES"
    else: tally["differ"] += 1; v = "DIFFERS"
    print("  %-60s printed: %-18s computed: %-34s %s%s" % (label, printed, computed, v, ("  -- " + note) if note else ""))
def sha(p): return hashlib.sha256(open(p, "rb").read()).hexdigest()

print("RA-108b implementation A -- method 1 (the pair's counts, first implementation, re-run)")
print("python %s" % sys.version.split()[0])
print("\n[1] reused files, digests")
for f, h in EXPECT.items():
    g = sha(os.path.join(HERE, f)); print("  %-18s %s %s" % (f, g, "== source" if g == h else "!= source")); assert g == h

print("\n[2] re-running the pair's programs (outputs in ./run/)")
os.makedirs(RUN, exist_ok=True)
for prog, args in (("census.py", [RUN, "12"]), ("survivors.py", [RUN])):
    t = time.time()
    r = subprocess.run([sys.executable, "-I", "-B", os.path.join(PAIR, prog)] + args, capture_output=True, text=True)
    assert r.returncode == 0, r.stderr
    print("  %-13s exit 0, %.1f s" % (prog, time.time() - t))
CA = json.load(open(os.path.join(RUN, "c1_a_counts.json")))
C2 = json.load(open(os.path.join(RUN, "c2_c_counts.json")))["counts"]
C2B = json.load(open(os.path.join(RUN, "c2_b_trace_function.json")))
C3 = json.load(open(os.path.join(RUN, "c3_survivors.json")))
cum12 = [r for r in CA["cumulative"] if r["k<="] == 12][0]
c2 = C2["cum k<=12"]

print("\n[3] SL(2, F4): order and trace of all elements (F4 = {0, 1, w, w^2}, w^2 = w + 1; code x + 2y for x + y*w)")
def f4mul(p, r):
    x, y = p & 1, p >> 1; u, v = r & 1, r >> 1
    return ((x * u + y * v) & 1) + 2 * ((x * v + y * u + y * v) & 1)
def m4(A, B):
    return (f4mul(A[0], B[0]) ^ f4mul(A[1], B[2]), f4mul(A[0], B[1]) ^ f4mul(A[1], B[3]),
            f4mul(A[2], B[0]) ^ f4mul(A[3], B[2]), f4mul(A[2], B[1]) ^ f4mul(A[3], B[3]))
ID = (1, 0, 0, 1); NAME = {0: "0", 1: "1", 2: "w", 3: "w^2"}
table = {}
for a in range(4):
    for b in range(4):
        for c in range(4):
            for d in range(4):
                A = (a, b, c, d)
                if f4mul(a, d) ^ f4mul(b, c) != 1: continue
                P, n = A, 1
                while P != ID: P = m4(P, A); n += 1
                table.setdefault(n, {}).setdefault(NAME[a ^ d], 0)
                table[n][NAME[a ^ d]] += 1
nsl = sum(sum(v.values()) for v in table.values())
for n in sorted(table): print("  order %d: %s" % (n, table[n]))
print("  |SL(2,F4)| = %d (= PSL, since -1 = 1); order counts %s (A_5: 1, 15, 20, 24)"
      % (nsl, [sum(table[n].values()) for n in sorted(table)]))
strat_ok = (set(table) == {1, 2, 3, 5} and set(table[1]) == {"0"} and set(table[2]) == {"0"}
            and set(table[3]) == {"1"} and set(table[5]) == {"w", "w^2"})
# the rotation traces' elements R^a mod 2: order 5 (they fail (11.4)); S mod 2: order 2
R = R_mat(5); P = I2(); rot_orders = []
for a in range(1, 5):
    P = matmul(P, R, 5)
    A = tuple((e[0] & 1) + 2 * (e[1] & 1) for row in P for e in row)
    Q, n = A, 1
    while Q != ID: Q = m4(Q, A); n += 1
    rot_orders.append(n)
print("  R^a mod 2, a = 1..4: orders %s (so the four non-integer rotation traces do not satisfy (11.4))" % rot_orders)
assert rot_orders == [5, 5, 5, 5]

print("\n[4] internal cross-check: a second engine (pure-Python DFS, big ints, pair/zphi.py) over all k <= 12")
MS = syllables(5); vals = set(); nprod = [0]
sys.setrecursionlimit(100)
def dfs(P, k):
    for a in (1, 2, 3, 4):
        A = matmul(P, MS[a], 5); nprod[0] += 1
        vals.add((A[0][0][0] + A[1][1][0], A[0][0][1] + A[1][1][1]))
        if k < 12: dfs(A, k + 1)
t = time.time(); dfs(I2(), 1)
valsrot = vals | set(ROT)
nonint = [v for v in valsrot if v[1] != 0]
even = [v for v in nonint if v[1] % 2 == 0]
print("  %d products, %.1f s; distinct values with rot %d; non-integer %d; non-integer with y even %d"
      % (nprod[0], time.time() - t, len(valsrot), len(nonint), len(even)))
print("  census.py: non-integer (without rot) %d, from >=1 passing class %d, from all-passing classes %d,"
      " values with both passing and failing words %d; (order != 5 <=> y even) violations over %d sequences: %d"
      % (c2["distinct_noninteger_values"], c2["noninteger_values_from_at_least_one_passing_class"],
         c2["noninteger_values_from_classes_all_passing"], c2["values_with_both_passing_and_failing_classes"],
         C2B["sequences_tested"], C2B["violations_of_(order!=5 <=> y even)"]))
assert nprod[0] == cum12["sequences"]
assert len(nonint) == c2["distinct_noninteger_values"] + 4
assert len(even) == c2["noninteger_values_from_at_least_one_passing_class"]

print("\n[5] survivors.py (k <= 8, every sequence)")
for p, v in sorted(C3["stratum_form_check"].items(), key=lambda kv: int(kv[0])):
    print("  p=%-3s sequences %d, pass (y = 0 mod p) %d, violations of the order-stratum equivalence %d"
          % (p, v["sequences"], v["pass_trace_in_Fp"], v["violations_of_stratum_equivalence"]))
for name, v in C3["shrinking"].items():
    print("  %-16s y divisible by %-5d sequences %-6d classes %-5d values %d"
          % (name, v["modulus_y_divisible_by"], v["noninteger_sequences"], v["noninteger_classes"], v["noninteger_distinct_values"]))
S = C3["survivors_p2_3_7_13"]
for row in S["list"]:
    print("  survivor class %s  trace (%d, %d) = %s  %s  y = %s" % (tuple(row["class"]), row["trace"][0], row["trace"][1],
          row["decimal"], row["reason_not_integer"], " * ".join(map(str, row["y_factorization"]))))
nseq8 = list(C3["stratum_form_check"].values())[0]["sequences"]
nrot = [len({tuple(r["class"][i:] + r["class"][:i]) for i in range(len(r["class"]))}) for r in S["list"]]
print("  cross-check of the class/sequence count: distinct rotations per survivor class %s, sum %d = sequences %d : %s"
      % (nrot, sum(nrot), S["sequences"], "equal" if sum(nrot) == S["sequences"] else "DIFFER"))
assert sum(nrot) == S["sequences"]

print("\n[6] the printed values beside the computed ones")
verdict("(11.4) stratum: orders 1,2 <-> tr 0; 3 <-> 1; 5 <-> w, w^2", "as stated", "all 60 elements agree" if strat_ok else "no",
        strat_ok)
nni = cum12["distinct_noninteger_values"] + 4
verdict("distinct non-integer trace values, depth 12 (+ rot, Rem 5.7)", "182,471", "{:,}".format(nni), nni == 182471,
        "without the 4 non-integer rotation traces: {:,}".format(cum12["distinct_noninteger_values"]))
p114 = c2["noninteger_values_from_at_least_one_passing_class"]
verdict("of which arising from classes satisfying (11.4)", "68,758", "{:,}".format(p114), p114 == 68758,
        "'>=1 passing' = 'all passing' = {:,}".format(c2["noninteger_values_from_classes_all_passing"]))
nonempty = all(v["noninteger_sequences"] > 0 for k, v in C3["shrinking"].items() if k != "p=2,3,7,13,17")
verdict("the four congruences narrow without emptying (k <= 8)", "not emptied", "not emptied" if nonempty else "emptied", nonempty)
verdict("classes of syllable length <= 8 passing all four", "32 classes",
        "%d classes (%d sequences, %d value)" % (S["classes"], S["sequences"], S["distinct_values"]), S["classes"] == 32,
        "32 is the SEQUENCE count; W-F1a/W-F1b (CC-A1 §3) name it")
allnz = all(r["trace"][1] != 0 for r in S["list"])
verdict("each survivor removed by exact arithmetic in Z[phi] (y != 0)", "yes",
        "yes: y = %s" % sorted({r["trace"][1] for r in S["list"]}) if allnz else "no", allnz)
print("  (extension, App. A.3 l. 3942's population: sequences of syllable count <= 8 = {:,})".format(nseq8))

print("\nRA-108b impl-a: %d values · %d reproduce · %d differ · %d undetermined"
      % (tally["values"], tally["reproduce"], tally["differ"], tally["undetermined"]))
print("wall-clock seconds: %.1f" % (time.time() - T0))
