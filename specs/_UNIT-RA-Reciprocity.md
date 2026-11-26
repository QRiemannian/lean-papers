# Unit summary — RA-Reciprocity (`RootAtlas/Reciprocity`; legs RA-069, RA-070, RA-072, RA-073, RA-074, RA-077)

**Seat M (statement author), Opus, effort high, a leaf.** Opened 2026-11-23T11:19:25Z; this summary written 2026-11-23T11:34:09Z. Brief `atlas-lean/units/Reciprocity/SEAT-M.md` (sha256 `94e5298c8b5fdd21…`, checked at the start).

## Edition
- source_sha256: `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (`Orchestrator/Papers/B1/draft/B1-PUB.md`, 3,993 lines, read 2026-11-23T11:19:25Z) — **equal to the brief's**.
- pdf_sha256: `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (`qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, read 2026-11-23T11:19:25Z) — **equal to the brief's**. Pages by `pdftotext -layout`: RA-069 p. 54 · RA-070 p. 55 · RA-072 p. 56 · RA-073 pp. 56–57 · RA-074 p. 57 · RA-077 p. 58.

## The legs
| leg | file | grade | route | theorems | status |
|---|---|---|---|---|---|
| RA-069 | `specs/RA-069.md` | A-local [Ax] | printed | `ra_069_S`, `ra_069_conj_inv`, `ra_069_symm_iff`, `ra_069_neg_reading`, `ra_069_psl_reading`, `ra_069_fixed_points`, `ra_069_root_product`, `ra_069_b_eq_c`, `ra_069_through_i`, `ra_069_axis_i` | SPEC-DRAFT |
| RA-070 | `specs/RA-070.md` | A-local [Ax, Thr] | other | `ra_070_equivalences`, `ra_070_threads_class` | SPEC-DRAFT |
| RA-072 | `specs/RA-072.md` | A | printed | `ra_072_det`, `ra_072_half_turns` | SPEC-DRAFT |
| RA-073 | `specs/RA-073.md` | A-local [Ax, Thr] | printed | `ra_073_symmetric_core`, `ra_073_even_leg`, `ra_073_criterion`, `ra_073_odd`, `ra_073_even`, `ra_073_two_squares` | SPEC-DRAFT |
| RA-074 | `specs/RA-074.md` | A | printed | `ra_074_witness`, `ra_074_trace_eta`, `ra_074_threads` | SPEC-DRAFT + **GRADE-QUESTION** |
| RA-077 | `specs/RA-077.md` | A | printed | `ra_077_fifteen`, `ra_077_thirtynine`, `ra_077_gaussian` | SPEC-DRAFT |

- **Split:** none. **CC-CANDIDATE:** none — Ex 7.3 and Ex 7.7 checked in exact arithmetic (`scratch/M/checks.py` → `checks.out`, 22 PASS, 0 FAIL, 2026-11-23T11:26:27Z), and the criterion of Thm 7.4 reproduces the printed threading set over 3 ≤ t ≤ 40 and the count 33 over 3 ≤ t ≤ 200. **NEEDS-DEVELOPMENT:** none at the statement level (RA-070's torsion lemma is a Solution obligation under route O; the pin carries what a reduction route needs).
- **GRADE-QUESTION (RA-074):** the clause "and every such trace threads" (l. 2350) cannot be stated without [Ax, Thr]. Proposed: `ra_074_threads` reuses the unit's `Threads`/`axis`/`IsBdryFix` (no new definition in `Challenge.lean`), or that one clause moves to an A-local sub-leg; the rest of RA-074 is A.

## The definitions block (one text; `Challenge.lean` carries each once)
| name | key | first leg | defining locus (`B1-PUB.md`, sha256 `4467dd95…`) |
|---|---|---|---|
| `IsHyp` | Ax | RA-069 | l. 1154–1155 (§4.1: hyperbolic ⇔ \|t\| > 2); traces up to sign l. 280 |
| `IsBdryFix` | Ax | RA-069 | l. 2225 (the fixed points of M), l. 2227 (7.4) |
| `axis` | Ax | RA-069 | not defined in words; first use l. 283; endpoints l. 2225–2227, l. 2233 |
| `Threads` | Thr | RA-070 | l. 2210–2211; Thm 7.1 (i) l. 2239–2240 |
| `Reciprocal` | Thr | RA-070 | l. 2209–2210; Thm 7.1 (ii) l. 2242 |
| `HasSymmRep` | Thr | RA-070 | Thm 7.1 (iii) l. 2244 |
| `InvertedOnAxis` | Thr | RA-070 | Thm 7.1 (iv) l. 2246–2247 |

Reused by: RA-073 (`Threads`, hence `axis`, `IsBdryFix`); RA-074's threading clause (the GRADE-QUESTION). RA-072, RA-077 use none. The axis is the semicircle on the diameter between two distinct real fixed points (the geodesic with those endpoints), written through the endpoints — not through the fixed-point form, which would make "i on the axis ⇔ b = c" a substitution (RA-069 §3 gives each definition's one-sentence reason). With the preamble, byte for byte as in the probe:

```lean
import Mathlib

open scoped MatrixGroups UpperHalfPlane

namespace RootAtlas.Reciprocity

/-- [Ax] hyperbolic: `|tr M| > 2` (B1-PUB l. 1154–1155). -/
def IsHyp (M : SL(2, ℤ)) : Prop :=
  2 < |(M : Matrix (Fin 2) (Fin 2) ℤ).trace|

/-- [Ax] `r : ℝ` is a fixed point of the Möbius map `z ↦ (az + b)/(cz + d)` of `M`
on the real boundary line (B1-PUB l. 2225–2228). -/
def IsBdryFix (M : SL(2, ℤ)) (r : ℝ) : Prop :=
  (M 1 0 : ℝ) * r + M 1 1 ≠ 0 ∧ ((M 0 0 : ℝ) * r + M 0 1) / ((M 1 0 : ℝ) * r + M 1 1) = r

/-- [Ax] the axis: the geodesic of `ℍ` between two distinct real fixed points `r₁ ≠ r₂`,
the semicircle on the diameter `[r₁, r₂]` (B1-PUB l. 2209–2211, 2225–2234). -/
def axis (M : SL(2, ℤ)) : Set ℍ :=
  {z | ∃ r₁ r₂ : ℝ, r₁ ≠ r₂ ∧ IsBdryFix M r₁ ∧ IsBdryFix M r₂ ∧
    (z.re - r₁) * (z.re - r₂) + z.im ^ 2 = 0}

/-- [Thr] the axis meets the orbit `SL(2, ℤ) • i` (B1-PUB l. 2210–2211). -/
def Threads (M : SL(2, ℤ)) : Prop :=
  ∃ γ : SL(2, ℤ), γ • UpperHalfPlane.I ∈ axis M

/-- [Thr] reciprocal: `[M] = [M⁻¹]` in `PSL(2, ℤ)` (B1-PUB l. 2209–2210). -/
def Reciprocal (M : SL(2, ℤ)) : Prop :=
  ∃ g : SL(2, ℤ), g * M * g⁻¹ = M⁻¹ ∨ g * M * g⁻¹ = -M⁻¹

/-- [Thr] the class of `M` contains a symmetric matrix (B1-PUB l. 2244). -/
def HasSymmRep (M : SL(2, ℤ)) : Prop :=
  ∃ g : SL(2, ℤ), ((g * M * g⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ).IsSymm

/-- [Thr] some representative `N` of the class is inverted by an involution `J` of the group
(`J² = -1`) whose fixed point lies on the axis of `N` (B1-PUB l. 2246–2247). -/
def InvertedOnAxis (M : SL(2, ℤ)) : Prop :=
  ∃ g J : SL(2, ℤ), J * J = -1 ∧
    (J * (g * M * g⁻¹) * J⁻¹ = (g * M * g⁻¹)⁻¹ ∨ J * (g * M * g⁻¹) * J⁻¹ = -(g * M * g⁻¹)⁻¹) ∧
    ∃ p : ℍ, J • p = p ∧ p ∈ axis (g * M * g⁻¹)
```

## mathlib names
Every name targeted is FOUND at the pin (`db584cd6d46c92f209a44c0f1c829460d327499d`, Lean `v4.33.0`); **none NOT FOUND, none AMBIGUOUS**. One hit with its namespace: `ModularGroup.coe_S	FOUND ModularGroup Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:833`. The classifier's full run (38 lines, `scratch/M/names.out`, 2026-11-23T11:26:33Z):
```
ModularGroup.S	FOUND ModularGroup Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:825
ModularGroup.T	FOUND ModularGroup Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:829
ModularGroup.coe_S	FOUND ModularGroup Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:833
ModularGroup.coe_T	FOUND ModularGroup Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:839
ModularGroup.S_mul_S_eq	FOUND ModularGroup Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:868
ModularGroup.T_S_rel	FOUND ModularGroup Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:874
SpecialLinearGroup.SL2Z_generators	FOUND SpecialLinearGroup Mathlib/LinearAlgebra/Matrix/FixedDetMatrices.lean:274
ModularGroup.exists_smul_mem_fd	FOUND ModularGroup Mathlib/NumberTheory/Modular.lean:426
UpperHalfPlane	FOUND _root_ Mathlib/Analysis/Complex/UpperHalfPlane/Basic.lean:25
UpperHalfPlane.I	FOUND UpperHalfPlane Mathlib/Analysis/Complex/UpperHalfPlane/Basic.lean:41
UpperHalfPlane.re	FOUND UpperHalfPlane Mathlib/Analysis/Complex/UpperHalfPlane/Basic.lean:74
UpperHalfPlane.im	FOUND UpperHalfPlane Mathlib/Analysis/Complex/UpperHalfPlane/Basic.lean:70
UpperHalfPlane.SLAction	FOUND UpperHalfPlane Mathlib/Analysis/Complex/UpperHalfPlane/MoebiusAction.lean:285
UpperHalfPlane.coe_specialLinearGroup_apply	FOUND UpperHalfPlane Mathlib/Analysis/Complex/UpperHalfPlane/MoebiusAction.lean:288
UpperHalfPlane.modular_S_smul	FOUND UpperHalfPlane Mathlib/Analysis/Complex/UpperHalfPlane/MoebiusAction.lean:305
UpperHalfPlane.modular_T_zpow_smul	FOUND UpperHalfPlane Mathlib/Analysis/Complex/UpperHalfPlane/MoebiusAction.lean:310
Matrix.SpecialLinearGroup	FOUND Matrix Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:70
Matrix.SpecialLinearGroup.coe_inv	FOUND Matrix.SpecialLinearGroup Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:150
Matrix.SpecialLinearGroup.coe_neg	FOUND Matrix.SpecialLinearGroup Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:358
Matrix.SpecialLinearGroup.instNeg	FOUND Matrix.SpecialLinearGroup Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:352
Matrix.ProjectiveSpecialLinearGroup	FOUND Matrix Mathlib/LinearAlgebra/Matrix/ProjectiveSpecialLinearGroup.lean:33
Matrix.IsSymm	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Symmetric.lean:35
Matrix.trace	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Trace.lean:45
Matrix.trace_fin_two	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Trace.lean:220
Matrix.adjugate_fin_two	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Adjugate.lean:373
Matrix.det_fin_two_of	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean:814
List.TFAE	FOUND List Mathlib/Data/List/TFAE.lean:29
QuotientGroup.mk	FOUND QuotientGroup Mathlib/GroupTheory/Coset/Defs.lean:161
Subgroup.center	FOUND Subgroup Mathlib/GroupTheory/Subgroup/Center.lean:30
Nat.eq_sq_add_sq_iff	FOUND Nat Mathlib/NumberTheory/SumTwoSquares.lean:211
Nat.Prime.sq_add_sq	FOUND Nat.Prime Mathlib/NumberTheory/SumTwoSquares.lean:35
padicValNat	FOUND _root_ Mathlib/Data/Nat/MaxPowDiv.lean:56
IsSquare	FOUND _root_ Mathlib/Algebra/Group/Even.lean:57
GaussianInt	FOUND _root_ Mathlib/NumberTheory/Zsqrtd/GaussianInt.lean:50
Real.sqrt	FOUND Real Mathlib/Analysis/Real/Sqrt.lean:112
Real.sq_sqrt	FOUND Real Mathlib/Analysis/Real/Sqrt.lean:178
Complex.I	FOUND Complex Mathlib/Data/Complex/Basic.lean:240
Fintype.card_fin_two	FOUND Fintype Mathlib/Data/Fintype/Parity.lean:27
```
Per leg (detail in each spec §4): RA-069 — `ModularGroup.S`, `coe_S`, `S_mul_S_eq`, `Matrix.SpecialLinearGroup` (+ `coe_inv`, `coe_neg`, `instNeg`), `adjugate_fin_two`, `det_fin_two_of`, `trace_fin_two`, `UpperHalfPlane.I/re/im`, `SLAction`, `coe_specialLinearGroup_apply`, `modular_S_smul`. RA-070 — `List.TFAE`, `Matrix.IsSymm`, `S_mul_S_eq`, `T_S_rel`, `SpecialLinearGroup.SL2Z_generators`, `ModularGroup.exists_smul_mem_fd`, `modular_T_zpow_smul`. RA-072 — `ModularGroup.S/T`, `coe_S/coe_T`, `Matrix.ProjectiveSpecialLinearGroup`, `QuotientGroup.mk`, `Subgroup.center`, `Complex.I`. RA-073 — `Nat.eq_sq_add_sq_iff`, `Nat.Prime.sq_add_sq`, `padicValNat`. RA-074 — `Real.sqrt`, `Real.sq_sqrt`. RA-077 — `GaussianInt`, `IsSquare`. The torsion lemma (pin check N4) is not at the pin and is not a target: it is RA-070's in-unit proof obligation.

## Sign convention, per leg
- **RA-069:** `SL(2, ℤ)`; (7.2)–(7.3) exact matrix identities (as printed, "as an identity of matrices"); the PSL reading as `S M S⁻¹ = M⁻¹ ∨ S M S⁻¹ = -M⁻¹`; elliptic/hyperbolic through `|tr|`.
- **RA-070:** `SL(2, ℤ)` with class identities up to sign (`Reciprocal`, `InvertedOnAxis` as disjunctions; `HasSymmRep` sign-blind; axis(−M) = axis(M)); orbit `SL(2, ℤ) • i` = PSL(2,ℤ)·i.
- **RA-072:** exact matrices in `SL(2, ℤ)` as printed (σ₂σ₁ = −M), plus "= M in PSL(2,ℤ)" as equality of images in mathlib's `PSL(2, ℤ)` under `QuotientGroup.mk`.
- **RA-073:** trace up to sign (`tr M = t ∨ tr M = -t`); the rest integer arithmetic (ℕ for the two-squares forms).
- **RA-074:** none in the arithmetic; the threading clause takes the trace up to sign.
- **RA-077:** none (integers, Gaussian integers).

## The probe
`scratch/M/probe.lean` (sha256 `b40c4ac84944d494f3e7f7f507bcfd7bbe8ff1282551a553cd707cc72fa6c4a0`): `import Mathlib`, `open scoped MatrixGroups UpperHalfPlane` (for the notations `SL(2, ℤ)`, `PSL(2, ℤ)`, `ℍ`), `namespace RootAtlas.Reciprocity`, the seven definitions, 26 theorems `:= by sorry`, `end`. Gate: `pgrep -f 'check[.]sh --allow-dirty'` printed nothing (exit 1); `tools/waitlean.sh` returned at once (no wait, so `waits.log` was not created). Run 2026-11-23T11:27:56Z–11:28:05Z, `cd lean-papers && /usr/bin/time -l lake env lean <abs>/probe.lean` under the Bash tool's 600000 ms timeout:
- **exit 0**; **first error: none — sorry warnings only** (26 `declaration uses 'sorry'` warnings, one per theorem; 0 errors);
- `5637357568  maximum resident set size` (9.20 s real). (An earlier run at 11:25:38Z of the 24-theorem version: exit 0, sorry warnings only, 5585420288 maximum resident set size.)
- Every ```` ```lean ```` block in the six specs is cut byte for byte from this probe by `scratch/M/build_specs.py` (checked: 8 blocks, 8 byte-identical substrings), and each spec prints `0 Lean line(s) over 100 code points`.

## What V₁ should look at hardest, per leg
- **RA-069:** the `axis` definition — the Thales semicircle on the two real fixed points — is it the paper's object (the geodesic between the fixed points), and does it leave (7.5)'s step real (i ∈ axis ⇔ r₁r₂ = −1 is definitional-adjacent; ⇔ b = c needs Vieta)? Also (7.4) is stated in the printed direction only (fixed point ⇒ root).
- **RA-070:** the class handling — (i) as `Threads M` plus `ra_070_threads_class` for "some — hence of every — representative"; and `InvertedOnAxis`'s ∃ p for "whose fixed point". Check that neither torsion nor the involution claim hides in a hypothesis or a definition (the trap).
- **RA-072:** `hσ` and `hM` as naming hypotheses (they name the printed matrices; `ra_072_det` gives existence), and the PSL clause via `QuotientGroup.mk`.
- **RA-073:** the "relevant quantity" reading and the prime form (`∀ q, q.Prime → q % 4 = 3 → Even (padicValNat q n)`, printed form, not mathlib's `primeFactors` form); ℕ subtraction/division in (7.14); trace up to sign in "class of trace t".
- **RA-074:** the GRADE-QUESTION; and `ra_074_trace_eta` stated for every integer solution of u² − Dv² = −4 (the printed "unit of norm −1"), not only Theorem 3.3's fundamental units — confirm this is the printed hypothesis and not beyond.
- **RA-077:** (7.18) gives 221 = 14² + 5² (witness (5, 7)), the table gives (11, 5): two representations, no defect — confirm the leg claims each as printed and does not link them.

## Scratch a later step may read
`scratch/M/probe.lean` (the statements), `scratch/M/probe.out` (the probe's output), `scratch/M/names.out` (the classifier run), `scratch/M/checks.py` → `checks.out` (the arithmetic), `scratch/M/defs_block.lean` (the definitions block with preamble), `scratch/M/build_specs.py` (the generator; it cuts every Lean block from the probe and every printed statement from the source), `scratch/M/quotes.txt` (each quoted run, grep-counted 1), `scratch/M/pdf.txt` (the pdf text for page numbers).

## Status
SPEC-DRAFT 2026-11-23T11:34:09Z — the unit's six legs specced; one GRADE-QUESTION (RA-074); no split; no CC-CANDIDATE.

## M-2 repair (RA-072)

**Seat M-2 (statement author, repair loop 1 for RA-072), Opus, effort high, a leaf.** Opened 2026-11-23T11:44:56Z; this section written 2026-11-23T11:47:10Z. Brief `atlas-lean/units/Reciprocity/SEAT-M-2.md` (sha256 `bbc5a4e58b37b349…`, checked at the start), under `SEAT-M.md` (sha256 `94e5298c8b5fdd21…`, checked). Edition re-read 2026-11-23T11:44:56Z: source `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`, pdf `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` — both equal to the brief's. The prior files are preserved at `scratch/M-2/RA-072.pre-M2.md` (`5626d623…`) and `scratch/M-2/_UNIT-RA-Reciprocity.pre-M2.md` (`64918c39…`), digests checked equal before the edit.

- **What changed in RA-072.** One clause of `ra_072_half_turns`: σ₂'s inversion of M, from the exact `σ₂ * M * σ₂⁻¹ = M⁻¹` to the printed PSL(2,ℤ) strength `(σ₂ * M * σ₂⁻¹ = M⁻¹ ∨ σ₂ * M * σ₂⁻¹ = -M⁻¹)`. I read the print myself (l. 2202–2225, l. 2295–2305) and agree with V₁: Ex 7.3 says M "is inverted by the two involutions" (l. 2297) in the section's PSL(2,ℤ) setting, whose sign rule is "one must also allow" the − sign (l. 2223); nothing printed states the σ₂ identity as a matrix identity. The S clause stays exact: at this symmetric M it is the printed (7.3), stated "as an identity of matrices" (l. 2219), and the print adds "so for hyperbolic $M$ the two" readings coincide (l. 2224). Items 1 (`spec_clock:` gains the repair clock), 3 (the sign-convention sentence on "inverted"), 5 (prose, the Lean block, the probe pointer) and 6 (a line: the exact σ₂ identity is not claimed) edited; item 2 byte-identical to the prior file; the `V1:` line byte-identical (`cmp`); then `M-2 REPAIR 2026-11-23T11:45:54Z …` and `SPEC-DRAFT-2 2026-11-23T11:45:54Z`.
- **The changed theorem signature** (byte for byte from the probe):

```lean
/-- RA-072 — Ex 7.3 (7.9)–(7.11). -/
theorem ra_072_half_turns (M σ₂ : SL(2, ℤ))
    (hM : (M : Matrix (Fin 2) (Fin 2) ℤ) = !![5, 2; 2, 1])
    (hσ : σ₂ = ModularGroup.T ^ 2 * ModularGroup.S * ModularGroup.T ^ (-2 : ℤ)) :
    (M : Matrix (Fin 2) (Fin 2) ℤ).trace = 6 ∧ (M : Matrix (Fin 2) (Fin 2) ℤ).IsSymm ∧
      ModularGroup.S * ModularGroup.S = -1 ∧ ModularGroup.S • UpperHalfPlane.I = UpperHalfPlane.I ∧
      ModularGroup.S * M * ModularGroup.S⁻¹ = M⁻¹ ∧
      (σ₂ : Matrix (Fin 2) (Fin 2) ℤ) = !![2, -5; 1, -2] ∧
      (σ₂ : Matrix (Fin 2) (Fin 2) ℤ).trace = 0 ∧ σ₂ * σ₂ = -1 ∧
      (∃ z : ℍ, (z : ℂ) = 2 + Complex.I ∧ σ₂ • z = z) ∧
      (σ₂ * M * σ₂⁻¹ = M⁻¹ ∨ σ₂ * M * σ₂⁻¹ = -M⁻¹) ∧
      ((σ₂ * ModularGroup.S : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) = !![-5, -2; -2, -1] ∧
      σ₂ * ModularGroup.S = -M ∧
      (QuotientGroup.mk (σ₂ * ModularGroup.S) : PSL(2, ℤ)) = QuotientGroup.mk M := by
  sorry
```

- **Names newly classified:** none (the repair uses only names already FOUND in RA-072 §4; `-M⁻¹` is `Matrix.SpecialLinearGroup.instNeg` applied to `M⁻¹`, as in the unit's `Reciprocal`).
- **Sign convention, RA-072 (supersedes the line above for this leg):** exact matrices in `SL(2, ℤ)` where printed as matrices — (7.9), (7.10), σ₂σ₁ = −M, and S's inversion as the printed (7.3); σ₂'s inversion up to sign (`X = Y ∨ X = -Y`), the printed PSL(2,ℤ) reading; "= M in PSL(2,ℤ)" as equality of images under `QuotientGroup.mk`.
- **The probe.** `scratch/M-2/probe.lean` (sha256 `73315c34091fae2bc692e131f2925f39a0f7d5d8823eacad4c25f258db8890d2`) = `scratch/M/probe.lean` with one line changed (`diff`: l. 129 only, the σ₂ clause). Gate: `pgrep -f 'check[.]sh --allow-dirty'` printed nothing (exit 1); `tools/waitlean.sh` returned at once, exit 0 (no wait; `waits.log` not created). Run 2026-11-23T11:45:30Z–11:45:42Z, `cd lean-papers && /usr/bin/time -l lake env lean <abs>/scratch/M-2/probe.lean` under the Bash tool's 600000 ms timeout, output `scratch/M-2/probe.out`: **exit 0; first error: none — sorry warnings only** (26 `declaration uses` warnings, 0 error lines); `5646548992  maximum resident set size` (12.31 s real).
- **Containment** (`scratch/M-2/containment.out`, 2026-11-23T11:46:36Z): every ```` ```lean ```` block of RA-069 (2), RA-070 (2), RA-072 (1), RA-073 (1), RA-074 (1), RA-077 (1) and of this summary's definitions block (1) is a byte-identical substring of `scratch/M-2/probe.lean` — 9 of 9. The five other legs' spec files were not opened for writing (sha256 RA-069 `67ee3f70…`, RA-070 `6307c16e…`, RA-073 `02bce3f6…`, RA-074 `ebdcdb62…`, RA-077 `b4a4397d…`).
- **Line check:** `specs/RA-072.md` prints `0 Lean line(s) over 100 code points`. **Quotes** (`scratch/M-2/quotes.out`): each new quoted run reads `1` by `/usr/bin/grep -c -F` on `B1-PUB.md`.
- **The one thing V₁ should look hardest at:** the asymmetry the repair keeps — S's inversion exact, σ₂'s up to sign. Both sit under the same printed phrase at l. 2297; the S form rests on (7.3) printed as a matrix identity at b = c plus l. 2223–2225, and V₁ called it faithful. If V₁ reads the one phrase as fixing one strength for both, the S clause harmonizes to the disjunction with no other change.

M-2 status: RA-072 SPEC-DRAFT-2 2026-11-23T11:45:54Z; the unit's other five legs unchanged.
