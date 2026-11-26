# Unit RootAtlas.Floors — step M (statement author), unit summary

- unit: RootAtlas.Floors — directory `lean-papers/RootAtlas/Floors/`, namespace `RootAtlas.Floors`, build targets `RootAtlas.Floors.Challenge` / `.Solution`
- paper: The Root Atlas of the Modular Neighborhood
- brief: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Floors/SEAT-M.md` (sha256 `c80d6f42b79dcc8eb290d25a6ee5599aba7e5dade4d512b5eff431fc361bbf34`, checked at the start)
- source_sha256: `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (`B1-PUB.md`, read 2026-11-23T12:20:44Z — equal to the brief's)
- pdf_sha256: `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (read 2026-11-23T12:20:44Z — equal to the brief's; no page read)
- mathlib pin: `db584cd6d46c92f209a44c0f1c829460d327499d` (`lean-papers/lake-manifest.json`), Lean `v4.33.0` (`lean-toolchain`)
- seat began 2026-11-23T12:20:44Z; first artefact `specs/RA-045.md` on disk 2026-11-23T12:31:14Z; summary clock 2026-11-23T12:48:59Z

## 1 · The legs

| leg (block row) | spec file(s) | status | theorems | route | count_held |
|---|---|---|---|---|---|
| RA-002 | `RA-002a.md` · `RA-002b.md` | **SPLIT**: a SPEC-DRAFT · b **CC-CANDIDATE** (stopped) | a: `ra_002a_two_cosets`, `ra_002a_trace_grading` | printed | — |
| RA-015a | `RA-015a.md` | SPEC-DRAFT | `ra_015a_trace_set`, `ra_015a_first_rung`, `ra_015a_second_rung` | printed | — |
| RA-020 | `RA-020.md` | SPEC-DRAFT | `ra_020_factorisation`, `ra_020_fricke_square_root` | printed | — |
| RA-021 | — | **HELD** (graded B; waits on RC-02: the print's "w₁ = id" is false, w₁ = S). No spec written. | — | — | — |
| RA-024 | `RA-024.md` | SPEC-DRAFT | `ra_024_kernel_forty`, `ra_024_two_floor` | printed | — |
| RA-035 | `RA-035.md` | SPEC-DRAFT | `ra_035_rungs`, `ra_035_threshold`, `ra_035_order`, `ra_035_order_level_one`, `ra_035_hyperbolic_case` | printed · **other** on the p = 1 clause | **RC-02**, on `ra_035_order_level_one` (the p = 1 clause, stated with w₁ = S) — the unit's only `count_held` |
| RA-036 | `RA-036.md` | SPEC-DRAFT | `ra_036_two_progressions` | printed | — |
| RA-037 | `RA-037.md` | SPEC-DRAFT | `ra_037_level_two`, `ra_037_level_three`, `ra_037_level_five` | printed | — |
| RA-045 | `RA-045.md` | SPEC-DRAFT (grade A, no definitions) | `ra_045_odd_prime`, `ra_045_level_two` | printed | — |
| RA-052b | `RA-052b.md` | SPEC-DRAFT | `ra_052b_floor_systole` | printed | — |
| RA-058 | `RA-058.md` | SPEC-DRAFT | `ra_058_setup`, `ra_058_doubling_law` | printed | — |
| RA-066 | `RA-066a.md` · `RA-066b.md` | **SPLIT**: a SPEC-DRAFT · b **CC-CANDIDATE** (stopped) | a: `ra_066a_floor_systole` | printed | — |

Counts (from the probe file, `/usr/bin/grep -c '^theorem'`): **24 theorems** over 11 specced files; 2 CC-CANDIDATE files; 1 leg held without a file. Every leg reads `beyond: false`.

**The two splits, for V₁.**
- **RA-002 → RA-002a + RA-002b.** (1.2)'s sentence "The group Γ0(p)⁺ is the disjoint union of the two cosets Γ0(p) and w_p Γ0(p)" carries two claims: the union (true at every squarefree p) and "disjoint" (false at p = 1). RA-002a states the union, with Γ0(p)⁺ defined as the GENERATED group (so the union is a theorem, as the brief requires), and (1.3); RA-002b holds the word "disjoint" alone, stopped.
- **RA-066 → RA-066a + RA-066b.** RA-066a states (6.22)–(6.24) and the effective range for every squarefree p (true at p = 1 too); RA-066b holds (6.25)'s "if and only if" alone, stopped. Rem 6.9 (in RA-066's range) is named in RA-066a §6 (its population claim is computed, RA-034/RA-067).

**The two CC-CANDIDATEs (not repaired; for the correction track).**
- **RA-002b** — (1.2)'s "disjoint union of the two cosets Γ0(p) and w_p Γ0(p)" is false at p = 1 (squarefree; l. 36 "for squarefree p", l. 726 "Let p ≥ 1"): w₁ = S ∈ Γ0(1) = SL(2, ℤ), so w₁Γ0(1) = Γ0(1). The paper's own Prop 4.1 says "the coset is the whole group" at p = 1 (l. 1170). Independent of RC-02 (with w₁ = id the cosets coincide too). Minimal repair: "for squarefree p > 1" or a p = 1 exception.
- **RA-066b** — (6.25) "the rung n is the shortest closed geodesic of Γ0(p)⁺ iff n = n₀(p) and n₀(p)√p < t_min(p)" is false at p = 1 (Prop 6.10 says "For squarefree p"): n₀(1) = t_min(1) = 3, rung 3 = T³S (trace 3) realises the systolic trace 3, but 3 < 3 fails. Rem 4.2 prints the same equivalence scoped "for squarefree p > 1" (stated at RA-036). Minimal repair: Rem 4.2's scope on (6.25).
- Evidence for both: `atlas-lean/units/Floors/scratch/M/checks.py` → `checks.out` (sha256 `e70e13b6…bd481`, run 2026-11-23T12:36:44Z), lines 1–2.

**p = 1, read in every leg** (the brief's rule): RA-002a, RA-020, RA-035, RA-066a hold at p = 1 and say so; RA-036 is scoped p > 1 by its own printed words ("k√p being irrational for squarefree p > 1"), with the p = 1 failure of its "no tie"/"exactly when" clauses written out in its §3; RA-002b and RA-066b fail at p = 1 and are stopped; RA-015a, RA-037, RA-045, RA-052b, RA-058 are at fixed levels 2, 3, 5 or primes and RA-024 at D-levels > 1.

## 2 · The definition block `Challenge.lean` will introduce (one list; each with its defining locus)
Fr key: `gamma0R`, `wMat`, `gamma0Plus`, `frickeCoset`, `floorN`. Len key: `len`. Floor/systole objects of §4.1 and §6.4: `IsGamma0Trace`, `n0`, `tMin`, `hypTraces`. The fixed-point form (3.3): `realFixedPts`. The Fd objects for "fundamental unit" and "Reg", restated (bodies byte-identical) from `RootAtlas.LevelLaw` (`RootAtlas/LevelLaw/Challenge.lean:30, 36, 41, 54`): `IsFundDisc`, `IsUnitPair`, `IsFundUnit`, `IsLargerEigenvalue` (and `floorN`, `:49`). Nothing imported from another unit or from `claude-papers-lean`; `rz_05_translation_length` is NOT restated (the paper's ℓ is the trace formula). The header the file needs: `import Mathlib`, `open scoped MatrixGroups` (for `SL(2, ℝ)`, `PSL(2, ℝ)`), `namespace RootAtlas.Floors`.

```lean
/-- Γ0(p) inside SL(2, ℝ): mathlib's `CongruenceSubgroup.Gamma0 p`, entries cast from ℤ.
Defining locus: (1.2) l. 36–41, §3.1 l. 726–727 (Type I of the Fr key). -/
noncomputable def gamma0R (p : ℕ) : Subgroup SL(2, ℝ) :=
  (CongruenceSubgroup.Gamma0 p).map (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ))

