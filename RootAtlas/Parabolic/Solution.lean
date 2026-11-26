import Mathlib

/-!
# Unit RA-Parabolic (`RootAtlas/Parabolic`) — proofs

Proofs of the 20 statements of `RootAtlas/Parabolic/Challenge.lean` (legs L:RA-103, L:RA-104,
L:RA-113 of *The Root Atlas of the Modular Neighborhood*). This module does not import the
Challenge: it restates the Challenge's `open` lines and namespace byte for byte and carries each
theorem under the identical name and statement text; the private `ra_aux_` lemmas are the proofs'
own helpers and state nothing of the paper.

Routes, in brief:
* PSL(2, R) for a domain R: an image determines its SL(2, R) lift up to sign
  (`Matrix.SpecialLinearGroup.mem_center_iff`), so conjugacy in PSL reads as `g x g⁻¹ = ±y` in SL.
* Every parabolic (trace 2 after a sign) is conjugated to an upper unipotent [[1, s], [0, 1]] by
  the SL(2, R) matrix whose first column is a unimodular vector of the kernel of `g - 1`
  (over ℤ: a column of `g - 1` divided by its gcd, completed by Bézout; over ℝ: the column itself,
  completed by its normalised orthogonal). Over ℝ the rescaling by diag(μ, μ⁻¹) then brings `s`
  to its sign.
* Cor 10.3: a root `y` of `±Tⁿ` commutes with `T`, hence is `±Tʲ`, and `jk = n`.
* §11.5 uniqueness: every trace-3 element of SL(2, ℤ) is conjugate to T T′ = [[2, 1], [1, 1]] by
  a descent on |c| — conjugation by Tᵏ brings |a − d| ≤ |c|, conjugation by S swaps c with −b
  while |b| < |c|, and the reduced case |a − d| ≤ |c| ≤ |b| leaves four matrices, each conjugate
  to T T′ by 1, T⁻¹, S or S T⁻¹.
-/

open scoped MatrixGroups
open ModularGroup

namespace RootAtlas.Parabolic

section
open Matrix Matrix.SpecialLinearGroup

private lemma ra_aux_det {R : Type*} [CommRing R] (g : SL(2, R)) :
    g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := by
  have := g.2
  rwa [Matrix.det_fin_two] at this

private lemma ra_aux_eta {R : Type*} [CommRing R] (g : SL(2, R)) :
    (g : Matrix (Fin 2) (Fin 2) R) = !![g 0 0, g 0 1; g 1 0, g 1 1] :=
  Matrix.eta_fin_two _

private lemma ra_aux_coe_inv {R : Type*} [CommRing R] (g : SL(2, R)) :
    (↑(g⁻¹) : Matrix (Fin 2) (Fin 2) R) = !![g 1 1, -g 0 1; -g 1 0, g 0 0] := by
  rw [coe_inv, adjugate_fin_two]

/-- The image in PSL determines an element of SL up to sign (over a domain). -/
private lemma ra_aux_mk_eq_iff {R : Type*} [CommRing R] [IsDomain R] (a b : SL(2, R)) :
    (QuotientGroup.mk a : PSL(2, R)) = QuotientGroup.mk b ↔ b = a ∨ b = -a := by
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

private lemma ra_aux_mk_neg {R : Type*} [CommRing R] [IsDomain R] (a : SL(2, R)) :
    (QuotientGroup.mk (-a) : PSL(2, R)) = QuotientGroup.mk a :=
  (ra_aux_mk_eq_iff _ _).mpr (Or.inr (neg_neg a).symm)

/-- Conjugacy in PSL, read on SL lifts. -/
private lemma ra_aux_isConj_mk {R : Type*} [CommRing R] [IsDomain R] (a b : SL(2, R)) :
    IsConj (QuotientGroup.mk a : PSL(2, R)) (QuotientGroup.mk b) ↔
      ∃ g : SL(2, R), g * a * g⁻¹ = b ∨ g * a * g⁻¹ = -b := by
  rw [isConj_iff]
  constructor
  · rintro ⟨c, hc⟩
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective c
    rw [← QuotientGroup.mk_inv, ← QuotientGroup.mk_mul, ← QuotientGroup.mk_mul,
      ra_aux_mk_eq_iff] at hc
    refine ⟨g, ?_⟩
    rcases hc with h | h
    · exact Or.inl h.symm
    · exact Or.inr (by rw [h, neg_neg])
  · rintro ⟨g, h⟩
    refine ⟨QuotientGroup.mk g, ?_⟩
    rw [← QuotientGroup.mk_inv, ← QuotientGroup.mk_mul, ← QuotientGroup.mk_mul,
      ra_aux_mk_eq_iff]
    rcases h with h | h
    · exact Or.inl h.symm
    · exact Or.inr (by rw [h, neg_neg])

