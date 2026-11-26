# RA-066b-ce — Proposition 6.10, (6.25), corrected edition: for squarefree p > 1, the rung n is the shortest closed geodesic of Γ0(p)⁺ if and only if n = n₀(p) and n₀(p)√p < t_min(p)

*The corrected sentence of the leg stopped at the earlier edition as RA-066b (CC-CANDIDATE, RC-22: "For squarefree p", false at (p, n) = (1, 3)). The corrected edition opens Proposition 6.10 "For squarefree $p > 1$" (l. 2175); the leg is stated as that page prints it, with no `count_held`. `specs/RA-066b.md` is a record and is untouched.*

## 1 · Header
- leg: RA-066b-ce
- unit: RootAtlas.CorrectedSystole
- paper: The Root Atlas of the Modular Neighborhood
- edition_read: `4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741` 2026-11-24T12:50:51Z
- source_sha256: `4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741` (read 2026-11-24T12:50:51Z, `shasum -a 256 Orchestrator/Papers/B1/draft/B1-PUB.md`; 4,068 lines by `wc -l`)
- pdf_sha256: `cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a` (read 2026-11-24T12:50:51Z; 102 pages by `pdfinfo`)
- locus: §6.4, Proposition 6.10, (6.22)–(6.25), `B1-PUB.md` l. 2175–2185 at `4d107d33` (the opening "For squarefree $p > 1$ put" l. 2175; (6.22) l. 2176; (6.23) l. 2177; (6.24) l. 2178–2180; the equivalence (6.25) l. 2181–2183; the effectiveness sentence l. 2184–2185 is not this leg). PDF page 53 of 102 (printed folio 52), read by `pdftotext -layout` at 2026-11-24T12:54:48Z. Leaned on outside the range: (1.2)–(1.3) l. 36–49 (w_p, Γ0(p)⁺, the two cosets, traces up to sign); §1.5 l. 280–287 (traces up to sign; ℓ = 2 arccosh(|t|/2), strictly increasing in |t|; "trace statements and length statements determine each other"); §3.1 l. 730–745 ((3.1) w_p l. 733, (3.2) Γ0(p)⁺ l. 737, the Fricke coset Γ0(p) w_p l. 739, "the coset element of trace k√Q will be called the k-th rung" l. 740–741); §4.1 l. 1152–1193 ((4.1) l. 1157, elliptic/parabolic/hyperbolic by |t| l. 1159–1160, (4.2) l. 1162, (4.3) l. 1164–1166, t_min l. 1183–1184, Remark 4.2 l. 1186–1193 with the same equivalence "exactly when" under "For squarefree $p > 1$"); §5.1 l. 1400–1410 ((5.1) l. 1402–1404, "systolic trace" and "systole" l. 1406–1408).
- grade: A-local
- beyond: false
- route: printed
- spec_clock: 2026-11-24T12:55:21Z

## 2 · Printed statement, verbatim
`B1-PUB.md` l. 2175–2183 (`4d107d33`):

> **Proposition 6.10 (the floor-is-systole criterion).** *For squarefree $p > 1$ put*
> $$n_0(p) \;=\; \min\{\,k \ge 1 \;:\; k^2 p > 4\,\}, \tag{6.22}$$
> $$t_{\min}(p) \;=\; \min\{\,t \ge 3 \;:\; t \text{ is a trace of } \Gamma_0(p)\,\}. \tag{6.23}$$
> *The systole trace of $\Gamma_0(p)^{+}$ is the smaller of the two progressions above the
> parabolic threshold,*
> $$\min\bigl(t_{\min}(p),\; n_0(p)\sqrt p\bigr), \tag{6.24}$$
> *and consequently the rung $n$ is the shortest closed geodesic of $\Gamma_0(p)^{+}$ if and only
> if*
> $$n \;=\; n_0(p) \qquad\text{and}\qquad n_0(p)\sqrt p \;<\; t_{\min}(p). \tag{6.25}$$

(l. 2184–2185, the effectiveness sentence, closes the proposition and is not this leg — §6.)

