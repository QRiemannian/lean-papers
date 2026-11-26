# RA-109 · implementation B

**Seat** c3b (family C3, side b), 2026-11-23. **Section E and the rows 4, 6–10 below were added on the coordinator's addendum** `atlas-lean/computations/ADDENDUM-c3b-table-11-1.md` (sha256 `a6ed86212eca53042ec2ef20daba30c7064a8d9d157c7ef6cca45a83e4de7a0a`, checked), which supplied a second census method for the five cells the first return left NOT DETERMINED. **Paper.** *The Root Atlas of the Modular Neighborhood*, served source
`Orchestrator/Papers/B1/draft/B1-PUB.md` sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`;
served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf` sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).

## The printed claim (B1-PUB.md l. 3497–3535, quoted exactly; l. 3489–3495, the "closed form for Θ(G(5))" paragraph, states that none is known and carries no value)

> **Pure and mixed traces at the even stages.** In $G(4)$ every realized trace is a rational
> integer or an integer multiple of $\sqrt 2$, never a mixed value $a + b\sqrt2$ with $ab \ne 0$;
> this is proved by Theorem 8.2, the odd integers excluded by the relation $ad - 2bc = 1$ and the
> mixed values by the shape of (8.10) itself. At $G(5)$ mixed traces occur, $3+\varphi$ and
> $4+3\varphi$ appearing already in the census of Proposition 7.10. At $G(6)$ the mixed values are
> excluded in the same way, by the coset grading (5.4), while the odd-integer exclusion has no
> analogue there, its place taken by a congruence modulo $3$ (§8.4); the absence of mixed traces is
> therefore proved at both even stages of this neighbourhood, and is recorded here only beside the
> $G(5)$ case, where mixed traces occur.
>
> **How large the realized sets are.** The sets of §8 lie inside the trace rings $\mathbb Z$,
> $\mathbb Z[\sqrt 2]$, $\mathbb Z[\varphi]$ and $\mathbb Z[\sqrt 3]$, and one may ask what
> proportion of a ring a group realizes. A finite enumeration — matched by population rather than
> by word length, at syllable depths $11$, $9$, $8$ for $q = 4, 5, 6$, giving $265{,}719$,
> $349{,}524$ and $488{,}280$ words, and counted in the Minkowski box $|t| \le X$,
> $|t^\sigma| \le X$ for $25 \le X \le 800$ — gives the following, against the ring's own exponent
> $2$ and with each group's structural hull as the second ambient.
>
> **Table 11.1.** *Two ambients, two orderings.*
>
> | $q$ | trace ring | fitted exponent in the ring | structural hull | density in the hull |
> |---|---|---|---|---|
> | $4$ | $\mathbb Z[\sqrt2]$ | $1.014$ | $\mathbb Z \cup \sqrt2\,\mathbb Z$ | $0.31$ |
> | $5$ | $\mathbb Z[\varphi]$ | $1.117$ | $\mathbb Z[\varphi]$ | $0.0005$ |
> | $6$ | $\mathbb Z[\sqrt3]$ | $1.023$ | $\mathbb Z \cup \sqrt3\,\mathbb Z$ | $0.35$ |
>
> The hull at $q = 5$ is the whole ring, there being no coset decomposition to confine the trace
> set. In the ring all three sets are sparse, their exponents clustering near $1$ against the
> ring's $2$, and the exponent of the non-arithmetic group is not the smallest of the three; in
> each group's own hull the picture separates the other way, $G(4)$ and $G(6)$ filling theirs while
> $G(5)$ occupies a proportion smaller by a factor of about $700$. A comparison of sparsity across
> these groups is therefore a statement about the ambient as much as about the group. For $q = 4$
> and $q = 6$ the closed forms of Theorem 8.2 and §8.4 fix the asymptotics — each realized set is a
> union of arithmetic progressions on the two lines of its hull, so its count in the box grows
> linearly in $X$ and its density in the hull tends to a positive constant — and the enumerated
> figures in those two rows measure the truncation. At $q = 5$ the asymptotics are open: the
> enumeration is finite, and its count carries a saturation figure recording the fraction of the
> enumerated set already inside the box, beyond which the exponent measures the truncation and not
> the group [App. A].

