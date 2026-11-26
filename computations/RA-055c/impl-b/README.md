# RA-055c · implementation B — Prop 5.12 at q = 5: the systolic axis is cone-free

**Paper.** *The Root Atlas of the Modular Neighborhood.* Source of truth `Orchestrator/Papers/B1/draft/B1-PUB.md`,
sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`. Both digests checked (2026-11-23, 10:22Z) before this program was written. Every line number is a
`B1-PUB.md` line.

**Seat.** c2b — family C2, side b, method 2 of `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md`
(sha256 `e2e79a6b546d2ba9ea93f13ca137010fc9e2c5b176aaf16ce5cc0d4622ffa59e`). Written fresh; no existing program read (see "Reused").

## The printed claim (quoted exactly, l. 1741–1768)

```
## 5.6 The systolic axis of $G(5)$

The last result of the section is about where the shortest geodesic sits rather than how long it is.

> **Proposition 5.12 (the cone points miss the axis, and $q = 4$ is the only exception).** *For any
> Hecke group,*
> $$TST \;=\; \begin{pmatrix} \lambda & \lambda^2 - 1 \\ 1 & \lambda\end{pmatrix},
> \qquad \operatorname{tr}(TST) = 2\lambda, \tag{5.36}$$
> *and its axis is the semicircle of radius $\sqrt{\lambda^2-1}$ centred at $0$. The two home cone
> points — $i$, fixed by $S$, of order $2$, and $z_0 = e^{i\pi/q}$, fixed by $TS$, of order $q$ —
> both lie on $|z| = 1$. Hence the home cone points lie on that axis if and only if*
> $$\lambda^2 - 1 \;=\; 1 \;\Longleftrightarrow\; \lambda = \sqrt2 \;\Longleftrightarrow\; q = 4,
> \tag{5.37}$$
> *uniquely among all Hecke groups. At $q = 5$ the axis is the systolic axis, by Theorem 5.5, and it
> is cone-free.*

| $q$ | $\lambda_q$ | axis radius $\sqrt{\lambda_q^2-1}$ | home cone point on the axis |
|---|---|---|---|
| $3$ | $1$ | $0$ (degenerate: $TST$ is parabolic) | — |
| $4$ | $\sqrt2$ | $1$ | yes |
| $5$ | $\varphi$ | $\sqrt\varphi = 1.272019650\ldots$ | no |
| $6$ | $\sqrt3$ | $\sqrt2$ | no |
| $7$ | $2\cos(\pi/7)$ | $\sqrt{1 + 2\cos(2\pi/7)}$ | no |

*Verification.* Over every elliptic fixed point in a ball at $q = 5$ — $595$ points examined — the
minimum distance to the systolic axis is $0.2406059125298017\ldots$, strictly positive [App. A]. The
statement for the two home cone points is exact; the statement for their orbits is bounded by that
ball.
```

## The quantity, and where it is pinned

- **The axis** at q = 5 is |z| = √φ ((5.36), radius √(λ² − 1), λ = φ).
- **Cone points** of G(5) are the G(5)-orbits of the two home points i (fixed by S) and z₀ = e^(iπ/5) (fixed by
  TS) named at l. 1747–1749; every elliptic element of G(5) = ℤ/2 ∗ ℤ/5 is conjugate to a power of S or of TS.
- **The ball** of the Verification ("595 points examined") is not defined in the paper. Pinned: the elliptic
  elements of the word-length ball ≤ 15 in {S, T, T⁻¹} (the paper's ball convention, Cor 5.6 Verification,
  l. 1629–1630) — 595 elliptic elements, 351 distinct fixed points. The match of 595 is how the radius was chosen,
  so that row is a reconstruction, not a reading.
- **The distance** from z = x + iy to |w| = R is (5.39): sinh d = ||z|² − R²| / (2Ry).

## Method (method 2: breadth-first orbits of the two home points)

The two orbits are grown point by point, breadth-first, by S: z ↦ −1/z, T: z ↦ z + φ, T⁻¹: z ↦ z − φ, in exact
arithmetic in ℚ(√5). A point is stored as (x, Y) with z = x + iκY, κ = 1 on the orbit of i and κ = sin(π/5)
(κ² = (3 − φ)/4) on the orbit of z₀, so |z|² stays in ℚ(√5) and S acts by (x, Y) ↦ (−x, Y)/|z|². "On the axis" is
the exact test |z|² = φ; the least distance is found by exact comparison of ρ = (|z|² − φ)/Y in ℚ(√5); d is then
evaluated in mpmath. To depth 15: 44,349 points of the orbit of i and 33,679 of the orbit of z₀, none on the axis.
**Internal cross-check:** every one of the 595 elliptic elements of the pinned ball has its fixed point among the
breadth-first orbit points (0 missing), and the ball's own least distance agrees to 22 digits. A by-product: the
z₀-orbit's least distance, 0.40235947810852509365…, agrees with RA-112b.

## How to run

```
cd <repo>/computations/RA-055c/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

Python 3.14.4 at `/opt/homebrew/bin/python3`; standard library, plus mpmath 1.3.0 / numpy 2.4.6 where the
program imports them. No input, no network, no randomness. **Measured:** the run pinned in `output.txt` (started
Mon Nov 23 10:46:27 UTC 2026) took **6.35 s** wall-clock. Its summary line:

```
RA-055c impl-b: 8 values · 7 reproduce · 0 differ · 1 undetermined
```

## Verdicts

A printed decimal written `x.xxx…` is compared with the computed value both truncated and rounded at the
printed length, and the program names which one matches: the paper uses both conventions (for example
`2√2 = 2.828427125…` and `√29 = 5.3852…` are roundings, (11.10)'s `0.402359478108525093…` is a truncation).

| printed value | computed | verdict |
|---|---|---|
| 595 points examined | 595 elliptic elements in the ball ≤ 15 | REPRODUCES (ball pinned, not read) |
| minimum distance 0.2406059125298017… | 0.24060591252980172374… (truncation and rounding agree) | REPRODUCES |
| … that minimum is ½ ln φ (Prop 5.13, (5.42)) | equal to 25 digits | REPRODUCES |
| strictly positive | no examined point on the axis | REPRODUCES |
| the two home cone points miss the axis (exact) | |i|² = |z₀|² = 1 ≠ φ | REPRODUCES |
| table, q = 5: radius √φ = 1.272019650… | 1.2720196495… (a rounding) | REPRODUCES |
| table, q = 5: home cone point on the axis: no | no | REPRODUCES |
| "and it is cone-free" (l. 1754–1755), the whole orbit, as printed | — | NOT DETERMINED (a breadth-first orbit is a recall bound; **RC-05** names exactly this) |

## Reused

The exact ℚ(√p) class `Q` and `perfect_square_fr` are copied from this seat's RA-062 impl-b `compute.py`; nothing
from outside the seat.

## What a reader should not take from this program

The statement for the orbits is bounded by the depth-15 orbit and the pinned ball, as the print's own Verification
says (RC-05). The program does not check the other rows of Prop 5.12's table (q = 3, 4, 6, 7) or (5.37).
