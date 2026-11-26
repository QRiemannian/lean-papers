import Mathlib

/-!
# Unit RA-FixedPoints (`RootAtlas/FixedPoints`) — proofs

Proofs of the leg L:RA-095a-fp of the paper *The Root Atlas of the Modular Neighborhood*:
§9.1, equation (9.4), with the matrices of (9.3) and the boundary ∂ℍ = ℝ ∪ {∞} of l. 3018.
Served PDF prefix `e08954fc`; served source prefix `4467dd95`. The statements are those of
`RootAtlas/FixedPoints/Challenge.lean` (frozen, sha256 prefix `4876a19a`), restated here
byte for byte together with the definition `A` and every `open`; this file does not import
the Challenge. Imports: Mathlib only.

Route: the one printed — a boundary point z ≠ ∞ is fixed by a matrix (a b; c d) exactly when
c z² + (d − a) z − b = 0 (mathlib's `fixpointPolynomial_aeval_eq_zero_iff`), ∞ is fixed exactly
when c = 0 (`OnePoint.smul_infty_eq_self_iff`), and the two quadratics z² − z − 1 and
z² + z − 1 factor over ℝ with the printed roots.

Theorems proved: `ra_095a_fp_A`, `ra_095a_fp_conj`. Theorems OPEN: none.
-/

open scoped MatrixGroups
open ModularGroup

namespace RootAtlas.FixedPoints

/-- The matrix A = (2 1; 1 1) of (9.3), an element of SL(2, ℤ) (det A = 2·1 − 1·1 = 1).
Locus: B1-PUB.md l. 3023 · pdf `e08954fc` p. 72. -/
def A : SL(2, ℤ) := ⟨!![2, 1; 1, 1], by rw [Matrix.det_fin_two_of]; norm_num⟩

/-- ∞ is fixed by `mapGL ℝ M` exactly when the lower-left entry of `M` is zero. -/
lemma fp_infty_mem_iff (M : SL(2, ℤ)) :
    (OnePoint.infty : OnePoint ℝ) ∈ MulAction.fixedBy (OnePoint ℝ)
        (Matrix.SpecialLinearGroup.mapGL ℝ M) ↔
      (M : Matrix (Fin 2) (Fin 2) ℤ) 1 0 = 0 := by
  rw [MulAction.mem_fixedBy, OnePoint.smul_infty_eq_self_iff]
  simp [Matrix.SpecialLinearGroup.mapGL_coe_matrix]

/-- A finite point is fixed by `mapGL ℝ M` iff it is a root of c z² + (d − a) z − b. -/
lemma fp_coe_mem_iff (M : SL(2, ℤ)) (k : ℝ) :
    (k : OnePoint ℝ) ∈ MulAction.fixedBy (OnePoint ℝ) (Matrix.SpecialLinearGroup.mapGL ℝ M) ↔
      ((M : Matrix (Fin 2) (Fin 2) ℤ) 1 0 : ℝ) * k ^ 2 +
          (((M : Matrix (Fin 2) (Fin 2) ℤ) 1 1 : ℝ) - (M : Matrix (Fin 2) (Fin 2) ℤ) 0 0) * k -
        ((M : Matrix (Fin 2) (Fin 2) ℤ) 0 1 : ℝ) = 0 := by
  rw [MulAction.mem_fixedBy, ← Matrix.GeneralLinearGroup.fixpointPolynomial_aeval_eq_zero_iff]
  simp [Matrix.GeneralLinearGroup.fixpointPolynomial, Matrix.SpecialLinearGroup.mapGL_coe_matrix]

lemma fp_A_coe : (A : Matrix (Fin 2) (Fin 2) ℤ) = !![2, 1; 1, 1] := rfl

lemma fp_conj_coe : (↑(T⁻¹ * A * T) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 1; 1, 2] := by
  simp only [Matrix.SpecialLinearGroup.coe_mul, coe_T_inv, coe_T, fp_A_coe]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

/-- L:RA-095a-fp · (9.4), first pair: the boundary fixed points of A = (2 1; 1 1), acting on
ℝ ∪ {∞} by Möbius maps, are exactly {φ, −φ⁻¹}; ∞ is not among them.
Locus: §9.1, (9.3)–(9.4), B1-PUB.md l. 3026–3032 · pdf `e08954fc` p. 72. -/
theorem ra_095a_fp_A :
    MulAction.fixedBy (OnePoint ℝ) (Matrix.SpecialLinearGroup.mapGL ℝ A) =
      {((Real.goldenRatio : ℝ) : OnePoint ℝ), ((-Real.goldenRatio⁻¹ : ℝ) : OnePoint ℝ)} := by
  ext x
  induction x using OnePoint.rec with
  | infty =>
    rw [fp_infty_mem_iff, fp_A_coe]
    simp
  | coe k =>
    rw [fp_coe_mem_iff, fp_A_coe, Real.inv_goldenRatio, neg_neg]
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff, OnePoint.coe_eq_coe]
    have hfac : ((1 : ℤ) : ℝ) * k ^ 2 + (((1 : ℤ) : ℝ) - ((2 : ℤ) : ℝ)) * k - ((1 : ℤ) : ℝ) =
        (k - Real.goldenRatio) * (k - Real.goldenConj) := by
      have h5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
      push_cast
      linear_combination (1 / 4 : ℝ) * h5
    simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.empty_val', Matrix.cons_val_fin_one]
    rw [hfac, mul_eq_zero, sub_eq_zero, sub_eq_zero]

/-- L:RA-095a-fp · (9.4), second pair: T⁻¹AT is (1 1; 1 2) as printed in (9.3), and its
boundary fixed points are exactly {½(−1 + √5), ½(−1 − √5)}; ∞ is not among them.
Locus: §9.1, (9.3)–(9.4), B1-PUB.md l. 3022–3032 · pdf `e08954fc` p. 72. -/
theorem ra_095a_fp_conj :
    (↑(T⁻¹ * A * T) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 1; 1, 2] ∧
      MulAction.fixedBy (OnePoint ℝ) (Matrix.SpecialLinearGroup.mapGL ℝ (T⁻¹ * A * T)) =
        {(((-1 + Real.sqrt 5) / 2 : ℝ) : OnePoint ℝ),
          (((-1 - Real.sqrt 5) / 2 : ℝ) : OnePoint ℝ)} := by
  refine ⟨fp_conj_coe, ?_⟩
  ext x
  induction x using OnePoint.rec with
  | infty =>
    rw [fp_infty_mem_iff, fp_conj_coe]
    simp
  | coe k =>
    rw [fp_coe_mem_iff, fp_conj_coe]
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff, OnePoint.coe_eq_coe]
    have h5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
    have hfac : ((1 : ℤ) : ℝ) * k ^ 2 + (((2 : ℤ) : ℝ) - ((1 : ℤ) : ℝ)) * k - ((1 : ℤ) : ℝ) =
        (k - (-1 + Real.sqrt 5) / 2) * (k - (-1 - Real.sqrt 5) / 2) := by
      push_cast
      linear_combination (1 / 4 : ℝ) * h5
    simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.empty_val', Matrix.cons_val_fin_one]
    rw [hfac, mul_eq_zero, sub_eq_zero, sub_eq_zero]

end RootAtlas.FixedPoints
