#!/usr/bin/env python3
"""RA-112b, implementation B (method 2: distance scan over a ball of G(5)).

The printed claim (The Root Atlas of the Modular Neighborhood, B1-PUB.md l. 3640-3661,
sha256 4467dd95...a1dc5; served pdf sha256 e08954fc...e2e00f), Sec. 11.4, "The distance to the
order-5 orbit", with (11.10).  Quoted exactly in README.md.

Quantity: the least hyperbolic distance from the systolic axis of G(5), |z| = sqrt(phi) (the axis
of W_0 = TST, Prop 5.12 / (5.24)), to the G(5)-orbit of the order-5 home point z0 = e^(i pi/5).

Method 2 (a distance scan): every element g = [[a, b], [c, d]] of a word-length ball in
{S, T, T^-1} (the paper's own ball convention, Cor 5.6 Verification) is enumerated exactly in
Z[phi] modulo +-I, and the distance from g(z0) to the axis is computed in closed form.  With
2 cos(pi/5) = phi and det g = 1:
    |g z0|^2 = (a^2 + a b phi + b^2) / (c^2 + c d phi + d^2) =: A / C,
    Im g z0  = sin(pi/5) / C,
    sinh d(g z0, |w| = sqrt phi) = | |z|^2 - phi | / (2 sqrt(phi) Im z) = |A - phi C| / (2 sqrt(phi) sin(pi/5)).
So the scan minimises |X|, X = A - phi C in Z[phi], by EXACT comparison in Z[phi]; only the final
distance is evaluated (mpmath, 40 digits).  At g = I, X = 1 - phi, which is (11.10).
"""
import sys
import time
import mpmath

T0 = time.time()
mpmath.mp.dps = 40
PHI = (1 + mpmath.sqrt(5)) / 2
SIN = mpmath.sin(mpmath.pi / 5)


def zmul(x0, x1, y0, y1):
    return x0 * y0 + x1 * y1, x0 * y1 + x1 * y0 + x1 * y1


def mmul(M, N):
    a0, a1, b0, b1, c0, c1, d0, d1 = M
    e0, e1, f0, f1, g0, g1, h0, h1 = N
    p = zmul(a0, a1, e0, e1); q = zmul(b0, b1, g0, g1)
    r = zmul(a0, a1, f0, f1); s = zmul(b0, b1, h0, h1)
    t = zmul(c0, c1, e0, e1); u = zmul(d0, d1, g0, g1)
    v = zmul(c0, c1, f0, f1); w = zmul(d0, d1, h0, h1)
    return (p[0] + q[0], p[1] + q[1], r[0] + s[0], r[1] + s[1],
            t[0] + u[0], t[1] + u[1], v[0] + w[0], v[1] + w[1])


def canon(M):
    N = tuple(-x for x in M)
    return N if N > M else M


def zsign(x0, x1):
    """exact sign of x0 + x1 phi = ((2 x0 + x1) + x1 sqrt5)/2"""
    s, t = 2 * x0 + x1, x1
    if s >= 0 and t >= 0:
        return 0 if s == 0 and t == 0 else 1
    if s <= 0 and t <= 0:
        return -1
    if s > 0:
        return 1 if s * s > 5 * t * t else -1
    return 1 if 5 * t * t > s * s else -1


def zabs(x):
    return x if zsign(*x) >= 0 else (-x[0], -x[1])


def zless(x, y):
    return zsign(y[0] - x[0], y[1] - x[1]) > 0


def quad(u0, u1, v0, v1):
    """u^2 + u v phi + v^2 in Z[phi]"""
    uu = zmul(u0, u1, u0, u1)
    vv = zmul(v0, v1, v0, v1)
    uv = zmul(u0, u1, v0, v1)
    uvp = zmul(uv[0], uv[1], 0, 1)
    return uu[0] + vv[0] + uvp[0], uu[1] + vv[1] + uvp[1]


S = (0, 0, -1, 0, 1, 0, 0, 0)
T = (1, 0, 0, 1, 0, 0, 1, 0)
Ti = (1, 0, 0, -1, 0, 0, 1, 0)
I = (1, 0, 0, 0, 0, 0, 1, 0)