## The quantities, and where each definition is pinned

- **N(X)** (pinned from l. 3509–3512, "a finite enumeration … giving … words, and counted in the Minkowski box"): the
  number of distinct traces of the enumerated words with |t| ≤ X and |t^σ| ≤ X. The words' own literal traces are
  sign-distinguished, and no rotation trace occurs among them (every word trace has |t| ≥ 2, checked), so none is added.
  The page does not print the convention; the program reports the other three beside it.
- **The exponent**: the least-squares slope of log N(X) against log X. The page gives the range 25 ≤ X ≤ 800, not the
  points; pinned as the six doubling points X = 25, 50, …, 800 (the grid CC-A1 (a) proposes to print); the 21-point grid
  X = round(25·2^{j/4}) is reported for sensitivity.
- **Density in the hull**: N(X) divided by the number of hull elements in the same box, all signs, 0 once. The page
  states no single X for it; under the printed text it is a function of X over 25 ≤ X ≤ 800. CC-A1 §1 recovered the X the
  cells were actually counted at (X = ρ/8, ρ the largest |t| or |t^σ| over the enumerated traces); the program reports
  that box beside the page's.
- **Closed forms** (q = 4, 6): Theorem 8.2 (8.10), Θ(G(4)) = 2ℤ ∪ √2ℤ, and §8.4, Θ(G(6)) = {t ∈ ℤ : 3 ∤ t} ∪ √3ℤ, both
  "up to sign" with every value realized — so both signs, 0 once. On these lines t^σ = ±t, so the box is |t| ≤ X.

## Method (the brief's method 2)

- **q = 4, 6 — the closed forms.** Exact counts of the realized set and of the hull ℤ ∪ √dℤ in the box, by integer
  formulas (`isqrt`); the exponent fitted on the same six points; the densities at the six points and at X = 10⁶; the
  limits 1/√2 and (3 + √3)/6. Internal cross-checks: the formulas equal brute-force membership counts for X = 1…60; for
  every closed-form value with |t| ≤ 25 a det-1 Type-shaped witness of exactly that trace ((8.13), (8.14), the §8.4 lift
  and Fricke element) is built and checked; a PSL ball of each group (word length ≤ 12 in S, T, T⁻¹; 6,268 elements at
  q = 4 — the count Theorem 8.2's Verification prints — and 11,008 at q = 6) has every trace inside the closed form and
  none mixed.
- **q = 5 — the pair's second implementation.** `g5enum.enumerate_traces(5, 9)` over the 349,524 words (exact ℤ[φ],
  det = 1 per node); box membership exact for real X = (X₀ + X₁φ)/m by signs in ℤ[φ]; the ring count exact row by row in
  y with exact interval ends. The density is evaluated at every integer X in 25…800, and bounded over every real X in
  [25, 800] by N(n)/R(n + 1) ≤ density ≤ N(n + 1)/R(n). Internal cross-checks: ring count = brute force at X = 3, 7, 12,
  25; ring count / (4X²/√5) within 10⁻³ of 1 at X = 400, 800; the radius shortcut for N(X) = the direct box test at
  the six points.
