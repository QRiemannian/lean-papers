#!/usr/bin/env python3
"""RA-076, implementation A (method 1): Proposition 7.6 (the classification of threading traces) and
its Verification, of The Root Atlas of the Modular Neighborhood (served source B1-PUB.md sha256
4467dd95...a1dc5, lines 2377-2393), by a THREADING SEARCH.

A trace t >= 3 threads when some class of trace t contains a symmetric matrix ((a, b), (b, d))
(Theorem 7.1 (iii)), i.e. when a(t - a) - b^2 = 1 has an integer solution with b != 0 (b = 0 would
make a(t - a) = 1, impossible for t >= 3).  The search: every b with 1 <= 4 b^2 < t^2 - 4 and test
whether t^2 - 4 - 4 b^2 = (2a - t)^2 is a perfect square (7.12) -- the search of the reused program
thread.py (copied beside this file, sha256 cb3fca31...ac7f0eb3, re-run, its output in output.txt).
Each hit is turned into the symmetric matrix and its determinant and trace are asserted.

Internal cross-check, structurally different: for every 3 <= t <= 200 the classes of trace t are
enumerated as cycles of reduced forms of discriminant t^2 - 4 (formlib) and the trace is called
threading when some cycle carries a form (A, B, -A); the two decisions are asserted equal at every t.
Exact integer arithmetic; no randomness.
"""
import os, sys, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from math import isqrt
import formlib as F

T0 = time.time()
vals = []


def rec(label, printed, computed, verdict=None):
    if verdict is None:
        verdict = "REPRODUCES" if printed == computed else "DIFFERS"
    vals.append((label, printed, computed, verdict))
    print(f"  {label:<44} printed {str(printed):<34} computed {str(computed):<34} {verdict}")


def threads_search(t):
    N = t * t - 4
    for b in range(1, isqrt(N) // 2 + 1):
        r = N - 4 * b * b
        if r >= 0 and F.is_square(r):
            s = isqrt(r)
            M = (((t + s) // 2, b), (b, (t - s) // 2))
            assert (t + s) % 2 == 0 and F.det(M) == 1 and F.tr(M) == t
            return True
    return False


def threads_forms(t):
    ci = F.ClassIndex(t * t - 4)
    return any(ci.has_symmetric_shape(i) for i in range(len(ci)))


print("RA-076 implementation A -- the threading traces 3 <= t <= 200 by search")
print("python", sys.version.split()[0])
print()
T = []
for t in range(3, 201):
    a = threads_search(t)
    b = threads_forms(t)
    assert a == b, ("search and reduced-form cycles disagree", t)
    if a:
        T.append(t)
A = [t for t in T if F.is_square(t - 2)]
Bf = [t for t in T if F.is_square(t + 2)]
Cn = [t for t in T if not F.is_square(t - 2) and not F.is_square(t + 2)]
print(f"  threading traces 3..200 ({len(T)}): {T}")
print(f"  t - 2 a square ({len(A)}): {A}")
print(f"  t + 2 a square ({len(Bf)}): {Bf}")
print(f"  neither ({len(Cn)}): {Cn}")
print(f"  cross-check: the search and the reduced-form cycles agree at all {200 - 3 + 1} traces (asserted)")
print()
rec("number of threading traces, 3..200", 33, len(T))
rec("t - 2 a square: count", 14, len(A))
rec("t - 2 a square: members (printed prefix)", [3, 6, 11, 18, 27, 38, 51], A[:7])
rec("t + 2 a square: count", 4, len(Bf))
rec("t + 2 a square: members", [7, 34, 47, 119], Bf)
rec("neither: count", 15, len(Cn))
rec("neither: members (printed prefix)", [15, 39, 43, 63, 70, 87], Cn[:6])
rec("'neither' is the largest of the three", True, len(Cn) > max(len(A), len(Bf)))
rec("the two families combined", 18, len(A) + len(Bf))
ctrl = [t for t in T if t <= 40]
rec("control 3..40: the threading set", [3, 6, 7, 11, 15, 18, 27, 34, 38, 39], ctrl)
rec("3..40: the two families account for", (8, 10),
    (sum(1 for t in ctrl if F.is_square(t - 2) or F.is_square(t + 2)), len(ctrl)))
print()
print("  re-run of the reused program thread.py (copied beside this file), its own output:")
import io, runpy, contextlib
buf = io.StringIO()
with contextlib.redirect_stdout(buf):
    runpy.run_path(os.path.join(os.path.dirname(os.path.abspath(__file__)), "thread.py"), run_name="__main__")
lines = buf.getvalue().splitlines()
for ln in lines:
    print("    | " + ln)
assert lines[0].split() == [str(len(T)), str(len(A)), str(len(Bf)), str(len(Cn))]
assert lines[1] == "A " + str(A) and lines[2] == "B " + str(Bf) and lines[3] == "C " + str(Cn)
assert lines[4] == "3..40: " + str(ctrl)
print("  thread.py's counts and lists equal this program's (asserted); its later lines are outside RA-076")
n_ = len(vals)
r_ = sum(1 for x in vals if x[3] == "REPRODUCES")
d_ = sum(1 for x in vals if x[3].startswith("DIFFERS"))
u_ = sum(1 for x in vals if x[3].startswith("NOT DETERMINED"))
print(f"RA-076 impl-a: {n_} values · {r_} reproduce · {d_} differ · {u_} undetermined")
print(f"runtime: {time.time() - T0:.3f} s")
