import Mathlib

/-!
# Unit RootAtlas.Axes (`RootAtlas/Axes`) — proofs

Proofs of the nine theorems of `RootAtlas/Axes/Challenge.lean` (legs RA-055a, RA-056, RA-079,
RA-112a of *The Root Atlas of the Modular Neighborhood*; served source `B1-PUB.md` prefix
`4467dd95`, served PDF prefix `e08954fc`). This module does not import the Challenge: it restates
the `open scoped` line, the namespace and the seven definitions byte for byte, then proves every
one of the nine under its Challenge name and statement. Helper lemmas carry the `ra_aux_` prefix.

The geometric core is one lemma, `ra_aux_infDist_circle`: the distance from a point `z` to the
geodesic `|w| = R` is attained, with `cosh d = √K / (2 Im z · R)`,
`K = (|z|² + R²)² − 4 R² (Re z)²` (a sum-of-squares identity gives the lower bound). The axis
of `TST` is identified with the semicircle `|z|² = λ² − 1` from `IsBdryFix` and `axis`
(`ra_aux_axis_TST`). The fundamental-unit clause is a descent by multiplication with `φ^{±1}`
inside `{(x + y√5)/2 : x² − 5y² = ±4}` (`ra_aux_desc`). The printed decimals are closed with
mathlib's `Real.exp_bound'` and `Real.sum_le_exp_of_nonneg` against rational bounds.
-/

open scoped MatrixGroups UpperHalfPlane

namespace RootAtlas.Axes

/-- [Hk] `S = [[0, -1], [1, 0]]` in `SL(2, ℝ)` (B1-PUB l. 1413, (5.2); l. 2206, (7.1)). -/
noncomputable def heckeS : SL(2, ℝ) :=
  ⟨!![0, -1; 1, 0], by norm_num [Matrix.det_fin_two_of]⟩

/-- [Hk] `T = [[1, λ], [0, 1]]` in `SL(2, ℝ)` (B1-PUB l. 1414, (5.2)). -/
noncomputable def heckeT (lam : ℝ) : SL(2, ℝ) :=
  ⟨!![1, lam; 0, 1], by norm_num [Matrix.det_fin_two_of]⟩

/-- [Hk] the Hecke group `G(λ) = ⟨S, T⟩ ≤ SL(2, ℝ)`; at `λ = λ_q = 2 cos(π/q)` its image in
`PSL(2, ℝ)` is the paper's `G(q)` (B1-PUB l. 1411–1415, (5.2); l. 335–338, (2.1)). -/
noncomputable def heckeGroup (lam : ℝ) : Subgroup SL(2, ℝ) :=
  Subgroup.closure {heckeS, heckeT lam}

/-- [Ax] `r : ℝ` is a fixed point of the Möbius map `z ↦ (az + b)/(cz + d)` of `M` on the
real boundary line (the endpoints of an axis; B1-PUB l. 1749, l. 2225–2227). -/
def IsBdryFix (M : SL(2, ℝ)) (r : ℝ) : Prop :=
  M 1 0 * r + M 1 1 ≠ 0 ∧ (M 0 0 * r + M 0 1) / (M 1 0 * r + M 1 1) = r

/-- [Ax] the axis of `M`: the geodesic of `ℍ` between two distinct real fixed points
`r₁ ≠ r₂`, the semicircle on the diameter `[r₁, r₂]` (B1-PUB l. 283, l. 1749). -/
def axis (M : SL(2, ℝ)) : Set ℍ :=
  {z | ∃ r₁ r₂ : ℝ, r₁ ≠ r₂ ∧ IsBdryFix M r₁ ∧ IsBdryFix M r₂ ∧
    (z.re - r₁) * (z.re - r₂) + z.im ^ 2 = 0}

/-- (x + y√D)/2 has norm ±1: x² − D y² = ±4 (the form of (3.9), (3.15)).
Defining locus: ε_D and Reg, §1.5, B1-PUB l. 286–287; restated from `specs/RA-022.md` §3. -/
def IsUnitPair (D : ℕ) (x y : ℤ) : Prop :=
  x ^ 2 - (D : ℤ) * y ^ 2 = 4 ∨ x ^ 2 - (D : ℤ) * y ^ 2 = -4

/-- ε = (u + v√D)/2 is the fundamental unit: a unit > 1 generating the units up to sign.
Defining locus: ε_D and Reg, §1.5, B1-PUB l. 286–287; restated from `specs/RA-022.md` §3. -/
def IsFundUnit (D : ℕ) (u v : ℤ) : Prop :=
  IsUnitPair D u v ∧ 1 < ((u : ℝ) + v * Real.sqrt D) / 2 ∧
    ∀ x y : ℤ, IsUnitPair D x y → ∃ k : ℤ,
      ((x : ℝ) + y * Real.sqrt D) / 2 = (((u : ℝ) + v * Real.sqrt D) / 2) ^ k ∨
      ((x : ℝ) + y * Real.sqrt D) / 2 = -(((u : ℝ) + v * Real.sqrt D) / 2) ^ k

/-! ### Helper lemmas for the proofs -/

lemma ra_aux_TST_coe (lam : ℝ) :
    ((heckeT lam * heckeS * heckeT lam : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) =
      !![lam, lam ^ 2 - 1; 1, lam] := by
  rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mul]
  simp only [heckeT, heckeS, Matrix.SpecialLinearGroup.coe_mk, Matrix.mul_fin_two]
  ext i j; fin_cases i <;> fin_cases j <;> simp <;> ring

lemma ra_aux_TST_apply (lam : ℝ) :
    (heckeT lam * heckeS * heckeT lam) 0 0 = lam ∧
    (heckeT lam * heckeS * heckeT lam) 0 1 = lam ^ 2 - 1 ∧
    (heckeT lam * heckeS * heckeT lam) 1 0 = 1 ∧
    (heckeT lam * heckeS * heckeT lam) 1 1 = lam := by
  have h := ra_aux_TST_coe lam
  refine ⟨?_, ?_, ?_, ?_⟩
  · simpa using congrFun (congrFun h 0) 0
  · simpa using congrFun (congrFun h 0) 1
  · simpa using congrFun (congrFun h 1) 0
  · simpa using congrFun (congrFun h 1) 1

/-- The fixed points of `TST` on the boundary: `r² = λ² − 1`. -/
lemma ra_aux_bdryFix_iff (lam r : ℝ) :
    IsBdryFix (heckeT lam * heckeS * heckeT lam) r ↔ r ^ 2 = lam ^ 2 - 1 := by
  obtain ⟨h00, h01, h10, h11⟩ := ra_aux_TST_apply lam
  unfold IsBdryFix
  rw [h00, h01, h10, h11]
  constructor
  · rintro ⟨hne, h⟩
    rw [div_eq_iff hne] at h
    nlinarith
  · intro h
    have hne : 1 * r + lam ≠ 0 := by
      intro h0
      have : r = -lam := by linarith
      rw [this] at h
      nlinarith
    refine ⟨hne, ?_⟩
    rw [div_eq_iff hne]
    nlinarith

lemma ra_aux_axis_TST (lam : ℝ) (hl : 1 < lam) (z : ℍ) :
    z ∈ axis (heckeT lam * heckeS * heckeT lam) ↔ z.re ^ 2 + z.im ^ 2 = lam ^ 2 - 1 := by
  have hc : 0 < lam ^ 2 - 1 := by nlinarith
  unfold axis
  simp only [Set.mem_ofPred_eq, ra_aux_bdryFix_iff lam]
  constructor
  · rintro ⟨r₁, r₂, hne, h1, h2, h⟩
    have h12 : r₂ = -r₁ := by
      have : (r₁ - r₂) * (r₁ + r₂) = 0 := by nlinarith
      rcases mul_eq_zero.mp this with h3 | h3
      · exact absurd (by linarith) hne
      · linarith
    subst h12
    nlinarith
  · intro h
    refine ⟨Real.sqrt (lam ^ 2 - 1), -Real.sqrt (lam ^ 2 - 1), ?_, ?_, ?_, ?_⟩
    · have := Real.sqrt_pos.mpr hc
      linarith
    · exact Real.sq_sqrt hc.le
    · rw [neg_sq]; exact Real.sq_sqrt hc.le
    · have := Real.sq_sqrt hc.le
      nlinarith

lemma ra_aux_lam4 : 2 * Real.cos (Real.pi / 4) = Real.sqrt 2 := by
  rw [Real.cos_pi_div_four]; ring

/-- `cosh d(z, w)` in coordinates, with `|w|²` kept together. -/
lemma ra_aux_cosh_dist (z w : ℍ) :
    Real.cosh (dist z w) =
      (z.re ^ 2 + z.im ^ 2 + (w.re ^ 2 + w.im ^ 2) - 2 * z.re * w.re) / (2 * z.im * w.im) := by
  rw [UpperHalfPlane.cosh_dist']
  congr 1
  ring

/-- The distance from a point `z` to the geodesic `|w| = R` (a semicircle about `0`): it is
attained, and its `cosh` is `√K / (2 Im z R)` with `K = (|z|² + R²)² − 4 R² (Re z)²`. -/
lemma ra_aux_infDist_circle (z : ℍ) (R : ℝ) (hR : 0 < R) (s : Set ℍ)
    (hs : ∀ w : ℍ, w ∈ s ↔ w.re ^ 2 + w.im ^ 2 = R ^ 2) :
    ∃ w₀ ∈ s, Metric.infDist z s = dist z w₀ ∧
      Real.cosh (dist z w₀) =
        Real.sqrt ((z.re ^ 2 + z.im ^ 2 + R ^ 2) ^ 2 - 4 * R ^ 2 * z.re ^ 2) / (2 * z.im * R) := by
  have hy0 : 0 < z.im := z.im_pos
  have hPpos : 0 < z.re ^ 2 + z.im ^ 2 + R ^ 2 := by positivity
  obtain ⟨P, hP⟩ : ∃ P : ℝ, P = z.re ^ 2 + z.im ^ 2 + R ^ 2 := ⟨_, rfl⟩
  obtain ⟨K, hK⟩ : ∃ K : ℝ, K = P ^ 2 - 4 * R ^ 2 * z.re ^ 2 := ⟨_, rfl⟩
  rw [← hP, ← hK]
  have hP0 : 0 < P := hP ▸ hPpos
  have hK0 : 0 < K := by
    have : K = (z.re ^ 2 + z.im ^ 2 - R ^ 2) ^ 2 + 4 * R ^ 2 * z.im ^ 2 := by rw [hK, hP]; ring
    rw [this]; positivity
  obtain ⟨k, hk⟩ : ∃ k : ℝ, k = Real.sqrt K := ⟨_, rfl⟩
  rw [← hk]
  have hk0 : 0 < k := hk ▸ Real.sqrt_pos.mpr hK0
  have hkk : k ^ 2 = K := hk ▸ Real.sq_sqrt hK0.le
  obtain ⟨u₀, hu₀⟩ : ∃ u : ℝ, u = 2 * R ^ 2 * z.re / P := ⟨_, rfl⟩
  obtain ⟨v₀, hv₀⟩ : ∃ v : ℝ, v = R * k / P := ⟨_, rfl⟩
  have hv0 : 0 < v₀ := by rw [hv₀]; positivity
  let w₀ : ℍ := UpperHalfPlane.mk ⟨u₀, v₀⟩ hv0
  have hw₀re : w₀.re = u₀ := rfl
  have hw₀im : w₀.im = v₀ := rfl
  have huv : u₀ ^ 2 + v₀ ^ 2 = R ^ 2 := by
    rw [hu₀, hv₀, div_pow, div_pow, ← add_div, div_eq_iff (by positivity)]
    linear_combination R ^ 2 * hkk + R ^ 2 * hK
  have hw₀s : w₀ ∈ s := by rw [hs, hw₀re, hw₀im]; exact huv
  -- the value at `w₀`
  have e1 : z.re ^ 2 + z.im ^ 2 + R ^ 2 - 2 * z.re * u₀ = k ^ 2 / P := by
    rw [hu₀, hkk, hK, ← hP]
    field_simp
    ring
  have hval : Real.cosh (dist z w₀) = k / (2 * z.im * R) := by
    rw [ra_aux_cosh_dist, hw₀re, hw₀im, huv, e1, hv₀]
    field_simp
  -- the lower bound at every point of the circle
  have hlow : ∀ w ∈ s, k / (2 * z.im * R) ≤ Real.cosh (dist z w) := by
    intro w hw
    rw [hs] at hw
    have hv : 0 < w.im := w.im_pos
    rw [ra_aux_cosh_dist, hw, div_le_div_iff₀ (by positivity) (by positivity)]
    have hpos : 0 < z.re ^ 2 + z.im ^ 2 + R ^ 2 - 2 * z.re * w.re := by
      have : z.re ^ 2 + z.im ^ 2 + R ^ 2 - 2 * z.re * w.re =
          (z.re - w.re) ^ 2 + z.im ^ 2 + w.im ^ 2 := by linear_combination hw.symm
      rw [this]; positivity
    rw [← hP] at hpos ⊢
    have hsq : (k * w.im) ^ 2 ≤ (R * (P - 2 * z.re * w.re)) ^ 2 := by
      have : (R * (P - 2 * z.re * w.re)) ^ 2 - (k * w.im) ^ 2 =
          (P * w.re - 2 * R ^ 2 * z.re) ^ 2 := by
        linear_combination (-w.im ^ 2) * hkk + (-w.im ^ 2) * hK +
          (-(P ^ 2 - 4 * R ^ 2 * z.re ^ 2)) * hw
      nlinarith [sq_nonneg (P * w.re - 2 * R ^ 2 * z.re)]
    have h1 : k * w.im ≤ R * (P - 2 * z.re * w.re) := by
      have ha : 0 ≤ k * w.im := by positivity
      have hb : 0 ≤ R * (P - 2 * z.re * w.re) := by positivity
      nlinarith
    nlinarith
  have hmin : ∀ w ∈ s, dist z w₀ ≤ dist z w := by
    intro w hw
    have := hlow w hw
    rw [← hval, Real.cosh_le_cosh, abs_of_nonneg dist_nonneg, abs_of_nonneg dist_nonneg] at this
    exact this
  refine ⟨w₀, hw₀s, ?_, hval⟩
  apply le_antisymm (Metric.infDist_le_dist_of_mem hw₀s)
  exact (Metric.le_infDist ⟨w₀, hw₀s⟩).mpr hmin

/-- From the `cosh` value, the `sinh` value: `sinh d = |(|z|² − R²)| / (2 Im z R)`. -/
lemma ra_aux_sinh_of_cosh (z : ℍ) (R : ℝ) (hR : 0 < R) (d : ℝ) (hd : 0 ≤ d)
    (h : Real.cosh d =
      Real.sqrt ((z.re ^ 2 + z.im ^ 2 + R ^ 2) ^ 2 - 4 * R ^ 2 * z.re ^ 2) / (2 * z.im * R)) :
    Real.sinh d = |z.re ^ 2 + z.im ^ 2 - R ^ 2| / (2 * z.im * R) := by
  have hy0 : 0 < z.im := z.im_pos
  have hK0 : 0 ≤ (z.re ^ 2 + z.im ^ 2 + R ^ 2) ^ 2 - 4 * R ^ 2 * z.re ^ 2 := by
    nlinarith [sq_nonneg (z.re ^ 2 + z.im ^ 2 - R ^ 2), mul_pos (mul_pos hR hR) (mul_pos hy0 hy0)]
  have hs0 : 0 ≤ Real.sinh d := Real.sinh_nonneg_iff.mpr hd
  have hsq : Real.sinh d ^ 2 = (|z.re ^ 2 + z.im ^ 2 - R ^ 2| / (2 * z.im * R)) ^ 2 := by
    have hc := Real.cosh_sq d
    rw [h, div_pow, Real.sq_sqrt hK0] at hc
    rw [div_pow, sq_abs]
    have hne : (2 * z.im * R) ^ 2 ≠ 0 := by positivity
    field_simp at hc ⊢
    nlinarith [hc]
  exact (pow_left_inj₀ hs0 (by positivity) two_ne_zero).mp hsq

lemma ra_aux_lam5 : 2 * Real.cos (Real.pi / 5) = Real.goldenRatio := by
  rw [Real.cos_pi_div_five]; ring

lemma ra_aux_axis5 (z : ℍ) :
    z ∈ axis (heckeT (2 * Real.cos (Real.pi / 5)) * heckeS * heckeT (2 * Real.cos (Real.pi / 5))) ↔
      z.re ^ 2 + z.im ^ 2 = Real.sqrt Real.goldenRatio ^ 2 := by
  rw [ra_aux_lam5, ra_aux_axis_TST _ Real.one_lt_goldenRatio,
    Real.sq_sqrt Real.goldenRatio_pos.le, Real.goldenRatio_sq]
  constructor <;> intro h <;> linarith

/-- The distance from `i` to the axis of `TST` at `q = 5`, in `cosh` form. -/
lemma ra_aux_056_cosh :
    Real.cosh (Metric.infDist UpperHalfPlane.I
      (axis (heckeT (2 * Real.cos (Real.pi / 5)) * heckeS * heckeT (2 * Real.cos (Real.pi / 5))))) =
      (1 + Real.goldenRatio) / (2 * Real.sqrt Real.goldenRatio) := by
  have hφ := Real.goldenRatio_pos
  obtain ⟨w₀, -, hinf, hc⟩ := ra_aux_infDist_circle UpperHalfPlane.I (Real.sqrt Real.goldenRatio)
    (Real.sqrt_pos.mpr hφ) _ ra_aux_axis5
  rw [hinf, hc]
  simp only [UpperHalfPlane.I_re, UpperHalfPlane.I_im, Real.sq_sqrt hφ.le]
  have : ((0 : ℝ) ^ 2 + 1 ^ 2 + Real.goldenRatio) ^ 2 - 4 * Real.goldenRatio * 0 ^ 2 =
      (1 + Real.goldenRatio) ^ 2 := by ring
  rw [this, Real.sqrt_sq (by positivity)]
  ring

lemma ra_aux_cosh_half_log :
    Real.cosh (Real.log Real.goldenRatio / 2) =
      (1 + Real.goldenRatio) / (2 * Real.sqrt Real.goldenRatio) := by
  have hφ := Real.goldenRatio_pos
  have hs : 0 < Real.sqrt Real.goldenRatio := Real.sqrt_pos.mpr hφ
  have hss : Real.sqrt Real.goldenRatio ^ 2 = Real.goldenRatio := Real.sq_sqrt hφ.le
  rw [← Real.log_sqrt hφ.le, Real.cosh_log hs]
  field_simp
  rw [hss]
  ring

lemma ra_aux_056_dist :
    Metric.infDist UpperHalfPlane.I
      (axis (heckeT (2 * Real.cos (Real.pi / 5)) * heckeS * heckeT (2 * Real.cos (Real.pi / 5)))) =
      Real.log Real.goldenRatio / 2 := by
  have h := ra_aux_056_cosh
  rw [← ra_aux_cosh_half_log] at h
  have h0 : 0 ≤ Real.log Real.goldenRatio / 2 := by
    have := Real.log_nonneg Real.one_lt_goldenRatio.le
    linarith
  exact Real.cosh_strictMonoOn.injOn (Set.mem_Ici.mpr Metric.infDist_nonneg) (Set.mem_Ici.mpr h0) h

/-- The real number `(x + y√5)/2`. -/
private noncomputable def ra_aux_eps (x y : ℤ) : ℝ := ((x : ℝ) + y * Real.sqrt 5) / 2

private lemma ra_aux_s5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)

private lemma ra_aux_unit_iff (x y : ℤ) :
    IsUnitPair 5 x y ↔ x ^ 2 - 5 * y ^ 2 = 4 ∨ x ^ 2 - 5 * y ^ 2 = -4 := by
  unfold IsUnitPair; push_cast; rfl

/-- The norm: `ε · ε' = ±1`, `ε' = (x − y√5)/2`. -/
private lemma ra_aux_norm (x y : ℤ) (h : IsUnitPair 5 x y) :
    ra_aux_eps x y * (((x : ℝ) - y * Real.sqrt 5) / 2) = 1 ∨
      ra_aux_eps x y * (((x : ℝ) - y * Real.sqrt 5) / 2) = -1 := by
  rw [ra_aux_unit_iff] at h
  have s5 := ra_aux_s5
  unfold ra_aux_eps
  rcases h with h | h
  · left
    have h' : ((x : ℝ)) ^ 2 - 5 * (y : ℝ) ^ 2 = 4 := by exact_mod_cast h
    linear_combination h' / 4 - (y : ℝ) ^ 2 / 4 * s5
  · right
    have h' : ((x : ℝ)) ^ 2 - 5 * (y : ℝ) ^ 2 = -4 := by exact_mod_cast h
    linear_combination h' / 4 - (y : ℝ) ^ 2 / 4 * s5

/-- Parity: `x ≡ y (mod 2)` for a unit pair. -/
private lemma ra_aux_parity (x y : ℤ) (h : IsUnitPair 5 x y) : ∃ t : ℤ, x = y + 2 * t := by
  rw [ra_aux_unit_iff] at h
  have key : (2 : ℤ) ∣ x ^ 2 - 5 * y ^ 2 := by
    rcases h with h | h <;> rw [h] <;> norm_num
  have h2 : (2 : ℤ) ∣ (x - y) * (x + y) := by
    have : (x - y) * (x + y) = (x ^ 2 - 5 * y ^ 2) + 2 * (2 * y ^ 2) := by ring
    rw [this]; exact dvd_add key (dvd_mul_right _ _)
  have h3 : (2 : ℤ) ∣ x - y := by
    rcases Int.prime_two.dvd_mul.mp h2 with h | h
    · exact h
    · have : x - y = (x + y) - 2 * y := by ring
      rw [this]; exact dvd_sub h (dvd_mul_right 2 y)
  obtain ⟨t, ht⟩ := h3
  exact ⟨t, by linarith⟩

private lemma ra_aux_down (y t : ℤ) :
    ra_aux_eps (y + 2 * t) y = Real.goldenRatio * ra_aux_eps (2 * y - t) t := by
  unfold ra_aux_eps Real.goldenRatio
  push_cast
  linear_combination (-(t : ℝ) / 4) * ra_aux_s5

private lemma ra_aux_up (y t : ℤ) :
    ra_aux_eps (3 * y + t) (y + t) = Real.goldenRatio * ra_aux_eps (y + 2 * t) y := by
  unfold ra_aux_eps Real.goldenRatio
  push_cast
  linear_combination (-(y : ℝ) / 4) * ra_aux_s5

private lemma ra_aux_unit_down (y t : ℤ) (h : IsUnitPair 5 (y + 2 * t) y) :
    IsUnitPair 5 (2 * y - t) t := by
  rw [ra_aux_unit_iff] at h ⊢
  rcases h with h | h
  · right; linear_combination -h
  · left; linear_combination -h

private lemma ra_aux_unit_up (y t : ℤ) (h : IsUnitPair 5 (y + 2 * t) y) :
    IsUnitPair 5 (3 * y + t) (y + t) := by
  rw [ra_aux_unit_iff] at h ⊢
  rcases h with h | h
  · right; linear_combination -h
  · left; linear_combination -h

/-- The units in `[1, φ)`: only `1`. -/
private lemma ra_aux_base (x y : ℤ) (h : IsUnitPair 5 x y) (h1 : 1 ≤ ra_aux_eps x y)
    (h2 : ra_aux_eps x y < Real.goldenRatio) : ra_aux_eps x y = 1 := by
  have hn := ra_aux_norm x y h
  set e := ra_aux_eps x y with he
  set e' := ((x : ℝ) - y * Real.sqrt 5) / 2 with he'
  have hs : 2 < Real.sqrt 5 := by
    rw [Real.lt_sqrt (by norm_num)]; norm_num
  have hs' : Real.sqrt 5 < 3 := by
    rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have hb : -1 ≤ e' ∧ e' ≤ 1 := by
    rcases hn with hn | hn
    · constructor <;> nlinarith
    · constructor <;> nlinarith
  have hφ : Real.goldenRatio < 3 := by unfold Real.goldenRatio; linarith
  have hxr : (x : ℝ) = e + e' := by rw [he, he']; unfold ra_aux_eps; ring
  have hyr : (y : ℝ) * Real.sqrt 5 = e - e' := by rw [he, he']; unfold ra_aux_eps; ring
  have hx1 : (-1 : ℝ) < x := by linarith
  have hx2 : (x : ℝ) < 4 := by linarith
  have hy1 : (-1 : ℝ) < y := by nlinarith
  have hy2 : (y : ℝ) < 2 := by nlinarith
  have hx1' : -1 < x := by exact_mod_cast hx1
  have hx2' : x < 4 := by exact_mod_cast hx2
  have hy1' : -1 < y := by exact_mod_cast hy1
  have hy2' : y < 2 := by exact_mod_cast hy2
  rw [ra_aux_unit_iff] at h
  interval_cases x <;> interval_cases y <;> norm_num at h
  · -- (1, 1): e = φ
    exfalso
    have : e = Real.goldenRatio := by rw [he]; unfold ra_aux_eps Real.goldenRatio; push_cast; ring
    linarith
  · rw [he]; unfold ra_aux_eps; push_cast; ring
  · -- (3, 1): e = φ²
    exfalso
    have : e = Real.goldenRatio + 1 := by
      rw [he]; unfold ra_aux_eps Real.goldenRatio; push_cast; ring
    linarith

private lemma ra_aux_desc (n : ℤ) : ∀ x y : ℤ, IsUnitPair 5 x y →
    Real.goldenRatio ^ n ≤ ra_aux_eps x y → ra_aux_eps x y < Real.goldenRatio ^ (n + 1) →
      ra_aux_eps x y = Real.goldenRatio ^ n := by
  have hφ := Real.goldenRatio_pos
  have hφ' : Real.goldenRatio ≠ 0 := hφ.ne'
  induction n using Int.induction_on with
  | zero =>
    intro x y h h1 h2
    simp only [zpow_zero, zero_add, zpow_one] at h1 h2 ⊢
    exact ra_aux_base x y h h1 h2
  | succ i ih =>
    intro x y h h1 h2
    obtain ⟨t, rfl⟩ := ra_aux_parity x y h
    rw [ra_aux_down] at h1 h2 ⊢
    have hu := ra_aux_unit_down y t h
    have a : Real.goldenRatio ^ ((i : ℤ) + 1) = Real.goldenRatio ^ (i : ℤ) * Real.goldenRatio :=
      zpow_add_one₀ hφ' _
    have b : Real.goldenRatio ^ ((i : ℤ) + 1 + 1) =
        Real.goldenRatio ^ ((i : ℤ) + 1) * Real.goldenRatio := zpow_add_one₀ hφ' _
    rw [a] at h1
    rw [b] at h2
    have h1' : Real.goldenRatio ^ (i : ℤ) ≤ ra_aux_eps (2 * y - t) t := by
      by_contra hc
      rw [not_le] at hc
      nlinarith
    have h2' : ra_aux_eps (2 * y - t) t < Real.goldenRatio ^ ((i : ℤ) + 1) := by
      by_contra hc
      rw [not_lt] at hc
      nlinarith
    have e := ih _ _ hu h1' h2'
    rw [e, a]; ring
  | pred i ih =>
    intro x y h h1 h2
    obtain ⟨t, rfl⟩ := ra_aux_parity x y h
    have hu := ra_aux_unit_up y t h
    have c : Real.goldenRatio ^ (-(i : ℤ)) =
        Real.goldenRatio ^ (-(i : ℤ) - 1) * Real.goldenRatio := by
      rw [← zpow_add_one₀ hφ']; ring_nf
    have d : Real.goldenRatio ^ (-(i : ℤ) + 1) = Real.goldenRatio ^ (-(i : ℤ)) * Real.goldenRatio :=
      zpow_add_one₀ hφ' _
    rw [show -(i : ℤ) - 1 + 1 = -(i : ℤ) by ring] at h2
    have h1' : Real.goldenRatio ^ (-(i : ℤ)) ≤ ra_aux_eps (3 * y + t) (y + t) := by
      rw [ra_aux_up, c]; nlinarith
    have h2' : ra_aux_eps (3 * y + t) (y + t) < Real.goldenRatio ^ (-(i : ℤ) + 1) := by
      rw [ra_aux_up, d]; nlinarith
    have e := ih _ _ hu h1' h2'
    rw [ra_aux_up, c] at e
    have e' : Real.goldenRatio * ra_aux_eps (y + 2 * t) y =
        Real.goldenRatio * Real.goldenRatio ^ (-(i : ℤ) - 1) := by rw [e]; ring
    exact mul_left_cancel₀ hφ' e'

private lemma ra_aux_fundUnit : IsFundUnit 5 1 1 := by
  have hφ := Real.goldenRatio_pos
  have hgr : (((1 : ℤ) : ℝ) + ((1 : ℤ) : ℝ) * Real.sqrt ((5 : ℕ) : ℝ)) / 2 = Real.goldenRatio := by
    unfold Real.goldenRatio; push_cast; ring
  refine ⟨by rw [ra_aux_unit_iff]; norm_num, by rw [hgr]; exact Real.one_lt_goldenRatio, ?_⟩
  intro x y h
  rw [hgr]
  have hval : ((x : ℝ) + y * Real.sqrt ((5 : ℕ) : ℝ)) / 2 = ra_aux_eps x y := by
    unfold ra_aux_eps; push_cast; ring
  rw [hval]
  have hne : ra_aux_eps x y ≠ 0 := by
    intro h0
    rcases ra_aux_norm x y h with hn | hn <;> rw [h0, zero_mul] at hn <;> norm_num at hn
  rcases lt_or_gt_of_ne hne with hneg | hpos
  · have hu : IsUnitPair 5 (-x) (-y) := by
      rw [ra_aux_unit_iff] at h ⊢
      rcases h with h | h
      · left; linear_combination h
      · right; linear_combination h
    have hm : ra_aux_eps (-x) (-y) = -ra_aux_eps x y := by unfold ra_aux_eps; push_cast; ring
    obtain ⟨n, hn1, hn2⟩ := exists_mem_Ico_zpow (show 0 < ra_aux_eps (-x) (-y) by rw [hm]; linarith)
      Real.one_lt_goldenRatio
    refine ⟨n, Or.inr ?_⟩
    have := ra_aux_desc n (-x) (-y) hu hn1 hn2
    rw [hm] at this
    linarith
  · obtain ⟨n, hn1, hn2⟩ := exists_mem_Ico_zpow hpos Real.one_lt_goldenRatio
    exact ⟨n, Or.inl (ra_aux_desc n x y h hn1 hn2)⟩

/-- The algebra of (5.40)–(5.41), for any `g > 0` with `g² = g + 1` and `s = √g`. -/
private lemma ra_aux_chain_alg (g s : ℝ) (hg : 0 < g) (hsq : g ^ 2 = g + 1) (hs : 0 < s)
    (hss : s ^ 2 = g) :
    (1 + g) / (2 * s) = g ^ 2 / (2 * s) ∧ g ^ 2 / (2 * s) = g * s / 2 ∧
      (1 + g) / (2 * s) = (s + s⁻¹) / 2 ∧ (s + s⁻¹) / 2 = s⁻¹ * ((g + 1) / 2) ∧
      s⁻¹ * ((g + 1) / 2) = s⁻¹ * (g ^ 2 / 2) ∧ s⁻¹ * (g ^ 2 / 2) = g * s / 2 := by
  have hs' : s ≠ 0 := hs.ne'
  refine ⟨by rw [hsq, add_comm], ?_, ?_, ?_, by rw [hsq], ?_⟩
  · rw [div_eq_div_iff (by positivity) (by norm_num)]
    linear_combination (-2 * g) * hss
  · field_simp
    linear_combination (-1 : ℝ) * hss
  · field_simp
    linear_combination hss
  · field_simp
    linear_combination (-1 : ℝ) * hss

/-- Entries of an `SL(2, ℝ)` element from its matrix. -/
lemma ra_aux_entries (M : SL(2, ℝ)) (a b c d : ℝ)
    (h : (M : Matrix (Fin 2) (Fin 2) ℝ) = !![a, b; c, d]) :
    M 0 0 = a ∧ M 0 1 = b ∧ M 1 0 = c ∧ M 1 1 = d := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · simpa using congrFun (congrFun h 0) 0
  · simpa using congrFun (congrFun h 0) 1
  · simpa using congrFun (congrFun h 1) 0
  · simpa using congrFun (congrFun h 1) 1

/-- The Möbius action of `SL(2, ℝ)` on `ℍ`, in `ℂ`. -/
lemma ra_aux_smul_coe (g : SL(2, ℝ)) (z : ℍ) :
    ((g • z : ℍ) : ℂ) = ((g 0 0 : ℂ) * z + (g 0 1 : ℂ)) / ((g 1 0 : ℂ) * z + (g 1 1 : ℂ)) := by
  rw [UpperHalfPlane.coe_specialLinearGroup_apply]
  simp

/-- A fixed point from the fixed-point equation. -/
lemma ra_aux_fix (g : SL(2, ℝ)) (z : ℍ) (hd : (g 1 0 : ℂ) * z + (g 1 1 : ℂ) ≠ 0)
    (h : (g 0 0 : ℂ) * z + (g 0 1 : ℂ) = z * ((g 1 0 : ℂ) * z + (g 1 1 : ℂ))) : g • z = z := by
  apply UpperHalfPlane.ext
  rw [ra_aux_smul_coe, div_eq_iff hd]
  exact h

lemma ra_aux_TS_coe (lam : ℝ) :
    ((heckeT lam * heckeS : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) = !![lam, -1; 1, 0] := by
  rw [Matrix.SpecialLinearGroup.coe_mul]
  simp only [heckeT, heckeS, Matrix.SpecialLinearGroup.coe_mk, Matrix.mul_fin_two]
  ext i j; fin_cases i <;> fin_cases j <;> simp

lemma ra_aux_TS_sq_coe :
    (((heckeT (2 * Real.cos (Real.pi / 4)) * heckeS) ^ 2 : SL(2, ℝ)) :
      Matrix (Fin 2) (Fin 2) ℝ) = !![1, -Real.sqrt 2; Real.sqrt 2, -1] := by
  rw [Matrix.SpecialLinearGroup.coe_pow, ra_aux_TS_coe, ra_aux_lam4, sq, Matrix.mul_fin_two]
  have s2 : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
  ext i j; fin_cases i <;> fin_cases j <;> simp [s2] <;> norm_num

/-- The point `e^{iπ/4} = (√2/2)(1 + i)` of `ℍ`. -/
noncomputable def ra_aux_z4 : ℍ :=
  UpperHalfPlane.mk ⟨Real.sqrt 2 / 2, Real.sqrt 2 / 2⟩ (by simp)

lemma ra_aux_z4_coe : (ra_aux_z4 : ℂ) = ⟨Real.sqrt 2 / 2, Real.sqrt 2 / 2⟩ := rfl

lemma ra_aux_z4_re : ra_aux_z4.re = Real.sqrt 2 / 2 := rfl

lemma ra_aux_z4_im : ra_aux_z4.im = Real.sqrt 2 / 2 := rfl

lemma ra_aux_z4_exp :
    (ra_aux_z4 : ℂ) = Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * Complex.I) := by
  rw [Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin, Real.cos_pi_div_four,
    Real.sin_pi_div_four, ra_aux_z4_coe]
  apply Complex.ext <;> simp

/-- The coordinates of `A • w` for `A = TST` at `λ = √2`. -/
lemma ra_aux_A4_smul (w : ℍ) :
    let A : SL(2, ℝ) := heckeT (2 * Real.cos (Real.pi / 4)) * heckeS *
      heckeT (2 * Real.cos (Real.pi / 4))
    (A • w).re = (Real.sqrt 2 * (w.re ^ 2 + w.im ^ 2) + 3 * w.re + Real.sqrt 2) /
        ((w.re + Real.sqrt 2) ^ 2 + w.im ^ 2) ∧
      (A • w).im = w.im / ((w.re + Real.sqrt 2) ^ 2 + w.im ^ 2) := by
  intro A
  have hA : (A : Matrix (Fin 2) (Fin 2) ℝ) = !![Real.sqrt 2, 1; 1, Real.sqrt 2] := by
    rw [ra_aux_TST_coe, ra_aux_lam4, Real.sq_sqrt (by norm_num)]; norm_num
  obtain ⟨e1, e2, e3, e4⟩ := ra_aux_entries _ _ _ _ _ hA
  have hc := ra_aux_smul_coe A w
  rw [e1, e2, e3, e4] at hc
  have s2p : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have s3p : Real.sqrt 2 ^ 3 = 2 * Real.sqrt 2 := by rw [pow_succ, s2p]
  have s4p : Real.sqrt 2 ^ 4 = 4 := by rw [show 4 = 2 * 2 by rfl, pow_mul, s2p]; norm_num
  have hD : 0 < (w.re + Real.sqrt 2) ^ 2 + w.im ^ 2 := by
    have := w.im_pos; positivity
  have hD0 : (w.re + Real.sqrt 2) ^ 2 + w.im ^ 2 ≠ 0 := hD.ne'
  have hn : Complex.normSq ((1 : ℝ) * (w : ℂ) + (Real.sqrt 2 : ℂ)) =
      (w.re + Real.sqrt 2) ^ 2 + w.im ^ 2 := by
    rw [Complex.normSq_apply]; simp; ring
  constructor
  · rw [← UpperHalfPlane.coe_re, hc, Complex.div_re, hn]
    simp only [Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      Complex.add_im, Complex.mul_im, UpperHalfPlane.coe_re, UpperHalfPlane.coe_im]
    field_simp
    ring_nf; try simp only [s2p, s3p, s4p]; try ring_nf
  · rw [← UpperHalfPlane.coe_im, hc, Complex.div_im, hn]
    simp only [Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      Complex.add_im, Complex.mul_im, UpperHalfPlane.coe_re, UpperHalfPlane.coe_im]
    field_simp
    ring_nf; try simp only [s2p, s3p, s4p]; try ring_nf

lemma ra_aux_cosh_I_z4 : Real.cosh (dist UpperHalfPlane.I ra_aux_z4) = Real.sqrt 2 := by
  rw [UpperHalfPlane.cosh_dist', ra_aux_z4_re, ra_aux_z4_im, UpperHalfPlane.I_re,
    UpperHalfPlane.I_im]
  have s2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hs : 0 < Real.sqrt 2 := by positivity
  field_simp
  nlinarith

lemma ra_aux_dist_I_z4 : dist UpperHalfPlane.I ra_aux_z4 = Real.log (1 + Real.sqrt 2) := by
  have hs : 0 < Real.sqrt 2 := by positivity
  have s2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have h1 : Real.cosh (Real.log (1 + Real.sqrt 2)) = Real.sqrt 2 := by
    rw [Real.cosh_log (by positivity)]
    field_simp
    nlinarith
  have h0 : 0 ≤ Real.log (1 + Real.sqrt 2) := Real.log_nonneg (by linarith)
  exact Real.cosh_strictMonoOn.injOn (Set.mem_Ici.mpr dist_nonneg) (Set.mem_Ici.mpr h0)
    (ra_aux_cosh_I_z4.trans h1.symm)

lemma ra_aux_log_silver_lo : (0.881373587 : ℝ) ≤ Real.log (1 + Real.sqrt 2) := by
  rw [Real.le_log_iff_exp_le (by positivity)]
  have hs : (1.41421356237 : ℝ) ≤ Real.sqrt 2 := by
    rw [Real.le_sqrt (by norm_num) (by norm_num)]
    norm_num
  have hb := Real.exp_bound' (x := 0.881373587) (by norm_num) (by norm_num) (n := 16) (by norm_num)
  have hsum : (∑ m ∈ Finset.range 16, (0.881373587 : ℝ) ^ m / (m.factorial : ℝ)) +
      (0.881373587 : ℝ) ^ 16 * ((16 : ℕ) + 1) / (((16 : ℕ).factorial : ℝ) * (16 : ℕ)) ≤
        2.41421356237 := by
    norm_num [Finset.sum_range_succ, Nat.factorial]
  linarith

lemma ra_aux_log_silver_hi : Real.log (1 + Real.sqrt 2) < 0.8813735875 := by
  rw [Real.log_lt_iff_lt_exp (by positivity)]
  have hs : Real.sqrt 2 < 1.41421356238 := by
    rw [Real.sqrt_lt' (by norm_num)]
    norm_num
  have hb := Real.sum_le_exp_of_nonneg (x := 0.8813735875) (by norm_num) 16
  have hsum : (2.41421356238 : ℝ) <
      ∑ i ∈ Finset.range 16, (0.8813735875 : ℝ) ^ i / (i.factorial : ℝ) := by
    norm_num [Finset.sum_range_succ, Nat.factorial]
  linarith

/-- The home point `e^{iπ/5} = cos(π/5) + i sin(π/5)` of `ℍ`. -/
noncomputable def ra_aux_z5 : ℍ :=
  UpperHalfPlane.mk ⟨Real.cos (Real.pi / 5), Real.sin (Real.pi / 5)⟩
    (Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith [Real.pi_pos]))

lemma ra_aux_z5_re : ra_aux_z5.re = Real.cos (Real.pi / 5) := rfl

lemma ra_aux_z5_im : ra_aux_z5.im = Real.sin (Real.pi / 5) := rfl

lemma ra_aux_z5_exp :
    (ra_aux_z5 : ℂ) = Complex.exp (((Real.pi / 5 : ℝ) : ℂ) * Complex.I) := by
  apply Complex.ext
  · rw [Complex.exp_ofReal_mul_I_re]; rfl
  · rw [Complex.exp_ofReal_mul_I_im]; rfl

/-- `sinh` of the distance from the home point to the axis of `TST` at `q = 5`. -/
lemma ra_aux_112a_sinh :
    Real.sinh (Metric.infDist ra_aux_z5
      (axis (heckeT (2 * Real.cos (Real.pi / 5)) * heckeS * heckeT (2 * Real.cos (Real.pi / 5))))) =
      (Real.goldenRatio - 1) / (2 * Real.sqrt Real.goldenRatio * Real.sin (Real.pi / 5)) := by
  have hφ := Real.goldenRatio_pos
  have hR : 0 < Real.sqrt Real.goldenRatio := Real.sqrt_pos.mpr hφ
  obtain ⟨w₀, -, hinf, hc⟩ := ra_aux_infDist_circle ra_aux_z5 (Real.sqrt Real.goldenRatio) hR _
    ra_aux_axis5
  rw [hinf, ra_aux_sinh_of_cosh ra_aux_z5 _ hR _ dist_nonneg hc, ra_aux_z5_re, ra_aux_z5_im,
    Real.cos_sq_add_sin_sq, Real.sq_sqrt hφ.le,
    abs_of_neg (by linarith [Real.one_lt_goldenRatio] : 1 - Real.goldenRatio < 0)]
  ring

lemma ra_aux_112a_sq :
    ((Real.goldenRatio - 1) / (2 * Real.sqrt Real.goldenRatio * Real.sin (Real.pi / 5))) ^ 2 =
      (3 * Real.sqrt 5 - 5) / 10 := by
  have hφ := Real.goldenRatio_pos
  have hs5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  have hsin2 : Real.sin (Real.pi / 5) ^ 2 = (5 - Real.sqrt 5) / 8 := by
    rw [Real.sin_sq, Real.cos_pi_div_five]
    linear_combination (-1 / 16 : ℝ) * hs5
  have hsin : 0 < Real.sin (Real.pi / 5) :=
    Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith [Real.pi_pos])
  have h5 : 0 < Real.sqrt 5 := by positivity
  rw [div_pow, mul_pow, mul_pow, Real.sq_sqrt hφ.le, hsin2]
  unfold Real.goldenRatio
  rw [div_eq_div_iff (by nlinarith) (by norm_num)]
  linear_combination (-7 / 4 + 3 / 4 * Real.sqrt 5) * hs5

lemma ra_aux_s5_lo : (2.2360679774997896964091736687 : ℝ) ≤ Real.sqrt 5 := by
  rw [Real.le_sqrt (by norm_num) (by norm_num)]; norm_num

lemma ra_aux_s5_hi : Real.sqrt 5 ≤ (2.2360679774997896964091736688 : ℝ) := by
  rw [Real.sqrt_le_left (by norm_num)]; norm_num

lemma ra_aux_exp_a_hi :
    Real.exp 0.402359478108525093 ≤ (1.4953487812212205409396384195 : ℝ) := by
  have hb := Real.exp_bound' (x := 0.402359478108525093) (by norm_num) (by norm_num) (n := 20)
    (by norm_num)
  have hsum : (∑ m ∈ Finset.range 20, (0.402359478108525093 : ℝ) ^ m / (m.factorial : ℝ)) +
      (0.402359478108525093 : ℝ) ^ 20 * ((20 : ℕ) + 1) / (((20 : ℕ).factorial : ℝ) * (20 : ℕ)) ≤
        1.4953487812212205409396384195 := by
    norm_num [Finset.sum_range_succ, Nat.factorial]
  linarith

lemma ra_aux_exp_b_lo :
    (1.4953487812212205424349872004 : ℝ) ≤ Real.exp 0.402359478108525094 := by
  have hb := Real.sum_le_exp_of_nonneg (x := 0.402359478108525094) (by norm_num) 24
  have hsum : (1.4953487812212205424349872004 : ℝ) ≤
      ∑ i ∈ Finset.range 24, (0.402359478108525094 : ℝ) ^ i / (i.factorial : ℝ) := by
    norm_num [Finset.sum_range_succ, Nat.factorial]
  linarith

lemma ra_aux_sinh_a_hi :
    Real.sinh 0.402359478108525093 ≤
      ((1.4953487812212205409396384195 : ℝ) - (1.4953487812212205409396384195 : ℝ)⁻¹) / 2 := by
  rw [Real.sinh_eq, Real.exp_neg]
  have h := ra_aux_exp_a_hi
  have hp := Real.exp_pos (0.402359478108525093 : ℝ)
  have hi : (1.4953487812212205409396384195 : ℝ)⁻¹ ≤ (Real.exp 0.402359478108525093)⁻¹ :=
    inv_anti₀ hp h
  linarith

lemma ra_aux_sinh_b_lo :
    ((1.4953487812212205424349872004 : ℝ) - (1.4953487812212205424349872004 : ℝ)⁻¹) / 2 ≤
      Real.sinh 0.402359478108525094 := by
  rw [Real.sinh_eq, Real.exp_neg]
  have h := ra_aux_exp_b_lo
  have hi : (Real.exp 0.402359478108525094)⁻¹ ≤ (1.4953487812212205424349872004 : ℝ)⁻¹ :=
    inv_anti₀ (by norm_num) h
  linarith

/-! ### The nine theorems -/

/-- RA-055a — Prop 5.12, (5.36), at every Hecke order `q ≥ 3`, `λ = λ_q = 2 cos(π/q)`:
`TST = [[λ, λ² − 1], [1, λ]]` and `tr(TST) = 2λ`.
L:RA-055a · §5.6, Proposition 5.12, (5.36) · B1-PUB l. 1745–1748 · pdf `e08954fc`. -/
theorem ra_055a_TST (q : ℕ) (hq : 3 ≤ q) :
    let lam : ℝ := 2 * Real.cos (Real.pi / q)
    let S : Matrix (Fin 2) (Fin 2) ℝ := !![0, -1; 1, 0]
    let T : Matrix (Fin 2) (Fin 2) ℝ := !![1, lam; 0, 1]
    T * S * T = !![lam, lam ^ 2 - 1; 1, lam] ∧ (T * S * T).trace = 2 * lam := by
  intro lam S T
  have h : T * S * T = !![lam, lam ^ 2 - 1; 1, lam] := by
    simp only [T, S]
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> ring
  refine ⟨h, ?_⟩
  rw [h, Matrix.trace_fin_two_of]
  ring

/-- RA-056 — Prop 5.13, (5.38): at `q = 5` (`λ = λ₅ = 2 cos(π/5)`), the distance from `i` to
the axis of `TST` is `½ ln φ`; and `φ = (1 + 1·√5)/2` is the fundamental unit of `ℚ(√5)`,
so `½ ln φ = ½ Reg ℚ(√5)`.
L:RA-056 · §5.6, Proposition 5.13, (5.38) · B1-PUB l. 1772–1774 · pdf `e08954fc`. -/
theorem ra_056_closest_approach :
    let lam : ℝ := 2 * Real.cos (Real.pi / 5)
    Metric.infDist UpperHalfPlane.I (axis (heckeT lam * heckeS * heckeT lam)) =
        Real.log Real.goldenRatio / 2 ∧
      IsFundUnit 5 1 1 ∧
      (((1 : ℤ) : ℝ) + ((1 : ℤ) : ℝ) * Real.sqrt ((5 : ℕ) : ℝ)) / 2 = Real.goldenRatio := by
  intro lam
  refine ⟨ra_aux_056_dist, ra_aux_fundUnit, ?_⟩
  unfold Real.goldenRatio; push_cast; ring

/-- RA-056 — (5.40), (5.41): `cosh d = (1 + φ)/(2√φ) = φ²/(2√φ) = φ^{3/2}/2` with `d` the
distance of (5.38), and `cosh(½ ln φ) = (φ^{1/2} + φ^{-1/2})/2 = φ^{-1/2}(φ + 1)/2
= φ^{-1/2} φ²/2 = φ^{3/2}/2`.
L:RA-056 · §5.6, proof of Proposition 5.13, (5.40)–(5.41) · B1-PUB l. 1776–1792 ·
pdf `e08954fc`. -/
theorem ra_056_cosh_chain :
    let lam : ℝ := 2 * Real.cos (Real.pi / 5)
    let gr : ℝ := Real.goldenRatio
    Real.cosh (Metric.infDist UpperHalfPlane.I (axis (heckeT lam * heckeS * heckeT lam))) =
        (1 + gr) / (2 * Real.sqrt gr) ∧
      (1 + gr) / (2 * Real.sqrt gr) = gr ^ 2 / (2 * Real.sqrt gr) ∧
      gr ^ 2 / (2 * Real.sqrt gr) = gr ^ ((3 : ℝ) / 2) / 2 ∧
      Real.cosh (Real.log gr / 2) = (gr ^ ((1 : ℝ) / 2) + gr ^ (-(1 : ℝ) / 2)) / 2 ∧
      (gr ^ ((1 : ℝ) / 2) + gr ^ (-(1 : ℝ) / 2)) / 2 = gr ^ (-(1 : ℝ) / 2) * ((gr + 1) / 2) ∧
      gr ^ (-(1 : ℝ) / 2) * ((gr + 1) / 2) = gr ^ (-(1 : ℝ) / 2) * (gr ^ 2 / 2) ∧
      gr ^ (-(1 : ℝ) / 2) * (gr ^ 2 / 2) = gr ^ ((3 : ℝ) / 2) / 2 := by
  intro lam gr
  have hφ : 0 < gr := Real.goldenRatio_pos
  have hsq : gr ^ 2 = gr + 1 := Real.goldenRatio_sq
  have hs : 0 < Real.sqrt gr := Real.sqrt_pos.mpr hφ
  have hss : Real.sqrt gr ^ 2 = gr := Real.sq_sqrt hφ.le
  have r1 : gr ^ ((1 : ℝ) / 2) = Real.sqrt gr := (Real.sqrt_eq_rpow gr).symm
  have r2 : gr ^ (-(1 : ℝ) / 2) = (Real.sqrt gr)⁻¹ := by
    rw [neg_div, Real.rpow_neg hφ.le, r1]
  have r3 : gr ^ ((3 : ℝ) / 2) = gr * Real.sqrt gr := by
    rw [show (3 : ℝ) / 2 = 1 + 1 / 2 by norm_num, Real.rpow_add hφ, Real.rpow_one, r1]
  obtain ⟨a1, a2, a3, a4, a5, a6⟩ :=
    ra_aux_chain_alg gr (Real.sqrt gr) hφ hsq hs hss
  rw [r1, r2, r3]
  exact ⟨ra_aux_056_cosh, a1, a2, ra_aux_cosh_half_log.trans (by rw [a3]), a4, a5, a6⟩

/-- RA-079 — Prop 7.9, the preamble: `A = TST` at `λ = λ₄ = 2 cos(π/4)` lies in `G(4)`, has
trace `2√2`, and is hyperbolic.
L:RA-079 · §7, Proposition 7.9, preamble · B1-PUB l. 2448–2450 · pdf `e08954fc`. -/
theorem ra_079_A :
    let lam : ℝ := 2 * Real.cos (Real.pi / 4)
    let A : SL(2, ℝ) := heckeT lam * heckeS * heckeT lam
    A ∈ heckeGroup lam ∧ (A : Matrix (Fin 2) (Fin 2) ℝ).trace = 2 * Real.sqrt 2 ∧
      (A : Matrix (Fin 2) (Fin 2) ℝ).IsHyperbolic := by
  intro lam A
  have hl : lam = Real.sqrt 2 := ra_aux_lam4
  have s2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hA : (A : Matrix (Fin 2) (Fin 2) ℝ) = !![lam, lam ^ 2 - 1; 1, lam] := ra_aux_TST_coe lam
  refine ⟨?_, ?_, ?_⟩
  · have hT : heckeT lam ∈ heckeGroup lam := Subgroup.subset_closure (by simp)
    have hS : heckeS ∈ heckeGroup lam := Subgroup.subset_closure (by simp)
    exact Subgroup.mul_mem _ (Subgroup.mul_mem _ hT hS) hT
  · rw [hA, Matrix.trace_fin_two_of, hl]; ring
  · unfold Matrix.IsHyperbolic
    rw [Matrix.discr_fin_two, hA, Matrix.trace_fin_two_of, Matrix.det_fin_two_of, hl]
    nlinarith

/-- RA-079 — Prop 7.9 (i), (7.22): inversion is inner, realised by the elliptic `S ∈ G(4)`:
`S A S⁻¹ = A⁻¹`.
L:RA-079 · §7, Proposition 7.9 (i), (7.22) · B1-PUB l. 2452–2453 · pdf `e08954fc`. -/
theorem ra_079_i :
    let lam : ℝ := 2 * Real.cos (Real.pi / 4)
    let A : SL(2, ℝ) := heckeT lam * heckeS * heckeT lam
    heckeS ∈ heckeGroup lam ∧ (heckeS : Matrix (Fin 2) (Fin 2) ℝ).IsElliptic ∧
      heckeS * A * heckeS⁻¹ = A⁻¹ := by
  intro lam A
  have hl : lam = Real.sqrt 2 := ra_aux_lam4
  have s2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hA : (A : Matrix (Fin 2) (Fin 2) ℝ) = !![lam, lam ^ 2 - 1; 1, lam] := ra_aux_TST_coe lam
  refine ⟨Subgroup.subset_closure (by simp), ?_, ?_⟩
  · unfold Matrix.IsElliptic
    rw [Matrix.discr_fin_two]
    simp [heckeS, Matrix.trace_fin_two_of, Matrix.det_fin_two_of]
  · ext i j
    rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mul,
      Matrix.SpecialLinearGroup.coe_inv, Matrix.SpecialLinearGroup.coe_inv, hA]
    simp only [heckeS, Matrix.SpecialLinearGroup.coe_mk, Matrix.adjugate_fin_two_of,
      Matrix.mul_fin_two]
    rw [hl]
    fin_cases i <;> fin_cases j <;> simp <;> nlinarith

/-- RA-079 — Prop 7.9 (ii), (7.23): `TST = (TS)²·S` in `PSL(2, ℝ)` (up to sign in `SL(2, ℝ)`),
`(TS)² = [[1, -√2], [√2, -1]]` in `G(4)`; `S` is the half-turn at `i`; `(TS)²` is the half-turn
at `z₀ = e^{iπ/4}`, the square of `TS`, which fixes `z₀` and has order 4 in `PSL(2, ℝ)`.
L:RA-079 · §7, Proposition 7.9 (ii), (7.23) · B1-PUB l. 2455–2460 · pdf `e08954fc`. -/
theorem ra_079_ii :
    let lam : ℝ := 2 * Real.cos (Real.pi / 4)
    let A : SL(2, ℝ) := heckeT lam * heckeS * heckeT lam
    let R : SL(2, ℝ) := heckeT lam * heckeS
    (A = R ^ 2 * heckeS ∨ A = -(R ^ 2 * heckeS)) ∧
      ((R ^ 2 : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) = !![1, -Real.sqrt 2; Real.sqrt 2, -1] ∧
      R ^ 2 ∈ heckeGroup lam ∧
      heckeS • UpperHalfPlane.I = UpperHalfPlane.I ∧ heckeS * heckeS = -1 ∧
      ∃ z₀ : ℍ, (z₀ : ℂ) = Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * Complex.I) ∧
        R ^ 2 • z₀ = z₀ ∧ R ^ 2 * R ^ 2 = -1 ∧ R • z₀ = z₀ := by
  intro lam A R
  have hl : lam = Real.sqrt 2 := ra_aux_lam4
  have s2 : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
  have s2p : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have s3p : Real.sqrt 2 ^ 3 = 2 * Real.sqrt 2 := by rw [pow_succ, s2p]
  have s4p : Real.sqrt 2 ^ 4 = 4 := by rw [show 4 = 2 * 2 by rfl, pow_mul, s2p]; norm_num
  have hR2 : ((R ^ 2 : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) =
      !![1, -Real.sqrt 2; Real.sqrt 2, -1] := ra_aux_TS_sq_coe
  have hR : (R : Matrix (Fin 2) (Fin 2) ℝ) = !![Real.sqrt 2, -1; 1, 0] := by
    rw [← hl]; exact ra_aux_TS_coe lam
  have hA : (A : Matrix (Fin 2) (Fin 2) ℝ) = !![lam, lam ^ 2 - 1; 1, lam] := ra_aux_TST_coe lam
  have hT : heckeT lam ∈ heckeGroup lam := Subgroup.subset_closure (by simp)
  have hS : heckeS ∈ heckeGroup lam := Subgroup.subset_closure (by simp)
  have hSc : (heckeS : Matrix (Fin 2) (Fin 2) ℝ) = !![0, -1; 1, 0] := rfl
  refine ⟨Or.inr ?_, hR2, Subgroup.pow_mem _ (Subgroup.mul_mem _ hT hS) 2, ?_, ?_,
    ⟨ra_aux_z4, ra_aux_z4_exp, ?_, ?_, ?_⟩⟩
  · apply Matrix.SpecialLinearGroup.ext
    intro i j
    have h1 : ((-(R ^ 2 * heckeS) : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) =
        -(!![1, -Real.sqrt 2; Real.sqrt 2, -1] * !![0, -1; 1, 0]) := by
      rw [Matrix.SpecialLinearGroup.coe_neg, Matrix.SpecialLinearGroup.coe_mul, hR2, hSc]
    rw [hA, h1, hl]
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_fin_two] <;> nlinarith
  · apply UpperHalfPlane.ext
    rw [ra_aux_smul_coe]
    obtain ⟨e1, e2, e3, e4⟩ := ra_aux_entries heckeS 0 (-1) 1 0 hSc
    rw [e1, e2, e3, e4]
    simp
  · ext i j
    rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_neg,
      Matrix.SpecialLinearGroup.coe_one, hSc]
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_fin_two]
  · obtain ⟨e1, e2, e3, e4⟩ := ra_aux_entries _ _ _ _ _ hR2
    apply ra_aux_fix
    · rw [e3, e4, ra_aux_z4_coe]
      intro h0
      have := congrArg Complex.im h0
      simp at this
    · rw [e1, e2, e3, e4, ra_aux_z4_coe]
      apply Complex.ext <;> simp <;> (ring_nf; try simp only [s2p, s3p, s4p]; try ring_nf)
  · ext i j
    rw [Matrix.SpecialLinearGroup.coe_mul, hR2, Matrix.SpecialLinearGroup.coe_neg,
      Matrix.SpecialLinearGroup.coe_one]
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_fin_two] <;> nlinarith
  · obtain ⟨e1, e2, e3, e4⟩ := ra_aux_entries _ _ _ _ _ hR
    apply ra_aux_fix
    · rw [e3, e4, ra_aux_z4_coe]
      intro h0
      have := congrArg Complex.im h0
      simp at this
    · rw [e1, e2, e3, e4, ra_aux_z4_coe]
      apply Complex.ext <;> simp <;> (ring_nf; try simp only [s2p, s3p, s4p]; try ring_nf)

/-- RA-079 — Prop 7.9 (iii), (7.24), (7.25): `i` and `z₀ = e^{iπ/4}` lie on the axis of `A`;
`cosh d(i, z₀) = 1 + (2 − √2)/√2 = √2`; `A` moves every point of its axis by `2 d(i, z₀)`
(the translation length), and `2 d(i, z₀) = 2 ln(1 + √2) = 1.762747174…`.
L:RA-079 · §7, Proposition 7.9 (iii), (7.24)–(7.25) · B1-PUB l. 2462–2466 · pdf `e08954fc`. -/
theorem ra_079_iii :
    let lam : ℝ := 2 * Real.cos (Real.pi / 4)
    let A : SL(2, ℝ) := heckeT lam * heckeS * heckeT lam
    ∃ z₀ : ℍ, (z₀ : ℂ) = Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * Complex.I) ∧
      UpperHalfPlane.I ∈ axis A ∧ z₀ ∈ axis A ∧
      Real.cosh (dist UpperHalfPlane.I z₀) = 1 + (2 - Real.sqrt 2) / Real.sqrt 2 ∧
      1 + (2 - Real.sqrt 2) / Real.sqrt 2 = Real.sqrt 2 ∧
      (∀ w ∈ axis A, dist w (A • w) = 2 * dist UpperHalfPlane.I z₀) ∧
      2 * dist UpperHalfPlane.I z₀ = 2 * Real.log (1 + Real.sqrt 2) ∧
      (1.762747174 : ℝ) ≤ 2 * Real.log (1 + Real.sqrt 2) ∧
      2 * Real.log (1 + Real.sqrt 2) < 1.762747175 := by
  intro lam A
  have hl : lam = Real.sqrt 2 := ra_aux_lam4
  have hs : 0 < Real.sqrt 2 := by positivity
  have s2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hl1 : 1 < lam := by
    rw [hl]; rw [Real.lt_sqrt (by norm_num)]; norm_num
  have hax : ∀ z : ℍ, z ∈ axis A ↔ z.re ^ 2 + z.im ^ 2 = 1 := by
    intro z
    rw [ra_aux_axis_TST lam hl1, hl, s2]; norm_num
  have heq : 1 + (2 - Real.sqrt 2) / Real.sqrt 2 = Real.sqrt 2 := by
    field_simp
    nlinarith
  refine ⟨ra_aux_z4, ra_aux_z4_exp, ?_, ?_, ?_, heq, ?_, by rw [ra_aux_dist_I_z4], ?_, ?_⟩
  · rw [hax]; simp
  · rw [hax, ra_aux_z4_re, ra_aux_z4_im]
    nlinarith
  · rw [ra_aux_cosh_I_z4, heq]
  · intro w hw
    rw [hax] at hw
    have hd : Real.cosh (2 * dist UpperHalfPlane.I ra_aux_z4) = 3 := by
      rw [Real.cosh_two_mul, ra_aux_cosh_I_z4]
      have := Real.cosh_sq (dist UpperHalfPlane.I ra_aux_z4)
      rw [ra_aux_cosh_I_z4, s2] at this
      nlinarith
    have hw3 : Real.cosh (dist w (A • w)) = 3 := by
      obtain ⟨hre, him⟩ := ra_aux_A4_smul w
      have hv := w.im_pos
      have hD' : (w.re + Real.sqrt 2) ^ 2 + w.im ^ 2 = 3 + 2 * Real.sqrt 2 * w.re := by
        linear_combination hw + s2
      have hD : 0 < 3 + 2 * Real.sqrt 2 * w.re := by
        rw [← hD']; positivity
      rw [hD', hw] at hre
      rw [hD'] at him
      have e1 : w.re - (A • w).re =
          -(2 * Real.sqrt 2 * w.im ^ 2) / (3 + 2 * Real.sqrt 2 * w.re) := by
        rw [hre, eq_div_iff hD.ne', sub_mul, div_mul_cancel₀ _ hD.ne']
        linear_combination (2 * Real.sqrt 2) * hw
      rw [UpperHalfPlane.cosh_dist', e1, him, div_eq_iff (by positivity)]
      field_simp
      linear_combination (4 * Real.sqrt 2 ^ 2) * hw + 4 * s2
    have hnn : 0 ≤ 2 * dist UpperHalfPlane.I ra_aux_z4 := by positivity
    exact Real.cosh_strictMonoOn.injOn (Set.mem_Ici.mpr dist_nonneg) (Set.mem_Ici.mpr hnn)
      (hw3.trans hd.symm)
  · have := ra_aux_log_silver_lo; linarith
  · have := ra_aux_log_silver_hi; linarith

/-- RA-079 — Prop 7.9 (v): the class of `A` in `G(4)` contains a symmetric matrix; and at every
Hecke order `q ≥ 3` the matrix `TST` (at `λ_q`) is symmetric iff `λ_q² = 2`, iff `q = 4`.
L:RA-079 · §7, Proposition 7.9 (v) · B1-PUB l. 2476–2480 · pdf `e08954fc`. -/
theorem ra_079_v :
    let lam : ℝ := 2 * Real.cos (Real.pi / 4)
    let A : SL(2, ℝ) := heckeT lam * heckeS * heckeT lam
    (∃ g ∈ heckeGroup lam, ((g * A * g⁻¹ : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ).IsSymm) ∧
      ∀ q : ℕ, 3 ≤ q → ∀ lq : ℝ, lq = 2 * Real.cos (Real.pi / q) →
        ((((heckeT lq * heckeS * heckeT lq : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ).IsSymm ↔
            lq ^ 2 = 2) ∧
          (lq ^ 2 = 2 ↔ q = 4)) := by
  intro lam A
  have hsymm : ∀ l : ℝ, (((heckeT l * heckeS * heckeT l : SL(2, ℝ)) :
      Matrix (Fin 2) (Fin 2) ℝ).IsSymm ↔ l ^ 2 = 2) := by
    intro l
    rw [ra_aux_TST_coe, Matrix.IsSymm, ← Matrix.ext_iff]
    constructor
    · intro h
      have := h 0 1
      simp at this
      linarith
    · intro h i j
      fin_cases i <;> fin_cases j <;> simp <;> linarith
  refine ⟨⟨1, Subgroup.one_mem _, ?_⟩, ?_⟩
  · simp only [one_mul, inv_one, mul_one]
    rw [hsymm, show lam = Real.sqrt 2 from ra_aux_lam4, Real.sq_sqrt (by norm_num)]
  · intro q hq lq hlq
    refine ⟨hsymm lq, ?_⟩
    have hqpos : (0 : ℝ) < q := by positivity
    have hq3 : (3 : ℝ) ≤ q := by exact_mod_cast hq
    constructor
    · intro h2
      have hc : Real.cos (Real.pi / q) = Real.cos (Real.pi / 4) := by
        have hpos : 0 < Real.cos (Real.pi / q) := by
          apply Real.cos_pos_of_mem_Ioo
          constructor
          · have := Real.pi_pos
            have : 0 < Real.pi / q := by positivity
            linarith
          · rw [div_lt_iff₀ hqpos]
            nlinarith [Real.pi_pos]
        rw [Real.cos_pi_div_four]
        have h4 : Real.cos (Real.pi / q) ^ 2 = (Real.sqrt 2 / 2) ^ 2 := by
          rw [div_pow, Real.sq_sqrt (by norm_num)]
          rw [hlq] at h2
          nlinarith
        have hs : 0 < Real.sqrt 2 / 2 := by positivity
        nlinarith [sq_nonneg (Real.cos (Real.pi / q) - Real.sqrt 2 / 2),
          sq_nonneg (Real.cos (Real.pi / q) + Real.sqrt 2 / 2)]
      have hmem1 : Real.pi / q ∈ Set.Icc 0 Real.pi := by
        constructor
        · positivity
        · rw [div_le_iff₀ hqpos]; nlinarith [Real.pi_pos]
      have hmem2 : Real.pi / 4 ∈ Set.Icc 0 Real.pi := by
        constructor
        · positivity
        · linarith [Real.pi_pos]
      have := Real.injOn_cos hmem1 hmem2 hc
      have hq4 : (q : ℝ) = 4 := by
        field_simp at this
        nlinarith [Real.pi_pos]
      exact_mod_cast hq4
    · rintro rfl
      rw [hlq]
      push_cast
      rw [ra_aux_lam4, Real.sq_sqrt (by norm_num)]

/-- RA-112a — (11.10) at the home point `z₀ = e^{iπ/5}`: with `d` the distance from `z₀` to the
axis of `TST` at `q = 5` (`λ = λ₅ = 2 cos(π/5)`), `sinh d = (φ − 1)/(2√φ sin(π/5))
= 1/(2φ^{3/2} sin(π/5))`, and `d = 0.402359478108525093…`.
L:RA-112a · §11, the distance to the order-5 orbit, (11.10) · B1-PUB l. 3652–3661 ·
pdf `e08954fc`. -/
theorem ra_112a_home_point :
    let lam : ℝ := 2 * Real.cos (Real.pi / 5)
    let A : SL(2, ℝ) := heckeT lam * heckeS * heckeT lam
    let gr : ℝ := Real.goldenRatio
    ∃ z₀ : ℍ, (z₀ : ℂ) = Complex.exp (((Real.pi / 5 : ℝ) : ℂ) * Complex.I) ∧
      Real.sinh (Metric.infDist z₀ (axis A)) =
        (gr - 1) / (2 * Real.sqrt gr * Real.sin (Real.pi / 5)) ∧
      (gr - 1) / (2 * Real.sqrt gr * Real.sin (Real.pi / 5)) =
        1 / (2 * gr ^ ((3 : ℝ) / 2) * Real.sin (Real.pi / 5)) ∧
      (0.402359478108525093 : ℝ) ≤ Metric.infDist z₀ (axis A) ∧
      Metric.infDist z₀ (axis A) < 0.402359478108525094 := by
  dsimp only
  have hφ := Real.goldenRatio_pos
  have hsq := Real.goldenRatio_sq
  have hs : 0 < Real.sqrt Real.goldenRatio := Real.sqrt_pos.mpr hφ
  have hss : Real.sqrt Real.goldenRatio ^ 2 = Real.goldenRatio := Real.sq_sqrt hφ.le
  have hsin : 0 < Real.sin (Real.pi / 5) :=
    Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith [Real.pi_pos])
  have r1 : Real.goldenRatio ^ ((1 : ℝ) / 2) = Real.sqrt Real.goldenRatio :=
    (Real.sqrt_eq_rpow _).symm
  have r3 : Real.goldenRatio ^ ((3 : ℝ) / 2) = Real.goldenRatio * Real.sqrt Real.goldenRatio := by
    rw [show (3 : ℝ) / 2 = 1 + 1 / 2 by norm_num, Real.rpow_add hφ, Real.rpow_one, r1]
  have hS := ra_aux_112a_sinh
  have hS2 := ra_aux_112a_sq
  have hS0 : 0 ≤
      (Real.goldenRatio - 1) / (2 * Real.sqrt Real.goldenRatio * Real.sin (Real.pi / 5)) := by
    have : 0 ≤ Real.goldenRatio - 1 := by linarith [Real.one_lt_goldenRatio]
    positivity
  have h5lo := ra_aux_s5_lo
  have h5hi := ra_aux_s5_hi
  refine ⟨ra_aux_z5, ra_aux_z5_exp, hS, ?_, ?_, ?_⟩
  · rw [r3, div_eq_div_iff (by positivity) (by positivity)]
    linear_combination (2 * Real.sqrt Real.goldenRatio * Real.sin (Real.pi / 5)) * hsq
  · rw [← Real.sinh_le_sinh, hS]
    refine le_trans ra_aux_sinh_a_hi ?_
    by_contra hc
    rw [not_le] at hc
    have hV2 : (((1.4953487812212205409396384195 : ℝ) -
        (1.4953487812212205409396384195 : ℝ)⁻¹) / 2) ^ 2 * 10 + 5 ≤
        3 * 2.2360679774997896964091736687 := by norm_num
    nlinarith
  · rw [← Real.sinh_lt_sinh, hS]
    refine lt_of_lt_of_le ?_ ra_aux_sinh_b_lo
    by_contra hc
    rw [not_lt] at hc
    have hW2 : 3 * 2.2360679774997896964091736688 <
        (((1.4953487812212205424349872004 : ℝ) -
          (1.4953487812212205424349872004 : ℝ)⁻¹) / 2) ^ 2 * 10 + 5 := by
      norm_num
    have hW0 : (0 : ℝ) ≤ ((1.4953487812212205424349872004 : ℝ) -
        (1.4953487812212205424349872004 : ℝ)⁻¹) / 2 := by
      norm_num
    nlinarith

end RootAtlas.Axes
