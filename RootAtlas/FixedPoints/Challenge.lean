import Mathlib

/-!
# Unit RA-FixedPoints (`RootAtlas/FixedPoints`) — statements

Statement of the leg L:RA-095a-fp of the paper *The Root Atlas of the Modular Neighborhood*:
§9.1, equation (9.4), with the matrices of (9.3) and the boundary ∂ℍ = ℝ ∪ {∞} of l. 3018 —
the two matrices of (9.3), A = (2 1; 1 1) and T⁻¹AT = (1 1; 1 2), have the fixed-point pairs
{φ, −φ⁻¹} and {½(−1 + √5), ½(−1 − √5)} respectively. Served PDF sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (prefix `e08954fc`); served
source `B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`
(prefix `4467dd95`), read at its frozen copy
`atlas-lean/editions/B1-PUB-served-source-4467dd95.md` (byte-identical, line numbers unchanged).
The statement text is `specs/RA-095a-fp.md §5`.

This unit restates the clause signed in `RootAtlas.Cyclotomic` as `ra_095a_fixed_points` on the
page's object: the matrices themselves, as terms, and their action on `OnePoint ℝ`.

Conventions (the spec's):
* The matrices live in SL(2, ℤ): `T` is mathlib's `ModularGroup.T` = [[1, 1], [0, 1]]; `A` is
  the printed (2 1; 1 1) of (9.3), the one definition below; the second matrix is the product
  `T⁻¹ * A * T`, with its printed entries (1 1; 1 2) stated beside it.
* An SL(2, ℤ) lift acts on ∂ℍ = ℝ ∪ {∞} = `OnePoint ℝ` through
  `Matrix.SpecialLinearGroup.mapGL ℝ`, by mathlib's `OnePoint.instGLAction` — the Möbius action
  z ↦ (az + b)/(cz + d), ∞ included.
* The fixed-point set is the whole set `MulAction.fixedBy (OnePoint ℝ) g`, equated with the
  printed two-element set; ∞ is excluded by the equality.
* φ is `Real.goldenRatio` = ½(1 + √5); √5 is `Real.sqrt 5`.
* The PSL reading: the paper works in PSL(2, ℤ); M and −M act alike on the boundary (the scalar
  −1 fixes every line of ℝ²), so the fixed set of an SL lift is that of its PSL image.

Every proof here is `sorry`. The proofs live in `RootAtlas/FixedPoints/Solution.lean`.
-/

open scoped MatrixGroups
open ModularGroup

namespace RootAtlas.FixedPoints

/-- The matrix A = (2 1; 1 1) of (9.3), an element of SL(2, ℤ) (det A = 2·1 − 1·1 = 1).
Locus: B1-PUB.md l. 3023 · pdf `e08954fc` p. 72. -/
def A : SL(2, ℤ) := ⟨!![2, 1; 1, 1], by rw [Matrix.det_fin_two_of]; norm_num⟩

/-- L:RA-095a-fp · (9.4), first pair: the boundary fixed points of A = (2 1; 1 1), acting on
ℝ ∪ {∞} by Möbius maps, are exactly {φ, −φ⁻¹}; ∞ is not among them.
Locus: §9.1, (9.3)–(9.4), B1-PUB.md l. 3026–3032 · pdf `e08954fc` p. 72. -/
theorem ra_095a_fp_A :
    MulAction.fixedBy (OnePoint ℝ) (Matrix.SpecialLinearGroup.mapGL ℝ A) =
      {((Real.goldenRatio : ℝ) : OnePoint ℝ), ((-Real.goldenRatio⁻¹ : ℝ) : OnePoint ℝ)} := by
  sorry

/-- L:RA-095a-fp · (9.4), second pair: T⁻¹AT is (1 1; 1 2) as printed in (9.3), and its
boundary fixed points are exactly {½(−1 + √5), ½(−1 − √5)}; ∞ is not among them.
Locus: §9.1, (9.3)–(9.4), B1-PUB.md l. 3022–3032 · pdf `e08954fc` p. 72. -/
theorem ra_095a_fp_conj :
    (↑(T⁻¹ * A * T) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 1; 1, 2] ∧
      MulAction.fixedBy (OnePoint ℝ) (Matrix.SpecialLinearGroup.mapGL ℝ (T⁻¹ * A * T)) =
        {(((-1 + Real.sqrt 5) / 2 : ℝ) : OnePoint ℝ),
          (((-1 - Real.sqrt 5) / 2 : ℝ) : OnePoint ℝ)} := by
  sorry

end RootAtlas.FixedPoints
