# RA-029 · implementation A (seat c1a, family C1, side a — method 1)

**Paper.** *The Root Atlas of the Modular Neighborhood*, served edition. Source of truth
`Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`;
served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).
Line numbers are `B1-PUB.md` lines. Brief: `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md`
(sha256 `e2e79a6b…ffa59e`, checked).

## The printed claim (quoted exactly, lines 984–1021)

```text
## 3.4 Level-relativity, and the multiplicity of admissible levels

A square root of a trace-$t$ element has trace $s$ with

$$s^2 - 2 \;=\; t, \qquad\text{hence}\qquad s^2 \;=\; t + 2; \tag{3.36}$$

and an Atkin–Lehner coset at an exact divisor $Q \,\|\, N$ has trace set $\sqrt Q\cdot\mathbb Z$
[7]. The levels at which a square root of a trace-$t$ element can live therefore solve the
*trace equation*

$$Q\,n^2 \;=\; t + 2, \qquad Q, n \in \mathbb Z_{>0}. \tag{3.37}$$

Nothing forces $Q$ to be squarefree, and nothing forces the solution to be unique.

> **Proposition 3.9 (multiplicity at trace 6).** *Over the range $Q \le 500$, $n \le 59$ the
> trace equation (3.37) has the unique solution $(Q,n) = (5,1)$ at $t = 3$, and exactly two
> solutions at $t = 6$, namely $(Q,n) = (2,2)$ and $(Q,n) = (8,1)$. Both of the latter are
> realised by group elements: a search over levels $N \le 60$, exact divisors $Q \,\|\, N$ and
> matrix entries of absolute value at most $12$ — exhaustive over that box — returns six
> witnesses, four at $Q = 2$ with fixed form of content $2$ and two at $Q = 8$ with fixed form
> of content $1$. Explicitly, at $Q = 8$:*
> $$A \;=\; \begin{pmatrix} 8 & -1 \\ 8 & 0\end{pmatrix}, \qquad \det A \;=\; 8, \tag{3.38}$$
> $$A^2 \;=\; \begin{pmatrix} 56 & -8 \\ 64 & -8\end{pmatrix}, \qquad
> \tfrac18 A^2 \;=\; \begin{pmatrix} 7 & -1 \\ 8 & -1\end{pmatrix} \in \Gamma_0(8), \tag{3.39}$$
> *of determinant $1$ and trace $6$, with fixed-point form $(8,-8,1)$ of discriminant $32$ and
> content $\mathbf 1$.*

*Verification.* The instrument shares no code with the one used for Theorem 3.3: determinant,
product, trace, the fixed-point form and the exact-divisor test are separately implemented.
It was run first as a control at $t = 3$, where it reproduced the unique solution $(5,1)$ and
the associated witness

$$A \;=\; \begin{pmatrix} 5 & -1 \\ 5 & 0\end{pmatrix}, \qquad
\tfrac15 A^2 \;=\; \begin{pmatrix} 4 & -1 \\ 5 & -1\end{pmatrix} \in \Gamma_0(5) \tag{3.40}$$

with fixed form $(5,-5,1)$ of content $1$, before being run at $t = 6$; $10$
checks, $10$ pass, $0$ fail [App. A]. The search box is a recall bound, not a sample: the
enumeration is exhaustive inside it and silent outside it.
```

## The quantities, and where they are pinned

