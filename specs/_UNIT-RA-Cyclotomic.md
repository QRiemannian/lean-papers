# Unit RA-Cyclotomic — statement-author (M) summary

unit: `RootAtlas/Cyclotomic` · namespace `RootAtlas.Cyclotomic` · unit directory `lean-papers/RootAtlas/Cyclotomic/` · legs RA-003, RA-009, RA-016, RA-018, RA-095a, RA-096, RA-100, RA-101a · brief `atlas-lean/units/Cyclotomic/SEAT-M.md` (sha256 `b8f77cba8b8a054d…`, checked at seat start)

- source_sha256: `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (read 2026-11-23T11:19:34Z) — equal to the brief's
- pdf_sha256: `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (read 2026-11-23T11:19:34Z) — equal to the brief's
- mathlib pin `db584cd6d46c92f209a44c0f1c829460d327499d`, Lean `v4.33.0` (`lean-papers/lake-manifest.json`)
- summary clock: 2026-11-23T11:38:02Z

## Legs

| leg | locus (B1-PUB.md lines · pdf page) | grade | theorems | status |
|---|---|---|---|---|
| RA-003 | §1.3 (1.4) · l. 122–129 · p4 | A | `ra_003_degree`, `ra_003_quadratic_iff` | SPEC-DRAFT |
| RA-009 | Prop 2.2 (2.8)–(2.10) · l. 402–413 · p10 | A-local [γH] | `ra_009_agree_iff`, `ra_009_values`, `ra_009_degrees`, `ra_009_halfProd_degree`, `ra_009_order_five` | SPEC-DRAFT |
| RA-016 | Thm 2.10 (2.18)–(2.22) · l. 636–678 · p18 | A | `ra_016_trace_field`, `ra_016_degree`, `ra_016_quadratic_iff`, `ra_016_degree_list` | SPEC-DRAFT |
| RA-018 | Prop 2.11, Table 2.8, (2.23) · l. 680–698 · p18–19 | A — **GRADE-QUESTION** | `ra_018_parameters`, `ra_018_trace_fields`, `ra_018_field_discs`, `ra_018_traces_disc8`, `ra_018_traces_disc5`, `ra_018_traces_disc12`, `ra_018_fund_units`, `ra_018_norms`, `ra_018_norm_cyclotomic` | SPEC-DRAFT |
| RA-095a | §9.1 (9.2)–(9.5) · l. 3001–3041 · p72–73 | A | `ra_095a_lambda5`, `ra_095a_matrices`, `ra_095a_one_class`, `ra_095a_traces`, `ra_095a_fixed_points` | SPEC-DRAFT |
| RA-096 | Thm 9.1 (9.6)–(9.11) · l. 3043–3090 · p73 | A-local [Fd] | `ra_096_lambda5_fund_unit` | SPEC-DRAFT |
| RA-100 | Prop 9.7 (9.18)–(9.19) · l. 3176–3190 · p75–76 | A | `ra_100_unit_iff`, `ra_100_phi_iff`, `ra_100_value_two_prime_pow`, `ra_100_value_other`, `ra_100_three_groups`, `ra_100_to_thirty` | SPEC-DRAFT |
| RA-101a | §9.4 (9.20) + table · l. 3192–3221 · p76 | A — **GRADE-QUESTION** | `ra_101a_quadratic_set`, `ra_101a_parameters`, `ra_101a_minpolys`, `ra_101a_trace_fields`, `ra_101a_field_discs`, `ra_101a_norms`, `ra_101a_units`, `ra_101a_fund_units`, `ra_101a_squares` | SPEC-DRAFT |

8 legs specced, 41 theorems (count by `/usr/bin/grep -c -E "^theorem ra_"` over the eight specs: 2 · 5 · 4 · 9 · 5 · 1 · 6 · 9). **Splits: none** (every leg's theorems are one printed object's clauses). **CC-CANDIDATE: none** — every printed value was recomputed exactly and holds (`scratch/M/checks.py`, run 2026-11-23T11:24:49Z; output pasted per spec §4). **No `count_held`** applies (brief: no correction candidate touches these statements).

