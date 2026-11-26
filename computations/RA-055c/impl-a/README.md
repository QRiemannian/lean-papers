# RA-055c · implementation A (method 1)

**Paper.** *The Root Atlas of the Modular Neighborhood* — served source `Orchestrator/Papers/B1/draft/B1-PUB.md`,
sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf
`qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).
Brief: `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md` (sha256 `e2e79a6b…ffa59e`), seat c2a (family C2, side a).

## The printed claim (quoted exactly from `B1-PUB.md`)

Lines 1745–1755:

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

Lines 1765–1768:

    *Verification.* Over every elliptic fixed point in a ball at $q = 5$ — $595$ points examined — the
    minimum distance to the systolic axis is $0.2406059125298017\ldots$, strictly positive [App. A]. The
    statement for the two home cone points is exact; the statement for their orbits is bounded by that
    ball.

## The quantities, and where they were pinned

- The systolic axis at q = 5: the axis of TST, the semicircle |z| = √φ ((5.36), Thm 5.5).
- **Elliptic fixed points** of G(5) = ℤ/2 ∗ ℤ/5 (signature (0; 2, 5; 1), Prop 5.8) are the two cone orbits G(5)·i
  (order 2) and G(5)·e^{iπ/5} (order 5); the home points are named in the statement (l. 1749–1750).
- **The 595-point ball.** The print's "a ball at q = 5 — 595 points examined" is not defined in the paper, the design row, or
  the records consulted for its definition — `Papers/B1/SOURCE-MAP.md` (row for Prop 5.12) and the original run's
  printed output, `Orchestrator-B/cc-handoff/projects/gap-research/working/domain-032/step4_golden_stage.out.txt`
  (read as a record only; its program was not opened) — which both say only "595 examined". The
  ball used is pinned to the one ball the paper does define for this same axis — §11.4's "ball of 247,039 elements of
  G(5)" ((11.10), l. 3659), i.e. `orbit.py`'s breadth-first ball, rebuilt exactly (see below). Its distinct elliptic
  fixed points number 299,432 (175,911 order 2, 123,521 order 5), not 595 — so the count is NOT DETERMINED, and the
  minimum and the cone-free statement are checked over this (much larger) ball. A few natural alternative readings were
  tried in scratch (fixed points of elliptic elements / orbit images over BFS balls of word length 1–12, no prune);
  none gives 595.

**The pinned ball.** Words of length ≤ 22 in S, T, T⁻¹, built breadth-first from the identity in the generator order
S, T, T⁻¹, deduplicated in PSL(2) (exact sign normalisation), the frontier pruned after each layer to Im(g·i) > 10⁻⁴ —
exactly c² + d² < 10⁴ in the real embedding of ℤ[φ] — and capped at 400,000 (the cap never bites). This is the
breadth-first ball of the existing program `orbit.py`, rebuilt here in exact arithmetic; it has 247,039 elements
besides the identity, the same count `orbit.py` prints.

## Method (method 1: a ball of elliptic fixed points, their distance to the axis)

For each ball element g, with q₂ = c² + d², q₅ = c² + φcd + d²:
sinh d(g·i, axis) = |a² + b² − φq₂|/(2√φ) and sinh d(g·e^{iπ/5}, axis) = |a² + φab + b² − φq₅|/(2√φ sin(π/5)),
the numerators N₂, N₅ in ℤ[φ]. "On the axis" is the exact test N = 0; the minimum is an exact minimum of |N|; asinh at
50 digits. Distinct points by exact keys.

**Internal cross-checks (named):** determinants all exactly 1; the minimising points' distances recomputed by the
Möbius route (axis → imaginary axis), max deviation 4·10⁻⁴⁸; the reused float `orbit.py` gives order-2 minimum
0.2406059125283465 (float, at a translate) and the same 247,039 elements.

**Decimal rule.** A printed decimal ending in "…" is taken to agree when the computed value, truncated **or** rounded
half-up to the printed number of decimals, gives the printed digits; the output names which reading matched. The paper
uses both conventions — (5.25) prints √5 = 2.236067977500… (rounded), (11.10)'s sentence prints 0.402359478108525093…
(truncated; rounded would end …094).

## Reuse

- `geo.py` (sha256 `365a7265e3845c3e1ec7b2ea27d067890f2ab297525dd23237b7784f80c12aa3`) — read whole, copied unchanged to `reused/`, re-run (`reused/geo.out.txt`); its
  brute-force/closed-form distances from i to the axis (½ ln φ = 0.24060591252980172375) agree with `compute.py`. Its
  "(11.10) cosh value" line is the pre-correction form (CA-08b) and is not used.
- `orbit.py` (sha256 `8b8a7feb06febef40499a332553a2b6bc1740ca336f1044bd805daeaed3c7776`) — read whole, copied unchanged, re-run (`reused/orbit.out.txt`); it defines
  the pinned ball. `compute.py` imports neither.

## What a reader should not take from this program

- The orbit statement ("cone-free") is checked over the pinned ball only. The 595-point ball is not reconstructed, so
  this program says nothing about that ball as such — it checks the same two claims over a different, larger one.
- RC-05 (CANDIDATES 2026-11-23) proposes that the statement carry the ball bound; this program's result is consistent
  with RC-05's reading and does not decide its wording. RC-04 (the "any Hecke group" scope, q = 3) is leg b's, not
  this one.

## Addendum, 2026-11-23: the definitions from the lab's record

This section was added at the orchestrator's addendum `atlas-lean/computations/ADDENDUM-c2-pinned-definitions.md`
(sha256 `fe6f698f33275791…`, checked). The definition below was found in the lab's record by a lookup seat and
**pinned by the orchestrator after the fact; it is not on the page.** It is given in words, and this seat built it with
its own code; neither the lookup file nor the drafting-time programs were opened. The first return's text above is
kept as what it was. The pinned run, the verdict table and the summary line below are the addendum's.

**D1, the ball:** every element of G(5) of word length ≤ 15 in S, T, T⁻¹, modulo ±I, with no prune. "595" counts elliptic
*elements*, one per element, not distinct fixed points.

**Computed.** 67,356 elements including the identity (67,355 without it; the addendum gives 67,356 and does not say
whether the identity counts), of which **595 are elliptic** (|trace| < 2, decided by an exact sign test in ℤ[φ]). For
an elliptic g = [[a, b], [c, d]] the fixed point z has |z|² = −b/c and Im z = √(4 − t²)/(2|c|), so
sinh d(z, |w| = √φ) = |b + φc| / (√φ·√(4 − t²)). Its numerator b + φc lies in ℤ[φ], so "on the axis" is the exact test
b + φc = 0. None of the 595 is on the axis. The least distance is 0.2406059125298017237…, which is ½ ln φ. Cross-check:
at the minimiser the fixed point is recomputed as a complex root and its distance found by the Möbius route.

**Verdicts under D1:** cone-free REPRODUCES · 595 REPRODUCES (was NOT DETERMINED) · minimum REPRODUCES · strictly
positive REPRODUCES. The first return's ball (§11.4's, 299,432 distinct elliptic fixed points, the same minimum, none on
the axis) is still printed in `output.txt` as context.

## How to run

```
cd <repo>/computations/RA-055c/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

No input, no network. Python 3.14.4; mpmath 1.3.0 where imported; standard library otherwise.
Pinned run: `output.txt` (first line `Mon Nov 23 10:56:19 UTC 2026`); **measured wall-clock 1.54 s**.

## Verdict per printed value (from `output.txt`)

| printed value | printed | computed | verdict |
|---|---|---|---|
| l.1754-55 at q = 5 the axis is cone-free (D1 ball) | yes | 0 of 595 fixed points on the axis | REPRODUCES |
| l.1765 elliptic fixed points examined (D1) | 595 | 595 elliptic elements in 67,356 | REPRODUCES |
| l.1766 minimum distance to the axis (D1) | 0.2406059125298017 | 0.2406059125298017237489 | REPRODUCES (both) |
| l.1766 strictly positive (D1) | yes | b + phi c != 0 for all 595 | REPRODUCES |

**Summary line:** `RA-055c impl-a: 4 values · 4 reproduce · 0 differ · 0 undetermined`
