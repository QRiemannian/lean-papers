#!/usr/bin/env python3
"""RA-048d, implementation B (method 2: point-to-axis distance scan over a ball of G(5)).

The printed claim (The Root Atlas of the Modular Neighborhood, B1-PUB.md l. 1595-1611,
sha256 4467dd95...a1dc5; served pdf sha256 e08954fc...e2e00f), Thm 5.5 Verification: the second
channel "reproduced the element W_0 = TST = [[phi, phi], [1, phi]], tr W_0 = 2 phi, together with
... and its count of 0 cone points per period".  Quoted exactly in README.md.

Quantity: the number of cone points of G(5) (fixed points of elliptic elements) lying on the
axis of W_0, counted per period of W_0 on that axis.  The axis of W_0 = TST is |z| = sqrt(phi)
(Prop 5.12: radius sqrt(lambda^2 - 1), lambda = phi), re-derived below.

Method 2: every element of a word-length ball of G(5) in the generators {S, T, T^-1} (the ball
convention of the paper's Cor 5.6 Verification, "syllable length <= 14 in {S, T, T^-1}") is
enumerated in exact Z[phi] arithmetic modulo +-I; every ELLIPTIC element (trace 0, +-phi,
+-phi^-1) is taken, its fixed point's distance to the axis is computed, and the points at
distance 0 are counted.  For an elliptic g = [[a, b], [c, d]] with fixed point z:
  |z|^2 = -b/c   and   y = sqrt(4 - t^2)/(2|c|),   so
  sinh d(z, |w| = sqrt phi) = | |z|^2 - phi | / (2 sqrt(phi) y) = |b + phi c| / (sqrt(phi) sqrt(4 - t^2)),
and z lies ON the axis iff b + phi c = 0 in Z[phi] -- an exact integer test.  Distances are
then evaluated in mpmath at 30 digits for the report; no decision rests on a float.
"""
import sys
import time
import mpmath

T0 = time.time()
mpmath.mp.dps = 30
PHI = (1 + mpmath.sqrt(5)) / 2


# Z[phi] elements as integer pairs (x0, x1) = x0 + x1 phi, phi^2 = phi + 1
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


def zval(x0, x1):
    return x0 + x1 * PHI


S = (0, 0, -1, 0, 1, 0, 0, 0)
T = (1, 0, 0, 1, 0, 0, 1, 0)
Ti = (1, 0, 0, -1, 0, 0, 1, 0)
I = (1, 0, 0, 0, 0, 0, 1, 0)
W0 = mmul(mmul(T, S), T)
ELL = {(0, 0): 4, (0, 1): 3, (0, -1): 3, (-1, 1): 2, (1, -1): 2}   # trace -> 4 - t^2 class key
# 4 - t^2: t = 0 -> 4; t = +-phi -> 4 - phi^2 = 3 - phi; t = +-phi^-1 -> 4 - (2 - phi) = 2 + phi
FOUR_MINUS_T2 = {4: mpmath.mpf(4), 3: 3 - PHI, 2: 2 + PHI}


def ball(R):
    seen = {canon(I)}
    frontier = [canon(I)]
    radius_sizes = [1]
    for _ in range(R):
        nf = []
        for M in frontier:
            for g in (S, T, Ti):
                N = canon(mmul(M, g))
                if N not in seen:
                    seen.add(N)
                    nf.append(N)
        frontier = nf
        radius_sizes.append(len(seen))
    return seen, radius_sizes


print("RA-048d implementation B  (distance scan of elliptic fixed points to the axis of W_0; exact Z[phi])")
print(f"python {sys.version.split()[0]}, mpmath {mpmath.__version__}")
print()
print(f"W_0 = TST = [[{W0[0]}+{W0[1]}phi, {W0[2]}+{W0[3]}phi], [{W0[4]}+{W0[5]}phi, {W0[6]}+{W0[7]}phi]]")
# axis of W_0 = [[phi, phi],[1, phi]]: fixed points z^2 + (phi - phi) z - phi = 0, so z = +- sqrt(phi)
fp_form = ((W0[4], W0[5]), (W0[6] - W0[0], W0[7] - W0[1]), (-W0[2], -W0[3]))
print(f"  fixed-point form (c, d - a, -b) = {fp_form}: z^2 = phi, axis |z| = sqrt(phi) = {mpmath.nstr(mpmath.sqrt(PHI), 12)}")
assert fp_form == ((1, 0), (0, 0), (0, -1))
print()

nrep = ndif = nund = 0
rows = []
for R in (15, 20):
    t1 = time.time()
    B, sizes = ball(R)
    nell = 0
    on_axis = 0
    pts = {}
    best = None
    for M in B:
        a0, a1, b0, b1, c0, c1, d0, d1 = M
        tr = (a0 + d0, a1 + d1)
        if tr not in ELL:
            continue
        nell += 1
        # b + phi c  in Z[phi]
        pc = zmul(0, 1, c0, c1)
        x = (b0 + pc[0], b1 + pc[1])
        if x == (0, 0):
            on_axis += 1
        sinh_d = abs(zval(*x)) / (mpmath.sqrt(PHI) * mpmath.sqrt(FOUR_MINUS_T2[ELL[tr]]))
        d = mpmath.asinh(sinh_d)
        # distinct fixed points, keyed exactly: |z|^2 = -b/c and Re z = (a - d)/(2c), as reals
        key = (mpmath.nstr(-zval(b0, b1) / zval(c0, c1), 25), mpmath.nstr((zval(a0, a1) - zval(d0, d1)) / (2 * zval(c0, c1)), 25))
        pts[key] = d
        if best is None or d < best[0]:
            best = (d, M)
    rows.append((R, len(B), nell, len(pts), on_axis, best))
    print(f"ball of word length <= {R} in {{S, T, T^-1}}: {len(B)} elements (PSL); radius sizes {sizes[-4:]}")
    print(f"  elliptic elements: {nell};  distinct cone points: {len(pts)};  on the axis (b + phi c = 0): {on_axis}")
    print(f"  least distance cone point -> axis: {mpmath.nstr(best[0], 20)}  (= 1/2 ln phi = "
          f"{mpmath.nstr(mpmath.log(PHI) / 2, 20)}), at element {best[1]}")
    print(f"  time {time.time() - t1:.1f} s")
    print()

R15 = rows[0]
print("Against the print:")


def report(name, printed, got):
    global nrep, ndif
    ok = printed == got
    nrep += ok
    ndif += not ok
    print(f"  {name:<66} printed {str(printed):<6} computed {str(got):<6} -> "
          f"{'REPRODUCES' if ok else f'DIFFERS (printed {printed}, computed {got})'}")


report("cone points per period on the axis of W_0 (ball <= 15, 595 elliptic)", 0, R15[4])
print(f"  control, not counted: the ball <= 20 ({rows[1][2]} elliptic elements) has {rows[1][4]} on the axis")
print(f"  (the ball of the first line is pinned, not read: the paper names no ball for this channel;")
print(f"   radius 15 is the radius whose elliptic-element count is the 595 of Prop 5.12's Verification:")
print(f"   computed {R15[2]})")
print()
print("Not checked here: the per-period count over the WHOLE orbit (a ball is a recall bound); the other")
print("items of the second channel (translation length, eigenvalue, field) belong to RA-048c.")
print(f"elapsed in program: {time.time() - T0:.2f} s")
print(f"RA-048d impl-b: {nrep + ndif + nund} values · {nrep} reproduce · {ndif} differ · {nund} undetermined")
