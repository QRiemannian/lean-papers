# RA-075 · implementation A (seat c1a, family C1, side a — method 1)

**Paper.** *The Root Atlas of the Modular Neighborhood*, served edition. Source of truth
`Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`;
served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).
Line numbers are `B1-PUB.md` lines. Brief: `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md`
(sha256 `e2e79a6b…ffa59e`, checked).

## The printed claim (quoted exactly, lines 2357–2375)

```text
The second construction of §3 — the degenerate branch $p = 1$ of Remark 3.2, where $t+2 = n^2$
and the class of $N^2$ is already a square inside $\mathrm{PSL}(2,\mathbb Z)$ — stands in a
different relation to the criterion. There

$$t^2 - 4 \;=\; (t-2)\,n^2, \tag{7.16}$$

a square factor times $t-2$. At $t = 7$ and $t = 34$ the criterion is met, and the threading
there is *only* of this kind: the threading classes are the squares of the trace-$3$ and
trace-$6$ classes, produced here by the level-selection identity (3.11) and identified
independently, at word level, as $(LR)^2$ and $(L^2R^2)^2$ — in the letters
$R = \left(\begin{smallmatrix}1&1\\0&1\end{smallmatrix}\right)$ and
$L = \left(\begin{smallmatrix}1&0\\1&1\end{smallmatrix}\right)$ of the classical cutting-sequence
words, used in §7.2 and §8.2 only and not to be confused with the $R = TS$ of §5 — the trace-$3$
and trace-$6$ geodesics traversed twice [App. A].

Neither family is a mechanism for threading. There is one criterion, Theorem 7.4, and each
family is a way in which that criterion is already accounted for; the question of a *third
mechanism* does not arise, because there is no first or second one for it to stand beside. What
the two families do not do is exhaust the criterion.
```

## The quantities, and where they are pinned

"Threads the orbit of i" (§7.1, l. 2209–2211), decided through Theorem 7.1 (iii): the class contains a symmetric
matrix. "The criterion" is Theorem 7.4 (l. 2320–2328). "The threading there is only of this kind: the threading
classes are the squares of the trace-3 and trace-6 classes" is read as: at t = 7 the set of threading classes is
exactly {[A²]} with [A] a class of trace 3, and at t = 34 exactly {[B²]} with [B] a class of trace 6 — and the
words identify A and B as LR and L²R² (written (LR)², (L²R²)² in the print; L²R² and R²L² are the same cyclic
word). "Produced … by the level-selection identity (3.11)": the p = 1 branch, t + 2 = 1·n² (Remark 3.2, l. 771–775; l. 2357).

## Method

All classes of trace 7 (3) and trace 34 (19) as cycles of reduced forms; a class threads when its cycle carries a
form (A, B, −A), cross-checked against "class = inverse class" (Thm 7.1 (ii)). For each threading class, going
once round the cycle gives the generator G of the axis stabiliser; |tr G| = s and M = ±G^k are found by
multiplying out, and G's class is located among the classes of trace s. The RL word of the threading class is
asserted to be the k-th power of the root's word. (LR)² and (L²R²)² are multiplied out and located.

## Verdicts (from `output.txt`)

**RA-075 impl-a: 17 values · 17 reproduce · 0 differ · 0 undetermined.**

- (7.16): 45 = 5·3², 1152 = 32·6²; the level of (3.4) is p = 1 at both — **REPRODUCES** 4/4.
- t = 7: the criterion is met; exactly one threading class (content 3, word LRLR), the square of the trace-3
  class LR — **REPRODUCES** 4/4. t = 34: the criterion is met; exactly one threading class out of 19 (content 12,
  word L²R²L²R²), the square of the reciprocal trace-6 class L²R² — **REPRODUCES** 4/4. (The square of the
  non-reciprocal trace-6 class, (LR⁴)², is also a trace-34 class; it does not thread.)
- (LR)² = ((2, 3), (3, 5)), trace 7; (L²R²)² = ((5, 12), (12, 29)), trace 34; both symmetric and in the
  threading class; s² − 2 = 7, 34 — **REPRODUCES** 5/5.
- No correction candidate touches these lines.

## What this program does not check

It does not enumerate symmetric matrices directly or walk Thm 7.1 (iii) through SL(2,ℤ) matrices (side b's
method); it does not check the claim "Neither family is a mechanism" (l. 2368–2375 is interpretation, not a value).

## Reused and written files

- `formlib.py` (sha256 `6beeaec86c43ba658160e083db34c0eb46a9d3b0b6e1ad2b86a61066b2b406c6`) — written in this seat: exact reduction theory of binary quadratic
  forms (reduced indefinite forms, the cycle operator ρ, the cycles as proper classes, reduction of an arbitrary
  form with its transforming matrix, the cycle automorph, positive definite reduced forms, the form ↔ matrix
  correspondence M = ((a,b),(c,d)) ↔ (c, d − a, −b), R/L factorisation of positive matrices). Integers only:
  every comparison with √D is made by squaring. The same file, byte for byte, sits in every family-C1 impl-a
  folder that uses it.
- **Reuse.** `thread.py` (sha256 `cb3fca3137e11c3be8befc317ca29faccd6ea9a4be780f93c4ce8ba4ac7f0eb3`) was read whole; its
  search decides threading per trace, not per class, so the class-level search here is written fresh.

## How to run

```
cd <repo>/computations/RA-075/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I -B compute.py
```

No network, no input, no randomness; Python 3.14.4, standard library only. `compute.py` puts its own folder on
`sys.path` and imports the module(s) beside it. **Measured run:** 0.04 s wall-clock, started Mon Nov 23 10:38:10 UTC 2026 (the whole of
`output.txt` is that run: first line the command and the `date -u` stamp, last line the wall-clock seconds).

## Files and digests

- `compute.py` — sha256 `635cff071caa6e19d84c13146d7a80d782329504670d192f2792bcb58c203228`
- `formlib.py` — sha256 `6beeaec86c43ba658160e083db34c0eb46a9d3b0b6e1ad2b86a61066b2b406c6`
- `output.txt` — sha256 `e245ce193d79af073e852d4fe66a5a8178852591b682fce83468a7aa59224058`

*Two hands, two methods; this is hand A. REPRODUCED is the word only where both agree with the page.*