## 3 · Formal reading
- **Level.** p : ℕ with `Squarefree p` and `1 < p` — "For squarefree $p > 1$" (l. 2175). Both hypotheses are printed words; p > 1 is the corrected edition's own scope, the same as Remark 4.2's ("For squarefree $p > 1$", l. 1186).
- **Groups.** Γ0(p) is mathlib's `CongruenceSubgroup.Gamma0 p` in SL(2, ℤ), cast into `Matrix.SpecialLinearGroup (Fin 2) ℝ` by `Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ)` (`gamma0R`); w_p is the real matrix (1/√p)[[0, −1], [p, 0]] ((1.2) l. 40, (3.1) l. 733; `wMat`); Γ0(p)⁺ = ⟨Γ0(p), w_p⟩ is the subgroup of SL(2, ℝ) *generated* by them ((1.2) l. 41, (3.2) l. 737; `gamma0Plus`, `Subgroup.closure`); the Fricke coset is Γ0(p) w_p as a set of real matrices (l. 739; `frickeCoset`). All as `Floors` has them.
- **Sign convention.** The paper works in PSL(2, ℝ) with traces up to sign (§1.5 l. 282–284; (1.3) l. 49). The Lean statement lives in `Matrix.SpecialLinearGroup (Fin 2) ℝ` (elements) and ℝ / ℕ (traces, lengths, indices), and reads "up to sign" as `Floors` does: on a real element as |tr g|; on Γ0(p) as "tr g = t or tr g = −t" (`IsGamma0Trace`). Elliptic / hyperbolic are |t| < 2 / |t| > 2 (l. 1159–1160).
- **n₀(p), (6.22)** — `n0 p = sInf {k : ℕ | 1 ≤ k ∧ 4 < k ^ 2 * p}` ("min" as `sInf` on ℕ; the set is nonempty, k = 3 gives 9p > 4).
- **t_min(p), (6.23)** — `tMin p = sInf {t : ℕ | 3 ≤ t ∧ IsGamma0Trace p t}` ("t is a trace of Γ0(p)", up to sign; nonempty: [[1, 1], [p, p + 1]] ∈ Γ0(p) has trace p + 2 ≥ 3).
- **(6.24)** enters the leg only as the premise of "consequently"; it is not restated here (it is `Floors`' `ra_066a_floor_systole`, §6).
- **"the rung $n$".** The k-th rung is "the coset element of trace k√Q" (§3.1 l. 740–741, at Q = p) and "the coset element of trace $t_k = k\sqrt p$, $k \in \mathbb Z$" ((4.1), l. 1154–1157). Traces being up to sign, rung k and rung −k carry the same trace and the same length, so the rung's index is read in ℕ: rung n is an element g of the Fricke coset with |tr g| = n√p. **Quantified over every n : ℕ**, n = 0 included (rung 0, trace 0, elliptic; at n = 0 both sides are false — rung 0 is not hyperbolic, and n₀(p) ≥ 1). Not over ℤ: there the printed right side "n = n₀(p)" would be false at n = −n₀(p) while rung −n₀(p) has the systolic trace up to sign, so the print's n is the nonnegative index, as (4.3) and (6.22) index the rungs by k ≥ 1. (The signed `ra_036_two_progressions` quantifies over n ≥ 1; at the n = 0 case added here the equivalence holds with both sides false, and it helps no proof.)
- **"is the shortest closed geodesic of Γ0(p)⁺"** — `IsShortestRung p n` (definition below): some g ∈ SL(2, ℝ) with g in the Fricke coset, |tr g| = n√p, |tr g| > 2 (hyperbolic, so it has an axis and a closed geodesic, l. 1159–1160, l. 1402), and ℓ(g) = 2 arcosh(|tr g|/2) the least of ℓ(h) over the hyperbolic h ∈ Γ0(p)⁺ (`IsLeast`). The least such length is what §5.1 calls the *systole* (l. 1406–1408: "the least |t| > 2 realized by a hyperbolic element … its systolic trace, and the corresponding length its systole"). **What is prose:** the closed geodesic as a curve on the quotient Γ0(p)⁺\ℍ (the projection of g's axis) is not formalized; what stands for it is the hyperbolic element g and its translation length `len g`, which is that curve's length by (5.1). **Why this is the paper's object and not an easier neighbour:** (i) the printed noun is a length ("shortest closed geodesic"), and the predicate is made at the length; the trace reading `IsLeast (hypTraces p) (n * √p)` (RA-036's) is equivalent to it by the strict monotonicity of arcosh on [1, ∞) (§1.5 l. 285–287, (5.1) l. 1404–1406; `Real.strictMonoOn_arcosh`), so the length form carries that step and is not the easier of the two; (ii) the rung is a real element of the Fricke coset of the generated group, not a number k√p, so the left side asserts that the rung exists and is hyperbolic; (iii) "the shortest" is read as "attains the least length", not as "is the unique systolic conjugacy class": (6.25) follows "consequently" from (6.24), a statement about the systole's value, and nothing in l. 2175–2185 or Remark 4.2 counts the classes at the systolic length — a uniqueness reading would add a claim the page does not make. At p > 1 no integer trace ties a rung (Remark 4.2 l. 1187–1188, k√p irrational), so the rung never shares the systole with Γ0(p)'s own coset, which is what makes "the" safe. (iv) The quantifier over the rung element is ∃: all coset elements with |tr| = n√p have the same length, so ∃ and ∀ agree once one exists, and T^n w_p ((3.5), l. 759) is one.
- **The equivalence (6.25):** for every n : ℕ, `IsShortestRung p n ↔ n = n0 p ∧ (n0 p : ℝ) * Real.sqrt p < tMin p`.
- **mathlib objects used:** `Squarefree`, `IsLeast`, `Real.sqrt`, `Real.arcosh`, `Matrix.trace`, `Matrix.SpecialLinearGroup` (notation `SL(2, ℝ)` under `open scoped MatrixGroups`), `Matrix.SpecialLinearGroup.map`, `Int.castRingHom`, `Subgroup.map`, `Subgroup.closure`, `CongruenceSubgroup.Gamma0`, `sInf` on ℕ, `abs` on ℝ.

`smallest level: 2 — holds` — my own exact check (`Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/CorrectedSystole/scratch/M/checks.py` → `checks.out`, run 2026-11-24T12:53:16Z, `checks.py` sha256 `6fb2ee105491260b7b9c6888d4452ea55a680a0c046039ed90f88b795d680fe9`, `checks.out` sha256 `5b594828e2831dcd3c6b592b0474ef0f37bdc0e5f38c127e3bc47bf4c6d240ba`), integer arithmetic throughout (a rung trace k√p compared through p k², an integer trace t through t²): n₀(2) = 2 (k = 1: 2 > 4 false; k = 2: 8 > 4); t_min(2) = 4 (every element of Γ0(2) has even trace — ad ≡ 1 mod 2 forces a, d odd — and [[1, 1], [2, 3]] ∈ Γ0(2) has trace 4); by direct enumeration of Γ0(2) and its Fricke coset with entries |x| ≤ 12 (no congruence criterion used): least integer |trace| > 2 is 4, least rung |trace|² > 4 is 8 = 2·2², so the least hyperbolic |trace| of Γ0(2)⁺ is 2√2 = rung 2 (square 8 < 16), the box agreeing with min(t_min², 2 n₀²) = 8. The right side at n = 2 reads 2√2 < 4 (8 < 16): true. For n = 0, …, 8 the two sides agree (only n = 2 true on both). For contrast, p = 1 (excluded by the corrected scope): n₀ = t_min = 3, one mismatch at n = 3 — RC-22, the reason for the correction. Over every squarefree 2 ≤ p ≤ 3000 (1,823 levels; n = 0, …, n₀(p) + 6; trace test "a(t − a) ≡ 1 mod p for some a"): 0 mismatches; the levels where a rung is the systole are 25 in number and coincide with the print's (6.26) list (that list is the check paragraph's census and is not this leg — noted only as an agreement).

