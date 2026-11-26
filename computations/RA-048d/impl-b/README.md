# RA-048d · implementation B — Thm 5.5 Verification: "its count of 0 cone points per period"

**Paper.** *The Root Atlas of the Modular Neighborhood.* Source of truth `Orchestrator/Papers/B1/draft/B1-PUB.md`,
sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`. Both digests checked (2026-11-23, 10:22Z) before this program was written. Every line number is a
`B1-PUB.md` line.

**Seat.** c2b — family C2, side b, method 2 of `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md`
(sha256 `e2e79a6b546d2ba9ea93f13ca137010fc9e2c5b176aaf16ce5cc0d4622ffa59e`). Written fresh; no existing program read (see "Reused").

## The printed claim (quoted exactly, l. 1595–1611)

```
*Verification.* Exhaustively over all $4^k$ cyclically reduced words with syllable count
$k = 1,\dots,11$ — $5{,}592{,}404$ words visited — the minimal hyperbolic $|\text{trace}|$ at
syllable count $k$ is exactly $(k+1)\varphi$ at $k = 1$ and at $3 \le k \le 11$, and $3 + \varphi$ at $k = 2$, strictly increasing in $k$ over that range; the
minimizers are $(2)$ at $k = 1$, $(1,4)$ at $k = 2$, and $(1^{k-1},2)$ for $3 \le k \le 11$
[App. A]. **The minimality is proved above and not searched, and it rests on a single channel**: a
second, independently written computation reached the minimizing class from outside and reproduced
the element

$$W_0 \;=\; TST \;=\; \begin{pmatrix} \varphi & \varphi \\ 1 & \varphi\end{pmatrix},
\qquad \operatorname{tr} W_0 \;=\; 2\varphi, \tag{5.24}$$

together with its translation length $2.122550123810071304066038$, its eigenvalue
$\varepsilon = \varphi + \sqrt\varphi$ — a Salem number of degree $4$ — its endpoint field
$L = \mathbb Q(\sqrt\varphi)$ with two real embeddings and one complex pair, and its count of $0$
cone points per period; but that channel does not address minimality, and no part of Theorem 5.5 or
Corollary 5.6 rests on it [App. A]. By Theorem 5.5 the element (5.24), having trace $2\varphi$,
represents one of the two minimizing classes.
```

The leg is the clause "and its count of 0 cone points per period" (l. 1607–1608): the number of cone points of
G(5) on the axis of W₀ = TST, counted per period of W₀.

## The quantity, and where it is pinned

- **The axis** of W₀ = [[φ, φ], [1, φ]] is |z| = √φ: its fixed-point form (c, d − a, −b) = (1, 0, −φ) gives z² = φ
  (re-derived in the program; Prop 5.12, l. 1745–1749, states radius √(λ² − 1) = √φ).
- **Cone points** are fixed points of elliptic elements of G(5) (traces 0, ±φ, ±φ⁻¹).
- **The ball.** The print names no ball for this channel. Pinned: word length ≤ 15 in {S, T, T⁻¹} modulo ±I —
  the ball convention of Cor 5.6's Verification (l. 1629–1630, "a ball of 34,942 elements of G(5) — syllable
  length ≤ 14 in {S, T, T⁻¹}", reproduced by this program's enumeration at radius 14: 34,942) — at the radius
  whose elliptic-element count is the 595 of Prop 5.12's Verification (l. 1766). A radius-20 ball is run as a
  control.

## Method (method 2: point-to-axis distance scan over the ball)

Every element of the ball is enumerated in exact ℤ[φ] arithmetic; for each elliptic g = [[a, b], [c, d]] the
distance of its fixed point z to the axis is computed in closed form: |z|² = −b/c and Im z = √(4 − t²)/(2|c|), so
sinh d = |b + φc| / (√φ·√(4 − t²)). A cone point lies **on** the axis iff b + φc = 0 in ℤ[φ] — an exact integer
test; distances are evaluated in mpmath (30 digits) for the report only. With none on the axis the per-period
count is 0 whatever the period. **Internal cross-check:** the least distance over the ball equals ½ ln φ to
20 digits (Prop 5.13), attained at a conjugate of S, and the radius-20 control (3,487 elliptic elements) agrees.

## How to run

```
cd <repo>/computations/RA-048d/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

Python 3.14.4 at `/opt/homebrew/bin/python3`; standard library, plus mpmath 1.3.0 / numpy 2.4.6 where the
program imports them. No input, no network, no randomness. **Measured:** the run pinned in `output.txt` (started
Mon Nov 23 10:46:23 UTC 2026) took **4.09 s** wall-clock. Its summary line:

```
RA-048d impl-b: 1 values · 1 reproduce · 0 differ · 0 undetermined
```

## Verdicts

| printed value | computed | verdict |
|---|---|---|
| 0 cone points per period on the axis of W₀ | 0 of 595 elliptic elements (351 distinct cone points) in the ball ≤ 15; control ≤ 20: 0 of 3,487 | REPRODUCES (over the pinned ball) |

## Reused

Nothing. The ℤ[φ] matrix routines are written here (RA-112b impl-b carries copies, same seat).

## What a reader should not take from this program

- The count is over a ball: a recall bound, not a statement about the whole orbit (that statement is RA-055c's
  "cone-free", whose bound RC-05 asks the page to print).
- The ball is pinned, not read; the paper does not say which ball its second channel used.
- The other items of the same sentence (translation length, eigenvalue, Salem degree, field L) are RA-048c's.
