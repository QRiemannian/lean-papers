# RA-078b · implementation A (seat c4, the 24th computed leg — method 1, by search)

**Paper.** *The Root Atlas of the Modular Neighborhood*, served edition. Source of truth
`Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`;
served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).
Line numbers are `B1-PUB.md` lines. Briefs: `atlas-lean/computations/BRIEF-2026-11-23-ra078b-scan.md` (sha256
`8aa0caaf32665388…`, checked) and `BRIEF-2026-11-23-computed-legs.md` (sha256 `e2e79a6b…ffa59e`, checked).

## The printed claim (quoted exactly, lines 2426–2437)

```text
> *(b) The converse fails. Over the machine scan $3 \le t \le 60$ the criterion of Theorem 7.4
> holds with $0$ failures, while the equivalence with the solvability of the negative Pell
> equation fails at $t = 15$, $t = 39$ and $t = 43$. At the first of these,*
> $$221 \;=\; 13\cdot 17 \;=\; 5^2 + 14^2 \;=\; 11^2 + 10^2, \tag{7.19}$$
> *so reciprocity holds and is realised, through the second representation, by*
> $$M \;=\; \begin{pmatrix} 2 & 5 \\ 5 & 13\end{pmatrix}, \qquad \det M \;=\; 26-25 \;=\; 1, \tag{7.20}$$
> *while*
> $$\varepsilon_{221} \;=\; \frac{15+\sqrt{221}}{2}, \qquad
> N(\varepsilon_{221}) \;=\; \frac{225-221}{4} \;=\; +1, \tag{7.21}$$
> *so $x^2 - 221\,y^2 = -1$ is not solvable. Both prime factors of $221$ are $\equiv 1 \pmod 4$,
> so the classical necessary condition for $N(\varepsilon) = -1$ holds here and is not
> sufficient.*
```

