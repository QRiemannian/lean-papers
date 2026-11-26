#!/usr/bin/env python3
"""RA-085b, implementation A (method 1: cyclic classes n <= 7 with the pair's first implementation).

The printed claim (The Root Atlas of the Modular Neighborhood, served edition; B1-PUB.md l. 2570-2584),
Theorem 7.13's Verification and the sentences after it:
  "The implication holds at all five of the classes registered in advance, and over 3,360 cyclic
   classes of syllable length n <= 7 -- of which 3,346 are hyperbolic and 42 are reciprocal -- all 42
   satisfy (7.29), with 0 violations [App. A]."
  "at t = 4phi one has t^sigma = -2.472135955, so |t^sigma| > 2 and L is totally real, while the
   class is not reciprocal."
  Remark 7.14: (7.31) "... as an identity across all five registered classes" (one word elided; see README).
(7.29): W hyperbolic in G(5), reciprocal in G(5)  ==>  |t^sigma| > 2.

Definitions pinned from the paper:
  * classes = cyclic words (a_1..a_n), a_i in {1,2,3,4}, up to rotation (5.17) / Prop 7.10 (l. 2492-2496);
  * the inverse class = the reversed sequence with a_i -> 5 - a_i; reciprocal = equal to its inverse
    class up to rotation ("reciprocity is decidable exactly, with no search", Prop 7.10, l. 2495-2496);
  * hyperbolic = |tr| > 2 (the constant words (1^n), (4^n) are parabolic, trace +-2).
Method 1: every necklace of length n = 1..7 is enumerated as its lexicographically least rotation; its
trace is the literal trace of M_{a_1}...M_{a_n}, M_a = R^a S, R = TS, computed exactly in Z[phi] with the
pair's first implementation's ring library (pair/zphi.py, byte-identical to No1-G5/phase-0/impl-a/zphi.py).
t^sigma by the automorphism (x, y) -> (x + y, -y); every comparison with 2 is the exact sign of an
element of Z[phi] (zphi.sign5). No floats in any test.
Internal cross-check (named): the Atlas's own earlier program cw/g5_words.py (correction-wave code,
copied byte-identical, read whole) is re-run; it uses a different matrix engine (numpy, ring
Z[x]/(x^2-x-1), cw/census.py) and FLOAT tests; its counts must equal this file's.
"""
import sys, os, time, hashlib, subprocess, itertools, re

T0 = time.time()
HERE = os.path.dirname(os.path.abspath(__file__))
PAIR = os.path.join(HERE, "pair"); CW = os.path.join(HERE, "cw")
sys.path.insert(0, PAIR)
from zphi import syllables, matmul, det, tr, I2, ONE, conj5, sign5, abs5, mul5, sub, cmp5, fval  # noqa: E402

EXPECT = {"pair/zphi.py": "ded2f4604e62516af5d100ec125270f13e2eb1c93c5f294e5330d063e0d1d906",
          "cw/census.py": "278a3df45cd7b2e39b8085a370db7512578c366fe75902f7544c6b3c7f8175f4",
          "cw/g5_words.py": "13006ae199f245a752dcf405301071b4f64e58340c8102a6b8cd051e0b13b42c"}
tally = {"values": 0, "reproduce": 0, "differ": 0, "undetermined": 0}
def verdict(label, printed, computed, ok, note=""):
    tally["values"] += 1
    if ok is None: tally["undetermined"] += 1; v = "NOT DETERMINED"
    elif ok: tally["reproduce"] += 1; v = "REPRODUCES"
    else: tally["differ"] += 1; v = "DIFFERS"
    print("  %-58s printed: %-14s computed: %-14s %s%s" % (label, printed, computed, v, ("  -- " + note) if note else ""))
def sha(p): return hashlib.sha256(open(p, "rb").read()).hexdigest()

print("RA-085b implementation A -- method 1 (cyclic classes n <= 7, the pair's first implementation's ring)")
print("python %s" % sys.version.split()[0])
print("\n[1] reused files, digests")
for f, h in EXPECT.items():
    g = sha(os.path.join(HERE, f)); print("  %-16s %s %s" % (f, g, "== source" if g == h else "!= source")); assert g == h

MS = syllables(5)
TWO = (2, 0)
def trace_of(w):
    P = I2()
    for a in w:
        P = matmul(P, MS[a], 5)
    assert det(P, 5) == ONE
    return tr(P)
def canon(w): return min(w[i:] + w[:i] for i in range(len(w)))
def inv(w): return tuple(5 - a for a in reversed(w))
def gt2_abs(t): return cmp5(abs5(t), TWO) > 0          # exact |t| > 2

print("\n[2] enumeration")
classes = []
for n in range(1, 8):
    seen = set()
    for w in itertools.product((1, 2, 3, 4), repeat=n):
        c = canon(w)
        if c not in seen:
            seen.add(c); classes.append(c)
    print("  n=%d  necklaces %d" % (n, len(seen)))
rows = []
for w in classes:
    t = trace_of(w); ts = conj5(t)
    hyp = gt2_abs(t)
    rec = canon(inv(w)) == w
    rows.append((w, t, ts, hyp, rec))
