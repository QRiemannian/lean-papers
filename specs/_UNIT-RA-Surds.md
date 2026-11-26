# Unit summary — RootAtlas.Surds (step M)

- `unit:` RootAtlas.Surds · namespace `RootAtlas.Surds` · directory `lean-papers/RootAtlas/Surds/` · targets
  `RootAtlas.Surds.Challenge` / `.Solution`
- `paper:` The Root Atlas of the Modular Neighborhood
- `source_sha256:` 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 (2026-11-23T11:19:27Z) — matches the brief
- `pdf_sha256:` e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f (same clock) — matches the brief
- mathlib pin `db584cd6d46c92f209a44c0f1c829460d327499d`, Lean `v4.33.0`
- `summary_clock:` 2026-11-23T11:37:21Z

## Legs

| leg | file | status | beyond | route | theorems |
|---|---|---|---|---|---|
| RA-006 | `specs/RA-006.md` | SPEC-DRAFT | false | printed | `ra_006_gap`, `ra_006_conductor`, `ra_006_eigen_gap` |
| RA-008 | `specs/RA-008.md` | SPEC-DRAFT | false | printed | `ra_008_prod_sin`, `ra_008_fold`, `ra_008_deg` |
| RA-010 | `specs/RA-010.md` | SPEC-DRAFT | false | printed | `ra_010_coincidence`, `ra_010_triple_unique`, `ra_010_cos_eq_sin` |
| RA-011 | `specs/RA-011.md` | SPEC-DRAFT | false | printed | `ra_011_separation`, `ra_011_table`, `ra_011_rows`, `ra_011_returns` |
| RA-014a | `specs/RA-014a.md` | SPEC-DRAFT | false | printed | `ra_014a_forced`, `ra_014a_forced_instances`, `ra_014a_sqrt2_torsion`, `ra_014a_involution`, `ra_014a_only_there`, `ra_014a_sqrt2_traveling`, `ra_014a_sqrt3`, `ra_014a_sqrt5` |
| RA-014b | `specs/RA-014b.md` | SPEC-DRAFT — **NEEDS-DEVELOPMENT** | false | printed | `ra_014b_r3e`, `ra_014b_r5d` |
| RA-019 | `specs/RA-019.md` | SPEC-DRAFT | false | printed | `ra_019_h10` |
| RA-041 | `specs/RA-041.md` | SPEC-DRAFT | false | printed | `ra_041_sq`, `ra_041_rational_iff`, `ra_041_values` |
| RA-042a | `specs/RA-042a.md` | SPEC-DRAFT | false | printed | `ra_042a_term_by_term`, `ra_042a_one_enumeration` |
| RA-054 | `specs/RA-054.md` | SPEC-DRAFT | false | printed | `ra_054_square_trace`, `ra_054_values`, `ra_054_no_integer_representative` |
| RA-097 | `specs/RA-097.md` | SPEC-DRAFT | **true** | printed | `ra_097_two_routes`, `ra_097_factor`, `ra_097_seam_iff`, `ra_097_vieta`, `ra_097_sum_reading`, `ra_097_silver_open` |

- **Split (for V₁):** RA-014 → **RA-014a** (every formal cell of Tables 2.3–2.5 and Props 2.6–2.7 checkable at
  the pin) + **RA-014b** (the two printed L-value identities, R3-e 1/(3√3) = L(1, χ₋₃)/π and R5-d
  L(1, χ₅) = 2 log ε/√5 — no closed form of `DirichletCharacter.LFunction χ 1` at the pin; NEEDS-DEVELOPMENT,
  gap named in its item 4). RA-042a is the numeric half of RA-042 as dispatched and is not split again;
  RA-042b (the elliptic-generator clause) is the Generation unit's and is not specced here.
