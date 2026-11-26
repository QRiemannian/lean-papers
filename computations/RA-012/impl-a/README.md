# RA-012 · implementation A (seat c1a, family C1, side a — method 1)

**Paper.** *The Root Atlas of the Modular Neighborhood*, served edition. Source of truth
`Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`;
served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).
Line numbers are `B1-PUB.md` lines. Brief: `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md`
(sha256 `e2e79a6b…ffa59e`, checked).

## The printed claim (quoted exactly, lines 446–482)

```text
**Table 2.2.** *The trace line of $X(1)$, machine-computed over $0 \le t \le 12$; the range is
the table's own and nothing outside it is claimed. The traces $t = 0, 1$ are elliptic, $t = 2$ is
parabolic, and every $t \ge 3$ is hyperbolic.*

| $t$ | $D$ | $D_0$ | $f$ | field | $h^{+}(D)$ | oriented | $\varepsilon$ | $N(\varepsilon)$ | S-rec. |
|---|---|---|---|---|---|---|---|---|---|
| $0$ | $-4$ | $-4$ | $1$ | $\mathbb Q(i)$ | $1$ | $1$ | finite | — | no |
| $1$ | $-3$ | $-3$ | $1$ | $\mathbb Q(\omega)$ | $1$ | $1$ | finite | — | no |
| $2$ | $0$ | — | — | — | — | $\infty$ | — | — | — |
| $3$ | $5$ | $5$ | $1$ | $\mathbb Q(\sqrt 5)$ | $1$ | $1$ | $\varphi$ | $-1$ | yes |
| $4$ | $12$ | $12$ | $1$ | $\mathbb Q(\sqrt 3)$ | $2$ | $2$ | $2+\sqrt 3$ | $+1$ | no |
| $5$ | $21$ | $21$ | $1$ | $\mathbb Q(\sqrt{21})$ | $2$ | $2$ | $(5+\sqrt{21})/2$ | $+1$ | no |
| $6$ | $32$ | $8$ | $2$ | $\mathbb Q(\sqrt 2)$ | $2$ | $3$ | $1+\sqrt 2$ | $-1$ | yes |
| $7$ | $45$ | $5$ | $3$ | $\mathbb Q(\sqrt 5)$ | $2$ | $3$ | $\varphi$ | $-1$ | yes |
| $8$ | $60$ | $60$ | $1$ | $\mathbb Q(\sqrt{15})$ | $4$ | $4$ | $4+\sqrt{15}$ | $+1$ | no |
| $9$ | $77$ | $77$ | $1$ | $\mathbb Q(\sqrt{77})$ | $2$ | $2$ | $(9+\sqrt{77})/2$ | $+1$ | no |
| $10$ | $96$ | $24$ | $2$ | $\mathbb Q(\sqrt 6)$ | $4$ | $6$ | $5+2\sqrt 6$ | $+1$ | no |
| $11$ | $117$ | $13$ | $3$ | $\mathbb Q(\sqrt{13})$ | $2$ | $3$ | $(3+\sqrt{13})/2$ | $-1$ | yes |
| $12$ | $140$ | $140$ | $1$ | $\mathbb Q(\sqrt{35})$ | $4$ | $4$ | $6+\sqrt{35}$ | $+1$ | no |

The four S-reciprocal traces of the table carry the symmetric representatives

$$\begin{pmatrix}1&1\\1&2\end{pmatrix},\quad
\begin{pmatrix}1&2\\2&5\end{pmatrix},\quad
\begin{pmatrix}2&3\\3&5\end{pmatrix},\quad
\begin{pmatrix}1&3\\3&10\end{pmatrix} \tag{2.13}$$

at $t = 3, 6, 7, 11$ respectively. Where $f > 1$ with $f$ prime the oriented class count exceeds $h^{+}(D)$
and the excess is $h^{+}(D_0)$ (in general the count is $\sum_{d \mid f} h^{+}(d^{2}D_0)$); over
Table 2.1's range: at
$t = 6$ the count is $3 = h^{+}(32) + h^{+}(8) = 2 + 1$, at $t = 7$ it is
$3 = h^{+}(45) + h^{+}(5) = 2 + 1$, at $t = 10$ it is
$6 = h^{+}(96) + h^{+}(24) = 4 + 2$, and at $t = 11$ it is
$3 = h^{+}(117) + h^{+}(13) = 2 + 1$. Every narrow class number in the table was recomputed by a
reduced-form-cycle routine written independently of the routine that produced it, against a
five-value control fixed before that routine existed; all ten hyperbolic rows were checked, $32$
checks, $32$ pass, $0$ fail [App. A].
```

