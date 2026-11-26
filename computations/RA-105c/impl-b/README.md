# RA-105c · implementation B (method 2) — Theorem 10.5's table, t = 3..12, with Remarks 10.4 and 10.6

## Paper

*The Root Atlas of the Modular Neighborhood* — served source `Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256
`4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (checked with `shasum -a 256` before any program
was written, and again by the README builder); served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`,
sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (checked). Every line number is a
`B1-PUB.md` line.

## The printed claim

*B1-PUB.md l. 3346–3396, verbatim:*

> > **Remark 10.4 (two senses of primitive).** Two notions of primitivity occur in this paper and
> > they are not the same. A *form* is primitive when its content — the gcd of its coefficients, as
> > in §3.1 — is $1$; an *element* is primitive in the sense just defined. The counts differ: over
> > $t = 3, \dots, 12$ the number $h^{+}(t^2-4)$ of classes of primitive forms of discriminant
> > $t^2 - 4$ and the number of element-primitive classes disagree at $t = 6, 10, 11$. Throughout
> > this section *primitive* means element-primitive.
>
> > **Theorem 10.5 (finiteness under the primitivity filter).** *On $X(1)$, every trace value carries
> > finitely many primitive classes — the parabolic value $t = 2$ included, where the count is $2$ by
> > Corollary 10.3. At every hyperbolic trace the primitive count is finite because the total class
> > count is finite — the number of classes of binary quadratic forms of a given discriminant being
> > finite, which is classical [5, 6] and is not derived here — and the primitive count is bounded
> > above by it.*
> >
> > *Verified by explicit count at $t = 3, \dots, 12$. No primitivity count has been computed at
> > $G(4)$, $G(5)$ or $G(6)$, and nothing is claimed about their trace values.*
>
> The counts were obtained from a criterion rather than asserted. Write $p_k(s)$ for the trace of the
> $k$-th power of an element of trace $s$, given by the power-trace recursion
>
> $$x_0 = 2, \qquad x_1 = s, \qquad x_k \;=\; s\,x_{k-1} - x_{k-2} \quad (k \ge 2), \tag{10.5}$$
>
> with $p_k(s) = x_k$. Then a *hyperbolic* trace $t$ carries a non-primitive class if and only if
>
> $$t \;=\; p_k(s) \qquad \text{for integers } s \ge 3,\; k \ge 2. \tag{10.6}$$
>
> At $t = 2$ the non-primitive classes are the $T^{\,n}$ with $|n| \ge 2$, by Corollary 10.3.
>
> Over $t = 3, \dots, 12$ this gives the three counts — classes of primitive forms of discriminant
> $t^2-4$, all classes counted with orientation, and primitive classes:
>
> | $t$ | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
> |---|---|---|---|---|---|---|---|---|---|---|
> | $h^{+}(t^2-4)$ | 1 | 2 | 2 | 2 | 2 | 4 | 2 | 4 | 2 | 4 |
> | all classes | 1 | 2 | 2 | 3 | 3 | 4 | 2 | 6 | 3 | 4 |
> | primitive | 1 | 2 | 2 | 3 | 2 | 4 | 2 | 6 | 3 | 4 |
>
> *Verification.* The element-primitive counts $1, 2, 2, 3, 2, 4, 2, 6, 3, 4$ at $t = 3, \dots, 12$
> were computed twice by structurally unrelated routines — the power-trace recursion (10.5) and an
> independent enumeration of reduced-form cycles — and differ from the total class count at exactly
> one trace in that range [App. A].
>
> > **Remark 10.6 (the one non-primitive hyperbolic trace in the range).** Over $3 \le t \le 12$
> > exactly one trace carries a non-primitive class, namely $t = 7$, the square of $X(1)$'s systolic
> > element:
> > $$\operatorname{tr}(A^2) \;=\; 3^2 - 2 \;=\; 7, \qquad \operatorname{tr} A = 3. \tag{10.7}$$
> > Its discriminant factors as
> > $$t^2 - 4 \;=\; 45 \;=\; 3^2\cdot 5, \qquad D_0 = 5, \quad f = 3, \tag{10.8}$$
> > so the one imprimitive trace in the range returns to $\mathbb Q(\sqrt 5)$ one conductor up. The
> > identification was reached here from the recursion (10.5), and independently from a word-length
> > census.

## The quantities, and where each definition is pinned

- **primitive** — l. 3338 and l. 3351: element-primitive, not a proper power of another element.
- **h⁺(t² − 4)** — l. 3349–3350: the number of classes of primitive forms of discriminant t² − 4; computed as the
  number of trace-t classes whose fixed-point form (3.3) has content 1.
- **all classes** — l. 3375: all classes, counted with orientation (SL(2,ℤ) classes of trace t).
- **"differ from the total class count at exactly one trace"** (l. 3385–3386) and Rem 10.6 — the traces where the
  primitive count is below the total.

## Method

The power-trace recursion with matrix enumeration. The classes at each t are found by matrix enumeration and reduced
to canonical R/L words (RA-012's method 2, the same core). The recursion (10.5) gives p_k(s); every solution of
t = p_k(s) with s ≥ 3, k ≥ 2, t ≤ 12 is listed (only (t, s, k) = (7, 3, 2)); for each, every class A at trace s is
raised to Aᵏ as a matrix and reduced, which names the non-primitive classes at t. Primitive = all − non-primitive.
Internal cross-checks (asserted): p_k(s) equals the trace of the k-th matrix power for s = 3..7, k = 0..5; the
non-primitive classes from the recursion are exactly the classes whose canonical cyclic word is periodic.

## What a reader should not take from this program

It does not touch t = 2 (Corollary 10.3's count of 2 is a proof, not a computation in this leg), and it makes no
statement beyond t = 12, nor at G(4), G(5), G(6).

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
cd <repo>/computations/RA-105c/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

No input, no network, no randomness. Python 3.14.4 standard library.

## The pinned run

`output.txt` is the whole output of the run reported here: started Mon Nov 23 10:36:26 UTC 2026 (`date -u`), under `nice -n 10`,
wall-clock **0.038 s** (measured by the shell around the run; last line of `output.txt`).
`compute.py` sha256 `0470d04c564ba29cabd8c58b946da54f5de85b6bd38e3805c0ff48da8ee575aa`; `output.txt` sha256 `2bedb66153dc55494ca04e56789816b8de759ef9f405410c6a66bad6178efbac`.

## Verdict per printed value (cut from `output.txt`, 38 rows)

| value | printed | computed | verdict |
|---|---|---|---|
| t= 3 h+(t^2-4) | 1 | 1 | REPRODUCES |
| t= 4 h+(t^2-4) | 2 | 2 | REPRODUCES |
| t= 5 h+(t^2-4) | 2 | 2 | REPRODUCES |
| t= 6 h+(t^2-4) | 2 | 2 | REPRODUCES |
| t= 7 h+(t^2-4) | 2 | 2 | REPRODUCES |
| t= 8 h+(t^2-4) | 4 | 4 | REPRODUCES |
| t= 9 h+(t^2-4) | 2 | 2 | REPRODUCES |
| t=10 h+(t^2-4) | 4 | 4 | REPRODUCES |
| t=11 h+(t^2-4) | 2 | 2 | REPRODUCES |
| t=12 h+(t^2-4) | 4 | 4 | REPRODUCES |
| t= 3 all classes | 1 | 1 | REPRODUCES |
| t= 4 all classes | 2 | 2 | REPRODUCES |
| t= 5 all classes | 2 | 2 | REPRODUCES |
| t= 6 all classes | 3 | 3 | REPRODUCES |
| t= 7 all classes | 3 | 3 | REPRODUCES |
| t= 8 all classes | 4 | 4 | REPRODUCES |
| t= 9 all classes | 2 | 2 | REPRODUCES |
| t=10 all classes | 6 | 6 | REPRODUCES |
| t=11 all classes | 3 | 3 | REPRODUCES |
| t=12 all classes | 4 | 4 | REPRODUCES |
| t= 3 primitive | 1 | 1 | REPRODUCES |
| t= 4 primitive | 2 | 2 | REPRODUCES |
| t= 5 primitive | 2 | 2 | REPRODUCES |
| t= 6 primitive | 3 | 3 | REPRODUCES |
| t= 7 primitive | 2 | 2 | REPRODUCES |
| t= 8 primitive | 4 | 4 | REPRODUCES |
| t= 9 primitive | 2 | 2 | REPRODUCES |
| t=10 primitive | 6 | 6 | REPRODUCES |
| t=11 primitive | 3 | 3 | REPRODUCES |
| t=12 primitive | 4 | 4 | REPRODUCES |
| primitive differs from the total at exactly one trace | one trace | 1 trace(s): [7] | REPRODUCES |
| Rem 10.4: h+ and primitive counts disagree at | 6, 10, 11 | 6, 10, 11 | REPRODUCES |
| Rem 10.6: the traces carrying a non-primitive class | 7 | 7 | REPRODUCES |
| Rem 10.6: that class is the square of the trace-3 (systolic) class | A^2, tr A = 3 | A^2, tr A = 3 | REPRODUCES |
| (10.7) tr(A^2) = 3^2 - 2 | 7 | 7 | REPRODUCES |
| (10.8) t^2 - 4 = 45 = 3^2 * 5 | 45 = 3^2*5 | 45 = 3^2*5 | REPRODUCES |
| (10.8) D0 | 5 | 5 | REPRODUCES |
| (10.8) f | 3 | 3 | REPRODUCES |

**Summary line:** `RA-105c impl-b: 38 values · 38 reproduce · 0 differ · 0 undetermined`
