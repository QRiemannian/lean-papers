# RA-012 · implementation B (method 2) — Table 2.2, the trace line of X(1)

## Paper

*The Root Atlas of the Modular Neighborhood* — served source `Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256
`4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (checked with `shasum -a 256` before any program
was written, and again by the README builder); served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`,
sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (checked). Every line number is a
`B1-PUB.md` line.

## The printed claim

*B1-PUB.md l. 437–482, verbatim:*

> The traveling side's data on the modular surface is a single table. Write $D = t^2 - 4$ for the
> discriminant at trace $t$, $D_0$ for the fundamental discriminant and $f$ for the conductor, so
> that
>
> $$D \;=\; t^2 - 4 \;=\; f^2 D_0, \tag{2.12}$$
>
> and $h^{+}(D)$ for the narrow class number of forms of discriminant $D$ [5, 6]. The last column
> records whether some class of that trace is S-reciprocal in the sense of §7.
>
> **Table 2.2.** *The trace line of $X(1)$, machine-computed over $0 \le t \le 12$; the range is
> the table's own and nothing outside it is claimed. The traces $t = 0, 1$ are elliptic, $t = 2$ is
> parabolic, and every $t \ge 3$ is hyperbolic.*
>
> | $t$ | $D$ | $D_0$ | $f$ | field | $h^{+}(D)$ | oriented | $\varepsilon$ | $N(\varepsilon)$ | S-rec. |
> |---|---|---|---|---|---|---|---|---|---|
> | $0$ | $-4$ | $-4$ | $1$ | $\mathbb Q(i)$ | $1$ | $1$ | finite | — | no |
> | $1$ | $-3$ | $-3$ | $1$ | $\mathbb Q(\omega)$ | $1$ | $1$ | finite | — | no |
> | $2$ | $0$ | — | — | — | — | $\infty$ | — | — | — |
> | $3$ | $5$ | $5$ | $1$ | $\mathbb Q(\sqrt 5)$ | $1$ | $1$ | $\varphi$ | $-1$ | yes |
> | $4$ | $12$ | $12$ | $1$ | $\mathbb Q(\sqrt 3)$ | $2$ | $2$ | $2+\sqrt 3$ | $+1$ | no |
> | $5$ | $21$ | $21$ | $1$ | $\mathbb Q(\sqrt{21})$ | $2$ | $2$ | $(5+\sqrt{21})/2$ | $+1$ | no |
> | $6$ | $32$ | $8$ | $2$ | $\mathbb Q(\sqrt 2)$ | $2$ | $3$ | $1+\sqrt 2$ | $-1$ | yes |
> | $7$ | $45$ | $5$ | $3$ | $\mathbb Q(\sqrt 5)$ | $2$ | $3$ | $\varphi$ | $-1$ | yes |
> | $8$ | $60$ | $60$ | $1$ | $\mathbb Q(\sqrt{15})$ | $4$ | $4$ | $4+\sqrt{15}$ | $+1$ | no |
> | $9$ | $77$ | $77$ | $1$ | $\mathbb Q(\sqrt{77})$ | $2$ | $2$ | $(9+\sqrt{77})/2$ | $+1$ | no |
> | $10$ | $96$ | $24$ | $2$ | $\mathbb Q(\sqrt 6)$ | $4$ | $6$ | $5+2\sqrt 6$ | $+1$ | no |
> | $11$ | $117$ | $13$ | $3$ | $\mathbb Q(\sqrt{13})$ | $2$ | $3$ | $(3+\sqrt{13})/2$ | $-1$ | yes |
> | $12$ | $140$ | $140$ | $1$ | $\mathbb Q(\sqrt{35})$ | $4$ | $4$ | $6+\sqrt{35}$ | $+1$ | no |
>
> The four S-reciprocal traces of the table carry the symmetric representatives
>
> $$\begin{pmatrix}1&1\\1&2\end{pmatrix},\quad
> \begin{pmatrix}1&2\\2&5\end{pmatrix},\quad
> \begin{pmatrix}2&3\\3&5\end{pmatrix},\quad
> \begin{pmatrix}1&3\\3&10\end{pmatrix} \tag{2.13}$$
>
> at $t = 3, 6, 7, 11$ respectively. Where $f > 1$ with $f$ prime the oriented class count exceeds $h^{+}(D)$
> and the excess is $h^{+}(D_0)$ (in general the count is $\sum_{d \mid f} h^{+}(d^{2}D_0)$); over
> Table 2.1's range: at
> $t = 6$ the count is $3 = h^{+}(32) + h^{+}(8) = 2 + 1$, at $t = 7$ it is
> $3 = h^{+}(45) + h^{+}(5) = 2 + 1$, at $t = 10$ it is
> $6 = h^{+}(96) + h^{+}(24) = 4 + 2$, and at $t = 11$ it is
> $3 = h^{+}(117) + h^{+}(13) = 2 + 1$. Every narrow class number in the table was recomputed by a
> reduced-form-cycle routine written independently of the routine that produced it, against a
> five-value control fixed before that routine existed; all ten hyperbolic rows were checked, $32$
> checks, $32$ pass, $0$ fail [App. A].

## The quantities, and where each definition is pinned

- **D, D₀, f, field** — (2.12), l. 437–441: D = t² − 4 = f²D₀, D₀ fundamental; the field is ℚ(√m) with m the signed
  squarefree kernel of D (Q(i) ↔ m = −1, Q(ω) ↔ m = −3).
- **h⁺(D)** — l. 443: "the narrow class number of forms of discriminant D"; Rem 10.4 (l. 3349–3350) reads it as the
  number of classes of *primitive* forms. Computed here as the number of SL(2,ℤ) classes of trace t whose fixed-point
  form (c, d − a, −b) (paper (3.3), l. 746) has content 1. For D < 0 (t = 0, 1) the printed 1 is read as the class
  number of **positive-definite** primitive forms (c > 0 on the matrix side), the convention the printed 1 requires.
- **oriented** — the column is not defined in words; the only sentence that says what the count is is l. 473–474,
  "(in general the count is Σ_{d∣f} h⁺(d²D₀))". For t ≥ 3 this equals the number of SL(2,ℤ) conjugacy classes of
  trace t (= PSL(2,ℤ) classes of |trace| t = oriented closed geodesics), which is what is computed. **Reading note
  for t = 0, 1:** under the pinned sentence the cells are h⁺(−4) = h⁺(−3) = 1 and reproduce; read instead as a count
  of conjugacy classes they would be 2 and 2 in SL(2,ℤ) (positive- and negative-definite), and 1 and 2 in PSL(2,ℤ)
  (S; U and U⁻¹ are not conjugate). The printed 1 at t = 1 therefore holds under the Σ reading only. Recorded, not
  resolved here.
- **t = 2, oriented = ∞** — the classes of trace 2 are those of Tⁿ; the program shows the count in growing boxes
  doubling (8, 16, 32, 64) and Tⁿ, 0 < |n| ≤ 40, giving 80 pairwise distinct canonical words.
- **ε, N(ε)** — the fundamental unit of ℚ(√D₀) (at t = 7 the printed ε is φ, the unit of the field, not of the
  order of conductor 3). The printed ε is transcribed as (x, y) with ε = (x + y√D₀)/2 (e.g. 5 + 2√6 with D₀ = 24 is
  (10, 2)); computed as the least y ≥ 1 with x² − D₀y² = ±4, the sign being N(ε).
- **S-rec.** — l. 444, "some class of that trace is S-reciprocal in the sense of §7": computed both as Thm 7.1(ii)
  (a class equal to its inverse class) and as (iii) (a symmetric matrix of trace t exists); the two agree at every
  t = 3..12 (asserted). At t = 0, 1 no symmetric matrix of trace t exists (a(t − a) − b² = 1 has no solution), and
  the classes are not hyperbolic, so "no" is computed under (iii).

## Method

For each t = 3..12 every M ∈ SL(2,ℤ) with trace t and all |entries| ≤ max(t, ⌊t²/4⌋) is listed (exhaustive over the
box). That box contains a representative of every class: a hyperbolic class's R/L word matrix has a, d ≥ 0,
a + d = t, b, c ≥ 1 and bc = ad − 1 ≤ t²/4 − 1, and the program asserts, for every class found, that its word matrix
lies in the box and reduces to itself — so the classes found in the box are all classes. Each matrix is reduced to
its canonical key (the core, below). The count of distinct keys is the oriented count; the keys whose matrices have
content 1 give h⁺. Internal cross-checks, all asserted: the class set is unchanged in the doubled box; the key is
unchanged under conjugation by eight fixed matrices (6,400 conjugations); content is constant on every class;
(ii) ⇔ (iii) of Thm 7.1 on every class. Elliptic rows use the PSL key plus the sign of c (the sign of the definite
form), checked invariant under the same conjugations.

## What a reader should not take from this program

It does not compute the earlier instrument's "32 checks" (NOT DETERMINED: a count of that instrument's checks). It
evaluates ε only as the least solution of x² − D₀y² = ±4 — it does not certify fundamentality by any second route.
The elliptic "oriented" cells reproduce only under the pinned Σ reading (above). The R/L reduction relies on the
normal form of ℤ/2 ∗ ℤ/3 (uniqueness of cyclically reduced words up to rotation), which the program uses and does not
prove.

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
cd <repo>/computations/RA-012/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

No input, no network, no randomness. Python 3.14.4 standard library.

## The pinned run

`output.txt` is the whole output of the run reported here: started Mon Nov 23 10:32:27 UTC 2026 (`date -u`), under `nice -n 10`,
wall-clock **0.103 s** (measured by the shell around the run; last line of `output.txt`).
`compute.py` sha256 `4914ee420e300c74e3d3d440a87cc5c0f56c9738eabc96d4dc8e70495b85c007`; `output.txt` sha256 `5a26e5da1ab15d506a32c941fd006e7fa9699154e5df8ad52d745ec88128040a`.

## Verdict per printed value (cut from `output.txt`, 116 rows)

| value | printed | computed | verdict |
|---|---|---|---|
| D = t^2 - 4 | -4 | -4 | REPRODUCES |
| D0 (fundamental discriminant) | -4 | -4 | REPRODUCES |
| f (conductor, D = f^2 D0) | 1 | 1 | REPRODUCES |
| field Q(sqrt m), m | -1 | -1 | REPRODUCES |
| h+(D) (positive-definite primitive classes) | 1 | 1 | REPRODUCES |
| oriented = sum_{d\|f} h+(d^2 D0) (pinned, l.473-474) | 1 | 1 | REPRODUCES |
| eps (unit group of an imaginary quadratic order) | finite | finite | REPRODUCES |
| S-rec. (a symmetric matrix of trace t exists) | no | no | REPRODUCES |
| D = t^2 - 4 | -3 | -3 | REPRODUCES |
| D0 (fundamental discriminant) | -3 | -3 | REPRODUCES |
| f (conductor, D = f^2 D0) | 1 | 1 | REPRODUCES |
| field Q(sqrt m), m | -3 | -3 | REPRODUCES |
| h+(D) (positive-definite primitive classes) | 1 | 1 | REPRODUCES |
| oriented = sum_{d\|f} h+(d^2 D0) (pinned, l.473-474) | 1 | 1 | REPRODUCES |
| eps (unit group of an imaginary quadratic order) | finite | finite | REPRODUCES |
| S-rec. (a symmetric matrix of trace t exists) | no | no | REPRODUCES |
| D = t^2 - 4 | 0 | 0 | REPRODUCES |
| oriented classes (count over growing boxes) | inf | inf | REPRODUCES |
| D = t^2 - 4 | 5 | 5 | REPRODUCES |
| D0 (fundamental discriminant) | 5 | 5 | REPRODUCES |
| f (conductor, D = f^2 D0) | 1 | 1 | REPRODUCES |
| field Q(sqrt m), m | 5 | 5 | REPRODUCES |
| h+(D) (classes with content 1) | 1 | 1 | REPRODUCES |
| oriented (classes of trace t) | 1 | 1 | REPRODUCES |
| eps = (x + y sqrt D0)/2 as (x, y)  [printed phi] | (1, 1) | (1, 1) | REPRODUCES |
| N(eps) | -1 | -1 | REPRODUCES |
| S-rec. (a reciprocal class; = a symmetric class) | yes | yes | REPRODUCES |
| D = t^2 - 4 | 12 | 12 | REPRODUCES |
| D0 (fundamental discriminant) | 12 | 12 | REPRODUCES |
| f (conductor, D = f^2 D0) | 1 | 1 | REPRODUCES |
| field Q(sqrt m), m | 3 | 3 | REPRODUCES |
| h+(D) (classes with content 1) | 2 | 2 | REPRODUCES |
| oriented (classes of trace t) | 2 | 2 | REPRODUCES |
| eps = (x + y sqrt D0)/2 as (x, y)  [printed 2+sqrt3] | (4, 1) | (4, 1) | REPRODUCES |
| N(eps) | 1 | 1 | REPRODUCES |
| S-rec. (a reciprocal class; = a symmetric class) | no | no | REPRODUCES |
| D = t^2 - 4 | 21 | 21 | REPRODUCES |
| D0 (fundamental discriminant) | 21 | 21 | REPRODUCES |
| f (conductor, D = f^2 D0) | 1 | 1 | REPRODUCES |
| field Q(sqrt m), m | 21 | 21 | REPRODUCES |
| h+(D) (classes with content 1) | 2 | 2 | REPRODUCES |
| oriented (classes of trace t) | 2 | 2 | REPRODUCES |
| eps = (x + y sqrt D0)/2 as (x, y)  [printed (5+sqrt21)/2] | (5, 1) | (5, 1) | REPRODUCES |
| N(eps) | 1 | 1 | REPRODUCES |
| S-rec. (a reciprocal class; = a symmetric class) | no | no | REPRODUCES |
| D = t^2 - 4 | 32 | 32 | REPRODUCES |
| D0 (fundamental discriminant) | 8 | 8 | REPRODUCES |
| f (conductor, D = f^2 D0) | 2 | 2 | REPRODUCES |
| field Q(sqrt m), m | 2 | 2 | REPRODUCES |
| h+(D) (classes with content 1) | 2 | 2 | REPRODUCES |
| oriented (classes of trace t) | 3 | 3 | REPRODUCES |
| eps = (x + y sqrt D0)/2 as (x, y)  [printed 1+sqrt2] | (2, 1) | (2, 1) | REPRODUCES |
| N(eps) | -1 | -1 | REPRODUCES |
| S-rec. (a reciprocal class; = a symmetric class) | yes | yes | REPRODUCES |
| D = t^2 - 4 | 45 | 45 | REPRODUCES |
| D0 (fundamental discriminant) | 5 | 5 | REPRODUCES |
| f (conductor, D = f^2 D0) | 3 | 3 | REPRODUCES |
| field Q(sqrt m), m | 5 | 5 | REPRODUCES |
| h+(D) (classes with content 1) | 2 | 2 | REPRODUCES |
| oriented (classes of trace t) | 3 | 3 | REPRODUCES |
| eps = (x + y sqrt D0)/2 as (x, y)  [printed phi] | (1, 1) | (1, 1) | REPRODUCES |
| N(eps) | -1 | -1 | REPRODUCES |
| S-rec. (a reciprocal class; = a symmetric class) | yes | yes | REPRODUCES |
| D = t^2 - 4 | 60 | 60 | REPRODUCES |
| D0 (fundamental discriminant) | 60 | 60 | REPRODUCES |
| f (conductor, D = f^2 D0) | 1 | 1 | REPRODUCES |
| field Q(sqrt m), m | 15 | 15 | REPRODUCES |
| h+(D) (classes with content 1) | 4 | 4 | REPRODUCES |
| oriented (classes of trace t) | 4 | 4 | REPRODUCES |
| eps = (x + y sqrt D0)/2 as (x, y)  [printed 4+sqrt15] | (8, 1) | (8, 1) | REPRODUCES |
| N(eps) | 1 | 1 | REPRODUCES |
| S-rec. (a reciprocal class; = a symmetric class) | no | no | REPRODUCES |
| D = t^2 - 4 | 77 | 77 | REPRODUCES |
| D0 (fundamental discriminant) | 77 | 77 | REPRODUCES |
| f (conductor, D = f^2 D0) | 1 | 1 | REPRODUCES |
| field Q(sqrt m), m | 77 | 77 | REPRODUCES |
| h+(D) (classes with content 1) | 2 | 2 | REPRODUCES |
| oriented (classes of trace t) | 2 | 2 | REPRODUCES |
| eps = (x + y sqrt D0)/2 as (x, y)  [printed (9+sqrt77)/2] | (9, 1) | (9, 1) | REPRODUCES |
| N(eps) | 1 | 1 | REPRODUCES |
| S-rec. (a reciprocal class; = a symmetric class) | no | no | REPRODUCES |
| D = t^2 - 4 | 96 | 96 | REPRODUCES |
| D0 (fundamental discriminant) | 24 | 24 | REPRODUCES |
| f (conductor, D = f^2 D0) | 2 | 2 | REPRODUCES |
| field Q(sqrt m), m | 6 | 6 | REPRODUCES |
| h+(D) (classes with content 1) | 4 | 4 | REPRODUCES |
| oriented (classes of trace t) | 6 | 6 | REPRODUCES |
| eps = (x + y sqrt D0)/2 as (x, y)  [printed 5+2sqrt6] | (10, 2) | (10, 2) | REPRODUCES |
| N(eps) | 1 | 1 | REPRODUCES |
| S-rec. (a reciprocal class; = a symmetric class) | no | no | REPRODUCES |
| D = t^2 - 4 | 117 | 117 | REPRODUCES |
| D0 (fundamental discriminant) | 13 | 13 | REPRODUCES |
| f (conductor, D = f^2 D0) | 3 | 3 | REPRODUCES |
| field Q(sqrt m), m | 13 | 13 | REPRODUCES |
| h+(D) (classes with content 1) | 2 | 2 | REPRODUCES |
| oriented (classes of trace t) | 3 | 3 | REPRODUCES |
| eps = (x + y sqrt D0)/2 as (x, y)  [printed (3+sqrt13)/2] | (3, 1) | (3, 1) | REPRODUCES |
| N(eps) | -1 | -1 | REPRODUCES |
| S-rec. (a reciprocal class; = a symmetric class) | yes | yes | REPRODUCES |
| D = t^2 - 4 | 140 | 140 | REPRODUCES |
| D0 (fundamental discriminant) | 140 | 140 | REPRODUCES |
| f (conductor, D = f^2 D0) | 1 | 1 | REPRODUCES |
| field Q(sqrt m), m | 35 | 35 | REPRODUCES |
| h+(D) (classes with content 1) | 4 | 4 | REPRODUCES |
| oriented (classes of trace t) | 4 | 4 | REPRODUCES |
| eps = (x + y sqrt D0)/2 as (x, y)  [printed 6+sqrt35] | (12, 1) | (12, 1) | REPRODUCES |
| N(eps) | 1 | 1 | REPRODUCES |
| S-rec. (a reciprocal class; = a symmetric class) | no | no | REPRODUCES |
| types: t=0,1 elliptic, t=2 parabolic, t>=3 hyperbolic | as printed | as printed | REPRODUCES |
| (2.13) symmetric rep at t=3: symmetric, det 1, trace t, reciprocal | ((1, 1), (1, 2)) | ((1, 1), (1, 2)) | REPRODUCES |
| (2.13) symmetric rep at t=6: symmetric, det 1, trace t, reciprocal | ((1, 2), (2, 5)) | ((1, 2), (2, 5)) | REPRODUCES |
| (2.13) symmetric rep at t=7: symmetric, det 1, trace t, reciprocal | ((2, 3), (3, 5)) | ((2, 3), (3, 5)) | REPRODUCES |
| (2.13) symmetric rep at t=11: symmetric, det 1, trace t, reciprocal | ((1, 3), (3, 10)) | ((1, 3), (3, 10)) | REPRODUCES |
| S-reciprocal traces of the table | {3, 6, 7, 11} | {3, 6, 7, 11} | REPRODUCES |
| number of hyperbolic rows | 10 | 10 | REPRODUCES |
| "32 checks, 32 pass, 0 fail" (l. 481-482) | 32 / 32 / 0 | — | NOT DETERMINED (a count of the earlier instrument's own checks, not a quantity of the table) |

**Summary line:** `RA-012 impl-b: 116 values · 115 reproduce · 0 differ · 1 undetermined`