ncls = len(rows)
nhyp = sum(1 for r in rows if r[3])
recs = [r for r in rows if r[3] and r[4]]
nonhyp = [r for r in rows if not r[3]]
sat = [r for r in recs if gt2_abs(r[2])]
viol = [r for r in recs if not gt2_abs(r[2])]
assert all(r[0] == (r[0][0],) * len(r[0]) and r[0][0] in (1, 4) for r in nonhyp)  # only constant words
assert all(cmp5(abs5(r[1]), TWO) == 0 for r in nonhyp)                            # and they are parabolic
recall = [r for r in rows if r[4]]
print("  classes %d · hyperbolic %d · non-hyperbolic %d (all constant words (1^n),(4^n), |t| = 2 exactly)"
      % (ncls, nhyp, len(nonhyp)))
print("  reciprocal among hyperbolic: %d (reciprocal among all classes: %d)" % (len(recs), len(recall)))
print("  reciprocal by n: %s" % {n: sum(1 for r in recs if len(r[0]) == n) for n in range(1, 8)})
print("  the 42 (class, trace (x,y), t^sigma decimal):")
for r in recs:
    print("    %-24s %-16s %+.9f" % (",".join(map(str, r[0])), "(%d,%d)" % r[1], fval(r[2])))

# (7.31): |t^sigma| > 2  <=>  sigma(t^2 - 4) > 0  -- checked on every hyperbolic class (an extension, not the print's five)
id731 = 0
for w, t, ts, hyp, rec in rows:
    if not hyp: continue
    s = conj5(sub(mul5(t, t), (4, 0)))
    if gt2_abs(ts) != (sign5(s) > 0): id731 += 1
nontr = sum(1 for r in rows if r[3] and gt2_abs(r[2]) and not r[4])

print("\n[3] the converse's witness (Prop 7.12(i)'s class (1,1,2))")
w0 = canon((1, 1, 2)); t0 = trace_of(w0); tpos = abs5(t0); tps = conj5(tpos)
print("  class %s  literal trace (%d,%d) = %.9f ; up to sign t = (%d,%d) ; t^sigma = (%d,%d) = %.9f ; reciprocal: %s"
      % (w0, t0[0], t0[1], fval(t0), tpos[0], tpos[1], tps[0], tps[1], fval(tps), canon(inv(w0)) == w0))
at4phi = [r[0] for r in rows if abs5(r[1]) == (0, 4)]
print("  classes n<=7 with |t| = 4phi: %s" % at4phi)

print("\n[4] internal cross-check: cw/g5_words.py re-run (numpy engine, float tests)")
assert not os.path.exists("/private/tmp/claude-501/-Users-qriemannian-Claude-projects-Orchestrator/1cbfdf96-4d96-4fe9-8752-12649b31135b/scratchpad/root-atlas-sh")
t = time.time()
r = subprocess.run([sys.executable, "-E", "-s", "-B", "g5_words.py"], cwd=CW, capture_output=True, text=True)
assert r.returncode == 0, r.stderr
print("  exit 0, %.1f s; its lines:" % (time.time() - t))
for line in r.stdout.splitlines(): print("    | " + line)
m = re.search(r"necklaces m<=7: (\d+) hyperbolic (\d+) reciprocal (\d+) violations of \|t\^sigma\|>2: (\d+)", r.stdout)
cw_counts = tuple(int(g) for g in m.groups())
xc = cw_counts == (ncls, nhyp, len(recs), len(viol))
print("  g5_words.py counts %s  vs this file %s : %s" % (cw_counts, (ncls, nhyp, len(recs), len(viol)), "equal" if xc else "DIFFER"))
assert xc

print("\n[5] the printed values beside the computed ones")
verdict("cyclic classes of syllable length n <= 7", "3,360", "{:,}".format(ncls), ncls == 3360)
verdict("of which hyperbolic", "3,346", "{:,}".format(nhyp), nhyp == 3346)
verdict("of which reciprocal", "42", str(len(recs)), len(recs) == 42)
verdict("reciprocal classes satisfying (7.29) |t^sigma| > 2", "all 42", "%d of %d" % (len(sat), len(recs)), len(sat) == len(recs) == 42)
verdict("violations of (7.29)", "0", str(len(viol)), len(viol) == 0)
verdict("(7.29) at the five classes registered in advance", "holds", "--", None, "the five are not named on the page")
verdict("t^sigma at t = 4phi", "-2.472135955", "%.9f" % fval(tps), "%.9f" % fval(tps) == "-2.472135955",
        "exact: 4 - 4phi = 2 - 2sqrt5")
verdict("|t^sigma| > 2 at t = 4phi", "yes", "yes" if gt2_abs(tps) else "no", gt2_abs(tps))
verdict("the class at t = 4phi, (1,1,2), reciprocal", "no", "yes" if canon(inv(w0)) == w0 else "no", canon(inv(w0)) != w0)
verdict("(7.31) identity at the five registered classes", "holds", "--", None,
        "five not named; over all %d hyperbolic classes n<=7: %d exceptions" % (nhyp, id731))
print("  (extension, no printed value: hyperbolic classes n<=7 with |t^sigma| > 2 that are not reciprocal: %d)" % nontr)

print("\nRA-085b impl-a: %d values · %d reproduce · %d differ · %d undetermined"
      % (tally["values"], tally["reproduce"], tally["differ"], tally["undetermined"]))
print("wall-clock seconds: %.1f" % (time.time() - T0))