/-- The Fricke involution w_p = (1/√p)[[0, −1], [p, 0]], as a real matrix.
Defining locus: (1.2) l. 40, (3.1) l. 729. -/
noncomputable def wMat (p : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
  (Real.sqrt p)⁻¹ • !![0, -1; (p : ℝ), 0]

/-- Γ0(p)⁺ = ⟨Γ0(p), w_p⟩: the subgroup of SL(2, ℝ) generated by Γ0(p) and w_p.
Defining locus: (1.2) l. 41, (3.2) l. 733. -/
noncomputable def gamma0Plus (p : ℕ) : Subgroup SL(2, ℝ) :=
  Subgroup.closure ((gamma0R p : Set SL(2, ℝ)) ∪ {g | (g : Matrix (Fin 2) (Fin 2) ℝ) = wMat p})

/-- The Fricke coset Γ0(p) w_p, as a set of real matrices. Defining locus: l. 735. -/
noncomputable def frickeCoset (p : ℕ) : Set (Matrix (Fin 2) (Fin 2) ℝ) :=
  {M | ∃ h ∈ gamma0R p, M = (h : Matrix (Fin 2) (Fin 2) ℝ) * wMat p}

/-- The floor element N = Tⁿ w_p of (3.5), as a real matrix.
Defining locus: Proposition 3.1, (3.5), `B1-PUB.md` l. 755–756. -/
noncomputable def floorN (p n : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
  (Real.sqrt p)⁻¹ • !![(n : ℝ) * p, -1; (p : ℝ), 0]

/-- Translation length ℓ(M) = 2 arcosh(|tr M| / 2). Defining locus: §1.5 l. 283–284, (5.1)
l. 1397–1399. -/
noncomputable def len (M : Matrix (Fin 2) (Fin 2) ℝ) : ℝ :=
  2 * Real.arcosh (|M.trace| / 2)

/-- t is a trace of Γ0(p), up to sign. Defining locus: §1.5 l. 280–282, (6.23) l. 2151. -/
def IsGamma0Trace (p : ℕ) (t : ℤ) : Prop :=
  ∃ g ∈ CongruenceSubgroup.Gamma0 p,
    (g : Matrix (Fin 2) (Fin 2) ℤ).trace = t ∨ (g : Matrix (Fin 2) (Fin 2) ℤ).trace = -t

/-- n₀(p) = min{k ≥ 1 : k²p > 4}. Defining locus: (4.3) l. 1159–1161, (6.22) l. 2150. -/
noncomputable def n0 (p : ℕ) : ℕ :=
  sInf {k : ℕ | 1 ≤ k ∧ 4 < k ^ 2 * p}

/-- t_min(p) = min{t ≥ 3 : t is a trace of Γ0(p)}. Defining locus: l. 1178–1179, (6.23)
l. 2151. -/
noncomputable def tMin (p : ℕ) : ℕ :=
  sInf {t : ℕ | 3 ≤ t ∧ IsGamma0Trace p t}

/-- The hyperbolic traces of Γ0(p)⁺, up to sign: |tr g| for g ∈ Γ0(p)⁺ with |tr g| > 2.
Defining locus: l. 1154–1155 (|t| > 2), §5.1 l. 1401–1403 (systolic trace). -/
def hypTraces (p : ℕ) : Set ℝ :=
  {x | ∃ g ∈ gamma0Plus p, 2 < |(g : Matrix (Fin 2) (Fin 2) ℝ).trace| ∧
    x = |(g : Matrix (Fin 2) (Fin 2) ℝ).trace|}

/-- The real fixed points of M = [[A, B], [C, D]]: the roots of its fixed-point form
(C, D − A, −B). Defining locus: (3.3) l. 743–746, §1.5 l. 287–288. -/
def realFixedPts (M : Matrix (Fin 2) (Fin 2) ℝ) : Set ℝ :=
  {r | M 1 0 * r ^ 2 + (M 1 1 - M 0 0) * r - M 0 1 = 0}

/-- Fundamental discriminant (positive form), restated from `RootAtlas.LevelLaw.IsFundDisc`
(itself restated from `ms13IsFundDisc`), body byte-identical. Defining locus: l. 787. -/
def IsFundDisc (D : ℕ) : Prop :=
  (D ≡ 1 [MOD 4] ∧ Squarefree D) ∨
  (∃ m : ℕ, D = 4 * m ∧ (m ≡ 2 [MOD 4] ∨ m ≡ 3 [MOD 4]) ∧ Squarefree m)

/-- (x + y√D)/2 has norm ±1: x² − D y² = ±4. Restated from LevelLaw, body byte-identical.
Defining locus: (3.9) and (3.15), l. 789, l. 803–805. -/
def IsUnitPair (D : ℕ) (x y : ℤ) : Prop :=
  x ^ 2 - (D : ℤ) * y ^ 2 = 4 ∨ x ^ 2 - (D : ℤ) * y ^ 2 = -4

/-- ε = (u + v√D)/2 is the fundamental unit: a unit > 1 generating the units up to sign.
Restated from LevelLaw, body byte-identical. Defining locus: l. 787–788, §1.5 l. 286–287. -/
def IsFundUnit (D : ℕ) (u v : ℤ) : Prop :=
  IsUnitPair D u v ∧ 1 < ((u : ℝ) + v * Real.sqrt D) / 2 ∧
    ∀ x y : ℤ, IsUnitPair D x y → ∃ k : ℤ,
      ((x : ℝ) + y * Real.sqrt D) / 2 = (((u : ℝ) + v * Real.sqrt D) / 2) ^ k ∨
      ((x : ℝ) + y * Real.sqrt D) / 2 = -(((u : ℝ) + v * Real.sqrt D) / 2) ^ k

/-- μ is the larger eigenvalue of M. Restated from LevelLaw, body byte-identical.
Defining locus: Proposition 3.13, l. 1094–1095. -/
def IsLargerEigenvalue (M : Matrix (Fin 2) (Fin 2) ℝ) (μ : ℝ) : Prop :=
  Module.End.HasEigenvalue (Matrix.toLin' M) μ ∧
    ∀ ν : ℝ, Module.End.HasEigenvalue (Matrix.toLin' M) ν → ν ≤ μ
```
Each definition is introduced (with the reason it is the paper's object and not an easier neighbour) in the spec of its first leg: `gamma0R`, `wMat`, `gamma0Plus` — RA-002a §3; `frickeCoset`, `len` — RA-015a §3; `floorN` — RA-020 §3; `realFixedPts`, `IsFundDisc`, `IsUnitPair`, `IsFundUnit`, `IsLargerEigenvalue` — RA-024 §3; `n0` — RA-035 §3; `IsGamma0Trace`, `tMin`, `hypTraces` — RA-036 §3. Γ0(p)⁺ is the generated group (`Subgroup.closure`), not the Type I ∪ Type II set; the union is RA-002a's theorem. The PSL order is mathlib's own `orderOf` in `PSL(2, ℝ)` = `SL(2, ℝ) ⧸ Subgroup.center` — no definition.

## 3 · The mathlib names not found at the pin
Classifier of record, `tools/ledger_names.py`, runs 2026-11-23T12:29:59Z–12:47:13Z:
- `Even` — `AMBIGUOUS 2 sites` (`Function.Even`, `DirichletCharacter.Even`); the root `Even` used (RA-045) is generated by `@[to_additive]` on `IsSquare` (`Mathlib/Algebra/Group/Even.lean:55–57`).
- `Int.cast` — `NOT FOUND`: core Lean (`Init/Data/Int/Basic.lean`), outside the Mathlib index (as at `specs/RA-060.md` §4).
- `Matrix.SpecialLinearGroup.map_apply_coe` — `NOT FOUND`: generated by `@[simps]` on `Matrix.SpecialLinearGroup.map` (`Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:224`); a proof-side simp lemma, used by no statement.
- `Polynomial.exists_quadratic_eq_zero` — `NOT FOUND`: a guessed name, not used; RA-045 targets `quadratic_eq_zero_iff` (FOUND, `Mathlib/Algebra/QuadraticDiscriminant.lean:84`).
- (Known at the pin and respected: `irrational_sqrt_natCast_iff` is the target for squarefree p > 1, not `irrational_sqrt`; `Nat.Prime.irrational_sqrt` covers primes only.)

No statement needs a name that is not at the pin; no leg is `NEEDS-DEVELOPMENT`.

One FOUND line, with its namespace: `CongruenceSubgroup.Gamma0	FOUND CongruenceSubgroup Mathlib/NumberTheory/ModularForms/CongruenceSubgroups.lean:79`

## 4 · The declarations each leg targets (the classifier's lines are in each spec's §4)
- RA-002a — `CongruenceSubgroup.Gamma0`, `Gamma0_mem`, `Matrix.SpecialLinearGroup.map`, `Int.castRingHom`, `Subgroup.map`, `Subgroup.closure`, `Subgroup.closure_induction`, `Matrix.trace_fin_two`, `Real.sq_sqrt`.
- RA-015a — `Matrix.ProjectiveSpecialLinearGroup`, `QuotientGroup.mk`, `orderOf`, `orderOf_eq_iff`, `Matrix.SpecialLinearGroup.mem_center_iff`, `Real.cos_pi_div_four`, `Real.arcosh`, `Real.exp_arcosh`, `Real.log_pow`, `CongruenceSubgroup.Gamma0`.
- RA-020 — `Nat.sq_mul_squarefree`, `Squarefree.dvd_pow_iff_dvd`, `Nat.squarefree_iff_prime_squarefree`, `CongruenceSubgroup.Gamma0_mem`, `Matrix.det_fin_two`, `Matrix.trace_fin_two`, `Real.sq_sqrt`.
- RA-024 — `Pell.existsUnique_pos_generator`, `Module.End.hasEigenvalue_iff_isRoot_charpoly`, `Matrix.charpoly_fin_two`, `Real.cosh_arcosh`, `Real.arcosh_cosh`, `Real.log_pow`, `Nat.Prime`, `Squarefree`.
- RA-035 — `Real.cos_pi_div_four`, `Real.cos_pi_div_six`, `Real.cos_pi_div_three`, `orderOf_eq_iff`, `Matrix.SpecialLinearGroup.mem_center_iff`, `Nat.sInf_mem`, `Nat.sInf_le`.
- RA-036 — `irrational_sqrt_natCast_iff`, `IsLeast`, `Nat.sInf_mem`, `Nat.sInf_le`, `Subgroup.mem_closure`, `Real.strictMonoOn_arcosh`.
- RA-037 — `orderOf_pow`, `orderOf_eq_iff`, `QuotientGroup.eq`, `Matrix.SpecialLinearGroup.mem_center_iff`, `ZMod.euler_criterion`, `CongruenceSubgroup.Gamma0_mem`.
- RA-045 — `CongruenceSubgroup.Gamma0_mem`, `quadratic_eq_zero_iff`, `discrim`, `ZMod.euler_criterion`, `ZMod.intCast_zmod_eq_zero_iff_dvd`, `Int.emod_two_eq_zero_or_one`, `IsSquare`, `Odd`, `Even` (attribute-generated).
- RA-052b — `Real.goldenRatio`, `Real.goldenRatio_sq`, `Real.one_lt_goldenRatio`, `Real.strictMonoOn_arcosh`, `IsLeast`, `Pell.existsUnique_pos_generator`.
- RA-058 — `Real.cosh` (P39), `Real.arcosh_cosh`, `Real.cosh_arcosh`, `Real.log_pow`, `Pell.existsUnique_pos_generator`, `Module.End.hasEigenvalue_iff_isRoot_charpoly`, `Matrix.charpoly_fin_two`.
- RA-066a — `IsLeast`, `Nat.floor`, `Nat.sInf_mem`, `Nat.sInf_le`; named and not needed by the statement: `ZMod.chineseRemainder` (P28), `ZMod.euler_criterion` (P31).

## 5 · The scratch elaboration probe
- File: `atlas-lean/units/Floors/scratch/M/probe.lean` (`import Mathlib`, `open scoped MatrixGroups`, the 15 definitions, all 24 statements `:= by sorry`), run as `cd lean-papers && bash tools/waitlean.sh <scratch>/waits.log && perl -e 'alarm shift; exec @ARGV' 900 /usr/bin/time -l lake env lean <scratch>/probe.lean`; no wait was needed (`waits.log` not written).
- **Probe 1** (2026-11-23T12:34:23Z, probe sha256 `5448ea2f…102a`, output `scratch/M/probe-1.out`): **exit 1**; first error `probe.lean:160:56: failed to synthesize instance of type class Neg ℕ` (the matrix literal `!![…, -n; n * p, -1]` of `ra_020_fricke_square_root` elaborated its entries in ℕ); six errors, all in that one statement; peak memory **5629001728** bytes (`maximum resident set size`). A literal-typing failure, so the second run permitted by the brief was taken.
- **Probe 2** (2026-11-23T12:36:01Z → 12:36:08Z, probe sha256 `bdc95303…a96e0`, kept as `scratch/M/probe-run2.lean`, output `scratch/M/probe-2.out`): the two literals cast explicitly (`-(n : ℝ)`, `(n : ℝ) * p`; `-(n : ℤ)`, `(n : ℤ) * p`); **exit 0**; **0 errors**, 24 `declaration uses 'sorry'` warnings (one per theorem); peak memory **5702139904** bytes; 6.84 s real.
- **After probe 2, comments only:** 18 docstring lines of `probe.lean` were corrected to the right `B1-PUB.md` line numbers (e.g. (3.1) l. 728 → l. 729; (6.23) l. 2149 → l. 2151). `diff probe-run2.lean probe.lean` shows 36 changed lines (18 pairs), every one a `Defining locus …` or `l. …` line inside a `/-- … -/` docstring — no token of any statement or definition body changed. Every ```` ```lean ```` block in the eleven spec files is a run of blocks of the final `probe.lean`, byte for byte (`scratch/M/fill.py`, which filled seven specs' §5 from the probe and checked all eleven: every block "in probe"); the verbatim §2 of all thirteen spec files equals its `B1-PUB.md` lines (script output: 13 × EXACT).
- Code points: the brief's command, run 2026-11-23T12:48:38Z on all fourteen files, printed `0 Lean line(s) over 100 code points` fourteen times (once per file).

## 6 · The one thing V₁ should look hardest at, per leg
- **RA-002a** — that `gamma0Plus` (closure of Γ0(p) and the elements whose matrix is `wMat p`) is (1.2)'s ⟨Γ0(p), w_p⟩ and not a set that makes the coset union easier; and that splitting off "disjoint" (RA-002b) leaves the union clause no weaker than printed.
- **RA-002b** — the p = 1 reading: is "disjoint union of the two cosets" scoped to p > 1 anywhere in l. 36–52 or §3.1? (This seat finds no exclusion, and Prop 4.1 l. 1170 confirms the cosets coincide at p = 1.)
- **RA-015a** — the reading of "its first/second rung" as "every coset element of that trace, and one exists", and the order as `orderOf` in mathlib's `PSL(2, ℝ)`.
- **RA-020** — the conjunct list against (3.5)–(3.6) (Tⁿw_p = the closed form; membership; trace; the (3.6) matrix; det, trace, divisibility, Γ0(p)), and that the hypotheses (3.4) are the "write" of the statement (determined by `ra_020_factorisation`), not a trap.
- **RA-024** — Rem 3.4's formal content: does "not a prime-level law: D = 40 …" claim that D = 40 is under the law (`IsFundDisc 40`, `IsFundUnit 40 6 1`, norm −1, stated as conclusions), or only the arithmetic 40 = 10·2²? And Cor 3.5's "same closed geodesic" read as `realFixedPts N = realFixedPts (N * N)` (the (3.3) form's roots).
- **RA-035** — the p = 1 clause: `count_held: RC-02`, `route: other`, stated with `wMat 1 = S` and "the coset is the whole group" as `frickeCoset 1` = the image of SL(2, ℤ); check it is the printed statement with only the reason replaced.
- **RA-036** — the scope `1 < p` taken from the remark's own "for squarefree p > 1" (the alternative reading would make its "no tie" and "exactly when" clauses false at p = 1, as RA-066b); and "shortest closed geodesic" read at the trace (§5.1's convention).
- **RA-037** — "contained in {2, 4}" kept as containment at p = 2 vs "the orders are {2, 3, 6}" as equality at p = 3; and the algebraic residue of "absorbing … at the same fixed point" (g³ of order 2, g² of order 3).
- **RA-045** — the up-to-sign disjunction (tr = t ∨ tr = −t) in (a), and `IsSquare` in `ZMod p` including 0.
- **RA-052b** — the systole stated as `IsLeast` over lengths beside `IsLeast` over traces, and "= 2 Reg ℚ(√5)" carried by `IsFundUnit 5 1 1` with (1 + √5)/2 = φ.
- **RA-058** — the decimal (6.3): 3 + 2√2 = 5.82842712474…, so the print's 5.828427125… is a rounding (truncation interval FALSE, rounding interval TRUE) — the §1.4 disjunction is load-bearing here; and "the trace-6 class" read as every det-1 integer matrix of trace ±6.
- **RA-066a** — "The criterion is effective" read as the finite-range equivalence (n₀√p < t_min ⇔ no trace in {3, …, ⌊n₀√p⌋}); the O(√p·ω(p)·p) remark not carried.
- **RA-066b** — the p = 1 counterexample to (6.25) under every reading of "is the shortest closed geodesic" that a trace-3 rung can satisfy.

## 7 · The scan
The brief's self-scan (the forbidden scan word and the four retired names, `/usr/bin/grep -c -i -E`, ended with `;`), run 2026-11-23T12:49:13Z from `lean-papers/specs/` on the fourteen files written (the thirteen spec files and this summary); every file reads 0 and grep exits 1 (no hit). Output, pasted:
```
RA-002a.md:0
RA-002b.md:0
RA-015a.md:0
RA-020.md:0
RA-024.md:0
RA-035.md:0
RA-036.md:0
RA-037.md:0
RA-045.md:0
RA-052b.md:0
RA-058.md:0
RA-066a.md:0
RA-066b.md:0
_UNIT-RA-Floors.md:0
exit 1
```
A rerun after this block was pasted is recorded in the seat's return.

## 8 · Files written
- `lean-papers/specs/RA-002a.md`, `RA-002b.md`, `RA-015a.md`, `RA-020.md`, `RA-024.md`, `RA-035.md`, `RA-036.md`, `RA-037.md`, `RA-045.md`, `RA-052b.md`, `RA-058.md`, `RA-066a.md`, `RA-066b.md` (thirteen spec files: the brief's `RA-002.md` and `RA-066.md` are written as their splits) and `lean-papers/specs/_UNIT-RA-Floors.md`.
- Scratch, under `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Floors/scratch/M/`: `probe.lean`, `probe-run2.lean`, `probe-1.out`, `probe-2.out`, `probe.out` (probe 1's raw output, identical to `probe-1.out`), `decimals.py`, `checks.py`, `checks.out`, `fill.py`.
- No Lean in the repository; no git; no web; nothing under the lab's non-public research trees.

## Status
SPEC-DRAFT 2026-11-23T12:48:59Z — eleven specced files for V₁ (RA-002a, RA-015a, RA-020, RA-024, RA-035, RA-036, RA-037, RA-045, RA-052b, RA-058, RA-066a); two CC-CANDIDATEs stopped (RA-002b, RA-066b); RA-021 held.
