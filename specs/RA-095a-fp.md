# RA-095a-fp — §9.1 (9.4): the fixed-point pairs of the two matrices of (9.3) on ℝ ∪ {∞}

## 1. Header

- `leg: L:RA-095a-fp`
- `unit: RootAtlas/FixedPoints`
- `paper: The Root Atlas of the Modular Neighborhood`
- `source_sha256: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` — read 2026-11-23T17:57:36Z at the frozen copy `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/editions/B1-PUB-served-source-4467dd95.md` (byte-identical to the served `Orchestrator/Papers/B1/draft/B1-PUB.md`, line numbers unchanged); every line number below is a line of that copy
- `pdf_sha256: e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (`qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, checked 2026-11-23T17:57:36Z)
- `locus:` §9.1 *The comparison, and the type it must have*, equation (9.4) with the matrices of (9.3) and the boundary of l. 3018; source l. 3018–3032 (the clause itself l. 3026–3032; (9.3) l. 3022–3024; (9.4) l. 3029–3030; "respectively" l. 3032, l. 3031 blank); conventions §1.5, l. 280–282, l. 287–288, l. 291–292; pdf p. 72. The dispatch's unit block (`atlas-lean/units/FixedPoints/COORDINATOR.md`, the orchestrator's, not edited here) gives source lines 3018–3030 and the clause as l. 3026–3030; this spec's range runs to l. 3032 because the clause's last word, "respectively" — which assigns the first pair of (9.4) to A and the second to T⁻¹AT — stands at l. 3032 of the frozen copy (l. 3031 is blank)
- `grade: A`
- `route: printed`
- `beyond: false`
- `reopens: RootAtlas.Cyclotomic.ra_095a_fixed_points (specs/_V3-RA-Cyclotomic.md l. 80)`
- `spec_clock: 2026-11-23T18:00:32Z` · M-2 repair 2026-11-23T18:11:11Z

Changed in the served edition: Y — the served text below is the statement; the October text was not read.

## 2. Printed statement, verbatim (source l. 3018–3032)

```
$\partial\mathbb H = \mathbb R \cup \{\infty\}$, a set on which the group acts, and it moves:
a conjugate $\gamma$ carries the endpoint to $\gamma(\varphi)$. An axis endpoint is therefore
not well defined until a representative matrix is chosen. With

$$T \;=\; \begin{pmatrix} 1 & 1 \\ 0 & 1\end{pmatrix}, \qquad
A \;=\; \begin{pmatrix} 2 & 1 \\ 1 & 1\end{pmatrix}, \qquad
T^{-1}AT \;=\; \begin{pmatrix} 1 & 1 \\ 1 & 2\end{pmatrix}, \tag{9.3}$$

the two matrices of (9.3) lie in one conjugacy class of $\mathrm{PSL}(2,\mathbb Z)$ and both
have trace $3$, while their fixed-point pairs are

$$\Bigl\{\varphi,\; -\varphi^{-1}\Bigr\} \qquad\text{and}\qquad
\Bigl\{\tfrac12(-1+\sqrt 5),\; \tfrac12(-1-\sqrt 5)\Bigr\} \tag{9.4}$$

respectively. So "the endpoint is $\varphi$" is a statement about a chosen matrix, not about
```

The leg's clause is "their fixed-point pairs are" (l. 3027) the two sets of (9.4), respectively (l. 3032), *their* being "the two matrices of (9.3)" (l. 3026) — A and T⁻¹AT; T is the conjugator, not one of the two. φ is fixed at (9.2), l. 3010 (λ₅ = ½(1 + √5) = φ), and §1.5 l. 291–292 (φ denotes the golden ratio ½(1 + √5) throughout, the glyph distinct from Euler's totient ϕ). §1.5 l. 287–288 also attaches to a determinant-one matrix of trace t its fixed-point form of discriminant t² − 4 — the quadratic whose roots the finite fixed points are; here t = 3, discriminant 5.

