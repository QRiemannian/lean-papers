# RA-029 · implementation B (method 2) — Proposition 3.9, the trace equation at t = 3 and t = 6

## Paper

*The Root Atlas of the Modular Neighborhood* — served source `Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256
`4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (checked with `shasum -a 256` before any program
was written, and again by the README builder); served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`,
sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (checked). Every line number is a
`B1-PUB.md` line.

## The printed claim

*B1-PUB.md l. 986–1021, verbatim:*

> A square root of a trace-$t$ element has trace $s$ with
>
> $$s^2 - 2 \;=\; t, \qquad\text{hence}\qquad s^2 \;=\; t + 2; \tag{3.36}$$
>
> and an Atkin–Lehner coset at an exact divisor $Q \,\|\, N$ has trace set $\sqrt Q\cdot\mathbb Z$
> [7]. The levels at which a square root of a trace-$t$ element can live therefore solve the
> *trace equation*
>
> $$Q\,n^2 \;=\; t + 2, \qquad Q, n \in \mathbb Z_{>0}. \tag{3.37}$$
>
> Nothing forces $Q$ to be squarefree, and nothing forces the solution to be unique.
>
> > **Proposition 3.9 (multiplicity at trace 6).** *Over the range $Q \le 500$, $n \le 59$ the
> > trace equation (3.37) has the unique solution $(Q,n) = (5,1)$ at $t = 3$, and exactly two
> > solutions at $t = 6$, namely $(Q,n) = (2,2)$ and $(Q,n) = (8,1)$. Both of the latter are
> > realised by group elements: a search over levels $N \le 60$, exact divisors $Q \,\|\, N$ and
> > matrix entries of absolute value at most $12$ — exhaustive over that box — returns six
> > witnesses, four at $Q = 2$ with fixed form of content $2$ and two at $Q = 8$ with fixed form
> > of content $1$. Explicitly, at $Q = 8$:*
> > $$A \;=\; \begin{pmatrix} 8 & -1 \\ 8 & 0\end{pmatrix}, \qquad \det A \;=\; 8, \tag{3.38}$$
> > $$A^2 \;=\; \begin{pmatrix} 56 & -8 \\ 64 & -8\end{pmatrix}, \qquad
> > \tfrac18 A^2 \;=\; \begin{pmatrix} 7 & -1 \\ 8 & -1\end{pmatrix} \in \Gamma_0(8), \tag{3.39}$$
> > *of determinant $1$ and trace $6$, with fixed-point form $(8,-8,1)$ of discriminant $32$ and
> > content $\mathbf 1$.*
>
> *Verification.* The instrument shares no code with the one used for Theorem 3.3: determinant,
> product, trace, the fixed-point form and the exact-divisor test are separately implemented.
> It was run first as a control at $t = 3$, where it reproduced the unique solution $(5,1)$ and
> the associated witness
>
> $$A \;=\; \begin{pmatrix} 5 & -1 \\ 5 & 0\end{pmatrix}, \qquad
> \tfrac15 A^2 \;=\; \begin{pmatrix} 4 & -1 \\ 5 & -1\end{pmatrix} \in \Gamma_0(5) \tag{3.40}$$
>
> with fixed form $(5,-5,1)$ of content $1$, before being run at $t = 6$; $10$
> checks, $10$ pass, $0$ fail [App. A]. The search box is a recall bound, not a sample: the
> enumeration is exhaustive inside it and silent outside it.

## The quantities, and where each definition is pinned

- **the trace equation** — (3.37), l. 994: Qn² = t + 2, Q, n positive integers.
- **Atkin–Lehner element at Q ∥ N** — l. 735–737 and the witness shape (3.38)–(3.40): A = [[Qx, y], [Nz, Qw]] with
  det A = Q; A²/Q ∈ Γ₀(N).
- **fixed-point form and content** — (3.3), l. 746, and l. 749–750.
- **"witness"** in "six witnesses, four at Q = 2 … and two at Q = 8" — not defined on the page. **Pinned from the
  lab's record by the orchestrator after the fact** (`atlas-lean/computations/ADDENDUM-c1-witness-levels.md`, sha256
  `eb4e6d21b9a48d3380cb1305b3e0dd6c213654d9ea5621983b5587aa2528601b`, checked): one witness is one **level pair**
  (N, Q), 2 ≤ N ≤ 60, Q ∥ N, Q ≥ 2, carrying at least one A = ((Q·a, b), (N·c, Q·d)) with the **parameters**
  a, b, c, d ∈ [−12, 12], Q·a·d − (N/Q)·b·c = 1 (det A = Q), Q(a + d)² = t + 2 at t = 6, and A²/Q an integer matrix
  of determinant 1 and trace ±6. The record attaches to a level the content of the first A found; this program
  reports the content of **every** admissible A.

## Method

The divisors of t + 2: n runs over the integers with n² ∣ t + 2, and Q = (t + 2)/n²; the printed range Q ≤ 500,
n ≤ 59 is then applied as a filter. Internal cross-check (asserted): the number of such n equals ∏(⌊e/2⌋ + 1) over
the factorisation of t + 2. The explicit witnesses (3.38)–(3.40) are checked in exact integer matrix arithmetic:
the Atkin–Lehner shape at Q = 8 ∥ N = 8 and Q = 5 ∥ N = 5, A², A²/Q, membership in Γ₀(N), determinant, trace, the
fixed-point form, its discriminant and content.

The full positive solution sets are {(5, 1)} at t = 3 and {(2, 2), (8, 1)} at t = 6 — the same as inside the printed
box. This agrees with correction candidate **RC-12** (`atlas-lean/CANDIDATES-root-atlas-2026-11-23.md`): the range
is idle, the statement understated rather than wrong. No value here differs from the print.

## The witness levels (added 2026-11-23 at the orchestrator's addendum)

The first return left the three witness cells NOT DETERMINED: in a box on matrix *entries* ≤ 12, no reading of
"witness" gave 4 and 2 (20 / 20 / 10 matrices at Q = 2, 8 / 8 / 4 at Q = 8). Under the pinned definition (a bound on
the *parameters*, a witness = a level), `witness_levels()` enumerates, for each N ≤ 60 and each (Q, n) from the
divisor solutions of (3.37) at t = 6 — Q(a + d)² = 8 forces (Q, |a + d|) ∈ {(2, 2), (8, 1)}, so no other Q can
carry a witness — every admissible (a, b, c, d), asserting det A = Q, the integrality of A²/Q, det 1 and trace ±6.

| level (N, Q) | admissible A | contents over every A | distinct A²/Q |
|---|---|---|---|
| (2, 2) | 36 | {2} | 18 |
| (14, 2) | 24 | {2} | 12 |
| (34, 2) | 8 | {2} | 4 |
| (46, 2) | 16 | {2} | 8 |
| (8, 8) | 16 | {1} | 8 |
| (56, 8) | 16 | {1} | 8 |

**Six levels: four at Q = 2 (N = 2, 14, 34, 46), two at Q = 8 (N = 8, 56)** — the printed 6, 4 and 2, and the
record's N lists, reproduce. The six levels carry **46 distinct matrices A²/Q** between them (58 counted level by
level; some A²/Q occur at more than one level). **The content is the same for every admissible A at every level**
(2 at each Q = 2 level, 1 at each Q = 8 level), so "with fixed form of content 2 / content 1" holds of each level
whatever the loop order. The N lists are the record's, not the page's; they are compared because the addendum
names them. The (3.38) witness A = [[8, −1], [8, 0]] is the parameter choice (a, b, c, d) = (1, −1, 1, 0) at (8, 8).

## What a reader should not take from this program

The witness count rests on a definition taken from the lab's record, not from the page; a reader of the page alone
cannot recover it (the entry-bound readings give 20 and 8, not 4 and 2). It does not compute the earlier
instrument's "10 checks" (NOT DETERMINED). The sentence at l. 1023–1025 lies outside this leg's lines.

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
cd <repo>/computations/RA-029/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

No input, no network, no randomness. Python 3.14.4 standard library.

## The pinned run

`output.txt` is the whole output of the run reported here: started Mon Nov 23 11:16:20 UTC 2026 (`date -u`), under `nice -n 10`,
wall-clock **0.031 s** (measured by the shell around the run; last line of `output.txt`).
`compute.py` sha256 `acb1b61d264a8e32bed79582720c083d36b3ca19fcb2a5a088a0980266c4bba9`; `output.txt` sha256 `adfa948ddf6e9389245b6653e820859701335c05c65eb8a4db9e292db78cb605`.

## Verdict per printed value (cut from `output.txt`, 25 rows)

| value | printed | computed | verdict |
|---|---|---|---|
| t = 3: the solutions in range (unique) | [(5, 1)] | [(5, 1)] | REPRODUCES |
| t = 6: the solutions in range (exactly two) | [(2, 2), (8, 1)] | [(2, 2), (8, 1)] | REPRODUCES |
| witness levels (N, Q) in the box  [definition pinned from the record] | 6 | 6 | REPRODUCES |
| levels at Q = 2 | 4 | 4 | REPRODUCES |
| levels at Q = 2: N | 2, 14, 34, 46 (record) | 2, 14, 34, 46 (record) | REPRODUCES |
| Q = 2: fixed form content 2 (every admissible A) | [2] | [2] | REPRODUCES |
| levels at Q = 8 | 2 | 2 | REPRODUCES |
| levels at Q = 8: N | 8, 56 (record) | 8, 56 (record) | REPRODUCES |
| Q = 8: fixed form content 1 (every admissible A) | [1] | [1] | REPRODUCES |
| (3.38) det A, A = [[8,-1],[8,0]] | 8 | 8 | REPRODUCES |
| (3.38) A is an Atkin-Lehner element at Q = 8 \|\| N = 8 | yes | yes | REPRODUCES |
| (3.39) A^2 | ((56, -8), (64, -8)) | ((56, -8), (64, -8)) | REPRODUCES |
| (3.39) A^2 / 8 | ((7, -1), (8, -1)) | ((7, -1), (8, -1)) | REPRODUCES |
| (3.39) A^2/8 in Gamma0(8) (lower-left = 0 mod 8) | yes | yes | REPRODUCES |
| (3.39) det(A^2/8) | 1 | 1 | REPRODUCES |
| (3.39) trace(A^2/8) | 6 | 6 | REPRODUCES |
| (3.39) fixed-point form (c, d - a, -b) | (8, -8, 1) | (8, -8, 1) | REPRODUCES |
| (3.39) its discriminant | 32 | 32 | REPRODUCES |
| (3.39) its content | 1 | 1 | REPRODUCES |
| (3.40) A = [[5,-1],[5,0]]: Atkin-Lehner at Q = 5 \|\| N = 5 | yes | yes | REPRODUCES |
| (3.40) A^2 / 5 | ((4, -1), (5, -1)) | ((4, -1), (5, -1)) | REPRODUCES |
| (3.40) A^2/5 in Gamma0(5), det 1, trace 3 | yes | yes | REPRODUCES |
| (3.40) fixed-point form | (5, -5, 1) | (5, -5, 1) | REPRODUCES |
| (3.40) its content | 1 | 1 | REPRODUCES |
| "10 checks, 10 pass, 0 fail" (l. 1019-1020) | 10 / 10 / 0 | — | NOT DETERMINED (a count of the earlier instrument's own checks) |

**Summary line:** `RA-029 impl-b: 25 values · 24 reproduce · 0 differ · 1 undetermined`
