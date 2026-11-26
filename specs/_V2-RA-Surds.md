# V2 statement fidelity — RootAtlas.Surds

edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · pdf e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f · 2026-11-23T11:50:32Z
verdicts_clock: 2026-11-23T11:54:30Z
Reader: fresh context; neither V₁'s reasoning nor the Lean coder's seen. `RootAtlas/Surds/Solution.lean` absent at dispatch (ls: No such file). `specs/_V1-RA-Surds.md`, the `V1:` lines' reasons and `RootAtlas/Surds/BUILD-LOG.md` not read (spec sections 1–6 read with `V1:` lines filtered out). Source: `B1-PUB.md` read by `sed -n` at every leg's range and its leaned-on lines (l. 275–290, 320–560, 695–712, 1155–1170, 1230–1240, 1300–1370, 1715–1745, 3000–3015, 3090–3120); PDF by `pdftotext -layout` for Table 2.1, Remark 2.3, Prop 2.7, (2.24), 3.52549, Remark 9.4's title and Remark 5.11's last sentence — all agree with the source.
Mechanical checks: every declaration of `Challenge.lean` (3 definitions, 38 theorems; docstrings stripped, whitespace normalised) is identical to its spec's §5 / §3.1 Lean text — 41 / 41, 0 mismatches (scratch `V2/cmp.py`); `Challenge.olean` built 11:48 at mathlib `db584cd6` (the statements elaborate); `Real.arcosh x = log(x + √(x² − 1))` and `Real.goldenConj = (1 − √5)/2` read at the pin.

## Definitions

| definition | used by | defining locus | verdict | reading |
|---|---|---|---|---|
| `gap` | RA-006/010/014a | (2.2) l. 353; (2.1) l. 337–339 | V2-GREEN | √(4 − (2cos(π/m))²) is the first expression of (2.2) with λ_m of (2.1) inline; "= 2sin(π/m)" stays a claim (ra_006_gap), not absorbed. The paper's object. |
| `H` | RA-006/008/010/014a/019/097 | (2.3) l. 357 | V2-GREEN | ∏ over k ∈ [1, ⌈m/2⌉ − 1] of 2sin(kπ/m), literal. Hand checks: m = 2 empty product 1 = √(2/2); m = 3 → 2sin(π/3) = √3; m = 4 → 2sin(π/4) = √2; m = 5 → k = 1, 2. Not the closed form (2.7), not the full product (2.6). The paper's object. |
| `IsFundDisc` | RA-006/011/014a | l. 364–367, (2.12) l. 441 | V2-GREEN | Positive fundamental discriminant (D ≡ 1 mod 4 squarefree, or 4m with m ≡ 2, 3 mod 4 squarefree) — the D₀ the tables print (8, 24, 12, 60, 140), not the squarefree kernel. It admits D = 1 (as the standard literature form does); D₀ = 1 never arises where it is used, since t² − 4 is not a square for |t| > 2, so no statement is eased by it. The paper's object. |

## Theorems

