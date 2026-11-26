# RA-075 · implementation B (method 2) — §7.2 (7.16), the threading classes at t = 7 and t = 34

## Paper

*The Root Atlas of the Modular Neighborhood* — served source `Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256
`4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (checked with `shasum -a 256` before any program
was written, and again by the README builder); served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`,
sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (checked). Every line number is a
`B1-PUB.md` line.

## The printed claim

*B1-PUB.md l. 2357–2375, verbatim:*

> The second construction of §3 — the degenerate branch $p = 1$ of Remark 3.2, where $t+2 = n^2$
> and the class of $N^2$ is already a square inside $\mathrm{PSL}(2,\mathbb Z)$ — stands in a
> different relation to the criterion. There
>
> $$t^2 - 4 \;=\; (t-2)\,n^2, \tag{7.16}$$
>
> a square factor times $t-2$. At $t = 7$ and $t = 34$ the criterion is met, and the threading
> there is *only* of this kind: the threading classes are the squares of the trace-$3$ and
> trace-$6$ classes, produced here by the level-selection identity (3.11) and identified
> independently, at word level, as $(LR)^2$ and $(L^2R^2)^2$ — in the letters
> $R = \left(\begin{smallmatrix}1&1\\0&1\end{smallmatrix}\right)$ and
> $L = \left(\begin{smallmatrix}1&0\\1&1\end{smallmatrix}\right)$ of the classical cutting-sequence
> words, used in §7.2 and §8.2 only and not to be confused with the $R = TS$ of §5 — the trace-$3$
> and trace-$6$ geodesics traversed twice [App. A].
>
> Neither family is a mechanism for threading. There is one criterion, Theorem 7.4, and each
> family is a way in which that criterion is already accounted for; the question of a *third
> mechanism* does not arise, because there is no first or second one for it to stand beside. What
> the two families do not do is exhaust the criterion.

## The quantities, and where each definition is pinned

- **threads the orbit of i** — l. 2209–2211; by Theorem 7.1 (l. 2236–2247) equivalent to (iii), the class contains a
  symmetric matrix, and to (ii), [M] = [M⁻¹].
- **the criterion** — Theorem 7.4 (7.13): t² − 4 = s² + (2b)², b ≠ 0; by (7.12) the same as a symmetric matrix of
  trace t existing.
- **"the squares of the trace-3 and trace-6 classes"** — at t = 7 the square of the (single) trace-3 class; at
  t = 34 the printed word identification "(L²R²)²" pins it to the square of the **reciprocal** trace-6 class
  (R²L²). The squares of the other two trace-6 classes, (R⁴L)² and (RL⁴)², are trace-34 classes that do not
  thread (computed). R = [[1,1],[0,1]], L = [[1,0],[1,1]] as at l. 2367–2368.

## Method

All symmetric matrices of trace t (a(t − a) − b² = 1, finite) are listed — four at t = 7, four at t = 34 — and each
is reduced to its canonical R/L class (the core). The threading classes are the classes so reached: one at t = 7
(LRLR) and one at t = 34 (LLRRLLRR). They are compared with the classes of A² for A the trace-3 class and B² for B
the reciprocal trace-6 class, each squared as a matrix and reduced the same way, and with the printed words (LR)²
and (L²R²)², multiplied out and reduced. Internal cross-check (asserted): Thm 7.1(ii), evaluated on every class at
t = 7 (3 classes) and t = 34 (19 classes), names exactly the same classes as (iii).

## What a reader should not take from this program

It does not reach the threading classes through the level-selection identity (3.11), and it does not treat the
cutting-sequence reading of the words beyond multiplying them out. It covers t = 7 and t = 34 only.

## Reuse

Side b reads no existing program, and none was read. Nothing is reused. The block between the `core` markers in
`compute.py` is this seat's own and is identical in all nine C1 impl-b programs (sha256 of the block
`0806f4bf8ad88a5a5659154ced985e533bcd5659b36d5d4574993a513eaf856e`): SL(2,ℤ) matrix arithmetic; the S/T word of a matrix by the Euclidean algorithm on its first
column (its reconstruction asserted on every call); free and cyclic reduction in PSL(2,ℤ) = ℤ/2 ∗ ℤ/3 with
U = TS; the reading of a cyclically reduced word (U^e₁S)…(U^eₖS) as an R/L word (US = R, U⁻¹S = L in PSL(2,ℤ));
the least rotation as canonical key; the exhaustive enumeration of trace-t matrices in a box. No binary quadratic
form is reduced anywhere in the core.

## How to run

```
cd <repo>/computations/RA-075/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

No input, no network, no randomness. Python 3.14.4 standard library.

## The pinned run

`output.txt` is the whole output of the run reported here: started Mon Nov 23 10:35:28 UTC 2026 (`date -u`), under `nice -n 10`,
wall-clock **0.088 s** (measured by the shell around the run; last line of `output.txt`).
`compute.py` sha256 `35f244eea319c1296119ce2f83e3d585a5901a7e8071cb81b5a588a74db4d411`; `output.txt` sha256 `54019d8dc172742255d9ec79148d01d59228eeb729fef3975d53395ebd6d9ebf`.

## Verdict per printed value (cut from `output.txt`, 11 rows)

| value | printed | computed | verdict |
|---|---|---|---|
| t=7: t + 2 a square, n | 3 | 3 | REPRODUCES |
| t=7: (7.16) t^2 - 4 = (t - 2) n^2 | 45 = 5*9 | 45 = 5*9 | REPRODUCES |
| t=7: the criterion (a symmetric matrix of trace t) is met | met | met | REPRODUCES |
| t=34: t + 2 a square, n | 6 | 6 | REPRODUCES |
| t=34: (7.16) t^2 - 4 = (t - 2) n^2 | 1152 = 32*36 | 1152 = 32*36 | REPRODUCES |
| t=34: the criterion (a symmetric matrix of trace t) is met | met | met | REPRODUCES |
| t=7: the threading classes are the squares of the trace-3 classes | squares of trace-3 | squares of trace-3 ['LRLR'] | REPRODUCES |
| t=7: at word level (LR)^2 | (LR)^2 -> LRLR | (LR)^2 -> LRLR | REPRODUCES |
| t=34: the threading classes are the squares of the trace-6 class | squares of trace-6 | squares of reciprocal trace-6 ['LLRRLLRR'] | REPRODUCES |
| t=34: at word level (L^2R^2)^2 | (L^2R^2)^2 -> LLRRLLRR | (L^2R^2)^2 -> LLRRLLRR | REPRODUCES |
| threading at t=7, 34 is only of this kind (no other threading class) | only | only | REPRODUCES |

**Summary line:** `RA-075 impl-b: 11 values · 11 reproduce · 0 differ · 0 undetermined`