### Definitions the Challenge introduces (Lean text; corrected-edition defining locus; `Floors` counterpart whose body is copied byte for byte)
Bodies compared programmatically against `lean-papers/RootAtlas/Floors/Challenge.lean` (Challenge sha256 `4e7c5e5b…`): all eight byte-identical (scratch run 2026-11-24T12:54Z, def line through the last body line).

| definition | corrected-edition locus | `Floors` counterpart |
|---|---|---|
| `gamma0R` | (1.2) l. 36–41, §3.1 l. 730 | `RootAtlas/Floors/Challenge.lean:46` |
| `wMat` | (1.2) l. 40, (3.1) l. 733 | `RootAtlas/Floors/Challenge.lean:53` |
| `gamma0Plus` | (1.2) l. 41, (3.2) l. 737 | `RootAtlas/Floors/Challenge.lean:60` |
| `frickeCoset` | §3.1 l. 739 | `RootAtlas/Floors/Challenge.lean:66` |
| `len` | §1.5 l. 285–287, (5.1) l. 1402–1406 | `RootAtlas/Floors/Challenge.lean:79` |
| `IsGamma0Trace` | §1.5 l. 282–284, (6.23) l. 2177 | `RootAtlas/Floors/Challenge.lean:85` |
| `n0` | (4.3) l. 1164–1166, (6.22) l. 2176 | `RootAtlas/Floors/Challenge.lean:91` |
| `tMin` | l. 1183–1184, (6.23) l. 2177 | `RootAtlas/Floors/Challenge.lean:97` |
| `IsShortestRung` (new, this unit's own) | (6.25) l. 2181–2183; rung §3.1 l. 740–741, (4.1) l. 1154–1157; systole §5.1 l. 1402–1408 | none — `Floors` read the clause at the trace (`hypTraces`, RA-036); not used here |

```lean
noncomputable def gamma0R (p : ℕ) : Subgroup SL(2, ℝ) :=
  (CongruenceSubgroup.Gamma0 p).map (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ))

noncomputable def wMat (p : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
  (Real.sqrt p)⁻¹ • !![0, -1; (p : ℝ), 0]

noncomputable def gamma0Plus (p : ℕ) : Subgroup SL(2, ℝ) :=
  Subgroup.closure ((gamma0R p : Set SL(2, ℝ)) ∪ {g | (g : Matrix (Fin 2) (Fin 2) ℝ) = wMat p})

noncomputable def frickeCoset (p : ℕ) : Set (Matrix (Fin 2) (Fin 2) ℝ) :=
  {M | ∃ h ∈ gamma0R p, M = (h : Matrix (Fin 2) (Fin 2) ℝ) * wMat p}

noncomputable def len (M : Matrix (Fin 2) (Fin 2) ℝ) : ℝ :=
  2 * Real.arcosh (|M.trace| / 2)

def IsGamma0Trace (p : ℕ) (t : ℤ) : Prop :=
  ∃ g ∈ CongruenceSubgroup.Gamma0 p,
    (g : Matrix (Fin 2) (Fin 2) ℤ).trace = t ∨ (g : Matrix (Fin 2) (Fin 2) ℤ).trace = -t

noncomputable def n0 (p : ℕ) : ℕ :=
  sInf {k : ℕ | 1 ≤ k ∧ 4 < k ^ 2 * p}

noncomputable def tMin (p : ℕ) : ℕ :=
  sInf {t : ℕ | 3 ≤ t ∧ IsGamma0Trace p t}

def IsShortestRung (p n : ℕ) : Prop :=
  ∃ g : SL(2, ℝ), (g : Matrix (Fin 2) (Fin 2) ℝ) ∈ frickeCoset p ∧
    |(g : Matrix (Fin 2) (Fin 2) ℝ).trace| = n * Real.sqrt p ∧
    2 < |(g : Matrix (Fin 2) (Fin 2) ℝ).trace| ∧
    IsLeast {y : ℝ | ∃ h ∈ gamma0Plus p, 2 < |(h : Matrix (Fin 2) (Fin 2) ℝ).trace| ∧
      y = len (h : Matrix (Fin 2) (Fin 2) ℝ)} (len (g : Matrix (Fin 2) (Fin 2) ℝ))
```
Why each is the paper's object: the eight copied definitions are `Floors'`, signed there (V1/V2-GREEN under RA-002a, RA-015a, RA-035, RA-036) with the defences of those specs, and their corrected-edition loci above carry the same text as the earlier edition's (the correction touched l. 2175's scope, not these displays). `IsShortestRung` is defended in the bullet "is the shortest closed geodesic" above. `hypTraces` and `floorN` of `Floors` are not restated: the statement does not use them.

## 4 · Target mathlib declarations (pin `db584cd6d46c92f209a44c0f1c829460d327499d`, Lean `v4.33.0`)
Classifier of record, `cd lean-papers && PYTHONDONTWRITEBYTECODE=1 /opt/homebrew/bin/python3 -I -B tools/ledger_names.py .lake/packages/mathlib …`, run 2026-11-24T12:53:22Z–12:53:31Z:
```
IsLeast	FOUND _root_ Mathlib/Order/Bounds/Defs.lean:45
Real.sqrt	FOUND Real Mathlib/Analysis/Real/Sqrt.lean:112
Real.arcosh	FOUND Real Mathlib/Analysis/SpecialFunctions/Arcosh.lean:61
Real.strictMonoOn_arcosh	FOUND Real Mathlib/Analysis/SpecialFunctions/Arcosh.lean:110
Matrix.trace	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Trace.lean:45
Matrix.SpecialLinearGroup	FOUND Matrix Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:70
Matrix.SpecialLinearGroup.map	FOUND Matrix.SpecialLinearGroup Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:225
Int.castRingHom	FOUND Int Mathlib/Data/Int/Cast/Lemmas.lean:85
Subgroup.map	FOUND Subgroup Mathlib/Algebra/Group/Subgroup/Map.lean:112
Subgroup.closure	FOUND Subgroup Mathlib/Algebra/Group/Subgroup/Lattice.lean:329
Subgroup.subset_closure	FOUND Subgroup Mathlib/Algebra/Group/Subgroup/Lattice.lean:341
CongruenceSubgroup.Gamma0	FOUND CongruenceSubgroup Mathlib/NumberTheory/ModularForms/CongruenceSubgroups.lean:79
Squarefree	FOUND _root_ Mathlib/Algebra/Squarefree/Basic.lean:42
Irrational	FOUND _root_ Mathlib/NumberTheory/Real/Irrational.lean:37
irrational_sqrt_natCast_iff	FOUND _root_ Mathlib/NumberTheory/Real/Irrational.lean:133
Nat.sInf_mem	FOUND Nat Mathlib/Order/Lattice/Nat.lean:80
Nat.sInf_le	FOUND Nat Mathlib/Order/Lattice/Nat.lean:91
```
Every target name exists at the pin; nothing is NOT FOUND; the leg needs no development. (`abs_nonneg` was run in the same call and is **not a target**: the classifier answered `FOUND CFC Mathlib/Analysis/SpecialFunctions/ContinuousFunctionalCalculus/Abs.lean:53`, `--sites` the same single line; the root lemma is generated by the attribute `@[to_additive (attr := simp) abs_nonneg]` on `one_le_mabs`, `Mathlib/Algebra/Order/Group/Unbundled/Abs.lean:109` — recorded so the proof step names the root lemma, not the CFC one.)
Route (printed): the statement is (6.25) derived as the print derives it, "consequently" from (6.24): `Floors`' signed `ra_066a_floor_systole` (or `ra_036_two_progressions`, whose last clause is the trace form of this equivalence at the same scope) gives the systolic trace min(t_min(p), n₀(p)√p); the rung element T^n w_p lies in the coset (`Floors`' `floorN`, RA-020) and in the generated group (`Subgroup.subset_closure`); the trace-to-length step is `Real.strictMonoOn_arcosh` on [1, ∞); the no-tie step is `irrational_sqrt_natCast_iff` (a squarefree p > 1 is not a square); `Nat.sInf_mem` / `Nat.sInf_le` close n = n₀(p). The proof step may import `RootAtlas.Floors.Solution` in `Solution.lean` only; the Challenge imports Mathlib only.

## 5 · Intended Lean statement
**Prose.** For squarefree p > 1 and every n : ℕ: some element of the Fricke coset of Γ0(p)⁺ with trace ±n√p is hyperbolic and has the least translation length among the hyperbolic elements of Γ0(p)⁺ if and only if n = n₀(p) and n₀(p)√p < t_min(p).

The block below is the scratch probe `scratch/M/probe.lean`, byte for byte (definitions with this unit's docstrings, then the statement):

```lean
import Mathlib

open scoped MatrixGroups

namespace RootAtlas.CorrectedSystole

/-- Γ0(p) inside SL(2, ℝ): mathlib's `CongruenceSubgroup.Gamma0 p`, entries cast from ℤ.
Defining locus (corrected edition `4d107d33`): (1.2) l. 36–41, §3.1 l. 730. -/
noncomputable def gamma0R (p : ℕ) : Subgroup SL(2, ℝ) :=
  (CongruenceSubgroup.Gamma0 p).map (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ))

