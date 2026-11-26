#!/usr/bin/env python3
"""RA-050b, implementation A (method 1: the Claude Paper No. 1 pair's FIRST implementation, impl-a).

The printed claims (The Root Atlas of the Modular Neighborhood, served edition; B1-PUB.md
l. 1625-1637): Corollary 5.6's Verification and Remark 5.7 --
  * "Over the 6,141 distinct realized trace values to syllable count k <= 9 -- sign-distinguished,
     with the five rotation traces 0, +-phi, +-phi^-1, the convention of Remark 5.7 -- neither
     sqrt5 nor 3 occurs"; "The value 2+phi ... also failed to occur in that sample";
  * "a ball of 34,942 elements of G(5) -- syllable length <= 14 in {S, T, T^-1}, 408 distinct
     traces -- returned no element of trace sqrt5";
  * Remark 5.7: "The realized integer traces of G(5) are {0, +-2} over all cyclically reduced words
     of syllable length <= 12 -- ... 22,369,620 words visited, 182,474 distinct traces".

Method 1 = the pair's first implementation, re-run unmodified from copies in ./pair/ (byte-identical
to Claude-Papers/No1-G5/phase-0/impl-a/, digests asserted below):
  pair/census.py     -- level-by-level exact int64 products of the literal syllable matrices
                        M_a = R^a S (R = TS), k = 1..12, det asserted on every product;
  pair/crosscheck.py -- an independent pure-Python big-int DFS of the same products, k = 1..12,
                        per-level distinct-trace digests (the named internal cross-check);
  and, inside this file, a third pass: a pure-Python enumeration to k <= 9 with pair/zphi.py, which
  builds the k <= 9 trace SET itself (census.py writes counts and digests, not the set), so that
  membership of sqrt5, 3 and 2+phi is decided on exact integer pairs.
Ring: Z[phi] as exact integer pairs (x, y) = x + y*phi. sqrt5 = 2phi - 1 = (-1, 2); 3 = (3, 0);
2 + phi = (2, 1); each tested with both signs (the population is sign-distinguished).
Floats: none in any identity or membership test.
"""
import sys, os, json, time, hashlib, subprocess

T0 = time.time()
HERE = os.path.dirname(os.path.abspath(__file__))
PAIR = os.path.join(HERE, "pair")
RUN = os.path.join(HERE, "run")
sys.path.insert(0, PAIR)
from zphi import syllables, matmul, det, tr, I2, ONE  # noqa: E402

PY = sys.executable
EXPECT = {  # sha256 of the pair's pinned programs (No1-G5/phase-0/impl-a/RUNS.md)
    "zphi.py": "ded2f4604e62516af5d100ec125270f13e2eb1c93c5f294e5330d063e0d1d906",
    "census.py": "02372dc6639460c0fd05bc3b4fd5d4497ecb7431eca31289568b7fa49bd31ff9",
    "crosscheck.py": "3217d31161777ea12aa84bda752299e51b843ff541f308ef37a3275f0153abed",
}
ROT = [(0, 0), (0, 1), (-1, 1), (1, -1), (0, -1)]   # 0, phi, phi^-1, -phi^-1, -phi

tally = {"values": 0, "reproduce": 0, "differ": 0, "undetermined": 0}
def verdict(label, printed, computed, ok, note=""):
    tally["values"] += 1
    if ok is None:
        tally["undetermined"] += 1; v = "NOT DETERMINED"
    elif ok:
        tally["reproduce"] += 1; v = "REPRODUCES"
    else:
        tally["differ"] += 1; v = "DIFFERS"
    print("  %-62s printed: %-22s computed: %-22s %s%s" % (label, printed, computed, v, ("  -- " + note) if note else ""))

def sha(p): return hashlib.sha256(open(p, "rb").read()).hexdigest()

print("RA-050b implementation A -- method 1 (the pair's first implementation, re-run)")
print("python %s" % sys.version.split()[0])
print("\n[1] reused programs, digests asserted equal to the pair's pinned code")
for f, h in EXPECT.items():
    got = sha(os.path.join(PAIR, f))
    print("  pair/%-14s %s %s" % (f, got, "== pinned" if got == h else "!= pinned"))
    assert got == h

print("\n[2] re-running the pair's programs (outputs in ./run/)")
os.makedirs(RUN, exist_ok=True)
for prog, args in (("census.py", [RUN, "12"]), ("crosscheck.py", [RUN, "12"])):
    t = time.time()
    r = subprocess.run([PY, "-I", "-B", os.path.join(PAIR, prog)] + args, capture_output=True, text=True)
    assert r.returncode == 0, r.stderr
    print("  %-14s exit 0, %.1f s" % (prog, time.time() - t))
