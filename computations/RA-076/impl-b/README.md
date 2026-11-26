# RA-076 · implementation B (method 2) — Proposition 7.6, the classification of threading traces

## Paper

*The Root Atlas of the Modular Neighborhood* — served source `Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256
`4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (checked with `shasum -a 256` before any program
was written, and again by the README builder); served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`,
sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (checked). Every line number is a
`B1-PUB.md` line.

## The printed claim

*B1-PUB.md l. 2377–2393, verbatim:*

> > **Proposition 7.6 (the classification of threading traces).** *Over $3 \le t \le 200$,
> > exhaustively, there are $33$ threading traces, distributed as follows.*
> >
> > | class | count | members |
> > |---|---|---|
> > | $t-2$ a square ($u^2+2$; contains Theorem 3.3's traces) | $14$ | $3, 6, 11, 18, 27, 38, 51, \ldots$ |
> > | $t+2$ a square (the $p=1$ branch) | $4$ | $7, 34, 47, 119$ |
> > | neither | $\mathbf{15}$ | $\mathbf{15}, \mathbf{39}, 43, 63, 70, 87, \ldots$ |
> >
> > *The class lying outside both families is the largest of the three: $15$ of $33$, against the
> > two families' $18$ combined.*
>
> *Verification.* The instrument was first run as a control over $3 \le t \le 40$, where it
> reproduced the independently computed threading set $\{3,6,7,11,15,18,27,34,38,39\}$ exactly,
> before being run over $3 \le t \le 200$ [App. A]. Inside the shorter window
> $3 \le t \le 40$ the two families account for $8$ of the $10$ threading traces; the count in
> Proposition 7.6 is the count over $3 \le t \le 200$ and is not the same statement.

## The quantities, and where each definition is pinned

- **threading trace** — a trace t carrying a class that threads the orbit of i; by Theorem 7.4 (l. 2320–2327)
  exactly the traces where (7.13) is solvable with b ≠ 0, equivalently (7.14): t² − 4 (t odd) or (t² − 4)/4
  (t even) a sum of two squares, equivalently no prime ≡ 3 (mod 4) dividing it to an odd power.
- **the three classes** — the table's rows: t − 2 a perfect square; t + 2 a perfect square; neither (the first two
  are disjoint, since two squares differing by 4 are 0 and 4).
- **the members printed with "…"** — compared as the printed prefix.

## Method

The two-squares criterion of Theorem 7.4 by trial-division factorisation, for every 3 ≤ t ≤ 200; no search over
(s, b) and no matrix. The condition b ≠ 0 is free here: q is never a perfect square in the range (asserted), so every
representation has both coordinates non-zero (for odd t, the even one is the 2b). Internal cross-check (asserted at
all 198 traces): Jacobi's count r₂(q) = 4(d₁(q) − d₃(q)) by divisor enumeration — an independent route to "q is a
sum of two squares" — is positive exactly at the threading traces. The 33 threading traces are then split into the
three classes and counted.

## What a reader should not take from this program

It establishes which traces satisfy the criterion; it does not count classes at a trace, and it does not construct
the symmetric representatives (that is RA-075's method). Example 7.7 (l. 2398–2411) lies outside this leg's lines.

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
cd <repo>/computations/RA-076/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

No input, no network, no randomness. Python 3.14.4 standard library.

## The pinned run

`output.txt` is the whole output of the run reported here: started Mon Nov 23 10:35:45 UTC 2026 (`date -u`), under `nice -n 10`,
wall-clock **0.063 s** (measured by the shell around the run; last line of `output.txt`).
`compute.py` sha256 `27e4aeb049b115e4c1ac40df6765bc2381297ac0324fcabaff44cbe9395793c9`; `output.txt` sha256 `27cf9c3d079a02028aa33f8ef11f9d37345d325f4bd3b9622f813af67df5bee7`.

## Verdict per printed value (cut from `output.txt`, 12 rows)

| value | printed | computed | verdict |
|---|---|---|---|
| threading traces over 3 <= t <= 200 | 33 | 33 | REPRODUCES |
| class "t - 2 a square": count | 14 | 14 | REPRODUCES |
| class "t - 2 a square": first members | 3, 6, 11, 18, 27, 38, 51, ... | 3, 6, 11, 18, 27, 38, 51, ... | REPRODUCES |
| class "t + 2 a square": count | 4 | 4 | REPRODUCES |
| class "t + 2 a square": members | 7, 34, 47, 119 | 7, 34, 47, 119 | REPRODUCES |
| class "neither": count | 15 | 15 | REPRODUCES |
| class "neither": first members | 15, 39, 43, 63, 70, 87, ... | 15, 39, 43, 63, 70, 87, ... | REPRODUCES |
| the two families combined | 18 | 18 | REPRODUCES |
| "neither" is the largest of the three classes | largest | largest | REPRODUCES |
| control 3 <= t <= 40: the threading set | {3,6,7,11,15,18,27,34,38,39} | {3,6,7,11,15,18,27,34,38,39} | REPRODUCES |
| inside 3 <= t <= 40: threading traces | 10 | 10 | REPRODUCES |
| inside 3 <= t <= 40: of them in the two families | 8 | 8 | REPRODUCES |

**Summary line:** `RA-076 impl-b: 12 values · 12 reproduce · 0 differ · 0 undetermined`
