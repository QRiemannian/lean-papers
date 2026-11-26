# Unit RootAtlas.LevelLaw — seat M summary

- Seat: M (statement author), Opus, effort high, a leaf; brief `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/LevelLaw/SEAT-M.md` (sha256 `d3f6329bcd945b568f4d9a22a9a0a20331aac79b11ac10df2f0b0bcc797ebe16`, checked at seat start against the dispatcher's prefix `d3f6329bcd945b56`: match).
- Authority: `Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` — both re-hashed at 2026-11-23T10:53:11Z: match. Every locus read by `sed -n` line range; no pdf page was needed.
- Mathlib pin `db584cd6d46c92f209a44c0f1c829460d327499d`, Lean `v4.33.0` (`lake-manifest.json`). Every name through `tools/ledger_names.py`.
- No git, no web, no Lean in the repository; one scratch probe (below). Every clock from `date -u`.
- Summary clock: 2026-11-23T11:13:14Z

## Legs: 6 specced, 0 split, 0 stopped

| leg | spec | outcome | theorems | beyond |
|---|---|---|---|---|
| RA-022 | `RA-022.md` | SPEC-DRAFT — Thm 3.3 in two theorems: the general form over every (u, v) ∈ ℕ² with u² − Dv² = −4 (F17), and the printed form (ε_D fundamental, norm −1) — t = Tr ε² = u² + 2, (3.11), p = kernel(D) as `Squarefree p ∧ D = p·s²`, (p, n) the unique squarefree decomposition of t + 2, n = v·s = v√(D/p), λ_N = ε_D as the larger eigenvalue of the (3.5) matrix | `ra_022_level_law_general`, `ra_022_level_law` | true |
| RA-030 | `RA-030.md` | SPEC-DRAFT — Rem 3.10: every admissible level Q (Qn² = t + 2, (3.37)) is p·s², so p ≤ Q; and some trace has an admissible level ≠ p. The range clause "over levels N ≤ 60" read as the check's record, not the claim (RC-12, F19) | `ra_030_kernel_minimal`, `ra_030_not_only` | false |
| RA-033 | `RA-033.md` | SPEC-DRAFT — Prop 3.13 in three theorems: (3.46), (3.47), [ℚ(λ_N):ℚ] = 2 ⇔ t ± 2 a square, else 4 (every t ≥ 3); the two quadratic families (norm −1: t − 2 = u², λ_N = ε_D; p = 1: λ_N ∈ ℚ(√(t² − 4))); the eight norm-+1 discriminants (fundamental, norm +1, degree 4, λ_N = √ε_D at t = Tr ε_D) | `ra_033_degree_dichotomy`, `ra_033_families`, `ra_033_eight` | false |
| RA-059 | `RA-059.md` | SPEC-DRAFT — Prop 6.2 inside ℤ√2: (6.8); f = 2, D₀ = 8 the only factorisation with D₀ fundamental; ℤ[2√2] = {y even} (6.9); (6.10); no element of O₃₂ of norm −1; 3 + 2√2 of norm 1 generates the units of ℤ√2 in O₃₂ up to sign; 3 + 2√2 is the larger eigenvalue of every det-1 trace-6 integer matrix ((6.3)) | `ra_059_conductor`, `ra_059_fundamental_unit` | false |
| RA-060 | `RA-060.md` | SPEC-DRAFT — Rem 6.3 with the print's ℓ = 2 log λ: the floor N realizes 2 log ε_D, N² realizes 4 log ε_D, μ₂ = μ²; at t = 3, φ = ε₅ (`IsFundUnit 5 1 1`) and every det-1 trace-3 integer matrix has 2 log λ = 4 log φ | `ra_060_length_reading`, `ra_060_companion` | false |
| RA-068 | `RA-068.md` | SPEC-DRAFT — Rem 6.11: n²p − 4 = v²D − 4 = u², hence a perfect square, for every member of the population (fundamental, 5 ≤ D ≤ 204, norm −1 — scope as printed); D = 17 is a member | `ra_068_vacuous`, `ra_068_seventeen` | false |

No leg is split (each leg's multiple theorems live in its one spec file). **CC-CANDIDATE: none** — no printed statement of the six legs was found false or vacuous. Rem 6.11's "vacuous" is the paper's mathematics (the condition cuts nothing). RA-030's range clause is RC-12's understatement, specced as the design reads it.

## Every definition the Challenge introduces (one list; each once, in `RA-022.md` §3, with its defining locus)
1. `IsFundDisc (D : ℕ) : Prop` — "fundamental discriminant", Thm 3.3 l. 787 (and Prop 6.2 l. 1874); body byte-identical to `ms13IsFundDisc` (`lean-papers/ModularSurface/Now/Solution.lean:387`), restated, not imported. Used by RA-022, RA-033, RA-059, RA-060, RA-068.
2. `IsUnitPair (D : ℕ) (x y : ℤ) : Prop` — x² − Dy² = ±4, the units (x + y√D)/2 of the maximal order; the print's coordinate form (3.9), l. 789, and (3.15), l. 803–805. Used through `IsFundUnit`.
3. `IsFundUnit (D : ℕ) (u v : ℤ) : Prop` — "fundamental unit" ε_D = (u + v√D)/2, l. 787–789: a unit > 1 generating the units up to sign (the Fd key's wording; the Pell generator's shape). Used by RA-022, RA-033, RA-060, RA-068.
4. `floorN (p n : ℕ) : Matrix (Fin 2) (Fin 2) ℝ` — N = Tⁿw_p = (1/√p)[[np, −1],[p, 0]], (3.5), l. 755–756 (the matrix formula — independent of Rem 3.2's "w₁ = id", RA-021). Used by RA-022, RA-033, RA-060.
5. `IsLargerEigenvalue (M : Matrix (Fin 2) (Fin 2) ℝ) (μ : ℝ) : Prop` — "λ_N its larger eigenvalue", Prop 3.13 l. 1094–1095, via `Module.End.HasEigenvalue (Matrix.toLin' M)` with maximality. Used by RA-022, RA-033, RA-059, RA-060.

Not introduced, by choice: a `kernel` function (p = kernel(D) is written as `Squarefree p ∧ ∃ s, D = p * s ^ 2`, (3.8)'s own words); ℓ and Reg (written inline as `2 * Real.log μ` and `Real.log ε` — the print's ℓ = 2 log λ, l. 1902, which is what RA-060's lines use; the Len key's arcosh form is not used by these lines); O₃₂ (inline `Subring.closure ({⟨0, 2⟩} : Set (ℤ√2))`).

One FOUND line with its namespace: `Module.End.HasEigenvalue	FOUND Module.End Mathlib/LinearAlgebra/Eigenspace/Basic.lean:425`.

## Mathlib names not found at the pin
- `Zsqrtd.re`, `Zsqrtd.im` — NOT FOUND: structure fields, generated by `structure Zsqrtd (d : ℤ) where re : ℤ  im : ℤ` (Mathlib/NumberTheory/Zsqrtd/Basic.lean:33–37). Used (RA-059).
- `Even` — AMBIGUOUS 2 sites (`Function.Even`, `DirichletCharacter.Even`); the root `Even` used is generated by `@[to_additive]` on `def IsSquare` (Mathlib/Algebra/Group/Even.lean:55–57). Used (RA-059).
- `Int.cast` — NOT FOUND in the Mathlib index: core Lean, `protected def Int.cast` at the toolchain's `src/lean/Init/Data/Int/Basic.lean:458`. Used (RA-059, RA-060).
- `IntermediateField.finrank_adjoin_simple_eq_two` — NOT FOUND (a guess); not used; the degree goes through `IntermediateField.adjoin.finrank` (FOUND).
- No leg is marked NEEDS-DEVELOPMENT. Development the proofs will need (light, in-unit): uniqueness of the squarefree decomposition (RA-022, RA-030; no single lemma at the pin by the recorded grep); "least unit > 1 generates" for the half-integer units, to certify `IsFundUnit` at D = 5, 17 and the eight (RA-033, RA-060, RA-068); [ℚ(√a, √b) : ℚ] = 4 for the degree-4 clause (RA-033).

## Declarations each leg targets (full verdict lines in each spec §4)
- RA-022: `Squarefree`, `Nat.sq_mul_squarefree`, `Nat.ModEq`, `Real.sqrt`, `Real.sq_sqrt`, `Matrix.toLin'`, `Module.End.HasEigenvalue`, `Module.End.hasEigenvalue_iff_isRoot_charpoly`, `Matrix.charpoly_fin_two`, `Matrix.trace_fin_two`, `Matrix.det_fin_two`, `Squarefree.dvd_pow_iff_dvd`; shape cited `Pell.existsUnique_pos_generator`.
- RA-030: `Squarefree`; proof targets `Nat.sq_mul_squarefree`, `Nat.sq_mul_squarefree_of_pos`, `Squarefree.squarefree_of_dvd`, `Nat.squarefree_mul_iff`, `Squarefree.dvd_pow_iff_dvd`.
- RA-033: `IntermediateField.adjoin`, `IntermediateField.adjoin.finrank`, `IntermediateField.adjoin_le_iff`, `IntermediateField.adjoin_simple_le_iff`, `minpoly`, `Module.finrank`, `Polynomial.natDegree`, `IsIntegral`, `IsSquare`, `irrational_sqrt_natCast_iff`, `Finset`, `Real.sqrt`, `Module.End.HasEigenvalue`, `Matrix.toLin'`, `Module.End.hasEigenvalue_iff_isRoot_charpoly`.
- RA-059: `Zsqrtd` (`re`, `im` fields), `Zsqrtd.norm`, `Zsqrtd.norm_def`, `Zsqrtd.norm_mul`, `Zsqrtd.norm_eq_one_iff`, `Zsqrtd.isUnit_iff_norm_isUnit`, `Pell.Solution₁`, `Pell.existsUnique_pos_generator`, `Pell.IsFundamental`, `Subring.closure`, `Even`, `Units`, `Matrix.map`, `Matrix.det`, `Matrix.trace`, `Int.cast`, `Real.sqrt`.
- RA-060: `Real.log`, `Real.log_pow`, `Real.log_mul`, `Real.exp_log`, `Real.goldenRatio`, `Real.goldenRatio_sq`, `Real.one_lt_goldenRatio`, `Real.goldenRatio_pos`, `Matrix.map`, `Int.cast`, `Module.End.hasEigenvalue_iff_isRoot_charpoly`, `Matrix.charpoly_fin_two`; neighbours named and not used: `Real.arcosh`, `NumberField.Units.regulator`.
- RA-068: `IsSquare`, `Squarefree`, `Nat.ModEq`, `Real.sqrt`; shape cited `Pell.existsUnique_pos_generator`.

## The probe
One probe, the first: `scratch/M/probe.lean` (sha256 `efcacd53c6820f4411930d789a061c8225a81bf619608bfa9fc673db029a3af5`; `import Mathlib`, the five definitions, all 13 theorems `:= by sorry`). Launched 2026-11-23T11:02:24Z; `tools/waitlean.sh` waited on other seats' lake/lean4export/comparator until 2026-11-23T11:12:41Z (42 lines in `waits.log`); ran `perl -e 'alarm shift; exec @ARGV' 900 /usr/bin/time -l lake env lean probe.lean`, ended 2026-11-23T11:12:56Z.
**exit 0 · first error: none (0 lines matching `error`; 13 `declaration uses 'sorry'` warnings, one per theorem) · maximum resident set size 5683544064 bytes (peak memory footprint 136617584) · 15.19 s real.**
Every spec's ```lean blocks are byte-substrings of `probe.lean` (checked by a Python `in` test over the six specs: all True).

## The one thing V₁ should look hardest at, per leg
- **RA-022:** that the general form is true at every pair it quantifies over — u, v are natural numbers on purpose (over ℤ², a negative u makes ½(u + v√D) the SMALLER eigenvalue: drift); and that `IsLargerEigenvalue (floorN p n) ε` is the print's λ_N (the larger eigenvalue of the (3.5) matrix), not (3.17)'s formula.
- **RA-030:** the reading of "over levels N ≤ 60" as the check's record (the universal head clause specced, `beyond: false`) — V₁ decides whether that is the print's claim or a strengthening.
- **RA-033:** the eight-discriminant clause — t = Tr ε_D is read from the Verification's "D = 12, t = 4" (the statement does not print t for the +1 family), and each of the eight needs `IsFundUnit` certified (the costliest obligation in the unit: D = 57 has (u, v) = (302, 40)).
- **RA-059:** that "its fundamental unit" is stated for the units of the ring O₃₂ via units of ℤ√2 lying in O₃₂ (equal sets, argued in §3), and that "the order of discriminant 32" is read as a name, with no `Algebra.discr` clause.
- **RA-060:** ℓ = 2 log λ inline (not the Len key's arcosh form, which these lines do not use) and Reg = log ε_D inline (not `NumberField.Units.regulator`); and that N² is the right "X(1)" element.
- **RA-068:** the scope restriction to the printed population (5 ≤ D ≤ 204), with the universal identity left to RA-022 — no stronger than the print.

## Scan
The brief's scan command (SEAT-M.md l. 55, `/usr/bin/grep -c -i -E` with the brief's pattern, not repeated here because the pattern text itself matches) over the seven files, run 2026-11-23T11:13:35Z (exit 1, the clean exit):
```
RA-022.md:0
RA-030.md:0
RA-033.md:0
RA-059.md:0
RA-060.md:0
RA-068.md:0
_UNIT-RA-LevelLaw.md:0
```

## Files written
- `lean-papers/specs/RA-022.md`, `RA-030.md`, `RA-033.md`, `RA-059.md`, `RA-060.md`, `RA-068.md`, `_UNIT-RA-LevelLaw.md`.
- Scratch (not specs): `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/LevelLaw/scratch/M/` — `probe.lean`, `probe.out`, `probe.clock`, `waits.log`, `fu.py` (the fundamental-unit and population check).

*The spec says what the paper says, and only that — we carry the unit together; let's cook.*

## M-2 revision
*Seat M-2 (repair loop 1), brief `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/LevelLaw/SEAT-M-2.md` (sha256 `5cb23aeda083ccd914dc1d2cbaef02ed438c413b436069716735f5c94a3753c5`, checked at seat start against the dispatcher's prefix `5cb23aeda083ccd9`: match). Source re-hashed 2026-11-23T11:23:06Z: match. Section clock: 2026-11-23T11:27:31Z. Every line above this heading stands as written.*

**The two revisions** (each appended to its spec as `## M-2 revision 2026-11-23T11:26:57Z`, closing `SPEC-REVISED 2026-11-23T11:26:57Z`):
- **RA-030, `ra_030_kernel_minimal`** — the conjunct `∃ s : ℕ, Q = p * s ^ 2` is dropped from the statement (V₁'s first option; ruling the leg beyond is the level above's word). The conclusion is now the print's "minimal admissible level" in its two parts: `(0 < p ∧ 0 < n₀ ∧ p * n₀ ^ 2 = t + 2) ∧ ∀ Q n : ℕ, 0 < Q → 0 < n → Q * n ^ 2 = t + 2 → p ≤ Q` — p is admissible, and p ≤ every admissible Q. The p·square fact stays in the spec as the named proof plan `ra_030_level_eq_kernel_mul_sq`, not claimed. `beyond: false` stands. `ra_030_not_only` untouched.
- **RA-059, `ra_059_conductor`** — "the order of discriminant 32" is now asserted, not read as a name. Two conjuncts added: `∃ B C : ℤ, (⟨0, 2⟩ : ℤ√2) ^ 2 + (B : ℤ√2) * ⟨0, 2⟩ + (C : ℤ√2) = 0 ∧ B ^ 2 - 4 * C = 32` (ℤ[2√2] is an order of discriminant 32: 2√2 is a root of x² − 8) and `∀ ω : ℤ√2, (∃ B C : ℤ, ω ^ 2 + (B : ℤ√2) * ω + (C : ℤ√2) = 0 ∧ B ^ 2 - 4 * C = 32) → Subring.closure {ω} = Subring.closure ({⟨0, 2⟩} : Set (ℤ√2))` (every order of discriminant 32 is ℤ[2√2] — the definite article). The discriminant of an order ℤ[ω] is B² − 4C of ω's monic quadratic, (ω − ω′)², the same quantity as the paper's own "discriminant at trace t", t² − 4 (l. 287–288, (2.12) l. 437–441: at t = 6, ε₈² has (B, C) = (−6, 1), B² − 4C = 32). V₁'s ⟨16, 2⟩ form is an instance of the uniqueness conjunct ((B, C) = (−32, 248)); the reason for not making it the statement is in the spec. Other conjuncts byte-identical to §5. `ra_059_fundamental_unit` untouched.

**Definitions added:** none. The discriminant is inline (`B ^ 2 - 4 * C`); its defining locus is the clause itself, l. 1875–1876. The paper prints no definition of the discriminant of a quadratic order (`/usr/bin/grep -n -E 'order of discriminant'` on `B1-PUB.md`: 2 hits, l. 181 and l. 1875, both uses; over `Orchestrator/Papers/B1/` whole, `/usr/bin/grep -rn`: 6 hits; `/usr/bin/grep -c -i 'discriminant'` on `B1-PUB.md`: 61); the nearest printed definitions are named in the RA-059 revision. Names newly run through the classifier: `Zsqrtd.re_intCast` FOUND Zsqrtd Mathlib/NumberTheory/Zsqrtd/Basic.lean:249 (with `im_intCast` :252, `intCast_val` :254); `IntCast` NOT FOUND (core Lean, `Init/Data/Int/Basic.lean:451`); `Polynomial.discr`, `Algebra.discr` FOUND, neighbours not used.

**The probe.** One probe, the first: `scratch/M-2/probe.lean` (sha256 `20373beb5d905c2f44052ed8814f9a53e3266b4ebf6d3010fa6bec6c115412f2`) — a copy of `scratch/M/probe.lean` with only `ra_030_kernel_minimal` and `ra_059_conductor` replaced, no definition added. Launched 2026-11-23T11:24:41Z; `tools/waitlean.sh` returned at once (no other lean/lake running; no `waits.log` lines written); ran `perl -e 'alarm shift; exec @ARGV' 900 /usr/bin/time -l lake env lean probe.lean`, ended 2026-11-23T11:25:06Z.
**exit 0 · first error: none (13 `declaration uses 'sorry'` warnings, one per theorem, no error line) · maximum resident set size 5607538688 bytes (peak memory footprint 136765016) · 24.45 s real.** The revised ```lean blocks of RA-030.md and RA-059.md are byte-substrings of `probe.lean` (Python `in` test: True, True). Truth check for the new RA-059 conjunct: `scratch/M-2/disc.py`, |a|, |b| ≤ 60, 242 hits, 0 with |b| ≠ 2.

**For V₁:** RA-030 — that the conclusion is no stronger than "minimal admissible level" (admissible ∧ ≤ every admissible). RA-059 — that the uniqueness conjunct is the definite article and not a strengthening, the field being fixed to ℚ(√2) by the print's own factorisation clause; and that B² − 4C of a monic generator is the discriminant of the order.