print("RA-112b implementation B  (distance scan of the order-5 orbit to the axis; exact Z[phi])")
print(f"python {sys.version.split()[0]}, mpmath {mpmath.__version__}")
print()


def dist_from_X(x):
    return mpmath.asinh(abs(x[0] + x[1] * PHI) / (2 * mpmath.sqrt(PHI) * SIN))


RMAX = 20
# scan, recording the running minimum at each radius
seen2 = {canon(I): 0}
frontier = [canon(I)]
for R in range(1, RMAX + 1):
    nf = []
    for M in frontier:
        for g in (S, T, Ti):
            N = canon(mmul(M, g))
            if N not in seen2:
                seen2[N] = R
                nf.append(N)
    frontier = nf
sizes = {}
for R in range(0, RMAX + 1):
    sizes[R] = sum(1 for v in seen2.values() if v <= R) if R in (15, 16, 17, 18, 20) else None
mins_by_R = {}
for M, R in seen2.items():
    a0, a1, b0, b1, c0, c1, d0, d1 = M
    A = quad(a0, a1, b0, b1)
    C = quad(c0, c1, d0, d1)
    pc = zmul(C[0], C[1], 0, 1)
    X = zabs((A[0] - pc[0], A[1] - pc[1]))
    assert X != (0, 0), "an orbit point ON the axis"
    cur = mins_by_R.get(R)
    if cur is None or zless(X, cur[0]):
        mins_by_R[R] = [X, [M]]
    elif X == cur[0]:
        cur[1].append(M)
run = None
for R in range(0, RMAX + 1):
    if R in mins_by_R:
        X, Ms = mins_by_R[R]
        if run is None or zless(X, run[0]):
            run = [X, list(Ms)]
        elif X == run[0]:
            run[1].extend(Ms)
    if R in (15, 16, 17, 18, 20):
        print(f"  ball <= {R:>2}: {sizes[R]:>8} elements; least |A - phi C| = {run[0][0]} + {run[0][1]} phi; "
              f"attained by {len(run[1])} elements; d = {mpmath.nstr(dist_from_X(run[0]), 21)}")
X, Ms = run
d = dist_from_X(X)
# distinct orbit points attaining the minimum: g z0 is determined by (C, 2(ac + bd) + (ad + bc) phi)
pts = set()
for M in Ms:
    a0, a1, b0, b1, c0, c1, d0, d1 = M
    C = quad(c0, c1, d0, d1)
    ac = zmul(a0, a1, c0, c1); bd = zmul(b0, b1, d0, d1)
    ad = zmul(a0, a1, d0, d1); bc = zmul(b0, b1, c0, c1)
    s1 = (ad[0] + bc[0], ad[1] + bc[1])
    s1p = zmul(s1[0], s1[1], 0, 1)
    pts.add((C, (2 * (ac[0] + bd[0]) + s1p[0], 2 * (ac[1] + bd[1]) + s1p[1])))
# g = I: C = 1 and 2(ac + bd) + (ad + bc) phi = phi
home_hit = ((1, 0), (0, 1)) in pts
print()
print(f"  distinct orbit points at the minimum (ball <= {RMAX}): {len(pts)}; the home point e^(i pi/5) among them: {home_hit}")
print()

nrep = ndif = nund = 0


def report(name, printed, got):
    global nrep, ndif
    ok = printed == got
    nrep += ok
    ndif += not ok
    print(f"  {name:<62} printed {str(printed):<22} computed {str(got):<22} -> "
          f"{'REPRODUCES' if ok else f'DIFFERS (printed {printed}, computed {got})'}")


