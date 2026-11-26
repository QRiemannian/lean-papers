"""crosscheck.py — impl-a: an INDEPENDENT second engine for the C1 census (control X, full depth).

Pure-Python big-int depth-first enumeration of every sequence k = 1..KMAX (no numpy, no int64, no
level arrays; generic zphi.matmul with the literal syllable matrices), det asserted on every product.
Writes, per k: number of distinct literal traces and sha256 of the sorted 'x,y' lines — the same
digest census.py writes to c1_a_digests.json — plus the integer values seen.

Command line that produced the pinned output:
  /opt/homebrew/bin/python3 -I -B crosscheck.py <outdir> 12     -> <outdir>/crosscheck_digests.json
"""
import sys, os, json, time, hashlib
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from zphi import *
sys.setrecursionlimit(100)
T0 = time.time()
outdir = sys.argv[1]; KMAX = int(sys.argv[2]); os.makedirs(outdir, exist_ok=True)
MS = syllables(5)
sets = {k: set() for k in range(1, KMAX + 1)}
ndet = [0]
ONEp = ONE
def dfs(P, k):
    s = sets[k]
    for a in (1, 2, 3, 4):
        A = matmul(P, MS[a], 5)
        if det(A, 5) != ONEp: raise SystemExit("C-i FAIL")
        ndet[0] += 1
        s.add((A[0][0][0] + A[1][1][0], A[0][0][1] + A[1][1][1]))
        if k < KMAX: dfs(A, k + 1)
dfs(I2(), 1)
out = {"engine": "pure-Python DFS, big ints", "determinants_checked": ndet[0], "per_k": {}}
for k in range(1, KMAX + 1):
    L = sorted(sets[k])
    out["per_k"][str(k)] = {"n": len(L), "sha256": hashlib.sha256("".join("%d,%d\n" % t for t in L).encode()).hexdigest(),
                            "integer_values": sorted(x for x, y in L if y == 0)}
with open(os.path.join(outdir, "crosscheck_digests.json"), "w") as f:
    json.dump(out, f, indent=1, sort_keys=True); f.write("\n")
print("[%6.1fs] crosscheck done, %d products" % (time.time() - T0, ndet[0]), file=sys.stderr)