/-- The Fricke involution w_p = (1/√p)[[0, −1], [p, 0]], as a real matrix.
Defining locus (corrected edition `4d107d33`): (1.2) l. 40, (3.1) l. 733. -/
noncomputable def wMat (p : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
  (Real.sqrt p)⁻¹ • !![0, -1; (p : ℝ), 0]

/-- Γ0(p)⁺ = ⟨Γ0(p), w_p⟩: the subgroup of SL(2, ℝ) generated by Γ0(p) and w_p.
Defining locus (corrected edition `4d107d33`): (1.2) l. 41, (3.2) l. 737. -/
noncomputable def gamma0Plus (p : ℕ) : Subgroup SL(2, ℝ) :=
  Subgroup.closure ((gamma0R p : Set SL(2, ℝ)) ∪ {g | (g : Matrix (Fin 2) (Fin 2) ℝ) = wMat p})

/-- The Fricke coset Γ0(p) w_p, as a set of real matrices.
Defining locus (corrected edition `4d107d33`): §3.1 l. 739. -/
noncomputable def frickeCoset (p : ℕ) : Set (Matrix (Fin 2) (Fin 2) ℝ) :=
  {M | ∃ h ∈ gamma0R p, M = (h : Matrix (Fin 2) (Fin 2) ℝ) * wMat p}

/-- Translation length ℓ(M) = 2 arcosh(|tr M| / 2).
Defining locus (corrected edition `4d107d33`): §1.5 l. 285–287, (5.1) l. 1402–1406. -/
noncomputable def len (M : Matrix (Fin 2) (Fin 2) ℝ) : ℝ :=
  2 * Real.arcosh (|M.trace| / 2)

/-- t is a trace of Γ0(p), up to sign.
Defining locus (corrected edition `4d107d33`): §1.5 l. 282–284, (6.23) l. 2177. -/
def IsGamma0Trace (p : ℕ) (t : ℤ) : Prop :=
  ∃ g ∈ CongruenceSubgroup.Gamma0 p,
    (g : Matrix (Fin 2) (Fin 2) ℤ).trace = t ∨ (g : Matrix (Fin 2) (Fin 2) ℤ).trace = -t

/-- n₀(p) = min{k ≥ 1 : k²p > 4}.
Defining locus (corrected edition `4d107d33`): (4.3) l. 1164–1166, (6.22) l. 2176. -/
noncomputable def n0 (p : ℕ) : ℕ :=
  sInf {k : ℕ | 1 ≤ k ∧ 4 < k ^ 2 * p}

/-- t_min(p) = min{t ≥ 3 : t is a trace of Γ0(p)}.
Defining locus (corrected edition `4d107d33`): l. 1183–1184, (6.23) l. 2177. -/
noncomputable def tMin (p : ℕ) : ℕ :=
  sInf {t : ℕ | 3 ≤ t ∧ IsGamma0Trace p t}

/-- "The rung n is the shortest closed geodesic of Γ0(p)⁺" ((6.25), l. 2181): an element g of
the Fricke coset of trace n√p up to sign (the n-th rung, §3.1 l. 739–741, (4.1) l. 1154–1157) is
hyperbolic (|tr g| > 2, l. 1159–1160) and its translation length ℓ(g) ((5.1)) is the least over
the hyperbolic elements of Γ0(p)⁺ — the systole (§5.1 l. 1406–1408).
Defining locus (corrected edition `4d107d33`): (6.25) l. 2181–2183, §5.1 l. 1402–1408. -/
def IsShortestRung (p n : ℕ) : Prop :=
  ∃ g : SL(2, ℝ), (g : Matrix (Fin 2) (Fin 2) ℝ) ∈ frickeCoset p ∧
    |(g : Matrix (Fin 2) (Fin 2) ℝ).trace| = n * Real.sqrt p ∧
    2 < |(g : Matrix (Fin 2) (Fin 2) ℝ).trace| ∧
    IsLeast {y : ℝ | ∃ h ∈ gamma0Plus p, 2 < |(h : Matrix (Fin 2) (Fin 2) ℝ).trace| ∧
      y = len (h : Matrix (Fin 2) (Fin 2) ℝ)} (len (g : Matrix (Fin 2) (Fin 2) ℝ))

/-- RA-066b-ce — Prop 6.10, (6.25), corrected edition l. 2175–2183: for squarefree p > 1, the
rung n is the shortest closed geodesic of Γ0(p)⁺ if and only if n = n₀(p) and
n₀(p)√p < t_min(p). -/
theorem ra_066b_ce_rung_systole (p : ℕ) (hp : Squarefree p) (hp1 : 1 < p) (n : ℕ) :
    IsShortestRung p n ↔ n = n0 p ∧ (n0 p : ℝ) * Real.sqrt p < tMin p := by
  sorry

end RootAtlas.CorrectedSystole
```

Hypotheses and the printed words they come from: `hp : Squarefree p` and `hp1 : 1 < p` — "For squarefree $p > 1$" (l. 2175); `n : ℕ` — "the rung $n$" (l. 2181), the rung index up to sign (§3). No hypothesis carries a trace set, a minimum, an irrationality or a length.

## 6 · What the leg does not claim
- **The effectiveness sentence** (l. 2184–2185): "only the traces t ∈ {3, …, ⌊n₀√p⌋} need testing, an explicit finite range" is carried by `Floors`' `ra_066a_floor_systole` (its second conjunct, signed at the earlier edition's l. 2158–2159, the same sentence); "the test runs in $O(\sqrt p\cdot\omega(p)\cdot p)$" is a complexity bound on an unprinted algorithm and is carried by no theorem.
- **(6.22), (6.23) and (6.24) as standalone claims**: (6.22) and (6.23) are definitions here (`n0`, `tMin`); (6.24), the systolic trace's value, is `ra_066a_floor_systole`'s first conjunct (signed; true at every squarefree p). The derivation "consequently" is the proof step's route, not a separate claim.
- **The paper's check paragraph at l. 2187** and its census (the 28-member population's 4/0/0/24; (6.26)'s 25 levels over 2 ≤ p ≤ 20,000) — computed claims, not this leg.
- **Remark 4.2** (l. 1186–1193): its own leg RA-036 (signed at the earlier edition's lines).
- **The closed geodesic as a curve** on Γ0(p)⁺\ℍ, and uniqueness of the systolic conjugacy class: not formalized, not claimed (§3).
- **The interpretive layer** — the floor-is-systole hypothesis of Remark 6.9 (l. 2160–2170), §11.2's completeness question — and anything outside l. 2175–2185.

## 7 · Status
SPEC-DRAFT 2026-11-24T12:55:21Z
V1: V1-GREEN 2026-11-24T13:01:44Z — faithful to Prop 6.10, (6.25), corrected edition l. 2175–2183 (4d107d33): scope "For squarefree $p > 1$" (l. 2175) as hp, hp1, nothing added; the equivalence only, the effectiveness sentence (l. 2184–2185) and (6.24) as a claim left out. IsShortestRung is the page's object: a Fricke-coset element of trace ±n√p (the rung, §3.1 l. 740–741, (4.1)), hyperbolic (|t| > 2, l. 1159–1160), whose length (5.1) is least over the hyperbolic elements of the generated Γ0(p)⁺ (the systole, §5.1 l. 1406–1408) — made at the printed noun, a length, not the easier neighbour; ∃ over the rung element (T^n w_p exists for every n; length depends on |tr| only); "shortest" as attaining the least, no uniqueness the page does not print; n : ℕ, the rung index up to sign, n = 0 harmless (both sides false). Convention confirmed: PSL traces up to sign (§1.5 l. 282–284) as |tr| on SL(2, ℝ) and t-or-−t on Γ0(p). Eight definitions byte-identical to Floors/Challenge.lean l. 46–110 (own diff). Smallest level p = 2: holds (n₀ = 2, t_min = 4, systole 2√2 = rung 2, 8 < 16; n = 0…10 agree). Marks: A-local, beyond false, route printed, no count_held. Parse: 0 Lean line(s) over 100 code points
V2: V2-GREEN 2026-11-24T13:11:31Z — theorem ra_066b_ce_rung_systole and all nine definitions read as Prop 6.10 (6.25) of the corrected edition 4d107d33 l. 2175–2183 prints it (squarefree p > 1; eight bodies byte-identical to Floors by own diff; IsShortestRung the paper's systole-at-the-rung at the length, over the generated group); p = 2 holds, p = 1 excluded by the printed p > 1; signed statement_sha256 5b2d853c64d975b33a0c5400343498af2cf480744617ded614a7d4c0e4f77231