| theorem | leg | verdict | reading |
|---|---|---|---|
| `ra_006_gap` | RA-006 | V2-GREEN | (2.2) for every order m ≥ 2; ℝ; λ_m the positive representative of (2.1). |
| `ra_006_conductor` | RA-006 | V2-GREEN | "the conductor f and the fundamental discriminant D₀" as ∃! (f, D₀), f > 0, t² − 4 = f²D₀ over t : ℤ, abs t > 2 (hyperbolic, sign-free). True and the print's definite articles. |
| `ra_006_eigen_gap` | RA-006 | V2-GREEN | (2.4) under (2.12) as hypothesis — the hypothesis is the definition of f, D₀ (paired with the ∃! above), not the hard step. |
| `ra_008_prod_sin` | RA-008 | V2-GREEN | (2.6), m ≥ 2, full product over 1..m − 1. |
| `ra_008_fold` | RA-008 | V2-GREEN | (2.7) split by parity, m/2 real under √, as printed. |
| `ra_008_deg` | RA-008 | V2-GREEN | "square root of an integer" (n : ℕ suffices, H ≥ 0) and deg_ℚ ≤ 2, with IsIntegral closing the minpoly-is-0 loophole. |
| `ra_010_coincidence` | RA-010 | V2-GREEN | (2.11) and λ_4 = γ(4) = H(4) = √2 ("one number"). |
| `ra_010_triple_unique` | RA-010 | V2-GREEN | "at no other order whatever" over every m ≥ 2, as an iff (m = 4 holds by the coincidence). |
| `ra_010_cos_eq_sin` | RA-010 | V2-GREEN | "2cos(π/m) = 2sin(π/m) already forces m = 4", unbounded. |
| `ra_011_separation` | RA-011 | V2-GREEN | Prop 2.4's first sentence, both halves (f = 0 impossible as t² − 4 > 0). |
| `ra_011_table` | RA-011 | V2-GREEN | Caption over 3 ≤ t ≤ 12 (the hyperbolic part of "t ≤ 12"): f > 1 exactly at the four rows. Hand check of t = 3..12: f = 1 at t² − 4 ∈ {5, 12, 21, 60, 77, 140}; f = 2, 3, 2, 3 at 32, 45, 96, 117 with D₀ 8, 5, 24, 13 — the print. PDF Table 2.1 agrees. |
| `ra_011_rows` | RA-011 | V2-GREEN | Rows' equations and D₀ fundamental. |
| `ra_011_returns` | RA-011 | V2-GREEN | The four simplified cells; t = 10 printed unsimplified, nothing added. |
| `ra_014a_forced` | RA-014a | V2-GREEN | (2.15) for every odd n as printed (no lower bound); n = 1 true (H(1) = H(2) = 1). |
| `ra_014a_forced_instances` | RA-014a | V2-GREEN | "Hence": H(6) = H(3), H(10) = H(5). |
| `ra_014a_sqrt2_torsion` | RA-014a | V2-GREEN | R2-a (2sin(π/4) = γ(4) = √2), R2-b (H(4) = √(4/2) = √2), R2-c (λ_4 = √2). |
| `ra_014a_involution` | RA-014a | V2-GREEN | R2-e: t ↦ √(4 − t²) squares to the identity on [0, 2]; √2 its only fixed point there. |
| `ra_014a_only_there` | RA-014a | V2-GREEN | Prop 2.6 "coincide only there" for the order-indexed descriptions, m ≥ 2. |
| `ra_014a_sqrt2_traveling` | RA-014a | V2-GREEN | R2-d: det 1, trace 6, anchors 1 ± √2 (z = −1/2 handled: LHS 0 ≠ −1/2), ℓ = 2 arcosh(3) = 4 log(1 + √2) by l. 283–284's convention, 3.52549… as [3.52549, 3.52550), f = 2 over D₀ = 8. |
| `ra_014a_sqrt3` | RA-014a | V2-GREEN | R3-a, R3-b, R3-c, R3-d (f = 1, D₀ = 12, ℓ = 2 log(2 + √3), N(ε) = +1 as the conjugate product). |
| `ra_014a_sqrt5` | RA-014a | V2-GREEN | R5-a (H(5) as the printed two-factor product = √5), R5-b, R5-c (φ² − φ⁻² = √5, ℓ = 2 arcosh(3/2) = 4 log φ, f = 1, D₀ = 5). |
| `ra_014b_r3e` | RA-014b | V2-GREEN | χ ≠ 1 mod 3 is exactly χ₋₃ (the group of units mod 3 has order 2); 1/(3√3) = L(1, χ)/π is the printed identity (true: L(1, χ₋₃) = π/(3√3)). NEEDS-DEVELOPMENT not judged. |
| `ra_014b_r5d` | RA-014b | V2-GREEN | χ ≠ 1, χ² = 1 mod 5 is exactly χ₅; ε written as φ is the print's own ε at D₀ = 5 (Table 2.2 row t = 3), the hard content stays the L-value. True (h = 1, ε = φ). |
| `ra_019_h10` | RA-019 | V2-GREEN | (2.24): H(10) = √(10/2) = √5, nineteen printed decimals as an interval; √5 = 2.2360679774997896964 09… lies in it. PDF prints the same digits. |
| `ra_041_sq` | RA-041 | V2-GREEN | (4.11) as printed, q ≥ 3. |
| `ra_041_rational_iff` | RA-041 | V2-GREEN | (4.13) iff over every integer q ≥ 3 ("λ_q² ∈ ℚ" as membership in the image of ℚ). |
| `ra_041_values` | RA-041 | V2-GREEN | λ_3² = 1, λ_4² = 2, λ_6² = 3. |
| `ra_042a_term_by_term` | RA-042a | V2-GREEN | (4.14) on orders q ≥ 3 × levels p ≥ 1 squarefree (Thm 4.5's notation, l. 1236): the graph of 3 ↦ 1, 4 ↦ 2, 6 ↦ 3. |
| `ra_042a_one_enumeration` | RA-042a | V2-GREEN | "the levels p at which the first rung is elliptic" read through Prop 4.1's own "that is" (√p < 2, l. 1163–1164) — a declared reading, not an easing; equal to the image of q ↦ λ_q². With ra_041_rational_iff and the term-by-term graph it carries the printed "same enumeration". |
| `ra_054_square_trace` | RA-054 | V2-GREEN | TST = [[λ, λ² − 1], [1, λ]]: trace 2λ for the representatives written, tr((TST)²) = 4λ² − 2 sign-free — a PSL(2, ℝ) statement. |
| `ra_054_values` | RA-054 | V2-GREEN | 6 at q = 4, 10 at q = 6, 4φ + 2 at q = 5 (4λ₅² − 2 with λ₅² = φ + 1), (5.35) 4φ + 2 ∉ ℤ. |
| `ra_054_no_integer_representative` | RA-054 | V2-GREEN | "not repairable by any choice of representative": no SL(2, ℝ) conjugate of the square equals ±N, N ∈ SL(2, ℤ). Conjugation in the paper's own group PSL(2, ℝ); the strength printed. |
| `ra_097_two_routes` | RA-097 | V2-GREEN | (9.12) "respectively": H(5) = φ + φ⁻¹ = √5 and √(3² − 4) = φ² − φ⁻² = √5. |
| `ra_097_factor` | RA-097 | V2-GREEN | (9.13) at φ, as printed. |
| `ra_097_seam_iff` | RA-097 | V2-GREEN | (9.14) over every real x ≠ 0 (beyond: true; see below). |
| `ra_097_vieta` | RA-097 | V2-GREEN | Rem 9.4's first sentence over any field, "the roots" as the factorisation. |
| `ra_097_sum_reading` | RA-097 | V2-GREEN | "φ − φ⁻¹ = φ + φ′ once φφ′ = −1, and that sum is s = 1": the conditional for all x ≠ 0, y, and the three φ facts. |
| `ra_097_silver_open` | RA-097 | V2-GREEN | 1 + √2: norm −1, trace 2 ≠ 1, and the seam stays open (u² − u⁻² = 4√2 ≠ 2√2 = u + u⁻¹). |

## Per leg

- RA-006: V2-GREEN
- RA-008: V2-GREEN
- RA-010: V2-GREEN
- RA-011: V2-GREEN
- RA-014a: V2-GREEN
- RA-014b: V2-GREEN
- RA-019: V2-GREEN
- RA-041: V2-GREEN
- RA-042a: V2-GREEN
- RA-054: V2-GREEN
- RA-097: V2-GREEN

## Drifts

None. No statement assumes its own hard step: the hypotheses carried are the paper's conditions (orders m ≥ 2, q ≥ 3; |t| > 2; Odd n; Thm 4.5's p ≥ 1 squarefree), the defining relation (2.12) for f and D₀ (whose existence and uniqueness is itself a theorem, ra_006_conductor), the object-naming hypotheses on χ (RA-014b), and "the roots" as a factorisation (ra_097_vieta). No definition is a neighbour that makes a theorem easier. The sign convention holds throughout: traces enter as positive representatives fixed by (2.1)/(4.10), integer traces as |t| > 2, and every trace-of-square or t² − 4 statement is sign-free.

