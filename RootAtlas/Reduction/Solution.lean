import Mathlib

/-!
# Unit RA-Reduction (`RootAtlas/Reduction`) — proofs

Proofs of the six statements of `RootAtlas/Reduction/Challenge.lean` (legs L:RA-105a, L:RA-105b
of *The Root Atlas of the Modular Neighborhood*, Theorem 10.5 and the recursion (10.5); proved
beyond the agreed scope). This module does not import the Challenge: it restates the Challenge's
`open` line, namespace and six definitions byte for byte and carries each theorem under the
identical name and statement text; the `red_` lemmas are the proofs' own helpers and state
nothing of the paper. Imports: Mathlib only.

Status (proofs phase, part 1): PROVED — `ra_105a_trace_pow`, `ra_105b_finite`,
`ra_105b_count_two`, `ra_105b_form_classes_finite`, `ra_105b_total_finite`, `ra_105b_le_total`.
PENDING: none.

Routes, in brief:
* (10.5): g² = (tr g) g − 1 (Cayley–Hamilton, by entries), so g^(k+2) = (tr g) g^(k+1) − g^k and
  the traces follow the recursion by two-step induction.
* The fixed-point form φ(g) = (g₁₀, g₁₁ − g₀₀, −g₀₁) of (3.3), of value det(v | g v) at v, has
  discriminant (tr g)² − 4; conjugation by γ is the substitution by γ (a ring identity), and
  (tr g, φ(g)) determines g.
* Reduction of forms (the cited finiteness, built here): minimise |A| over the proper class, shear
  to |B| ≤ |A|, and the quarter turn forbids |C| < |A|; for a non-square discriminant D
  (t² − 4 with t = 0, 1 or t ≥ 3) a reduced form lies in the box [−(D² + |D|), D² + |D|]³.
  Hence every PSL class at trace value t ≠ 2 is the image of an element of an explicit finite set.
* t = 2: every element of trace ±2 has its image conjugate to that of some Tⁿ (lemmas copied from
  `RootAtlas/Parabolic/Solution.lean`, each naming its line); [1] = [S²] and [Tⁿ] (|n| ≥ 2) are
  proper powers, [T] and [T⁻¹] are primitive and distinct.
-/

open scoped MatrixGroups

namespace RootAtlas.Reduction

/-- L:RA-105a · (10.5): x₀ = 2, x₁ = s, x_k = s·x_{k−1} − x_{k−2} (k ≥ 2); `powTrace s k` is
p_k(s) = x_k. Locus: B1-PUB.md l. 3363–3366 · pdf `e08954fc` p. 80. -/
def powTrace (s : ℤ) : ℕ → ℤ
  | 0 => 2
  | 1 => s
  | k + 2 => s * powTrace s (k + 1) - powTrace s k

/-- L:RA-105b · The classes of PSL(2, ℤ) at trace value t: some determinant-one lift has trace t
or −t. Loci: B1-PUB.md l. 27–28 (X(1), its classes, their traces), l. 446–448 (t ≥ 0) ·
pdf `e08954fc`. -/
def classesOfTrace (t : ℕ) : Set (ConjClasses PSL(2, ℤ)) :=
  {c | ∃ g : SL(2, ℤ), ConjClasses.mk (QuotientGroup.mk g : PSL(2, ℤ)) = c ∧
    (Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ) = t ∨
      Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ) = -t)}

/-- L:RA-105b · The primitive classes at trace value t: no element of the class is a proper
power (exponent k ≥ 2) of another element. Locus: B1-PUB.md l. 3338, l. 3351 ·
pdf `e08954fc` p. 79. -/
def primitiveClassesOfTrace (t : ℕ) : Set (ConjClasses PSL(2, ℤ)) :=
  {c | c ∈ classesOfTrace t ∧ ∀ x : PSL(2, ℤ), ConjClasses.mk x = c →
    ¬ ∃ y : PSL(2, ℤ), y ≠ x ∧ ∃ k : ℕ, 2 ≤ k ∧ y ^ k = x}

/-- L:RA-105b · The integral binary quadratic form A x² + B x y + C y², written as the triple
(A, B, C). Loci: B1-PUB.md l. 743–750 (§3.1, the form (3.3) of discriminant t² − 4),
l. 3356–3357 · pdf `e08954fc`. -/
def formEval (f : ℤ × ℤ × ℤ) (x y : ℤ) : ℤ :=
  f.1 * x ^ 2 + f.2.1 * x * y + f.2.2 * y ^ 2

/-- L:RA-105b · The discriminant B² − 4AC of the form (A, B, C). Locus: B1-PUB.md l. 748 ·
pdf `e08954fc`. -/
def formDisc (f : ℤ × ℤ × ℤ) : ℤ :=
  f.2.1 ^ 2 - 4 * f.1 * f.2.2

/-- L:RA-105b · Proper (SL(2, ℤ)) equivalence: f' is f after the substitution (x, y) ↦ γ (x, y).
Locus: B1-PUB.md l. 3356 (classes of binary quadratic forms), l. 748–749 · pdf `e08954fc`. -/
def FormEquiv (f f' : ℤ × ℤ × ℤ) : Prop :=
  ∃ γ : SL(2, ℤ), ∀ x y : ℤ,
    formEval f' x y = formEval f (γ 0 0 * x + γ 0 1 * y) (γ 1 0 * x + γ 1 1 * y)

/-! ## The in-unit development (helpers; each states nothing of the paper) -/

section RedAux
open Matrix Matrix.SpecialLinearGroup

/-- det = 1 read on the entries. -/
lemma red_det (g : SL(2, ℤ)) : g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := by
  have := g.2
  rwa [Matrix.det_fin_two] at this

/-! ### RA-105a: the Cayley–Hamilton recursion -/

lemma red_mul_self (g : SL(2, ℤ)) :
    (g : Matrix (Fin 2) (Fin 2) ℤ) * (g : Matrix (Fin 2) (Fin 2) ℤ) =
      Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ) • (g : Matrix (Fin 2) (Fin 2) ℤ) - 1 := by
  have hd := red_det g
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp only [Matrix.mul_apply, Fin.sum_univ_two, Matrix.trace_fin_two, Matrix.sub_apply,
      Matrix.smul_apply, smul_eq_mul, Matrix.one_apply] <;> (try simp) <;>
    first | ring1 | linear_combination (-1 : ℤ) * hd