## 3. Formal reading

**Hypotheses.** None. The clause names two fixed matrices and two fixed sets; no hypothesis enters, and none hands the statement its fixed-point equation or its quadratic (the trap): the Möbius fixed-point equation, its reduction to c z² + (d − a) z − b = 0, and the exclusion of ∞ are all the proof's work.

**The matrices, and the group they live in.** Both live in SL(2, ℤ) (`Matrix.SpecialLinearGroup (Fin 2) ℤ`, notation `SL(2, ℤ)`):
- `T` is mathlib's `ModularGroup.T`, whose underlying matrix is `!![1, 1; 0, 1]` (`ModularGroup.coe_T`) — the T of (9.3), l. 3022, entry for entry.
- `A` is **one definition the Challenge introduces**: `RootAtlas.FixedPoints.A : SL(2, ℤ) := ⟨!![2, 1; 1, 1], _⟩`, the printed A of (9.3), l. 3023, with its determinant 2·1 − 1·1 = 1 discharged in the definition (`Matrix.det_fin_two_of`, `norm_num`). Defining locus: (9.3), l. 3023 (A = (2 1; 1 1)). The question asked of every definition — *the paper's object, or a neighbour that makes the theorem easier?* — answered: the paper's object. It is the printed matrix with no added structure; the only thing the subtype adds is det = 1, which the page's PSL(2, ℤ) (l. 3026) already requires of it. It carries no information about fixed points.
- The second matrix is written **as the page names it, the product `T⁻¹ * A * T` in SL(2, ℤ)**, and the statement carries beside it the identity that its entries are the printed `!![1, 1; 1, 2]` (the third display of (9.3), l. 3024). Why this is the page's "the two matrices of (9.3)": the page's second matrix is introduced as T⁻¹AT and then given its entries; writing it as the product makes the conjugation by T — which is the whole point of §9.1's sentence "it moves" — a term of the statement, while the entry identity ties the term to the printed (1 1; 1 2), so that neither the name nor the entries is left to a docstring. The entry identity restates (9.3)'s third display in SL(2, ℤ) (Cyclotomic's signed `ra_095a_matrices` states it with T⁻¹ the ℤ-matrix inverse); it is printed, so it adds nothing beyond the print.

**The action and the boundary.** ∂ℍ = ℝ ∪ {∞} (l. 3018) is mathlib's `OnePoint ℝ` (the one-point extension of ℝ, ∞ = `OnePoint.infty`). The action is **mathlib's own**: `OnePoint.instGLAction`, the action of `GL (Fin 2) ℝ` on `OnePoint ℝ` through the identification `OnePoint ℝ ≃ ℙ¹(ℝ)` (`OnePoint.equivProjectivization`), which on points reads `g • k = (g₀₀ k + g₀₁)/(g₁₀ k + g₁₁)` when g₁₀ k + g₁₁ ≠ 0 and ∞ otherwise, and `g • ∞ = g₀₀/g₁₀` when g₁₀ ≠ 0 and ∞ otherwise (`OnePoint.smul_some_eq_ite`, `OnePoint.smul_infty_eq_ite`) — the Möbius action z ↦ (az + b)/(cz + d) of a matrix on the boundary, ∞ included. An element of SL(2, ℤ) acts through `Matrix.SpecialLinearGroup.mapGL ℝ : SL(2, ℤ) →* GL (Fin 2) ℝ` (entrywise cast). This is the choice of the signed unit `Parabolic` (`mapGL ℚ` on `OnePoint ℚ`, RA-103/RA-113), carried to ℝ because the fixed points here are irrational (φ ∉ ℚ), so `OnePoint ℚ` cannot hold them. The `DecidableEq ℝ` the instance asks for is mathlib's classical `Real.decidableEq`.

**The fixed-point set, whole.** "their fixed-point pairs are" (l. 3027) is read as the whole set of points of ℝ ∪ {∞} fixed by the matrix: `MulAction.fixedBy (OnePoint ℝ) g = {x | g • x = x}`. The statement equates that set with the printed two-element set, so the set equality says both that each printed point is fixed and that nothing else is — in particular that ∞ is not fixed (∞ is not in the right-hand side). The right-hand sides are the printed pairs, the points coerced from ℝ into `OnePoint ℝ`:
- for A: `{(φ : OnePoint ℝ), ((-φ⁻¹ : ℝ) : OnePoint ℝ)}`, φ = `Real.goldenRatio` (mathlib's ½(1 + √5), the paper's φ of (9.2), l. 3010; the scoped notation `φ` is not opened, the full name is written), `-φ⁻¹` parsing as −(φ⁻¹);
- for T⁻¹AT: `{((-1 + √5)/2 : ℝ), ((-1 - √5)/2 : ℝ)}` in `OnePoint ℝ`, √5 = `Real.sqrt 5`, ½(−1 ± √5) written as (−1 ± √5)/2.
*Pair* is read as the two-element set the display prints with braces; the display's own braces are set braces, and the statement uses a set equality, not an ordered pair (the page assigns no order).

**The sign convention.** The paper works in PSL(2, ℤ) with traces up to sign (§1.5, l. 280–282; "an element of $\mathrm{PSL}(2,\mathbb R)$ having a" well-defined trace only up to sign, l. 281), and its class sentence names PSL(2, ℤ) (l. 3026). In this statement the matrices live in **SL(2, ℤ), mapped to GL(2, ℝ)**, and the set stated is the PSL object of the page because the boundary action of M and of −M is the same: `mapGL ℝ (−M) = (−1) • mapGL ℝ M` in GL(2, ℝ), and the scalar −1 acts trivially on ℙ¹(ℝ) (it fixes every line), so `fixedBy (OnePoint ℝ) (mapGL ℝ (−M)) = fixedBy (OnePoint ℝ) (mapGL ℝ M)`. The fixed-point set of an SL lift is therefore a function of its image in PSL(2, ℤ), and choosing the printed lift (A as printed, T⁻¹AT as the product of printed lifts) loses nothing. The statement does not carry this invariance as a clause (the page does not print it); it is the reason the SL reading is the PSL object, written here for V₁.

**The level.** `not quantified over the level` — the clause names two fixed integer matrices; no level, q or p ranges in it.

**What was checked by hand before stating** (arithmetic, not a proof): A acts by z ↦ (2z + 1)/(z + 1); fixed ⇔ z² − z − 1 = 0 (z ≠ −1) ⇔ z ∈ {φ, −φ⁻¹}; A·∞ = 2 ≠ ∞. T⁻¹ = (1 −1; 0 1), AT = (2 3; 1 2), T⁻¹AT = (1 1; 1 2) ✓; it acts by z ↦ (z + 1)/(z + 2); fixed ⇔ z² + z − 1 = 0 ⇔ z = ½(−1 ± √5); ∞ ↦ 1 ≠ ∞. Consistency: T⁻¹ moves φ to φ − 1 = ½(−1 + √5) and −φ⁻¹ to −φ⁻¹ − 1 = −φ = ½(−1 − √5). The printed clause is true as printed; no correction candidate.

## 4. Target mathlib declarations (classifier of record, two runs, 2026-11-23T17:59Z: fifteen names, then three)

`cd <repo> && PYTHONDONTWRITEBYTECODE=1 /opt/homebrew/bin/python3 -I -B tools/ledger_names.py .lake/packages/mathlib <names>`:

```
MulAction.fixedBy	FOUND MulAction Mathlib/GroupTheory/GroupAction/Defs.lean:122
Matrix.SpecialLinearGroup.mapGL	FOUND Matrix.SpecialLinearGroup Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/Defs.lean:284
OnePoint.instGLAction	FOUND OnePoint Mathlib/Topology/Compactification/OnePoint/ProjectiveLine.lean:128
ModularGroup.T	FOUND ModularGroup Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:829
ModularGroup.coe_T	FOUND ModularGroup Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:839
Real.goldenRatio	FOUND Real Mathlib/NumberTheory/Real/GoldenRatio.lean:37
Real.sqrt	FOUND Real Mathlib/Analysis/Real/Sqrt.lean:112
OnePoint	FOUND _root_ Mathlib/Topology/Compactification/OnePoint/Basic.lean:55
Matrix.SpecialLinearGroup	FOUND Matrix Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:70
OnePoint.smul_some_eq_ite	FOUND OnePoint Mathlib/Topology/Compactification/OnePoint/ProjectiveLine.lean:151
OnePoint.smul_infty_eq_ite	FOUND OnePoint Mathlib/Topology/Compactification/OnePoint/ProjectiveLine.lean:142
Matrix.GeneralLinearGroup.fixpointPolynomial_aeval_eq_zero_iff	FOUND Matrix.GeneralLinearGroup Mathlib/Topology/Compactification/OnePoint/ProjectiveLine.lean:176
Matrix.SpecialLinearGroup.mapGL_coe_matrix	FOUND Matrix.SpecialLinearGroup Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/Defs.lean:297
Real.inv_goldenRatio	FOUND Real Mathlib/NumberTheory/Real/GoldenRatio.lean:48
Matrix.GeneralLinearGroup.fixpointPolynomial	FOUND Matrix.GeneralLinearGroup Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/FinTwo.lean:229
Matrix.det_fin_two_of	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean:814
Real.decidableEq	FOUND Real Mathlib/Data/Real/Basic.lean:524
Real.goldenConj	FOUND Real Mathlib/NumberTheory/Real/GoldenRatio.lean:40
```

In the statement: `MulAction.fixedBy`, `Matrix.SpecialLinearGroup.mapGL`, `OnePoint.instGLAction` (by instance), `OnePoint`, `Matrix.SpecialLinearGroup`, `ModularGroup.T`, `Real.goldenRatio`, `Real.sqrt`; in the definition of A: `Matrix.det_fin_two_of`. Proof route (for L, not binding): `OnePoint.smul_infty_eq_ite` (∞ ↦ a/c, c = 1 ≠ 0, so ∞ is not fixed), `Matrix.GeneralLinearGroup.fixpointPolynomial_aeval_eq_zero_iff` with `Matrix.GeneralLinearGroup.fixpointPolynomial` (finite fixed points = roots of c z² + (d − a) z − b, mathlib's own form of the step the V₃ reader found only in a docstring), `Matrix.SpecialLinearGroup.mapGL_coe_matrix`, `ModularGroup.coe_T`, `ModularGroup.coe_T_inv`, `Real.inv_goldenRatio` (φ⁻¹ = −ψ), `Real.goldenConj`; and the signed `RootAtlas.Cyclotomic.ra_095a_fixed_points` (the two quadratics' root sets) may be imported in `Solution.lean` to close the finite part. No name is NOT FOUND; nothing is `NEEDS-DEVELOPMENT`. Two unnamed objects, read from source: the coercion ℝ → `OnePoint ℝ` (`OnePoint.some`, `Topology/Compactification/OnePoint/Basic.lean`), and the coercion `SL(2, ℤ) → Matrix (Fin 2) (Fin 2) ℤ` (the subtype value).

## 5. Intended Lean statement

**In prose.** Let A be the printed integer matrix (2 1; 1 1), of determinant 1, in SL(2, ℤ), and T = (1 1; 0 1) mathlib's `ModularGroup.T`. (i) The set of points of ℝ ∪ {∞} fixed by A under the Möbius action is exactly {φ, −φ⁻¹}. (ii) T⁻¹AT has entries (1 1; 1 2), and the set of points of ℝ ∪ {∞} it fixes is exactly {½(−1 + √5), ½(−1 − √5)}. One theorem per matrix; ∞ is excluded by the set equality in each.

**Proposed signature** (the probe's text, byte for byte, except two docstring locus numerals changed at the M-2 repair, 3031 → 3032 — see the note under the probe line; `Challenge.lean` imports Mathlib only):

```lean
import Mathlib

open scoped MatrixGroups
open ModularGroup

namespace RootAtlas.FixedPoints

/-- The matrix A = (2 1; 1 1) of (9.3), an element of SL(2, ℤ) (det A = 2·1 − 1·1 = 1).
Locus: B1-PUB.md l. 3023 · pdf `e08954fc` p. 72. -/
def A : SL(2, ℤ) := ⟨!![2, 1; 1, 1], by rw [Matrix.det_fin_two_of]; norm_num⟩

/-- L:RA-095a-fp · (9.4), first pair: the boundary fixed points of A = (2 1; 1 1), acting on
ℝ ∪ {∞} by Möbius maps, are exactly {φ, −φ⁻¹}; ∞ is not among them.
Locus: B1-PUB.md l. 3026–3032 · pdf `e08954fc` p. 72. -/
theorem ra_095a_fp_A :
    MulAction.fixedBy (OnePoint ℝ) (Matrix.SpecialLinearGroup.mapGL ℝ A) =
      {((Real.goldenRatio : ℝ) : OnePoint ℝ), ((-Real.goldenRatio⁻¹ : ℝ) : OnePoint ℝ)} := by
  sorry

/-- L:RA-095a-fp · (9.4), second pair: T⁻¹AT is (1 1; 1 2) as printed in (9.3), and its
boundary fixed points are exactly {½(−1 + √5), ½(−1 − √5)}; ∞ is not among them.
Locus: B1-PUB.md l. 3022–3032 · pdf `e08954fc` p. 72. -/
theorem ra_095a_fp_conj :
    (↑(T⁻¹ * A * T) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 1; 1, 2] ∧
      MulAction.fixedBy (OnePoint ℝ) (Matrix.SpecialLinearGroup.mapGL ℝ (T⁻¹ * A * T)) =
        {(((-1 + Real.sqrt 5) / 2 : ℝ) : OnePoint ℝ),
          (((-1 - Real.sqrt 5) / 2 : ℝ) : OnePoint ℝ)} := by
  sorry

end RootAtlas.FixedPoints
```

Strength check against the print. *Not stronger:* each set equality is the printed pair and nothing more; the entry identity is (9.3)'s printed third display; the definition of A is (9.3)'s printed second display. *Not weaker:* the matrices are terms (A, and T⁻¹AT as the product), the action is the boundary action of a matrix (mathlib's, ∞ included), and the whole fixed set is stated — under any other (9.3) the statement would change, which is the V₃ reader's test (l. 80) that the Cyclotomic statement failed.

Probe: exit 0 at 2026-11-23T18:00:16Z — `lake env lean` on `units/FixedPoints/scratch/M/probe.lean`, two warnings, both "declaration uses `sorry`" (l. 15, l. 23); no error; the definition's determinant proof elaborates. Maximum resident set size 5613355008.

M-2 repair (2026-11-23T18:11:11Z): the block above differs from `scratch/M/probe.lean` only inside the docstrings of `ra_095a_fp_A` and `ra_095a_fp_conj` (their locus lines, l. 3026–3031 → l. 3026–3032 and l. 3022–3031 → l. 3022–3032); the statement text — everything outside comments and docstrings — is byte for byte the probed text (comment-stripped diff empty; the evidence is in `_UNIT-RA-FixedPoints.md` §"M-2 repair (RA-095a-fp)"). No re-probe in this pass (none permitted; a docstring numeral does not reach elaboration).

## 6. What the leg does not claim

- The other clauses of l. 3026–3027 — that the two matrices lie in one conjugacy class of PSL(2, ℤ), and both have trace 3 — and (9.2), (9.3) themselves: carried by `Cyclotomic`'s signed `ra_095a_lambda5`, `ra_095a_matrices`, `ra_095a_one_class`, `ra_095a_traces`. (This leg restates (9.3)'s third display only as the bridge from the term T⁻¹AT to the printed entries; it does not restate det T = det A = 1 beyond what the subtype of A carries.)
- The reading "a conjugacy invariant and a non-invariant cannot be one object" (l. 3033; the passage l. 3032–3034) — the interpretive leg RA-095b.
- (9.5), λ₅ = ε₅, which §9.1 poses and Theorem 9.1 asserts — RA-096, Cyclotomic's.
- The sentence placing φ as an endpoint of the axis of the trace-3 class that realizes the systole (l. 3012–3013, pointing to Remark 8.9) — another section's claim. The statement says φ is a boundary fixed point of the chosen A, which is what (9.4) prints; it does not say A's axis is the systolic one.
- The "it moves" sentence (l. 3018–3020: a conjugate γ carries the endpoint to γ(φ); an endpoint is not well defined until a representative is chosen): **not carried — a reading**. The two set equalities exhibit an instance of it (T⁻¹ carries {φ, −φ⁻¹} to the second pair), but the general equivariance fixedBy(γ⁻¹gγ) = γ⁻¹·fixedBy(g) is not stated.
- The sign invariance of §3 (fixedBy of −M equals that of M) is the reason the SL reading is the PSL object; it is not a clause of the page and not a clause of this leg.

## 7. Status

SPEC-DRAFT 2026-11-23T18:00:32Z
V1: V1-DRIFT 2026-11-23T18:08:46Z — locus only: the clause ends at l. 3032 ("respectively", l. 3031 blank), cited as l. 3031 at l. 10, 19, 39, 110, 118 (3031→3032) and l. 136 (3031–3034→3032–3034); statement, action (OnePoint.instGLAction via mapGL ℝ), whole fixedBy set, SL-lift = PSL object, def A, no hypotheses all the page's; true as printed; level not quantified; parse 0 Lean line(s) over 100 code points; reasoning _V1-RA-FixedPoints.md
M-2 REPAIR 2026-11-23T18:11:11Z — locus only, V₁'s reading confirmed at the frozen copy ("respectively" l. 3032, l. 3031 blank): the clause's end 3031 → 3032 at the header `locus:` (now also naming the dispatch block's 3018–3030 and why it differs), the §2 heading, the §2 prose, both §5 docstrings, and §6's passage 3031–3034 → 3032–3034; the statement text (everything outside comments and docstrings) is byte for byte unchanged (comment-stripped diff of the two §5 blocks empty), and the Lean line check reads 0 over 100 code points.
SPEC-DRAFT-2 2026-11-23T18:11:11Z
V1: V1-GREEN 2026-11-23T18:15:37Z — re-read after the M-2 repair, the whole spec against l. 3018–3032: A and T⁻¹AT as terms (def A = the printed (2 1; 1 1), l. 3023; the product with its printed entries, l. 3024); action OnePoint.instGLAction via mapGL ℝ, Möbius on ℝ ∪ {∞} with ∞; whole fixedBy set = the printed pair for each, ∞ excluded; SL lift = PSL object (−1 acts trivially); φ = Real.goldenRatio; no hypotheses; true as printed (exact check); locus ending at l. 3032 confirmed; not quantified over the level; parse 0 Lean line(s) over 100 code points; reasoning _V1-RA-FixedPoints.md §V₁-2
V2: V2-GREEN 2026-11-23T18:25:06Z — A is the printed (2 1; 1 1), T mathlib's (1 1; 0 1), T⁻¹AT a term with its printed entries; the whole fixedBy on OnePoint ℝ under mathlib's Möbius action instGLAction equals each printed pair respectively, ∞ excluded; SL lifts give the PSL object; no hypothesis; not quantified over the level; signed statement_sha256 4876a19a… (specs/_V2-RA-FixedPoints.md)