Not V2-CC: every printed statement read is true in the served edition. The one vacuity hazard — (9.14) read literally at the single number φ, a biconditional between two true facts — is met by the beyond reading below, which the print's own "Since (9.13)" and "i.e." carry.

## RA-097's beyond mark

`ra_097_seam_iff` states, for every real x ≠ 0: x² − x⁻² = x + x⁻¹ ⇔ x − x⁻¹ = 1, and x − x⁻¹ = 1 ⇔ x² − x − 1 = 0. The general form is true for everything it quantifies over: x² − x⁻² = (x − x⁻¹)(x + x⁻¹) and x + x⁻¹ = (x² + 1)/x ≠ 0 for real x ≠ 0, so the first iff is cancellation; the second is multiplication by x ≠ 0. The printed statement — "the two expressions in (9.12) are equal if and only if φ − φ⁻¹ = 1, i.e. φ² − φ − 1 = 0" — is not a separately named theorem; it is the immediate corollary at x := φ (φ ≠ 0 from φ > 0), with the two expressions themselves named in `ra_097_two_routes` and (9.13) in `ra_097_factor`. The mark is right: the leg proves more than the literal φ-statement, and the more is true.

## The record check ("not in the record" carries its grep)

RA-014a item 6 records a print-only check for "declared extension" and concludes the clause is NOT print-only. Re-run: `/usr/bin/grep -rn 'declared extension' Orchestrator/Papers/B1/` — root `Orchestrator/Papers/B1/`, 7 hits (B1-PUB.md:85 and :550, B1-FULL.md:84 and :539, section-1.md:76, section-2.md:229 and :414), the spec's count and loci exactly; no spec of this unit claims any clause print-only or absent from the record, so nothing goes back to M.