**GRADE-QUESTION RA-018: uses IsFundDisc, IsFundUnit, IsUnitPair** — the field-discriminant column (D fundamental and ℚ(λ_q) = ℚ(√D)) and the λ_q = ε? column (ε₈, ε₅, ε₁₂).
**GRADE-QUESTION RA-101a: uses IsFundDisc, IsFundUnit, IsUnitPair** — the same two rows of the §9.4 table.
The alternative for the discriminant clauses that avoids `IsFundDisc` is mathlib's `NumberField.discr` of `ℚ⟮√D⟯`, which needs a `NumberField` instance declared in the Challenge for each field (the RZ lane's `numberField_Q_sqrt5`, `RiemannZeta/Provenance/Challenge.lean` l. 43–50) — also a new declaration; the level above chooses. The λ_q = ε? column has no definition-free form (mathlib has no fundamental unit of a quadratic field in the coordinate form; the 𝓞-unit form of RZ-09 needs the same instances).

**NEEDS-DEVELOPMENT (proof-side only — no statement is weakened):** (i) the degree of ℚ(2cos(π/q)) / minimal polynomial of cos(rπ) — pin gaps N2 and Z8 — for RA-003, RA-009 ((2.9)), RA-016, RA-101a ((9.20)); (ii) the totient fibre φ(n) = 4 ⇔ n ∈ {5, 8, 10, 12}; (iii) Φ_n(−1) values — pin gap Z4 (`Polynomial.cyclotomic_neg_one_pos` is `private`, no value lemma) — for RA-018 (2.23), RA-100, RA-101a; (iv) for RA-096, minimality → generation up to sign (the proof's Step 3 shows minimality; `IsFundUnit` asks generation). All in-unit lemmas for the proof seat.

## Definitions the Challenge introduces (each with its paper locus)

| definition | key | paper locus | used by |
|---|---|---|---|
| `fixedGap (m : ℕ) : ℝ := 2 * Real.sin (π / m)` | γH | γ(m), (2.2) l. 350–353; §1.5 l. 295–297 | RA-009 |
| `halfProd (m : ℕ) : ℝ := ∏ k ∈ Finset.Icc 1 (⌈(m : ℝ) / 2⌉₊ - 1), 2 * Real.sin (k * π / m)` | γH | H(m), (2.3) l. 355–357 (the product, not Prop 2.1's closed form) | RA-009 |
| `IsFundDisc (D : ℕ) : Prop` | Fd | field discriminant, l. 286–287, l. 3040–3041; §3 l. 787 | RA-096 (index clause); RA-018, RA-101a (GRADE-QUESTION) |
| `IsUnitPair (D : ℕ) (x y : ℤ) : Prop` | Fd | units (x + y√D)/2 of the maximal order, (3.9) l. 789; the proof's η = ½(a + b√5), l. 3076–3077 | through `IsFundUnit` |
| `IsFundUnit (D : ℕ) (u v : ℤ) : Prop` | Fd | fundamental unit ε_D, l. 286–287, l. 3039, l. 3045–3046; ε_D > 1 at (2.5) l. 372–375 | RA-096; RA-018, RA-101a (GRADE-QUESTION) |

The three Fd definitions are restated **byte-identically** from the LevelLaw unit (`specs/RA-022.md` §3; confirmed as the paper's objects at `specs/_V1-RA-LevelLaw.md` l. 62–64) — restated, never imported. Full Lean text in `RA-009.md` §3 (γH) and `RA-096.md` §3 (Fd).

## Conventions, per leg
- **λ_q** = `2 * Real.cos (π / q)` (real, q cast to ℝ; at q = 4, 5, 6 written with the numeral); domain q ≥ 3 ((2.1), (9.1)) wherever the print quantifies over q.
- **ℚ(λ_q)** = `ℚ⟮λ_q⟯ : IntermediateField ℚ ℝ` (RA-003, 016, 018, 101a). **Degree** of a field = `Module.finrank ℚ`; ½φ(2q) stated in ℚ with `Nat.totient` (RA-003, 016). **Degree of a number** = `(minpoly ℚ x).natDegree`, with `IsIntegral ℚ x` added where the claim is an upper bound (RA-009).
- **ℚ(ζ₂q)⁺** (RA-016) = `NumberField.maximalRealSubfield ℚ⟮ζ⟯` for any primitive 2q-th root ζ ∈ ℂ (`IsPrimitiveRoot ζ (2 * q)`); compared with ℚ(λ_q) inside ℂ by two-sided membership, ℚ(λ_q) carried by `Complex.ofReal` — an equality, not a degree coincidence.
- **Norm N** (RA-018, 096, 101a) = field norm `Algebra.norm ℚ (IntermediateField.AdjoinSimple.gen ℚ x)`, valued in ℚ (equal to the minimal polynomial's signed constant term, the print's (9.11) reading).
- **Φ_q(−1)** = `Polynomial.eval (-1) (Polynomial.cyclotomic q R)` with R = ℤ (RA-100, integer values) or R = ℚ (RA-018, 101a, compared with the ℚ-valued norm); the two agree by `Polynomial.map_cyclotomic`.
- **Unit** (RA-100, 101a) = `IsIntegral ℤ x ∧ IsIntegral ℤ x⁻¹` — a unit of the ring of integers of ℚ(x), since x⁻¹ ∈ ℚ(x); no definition, no NumberField instance. **Fundamental unit** (RA-096, 018, 101a) = `IsFundUnit D u v` (generation up to sign, ε > 1), D the field discriminant.
- **Field discriminant** (RA-018, 101a) = `IsFundDisc D ∧ ℚ⟮λ_q⟯ = ℚ⟮√D⟯` (GRADE-QUESTION).
- **RA-095a sign convention:** the PSL(2, ℤ) conjugacy is stated in `SL(2, ℤ)` up to sign (∃ g, g⁻¹Ag = B ∨ g⁻¹Ag = −B), beside the printed exact identity T⁻¹AT = B with T⁻¹ the matrix inverse over ℤ (det T = det A = 1 stated); trace 3 is `Matrix.trace` of the printed integer representatives; a fixed-point pair is the real root set of c z² + (d − a) z − b = 0 read off the matrix entries (c = 1, so ∞ is not fixed), equal as a `Set ℝ` to the printed pair.
- **RA-018 traces:** traces up to sign, positive representative 3 ≤ t ≤ 40 (hyperbolic range); "realizing D" = `∃ f : ℤ, t ^ 2 - 4 = f ^ 2 * D` (unique representation with D fundamental, (2.4)); each listed t is the trace of an element of `SL(2, ℤ)`.

## The one thing V₁ should look hardest at, per leg
- **RA-003** — that (1.4)'s missing quantifier is supplied as q ≥ 3 from Thm 2.10/(2.1) (load-bearing: q = 1 fails (2.19)), and that the ℚ-valued ½φ(2q) is the print's ½ and not a weakening.
- **RA-009** — the γH definitions: `fixedGap` as 2 sin(π/m) (not √(4 − λ_m²), whose λ₂ is outside (2.1)); `halfProd` with the literal Nat.ceil product; and the reading of *throughout* as the range 2 ≤ m ≤ 12 (with `IsIntegral` added to the ≤ 2 bound).
- **RA-016** — (2.18)'s comparison: membership iff inside ℂ against `NumberField.maximalRealSubfield ℚ⟮ζ⟯` for an arbitrary primitive 2q-th root ζ; and the choice to state (2.22), which sits in the Verification paragraph, as a printed list (the brief names it).
- **RA-018** — the GRADE-QUESTION: the field-discriminant clause as `IsFundDisc D ∧ ℚ⟮λ_q⟯ = ℚ⟮√D⟯` (paper's object, or a neighbour?); and the trace column's lower bound t ≥ 3 (t = 2, f = 0 would satisfy the equation).
- **RA-095a** — the sign convention (± conjugacy in SL standing for PSL) and that (9.5) is left to RA-096 as posed-not-asserted, with l. 3041's disc-5 fact routed to RA-101a/RA-018.
- **RA-096** — `IsFundDisc 5` carried as the index clause (l. 3040–3041), and the field-norm reading of N(ε₅) against the LevelLaw unit's coordinate reading (u² − Dv² = −4); fundamentality is a conclusion, never a hypothesis.
- **RA-100** — the unit convention (λ, λ⁻¹ both algebraic integers) as the paper's unit of 𝓞(ℚ(λ_q)); and `ra_100_to_thirty`, which states the Verification paragraph's printed lists (the inventory row names *even units ≤ 30*) but not its search.
- **RA-101a** — the GRADE-QUESTION as RA-018; and the row assignment: this leg carries two rows the inventory's column list does not name (trace field; λ_q² ∈ ℚ?), and **the kΓ = ℚ(λ_q²) row (l. 3214) is assigned to neither RA-101a nor RA-101b by the inventory** — this spec leaves it unstated as FAR territory (invariant trace field of a Fuchsian group); the level above confirms its home.

## Mathlib names, by leg (classifier of record `tools/ledger_names.py`; runs 2026-11-23T11:25:03Z, 11:28:14Z, 11:29:05Z, 11:33:00Z, 11:35:44Z)
One hit with its namespace: `NumberField.maximalRealSubfield	FOUND NumberField Mathlib/NumberTheory/NumberField/InfinitePlace/TotallyRealComplex.lean:125`.
- RA-003, RA-016: `Module.finrank`, `IntermediateField.adjoin`, `Nat.totient`, `NumberField.maximalRealSubfield`, `NumberField.CMExtension.eq_maximalRealSubfield`, `NumberField.IsCMField`, `IsPrimitiveRoot`, `IsCyclotomicExtension.finrank`, `Polynomial.cyclotomic.irreducible_rat`, `IntermediateField.adjoin.finrank`, `Complex.ofReal`.
- RA-009: `minpoly`, `Nat.ceil`, `Finset.prod`, `Finset.Icc`, `Real.sqrt`, `IsIntegral`, `Real.sin_pi_div_four`, `Real.sin_pi_div_six`.
- RA-018, RA-101a: `Real.cos_pi_div_four/_five/_six`, `Real.goldenRatio`, `Real.goldenRatio_sq`, `IntermediateField.AdjoinSimple.gen`, `Algebra.norm`, `Algebra.PowerBasis.norm_gen_eq_coeff_zero_minpoly`, `Polynomial.cyclotomic`, `Polynomial.eval`, `Polynomial.map_cyclotomic`, `minpoly`, `Polynomial.X`, `Irrational`, `IsIntegral`, `Matrix.SpecialLinearGroup`, `Matrix.trace`, `Squarefree`, `Nat.ModEq`.
- RA-095a: `Matrix.inv`, `Matrix.det_fin_two_of`, `Matrix.SpecialLinearGroup.coe_inv`, `Matrix.ProjectiveSpecialLinearGroup` (named, not used), `Matrix.trace`, `Real.goldenRatio`, `Real.inv_goldenRatio`, `Real.cos_pi_div_five`.
- RA-096: `Real.cos_pi_div_five`, `Real.goldenRatio`, `IntermediateField.AdjoinSimple.gen`, `Algebra.norm`, `Squarefree`, `Nat.ModEq`, `Pell.existsUnique_pos_generator` (the shape `IsFundUnit` follows).
- RA-100: `Polynomial.eval_one_cyclotomic_prime`, `_prime_pow`, `_not_prime_pow` (P56–P58), `Polynomial.cyclotomic_expand_eq_cyclotomic`, `_mul`, `Polynomial.cyclotomic_prime_pow_eq_geom_sum`, `IsIntegral`, `IsIntegral.inv`, `Nat.Prime`, `IsSquare` (root `Even` is its `to_additive` twin).

**Not found at the pin (each replaced):** `Real.gold_sq` → `Real.goldenRatio_sq` (FOUND) · `List.range'` (Lean core, outside the mathlib tree) → literal lists under core `List.map` · `Rat.cast` (core) → `Irrational` (FOUND) · `Real.sqrt_two_mul_self`, `Polynomial.cyclotomic.isPrimitiveRoot_two` (probes, not used). **Found but unusable:** `Polynomial.cyclotomic_neg_one_pos` — `private theorem` at `Eval.lean:50` (Z4). **Ambiguous:** `Even` (2 namespaced sites; the root `Even` is generated by `@[to_additive]` on `IsSquare`, `Even.lean:55–57`).

## Scan output (self-scan on every file written, run 2026-11-23T11:39:06Z; exit 1 = clean)
```
<repo>/specs/RA-003.md:0
<repo>/specs/RA-009.md:0
<repo>/specs/RA-016.md:0
<repo>/specs/RA-018.md:0
<repo>/specs/RA-095a.md:0
<repo>/specs/RA-096.md:0
<repo>/specs/RA-100.md:0
<repo>/specs/RA-101a.md:0
<repo>/specs/_UNIT-RA-Cyclotomic.md:0
```
Parse check (the brief's 100-code-point rule), run per spec after the last edit: `0 Lean line(s) over 100 code points` on each of the eight.

## Files written
- `lean-papers/specs/RA-003.md`, `RA-009.md`, `RA-016.md`, `RA-018.md`, `RA-095a.md`, `RA-096.md`, `RA-100.md`, `RA-101a.md`, `_UNIT-RA-Cyclotomic.md` (this file).
- Scratch (`Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Cyclotomic/scratch/M/`): `checks.py` (exact sympy recomputation of every printed finite list and value — a later step may re-run it: `PYTHONDONTWRITEBYTECODE=1 /opt/homebrew/bin/python3 -I -B checks.py`), `served.txt` (`pdftotext -layout` of the served pdf, used for page numbers).

*The spec says what the paper says, and only that — we hand it on to V₁ together.*

## Repair 1 — RA-016 (2026-11-23T11:49:50Z)
- **Trigger:** `V1: V1-DRIFT 2026-11-23T11:45:05Z` on `specs/RA-016.md` — `ra_016_trace_field` stated only ℚ(ζ₂q)⁺ = ℚ(ζ₂q) ∩ ℚ(λ_q) (the inclusion ℚ(λ_q) ⊆ ℚ(ζ₂q) unasserted), weaker than (2.18), l. 643; §3 called it the extensional equality. Brief `atlas-lean/units/Cyclotomic/SEAT-M-2.md` (sha256 `1dff577c6fa0654a…`). Source re-read: `B1-PUB.md` sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` at 2026-11-23T11:47:33Z, equal to the pinned digest; l. 636–678.
- **Repair:** (2.18) is now an equality of two `Subfield ℂ`s — `(NumberField.maximalRealSubfield ℚ⟮ζ⟯).map (algebraMap ℚ⟮ζ⟯ ℂ) = (ℚ⟮((2 * Real.cos (π / q) : ℝ) : ℂ)⟯).toSubfield` — both inclusions, by `Subfield.mem_map`; no stronger than the print (one equality, nothing beyond it), no weaker (equivalent to V₁'s suggested conjunct together with the first draft, by `IntermediateField.adjoin_simple_le_iff`). Hypotheses unchanged (`hq : 3 ≤ q`, `hζ : IsPrimitiveRoot ζ (2 * q)`); the inclusion and the identification are both conclusions.
- **Spec record:** item 3's comparison bullet rewritten to say what the Lean says, with a note naming the replaced sentence; item 4 gains the repair's classifier run (2026-11-23T11:48:08Z — all FOUND but `algebraMap`, AMBIGUOUS 9 namespaced sites none of them the one used; the root `algebraMap` is the structure field of `class Algebra`, `Mathlib/Algebra/Algebra/Defs.lean:97`, exported at l. 101); item 5's prose and `ra_016_trace_field` block replaced in place, with a repair note; item 7 gains `SPEC-DRAFT 2026-11-23T11:49:02Z — repair 1 after V1-DRIFT 2026-11-23T11:45:05Z` below V₁'s line. `ra_016_degree`, `ra_016_quadratic_iff`, `ra_016_degree_list` byte-unchanged (each block's sha256 equal before and after); no shared line moved.
- **Prior text kept:** `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Cyclotomic/scratch/M-2/RA-016.pre-repair-1.md` (sha256 `042249adb875e956e2260410af026f23d3ea6d89b5cbb6e5041700b99486740e`). Repaired spec sha256 `25186ff5d1332138228413d86be0dcb021ae2faff6d2ab64a1b65b6e47f5c652` (before this section was appended; RA-016.md is not touched again).
- **Line length:** `0 Lean line(s) over 100 code points` on `specs/RA-016.md` (2026-11-23T11:49:44Z).
- **The one thing V₁ should look hardest at:** that `Subfield.map` along `algebraMap ℚ⟮ζ⟯ ℂ` (the inclusion) and `.toSubfield` of the ℂ-side adjoin compare the print's two fields as one subfield of ℂ, and that the ℝ-side ℚ⟮λ_q⟯ of the three degree theorems and the ℂ-side ℚ⟮(λ_q : ℂ)⟯ of (2.18) are the same field carried by `Complex.ofReal` (unchanged from the first draft, which V₁ passed).