The trace equation (3.37) Q n² = t + 2 over the printed box. A "witness" is an element realising a solution: an
integer matrix A with an Atkin–Lehner shape at some level N ≤ 60 and exact divisor Q ‖ N (Q | a, Q | d, N | c,
det A = Q, l. 990–991 "an Atkin–Lehner coset at an exact divisor Q ‖ N"), entries in [−12, 12], whose normalised
square A²/Q has trace t; "fixed form" is the fixed-point form of A²/Q, as (3.39) shows. **The paper does not say
what counts as one witness** — A and −A give the same element modulo ±1, A may be admissible at several N, the box
bounds A and not A²/Q. **The definition used for the verdict is pinned by the orchestrator after the fact from the
lab's record** (`atlas-lean/computations/ADDENDUM-c1-witness-levels.md`, sha256 `eb4e6d21b9a48d33…`, checked) and is
not on the page: one witness is one **level pair (N, Q)**, 2 ≤ N ≤ 60, Q ‖ N, Q ≥ 2, at which some
A = ((Q·a, b), (N·c, Q·d)) exists with the **parameters** a, b, c, d in [−12, 12] (the bound is on the parameters,
not on A's entries), Q·a·d − (N/Q)·b·c = 1, Q·(a + d)² = t + 2 = 8, and A²/Q integral of determinant 1, trace ±6.

## Method

Literal enumeration of (Q, n) over Q ≤ 500, n ≤ 59 at t = 3 and t = 6, re-run over all positive (Q, n) (they are
bounded by Q n² ≤ 8). The group search: all 25⁴ = 390,625 integer matrices with entries in [−12, 12], each tested
for an Atkin–Lehner shape at some N ≤ 60, Q ‖ N, and for A²/Q of trace 3 or 6 with determinant 1 in Γ₀(N); every
hit is printed with its fixed form and content. The witness count is printed under seven readings of this
program's own (none gives the print), and then under the pinned definition: every (N, Q) and every parameter
quadruple in [−12, 12]⁴ is enumerated, and for each level the program lists the admissible A, the distinct A²/Q,
and the content of the fixed-point form of A²/Q **for every admissible A** (so the result does not depend on which
A a loop finds first). (3.38)–(3.40) are multiplied out exactly.

## Verdicts (from `output.txt`)

**RA-029 impl-a: 25 values · 24 reproduce · 0 differ · 1 undetermined.**

- (3.37): the unique solution (5, 1) at t = 3; exactly two, (2, 2) and (8, 1), at t = 6 — **REPRODUCES** 2/2.
- Both realised by group elements; in the entry-box search every Q = 2 matrix has fixed form of content 2, every
  Q = 8 matrix content 1 — **REPRODUCES** 3/3.
- (3.38)–(3.39): det A = 8, A in the search set, A² = ((56, −8), (64, −8)), A²/8 = ((7, −1), (8, −1)) ∈ Γ₀(8),
  det 1, trace 6, fixed form (8, −8, 1), discriminant 32, content 1 — **REPRODUCES** 9/9.
- (3.40) control: A in the search set at t = 3, A²/5 = ((4, −1), (5, −1)) ∈ Γ₀(5), det 1, fixed form (5, −5, 1),
  content 1 — **REPRODUCES** 5/5.
- **"six witnesses, four at Q = 2 … and two at Q = 8", under the pinned definition — REPRODUCES 5/5.** Six levels:
  Q = 2 at N = 2, 14, 34, 46 and Q = 8 at N = 8, 56, carrying 36, 24, 8, 16 and 16, 16 admissible A and
  18, 12, 4, 8 and 8, 8 distinct A²/Q; **46 distinct A²/Q between them** (the levels share some: an A admissible at
  N = 14 is also admissible at N = 2 when 7c stays inside [−12, 12]). **Content: the same for EVERY admissible A at
  each level** — 2 at all four Q = 2 levels, 1 at both Q = 8 levels — so the page's "with fixed form of content 2 /
  1" holds of the levels, not merely of a first-found matrix. Before the pin, this program's own seven readings gave
  (20, 8), (20, 8), (10, 4), (10, 4), (5, 2), (5, 2), (6, 4), none of them (4, 2). The pinned definition differs in
  two choices: it counts LEVELS, and it bounds the PARAMETERS rather than the entries. A reader cannot recover that
  definition from l. 1001–1004 as printed; whether the page should state it is the orchestrator's call.
- "10 checks, 10 pass, 0 fail": **NOT DETERMINED** — a record of the original instrument.
- **RC-12** (`CANDIDATES-root-atlas-2026-11-23.md`): agreed — the solution sets over the printed box equal those
  over all positive (Q, n) (asserted); the range is idle.

## What this program does not check

It does not use the divisors of t + 2 (side b's method). The witness definition is the record's, pinned by the
orchestrator; the program does not show that the page intends it. The sentence after the proposition (l. 1023–1025, the descent of a content-1 class) is outside
the leg's lines.

## Reused and written files

- `formlib.py` (sha256 `6beeaec86c43ba658160e083db34c0eb46a9d3b0b6e1ad2b86a61066b2b406c6`) — written in this seat: exact reduction theory of binary quadratic
  forms (reduced indefinite forms, the cycle operator ρ, the cycles as proper classes, reduction of an arbitrary
  form with its transforming matrix, the cycle automorph, positive definite reduced forms, the form ↔ matrix
  correspondence M = ((a,b),(c,d)) ↔ (c, d − a, −b), R/L factorisation of positive matrices). Integers only:
  every comparison with √D is made by squaring. The same file, byte for byte, sits in every family-C1 impl-a
  folder that uses it.
- **Reuse.** `descent.py` (sha256 `f9a174b89e7ff5578e1e995a91e55e5520a3aad7e12abdbb1f7ac2f7e07b22ba`) was read whole and
  not reused: it implements Theorem 3.6 (b) over 3 ≤ t ≤ 200, not the trace-equation enumeration or the
  Atkin–Lehner box search, which are written fresh here.

## How to run

```
cd <repo>/computations/RA-029/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I -B compute.py
```

No network, no input, no randomness; Python 3.14.4, standard library only. `compute.py` puts its own folder on
`sys.path` and imports the module(s) beside it. **Measured run:** 0.132 s wall-clock, started Mon Nov 23 11:16:28 UTC 2026 (the whole of
`output.txt` is that run: first line the command and the `date -u` stamp, last line the wall-clock seconds).

## Files and digests

- `compute.py` — sha256 `5c2b8078d65ecf0beec22098d1291b51c12a78d6e0fd71da02f87d1e2d2f3b96`
- `formlib.py` — sha256 `6beeaec86c43ba658160e083db34c0eb46a9d3b0b6e1ad2b86a61066b2b406c6`
- `output.txt` — sha256 `ec3d8f26da52b862e354cf6fe67a6b644af1772a7b9e8ce7f584dec4374f643e`

*Two hands, two methods; this is hand A. REPRODUCED is the word only where both agree with the page.*