C = json.load(open(os.path.join(RUN, "c1_a_counts.json")))
B = json.load(open(os.path.join(RUN, "c1_b_integer_traces.json")))
CTL = json.load(open(os.path.join(RUN, "census_controls.json")))
DG = json.load(open(os.path.join(RUN, "c1_a_digests.json")))["per_k"]
XC = json.load(open(os.path.join(RUN, "crosscheck_digests.json")))["per_k"]
cum = {row["k<="]: row for row in C["cumulative"]}

print("\n[3] third pass: pure-Python enumeration k <= 9 (pair/zphi.py), the trace set itself")
MS = syllables(5)
lvl = [I2()]; S9 = set(); perk = {}
for k in range(1, 10):
    nl = []
    for P in lvl:
        for a in (1, 2, 3, 4):
            A = matmul(P, MS[a], 5)
            assert det(A, 5) == ONE
            nl.append(A)
    lvl = nl
    s = {tr(A) for A in lvl}
    perk[k] = s; S9 |= s
del lvl
S9rot = S9 | set(ROT)
print("  sequences enumerated: %d" % sum(4 ** k for k in range(1, 10)))
print("  distinct traces k<=9, sign-distinguished: without rotation traces %d, with %d" % (len(S9), len(S9rot)))

print("\n[4] internal cross-checks (three engines)")
ok_dig = True
for k in range(1, 13):
    a = DG[str(k)]; b = XC[str(k)]
    same = (a["n"] == b["n"] and a["sha256"] == b["sha256"])
    if k <= 9:
        L = sorted(perk[k]); h = hashlib.sha256("".join("%d,%d\n" % t for t in L).encode()).hexdigest()
        same = same and (len(L) == a["n"] and h == a["sha256"])
    ok_dig &= same
    print("  k=%2d  census n=%-7d crosscheck n=%-7d %s%s" % (k, a["n"], b["n"], "digests equal" if same else "DIGESTS DIFFER",
                                                         "  (+ this file's pass)" if k <= 9 else ""))
assert ok_dig
print("  census.py's own controls: C-i det=1 on %d products: %s; reference DFS k<=9 elementwise: %s"
      % (CTL["C-i"]["determinants_checked"], CTL["C-i"]["PASS"], CTL["X_reference_crosscheck"]["PASS"]))
assert cum[9]["distinct_sign_distinguished_with_rot"] == len(S9rot)

print("\n[4b] the ball -- definition pinned by the orchestrator after the fact (ADDENDUM-c3a-ball.md), not by the page:")
print("     the distinct elements of PSL(2, .) (matrices up to sign) given by words of length <= L in S, T, T^-1;")
print("     traces counted up to sign. Breadth-first by word length, exact (pair/zphi.py), det asserted on every product.")
def psl_key(A):
    f = (A[0][0], A[0][1], A[1][0], A[1][1])
    g = tuple((-e[0], -e[1]) for e in f)
    return min(f, g)
def ball(q, L):
    """per word length n = 0..L: (cumulative distinct PSL elements incl. the identity, cumulative distinct traces up to sign,
    whether a trace +-sqrt5 occurs); generators S, T, T^-1 multiplied on the right."""
    Sg = ((ZERO_, (-1, 0)), ((1, 0), ZERO_))
    Tg = (((1, 0), (0, 1)), (ZERO_, (1, 0)))
    Ti = (((1, 0), (0, -1)), (ZERO_, (1, 0)))
    gens = (Sg, Tg, Ti)
    for G in gens: assert det(G, q) == ONE
    assert psl_key(matmul(Tg, Ti, q)) == psl_key(I2())
    seen = {psl_key(I2()): I2()}; frontier = [I2()]
    traces = {min(tr(I2()), (-tr(I2())[0], -tr(I2())[1]))}
    out = {0: (1, 1, False)}; s5 = False
    for n in range(1, L + 1):
        nf = []
        for P in frontier:
            for G in gens:
                A = matmul(P, G, q)
                assert det(A, q) == ONE
                k = psl_key(A)
                if k not in seen:
                    seen[k] = A; nf.append(A)
                    t = tr(A); traces.add(min(t, (-t[0], -t[1])))
                    if q == 5 and t in ((-1, 2), (1, -2)): s5 = True
        frontier = nf
        out[n] = (len(seen), len(traces), s5)
    return out