private lemma ra_aux_isConj_map {R : Type*} [CommRing R] {a b : SL(2, R)} (h : IsConj a b) :
    IsConj (QuotientGroup.mk a : PSL(2, R)) (QuotientGroup.mk b) :=
  (QuotientGroup.mk' _).map_isConj h

/-- The conjugation formula for an upper unipotent matrix, over any commutative ring. -/
private lemma ra_aux_conj_formula {R : Type*} [CommRing R] (g : SL(2, R)) (s : R) :
    (g : Matrix (Fin 2) (Fin 2) R) * !![1, s; 0, 1] * (↑(g⁻¹) : Matrix (Fin 2) (Fin 2) R) =
      !![1 - g 0 0 * g 1 0 * s, g 0 0 ^ 2 * s; -(g 1 0 ^ 2 * s), 1 + g 0 0 * g 1 0 * s] := by
  have hd := ra_aux_det g
  rw [ra_aux_coe_inv, ra_aux_eta g]
  simp only [Matrix.mul_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> first | ring1 | linear_combination hd

end

/-- L:RA-103 · Prop 10.1, Step 1, (10.1): the conjugation formula, a = g₀₀, c = g₁₀.
Locus: B1-PUB.md l. 3288–3292 · pdf `e08954fc` p. 78. -/
theorem ra_103_conj_formula (g : SL(2, ℤ)) (n : ℤ) :
    (↑(g * T ^ n * g⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) =
      !![1 - g 0 0 * g 1 0 * n, g 0 0 ^ 2 * n; -(g 1 0 ^ 2 * n), 1 + g 0 0 * g 1 0 * n] := by
  open Matrix Matrix.SpecialLinearGroup in
  rw [coe_mul, coe_mul, coe_T_zpow]
  exact ra_aux_conj_formula g n

/-- L:RA-103 · Prop 10.1, Step 2, (10.2): c = 0, a² = 1 and m = a²n = n.
Locus: B1-PUB.md l. 3294–3298 · pdf `e08954fc` p. 78. -/
theorem ra_103_eq_10_2 (g : SL(2, ℤ)) {n m : ℤ} (hn : n ≠ 0)
    (h : g * T ^ n * g⁻¹ = T ^ m) : g 1 0 = 0 ∧ g 0 0 ^ 2 = 1 ∧ m = n := by
  open Matrix Matrix.SpecialLinearGroup in
  have hf := ra_103_conj_formula g n
  rw [h, coe_T_zpow] at hf
  have h10 := congrFun (congrFun hf 1) 0
  have h01 := congrFun (congrFun hf 0) 1
  simp at h10 h01
  have hc : g 1 0 = 0 := by
    rcases h10 with h | h
    · exact h
    · exact absurd h hn
  have hd := ra_aux_det g
  rw [hc, mul_zero, sub_zero] at hd
  have ha : g 0 0 ^ 2 = 1 := by
    rcases Int.eq_one_or_neg_one_of_mul_eq_one hd with h | h <;> rw [h] <;> norm_num
  exact ⟨hc, ha, by rw [h01, ha, one_mul]⟩

/-- L:RA-103 · Prop 10.1, Step 2 (the sign branch after (10.2)): conjugacy to −Tᵐ is
impossible in SL(2,ℤ). Locus: B1-PUB.md l. 3300–3302 · pdf `e08954fc` p. 78. -/
theorem ra_103_ne_neg (g : SL(2, ℤ)) (n m : ℤ) : g * T ^ n * g⁻¹ ≠ -(T ^ m) := by
  open Matrix Matrix.SpecialLinearGroup in
  intro h
  have hf := ra_103_conj_formula g n
  rw [h, coe_neg, coe_T_zpow] at hf
  have h00 := congrFun (congrFun hf 0) 0
  have h11 := congrFun (congrFun hf 1) 1
  simp at h00 h11
  linarith

section
open Matrix Matrix.SpecialLinearGroup

private lemma ra_aux_T_isParabolic {n : ℤ} (hn : n ≠ 0) :
    ((T ^ n : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ).IsParabolic := by
  rw [coe_T_zpow, isParabolic_iff_of_upperTriangular (by simp)]
  simp [hn]

end

/-- L:RA-103 · Prop 10.1: Tⁿ is conjugate to Tᵐ in PSL(2,ℤ) iff n = m (n, m ≠ 0).
Locus: B1-PUB.md l. 3282–3283 · pdf `e08954fc` p. 78. -/
theorem ra_103_isConj_iff {n m : ℤ} (hn : n ≠ 0) (hm : m ≠ 0) :
    IsConj (QuotientGroup.mk (T ^ n) : PSL(2, ℤ)) (QuotientGroup.mk (T ^ m)) ↔ n = m := by
  open Matrix Matrix.SpecialLinearGroup in
  constructor
  · intro h
    obtain ⟨g, hg | hg⟩ := (ra_aux_isConj_mk _ _).mp h
    · exact (ra_103_eq_10_2 g hn hg).2.2.symm
    · exact absurd hg (ra_103_ne_neg g n m)
  · rintro rfl
    exact IsConj.refl _

/-- L:RA-103 · Prop 10.1: T is not conjugate to T⁻¹ in PSL(2,ℤ).
Locus: B1-PUB.md l. 3283 · pdf `e08954fc` p. 78. -/
theorem ra_103_T_not_isConj_inv :
    ¬ IsConj (QuotientGroup.mk T : PSL(2, ℤ)) (QuotientGroup.mk T⁻¹) := by
  open Matrix Matrix.SpecialLinearGroup in
  have := ra_103_isConj_iff (n := 1) (m := -1) one_ne_zero (by norm_num)
  rw [zpow_one, _root_.zpow_neg_one] at this
  rw [this]
  norm_num

/-- L:RA-104 · Rem 10.2: conjugation by diag(λ, λ⁻¹) rescales n by λ².
Locus: B1-PUB.md l. 3328–3329 · pdf `e08954fc` p. 79. -/
theorem ra_104_rescale (l : ℝ) (hl : l ≠ 0) (n : ℤ) :
    !![l, 0; 0, l⁻¹] * !![l⁻¹, 0; 0, l] = (1 : Matrix (Fin 2) (Fin 2) ℝ) ∧
      !![l, 0; 0, l⁻¹] * !![1, (n : ℝ); 0, 1] * !![l⁻¹, 0; 0, l] =
        !![1, l ^ 2 * n; 0, 1] := by
  open Matrix Matrix.SpecialLinearGroup in
  constructor
  · rw [Matrix.one_fin_two]
    simp [hl]
  · simp only [Matrix.mul_fin_two]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [hl] <;> ring

/-- L:RA-104 · Rem 10.2, (10.4): diag(1,−1) T diag(1,−1) = T⁻¹; the conjugator has det −1.
Locus: B1-PUB.md l. 3330–3333 · pdf `e08954fc` p. 79. -/
theorem ra_104_eq_10_4 :
    !![1, 0; 0, -1] * (↑T : Matrix (Fin 2) (Fin 2) ℤ) * !![1, 0; 0, -1] =
        (↑(T⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) ∧
      !![1, 0; 0, -1] * !![1, 0; 0, -1] = (1 : Matrix (Fin 2) (Fin 2) ℤ) ∧
      Matrix.det (!![1, 0; 0, -1] : Matrix (Fin 2) (Fin 2) ℤ) = -1 := by
  open Matrix Matrix.SpecialLinearGroup in
  refine ⟨?_, ?_, ?_⟩
  · rw [coe_T_inv, coe_T]
    simp
  · rw [Matrix.one_fin_two]
    simp
  · simp [Matrix.det_fin_two_of]

/-- L:RA-104 · Rem 10.2: in GL(2,ℤ) the conjugation by diag(1,−1) merges n with −n.
Locus: B1-PUB.md l. 3333 · pdf `e08954fc` p. 79. -/
theorem ra_104_merge (n : ℤ) :
    !![1, 0; 0, -1] * (↑(T ^ n) : Matrix (Fin 2) (Fin 2) ℤ) * !![1, 0; 0, -1] =
      (↑(T ^ (-n)) : Matrix (Fin 2) (Fin 2) ℤ) := by
  open Matrix Matrix.SpecialLinearGroup in
  rw [coe_T_zpow, coe_T_zpow]
  simp

/-- L:RA-104 · Cor 10.3: every other class is a power of one of these.
Locus: B1-PUB.md l. 3341 · pdf `e08954fc` p. 79. -/
theorem ra_104_power {n : ℤ} (h0 : n ≠ 0) (h1 : n ≠ 1) (h2 : n ≠ -1) :
    ∃ k : ℕ, (QuotientGroup.mk (T ^ n) : PSL(2, ℤ)) = (QuotientGroup.mk T) ^ k ∨
      (QuotientGroup.mk (T ^ n) : PSL(2, ℤ)) = (QuotientGroup.mk T⁻¹) ^ k := by
  open Matrix Matrix.SpecialLinearGroup in
  rcases le_or_gt 0 n with hn | hn
  · refine ⟨n.toNat, Or.inl ?_⟩
    rw [← QuotientGroup.mk_pow, ← zpow_natCast, Int.toNat_of_nonneg hn]
  · refine ⟨(-n).toNat, Or.inr ?_⟩
    rw [← QuotientGroup.mk_pow, ← zpow_natCast, Int.toNat_of_nonneg (by omega), _root_.inv_zpow',
      neg_neg]

section
open Matrix Matrix.SpecialLinearGroup

/-- The upper unipotent element [[1, s], [0, 1]] of SL(2, R). -/
private def ra_aux_U {R : Type*} [CommRing R] (s : R) : SL(2, R) :=
  ⟨!![1, s; 0, 1], by simp [Matrix.det_fin_two_of]⟩

private lemma ra_aux_U_coe {R : Type*} [CommRing R] (s : R) :
    (ra_aux_U s : Matrix (Fin 2) (Fin 2) R) = !![1, s; 0, 1] := rfl

private lemma ra_aux_T_zpow_eq (n : ℤ) : (T ^ n : SL(2, ℤ)) = ra_aux_U n :=
  Subtype.ext (coe_T_zpow n)

/-- Step 3 core: a trace-2 element with a unimodular kernel vector of `g - 1` is conjugate in
SL(2, R) to an upper unipotent element. -/
private lemma ra_aux_conj_upper {R : Type*} [CommRing R] (g : SL(2, R)) (p q u v : R)
    (htr : g 0 0 + g 1 1 = 2) (h1 : (g 0 0 - 1) * p + g 0 1 * q = 0)
    (h2 : g 1 0 * p + (g 1 1 - 1) * q = 0) (huv : p * u + q * v = 1) :
    ∃ s : R, IsConj (ra_aux_U s) g := by
  let γ : SL(2, R) := ⟨!![p, -v; q, u], by
    simp only [Matrix.det_fin_two_of]; linear_combination huv⟩
  refine ⟨u * (g 0 1 * u - g 0 0 * v) + v * (g 1 1 * u - g 1 0 * v), ?_⟩
  rw [isConj_iff]
  refine ⟨γ, ?_⟩
  have key : γ⁻¹ * g * γ =
      ra_aux_U (u * (g 0 1 * u - g 0 0 * v) + v * (g 1 1 * u - g 1 0 * v)) := by
    apply Subtype.ext
    rw [coe_mul, coe_mul, ra_aux_coe_inv, ra_aux_U_coe]
    have hγ : (γ : Matrix (Fin 2) (Fin 2) R) = !![p, -v; q, u] := rfl
    rw [hγ, ra_aux_eta g]
    simp only [Matrix.mul_fin_two]
    ext i j
    fin_cases i <;> fin_cases j <;> simp
    · linear_combination u * h1 + v * h2 + huv
    · ring
    · linear_combination (-q) * h1 + p * h2
    · linear_combination (-u) * h1 + (-v) * h2 + (p * u + q * v) * htr + huv
  rw [← key]
  group

private lemma ra_aux_trace_sq {R : Type*} [CommRing R] (g : SL(2, R))
    (hg : (g : Matrix (Fin 2) (Fin 2) R).IsParabolic) : (g 0 0 + g 1 1) ^ 2 = 4 := by
  have h2 := hg.2
  rw [discr_fin_two, trace_fin_two, Matrix.SpecialLinearGroup.det_coe] at h2
  linear_combination h2

private lemma ra_aux_trace_pm {R : Type*} [CommRing R] [IsDomain R] (g : SL(2, R))
    (hg : (g : Matrix (Fin 2) (Fin 2) R).IsParabolic) :
    g 0 0 + g 1 1 = 2 ∨ g 0 0 + g 1 1 = -2 := by
  have h := ra_aux_trace_sq g hg
  have : (g 0 0 + g 1 1 - 2) * (g 0 0 + g 1 1 + 2) = 0 := by linear_combination h
  rcases mul_eq_zero.mp this with h | h
  · left; linear_combination h
  · right; linear_combination h

private lemma ra_aux_ne_one {R : Type*} [CommRing R] (g : SL(2, R))
    (hg : (g : Matrix (Fin 2) (Fin 2) R).IsParabolic) : g ≠ 1 := by
  rintro rfl
  exact hg.1 ⟨1, by simp⟩

private lemma ra_aux_parabolic_two_int (g : SL(2, ℤ))
    (hg : (g : Matrix (Fin 2) (Fin 2) ℤ).IsParabolic) (htr : g 0 0 + g 1 1 = 2) :
    ∃ n : ℤ, n ≠ 0 ∧ IsConj (T ^ n) g := by
  have hd := ra_aux_det g
  have hA : (g 0 0 - 1) * (g 0 0 - 1) + g 0 1 * g 1 0 = 0 := by
    linear_combination (-1 : ℤ) * hd + g 0 0 * htr
  have hB : g 1 0 * (g 0 0 - 1) + (g 1 1 - 1) * g 1 0 = 0 := by
    linear_combination g 1 0 * htr
  have hs : ∃ s : ℤ, IsConj (ra_aux_U s) g := by
    by_cases hz : g 0 0 - 1 = 0 ∧ g 1 0 = 0
    · refine ⟨g 0 1, ?_⟩
      have : ra_aux_U (g 0 1) = g := by
        have h11 : g 1 1 = 1 := by linear_combination htr - hz.1
        have h00 : g 0 0 = 1 := by linear_combination hz.1
        apply Subtype.ext
        ext i j
        fin_cases i <;> fin_cases j <;> simp [ra_aux_U_coe, h00, h11, hz.2]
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
      exact ra_aux_conj_upper g p q u v htr h1 h2 (by linear_combination huv)
  obtain ⟨s, hs⟩ := hs
  have hs0 : s ≠ 0 := by
    rintro rfl
    have : ra_aux_U (0 : ℤ) = 1 := Subtype.ext (by simp [ra_aux_U_coe, Matrix.one_fin_two])
    rw [this, isConj_one_right] at hs
    exact ra_aux_ne_one g hg hs
  exact ⟨s, hs0, by rwa [ra_aux_T_zpow_eq]⟩

private lemma ra_aux_parabolic_int (g : SL(2, ℤ))
    (hg : (g : Matrix (Fin 2) (Fin 2) ℤ).IsParabolic) :
    ∃ n : ℤ, n ≠ 0 ∧ IsConj (QuotientGroup.mk (T ^ n) : PSL(2, ℤ)) (QuotientGroup.mk g) := by
  rcases ra_aux_trace_pm g hg with h | h
  · obtain ⟨n, hn, hc⟩ := ra_aux_parabolic_two_int g hg h
    exact ⟨n, hn, ra_aux_isConj_map hc⟩
  · obtain ⟨n, hn, hc⟩ := ra_aux_parabolic_two_int (-g) (by rw [coe_neg]; exact hg.neg)
      (by simp only [coe_neg, Matrix.neg_apply]; linear_combination -h)
    exact ⟨n, hn, by rw [← ra_aux_mk_neg g]; exact ra_aux_isConj_map hc⟩

end

/-- L:RA-103 · Prop 10.1: the parabolic classes of PSL(2,ℤ) are the [Tⁿ], n ≠ 0, bijectively.
Locus: B1-PUB.md l. 3280–3283 (proof l. 3285–3324) · pdf `e08954fc` pp. 78–79. -/
theorem ra_103_bijOn :
    Set.BijOn (fun n : ℤ ↦ ConjClasses.mk (QuotientGroup.mk (T ^ n) : PSL(2, ℤ)))
      {n | n ≠ 0}
      {c | ∃ g : SL(2, ℤ), (g : Matrix (Fin 2) (Fin 2) ℤ).IsParabolic ∧
        ConjClasses.mk (QuotientGroup.mk g : PSL(2, ℤ)) = c} := by
  open Matrix Matrix.SpecialLinearGroup in
  refine ⟨?_, ?_, ?_⟩
  · intro n hn
    exact ⟨T ^ n, ra_aux_T_isParabolic hn, rfl⟩
  · intro n hn m hm h
    exact (ra_103_isConj_iff hn hm).mp (ConjClasses.mk_eq_mk_iff_isConj.mp h)
  · rintro c ⟨g, hg, rfl⟩
    obtain ⟨n, hn, h⟩ := ra_aux_parabolic_int g hg
    exact ⟨n, hn, ConjClasses.mk_eq_mk_iff_isConj.mpr h⟩

/-- L:RA-103 · Prop 10.1: the single trace value t = 2 (up to sign) carries infinitely many
classes. Locus: B1-PUB.md l. 3281–3282 · pdf `e08954fc` p. 78. -/
theorem ra_103_trace_two_infinite :
    (∀ g : SL(2, ℤ), (g : Matrix (Fin 2) (Fin 2) ℤ).IsParabolic →
        Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ) = 2 ∨
          Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ) = -2) ∧
      {c : ConjClasses PSL(2, ℤ) | ∃ g : SL(2, ℤ),
        (g : Matrix (Fin 2) (Fin 2) ℤ).IsParabolic ∧
          ConjClasses.mk (QuotientGroup.mk g : PSL(2, ℤ)) = c}.Infinite := by
  open Matrix Matrix.SpecialLinearGroup in
  constructor
  · intro g hg
    rw [trace_fin_two]
    exact ra_aux_trace_pm g hg
  · have hb := ra_103_bijOn
    rw [← hb.image_eq]
    have hinf : ({n : ℤ | n ≠ 0}).Infinite := (Set.finite_singleton (0 : ℤ)).infinite_compl
    exact hinf.image hb.injOn

section
open Matrix Matrix.SpecialLinearGroup

private lemma ra_aux_not_scalar {R : Type*} [CommRing R] (M : Matrix (Fin 2) (Fin 2) R)
    (h : M 1 0 ≠ 0) : M ∉ Set.range (scalar (Fin 2)) := by
  rintro ⟨r, hr⟩
  apply h
  rw [← hr]
  simp

end

/-- L:RA-103 · Prop 10.1, Verification, (10.3): S T S⁻¹ = [[1,0],[-1,1]], a parabolic fixing 0
and of no form ±Tᵐ. Locus: B1-PUB.md l. 3318–3324 · pdf `e08954fc` p. 79. -/
theorem ra_103_eq_10_3 :
    (↑(S * T * S⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 0; -1, 1] ∧
      (↑(S * T * S⁻¹) : Matrix (Fin 2) (Fin 2) ℤ).IsParabolic ∧
      Matrix.SpecialLinearGroup.mapGL ℚ (S * T * S⁻¹) • ((0 : ℚ) : OnePoint ℚ) =
        ((0 : ℚ) : OnePoint ℚ) ∧
      ∀ m : ℤ, S * T * S⁻¹ ≠ T ^ m ∧ S * T * S⁻¹ ≠ -(T ^ m) := by
  open Matrix Matrix.SpecialLinearGroup in
  have hM : (↑(S * T * S⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 0; -1, 1] := by
    rw [coe_mul, coe_mul, ra_aux_coe_inv]
    simp [coe_S, coe_T]
  refine ⟨hM, ?_, ?_, ?_⟩
  · rw [hM]
    exact ⟨ra_aux_not_scalar _ (by simp), by simp [discr_fin_two, trace_fin_two, det_fin_two_of]⟩
  · have hQ : ((mapGL ℚ (S * T * S⁻¹) : GL (Fin 2) ℚ) : Matrix (Fin 2) (Fin 2) ℚ) =
        !![1, 0; -1, 1] := by
      rw [mapGL_coe_matrix, Matrix.SpecialLinearGroup.map_apply_coe, RingHom.mapMatrix_apply, hM]
      ext i j
      fin_cases i <;> fin_cases j <;> simp
    rw [OnePoint.smul_some_eq_ite, hQ]
    simp
  · intro m
    constructor <;> intro h <;>
      have := congrArg (fun x : SL(2, ℤ) ↦ (↑x : Matrix (Fin 2) (Fin 2) ℤ) 1 0) h <;>
      simp [hM, coe_T_zpow] at this

section
open Matrix Matrix.SpecialLinearGroup

/-! ### RA-104 over ℝ -/

private lemma ra_aux_rescale_conj (μ : ℝ) (hμ : μ ≠ 0) (s : ℝ) :
    IsConj (ra_aux_U s) (ra_aux_U (μ ^ 2 * s)) := by
  let D : SL(2, ℝ) := ⟨!![μ, 0; 0, μ⁻¹], by simp [Matrix.det_fin_two_of, hμ]⟩
  have hD : (D : Matrix (Fin 2) (Fin 2) ℝ) = !![μ, 0; 0, μ⁻¹] := rfl
  rw [isConj_iff]
  refine ⟨D, Subtype.ext ?_⟩
  rw [coe_mul, coe_mul, ra_aux_coe_inv, hD, ra_aux_U_coe, ra_aux_U_coe]
  simp only [Matrix.mul_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [hμ] <;> ring

private lemma ra_aux_parabolic_two_real (g : SL(2, ℝ))
    (hg : (g : Matrix (Fin 2) (Fin 2) ℝ).IsParabolic) (htr : g 0 0 + g 1 1 = 2) :
    ∃ s : ℝ, s ≠ 0 ∧ IsConj (ra_aux_U s) g := by
  have hd := ra_aux_det g
  have hA : (g 0 0 - 1) * (g 0 0 - 1) + g 0 1 * g 1 0 = 0 := by
    linear_combination (-1 : ℝ) * hd + g 0 0 * htr
  have hB : g 1 0 * (g 0 0 - 1) + (g 1 1 - 1) * g 1 0 = 0 := by
    linear_combination g 1 0 * htr
  have hs : ∃ s : ℝ, IsConj (ra_aux_U s) g := by
    by_cases hz : g 0 0 - 1 = 0 ∧ g 1 0 = 0
    · refine ⟨g 0 1, ?_⟩
      have : ra_aux_U (g 0 1) = g := by
        have h11 : g 1 1 = 1 := by linear_combination htr - hz.1
        have h00 : g 0 0 = 1 := by linear_combination hz.1
        apply Subtype.ext
        ext i j
        fin_cases i <;> fin_cases j <;> simp [ra_aux_U_coe, h00, h11, hz.2]
      rw [this]
    · have hn : (g 0 0 - 1) ^ 2 + g 1 0 ^ 2 ≠ 0 := by
        intro h
        apply hz
        constructor <;> nlinarith [sq_nonneg (g 0 0 - 1), sq_nonneg (g 1 0)]
      refine ra_aux_conj_upper g (g 0 0 - 1) (g 1 0)
        ((g 0 0 - 1) / ((g 0 0 - 1) ^ 2 + g 1 0 ^ 2)) (g 1 0 / ((g 0 0 - 1) ^ 2 + g 1 0 ^ 2))
        htr hA hB ?_
      field_simp
  obtain ⟨s, hs⟩ := hs
  have hs0 : s ≠ 0 := by
    rintro rfl
    have : ra_aux_U (0 : ℝ) = 1 := Subtype.ext (by simp [ra_aux_U_coe, Matrix.one_fin_two])
    rw [this, isConj_one_right] at hs
    exact ra_aux_ne_one g hg hs
  exact ⟨s, hs0, hs⟩

private lemma ra_aux_parabolic_real (g : SL(2, ℝ))
    (hg : (g : Matrix (Fin 2) (Fin 2) ℝ).IsParabolic) :
    ∃ s : ℝ, s ≠ 0 ∧ IsConj (QuotientGroup.mk (ra_aux_U s) : PSL(2, ℝ)) (QuotientGroup.mk g) := by
  rcases ra_aux_trace_pm g hg with h | h
  · obtain ⟨n, hn, hc⟩ := ra_aux_parabolic_two_real g hg h
    exact ⟨n, hn, ra_aux_isConj_map hc⟩
  · obtain ⟨n, hn, hc⟩ := ra_aux_parabolic_two_real (-g) (by rw [coe_neg]; exact hg.neg)
      (by simp only [coe_neg, Matrix.neg_apply]; linear_combination -h)
    exact ⟨n, hn, by rw [← ra_aux_mk_neg g]; exact ra_aux_isConj_map hc⟩

private lemma ra_aux_U_class (s : ℝ) (hs : s ≠ 0) :
    IsConj (ra_aux_U s) (ra_aux_U 1) ∨ IsConj (ra_aux_U s) (ra_aux_U (-1)) := by
  rcases lt_or_gt_of_ne hs with h | h
  · right
    have hq : 0 < -s := by linarith
    have := ra_aux_rescale_conj (Real.sqrt (-s))⁻¹
      (inv_ne_zero (Real.sqrt_ne_zero'.mpr hq)) s
    have e : (Real.sqrt (-s))⁻¹ ^ 2 * s = -1 := by
      rw [inv_pow, Real.sq_sqrt hq.le]
      field_simp
    rwa [e] at this
  · left
    have := ra_aux_rescale_conj (Real.sqrt s)⁻¹ (inv_ne_zero (Real.sqrt_ne_zero'.mpr h)) s
    have e : (Real.sqrt s)⁻¹ ^ 2 * s = 1 := by
      rw [inv_pow, Real.sq_sqrt h.le]
      field_simp
    rwa [e] at this

private lemma ra_aux_U_isParabolic {s : ℝ} (hs : s ≠ 0) :
    ((ra_aux_U s : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ).IsParabolic := by
  rw [ra_aux_U_coe, isParabolic_iff_of_upperTriangular (by simp)]
  simp [hs]

end

/-- L:RA-104 · Rem 10.2: in PSL(2,ℝ) there are exactly two parabolic classes.
Locus: B1-PUB.md l. 3327–3328 · pdf `e08954fc` p. 79. -/
theorem ra_104_psl2r_two_classes :
    {c : ConjClasses PSL(2, ℝ) | ∃ g : SL(2, ℝ),
      (g : Matrix (Fin 2) (Fin 2) ℝ).IsParabolic ∧
        ConjClasses.mk (QuotientGroup.mk g : PSL(2, ℝ)) = c}.ncard = 2 := by
  open Matrix Matrix.SpecialLinearGroup in
  have hne : ConjClasses.mk (QuotientGroup.mk (ra_aux_U (1 : ℝ)) : PSL(2, ℝ)) ≠
      ConjClasses.mk (QuotientGroup.mk (ra_aux_U (-1 : ℝ))) := by
    rw [Ne, ConjClasses.mk_eq_mk_iff_isConj, ra_aux_isConj_mk]
    rintro ⟨g, hg⟩
    have hf := ra_aux_conj_formula g 1
    rcases hg with hg | hg
    · have h := congrArg (fun x : SL(2, ℝ) ↦ (x : Matrix (Fin 2) (Fin 2) ℝ)) hg
      simp only [coe_mul, ra_aux_U_coe] at h
      rw [hf] at h
      have h01 := congrFun (congrFun h 0) 1
      simp at h01
      nlinarith [sq_nonneg (g 0 0)]
    · have h := congrArg (fun x : SL(2, ℝ) ↦ (x : Matrix (Fin 2) (Fin 2) ℝ)) hg
      simp only [coe_mul, coe_neg, ra_aux_U_coe] at h
      rw [hf] at h
      have h00 := congrFun (congrFun h 0) 0
      have h11 := congrFun (congrFun h 1) 1
      simp at h00 h11
      linarith
  have hset : {c : ConjClasses PSL(2, ℝ) | ∃ g : SL(2, ℝ),
      (g : Matrix (Fin 2) (Fin 2) ℝ).IsParabolic ∧
        ConjClasses.mk (QuotientGroup.mk g : PSL(2, ℝ)) = c} =
      {ConjClasses.mk (QuotientGroup.mk (ra_aux_U (1 : ℝ)) : PSL(2, ℝ)),
        ConjClasses.mk (QuotientGroup.mk (ra_aux_U (-1 : ℝ)))} := by
    ext c
    simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
    constructor
    · rintro ⟨g, hg, rfl⟩
      obtain ⟨s, hs, hc⟩ := ra_aux_parabolic_real g hg
      rcases ra_aux_U_class s hs with h | h
      · exact Or.inl
          (ConjClasses.mk_eq_mk_iff_isConj.mpr ((ra_aux_isConj_map h).symm.trans hc)).symm
      · exact Or.inr
          (ConjClasses.mk_eq_mk_iff_isConj.mpr ((ra_aux_isConj_map h).symm.trans hc)).symm
    · rintro (h | h) <;> rw [h]
      · exact ⟨ra_aux_U 1, ra_aux_U_isParabolic one_ne_zero, rfl⟩
      · exact ⟨ra_aux_U (-1), ra_aux_U_isParabolic (by norm_num), rfl⟩
  rw [hset, Set.ncard_pair hne]

section
open Matrix Matrix.SpecialLinearGroup

private lemma ra_aux_cast_T_zpow (n : ℤ) :
    ((T ^ n : SL(2, ℤ)) : SL(2, ℝ)) = ra_aux_U (n : ℝ) := by
  apply Subtype.ext
  show ((Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ) (T ^ n)) :
    Matrix (Fin 2) (Fin 2) ℝ) = _
  rw [Matrix.SpecialLinearGroup.map_apply_coe, RingHom.mapMatrix_apply, coe_T_zpow, ra_aux_U_coe]
  ext i j
  fin_cases i <;> fin_cases j <;> simp

end

/-- L:RA-104 · Rem 10.2: in PSL(2,ℝ) all n > 0 collapse together, and all n < 0 together.
Locus: B1-PUB.md l. 3329 · pdf `e08954fc` p. 79. -/
theorem ra_104_collapse {n m : ℤ} (h : 0 < n * m) :
    IsConj (QuotientGroup.mk ((T ^ n : SL(2, ℤ)) : SL(2, ℝ)) : PSL(2, ℝ))
      (QuotientGroup.mk ((T ^ m : SL(2, ℤ)) : SL(2, ℝ))) := by
  open Matrix Matrix.SpecialLinearGroup in
  rw [ra_aux_cast_T_zpow, ra_aux_cast_T_zpow]
  apply ra_aux_isConj_map
  have hR : (0 : ℝ) < n * m := by exact_mod_cast h
  have hn : (n : ℝ) ≠ 0 := by
    rintro h0
    rw [h0, zero_mul] at hR
    exact lt_irrefl _ hR
  have hq : 0 < (m : ℝ) / n := by
    rcases lt_or_gt_of_ne hn with hn' | hn'
    · exact div_pos_of_neg_of_neg (by nlinarith) hn'
    · exact div_pos (by nlinarith) hn'
  have := ra_aux_rescale_conj (Real.sqrt ((m : ℝ) / n)) (Real.sqrt_ne_zero'.mpr hq) n
  rwa [Real.sq_sqrt hq.le, div_mul_cancel₀ _ hn] at this

section
open Matrix Matrix.SpecialLinearGroup

/-! ### RA-104 Cor 10.3 -/

private lemma ra_aux_T_zpow_inj {m n : ℤ} (h : (T ^ m : SL(2, ℤ)) = T ^ n) : m = n := by
  have := congrArg (fun x : SL(2, ℤ) ↦ (x : Matrix (Fin 2) (Fin 2) ℤ) 0 1) h
  simpa [coe_T_zpow] using this

private lemma ra_aux_T_zpow_ne_neg (m n : ℤ) : (T ^ m : SL(2, ℤ)) ≠ -(T ^ n) := by
  intro h
  have := congrArg (fun x : SL(2, ℤ) ↦ (x : Matrix (Fin 2) (Fin 2) ℤ) 0 0) h
  simp [coe_T_zpow] at this

private lemma ra_aux_upper_int (z : SL(2, ℤ)) (hc : z 1 0 = 0) :
    ∃ j : ℤ, z = T ^ j ∨ z = -(T ^ j) := by
  have hd := ra_aux_det z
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

private lemma ra_aux_pow_pm (z : SL(2, ℤ)) (j : ℤ) (hz : z = T ^ j ∨ z = -(T ^ j)) (k : ℕ) :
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

private lemma ra_aux_no_root {n : ℤ} (hn : n = 1 ∨ n = -1) (y : PSL(2, ℤ)) (k : ℕ)
    (hk : 2 ≤ k) : y ^ k ≠ QuotientGroup.mk (T ^ n) := by
  intro h
  obtain ⟨z, rfl⟩ := QuotientGroup.mk_surjective y
  rw [← QuotientGroup.mk_pow, ra_aux_mk_eq_iff] at h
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
  obtain ⟨j, hj⟩ := ra_aux_upper_int z hc10
  have hp := ra_aux_pow_pm z j hj k
  have hjk : j * k = n := by
    rcases h with h | h <;> rcases hp with hp | hp
    · exact (ra_aux_T_zpow_inj (h.trans hp)).symm
    · exact absurd (h.trans hp) (ra_aux_T_zpow_ne_neg _ _)
    · exact absurd (h.trans (by rw [hp])) (ra_aux_T_zpow_ne_neg _ _)
    · exact (ra_aux_T_zpow_inj (h.trans (by rw [hp, neg_neg]))).symm
  have hk' : (2 : ℤ) ≤ k := by exact_mod_cast hk
  rcases lt_trichotomy j 0 with hj0 | rfl | hj0
  · have : j ≤ -1 := by omega
    rcases hn with rfl | rfl <;> nlinarith
  · rcases hn with rfl | rfl <;> simp at hjk
  · have : 1 ≤ j := by omega
    rcases hn with rfl | rfl <;> nlinarith

end

/-- L:RA-104 · Cor 10.3: exactly the classes n = 1 and n = −1 are primitive (no element of
the class is a proper power in PSL(2,ℤ)); "primitive" as defined at l. 3338.
Locus: B1-PUB.md l. 3338–3341 · pdf `e08954fc` p. 79. -/
theorem ra_104_primitive :
    {n : ℤ | n ≠ 0 ∧ ∀ x : PSL(2, ℤ), IsConj (QuotientGroup.mk (T ^ n) : PSL(2, ℤ)) x →
        ¬ ∃ y : PSL(2, ℤ), ∃ k : ℕ, 2 ≤ k ∧ y ^ k = x} = {1, -1} := by
  open Matrix Matrix.SpecialLinearGroup in
  ext n
  simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · rintro ⟨hn0, hP⟩
    by_contra hne
    push Not at hne
    apply hP _ (IsConj.refl _)
    refine ⟨QuotientGroup.mk (T ^ n.sign), n.natAbs, ?_, ?_⟩
    · omega
    · rw [← QuotientGroup.mk_pow, ← zpow_natCast, ← _root_.zpow_mul, Int.sign_mul_natAbs]
  · intro hn
    refine ⟨by rcases hn with rfl | rfl <;> norm_num, ?_⟩
    rintro x hx ⟨y, k, hk, hyk⟩
    obtain ⟨c, hc⟩ := isConj_iff.mp hx
    apply ra_aux_no_root hn (c⁻¹ * y * c) k hk
    rw [show c⁻¹ * y * c = c⁻¹ * y * c⁻¹⁻¹ by rw [inv_inv], conj_pow, hyk, ← hc]
    group

section
open Matrix Matrix.SpecialLinearGroup

/-! ### RA-113 -/

private lemma ra_aux_Tp : (↑(S * T⁻¹ * S⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 0; 1, 1] := by
  rw [coe_mul, coe_mul]
  simp only [ra_aux_coe_inv]
  simp [coe_S, coe_T]

end

/-- L:RA-113 · §11.5, (11.11): T′ = S T⁻¹ S⁻¹, T T′ and T T′⁻¹ as printed.
Locus: B1-PUB.md l. 3667–3672 · pdf `e08954fc` p. 86. -/
theorem ra_113_eq_11_11 :
    (↑(S * T⁻¹ * S⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 0; 1, 1] ∧
      (↑(T * (S * T⁻¹ * S⁻¹)) : Matrix (Fin 2) (Fin 2) ℤ) = !![2, 1; 1, 1] ∧
      (↑(T * (S * T⁻¹ * S⁻¹)⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![0, 1; -1, 1] := by
  open Matrix Matrix.SpecialLinearGroup in
  have hTp := ra_aux_Tp
  refine ⟨hTp, ?_, ?_⟩
  · rw [coe_mul, hTp, coe_T]
    simp
  · rw [coe_mul, ra_aux_coe_inv, hTp, coe_T]
    simp

/-- L:RA-113 · §11.5, after (11.11): "the last two of trace 3 and 1".
Locus: B1-PUB.md l. 3674 · pdf `e08954fc` p. 86. -/
theorem ra_113_traces :
    Matrix.trace (↑(T * (S * T⁻¹ * S⁻¹)) : Matrix (Fin 2) (Fin 2) ℤ) = 3 ∧
      Matrix.trace (↑(T * (S * T⁻¹ * S⁻¹)⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = 1 := by
  open Matrix Matrix.SpecialLinearGroup in
  obtain ⟨-, h2, h3⟩ := ra_113_eq_11_11
  rw [h2, h3]
  simp [Matrix.trace_fin_two_of]

/-- L:RA-113 · §11.5: T′ is a parabolic fixing 0 in the class of T⁻¹; T is a parabolic fixing ∞.
Locus: B1-PUB.md l. 3667–3668, 3674–3675 · pdf `e08954fc` p. 86. -/
theorem ra_113_letters :
    (↑(S * T⁻¹ * S⁻¹) : Matrix (Fin 2) (Fin 2) ℤ).IsParabolic ∧
      Matrix.SpecialLinearGroup.mapGL ℚ (S * T⁻¹ * S⁻¹) • ((0 : ℚ) : OnePoint ℚ) =
        ((0 : ℚ) : OnePoint ℚ) ∧
      (↑T : Matrix (Fin 2) (Fin 2) ℤ).IsParabolic ∧
      Matrix.SpecialLinearGroup.mapGL ℚ T • (OnePoint.infty : OnePoint ℚ) = OnePoint.infty ∧
      IsConj (QuotientGroup.mk T⁻¹ : PSL(2, ℤ)) (QuotientGroup.mk (S * T⁻¹ * S⁻¹)) := by
  open Matrix Matrix.SpecialLinearGroup in
  have hTp := ra_aux_Tp
  have hQ : ((mapGL ℚ (S * T⁻¹ * S⁻¹) : GL (Fin 2) ℚ) : Matrix (Fin 2) (Fin 2) ℚ) =
      !![1, 0; 1, 1] := by
    rw [mapGL_coe_matrix, Matrix.SpecialLinearGroup.map_apply_coe, RingHom.mapMatrix_apply, hTp]
    ext i j
    fin_cases i <;> fin_cases j <;> simp
  have hQT : ((mapGL ℚ T : GL (Fin 2) ℚ) : Matrix (Fin 2) (Fin 2) ℚ) = !![1, 1; 0, 1] := by
    rw [mapGL_coe_matrix, Matrix.SpecialLinearGroup.map_apply_coe, RingHom.mapMatrix_apply, coe_T]
    ext i j
    fin_cases i <;> fin_cases j <;> simp
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [hTp]
    exact ⟨ra_aux_not_scalar _ (by simp), by simp [discr_fin_two, trace_fin_two, det_fin_two_of]⟩
  · rw [OnePoint.smul_some_eq_ite, hQ]
    simp
  · have := ra_aux_T_isParabolic (n := 1) one_ne_zero
    rwa [zpow_one] at this
  · rw [OnePoint.smul_infty_eq_self_iff, hQT]
    simp
  · exact ra_aux_isConj_map (isConj_iff.mpr ⟨S, rfl⟩)

/-- L:RA-113 · §11.5: T T′⁻¹ is an elliptic element of order 3 (in PSL(2,ℤ)).
Locus: B1-PUB.md l. 3676 · pdf `e08954fc` p. 86. -/
theorem ra_113_elliptic_order_three :
    (↑(T * (S * T⁻¹ * S⁻¹)⁻¹) : Matrix (Fin 2) (Fin 2) ℤ).IsElliptic ∧
      orderOf (QuotientGroup.mk (T * (S * T⁻¹ * S⁻¹)⁻¹) : PSL(2, ℤ)) = 3 := by
  open Matrix Matrix.SpecialLinearGroup in
  obtain ⟨-, -, h3⟩ := ra_113_eq_11_11
  refine ⟨?_, ?_⟩
  · rw [h3]
    simp [Matrix.IsElliptic, discr_fin_two, trace_fin_two, det_fin_two_of]
  · have hM3 : (T * (S * T⁻¹ * S⁻¹)⁻¹) ^ 3 = -1 := by
      apply Subtype.ext
      rw [coe_pow, h3, coe_neg, Matrix.SpecialLinearGroup.coe_one]
      simp [pow_succ, Matrix.one_fin_two]
    apply orderOf_eq_prime
    · rw [← QuotientGroup.mk_pow, hM3, ra_aux_mk_neg, QuotientGroup.mk_one]
    · intro h
      rw [← QuotientGroup.mk_one, ra_aux_mk_eq_iff] at h
      rcases h with h | h <;>
        have := congrArg (fun x : SL(2, ℤ) ↦ (x : Matrix (Fin 2) (Fin 2) ℤ) 0 0) h <;>
        simp at this

section
open Matrix Matrix.SpecialLinearGroup

/-- Conjugation by `T ^ k`: c is kept, a shifts by k c. -/
private lemma ra_aux_conjT (g : SL(2, ℤ)) (k : ℤ) :
    (↑(T ^ k * g * (T ^ k)⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) =
      !![g 0 0 + k * g 1 0, g 0 1 + k * g 1 1 - k * (g 0 0 + k * g 1 0);
        g 1 0, g 1 1 - k * g 1 0] := by
  rw [coe_mul, coe_mul, ra_aux_coe_inv, coe_T_zpow, ra_aux_eta g]
  simp only [Matrix.mul_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> ring

/-- Conjugation by `S`: (a, b, c, d) ↦ (d, -c, -b, a). -/
private lemma ra_aux_conjS (g : SL(2, ℤ)) :
    (↑(S * g * S⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![g 1 1, -g 1 0; -g 0 1, g 0 0] := by
  rw [coe_mul, coe_mul, ra_aux_coe_inv, coe_S, ra_aux_eta g]
  simp

private lemma ra_aux_mat (x : SL(2, ℤ)) {a b c d : ℤ} (h00 : x 0 0 = a) (h01 : x 0 1 = b)
    (h10 : x 1 0 = c) (h11 : x 1 1 = d) : (x : Matrix (Fin 2) (Fin 2) ℤ) = !![a, b; c, d] := by
  rw [ra_aux_eta x, h00, h01, h10, h11]

private lemma ra_aux_shift (a c : ℤ) (hc : c ≠ 0) : ∃ k : ℤ, |2 * (a + k * c) - 3| ≤ |c| := by
  rcases lt_or_gt_of_ne hc with hneg | hpos
  · have hB : 0 < -2 * c := by linarith
    have hr0 := Int.emod_nonneg (2 * a - 3 - c) hB.ne'
    have hrB := Int.emod_lt_of_pos (2 * a - 3 - c) hB
    have hdiv := Int.mul_ediv_add_emod (2 * a - 3 - c) (-2 * c)
    refine ⟨(2 * a - 3 - c) / (-2 * c), ?_⟩
    rw [abs_of_neg hneg, abs_le]
    constructor <;> linarith
  · have hB : 0 < 2 * c := by linarith
    have hr0 := Int.emod_nonneg (2 * a - 3 + c) hB.ne'
    have hrB := Int.emod_lt_of_pos (2 * a - 3 + c) hB
    have hdiv := Int.mul_ediv_add_emod (2 * a - 3 + c) (2 * c)
    refine ⟨-((2 * a - 3 + c) / (2 * c)), ?_⟩
    rw [abs_of_pos hpos, abs_le]
    constructor <;> linarith

/-- The reduced case: a trace-3 element with |a - d| ≤ |c| ≤ |b| is one of four matrices, each
conjugate to T T′ = [[2, 1], [1, 1]]. -/
private lemma ra_aux_reduced (g : SL(2, ℤ)) (htr : g 0 0 + g 1 1 = 3)
    (hk : |2 * g 0 0 - 3| ≤ |g 1 0|) (hb : |g 1 0| ≤ |g 0 1|) :
    IsConj (T * (S * T⁻¹ * S⁻¹)) g := by
  have hd := ra_aux_det g
  have hdisc : (2 * g 0 0 - 3) ^ 2 + 4 * (g 0 1 * g 1 0) = 5 := by
    linear_combination (-4 : ℤ) * hd + 4 * g 0 0 * htr
  have he2 : (2 * g 0 0 - 3) ^ 2 ≤ g 1 0 ^ 2 := sq_le_sq.mpr hk
  have hcc : g 1 0 ^ 2 ≤ |g 0 1 * g 1 0| := by
    rw [abs_mul, sq, ← abs_mul_abs_self (g 1 0)]
    exact mul_le_mul_of_nonneg_right hb (abs_nonneg _)
  have hbc : g 0 1 * g 1 0 = 1 := by
    rcases le_or_gt (g 0 1 * g 1 0) 0 with hneg | hpos
    · rw [abs_of_nonpos hneg] at hcc
      nlinarith [sq_nonneg (2 * g 0 0 - 3)]
    · have h1 : 1 ≤ g 0 1 * g 1 0 := hpos
      nlinarith [sq_nonneg (2 * g 0 0 - 3)]
  have he : (2 * g 0 0 - 3) ^ 2 = 1 := by linarith
  have ha : g 0 0 = 2 ∨ g 0 0 = 1 := by
    have : (2 * g 0 0 - 3 - 1) * (2 * g 0 0 - 3 + 1) = 0 := by linear_combination he
    rcases mul_eq_zero.mp this with h | h
    · left; linarith
    · right; linarith
  have hM0 := ra_113_eq_11_11.2.1
  have hX : (↑(T⁻¹ * (T * (S * T⁻¹ * S⁻¹)) * T⁻¹⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) =
      !![1, 1; 1, 2] := by
    rw [coe_mul, coe_mul, inv_inv, coe_T_inv, coe_T, hM0]
    simp
  have hX00 : (T⁻¹ * (T * (S * T⁻¹ * S⁻¹)) * T⁻¹⁻¹) 0 0 = 1 := by rw [hX]; rfl
  have hX01 : (T⁻¹ * (T * (S * T⁻¹ * S⁻¹)) * T⁻¹⁻¹) 0 1 = 1 := by rw [hX]; rfl
  have hX10 : (T⁻¹ * (T * (S * T⁻¹ * S⁻¹)) * T⁻¹⁻¹) 1 0 = 1 := by rw [hX]; rfl
  have hX11 : (T⁻¹ * (T * (S * T⁻¹ * S⁻¹)) * T⁻¹⁻¹) 1 1 = 2 := by rw [hX]; rfl
  have hCX : IsConj (T * (S * T⁻¹ * S⁻¹)) (T⁻¹ * (T * (S * T⁻¹ * S⁻¹)) * T⁻¹⁻¹) :=
    isConj_iff.mpr ⟨T⁻¹, rfl⟩
  rcases Int.eq_one_or_neg_one_of_mul_eq_one' hbc with ⟨hb1, hc1⟩ | ⟨hb1, hc1⟩ <;>
    rcases ha with ha | ha
  · -- (2, 1, 1, 1): g = T T′
    have hd1 : g 1 1 = 1 := by linarith
    have : T * (S * T⁻¹ * S⁻¹) = g := Subtype.ext (by rw [hM0, ra_aux_mat g ha hb1 hc1 hd1])
    rw [this]
  · -- (1, 1, 1, 2)
    have hd1 : g 1 1 = 2 := by linarith
    have : T⁻¹ * (T * (S * T⁻¹ * S⁻¹)) * T⁻¹⁻¹ = g :=
      Subtype.ext (by rw [hX, ra_aux_mat g ha hb1 hc1 hd1])
    rwa [this] at hCX
  · -- (2, -1, -1, 1) = S (1, 1, 1, 2) S⁻¹
    have hd1 : g 1 1 = 1 := by linarith
    refine hCX.trans (isConj_iff.mpr ⟨S, Subtype.ext ?_⟩)
    rw [ra_aux_conjS, hX00, hX01, hX10, hX11, ra_aux_mat g ha hb1 hc1 hd1]
  · -- (1, -1, -1, 2) = S (2, 1, 1, 1) S⁻¹
    have hd1 : g 1 1 = 2 := by linarith
    refine isConj_iff.mpr ⟨S, Subtype.ext ?_⟩
    rw [ra_aux_conjS, hM0, ra_aux_mat g ha hb1 hc1 hd1]
    simp

/-- Every trace-3 element of SL(2, ℤ) is conjugate to T T′ (descent on |c|). -/
private lemma ra_aux_trace3 (N : ℕ) : ∀ g : SL(2, ℤ), (g 1 0).natAbs = N →
    g 0 0 + g 1 1 = 3 → IsConj (T * (S * T⁻¹ * S⁻¹)) g := by
  induction N using Nat.strong_induction_on with
  | _ N ih =>
  intro g hN htr
  have hd := ra_aux_det g
  have hc0 : g 1 0 ≠ 0 := by
    intro hc
    rw [hc, mul_zero, sub_zero] at hd
    rcases Int.eq_one_or_neg_one_of_mul_eq_one' hd with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;>
      rw [h1, h2] at htr <;> norm_num at htr
  obtain ⟨k, hk⟩ := ra_aux_shift (g 0 0) (g 1 0) hc0
  have hE := ra_aux_conjT g k
  have e00 : (T ^ k * g * (T ^ k)⁻¹) 0 0 = g 0 0 + k * g 1 0 := by rw [hE]; rfl
  have e01 : (T ^ k * g * (T ^ k)⁻¹) 0 1 = g 0 1 + k * g 1 1 - k * (g 0 0 + k * g 1 0) := by
    rw [hE]; rfl
  have e10 : (T ^ k * g * (T ^ k)⁻¹) 1 0 = g 1 0 := by rw [hE]; rfl
  have e11 : (T ^ k * g * (T ^ k)⁻¹) 1 1 = g 1 1 - k * g 1 0 := by rw [hE]; rfl
  suffices h : IsConj (T * (S * T⁻¹ * S⁻¹)) (T ^ k * g * (T ^ k)⁻¹) by
    exact h.trans (isConj_iff.mpr ⟨(T ^ k)⁻¹, by group⟩)
  set g' := T ^ k * g * (T ^ k)⁻¹ with hg'
  have htr' : g' 0 0 + g' 1 1 = 3 := by rw [e00, e11]; linarith
  by_cases hb : |g' 0 1| < |g' 1 0|
  · have hS := ra_aux_conjS g'
    have s00 : (S * g' * S⁻¹) 0 0 = g' 1 1 := by rw [hS]; rfl
    have s10 : (S * g' * S⁻¹) 1 0 = -g' 0 1 := by rw [hS]; rfl
    have s11 : (S * g' * S⁻¹) 1 1 = g' 0 0 := by rw [hS]; rfl
    have hlt : ((S * g' * S⁻¹) 1 0).natAbs < N := by
      rw [s10, Int.natAbs_neg, ← hN, ← e10]
      have := hb
      rw [Int.abs_eq_natAbs, Int.abs_eq_natAbs] at this
      exact_mod_cast this
    have := ih _ hlt (S * g' * S⁻¹) rfl (by rw [s00, s11]; linarith)
    exact this.trans (isConj_iff.mpr ⟨S⁻¹, by group⟩)
  · push Not at hb
    exact ra_aux_reduced g' htr' (by rw [e00, e10]; exact hk) hb

end

/-- L:RA-113 · §11.5: T T′ is the minimal hyperbolic element — hyperbolic, of least |trace| among
hyperbolics, and every hyperbolic of least |trace| is conjugate to it in PSL(2,ℤ).
Locus: B1-PUB.md l. 3666–3667, 3675–3676 · pdf `e08954fc` p. 86. -/
theorem ra_113_minimal_hyperbolic :
    (↑(T * (S * T⁻¹ * S⁻¹)) : Matrix (Fin 2) (Fin 2) ℤ).IsHyperbolic ∧
      (∀ g : SL(2, ℤ), (g : Matrix (Fin 2) (Fin 2) ℤ).IsHyperbolic →
        |Matrix.trace (↑(T * (S * T⁻¹ * S⁻¹)) : Matrix (Fin 2) (Fin 2) ℤ)| ≤
          |Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ)|) ∧
      ∀ g : SL(2, ℤ), (g : Matrix (Fin 2) (Fin 2) ℤ).IsHyperbolic →
        (∀ h : SL(2, ℤ), (h : Matrix (Fin 2) (Fin 2) ℤ).IsHyperbolic →
          |Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ)| ≤
            |Matrix.trace (h : Matrix (Fin 2) (Fin 2) ℤ)|) →
        IsConj (QuotientGroup.mk (T * (S * T⁻¹ * S⁻¹)) : PSL(2, ℤ)) (QuotientGroup.mk g) := by
  open Matrix Matrix.SpecialLinearGroup in
  have htrM0 := ra_113_traces.1
  have hyp : ∀ g : SL(2, ℤ), (g : Matrix (Fin 2) (Fin 2) ℤ).IsHyperbolic ↔
      4 < Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ) ^ 2 := by
    intro g
    simp only [Matrix.IsHyperbolic, discr_fin_two, Matrix.SpecialLinearGroup.det_coe]
    constructor <;> intro h <;> linarith
  have hge : ∀ g : SL(2, ℤ), (g : Matrix (Fin 2) (Fin 2) ℤ).IsHyperbolic →
      3 ≤ |Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ)| := by
    intro g hg
    have h4 := (hyp g).mp hg
    by_contra h
    push Not at h
    have h2 : |Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ)| ≤ 2 := by
      linarith [Int.add_one_le_of_lt h]
    nlinarith [sq_abs (Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ)),
      abs_nonneg (Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ))]
  have hM0hyp : (↑(T * (S * T⁻¹ * S⁻¹)) : Matrix (Fin 2) (Fin 2) ℤ).IsHyperbolic := by
    rw [hyp, htrM0]
    norm_num
  refine ⟨hM0hyp, ?_, ?_⟩
  · intro g hg
    rw [htrM0]
    simpa using hge g hg
  · intro g hg hmin
    have h1 := hmin _ hM0hyp
    have h2 := hge g hg
    rw [htrM0] at h1
    have h3 : |Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ)| = 3 := by
      simp at h1
      linarith
    rw [abs_eq (by norm_num), trace_fin_two] at h3
    rcases h3 with h | h
    · exact ra_aux_isConj_map (ra_aux_trace3 _ g rfl h)
    · have := ra_aux_trace3 _ (-g) rfl (by simp only [coe_neg, Matrix.neg_apply]; linarith)
      rw [← ra_aux_mk_neg g]
      exact ra_aux_isConj_map this

end RootAtlas.Parabolic
