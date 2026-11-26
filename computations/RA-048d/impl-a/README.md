# RA-048d · implementation A (method 1)

**Paper.** *The Root Atlas of the Modular Neighborhood* — served source `Orchestrator/Papers/B1/draft/B1-PUB.md`,
sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf
`qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).
Brief: `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md` (sha256 `e2e79a6b…ffa59e`), seat c2a (family C2, side a).

## The printed claim (quoted exactly from `B1-PUB.md`)

Lines 1595–1611:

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

Only the clause "its count of 0 cone points per period" (l. 1608–1609) is this leg (the design row RA-048d:
"orbit-level"); the length, eigenvalue and endpoint-field clauses of the same sentence are other legs and are not
counted here (the program does check W₀ = TST = [[φ, φ], [1, φ]] and its trace 2φ, as the ground for the axis).

## The quantities, and where they were pinned

- W₀ = TST (5.24); its axis is |z| = √φ (fixed points z² = φ, checked exactly).
- **Cone points** are the elliptic fixed points of G(5), i.e. the orbits G(5)·i and G(5)·e^{iπ/5} (signature
  (0; 2, 5; 1), Prop 5.8). **Per period** = on a fundamental segment of the axis under ⟨W₀⟩; since ⟨W₀⟩ preserves the
  axis and the cone set, 0 per period is 0 on the whole axis.
- **The ball.** The sentence names no ball. Pinned to the one ball the paper defines for this axis — §11.4's "ball of
  247,039 elements of G(5)" — i.e. `orbit.py`'s breadth-first ball rebuilt exactly.

**The pinned ball.** Words of length ≤ 22 in S, T, T⁻¹, built breadth-first from the identity in the generator order
S, T, T⁻¹, deduplicated in PSL(2) (exact sign normalisation), the frontier pruned after each layer to Im(g·i) > 10⁻⁴ —
exactly c² + d² < 10⁴ in the real embedding of ℤ[φ] — and capped at 400,000 (the cap never bites). This is the
breadth-first ball of the existing program `orbit.py`, rebuilt here in exact arithmetic; it has 247,039 elements
besides the identity, the same count `orbit.py` prints.

## Method (method 1: elliptic fixed points on the axis by ball search)

For every ball element g = [[a, b], [c, d]]: g·i lies on |z|² = φ iff a² + b² = φ(c² + d²), and g·e^{iπ/5} lies on it
iff a² + φab + b² = φ(c² + φcd + d²) — identities in ℤ[φ], tested exactly. The count of incidences is the count of
cone points on the axis within the ball.

**Internal cross-check (named):** the closest points of each orbit are re-tested numerically from their 50-digit complex
images (| |w|² − φ | ≥ 2.1·10⁻⁵ > 0); determinants all exactly 1; the reused float `orbit.py` reaches the same ball
size, 247,039.

## Reuse

- `orbit.py` (sha256 `8b8a7feb06febef40499a332553a2b6bc1740ca336f1044bd805daeaed3c7776`) — read whole, copied unchanged to `reused/`, re-run (`reused/orbit.out.txt`);
  it defines the pinned ball. `compute.py` does not import it.

## What a reader should not take from this program

- The count is bounded by the ball, as the method is; it is not a proof that no cone point of G(5) lies on the axis
  (for the home points that is exact — Prop 5.12 — and is leg RA-055's).
- The ball is pinned, not printed for this clause.

## How to run

```
cd <repo>/computations/RA-048d/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

No input, no network. Python 3.14.4; mpmath 1.3.0 where imported; standard library otherwise.
Pinned run: `output.txt` (first line `Mon Nov 23 10:44:33 UTC 2026`); **measured wall-clock 1.48 s**.

## Verdict per printed value (from `output.txt`)

| printed value | printed | computed | verdict |
|---|---|---|---|
| l.1609 cone points per period on the axis of W0 (ball) | 0 | 0 on the axis among 299,432 points | REPRODUCES |

**Summary line:** `RA-048d impl-a: 1 values · 1 reproduce · 0 differ · 0 undetermined`