- **CC-CANDIDATE:** none. No printed statement in the unit was found false or vacuous as printed; the one
  vacuity hazard (Prop 9.3's "if and only if" about the fixed number φ) is handled by the variable reading in
  RA-097, marked `beyond: true` (see below).
- **beyond: true — one leg, RA-097,** against the dispatch table's "N": the brief's own rule for (9.12)–(9.14)
  ("a reading over a variable is a choice you justify from the print's own words and mark `beyond: true` if it
  proves more than printed"). `ra_097_seam_iff` states the biconditionals for every real x ≠ 0; the φ-instance
  is the printed statement. The leg is not built to a corrected wording; no `count_held`.
- **route:** all eleven files `route: printed`.

## Every definition the Challenge will introduce (one list)

All in RA-006's spec §3.1, written once, named in every spec that uses them:

1. `gap (m : ℕ) : ℝ := Real.sqrt (4 - (2 * Real.cos (Real.pi / m)) ^ 2)` — γ(m), (2.2), `B1-PUB.md` l. 353
   (λ_m from (2.1), l. 337–339). Used by RA-006, RA-010, RA-014a.
2. `H (m : ℕ) : ℝ := ∏ k ∈ Finset.Icc 1 (⌈(m : ℚ) / 2⌉₊ - 1), 2 * Real.sin (k * Real.pi / m)` — H(m), (2.3),
   l. 357. Used by RA-008, RA-010, RA-014a, RA-019, RA-097. (Also defined by the Cyclotomic unit — restated
   here, never imported.)
3. `IsFundDisc (D : ℕ) : Prop` — the fundamental discriminant (positive form) of (2.4) l. 365–367 and (2.12)
   l. 441, restated (copied) from `ms13IsFundDisc` (`ModularSurface/Now/Solution.lean:387`). Used by RA-006,
   RA-011, RA-014a. **The print wins over the design pointer here:** the design row says "D₀ squarefree"; the
   print says *fundamental discriminant* and tabulates D₀ = 8, 24, 12, 60, 140.

No other definition: λ_q, the length 2 arccosh(t/2), M-V1 (√(t² − 4)), M-V2 (√D₀), the matrices T, S, TST and
[[5, 2], [2, 1]], φ and φ′ are all inline or mathlib's. M-V3 is named as cited background [4], no definition.

## Mathlib names not found at the pin

- `Real.gold_mul_goldConj` — NOT FOUND (a spelling this seat tried; the pin's name is
  `Real.goldenRatio_mul_goldenConj`, FOUND, used).
- `Real.gold_add_goldConj` — NOT FOUND (pin's name `Real.goldenRatio_add_goldenConj`, FOUND, used).
- `Rat.cast`, `Int.cast`, `Int.natAbs` — NOT FOUND in mathlib (core/Batteries objects); no statement names
  them (casts are written as coercions).
- `Even` — AMBIGUOUS 2 sites (`Function.Even`, `DirichletCharacter.Even`); the root `Even` used in RA-008 is
  generated by `@[to_additive]` from `IsSquare` (`IsSquare FOUND _root_ Mathlib/Algebra/Group/Even.lean:57`).
- **Not at the pin as declarations (gaps, not names):** the product identity (2.6) (pin-check Z11) — RA-008
  takes the in-unit route through `Polynomial.X_pow_sub_one_eq_prod` and
  `Complex.norm_exp_I_mul_ofReal_sub_one`; closed-form L(1, χ) values — RA-014b NEEDS-DEVELOPMENT.

One FOUND line with its namespace (classifier of record):

```
irrational_sqrt_natCast_iff	FOUND _root_ Mathlib/NumberTheory/Real/Irrational.lean:133
```

## Declarations each leg targets (FOUND at the pin unless marked)

- **RA-006:** `Real.sqrt`, `Real.sin`, `Real.cos`, `Real.pi`, `Finset.prod`, `Finset.Icc`, `Nat.ceil`,
  `Squarefree`, `Nat.ModEq`, `Nat.sq_mul_squarefree`; `abs` (AMBIGUOUS 28 sites; the ℤ notation).
- **RA-008:** `Finset.prod`, `Finset.Icc`, `Real.sin`, `Real.sqrt`, `IsIntegral`, `minpoly`,
  `Polynomial.natDegree`, `IsPrimitiveRoot`, `Complex.isPrimitiveRoot_exp`, `Polynomial.X_pow_sub_one_eq_prod`,
  `Complex.norm_exp_I_mul_ofReal_sub_one`, `Real.sin_pi_sub`; `Odd`; `Even` (to_additive of `IsSquare`).
- **RA-010:** `Real.cos`, `Real.sin`, `Real.pi`, `Real.sqrt`, `Real.cos_pi_div_four`, `Real.sin_pi_div_four`.
- **RA-011:** `Real.sqrt`, `Squarefree`, `Nat.ModEq`.
- **RA-014a:** `Real.sqrt`, `Real.sin`, `Real.cos`, `Real.log`, `Real.arcosh`, `Real.goldenRatio`,
  `Real.goldenRatio_sq`, `Real.inv_goldenRatio`, `Matrix.det`, `Matrix.trace`, `Real.cos_pi_div_four`,
  `Real.sin_pi_div_four`, `Real.cos_pi_div_six`, `Real.sin_pi_div_three`, `Real.cosh_log`, `Set.Icc`, `Odd`.
- **RA-014b:** `DirichletCharacter`, `DirichletCharacter.LFunction`,
  `DirichletCharacter.LFunction_apply_one_ne_zero`, `Real.goldenRatio` — the evaluation itself is the gap.
- **RA-019:** `Real.sqrt`, `Finset.prod`, `Real.sin`, `Real.le_sqrt`, `Real.sqrt_lt'`.
- **RA-041:** `Real.cos`, `Real.pi`, `niven`, `niven_angle_eq`, `Real.cos_pi_div_three`,
  `Real.cos_pi_div_four`, `Real.cos_pi_div_six`, `Real.cos_sq`.
- **RA-042a:** `Real.cos`, `Real.sqrt`, `Squarefree`, `niven` (through RA-041).
- **RA-054:** `Matrix.trace`, `Matrix.det`, `Matrix.map`, `Matrix.inv`, `Matrix.trace_fin_two`,
  `Matrix.trace_mul_comm`, `Real.cos_pi_div_five`, `Real.goldenRatio`, `Real.goldenRatio_sq`,
  `irrational_sqrt_natCast_iff` (the second head's name, not a bare `irrational_sqrt`), `Irrational.ne_int`.
- **RA-097:** `Real.goldenRatio`, `Real.goldenConj`, `Real.goldenRatio_sq`, `Real.inv_goldenRatio`,
  `Real.goldenRatio_mul_goldenConj`, `Real.goldenRatio_add_goldenConj`, `Real.goldenRatio_ne_zero`,
  `Real.sqrt`, `Polynomial.X`, `Polynomial.C`, `Polynomial.ext`.

## The probe

One probe, first attempt: `…/units/Surds/scratch/M/probe.lean` (sha256 `be8d0d0e…28c0b9`, generated from the
eleven specs' Lean blocks; regenerated after the run and `cmp`-identical — each spec's §5 text is the probe's
text byte for byte), `import Mathlib`, the three definitions, 38 statements `:= by sorry`.

```
waitlean: clear at 2026-11-23T11:36:04Z (no wait) · lake env lean probe.lean · exit 0 · first error: none
(38 × "declaration uses `sorry`", 0 errors) · 6.35 s real · peak memory (maximum resident set size)
5695733760 bytes · finished 2026-11-23T11:36:11Z
```

## The one thing V₁ should look at hardest, per leg

- **RA-006:** the ∃! reading of "the conductor f and the fundamental discriminant D₀ of the field the class
  generates" as the unique (f > 0, `IsFundDisc D₀`) with t² − 4 = f²D₀ — and `IsFundDisc` (print) against the
  design's "squarefree"; also that `gap` is the √(4 − λ²) side so (2.2)'s "= 2 sin(π/m)" stays a claim.
- **RA-008:** the `IsIntegral ℚ (H m)` conjunct beside the degree bound (without it, `minpoly` = 0 makes the
  bound vacuous for a transcendental).
- **RA-010:** "at no other order whatever" read over every natural m ≥ 2 (orders), and the triple stated as an
  iff.
- **RA-011:** the caption "the seats of X(1) with f > 1 in the range t ≤ 12" read over 3 ≤ t ≤ 12 (t = 0, 1, 2
  are not hyperbolic, outside M-V1) as `1 < f ↔ (t, D₀, f) ∈ {four rows}`.
- **RA-014a:** which cells are targets and which are convention (item 3's list), and `ra_014a_forced` kept at
  the printed quantifier "for odd n" (including n = 1, where the chain holds with empty products).
- **RA-014b:** writing φ for the cell's ε (read from (2.5) and Table 2.2 row t = 3), and `χ ≠ 1` /
  `χ ^ 2 = 1` as the names of χ₋₃ and χ₅.
- **RA-019:** the decimal interval [2.2360679774997896964, 2.2360679774997896965) at the nineteen printed
  digits.
- **RA-041:** "λ_q² ∈ ℚ" as `∃ r : ℚ, … = r`, and mathlib's `niven` (cos) against the print's (4.12) (2cos).
- **RA-042a:** the level-side enumeration "the levels p at which the first rung is elliptic" read through the
  print's own numeric equivalent √p < 2 (Prop 4.1, l. 1163–1164) — the matrix half is Floors' (RA-035) and
  RA-042b's.
- **RA-054:** clause (d)'s strength — conjugation in SL(2, ℝ) and targets ±SL(2, ℤ) as the reading of "not
  repairable by any choice of representative"; and T, S as the written matrices [[1, λ], [0, 1]],
  [[0, −1], [1, 0]] (tr((TST)²) sign-free).
- **RA-097:** the `beyond: true` variable reading of (9.12)–(9.14) over real x ≠ 0 (x > 0 is the narrower
  alternative); and Vieta (Rem 9.4's first sentence) stated over an arbitrary field.

## Scan

```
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
specs/_UNIT-RA-Surds.md:0
```

## Files written

- `lean-papers/specs/RA-006.md`, `RA-008.md`, `RA-010.md`, `RA-011.md`, `RA-014a.md`, `RA-014b.md`,
  `RA-019.md`, `RA-041.md`, `RA-042a.md`, `RA-054.md`, `RA-097.md`, `_UNIT-RA-Surds.md` (twelve files: ten
  legs, RA-014 split in two).
- Scratch only: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Surds/scratch/M/`
  — `build_probe.py`, `probe.lean`, `probe-recheck.lean`, `probe.out`. (`waits.log` was not created: the wait
  cleared at once.) Nothing under the unit's tree; no Lean in the repository; no git; no web.

SPEC-DRAFT 2026-11-23T11:37:21Z