## The quantities, and where each definition is pinned

- `D`, `D₀`, `f`, the field: (2.12), l. 437–440 — D = t² − 4 = f²D₀, D₀ fundamental; the field is ℚ(√d), d the
  squarefree kernel (transcribed as d: i ↦ −1, ω ↦ −3).
- `h⁺(D)`: l. 443, "the narrow class number of forms of discriminant D" = proper (SL(2,ℤ)) classes of
  primitive forms. At D < 0 (t = 0, 1) the program counts **positive definite** primitive classes (the standard
  class number of a negative discriminant; the paper does not say which, and counting both signs would give 2).
- `oriented`: not defined in the table's text; pinned from Rem 2.5, l. 484–486 ("oriented class counts … obtained
  … from cycles of reduced indefinite forms") and l. 473–475 (the count is Σ_{d|f} h⁺(d²D₀), i.e. classes of every
  content) — the number of SL(2,ℤ)-conjugacy classes of trace t. At t = 0, 1 the program counts positive definite
  classes of every content (the print's 1; counting both definite signs gives 2, and the PSL(2,ℤ) classes of
  |trace| 1 number 2 — so the print's elliptic "1"s follow the positive-definite convention).
- `ε`, `N(ε)`: the fundamental unit of the field ℚ(√D₀) (the printed column gives φ at t = 7, where D = 45 is not
  fundamental, so it is the field's unit, not the order's); transcribed as (u, v) with ε = (u + v√D₀)/2.
- `S-rec.`: l. 443–444, "whether some class of that trace is S-reciprocal in the sense of §7"; pinned as
  Theorem 7.1 (iii), "contains a symmetric matrix" — the reading under which the elliptic rows read "no" (S
  itself satisfies [S] = [S⁻¹] in PSL(2,ℤ), so reading (ii) would give "yes" at t = 0), and the reading (2.13)
  instantiates. At hyperbolic t, (ii) and (iii) are asserted equal by the program.

## Method

For each t ≥ 3 every reduced form of discriminant D is enumerated exactly and the cycle operator ρ partitions
them into cycles (proper classes); `oriented` = the number of cycles, `h⁺` = the number of content-1 cycles. The
matrix ↔ form correspondence is checked to be conjugation-equivariant (210 assertions). ε comes from the
principal form of discriminant D₀: once round its cycle is an automorph whose |trace| is Tr(ε⁺), and N(ε) = −1
exactly when the principal form is properly equivalent to its negative; that ε is asserted equal to the unit
from the continued fraction of the ring generator (cflib) at all ten hyperbolic rows. S-rec: some cycle carries
a form (A, B, −A) — the fixed-point form of a symmetric matrix — asserted equal to "the class equals its
inverse class". t = 0, 1: positive definite reduced forms (|b| ≤ a ≤ c) and the finite automorph count of
x² − Dy² = 4 (4 and 6 solutions). t = 2: T^n ↔ (0, 0, −n) of content n, so the classes are pairwise distinct
for n = 1…50 — exhibited, not counted to ∞.

## Verdicts (from `output.txt`)

**RA-012 impl-a: 114 values · 112 reproduce · 0 differ · 2 undetermined.**

- Every cell of Table 2.2 for t = 0, 1 and t = 3 … 12 (D, D₀, f, field, h⁺, oriented, ε, N(ε), S-rec.; ε at
  t = 0, 1 "finite"): **REPRODUCES**, 106 of 106 — under the positive-definite convention for the four elliptic
  h⁺/oriented cells, stated above.
- t = 2: D = 0 **REPRODUCES**; oriented = ∞ **NOT DETERMINED** (an infinite count; the program exhibits the
  unbounded family of pairwise-distinct classes T^n, n = 1…50, but does not enumerate ∞).
- (2.13), the four symmetric representatives at t = 3, 6, 7, 11: each symmetric, determinant 1, trace t, in the
  reciprocal class — **REPRODUCES** 4/4.
- "all ten hyperbolic rows" (l. 480): **REPRODUCES**. "32 checks, 32 pass, 0 fail" (l. 481): **NOT DETERMINED** —
  a record of the original instrument's checks, not a quantity of the table.
- No correction candidate (`CANDIDATES-root-atlas-2026-11-23.md`, `CC-A1-…`) touches these lines; none needed.

## What this program does not check

It does not enumerate matrices (that is side b's method), does not compute the S-rec. column through Theorem
7.4's two-squares criterion, and does not touch the conductor sums of l. 473–478 (RA-013's program does). The
t = 2 row's "∞" is exhibited, not computed.

## Reused and written files

- `formlib.py` (sha256 `6beeaec86c43ba658160e083db34c0eb46a9d3b0b6e1ad2b86a61066b2b406c6`) — written in this seat: exact reduction theory of binary quadratic
  forms (reduced indefinite forms, the cycle operator ρ, the cycles as proper classes, reduction of an arbitrary
  form with its transforming matrix, the cycle automorph, positive definite reduced forms, the form ↔ matrix
  correspondence M = ((a,b),(c,d)) ↔ (c, d − a, −b), R/L factorisation of positive matrices). Integers only:
  every comparison with √D is made by squaring. The same file, byte for byte, sits in every family-C1 impl-a
  folder that uses it.
- `cflib.py` (sha256 `5b63613c30a9f58daac0920bb2203a7e938ed642e51d127a28bc4d63927cf6d7`) — written in this seat: exact continued fractions of quadratic
  irrationals (P + √d)/Q, the period of √d, and the fundamental unit as the first convergent of the ring
  generator's expansion with norm ±1.
- **Reuse.** `correction-wave/code/root-atlas/forms.py` (sha256 `e3a1c3b7…bd2`) was read whole and not reused: it
  compares with `math.sqrt(D)` in floating point; `formlib.py` is the same reduction theory rewritten in exact
  integers. `census.py` (sha256 `278a3df4…f4`) was read; it is a numpy word census in Hecke-group rings, not used
  for these X(1) counts.

## How to run

```
cd <repo>/computations/RA-012/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I -B compute.py
```

No network, no input, no randomness; Python 3.14.4, standard library only. `compute.py` puts its own folder on
`sys.path` and imports the module(s) beside it. **Measured run:** 0.038 s wall-clock, started Mon Nov 23 10:38:09 UTC 2026 (the whole of
`output.txt` is that run: first line the command and the `date -u` stamp, last line the wall-clock seconds).

## Files and digests

- `compute.py` — sha256 `ad18fe7e486ba5d5c21195845e12652c56212e24e99fb7def5da9d9fad5d4804`
- `formlib.py` — sha256 `6beeaec86c43ba658160e083db34c0eb46a9d3b0b6e1ad2b86a61066b2b406c6`
- `cflib.py` — sha256 `5b63613c30a9f58daac0920bb2203a7e938ed642e51d127a28bc4d63927cf6d7`
- `output.txt` — sha256 `9a41cd2046fae12ecc7c967180449e04e9ab3d31adc224e2d33b51c34ad8c5a0`

*Two hands, two methods; this is hand A. REPRODUCED is the word only where both agree with the page.*
