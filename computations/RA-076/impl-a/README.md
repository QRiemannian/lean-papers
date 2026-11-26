# RA-076 · implementation A (seat c1a, family C1, side a — method 1)

**Paper.** *The Root Atlas of the Modular Neighborhood*, served edition. Source of truth
`Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`;
served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).
Line numbers are `B1-PUB.md` lines. Brief: `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md`
(sha256 `e2e79a6b…ffa59e`, checked).

## The printed claim (quoted exactly, lines 2377–2393)

```text
> **Proposition 7.6 (the classification of threading traces).** *Over $3 \le t \le 200$,
> exhaustively, there are $33$ threading traces, distributed as follows.*
>
> | class | count | members |
> |---|---|---|
> | $t-2$ a square ($u^2+2$; contains Theorem 3.3's traces) | $14$ | $3, 6, 11, 18, 27, 38, 51, \ldots$ |
> | $t+2$ a square (the $p=1$ branch) | $4$ | $7, 34, 47, 119$ |
> | neither | $\mathbf{15}$ | $\mathbf{15}, \mathbf{39}, 43, 63, 70, 87, \ldots$ |
>
> *The class lying outside both families is the largest of the three: $15$ of $33$, against the
> two families' $18$ combined.*

*Verification.* The instrument was first run as a control over $3 \le t \le 40$, where it
reproduced the independently computed threading set $\{3,6,7,11,15,18,27,34,38,39\}$ exactly,
before being run over $3 \le t \le 200$ [App. A]. Inside the shorter window
$3 \le t \le 40$ the two families account for $8$ of the $10$ threading traces; the count in
Proposition 7.6 is the count over $3 \le t \le 200$ and is not the same statement.
```

## The quantity, and where it is pinned

A trace t ≥ 3 is threading when some class of trace t threads the orbit of i (§7.1), equivalently (Theorem 7.4,
l. 2320–2328, from (7.12)) when t² − 4 = s² + (2b)² with b ≠ 0. The three families are defined in the
proposition's own table (t − 2 a square, t + 2 a square, neither).

## Method

The threading search of `thread.py`: for every b with 1 ≤ 4b² < t² − 4, test whether t² − 4 − 4b² is a perfect
square; each hit is turned into the symmetric matrix ((t + s)/2, b; b, (t − s)/2) and its determinant and trace
are asserted. Internal cross-check, structurally different: at every 3 ≤ t ≤ 200 the classes of trace t are
enumerated as cycles of reduced forms and t is called threading when some cycle carries a form (A, B, −A); the
two decisions are asserted equal at all 198 traces. `thread.py` itself (copied, read whole) is re-run inside the
same program and its own output is printed into `output.txt`; its counts and lists are asserted equal to this
program's.

## Verdicts (from `output.txt`)

**RA-076 impl-a: 11 values · 11 reproduce · 0 differ · 0 undetermined.**

- 33 threading traces over 3 ≤ t ≤ 200; t − 2 a square: 14, beginning 3, 6, 11, 18, 27, 38, 51; t + 2 a square: 4,
  exactly 7, 34, 47, 119; neither: 15, beginning 15, 39, 43, 63, 70, 87; neither is the largest; the two families
  combine to 18 — **REPRODUCES** 9/9.
- Control 3 ≤ t ≤ 40: {3, 6, 7, 11, 15, 18, 27, 34, 38, 39}; the two families account for 8 of the 10 —
  **REPRODUCES** 2/2.
- Full lists (not printed in the paper): neither = 15, 39, 43, 63, 70, 87, 99, 111, 115, 147, 151, 155, 162, 183, 195.
- No correction candidate touches these lines.

## What this program does not check

It does not apply the factorisation form of the two-squares theorem (no prime ≡ 3 mod 4 to an odd power) — that
is side b's method. `thread.py`'s later lines (field-unit norms, Theorem 3.3 units) are printed because the file
was re-run whole, but they are outside RA-076 and are not verdicts here.

## Reused and written files

- `formlib.py` (sha256 `6beeaec86c43ba658160e083db34c0eb46a9d3b0b6e1ad2b86a61066b2b406c6`) — written in this seat: exact reduction theory of binary quadratic
  forms (reduced indefinite forms, the cycle operator ρ, the cycles as proper classes, reduction of an arbitrary
  form with its transforming matrix, the cycle automorph, positive definite reduced forms, the form ↔ matrix
  correspondence M = ((a,b),(c,d)) ↔ (c, d − a, −b), R/L factorisation of positive matrices). Integers only:
  every comparison with √D is made by squaring. The same file, byte for byte, sits in every family-C1 impl-a
  folder that uses it.
- `thread.py` — **reused**: copied from `correction-wave/code/root-atlas/thread.py`, sha256
  `cb3fca3137e11c3be8befc317ca29faccd6ea9a4be780f93c4ce8ba4ac7f0eb3`, read whole, re-run inside `compute.py` (via `runpy`), output in `output.txt`.

## How to run

```
cd <repo>/computations/RA-076/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I -B compute.py
```

No network, no input, no randomness; Python 3.14.4, standard library only. `compute.py` puts its own folder on
`sys.path` and imports the module(s) beside it. **Measured run:** 0.084 s wall-clock, started Mon Nov 23 10:38:10 UTC 2026 (the whole of
`output.txt` is that run: first line the command and the `date -u` stamp, last line the wall-clock seconds).

## Files and digests

- `compute.py` — sha256 `7d97b7fb69860be2fa9c892062605c618ad39d5015472be357f0d3b2a46863f1`
- `formlib.py` — sha256 `6beeaec86c43ba658160e083db34c0eb46a9d3b0b6e1ad2b86a61066b2b406c6`
- `thread.py` — sha256 `cb3fca3137e11c3be8befc317ca29faccd6ea9a4be780f93c4ce8ba4ac7f0eb3`
- `output.txt` — sha256 `5e657c6afcdb60be5e02517448fd4f43fb48ef224844ce24b9d158eabc701642`

*Two hands, two methods; this is hand A. REPRODUCED is the word only where both agree with the page.*