ZERO_ = (0, 0)
tb = time.time()
BALL5_ALL = ball(5, 14)
BALL5 = BALL5_ALL; BALL5_SQRT5 = BALL5_ALL[14][2]
print("  q=5: n : cumulative elements (incl. identity) / cumulative traces up to sign")
print("   " + "  ".join("%d:%d/%d" % (n, BALL5_ALL[n][0], BALL5_ALL[n][1]) for n in range(0, 15)))
print("  q=5, L=14: %d elements (%d without the identity), %d traces up to sign, trace +-sqrt5 present: %s (%.1f s)"
      % (BALL5_ALL[14][0], BALL5_ALL[14][0] - 1, BALL5_ALL[14][1], BALL5_SQRT5, time.time() - tb))
tb = time.time()
BALL4 = ball(4, 14)
print("  q=4 (the same reading; Prop 7.9 / Thm 8.2 print 6,268 at L <= 12 and 21,214 at L <= 14):")
print("   " + "  ".join("%d:%d" % (n, BALL4[n][0]) for n in range(0, 15)) + "  (%.1f s)" % (time.time() - tb))

print("\n[5] the printed values beside the computed ones")
def has(t): return (t in S9rot) or ((-t[0], -t[1]) in S9rot)
n9 = cum[9]["distinct_sign_distinguished_with_rot"]
verdict("Cor 5.6 Verif: distinct trace values, k<=9 (signed, +5 rot)", "6,141", "{:,}".format(n9), n9 == 6141,
        "CA-12 applied in this edition")
verdict("Cor 5.6 Verif: sqrt5 = -1+2phi occurs (either sign), k<=9", "no", "yes" if has((-1, 2)) else "no", not has((-1, 2)))
verdict("Cor 5.6 Verif: 3 occurs (either sign), k<=9", "no", "yes" if has((3, 0)) else "no", not has((3, 0)))
verdict("Cor 5.6 Verif: 2+phi occurs (either sign), k<=9", "no", "yes" if has((2, 1)) else "no", not has((2, 1)))
verdict("ball: elements, length <= 14 in {S,T,T^-1} (pinned def.)", "34,942", "{:,}".format(BALL5[14][0]),
        BALL5[14][0] == 34942, "PSL elements incl. the identity; definition pinned by the orchestrator, not the page")
verdict("ball: distinct traces (up to sign, pinned def.)", "408", "{:,}".format(BALL5[14][1]), BALL5[14][1] == 408)
verdict("ball: an element of trace sqrt5 (either sign)", "none", "none" if not BALL5_SQRT5 else "present", not BALL5_SQRT5)
print("  (q=4 check, no verdict counted: %s elements at L <= 12 against the printed 6,268; %s at L <= 14 against 21,214)"
      % ("{:,}".format(BALL4[12][0]), "{:,}".format(BALL4[14][0])))
ints12 = set(B["cumulative"][-1]["integer_values"])
assert B["cumulative"][-1]["k<="] == 12
ints12rot = sorted(ints12 | {x for x, y in ROT if y == 0})
verdict("Rem 5.7: integer traces, k<=12 (with rot, as Rem 5.7)", "{0, +-2}", "{%s}" % ", ".join(map(str, ints12rot)),
        ints12rot == [-2, 0, 2], "word traces alone: {%s}; 0 is S's (W-F5a)" % ", ".join(map(str, sorted(ints12))))
w12 = cum[12]["sequences"]
verdict("Rem 5.7: words visited, k<=12", "22,369,620", "{:,}".format(w12), w12 == 22369620)
d12 = cum[12]["distinct_sign_distinguished_with_rot"]
verdict("Rem 5.7: distinct traces, k<=12 (signed, +5 rot)", "182,474", "{:,}".format(d12), d12 == 182474,
        "without rot %s" % "{:,}".format(cum[12]["distinct_sign_distinguished_without_rot"]))
print("  (census.py's C-iii over all k<=12: sqrt5 present %s, 3 present %s, count 2<|t|<2phi = %d)"
      % (CTL["C-iii"]["sqrt5_present"], CTL["C-iii"]["3_present"], CTL["C-iii"]["count_2<|t|<2phi_over_all_sequences"]))

print("\nRA-050b impl-a: %d values · %d reproduce · %d differ · %d undetermined"
      % (tally["values"], tally["reproduce"], tally["differ"], tally["undetermined"]))
print("wall-clock seconds: %.1f" % (time.time() - T0))