## Mismatch rule

None found: the brief's header and body name the same unit (RootAtlas.Surds), the same eleven legs, the same source and PDF digests.

## Signature

shasum -a 256 RootAtlas/Surds/Challenge.lean = 545f08584f475d0e4c24fd1cb551c50fc0483b9b79cfa4cca82bd9951459d2a6, equal to formalization.yaml statement_sha256_draft (545f08584f475d0e4c24fd1cb551c50fc0483b9b79cfa4cca82bd9951459d2a6). Appended to formalization.yaml after the statement_sha256_draft lines:

```
statement_sha256: "545f08584f475d0e4c24fd1cb551c50fc0483b9b79cfa4cca82bd9951459d2a6"
v2_signed: "2026-11-23T11:54:30Z"
```

That digest is the freeze.

## Scan

The lane scan (forbidden scan word + the four retired names), `/usr/bin/grep -c -i -E`, on every file written, exit 1 (clean):

```
specs/_V2-RA-Surds.md:0
specs/RA-006.md:0
specs/RA-008.md:0
specs/RA-010.md:0
specs/RA-011.md:0
specs/RA-014a.md:0
specs/RA-014b.md:0
specs/RA-019.md:0
specs/RA-041.md:0
specs/RA-042a.md:0
specs/RA-054.md:0
specs/RA-097.md:0
RootAtlas/Surds/formalization.yaml:0
```

## Files written

- lean-papers/specs/_V2-RA-Surds.md (this file)
- lean-papers/specs/RA-006.md, RA-008.md, RA-010.md, RA-011.md, RA-014a.md, RA-014b.md, RA-019.md, RA-041.md, RA-042a.md, RA-054.md, RA-097.md (one `V2:` line appended to each)
- lean-papers/RootAtlas/Surds/formalization.yaml (statement_sha256 + v2_signed appended)
- scratch: Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Surds/scratch/V2/ (cmp.py, write_v2.py, paper.txt)