lemma red_pow_add_two (g : SL(2, ℤ)) (k : ℕ) :
    ((g ^ (k + 2) : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) =
      Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ) •
          ((g ^ (k + 1) : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) -
        ((g ^ k : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) := by
  rw [coe_pow, coe_pow, coe_pow]
  calc (g : Matrix (Fin 2) (Fin 2) ℤ) ^ (k + 2)
      = (g : Matrix (Fin 2) (Fin 2) ℤ) ^ k *
          ((g : Matrix (Fin 2) (Fin 2) ℤ) * (g : Matrix (Fin 2) (Fin 2) ℤ)) := by
        rw [pow_add, sq]
    _ = _ := by rw [red_mul_self, Matrix.mul_sub, Matrix.mul_smul, mul_one, pow_succ]

lemma red_trace_pow_pair (g : SL(2, ℤ)) (k : ℕ) :
    Matrix.trace ((g ^ k : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) =
        powTrace (Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ)) k ∧
      Matrix.trace ((g ^ (k + 1) : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) =
        powTrace (Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ)) (k + 1) := by
  induction k with
  | zero => constructor <;> simp [powTrace]
  | succ k ih =>
    refine ⟨ih.2, ?_⟩
    rw [show k + 1 + 1 = k + 2 from rfl, red_pow_add_two, Matrix.trace_sub, Matrix.trace_smul,
      ih.1, ih.2, smul_eq_mul]
    rfl

/-! ### Forms: proper equivalence, the two moves, the reduction -/

lemma red_formEquiv_refl (f : ℤ × ℤ × ℤ) : FormEquiv f f :=
  ⟨1, fun x y => by simp⟩

lemma red_formEquiv_trans {f f' f'' : ℤ × ℤ × ℤ} (h1 : FormEquiv f f') (h2 : FormEquiv f' f'') :
    FormEquiv f f'' := by
  obtain ⟨γ, hγ⟩ := h1
  obtain ⟨δ, hδ⟩ := h2
  refine ⟨γ * δ, fun x y => ?_⟩
  rw [hδ, hγ]
  congr 1 <;> simp only [coe_mul, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

/-- The shear (x, y) ↦ (x + m y, y). -/
def red_shear (m : ℤ) : SL(2, ℤ) := ⟨!![1, m; 0, 1], by simp [Matrix.det_fin_two_of]⟩

/-- The quarter turn (x, y) ↦ (−y, x). -/
def red_turn : SL(2, ℤ) := ⟨!![0, -1; 1, 0], by simp [Matrix.det_fin_two_of]⟩

lemma red_shift (f : ℤ × ℤ × ℤ) (m : ℤ) :
    FormEquiv f (f.1, f.2.1 + 2 * f.1 * m, f.1 * m ^ 2 + f.2.1 * m + f.2.2) := by
  refine ⟨red_shear m, fun x y => ?_⟩
  simp [formEval, red_shear]
  ring

lemma red_swap (f : ℤ × ℤ × ℤ) : FormEquiv f (f.2.2, -f.2.1, f.1) := by
  refine ⟨red_turn, fun x y => ?_⟩
  simp [formEval, red_turn]
  ring

lemma red_exists_small_B (A B : ℤ) (hA : A ≠ 0) : ∃ m : ℤ, |B + 2 * A * m| ≤ |A| := by
  have h2A : 2 * A ≠ 0 := by omega
  have hr0 : 0 ≤ B % (2 * A) := Int.emod_nonneg _ h2A
  have hr1 : B % (2 * A) < |2 * A| := by
    rw [Int.abs_eq_natAbs]; exact Int.emod_lt B h2A
  have hdiv : 2 * A * (B / (2 * A)) + B % (2 * A) = B := Int.mul_ediv_add_emod B (2 * A)
  set q := B / (2 * A)
  set r := B % (2 * A)
  rcases lt_or_gt_of_ne hA with hneg | hpos
  · rw [abs_of_neg hneg]
    rw [abs_of_neg (by omega)] at hr1
    by_cases hr : r ≤ -A
    · refine ⟨-q, ?_⟩
      have : B + 2 * A * -q = r := by linear_combination -hdiv
      rw [this, abs_le]; constructor <;> linarith
    · refine ⟨-q + 1, ?_⟩
      have : B + 2 * A * (-q + 1) = r + 2 * A := by linear_combination -hdiv
      rw [this, abs_le]; constructor <;> linarith
  · rw [abs_of_pos hpos]
    rw [abs_of_pos (by omega)] at hr1
    by_cases hr : r ≤ A
    · refine ⟨-q, ?_⟩
      have : B + 2 * A * -q = r := by linear_combination -hdiv
      rw [this, abs_le]; constructor <;> linarith
    · refine ⟨-q - 1, ?_⟩
      have : B + 2 * A * (-q - 1) = r - 2 * A := by linear_combination -hdiv
      rw [this, abs_le]; constructor <;> linarith

/-- Reduction: a form of non-square discriminant is properly equivalent to one with
|B| ≤ |A| ≤ |C| and the same discriminant (minimise |A|, shift, then the turn). -/
lemma red_reduce (f : ℤ × ℤ × ℤ) (hD : ∀ n : ℤ, n ^ 2 ≠ formDisc f) :
    ∃ f' : ℤ × ℤ × ℤ, FormEquiv f f' ∧ |f'.2.1| ≤ |f'.1| ∧ |f'.1| ≤ |f'.2.2| ∧
      formDisc f' = formDisc f := by
  classical
  have hex : ∃ n : ℕ, ∃ f' : ℤ × ℤ × ℤ,
      FormEquiv f f' ∧ formDisc f' = formDisc f ∧ f'.1.natAbs = n :=
    ⟨_, f, red_formEquiv_refl f, rfl, rfl⟩
  obtain ⟨f1, hf1, hd1, hn1⟩ := Nat.find_spec hex
  have hA : f1.1 ≠ 0 := by
    intro h0
    apply hD f1.2.1
    rw [← hd1]
    simp [formDisc, h0]
  obtain ⟨m, hm⟩ := red_exists_small_B f1.1 f1.2.1 hA
  obtain ⟨f2, hf2eq⟩ : ∃ f2 : ℤ × ℤ × ℤ,
      f2 = (f1.1, f1.2.1 + 2 * f1.1 * m, f1.1 * m ^ 2 + f1.2.1 * m + f1.2.2) := ⟨_, rfl⟩
  have hf2 : FormEquiv f f2 := by rw [hf2eq]; exact red_formEquiv_trans hf1 (red_shift f1 m)
  have hd2 : formDisc f2 = formDisc f := by
    rw [← hd1, hf2eq]; simp only [formDisc]; ring
  have h21 : f2.1 = f1.1 := by rw [hf2eq]
  have h22 : f2.2.1 = f1.2.1 + 2 * f1.1 * m := by rw [hf2eq]
  refine ⟨f2, hf2, by rw [h21, h22]; exact hm, ?_, hd2⟩
  by_contra hlt
  push Not at hlt
  have hf3 : FormEquiv f (f2.2.2, -f2.2.1, f2.1) := red_formEquiv_trans hf2 (red_swap f2)
  have hd3 : formDisc (f2.2.2, -f2.2.1, f2.1) = formDisc f := by
    rw [← hd2]; simp only [formDisc]; ring
  have hmin := Nat.find_min' hex ⟨_, hf3, hd3, rfl⟩
  rw [Int.abs_eq_natAbs, Int.abs_eq_natAbs, h21] at hlt
  have hlt' : f2.2.2.natAbs < f1.1.natAbs := by exact_mod_cast hlt
  simp only at hmin
  omega

lemma red_reduced_bound (A B C D : ℤ) (hD : B ^ 2 - 4 * A * C = D) (hsq : ∀ n : ℤ, n ^ 2 ≠ D)
    (hBA : |B| ≤ |A|) (hAC : |A| ≤ |C|) :
    |A| ≤ |D| ∧ |B| ≤ |D| ∧ |C| ≤ D ^ 2 + |D| := by
  have hA0 : A ≠ 0 := by
    rintro rfl
    exact hsq B (by rw [← hD]; ring)
  have haA : 1 ≤ |A| := Int.one_le_abs hA0
  have hB2 : B ^ 2 ≤ A ^ 2 := by
    rw [← sq_abs B, ← sq_abs A]
    nlinarith [abs_nonneg B]
  have hAC2 : A ^ 2 ≤ |A * C| := by
    rw [abs_mul, ← sq_abs A, sq]
    exact mul_le_mul_of_nonneg_left hAC (abs_nonneg A)
  have hA2 : A ^ 2 ≤ |D| := by
    rcases le_or_gt 0 (A * C) with h | h
    · rw [abs_of_nonneg h] at hAC2
      rw [abs_of_nonpos (by nlinarith)]
      nlinarith
    · rw [abs_of_neg h] at hAC2
      rw [abs_of_nonneg (by nlinarith)]
      nlinarith
  have hAA : |A| ≤ A ^ 2 := by
    rw [← sq_abs A, sq]
    nlinarith
  have hD1 : 1 ≤ |D| := by nlinarith
  have hDD : |D| ≤ D ^ 2 := by
    rw [← sq_abs D, sq]
    nlinarith
  refine ⟨by linarith, by linarith, ?_⟩
  have hC1 : |C| ≤ |A * C| := by
    rw [abs_mul]
    nlinarith [abs_nonneg C]
  have h4 : 4 * |A * C| = |B ^ 2 - D| := by
    rw [← hD, show B ^ 2 - (B ^ 2 - 4 * A * C) = 4 * (A * C) by ring, abs_mul]
    norm_num
  have h5 : |B ^ 2 - D| ≤ B ^ 2 + |D| := by
    rw [abs_le]
    constructor <;> linarith [neg_abs_le D, le_abs_self D, sq_nonneg B]
  have h6 : 0 ≤ |A * C| := abs_nonneg _
  linarith

lemma red_not_sq (t : ℕ) (ht : t ≠ 2) (n : ℤ) : n ^ 2 ≠ (t : ℤ) ^ 2 - 4 := by
  intro h
  rcases (show t = 0 ∨ t = 1 ∨ 3 ≤ t by omega) with rfl | rfl | ht3
  · push_cast at h
    nlinarith [sq_nonneg n]
  · push_cast at h
    nlinarith [sq_nonneg n]
  · have ht3' : (3 : ℤ) ≤ t := by exact_mod_cast ht3
    have habs : |n| ^ 2 = (t : ℤ) ^ 2 - 4 := by rw [sq_abs]; exact h
    have h1 : |n| < t := by
      by_contra hc
      push Not at hc
      nlinarith [abs_nonneg n]
    have h2 : (t : ℤ) - 1 < |n| := by
      by_contra hc
      push Not at hc
      nlinarith [abs_nonneg n]
    omega

/-- The reduced forms of discriminant t² − 4 (t ≠ 2) lie in a box. -/
lemma red_form_box (t : ℕ) (ht : t ≠ 2) :
    ∃ F : Finset (ℤ × ℤ × ℤ), ∀ f : ℤ × ℤ × ℤ, formDisc f = (t : ℤ) ^ 2 - 4 →
      ∃ f' ∈ F, FormEquiv f f' := by
  refine ⟨Finset.Icc (-(((t : ℤ) ^ 2 - 4) ^ 2 + |(t : ℤ) ^ 2 - 4|))
      (((t : ℤ) ^ 2 - 4) ^ 2 + |(t : ℤ) ^ 2 - 4|) ×ˢ
    Finset.Icc (-(((t : ℤ) ^ 2 - 4) ^ 2 + |(t : ℤ) ^ 2 - 4|))
      (((t : ℤ) ^ 2 - 4) ^ 2 + |(t : ℤ) ^ 2 - 4|) ×ˢ
    Finset.Icc (-(((t : ℤ) ^ 2 - 4) ^ 2 + |(t : ℤ) ^ 2 - 4|))
      (((t : ℤ) ^ 2 - 4) ^ 2 + |(t : ℤ) ^ 2 - 4|), fun f hf => ?_⟩
  obtain ⟨f', hf', hBA, hAC, hd'⟩ := red_reduce f (by rw [hf]; exact red_not_sq t ht)
  obtain ⟨h1, h2, h3⟩ := red_reduced_bound f'.1 f'.2.1 f'.2.2 ((t : ℤ) ^ 2 - 4)
    (by rw [← hf, ← hd']; rfl) (red_not_sq t ht) hBA hAC
  refine ⟨f', ?_, hf'⟩
  have hN : |(t : ℤ) ^ 2 - 4| ≤ ((t : ℤ) ^ 2 - 4) ^ 2 + |(t : ℤ) ^ 2 - 4| := by
    nlinarith [sq_nonneg ((t : ℤ) ^ 2 - 4)]
  simp only [Finset.mem_product, Finset.mem_Icc]
  exact ⟨abs_le.mp (h1.trans hN), abs_le.mp (h2.trans hN), abs_le.mp h3⟩

/-! ### The bridge: the fixed-point form φ(g) = (c, d − a, −b) of (3.3) -/

/-- φ(g) = (g₁₀, g₁₁ − g₀₀, −g₀₁); its value at v is det(v | g v). -/
def red_phi (g : SL(2, ℤ)) : ℤ × ℤ × ℤ := (g 1 0, g 1 1 - g 0 0, -g 0 1)

lemma red_phi_disc (g : SL(2, ℤ)) :
    formDisc (red_phi g) = Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ) ^ 2 - 4 := by
  have hd := red_det g
  simp only [formDisc, red_phi, Matrix.trace_fin_two]
  linear_combination (-4 : ℤ) * hd

lemma red_coe_inv (g : SL(2, ℤ)) :
    (↑(g⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![g 1 1, -g 0 1; -g 1 0, g 0 0] := by
  rw [coe_inv, adjugate_fin_two]

/-- Conjugation acts on φ as the substitution by the conjugator (a ring identity). -/
lemma red_phi_conj (g γ : SL(2, ℤ)) (x y : ℤ) :
    formEval (red_phi (γ⁻¹ * g * γ)) x y =
      formEval (red_phi g) (γ 0 0 * x + γ 0 1 * y) (γ 1 0 * x + γ 1 1 * y) := by
  have h : ∀ i j, (γ⁻¹ * g * γ) i j = ((↑(γ⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) *
      (g : Matrix (Fin 2) (Fin 2) ℤ) * (γ : Matrix (Fin 2) (Fin 2) ℤ)) i j := by
    intro i j; rw [coe_mul, coe_mul]
  simp only [red_phi, formEval, h, red_coe_inv, Matrix.mul_apply, Fin.sum_univ_two]
  simp
  ring

lemma red_formEval_ext {f f' : ℤ × ℤ × ℤ} (h : ∀ x y, formEval f x y = formEval f' x y) :
    f = f' := by
  have h10 := h 1 0
  have h01 := h 0 1
  have h11 := h 1 1
  simp only [formEval] at h10 h01 h11
  obtain ⟨A, B, C⟩ := f
  obtain ⟨A', B', C'⟩ := f'
  simp only at h10 h01 h11
  have hA : A = A' := by linarith
  have hC : C = C' := by linarith
  have hB : B = B' := by linarith
  rw [hA, hB, hC]

lemma red_phi_inj {g h : SL(2, ℤ)}
    (ht : Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ) = Matrix.trace (h : Matrix (Fin 2) (Fin 2) ℤ))
    (hp : red_phi g = red_phi h) : g = h := by
  simp only [red_phi, Prod.mk.injEq] at hp
  obtain ⟨h1, h2, h3⟩ := hp
  rw [Matrix.trace_fin_two, Matrix.trace_fin_two] at ht
  have e00 : g 0 0 = h 0 0 := by linarith
  have e11 : g 1 1 = h 1 1 := by linarith
  have e01 : g 0 1 = h 0 1 := by linarith
  apply Subtype.ext
  ext i j
  fin_cases i <;> fin_cases j
  · exact e00
  · exact e01
  · exact h1
  · exact e11

lemma red_trace_conj (g γ : SL(2, ℤ)) :
    Matrix.trace ((γ⁻¹ * g * γ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) =
      Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ) := by
  rw [coe_mul, coe_mul, Matrix.trace_mul_comm, ← Matrix.mul_assoc, ← coe_mul, mul_inv_cancel,
    Matrix.SpecialLinearGroup.coe_one, Matrix.one_mul]

/-- For t ≠ 2 the classes of PSL(2, ℤ) at trace value t are finitely many. -/
lemma red_classes_finite (t : ℕ) (ht : t ≠ 2) : (classesOfTrace t).Finite := by
  obtain ⟨F, hF⟩ := red_form_box t ht
  let S : Set (SL(2, ℤ)) := {h | (Matrix.trace (h : Matrix (Fin 2) (Fin 2) ℤ) = t ∨
      Matrix.trace (h : Matrix (Fin 2) (Fin 2) ℤ) = -t) ∧ red_phi h ∈ (F : Set (ℤ × ℤ × ℤ))}
  have hS : S.Finite := by
    have himg : (fun h : SL(2, ℤ) => (Matrix.trace (h : Matrix (Fin 2) (Fin 2) ℤ), red_phi h)) '' S
        ⊆ ({(t : ℤ), -(t : ℤ)} : Set ℤ) ×ˢ (F : Set (ℤ × ℤ × ℤ)) := by
      rintro _ ⟨h, ⟨htr, hF'⟩, rfl⟩
      refine ⟨?_, hF'⟩
      rcases htr with e | e
      · exact Or.inl e
      · exact Or.inr e
    refine Set.Finite.of_finite_image ((((Set.toFinite _).prod F.finite_toSet)).subset himg) ?_
    intro a _ b _ hab
    simp only [Prod.mk.injEq] at hab
    exact red_phi_inj hab.1 hab.2
  refine (hS.image (fun h => ConjClasses.mk (QuotientGroup.mk h : PSL(2, ℤ)))).subset ?_
  rintro c ⟨g, rfl, htr⟩
  have hdisc : formDisc (red_phi g) = (t : ℤ) ^ 2 - 4 := by
    rw [red_phi_disc]
    rcases htr with e | e <;> rw [e]
    ring
  obtain ⟨f', hf'F, γ, hγ⟩ := hF _ hdisc
  have hf' : red_phi (γ⁻¹ * g * γ) = f' :=
    red_formEval_ext (fun x y => by rw [red_phi_conj, hγ])
  refine ⟨γ⁻¹ * g * γ, ⟨?_, by rw [hf']; exact hf'F⟩, ?_⟩
  · rw [red_trace_conj]; exact htr
  · apply ConjClasses.mk_eq_mk_iff_isConj.mpr
    apply (QuotientGroup.mk' _).map_isConj
    apply IsConj.symm
    rw [isConj_iff]
    exact ⟨γ⁻¹, by rw [inv_inv]⟩

end RedAux

/-! ### The parabolic value t = 2 — lemmas copied from `RootAtlas/Parabolic/Solution.lean`
(each names its source line; renamed `red_par_…`, statements and proofs unchanged unless
marked "adapted") -/

section RedPar
open Matrix Matrix.SpecialLinearGroup ModularGroup

/-- Copied from `RootAtlas/Parabolic/Solution.lean` l. 49 (`ra_aux_mk_eq_iff`), specialised
to ℤ. -/
lemma red_par_mk_eq_iff (a b : SL(2, ℤ)) :
    (QuotientGroup.mk a : PSL(2, ℤ)) = QuotientGroup.mk b ↔ b = a ∨ b = -a := by
  rw [QuotientGroup.eq, mem_center_iff]
  constructor
  · rintro ⟨r, hr, hra⟩
    simp only [Fintype.card_fin] at hr
    have hr' : r = 1 ∨ r = -1 := mul_self_eq_one_iff.mp (by rw [← sq]; exact hr)
    rcases hr' with rfl | rfl
    · left
      have : a⁻¹ * b = 1 := Subtype.ext (by rw [← hra]; simp)
      exact (inv_mul_eq_one.mp this).symm
    · right
      have : a⁻¹ * b = -1 := Subtype.ext (by
        rw [← hra]; ext i j; fin_cases i <;> fin_cases j <;> simp)
      rw [inv_mul_eq_iff_eq_mul] at this
      rw [this, mul_neg_one]
  · rintro (rfl | rfl)
    · exact ⟨1, by simp, by simp⟩
    · refine ⟨-1, by norm_num, ?_⟩
      rw [inv_mul_eq_iff_eq_mul.mpr (mul_neg_one a).symm]
      ext i j; fin_cases i <;> fin_cases j <;> simp

/-- Copied from `RootAtlas/Parabolic/Solution.lean` l. 71 (`ra_aux_mk_neg`), specialised to ℤ. -/
lemma red_par_mk_neg (a : SL(2, ℤ)) :
    (QuotientGroup.mk (-a) : PSL(2, ℤ)) = QuotientGroup.mk a :=
  (red_par_mk_eq_iff _ _).mpr (Or.inr (neg_neg a).symm)

/-- Copied from `RootAtlas/Parabolic/Solution.lean` l. 76 (`ra_aux_isConj_mk`), specialised
to ℤ. -/
lemma red_par_isConj_mk (a b : SL(2, ℤ)) :
    IsConj (QuotientGroup.mk a : PSL(2, ℤ)) (QuotientGroup.mk b) ↔
      ∃ g : SL(2, ℤ), g * a * g⁻¹ = b ∨ g * a * g⁻¹ = -b := by
  rw [isConj_iff]
  constructor
  · rintro ⟨c, hc⟩
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective c
    rw [← QuotientGroup.mk_inv, ← QuotientGroup.mk_mul, ← QuotientGroup.mk_mul,
      red_par_mk_eq_iff] at hc
    refine ⟨g, ?_⟩
    rcases hc with h | h
    · exact Or.inl h.symm
    · exact Or.inr (by rw [h, neg_neg])
  · rintro ⟨g, h⟩
    refine ⟨QuotientGroup.mk g, ?_⟩
    rw [← QuotientGroup.mk_inv, ← QuotientGroup.mk_mul, ← QuotientGroup.mk_mul,
      red_par_mk_eq_iff]
    rcases h with h | h
    · exact Or.inl h.symm
    · exact Or.inr (by rw [h, neg_neg])

/-- Copied from `RootAtlas/Parabolic/Solution.lean` l. 97 (`ra_aux_isConj_map`), specialised
to ℤ. -/
lemma red_par_isConj_map {a b : SL(2, ℤ)} (h : IsConj a b) :
    IsConj (QuotientGroup.mk a : PSL(2, ℤ)) (QuotientGroup.mk b) :=
  (QuotientGroup.mk' _).map_isConj h

/-- Copied from `RootAtlas/Parabolic/Solution.lean` l. 102 (`ra_aux_conj_formula`),
specialised to ℤ (the det and inverse helpers replaced by this file's `red_det`, `red_coe_inv`). -/
lemma red_par_conj_formula (g : SL(2, ℤ)) (s : ℤ) :
    (g : Matrix (Fin 2) (Fin 2) ℤ) * !![1, s; 0, 1] * (↑(g⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) =
      !![1 - g 0 0 * g 1 0 * s, g 0 0 ^ 2 * s; -(g 1 0 ^ 2 * s), 1 + g 0 0 * g 1 0 * s] := by
  have hd := red_det g
  rw [red_coe_inv, Matrix.eta_fin_two (g : Matrix (Fin 2) (Fin 2) ℤ)]
  simp only [Matrix.mul_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> first | ring1 | linear_combination hd

/-- Copied from `RootAtlas/Parabolic/Solution.lean` l. 124 (`ra_103_eq_10_2`), its l. 115
(`ra_103_conj_formula`) inlined. -/
lemma red_par_eq_10_2 (g : SL(2, ℤ)) {n m : ℤ} (hn : n ≠ 0)
    (h : g * T ^ n * g⁻¹ = T ^ m) : m = n := by
  have hf : (↑(g * T ^ n * g⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) =
      !![1 - g 0 0 * g 1 0 * n, g 0 0 ^ 2 * n; -(g 1 0 ^ 2 * n), 1 + g 0 0 * g 1 0 * n] := by
    rw [coe_mul, coe_mul, coe_T_zpow]
    exact red_par_conj_formula g n
  rw [h, coe_T_zpow] at hf
  have h10 := congrFun (congrFun hf 1) 0
  have h01 := congrFun (congrFun hf 0) 1
  simp at h10 h01
  have hc : g 1 0 = 0 := by
    rcases h10 with h | h
    · exact h
    · exact absurd h hn
  have hd := red_det g
  rw [hc, mul_zero, sub_zero] at hd
  have ha : g 0 0 ^ 2 = 1 := by
    rcases Int.eq_one_or_neg_one_of_mul_eq_one hd with h | h <;> rw [h] <;> norm_num
  rw [h01, ha, one_mul]

/-- Copied from `RootAtlas/Parabolic/Solution.lean` l. 144 (`ra_103_ne_neg`), its l. 115
inlined. -/
lemma red_par_ne_neg (g : SL(2, ℤ)) (n m : ℤ) : g * T ^ n * g⁻¹ ≠ -(T ^ m) := by
  intro h
  have hf : (↑(g * T ^ n * g⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) =
      !![1 - g 0 0 * g 1 0 * n, g 0 0 ^ 2 * n; -(g 1 0 ^ 2 * n), 1 + g 0 0 * g 1 0 * n] := by
    rw [coe_mul, coe_mul, coe_T_zpow]
    exact red_par_conj_formula g n
  rw [h, coe_neg, coe_T_zpow] at hf
  have h00 := congrFun (congrFun hf 0) 0
  have h11 := congrFun (congrFun hf 1) 1
  simp at h00 h11
  linarith

/-- Copied from `RootAtlas/Parabolic/Solution.lean` l. 179 (`ra_103_T_not_isConj_inv`) with its
l. 166 (`ra_103_isConj_iff`, the forward arm) inlined; adapted to the zpow forms T¹, T⁻¹. -/
lemma red_par_not_isConj :
    ¬ IsConj (QuotientGroup.mk (T ^ (1 : ℤ)) : PSL(2, ℤ)) (QuotientGroup.mk (T ^ (-1 : ℤ))) := by
  intro h
  obtain ⟨g, hg | hg⟩ := (red_par_isConj_mk _ _).mp h
  · have := red_par_eq_10_2 g one_ne_zero hg
    norm_num at this
  · exact red_par_ne_neg g 1 (-1) hg

/-- Copied from `RootAtlas/Parabolic/Solution.lean` l. 242 (`ra_aux_U`), specialised to ℤ. -/
def red_par_U (s : ℤ) : SL(2, ℤ) :=
  ⟨!![1, s; 0, 1], by simp [Matrix.det_fin_two_of]⟩

/-- Copied from `RootAtlas/Parabolic/Solution.lean` l. 245 (`ra_aux_U_coe`). -/
lemma red_par_U_coe (s : ℤ) :
    (red_par_U s : Matrix (Fin 2) (Fin 2) ℤ) = !![1, s; 0, 1] := rfl

/-- Copied from `RootAtlas/Parabolic/Solution.lean` l. 248 (`ra_aux_T_zpow_eq`). -/
lemma red_par_T_zpow_eq (n : ℤ) : (T ^ n : SL(2, ℤ)) = red_par_U n :=
  Subtype.ext (coe_T_zpow n)

/-- Copied from `RootAtlas/Parabolic/Solution.lean` l. 253 (`ra_aux_conj_upper`), specialised
to ℤ. -/
lemma red_par_conj_upper (g : SL(2, ℤ)) (p q u v : ℤ)
    (htr : g 0 0 + g 1 1 = 2) (h1 : (g 0 0 - 1) * p + g 0 1 * q = 0)
    (h2 : g 1 0 * p + (g 1 1 - 1) * q = 0) (huv : p * u + q * v = 1) :
    ∃ s : ℤ, IsConj (red_par_U s) g := by
  let γ : SL(2, ℤ) := ⟨!![p, -v; q, u], by
    simp only [Matrix.det_fin_two_of]; linear_combination huv⟩
  refine ⟨u * (g 0 1 * u - g 0 0 * v) + v * (g 1 1 * u - g 1 0 * v), ?_⟩
  rw [isConj_iff]
  refine ⟨γ, ?_⟩
  have key : γ⁻¹ * g * γ =
      red_par_U (u * (g 0 1 * u - g 0 0 * v) + v * (g 1 1 * u - g 1 0 * v)) := by
    apply Subtype.ext
    rw [coe_mul, coe_mul, red_coe_inv, red_par_U_coe]
    have hγ : (γ : Matrix (Fin 2) (Fin 2) ℤ) = !![p, -v; q, u] := rfl
    rw [hγ, Matrix.eta_fin_two (g : Matrix (Fin 2) (Fin 2) ℤ)]
    simp only [Matrix.mul_fin_two]
    ext i j
    fin_cases i <;> fin_cases j <;> simp
    · linear_combination u * h1 + v * h2 + huv
    · ring
    · linear_combination (-q) * h1 + p * h2
    · linear_combination (-u) * h1 + (-v) * h2 + (p * u + q * v) * htr + huv
  rw [← key]
  group

/-- Adapted from `RootAtlas/Parabolic/Solution.lean` l. 298 (`ra_aux_parabolic_two_int`, its
`hs` step): every element of trace 2 is conjugate to some Tⁿ (n = 0 included; no parabolicity
hypothesis). -/
lemma red_par_trace_two_int (g : SL(2, ℤ)) (htr : g 0 0 + g 1 1 = 2) :
    ∃ n : ℤ, IsConj (T ^ n) g := by
  have hd := red_det g
  have hA : (g 0 0 - 1) * (g 0 0 - 1) + g 0 1 * g 1 0 = 0 := by
    linear_combination (-1 : ℤ) * hd + g 0 0 * htr
  have hB : g 1 0 * (g 0 0 - 1) + (g 1 1 - 1) * g 1 0 = 0 := by
    linear_combination g 1 0 * htr
  have hs : ∃ s : ℤ, IsConj (red_par_U s) g := by
    by_cases hz : g 0 0 - 1 = 0 ∧ g 1 0 = 0
    · refine ⟨g 0 1, ?_⟩
      have : red_par_U (g 0 1) = g := by
        have h11 : g 1 1 = 1 := by linear_combination htr - hz.1
        have h00 : g 0 0 = 1 := by linear_combination hz.1
        apply Subtype.ext
        ext i j
        fin_cases i <;> fin_cases j <;> simp [red_par_U_coe, h00, h11, hz.2]
      rw [this]
    · have hpos : 0 < Int.gcd (g 0 0 - 1) (g 1 0) := Int.gcd_pos_iff.mpr (not_and_or.mp hz)
      obtain ⟨k, p, q, hk, hpq, hp, hq⟩ := Int.exists_gcd_one' hpos
      obtain ⟨u, v, huv⟩ := Int.isCoprime_iff_gcd_eq_one.mpr hpq
      have hk' : (k : ℤ) ≠ 0 := by exact_mod_cast hk.ne'
      have h1 : (g 0 0 - 1) * p + g 0 1 * q = 0 := by
        have : (k : ℤ) * ((g 0 0 - 1) * p + g 0 1 * q) = 0 := by
          linear_combination hA + (-(g 0 0 - 1)) * hp + (-(g 0 1)) * hq
        exact (mul_eq_zero.mp this).resolve_left hk'
      have h2 : g 1 0 * p + (g 1 1 - 1) * q = 0 := by
        have : (k : ℤ) * (g 1 0 * p + (g 1 1 - 1) * q) = 0 := by
          linear_combination hB + (-(g 1 0)) * hp + (-(g 1 1 - 1)) * hq
        exact (mul_eq_zero.mp this).resolve_left hk'
      exact red_par_conj_upper g p q u v htr h1 h2 (by linear_combination huv)
  obtain ⟨s, hs⟩ := hs
  exact ⟨s, by rwa [red_par_T_zpow_eq]⟩

/-- Adapted from `RootAtlas/Parabolic/Solution.lean` l. 337 (`ra_aux_parabolic_int`): every
element of trace ±2 has its PSL image conjugate to the image of some Tⁿ. -/
lemma red_par_trace_pm_two (g : SL(2, ℤ)) (htr : g 0 0 + g 1 1 = 2 ∨ g 0 0 + g 1 1 = -2) :
    ∃ n : ℤ, IsConj (QuotientGroup.mk (T ^ n) : PSL(2, ℤ)) (QuotientGroup.mk g) := by
  rcases htr with h | h
  · obtain ⟨n, hc⟩ := red_par_trace_two_int g h
    exact ⟨n, red_par_isConj_map hc⟩
  · obtain ⟨n, hc⟩ := red_par_trace_two_int (-g)
      (by simp only [coe_neg, Matrix.neg_apply]; linear_combination -h)
    exact ⟨n, by rw [← red_par_mk_neg g]; exact red_par_isConj_map hc⟩

/-- Copied from `RootAtlas/Parabolic/Solution.lean` l. 594 (`ra_aux_T_zpow_inj`). -/
lemma red_par_T_zpow_inj {m n : ℤ} (h : (T ^ m : SL(2, ℤ)) = T ^ n) : m = n := by
  have := congrArg (fun x : SL(2, ℤ) ↦ (x : Matrix (Fin 2) (Fin 2) ℤ) 0 1) h
  simpa [coe_T_zpow] using this

/-- Copied from `RootAtlas/Parabolic/Solution.lean` l. 598 (`ra_aux_T_zpow_ne_neg`). -/
lemma red_par_T_zpow_ne_neg (m n : ℤ) : (T ^ m : SL(2, ℤ)) ≠ -(T ^ n) := by
  intro h
  have := congrArg (fun x : SL(2, ℤ) ↦ (x : Matrix (Fin 2) (Fin 2) ℤ) 0 0) h
  simp [coe_T_zpow] at this

/-- Copied from `RootAtlas/Parabolic/Solution.lean` l. 603 (`ra_aux_upper_int`). -/
lemma red_par_upper_int (z : SL(2, ℤ)) (hc : z 1 0 = 0) :
    ∃ j : ℤ, z = T ^ j ∨ z = -(T ^ j) := by
  have hd := red_det z
  rw [hc, mul_zero, sub_zero] at hd
  rcases Int.eq_one_or_neg_one_of_mul_eq_one' hd with ⟨ha, hd'⟩ | ⟨ha, hd'⟩
  · refine ⟨z 0 1, Or.inl ?_⟩
    apply Subtype.ext
    rw [coe_T_zpow]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [ha, hd', hc]
  · refine ⟨-(z 0 1), Or.inr ?_⟩
    apply Subtype.ext
    rw [coe_neg, coe_T_zpow]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [ha, hd', hc]

/-- Copied from `RootAtlas/Parabolic/Solution.lean` l. 619 (`ra_aux_pow_pm`). -/
lemma red_par_pow_pm (z : SL(2, ℤ)) (j : ℤ) (hz : z = T ^ j ∨ z = -(T ^ j)) (k : ℕ) :
    z ^ k = T ^ (j * k) ∨ z ^ k = -(T ^ (j * k)) := by
  rcases hz with rfl | rfl
  · left
    rw [← zpow_natCast, ← _root_.zpow_mul]
  · rw [neg_pow, ← zpow_natCast (T ^ j), ← _root_.zpow_mul]
    rcases neg_one_pow_eq_or (SL(2, ℤ)) k with h | h
    · left
      rw [h, one_mul]
    · right
      rw [h, neg_one_mul]

/-- Copied from `RootAtlas/Parabolic/Solution.lean` l. 631 (`ra_aux_no_root`). -/
lemma red_par_no_root {n : ℤ} (hn : n = 1 ∨ n = -1) (y : PSL(2, ℤ)) (k : ℕ)
    (hk : 2 ≤ k) : y ^ k ≠ QuotientGroup.mk (T ^ n) := by
  intro h
  obtain ⟨z, rfl⟩ := QuotientGroup.mk_surjective y
  rw [← QuotientGroup.mk_pow, red_par_mk_eq_iff] at h
  have hn0 : n ≠ 0 := by rcases hn with rfl | rfl <;> norm_num
  have hcomm : z * T ^ n = T ^ n * z := by
    have hc : z * z ^ k = z ^ k * z := (Commute.self_pow z k).eq
    rcases h with h | h
    · rw [← h] at hc
      exact hc
    · have : z ^ k = -(T ^ n) := by rw [h, neg_neg]
      rw [this, mul_neg, neg_mul, neg_inj] at hc
      exact hc
  have hc10 : z 1 0 = 0 := by
    have := congrArg (fun x : SL(2, ℤ) ↦ (x : Matrix (Fin 2) (Fin 2) ℤ) 0 0) hcomm
    simp [coe_mul, coe_T_zpow, Matrix.mul_apply, Fin.sum_univ_two] at this
    rcases this with h | h
    · exact absurd h hn0
    · exact h
  obtain ⟨j, hj⟩ := red_par_upper_int z hc10
  have hp := red_par_pow_pm z j hj k
  have hjk : j * k = n := by
    rcases h with h | h <;> rcases hp with hp | hp
    · exact (red_par_T_zpow_inj (h.trans hp)).symm
    · exact absurd (h.trans hp) (red_par_T_zpow_ne_neg _ _)
    · exact absurd (h.trans (by rw [hp])) (red_par_T_zpow_ne_neg _ _)
    · exact (red_par_T_zpow_inj (h.trans (by rw [hp, neg_neg]))).symm
  have hk' : (2 : ℤ) ≤ k := by exact_mod_cast hk
  rcases lt_trichotomy j 0 with hj0 | rfl | hj0
  · have : j ≤ -1 := by omega
    rcases hn with rfl | rfl <;> nlinarith
  · rcases hn with rfl | rfl <;> simp at hjk
  · have : 1 ≤ j := by omega
    rcases hn with rfl | rfl <;> nlinarith

/-! ### This unit's own t = 2 lemmas (primitivity here carries `y ≠ x`) -/

lemma red_T_zpow_trace (n : ℤ) :
    Matrix.trace ((T ^ n : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) = ((2 : ℕ) : ℤ) := by
  rw [coe_T_zpow, Matrix.trace_fin_two]
  simp

/-- The classes [T¹] and [T⁻¹] are primitive at trace value 2. -/
lemma red_T_mem (n : ℤ) (hn : n = 1 ∨ n = -1) :
    ConjClasses.mk (QuotientGroup.mk (T ^ n) : PSL(2, ℤ)) ∈ primitiveClassesOfTrace 2 := by
  refine ⟨⟨T ^ n, rfl, Or.inl (red_T_zpow_trace n)⟩, ?_⟩
  rintro x hx ⟨y, _, k, hk, hyk⟩
  have hc : IsConj (QuotientGroup.mk (T ^ n) : PSL(2, ℤ)) x :=
    ConjClasses.mk_eq_mk_iff_isConj.mp hx.symm
  obtain ⟨c, hc⟩ := isConj_iff.mp hc
  apply red_par_no_root hn (c⁻¹ * y * c) k hk
  rw [show c⁻¹ * y * c = c⁻¹ * y * c⁻¹⁻¹ by rw [inv_inv], conj_pow, hyk, ← hc]
  group

/-- S² = −1 in SL(2, ℤ). -/
lemma red_S_sq : (S ^ 2 : SL(2, ℤ)) = -1 := by
  apply Subtype.ext
  rw [coe_pow, coe_S, coe_neg, Matrix.SpecialLinearGroup.coe_one]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [sq, Matrix.mul_apply, Fin.sum_univ_two]

/-- Every primitive class at trace value 2 is [T¹] or [T⁻¹]. -/
lemma red_two_subset :
    primitiveClassesOfTrace 2 ⊆
      {ConjClasses.mk (QuotientGroup.mk (T ^ (1 : ℤ)) : PSL(2, ℤ)),
        ConjClasses.mk (QuotientGroup.mk (T ^ (-1 : ℤ)) : PSL(2, ℤ))} := by
  rintro c ⟨⟨g, rfl, htr⟩, hprim⟩
  have htr' : g 0 0 + g 1 1 = 2 ∨ g 0 0 + g 1 1 = -2 := by
    rw [Matrix.trace_fin_two] at htr
    push_cast at htr
    exact htr
  obtain ⟨n, hn⟩ := red_par_trace_pm_two g htr'
  have hcl : ConjClasses.mk (QuotientGroup.mk (T ^ n) : PSL(2, ℤ)) =
      ConjClasses.mk (QuotientGroup.mk g) := ConjClasses.mk_eq_mk_iff_isConj.mpr hn
  rcases (show n = 1 ∨ n = -1 ∨ n = 0 ∨ 2 ≤ n.natAbs by omega) with rfl | rfl | rfl | h2
  · exact Or.inl hcl.symm
  · exact Or.inr hcl.symm
  · -- the identity class: 1 = S² with S ≠ 1 in PSL(2, ℤ)
    exfalso
    apply hprim _ hcl
    refine ⟨QuotientGroup.mk S, ?_, 2, le_rfl, ?_⟩
    · rw [zpow_zero, Ne, red_par_mk_eq_iff]
      rintro (h | h)
      · have := congrArg (fun x : SL(2, ℤ) ↦ (x : Matrix (Fin 2) (Fin 2) ℤ) 0 0) h
        simp [coe_S] at this
      · have := congrArg (fun x : SL(2, ℤ) ↦ (x : Matrix (Fin 2) (Fin 2) ℤ) 0 0) h
        simp [coe_S] at this
    · rw [← QuotientGroup.mk_pow, red_S_sq, red_par_mk_neg, zpow_zero]
  · -- |n| ≥ 2: Tⁿ = (T^(sign n))^|n|
    exfalso
    apply hprim _ hcl
    refine ⟨QuotientGroup.mk (T ^ n.sign), ?_, n.natAbs, h2, ?_⟩
    · rw [Ne, red_par_mk_eq_iff]
      rintro (h | h)
      · have := red_par_T_zpow_inj h
        rcases Int.sign_trichotomy n with hs | hs | hs <;> rw [hs] at this <;> omega
      · exact red_par_T_zpow_ne_neg _ _ h
    · rw [← QuotientGroup.mk_pow, ← zpow_natCast, ← _root_.zpow_mul, Int.sign_mul_natAbs]

lemma red_two_ne :
    ConjClasses.mk (QuotientGroup.mk (T ^ (1 : ℤ)) : PSL(2, ℤ)) ≠
      ConjClasses.mk (QuotientGroup.mk (T ^ (-1 : ℤ)) : PSL(2, ℤ)) := by
  intro h
  exact red_par_not_isConj (ConjClasses.mk_eq_mk_iff_isConj.mp h)

lemma red_two_eq :
    primitiveClassesOfTrace 2 =
      {ConjClasses.mk (QuotientGroup.mk (T ^ (1 : ℤ)) : PSL(2, ℤ)),
        ConjClasses.mk (QuotientGroup.mk (T ^ (-1 : ℤ)) : PSL(2, ℤ))} := by
  refine Set.Subset.antisymm red_two_subset ?_
  rintro c (rfl | rfl)
  · exact red_T_mem 1 (Or.inl rfl)
  · exact red_T_mem (-1) (Or.inr rfl)

end RedPar

/-! ## The six theorems -/

/-- L:RA-105a · Thm 10.5, (10.5): the trace of the k-th power of an element of trace s is p_k(s).
Locus: B1-PUB.md l. 3363–3366 · pdf `e08954fc` p. 80. -/
theorem ra_105a_trace_pow (g : SL(2, ℤ)) (k : ℕ) :
    Matrix.trace ((g ^ k : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) =
      powTrace (Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ)) k := by
  exact (red_trace_pow_pair g k).1

/-- L:RA-105b · Thm 10.5: every trace value carries finitely many primitive classes.
Locus: B1-PUB.md l. 3353–3354 · pdf `e08954fc` p. 79. -/
theorem ra_105b_finite (t : ℕ) : (primitiveClassesOfTrace t).Finite := by
  by_cases ht : t = 2
  · subst ht
    rw [red_two_eq]
    exact Set.toFinite _
  · exact (red_classes_finite t ht).subset (fun c hc => hc.1)

/-- L:RA-105b · Thm 10.5: at the parabolic value t = 2 the primitive count is 2.
Locus: B1-PUB.md l. 3354–3355 · pdf `e08954fc` p. 79. -/
theorem ra_105b_count_two : (primitiveClassesOfTrace 2).ncard = 2 := by
  rw [red_two_eq]
  exact Set.ncard_pair red_two_ne

/-- L:RA-105b · Thm 10.5: the classes of binary quadratic forms of the discriminant t² − 4 of a
hyperbolic trace are finitely many (the cited clause, built here).
Locus: B1-PUB.md l. 3356–3357 · pdf `e08954fc` p. 79. -/
theorem ra_105b_form_classes_finite (t : ℕ) (ht : 3 ≤ t) :
    ∃ F : Finset (ℤ × ℤ × ℤ), ∀ f : ℤ × ℤ × ℤ, formDisc f = (t : ℤ) ^ 2 - 4 →
      ∃ f' ∈ F, FormEquiv f f' := by
  exact red_form_box t (by omega)

/-- L:RA-105b · Thm 10.5: at every hyperbolic trace the total class count is finite.
Locus: B1-PUB.md l. 3355–3356 · pdf `e08954fc` p. 79. -/
theorem ra_105b_total_finite (t : ℕ) (ht : 3 ≤ t) : (classesOfTrace t).Finite := by
  exact red_classes_finite t (by omega)

/-- L:RA-105b · Thm 10.5: at every hyperbolic trace the primitive count is bounded above by the
total class count. Locus: B1-PUB.md l. 3357–3358 · pdf `e08954fc` p. 79. -/
theorem ra_105b_le_total (t : ℕ) (ht : 3 ≤ t) :
    (primitiveClassesOfTrace t).ncard ≤ (classesOfTrace t).ncard := by
  exact Set.ncard_le_ncard (fun c hc => hc.1) (red_classes_finite t (by omega))

end RootAtlas.Reduction