Leaned on at l. 205 (*"Reciprocity is strictly weaker than the norm condition on the fundamental unit, the two first
coming apart at $t = 15$ (Proposition 7.8)"*) and l. 2440–2441 (*"The trace $t = 15$ of Example 7.7 is the trace at
which the two conditions first come apart."*).

## The quantities, and where each is pinned

- **"the fundamental unit"** — l. 2419–2420: *"let $\varepsilon$ be the fundamental unit of
  $\mathbb Q\bigl(\sqrt{t^2-4}\bigr)$"*: the fundamental unit of the field, i.e. of its **maximal order**, the ring of
  integers of ℚ(√d) with **d the squarefree part of t² − 4** (ℚ(√(t² − 4)) = ℚ(√d); "the squarefree part of $t^2-4$"
  is the paper's own phrase, l. 2423). The print confirms the object at (7.21): ε₂₂₁ = (15 + √221)/2 is a half-integer
  element, a unit of the maximal order and not of ℤ[√221]. ε is computed as (x + y√d)/2 with (x, y) the least
  solution, y ≥ 1, of x² − dy² = ±4 (for d ≢ 1 mod 4 both coordinates are asserted even).
- **"the criterion of Theorem 7.4"** — the theorem, l. 2320–2328: *some class of trace t threads the orbit of i iff
  t² − 4 = s² + (2b)², b ≠ 0 (7.13); equivalently (7.14) by parity; equivalently no prime ≡ 3 (mod 4) divides the
  relevant quantity to an odd power.* **"holds with 0 failures"** is pinned from the theorem's own Verification,
  l. 2337–2338: *"The equivalence of the exhaustive search over $(s,b)$ with the factorisation criterion was confirmed
  for every integer trace $3 \le t \le 40$"* — a **failure** at t is a trace where the exhaustive search (a symmetric
  matrix of trace t exists, Theorem 7.1 (iii) — the same object as (7.13) with s = 2a − t) and the factorisation form
  disagree. The scan sentence carries that check to 3 ≤ t ≤ 60.
- **"the equivalence … fails at t"** — the equivalence is *trace t reciprocal ⇔ x² − dy² = −1 solvable* (the negative
  Pell equation on the squarefree kernel, as (7.21)'s *"$x^2 - 221\,y^2 = -1$"* writes it), the converse of (a)
  being the half that can fail (l. 2426, *"(b) The converse fails"*). A trace **fails** when it is reciprocal and the
  negative Pell equation is not solvable; the program also lists the other direction (norm −1, not reciprocal), which
  (a) forbids — it is empty.

## Method

At each 3 ≤ t ≤ 60, all in exact integers: (1) **reciprocity by search** — a over 0..t with a(t − a) − 1 = b² > 0,
the hit turned into the symmetric matrix ((a, b), (b, t − a)) and its determinant and trace asserted; (2) **the
criterion in factorisation form** — the relevant quantity of (7.14) factored by trial division, criterion true iff
every prime ≡ 3 (mod 4) has even exponent; failures = traces where (1) ≠ (2); (3) **d** by trial-division
factorisation of t² − 4; (4) **ε by least-solution search** — the least y ≥ 1 with dy² ± 4 a square, N(ε) the sign;
(5) **negative Pell** — when N(ε) = −1 a solution is exhibited (ε itself if its coordinates are integers, else ε³,
computed exactly and asserted to lie in ℤ[√d] with norm −1); when N(ε) = +1 it is unsolvable, because every unit of
the maximal order is ±εᵏ, of norm +1, and a solution of x² − dy² = −1 would be a unit of norm −1 (a bounded search up
to the y-coordinate of ε³ is run beside it and finds nothing, as asserted). (6) The neighbouring reading — see below.

**Reused programs (promoted from the QuadInt unit's scratch, seat V2):** `check78.py` (reciprocity by symmetric-matrix
search; ε by the least solution of x² − dy² = ±4) and `order78.py` (the neighbouring order reading). Both copied,
read whole, re-run inside `compute.py` (via `runpy`), their output printed in `output.txt`, and their failure lists
and units asserted equal to this program's.

## Verdicts (from `output.txt`)

**RA-078b impl-a: 19 values · 19 reproduce · 0 differ · 0 undetermined.**

- The scan's range 3 ≤ t ≤ 60 — **REPRODUCES**.
- The criterion of Theorem 7.4 over the scan: **0 failures** — **REPRODUCES** (reciprocal traces: 3, 6, 7, 11, 15, 18,
  27, 34, 38, 39, 43, 47, 51 — thirteen; search and factorisation agree at all 58 traces).
- The equivalence with negative Pell fails at **t = 15**, **t = 39**, **t = 43** — **REPRODUCES** 3/3; **no fourth
  failing trace** in 3 ≤ t ≤ 60 (the failure set is exactly {15, 39, 43}) — **REPRODUCES**; **t = 15 is the first**
  (l. 205, l. 2440) — **REPRODUCES**. Norm −1 without reciprocity: none (consistent with (a)).
- (7.19): 221 = 13·17 = 5² + 14² = 11² + 10² — **REPRODUCES** 3/3.
- (7.20): det M = 26 − 25 = 1; M symmetric of trace 15; realised through the second representation,
  (2·2 − 15)² + (2·5)² = 11² + 10² — **REPRODUCES** 3/3; t = 15 reciprocal by the search — **REPRODUCES**.
- (7.21): ε₂₂₁ = (15 + √221)/2 is the least solution (y = 1); N = (225 − 221)/4 = +1, sign +1 from the search;
  x² − 221y² = −1 not solvable — **REPRODUCES** 4/4.
- Both prime factors of 221 (13, 17) are ≡ 1 (mod 4) — **REPRODUCES**.
- No correction candidate (`CANDIDATES-root-atlas-2026-11-23.md`, `CC-A1-…-2026-10-29.md`) touches these lines.

**Information beside the verdicts.** t = 39: t² − 4 = 1517 = 37·41 squarefree, ε = (39 + √1517)/2, N = +1;
t = 43: t² − 4 = 1845 = 3²·205, d = 205 = 5·41, ε = (43 + 3√205)/2, N = +1.
**The neighbouring reading — the order ℤ[(t + √(t² − 4))/2], discriminant t² − 4:** its fundamental unit (least
solution of x² − (t² − 4)y² = ±4) has norm −1 only at t = 3 and is (t + √(t² − 4))/2 itself, of norm +1, at every other
trace; on that object the equivalence would fail at **12** traces, 6, 7, 11, 15, 18, 27, 34, 38, 39, 43, 47, 51 — so the
printed three-trace claim depends on the object being the maximal order of ℚ(√d), which is the paper's.

## What this program does not check

It does not decide reciprocity at class level ([M] = [M⁻¹], Theorem 7.1 (ii)) — that is side b's method; its
"reciprocal" is Theorem 7.1 (iii) (a symmetric matrix exists), and Theorem 7.1's equivalences are taken from the
paper. It does not use continued fractions. The fundamental-unit claim rests on the standard fact that the least
y ≥ 1 solving x² − dy² = ±4 gives the fundamental unit of the maximal order. The "0 failures" verdict is the
search-vs-factorisation equivalence on this window, not a proof of Theorem 7.4.

## Reused and written files

- `check78.py` — **reused**, copied from `atlas-lean/units/QuadInt/scratch/V2/check78.py` (seat **V2** of the QuadInt
  unit), sha256 `74f896182cbcd2c450aa70fa7684f94c6e7db81eff0febf7daf982c0f3b02b96`; read whole, re-run.
- `order78.py` — **reused**, copied from `atlas-lean/units/QuadInt/scratch/V2/order78.py` (seat **V2**), sha256
  `89f7d989b34a1ea178026e855d36de6211c1e10d0366aeb11fdd76f502daeaa4`; read whole, re-run. Its bound y < 4t is generous:
  a norm −1 unit η of the order lies below μ = (t + √(t² − 4))/2, so y√(t² − 4) < μ + 1 forces y = 1.
- The other two QuadInt scans were read and not promoted: `scratch/M/scan78.py` (seat M; reciprocity by (s, b) search,
  norms by bounded search) and `scratch/V1/v1scan78.py` (seat V1; reciprocity by symmetric search, norm by continued-
  fraction period parity). All three decide reciprocity by the same search, so no two of them differ in method on
  both halves; one was kept here and side b was written fresh.
- `compute.py` — written in this seat.

## How to run

```
cd <repo>/computations/RA-078b/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I -B compute.py
```

No network, no input, no randomness; Python 3.14.4, standard library only. **Measured run:** 0.046 s wall-clock,
started Mon Nov 23 12:33:30 UTC 2026 (the whole of `output.txt` is that run: first line the command and the `date -u`
stamp, last line the wall-clock seconds).

## Files and digests

- `compute.py` — sha256 `e4199b2e87000ddc2a83901dfc6cffc86c2312a3f0127c1bbbe01d4cccfdc52c`
- `check78.py` — sha256 `74f896182cbcd2c450aa70fa7684f94c6e7db81eff0febf7daf982c0f3b02b96`
- `order78.py` — sha256 `89f7d989b34a1ea178026e855d36de6211c1e10d0366aeb11fdd76f502daeaa4`
- `output.txt` — sha256 `2f25f47b2f43d4cfd14eb983a4978e91bb9ad7f1f346260bdb56ad49a804334f`

*Two hands, two methods; this is hand A. REPRODUCED is the word only where both agree with the page.*