print("Against the print:")
# A printed decimal "x.xxx..." is compared with the computed value BOTH truncated and rounded at the
# printed length (the paper uses both: sqrt 29 = 5.3852... is a rounding, this value a truncation).
full = mpmath.nstr(d, 30, strip_zeros=False)
pr = '0.402359478108525093'
trunc = full[:len(pr)]
rnd = mpmath.nstr(d, len(pr) - 2, strip_zeros=False)
print(f"  computed d = {full};  truncated at 18 decimals {trunc};  rounded {rnd}")
report("closest approach, 18 decimals (truncation; rounding gives ...094)" if trunc == pr and rnd != pr
       else "closest approach, 18 decimals", pr, trunc if trunc == pr else rnd)
report("attained at the home point e^(i pi/5)", True, home_hit)
f1 = (PHI - 1) / (2 * mpmath.sqrt(PHI) * SIN)
f2 = 1 / (2 * PHI ** mpmath.mpf(1.5) * SIN)
report("(11.10): sinh d = (phi - 1)/(2 sqrt(phi) sin(pi/5)) (35 digits)", True,
       mpmath.nstr(mpmath.sinh(d), 35) == mpmath.nstr(f1, 35))
report("(11.10): = 1/(2 phi^(3/2) sin(pi/5)) (35 digits)", True, mpmath.nstr(f1, 35) == mpmath.nstr(f2, 35))
report("the minimum |A - phi C| is phi - 1 exactly (g = I)", (-1, 1), X)
report("no orbit point closer, in the scanned balls (<= 17 and <= 20)", True,
       mins_by_R and all(not zless(mins_by_R[R][0], X) for R in mins_by_R))
# ---- ADDENDUM (ADDENDUM-c2-pinned-definitions.md, D3): the 247,039 ball, pinned after the fact ----
# Not on the page; found in the lab's record and pinned by the orchestrator.  Grown breadth-first
# from the identity by RIGHT multiplication by S, T, T^-1 to depth 22, modulo +-I; an element is
# extended only while Im(g i) > 1e-4, i.e. c^2 + d^2 < 10^4 (exact test in Z[phi]); elements failing
# the test stay in the ball unextended; the identity is not counted.
print()
print("  ADDENDUM D3 (pinned after the fact by the orchestrator from the lab's record; not on the page):")
t3 = time.time()
Ic = canon(I)
ball3 = {Ic: 0}
front = [Ic]
for depth in range(1, 23):
    nf = []
    for M in front:
        c0, c1, d0, d1 = M[4], M[5], M[6], M[7]
        cc = zmul(c0, c1, c0, c1)
        dd = zmul(d0, d1, d0, d1)
        q = (cc[0] + dd[0], cc[1] + dd[1])
        if zsign(10000 - q[0], -q[1]) <= 0:      # c^2 + d^2 >= 10^4: stays, not extended
            continue
        for g in (S, T, Ti):
            N = canon(mmul(M, g))
            if N not in ball3:
                ball3[N] = depth
                nf.append(N)
    front = nf
size3 = len(ball3) - 1                           # the identity is not counted
best3 = None
for M in ball3:
    if M == Ic:
        continue
    a0, a1, b0, b1, c0, c1, d0, d1 = M
    A = quad(a0, a1, b0, b1)
    C = quad(c0, c1, d0, d1)
    pc = zmul(C[0], C[1], 0, 1)
    Xb = zabs((A[0] - pc[0], A[1] - pc[1]))
    assert Xb != (0, 0)
    if best3 is None or zless(Xb, best3[0]):
        best3 = [Xb, 1]
    elif Xb == best3[0]:
        best3[1] += 1
d3 = dist_from_X(best3[0])
print(f"    ball size (identity excluded): {size3:,}   ({time.time() - t3:.1f} s)")
print(f"    least |A - phi C| over it: {best3[0][0]} + {best3[0][1]} phi, attained by {best3[1]} elements; "
      f"d = {mpmath.nstr(d3, 21)}")
report("D3: the ball holds 247,039 elements", 247039, size3)
report("D3: no orbit point closer than (11.10) in that ball", True, best3[0] == (-1, 1))
print()
print(f"elapsed in program: {time.time() - T0:.2f} s")
print(f"RA-112b impl-b: {nrep + ndif + nund} values · {nrep} reproduce · {ndif} differ · {nund} undetermined")
