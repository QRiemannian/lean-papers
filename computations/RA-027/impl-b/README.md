# RA-027 · implementation B (method 2) — Example 3.7, the three classes of discriminant 32

## Paper

*The Root Atlas of the Modular Neighborhood* — served source `Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256
`4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (checked with `shasum -a 256` before any program
was written, and again by the README builder); served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`,
sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (checked). Every line number is a
`B1-PUB.md` line.

## The printed claim

*B1-PUB.md l. 960–975, verbatim:*

> > **Example 3.7 (trace 6).** Here
> > $$t + 2 \;=\; 8 \;=\; 2\cdot 2^2, \qquad\text{so}\qquad p = 2, \quad n = 2. \tag{3.33}$$
> > The three classes of discriminant $32$ are:
> >
> > | reduced form | content | descends from $\Gamma_0(2)^{+}$ |
> > |---|---|---|
> > | $(-4,\,4,\,1)$ | $1$ | no |
> > | $(-2,\,4,\,2)$ | $2$ | yes |
> > | $(-1,\,4,\,4)$ | $1$ | no |
> >
> > Exactly one content is even, so exactly one class descends from
> > $\Gamma_0(2)^{+}$: the class of the symmetric form $(-2,4,2)$. The same selection had been
> > obtained independently by a content-invariance argument using two $2\times 2$ matrix
> > multiplications and a conjugation inside $\Gamma_0(2)^{+}$; that route and the one here —
> > reduction cycles of indefinite forms together with the identity of Theorem 3.6(a) — share no
> > step.

## The quantities, and where each definition is pinned

- **descends from Γ₀(p)⁺** — l. 739–741: a class of PSL(2,ℤ) descends when it contains N² for some N in the Fricke
  coset; the Fricke-coset element is (3.20), N = (1/√p)[[pa, b], [pc, pd]] with pad − bc = 1 and tr N = √p(a + d).
- **p, n** — (3.4), l. 753: t + 2 = pn², p squarefree.
- **content** — l. 749–750, the gcd of the coefficients; a form (A, B, C) is carried to its matrix by the inverse of
  (3.3), [[(t − B)/2, −C], [A, (t + B)/2]], and its class is the class of that matrix.
- **"reduced form"** — the paper names no reduction convention; the printed attribute is checked under Gauss's
  (0 < B < √D, √D − B < 2|A| < √D + B). This is an attribute check, not this leg's method.

## Method

The matrix descent search of Thm 3.6(a): for t = 6, p = 2, n = 2, every Fricke-coset element with a + d = n
(N and −N have the same square, so a + d = −n adds nothing) and |a|, |b|, |c| ≤ K is enumerated for
K = 2, 4, 8, 16, 32; N² is formed as an integer matrix ((√p N)²/p, divisibility asserted), its determinant, trace and
Γ₀(p) congruence asserted, and it is reduced to its canonical R/L class (the core). The set of classes reached is the
same in every box: the class of the symmetric form (−2, 4, 2). The **no** cells are exact, not search-bounded: the
identity (3.22) — the fixed-point form of N² is n·(pc, p(d − a), −b) — is checked symbolically with sympy (it holds
identically, without the determinant relation) and on every N found, so no N² has odd content and neither content-1
class can be reached. The three printed forms are placed in their classes the same way and shown to be the three
classes of trace 6.

## What a reader should not take from this program

The "yes" rests on the explicit N found (18 of them in box 8), the "no" on (3.22). The independent
"content-invariance argument" mentioned at l. 971–973 is not reproduced. Reducedness is checked under Gauss's
convention only.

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
cd <repo>/computations/RA-027/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

No input, no network, no randomness. Python 3.14.4 standard library, and sympy 1.14.0 (the symbolic check of (3.21)–(3.22)).

## The pinned run

`output.txt` is the whole output of the run reported here: started Mon Nov 23 10:34:38 UTC 2026 (`date -u`), under `nice -n 10`,
wall-clock **0.217 s** (measured by the shell around the run; last line of `output.txt`).
`compute.py` sha256 `de23c75ed20a74b041af40a4a1d2755167a26b1bc71de3721dfadc9906e2266e`; `output.txt` sha256 `1fcdb1bb60a06d0efa1e8109cfe71c6907409fb86f1d4617a1763154bcf545e3`.

## Verdict per printed value (cut from `output.txt`, 17 rows)

| value | printed | computed | verdict |
|---|---|---|---|
| (3.33) t + 2 = 8 = p n^2 | 8 = 2*2^2 | 8 = 2*2^2 | REPRODUCES |
| (3.33) p | 2 | 2 | REPRODUCES |
| (3.33) n | 2 | 2 | REPRODUCES |
| classes of discriminant 32 | 3 | 3 | REPRODUCES |
| form (-4, 4, 1): content | 1 | 1 | REPRODUCES |
| form (-4, 4, 1): descends from Gamma0(2)+ | no | no | REPRODUCES |
| form (-4, 4, 1): reduced (Gauss: 0<B<sqrt D, sqrt D-B<2\|A\|<sqrt D+B) | reduced | reduced | REPRODUCES |
| form (-2, 4, 2): content | 2 | 2 | REPRODUCES |
| form (-2, 4, 2): descends from Gamma0(2)+ | yes | yes | REPRODUCES |
| form (-2, 4, 2): reduced (Gauss: 0<B<sqrt D, sqrt D-B<2\|A\|<sqrt D+B) | reduced | reduced | REPRODUCES |
| form (-1, 4, 4): content | 1 | 1 | REPRODUCES |
| form (-1, 4, 4): descends from Gamma0(2)+ | no | no | REPRODUCES |
| form (-1, 4, 4): reduced (Gauss: 0<B<sqrt D, sqrt D-B<2\|A\|<sqrt D+B) | reduced | reduced | REPRODUCES |
| the three printed forms are the three classes | yes | yes | REPRODUCES |
| exactly one content is even | 1 | 1 | REPRODUCES |
| exactly one class descends | 1 | 1 | REPRODUCES |
| (-2,4,2) is the symmetric class: matrix [[1,-2],[-2,5]] symmetric | symmetric | symmetric | REPRODUCES |

**Summary line:** `RA-027 impl-b: 17 values · 17 reproduce · 0 differ · 0 undetermined`
