# RA-013 · implementation B (method 2) — the conductor sum, §2.2 text and Remark 2.5 (2.14)

## Paper

*The Root Atlas of the Modular Neighborhood* — served source `Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256
`4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (checked with `shasum -a 256` before any program
was written, and again by the README builder); served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`,
sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (checked). Every line number is a
`B1-PUB.md` line.

## The printed claim

*B1-PUB.md l. 473–492, verbatim:*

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
>
> > **Remark 2.5 (the imprimitive third class at $t = 6$).** The oriented class counts
> > $1, 2, 2, 3$ at $t = 3, 4, 5, 6$ were obtained here from cycles of reduced indefinite forms,
> > and they reproduce exactly a count obtained from an enumeration of reduced words in the
> > generators — a different route to the same four numbers. The decomposition
> > $$3 \;=\; h^{+}(32) + h^{+}(8) \;=\; 2 + 1 \tag{2.14}$$
> > identifies the third class at $t = 6$ as the imprimitive one, sitting at the non-fundamental
> > discriminant $32$ over the fundamental $8$. Both computations were carried out inside the same
> > project; the agreement is corroboration, and is reported as such rather than as independent
> > confirmation.

## The quantities, and where each definition is pinned

- **oriented class count at t** — as in RA-012: the number of SL(2,ℤ) conjugacy classes of trace t (t ≥ 3); the
  sentence at l. 473–474 is the claim under test here, so the count is taken from the matrices, not from the sum.
- **h⁺(Δ)** — l. 443 and Rem 10.4 (l. 3349–3350): the number of proper classes of primitive forms of discriminant Δ.
- **"the third class at t = 6 … the imprimitive one, sitting at the non-fundamental discriminant 32 over the
  fundamental 8"** (l. 489–490) — read as: exactly one of the three classes has content > 1, its content is 2, and
  its primitive part has discriminant 32/2² = 8, which is fundamental.
- **"f prime"** over "Table 2.1's range" — the traces t ≤ 12 with f prime are 6, 7, 10, 11 (computed).

## Method

The count at t is the number of canonical R/L keys among the trace-t matrices (RA-012's method 2, the same core).
Each h⁺(Δ), Δ = d²D₀ with d ∣ f, is evaluated **separately**: find the least u ≥ 1 with s² − Δu² = 4; the map
(A, B, C) ↦ [[(s − Bu)/2, −Cu], [Au, (s + Bu)/2]] is a class-for-class bijection from primitive forms of
discriminant Δ to SL(2,ℤ) classes of trace s whose fixed-point form has content exactly u; so h⁺(Δ) is the number of
canonical keys at trace s with content u. The sum over d ∣ f is then compared with the count at t. Two named internal
cross-checks, both asserted: (1) each h⁺(Δ) equals the content-(f/d) class count at trace t itself; (2) each h⁺ of
the printed instances is evaluated a second time at the **second** Pell solution (s₂, u₂) = ((s² + Δu²)/2, su),
a different trace in every case (7, 34, 47, 98, 119), with the same result.

Note on independence: at the least Pell solution, only h⁺(5) (for t = 7) lands at a trace other than t itself
(s = 3); for Δ = 8, 13, 24, 32, 45, 96, 117 the least solution has s = t, so there the first evaluation is a
content split of the trace-t classes. The second-Pell cross-check is what puts every h⁺ at a different trace.

## What a reader should not take from this program

It checks the conductor sum at t = 3..12 only. It does not reduce forms, so it says nothing about which reduced form
represents which class. The general formula Σ_{d∣f} h⁺(d²D₀) is checked over the table's range, not proved.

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
cd <repo>/computations/RA-013/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

No input, no network, no randomness. Python 3.14.4 standard library.

## The pinned run

`output.txt` is the whole output of the run reported here: started Mon Nov 23 10:33:22 UTC 2026 (`date -u`), under `nice -n 10`,
wall-clock **1.374 s** (measured by the shell around the run; last line of `output.txt`).
`compute.py` sha256 `31940bbe5c5438725e7fcebae21771bf5e13d5105b3801d0c6e871ba49f12848`; `output.txt` sha256 `4f4a675870b0d9b0ccfbdcf78c11ecac9d34ff1fd8e7426a8ed69f5942c14d57`.

## Verdict per printed value (cut from `output.txt`, 22 rows)

| value | printed | computed | verdict |
|---|---|---|---|
| t=6 oriented class count | 3 | 3 | REPRODUCES |
| t=6 h+(32) | 2 | 2 | REPRODUCES |
| t=6 h+(8) | 1 | 1 | REPRODUCES |
| t=7 oriented class count | 3 | 3 | REPRODUCES |
| t=7 h+(45) | 2 | 2 | REPRODUCES |
| t=7 h+(5) | 1 | 1 | REPRODUCES |
| t=10 oriented class count | 6 | 6 | REPRODUCES |
| t=10 h+(96) | 4 | 4 | REPRODUCES |
| t=10 h+(24) | 2 | 2 | REPRODUCES |
| t=11 oriented class count | 3 | 3 | REPRODUCES |
| t=11 h+(117) | 2 | 2 | REPRODUCES |
| t=11 h+(13) | 1 | 1 | REPRODUCES |
| f prime -> count exceeds h+(D) by h+(D0), traces in range | holds at 6,7,10,11 | holds at 6,7,10,11 | REPRODUCES |
| count = sum_{d\|f} h+(d^2 D0), t = 3..12 | holds | holds | REPRODUCES |
| oriented class count at t=3 | 1 | 1 | REPRODUCES |
| oriented class count at t=4 | 2 | 2 | REPRODUCES |
| oriented class count at t=5 | 2 | 2 | REPRODUCES |
| oriented class count at t=6 | 3 | 3 | REPRODUCES |
| (2.14) count at t=6 | 3 | 3 | REPRODUCES |
| (2.14) h+(32) | 2 | 2 | REPRODUCES |
| (2.14) h+(8) | 1 | 1 | REPRODUCES |
| third class at t=6: imprimitive, disc 32 over fundamental 8 | one class, content 2, primitive part disc 8 (fundamental: True) | one class, content 2, primitive part disc 8 (fundamental: True) | REPRODUCES |

**Summary line:** `RA-013 impl-b: 22 values · 22 reproduce · 0 differ · 0 undetermined`