- **Pure/mixed.** The closed forms and the ball controls above (q = 4, 6); the exact traces of (1,4) and (2,3) (q = 5).
- **Section E (addendum) — q = 4, 6 by the census in the Fricke floors.** The 265,719 / 488,280 words
  W = R^{a₁}S ⋯ R^{a_k}S of G(4) / G(6) are carried by diag(1, √p) into Γ0(2)⁺ / Γ0(3)⁺ (g T g⁻¹ = [[1,1],[0,1]],
  g S g⁻¹ = w_p) and multiplied as integer matrices, stored as (M, f) = M/√p^f, a product with f = 2 divided by p exactly;
  the Type model is asserted for every word. The helpers `mul`, `reduce`, `check_type`, `trace_key` are side b's
  RA-044 program, copied unmodified as `fricke_ra044.py` and loaded whole (its own census re-runs silently in this folder
  and must print its own summary `4 reproduce`). The conjugation preserves the trace, so these are the literal traces,
  sign-distinguished. **Cross-checks:** the signed trace set equals, value for value, the reused ℤ[√p] enumerator
  `g5enum` run on the original Hecke matrices (a second multiplication path; ℤ[√3] supplied at run time as RING[6] =
  (3, 0), the file unmodified); every trace lies in the closed form. Each cell is then computed under **(i)** the page
  as printed — density over every real X in [25, 800], bounded by N(n)/H(n + 1) ≤ density ≤ N(n + 1)/H(n) — and **(ii)**
  CC-A1's recovered box X = ρ/8 (ρ = the largest |t| = |t^σ| over the enumerated traces), and under four conventions
  (signed with rotation values left out — CC-A1's; signed, all word traces; signed + rotation traces; up to sign).
  On these lines t^σ = ±t, so the box is |t| ≤ X; hull ℤ ∪ √pℤ, all signs, 0 once; every count exact (squares of
  integers).

## How to run

```
cd lean-papers/computations/RA-109/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I -B compute.py
```

**Measured run time: 3.2 s** (wall clock, 2026-11-23T10:49:36Z, under `nice -n 10`; the first return's run took 1.8 s without section E).

## Verdicts (`output.txt`)

| # | printed value | computed | verdict |
|---|---|---|---|
| 1 | 265,719 words (q = 4, depth 11) | Σ_{k=1}^{11} 3^k = 265,719 | REPRODUCES |
| 2 | 349,524 words (q = 5, depth 9) | Σ 4^k = 349,524 (and the enumerator's node count) | REPRODUCES |
| 3 | 488,280 words (q = 6, depth 8) | Σ 5^k = 488,280 | REPRODUCES |
| 4 | q = 4 exponent 1.014 | census (E): 1.0136 → 1.014 (signed; with rotation traces 0.991, up to sign 1.027); the range 25..800 is the page's, so (i) = (ii). Closed form beside: 1.0043 | REPRODUCES |
| 5 | q = 5 exponent 1.117 | 1.1168 → 1.117 (signed, pinned); + rotation 1.087, up to sign 1.128, fine grid 1.123 | REPRODUCES |
| 6 | q = 6 exponent 1.023 | census (E): 1.0226 → 1.023 (signed; with rotation 0.988, up to sign 1.027). Closed form beside: 0.9969 | REPRODUCES |
| 7 | q = 4 density 0.31 | **(i)** [0.3592, 0.4135] over every real X in [25, 800] — no X gives 0.31; **(ii)** X = ρ/8 = 2029.75 (ρ = 11482√2): 2,165 / 6,929 = 0.312455 → 0.31, saturation 0.740 (also reached with all word traces or + rotation traces; up to sign 0.274 does not). Closed form beside: limit 1/√2 | DIFFERS (printed 0.31; computed 0.359–0.414 over the printed range) |
| 8 | q = 5 density 0.0005 | **over the printed range 25 ≤ X ≤ 800 the density lies in [0.00168, 0.03925]** (0.03657 at X = 25, 0.00168 at X = 800; up-to-sign denominator doubles these) — no X in the range gives 0.0005. At CC-A1's recovered box X = ρ/8 = 2117.68 (ρ = 4680 + 7578φ), outside the range: 3,905 / 8,022,261 = 0.000487 → 0.0005, saturation 0.636 | DIFFERS (printed 0.0005; computed 0.00168–0.0393 over the printed range) |
| 9 | q = 6 density 0.35 | **(i)** [0.4217, 0.4824] — no X in the range gives 0.35; **(ii)** X = ρ/8 = 4704.25 (ρ = 37634): 5,188 / 14,841 = 0.349572 → 0.35, saturation 0.672 (up to sign 0.304 does not reach). Closed form beside: limit (3 + √3)/6 | DIFFERS (printed 0.35; computed 0.422–0.482 over the printed range) |
| 10 | factor of about 700 (G(4) and G(6) against G(5)) | **(i)** at a common box X in 25..800: q4/q5 10.3 → 236.1, q6/q5 12.1 → 285.2; **(ii)** each row at its own ρ/8: 641.9 and 718.1 — only q = 6 rounds to 700 (rule: 650 ≤ f < 750) | DIFFERS |
| 11 | q = 4, 6: count linear in X, density → positive constant | N(2X)/N(X) → 2; density at X = 10⁶: 0.707107, 0.788675 = 1/√2, (3 + √3)/6 | REPRODUCES |
| 12 | G(4): never a mixed trace | none in (8.10); none in the 6,268-element ball | REPRODUCES |
| 13 | G(6): no mixed trace | none in §8.4's set; none in the 11,008-element ball | REPRODUCES |
| 14 | G(5): 3 + φ and 4 + 3φ occur (Prop 7.10's census) | tr(1,4) = 3 + φ, tr(2,3) = 4 + 3φ, both in the q = 5 enumeration | REPRODUCES |

Summary line: `RA-109 impl-b: 14 values · 10 reproduce · 4 differ · 0 undetermined` (the first return's line, before the addendum: `14 values · 8 reproduce · 1 differ · 5 undetermined`).

**The difference (row 8) is the one CC-A1 (a)/(b) names**
(`correction-wave/CC-A1-root-atlas-table-11-1-density-2026-10-29.md`, the density column counted at one box per row,
X = ρ/8, not over the printed range); this program reproduces CC-A1's q = 5 figures (3,905; 8,022,261; ρ; saturation)
exactly. **Rows 7 and 9 are the same finding at q = 4 and 6** (CC-A1 (a)/(b)): under the printed range no box gives the
printed densities; at X = ρ/8 the census reproduces CC-A1's 2,165 / 6,929 and 5,188 / 14,841 and the ρ values exactly.
**Row 10 is the finding CC-A1 (c) names:** the factor is 642 and 718 at the rows' own boxes and grows with X at a common
box. The closed-form figures (exponent → 1, densities 1/√2 and (3 + √3)/6) remain in section C as the groups' own
asymptotics; the printed 0.31 and 0.35 lie below them, as "the enumerated figures in those two rows measure the
truncation" says. Where the page leaves a convention open, the signed count with no rotation trace added (the words' own
traces — no rotation value is a word trace at q = 4, 6) reaches every printed cell, at (ii) for the densities.

## Reused, with sha256 (copied unmodified from `Orchestrator/Claude-Papers/No1-G5/phase-0/impl-b/`, read whole)

- `g5lib.py` `7e9ef95d973bbcdf03699aea019a9868c10e959906eb4a333981eaaad1e533bb` — exact pairs over ℤ[w] (w = φ, √2, √3 via
  the ring constant), matrices, exact signs in ℤ[φ], word matrices.
- `g5enum.py` `64e713f894fa0029f1270bae176cf132d3ccb0e2af4ed486d5cad37958091a3f` — the prefix-tree enumerator (q = 5; and, in section E, q = 4, 6 as the second path).
- `fricke_ra044.py` `8b19938c3adacbd4da82c4646ec13154117190d3fb4bbdc6e5d41d2e3babe346` — side b's
  `lean-papers/computations/RA-044/impl-b/compute.py`, copied unmodified, read whole (addendum permission); its
  `mul`, `reduce`, `check_type`, `trace_key` carry section E's integer-matrix census. Its helper block is identical to
  side b's `RA-N2/impl-b/compute.py` (sha256 `a58f2cb6…`), which was read and not copied.

`compute.py` is new (this seat); section E added on the addendum.

## What this program does not check

- Theorem 8.2 and §8.4 themselves: the closed forms are taken as printed; the ball controls test containment on a
  finite ball only, and the witnesses test the encoding of the realization half, not membership in the group beyond the
  Type shapes.
- Exponent fits use floats (declared); every count and box membership is exact.
- The saturation figure and "[App. A]" (CC-A1 W-F9: Appendix A has no §11 table).
