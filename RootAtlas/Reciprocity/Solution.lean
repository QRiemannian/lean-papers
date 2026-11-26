import Mathlib

/-!
# Unit RA-Reciprocity (`RootAtlas/Reciprocity`) — proofs

The proofs of the 26 statements of `RootAtlas/Reciprocity/Challenge.lean` (legs L:RA-069, L:RA-070,
L:RA-072, L:RA-073, L:RA-074, L:RA-077 of *The Root Atlas of the Modular Neighborhood*, §7.1–§7.2).
This module imports `Mathlib` only; the seven definitions below are the Challenge's, restated byte
for byte, and every theorem carries the Challenge's name and statement text.

Route of the proofs (helpers carry the prefix `ra_aux_`):
* the axis of a hyperbolic `M` is the zero set of `c |z|² + (d - a) Re z - b` (`ra_aux_mem_axis`,
  from the two real fixed points `((a - d) ± √(tr² - 4)) / 2c` and Vieta), and that zero set moves
  with conjugation: `F (γ⁻¹ M γ) z = |cz + d|² · F M (γ • z)` (`ra_aux_F_conj`);
* Theorem 7.1: (i) ⇔ (iii) through the axis through `i` (7.5); (iii) ⇒ (iv) with `J = S`, `p = i`;
  (iv) ⇒ (ii) by conjugating `J` back; (ii) ⇒ (iii) by the trace step (`g M g⁻¹ = M⁻¹` with `M`
  hyperbolic forces `tr g = 0`, so `g² = -1`) and the torsion lemma (`ra_aux_torsion`: every
  `J` with `J² = -1` is conjugate to `±S` — its fixed point `(a + i)/c` is moved into the
  fundamental domain `ModularGroup.fd` by `ModularGroup.exists_smul_mem_fd`, where a trace-zero
  element fixing a point is `±S`);
* Theorem 7.4 through Theorem 7.1's (i) ⇔ (iii) and the symmetric matrix
  `[[(t + s)/2, b], [b, (t - s)/2]]`; the two-squares form through `Nat.eq_sq_add_sq_iff`.
-/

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

lemma ra_aux_det (M : SL(2, ℤ)) : M 0 0 * M 1 1 - M 0 1 * M 1 0 = 1 := by
  have h := M.2; rwa [Matrix.det_fin_two] at h

lemma ra_aux_detR (M : SL(2, ℤ)) : (M 0 0 : ℝ) * M 1 1 - M 0 1 * M 1 0 = 1 := by
  exact_mod_cast ra_aux_det M

lemma ra_aux_hyp_c (M : SL(2, ℤ)) (hM : IsHyp M) : M 1 0 ≠ 0 := by
  intro hc
  have h := ra_aux_det M
  rw [hc, mul_zero, sub_zero] at h
  unfold IsHyp at hM
  rw [Matrix.trace_fin_two] at hM
  rcases Int.eq_one_or_neg_one_of_mul_eq_one' h with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;>
    simp [h1, h2] at hM

/-- RA-069 — (7.1): `S`, elliptic of order 2 in `PSL(2, ℤ)`, fixing `i`.

L:RA-069 · §7.1, (7.1), `B1-PUB.md` l. 2204–2209 · pdf `e08954fc` p. 54. -/
theorem ra_069_S :
    (ModularGroup.S : Matrix (Fin 2) (Fin 2) ℤ) = !![0, -1; 1, 0] ∧
      |(ModularGroup.S : Matrix (Fin 2) (Fin 2) ℤ).trace| < 2 ∧
      ModularGroup.S * ModularGroup.S = -1 ∧ ModularGroup.S ≠ 1 ∧ ModularGroup.S ≠ -1 ∧
      ModularGroup.S • UpperHalfPlane.I = UpperHalfPlane.I := by
  refine ⟨ModularGroup.coe_S, ?_, ?_, ?_, ?_, ?_⟩
  · simp [ModularGroup.coe_S, Matrix.trace_fin_two]
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [ModularGroup.coe_S, Matrix.mul_apply, Fin.sum_univ_two]
  · intro h; have := congrArg (fun A : SL(2, ℤ) => (A : Matrix (Fin 2) (Fin 2) ℤ) 0 0) h
    simp [ModularGroup.coe_S] at this
  · intro h; have := congrArg (fun A : SL(2, ℤ) => (A : Matrix (Fin 2) (Fin 2) ℤ) 0 1) h
    simp [ModularGroup.coe_S] at this
  · rw [UpperHalfPlane.modular_S_smul]; ext1; simp [Complex.inv_I]

/-- RA-069 — (7.2): `S M S⁻¹` and `M⁻¹` entrywise, for `M` of determinant 1.

L:RA-069 · §7.1, (7.2), `B1-PUB.md` l. 2213–2217 · pdf `e08954fc` p. 54. -/
theorem ra_069_conj_inv (M : SL(2, ℤ)) :
    ((ModularGroup.S * M * ModularGroup.S⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) =
        !![M 1 1, -M 1 0; -M 0 1, M 0 0] ∧
      ((M⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) = !![M 1 1, -M 0 1; -M 1 0, M 0 0] := by
  constructor
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [ModularGroup.coe_S, Matrix.SpecialLinearGroup.coe_inv, Matrix.adjugate_fin_two,
        Matrix.mul_apply, Fin.sum_univ_two, Matrix.vecMul, dotProduct]
  · rw [Matrix.SpecialLinearGroup.coe_inv, Matrix.adjugate_fin_two]

lemma ra_aux_SL_ext (A B : SL(2, ℤ)) :
    A = B ↔ (A 0 0 = B 0 0 ∧ A 0 1 = B 0 1 ∧ A 1 0 = B 1 0 ∧ A 1 1 = B 1 1) := by
  constructor
  · rintro rfl; exact ⟨rfl, rfl, rfl, rfl⟩
  · rintro ⟨h1, h2, h3, h4⟩
    ext i j; fin_cases i <;> fin_cases j <;> assumption

lemma ra_aux_conj_S (M : SL(2, ℤ)) :
    (ModularGroup.S * M * ModularGroup.S⁻¹) 0 0 = M 1 1 ∧
    (ModularGroup.S * M * ModularGroup.S⁻¹) 0 1 = -M 1 0 ∧
    (ModularGroup.S * M * ModularGroup.S⁻¹) 1 0 = -M 0 1 ∧
    (ModularGroup.S * M * ModularGroup.S⁻¹) 1 1 = M 0 0 := by
  have h := (ra_069_conj_inv M).1
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [h]

lemma ra_aux_inv (M : SL(2, ℤ)) :
    (M⁻¹) 0 0 = M 1 1 ∧ (M⁻¹) 0 1 = -M 0 1 ∧ (M⁻¹) 1 0 = -M 1 0 ∧ (M⁻¹) 1 1 = M 0 0 := by
  have h := (ra_069_conj_inv M).2
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [h]

lemma ra_aux_neg (M : SL(2, ℤ)) :
    (-M) 0 0 = -M 0 0 ∧ (-M) 0 1 = -M 0 1 ∧ (-M) 1 0 = -M 1 0 ∧ (-M) 1 1 = -M 1 1 := by
  simp [Matrix.SpecialLinearGroup.coe_neg]

/-- RA-069 — (7.3): `S M S⁻¹ = M⁻¹` as matrices iff `b = c`.

L:RA-069 · §7.1, (7.3), `B1-PUB.md` l. 2219–2221 · pdf `e08954fc` p. 54. -/
theorem ra_069_symm_iff (M : SL(2, ℤ)) :
    ModularGroup.S * M * ModularGroup.S⁻¹ = M⁻¹ ↔ M 0 1 = M 1 0 := by
  rw [ra_aux_SL_ext]
  obtain ⟨c1, c2, c3, c4⟩ := ra_aux_conj_S M
  obtain ⟨i1, i2, i3, i4⟩ := ra_aux_inv M
  rw [c1, c2, c3, c4, i1, i2, i3, i4]
  constructor
  · rintro ⟨-, h, -, -⟩; linarith
  · intro h; refine ⟨rfl, ?_, ?_, rfl⟩ <;> linarith

/-- RA-069 — l. 2223–2225: the second `PSL` reading forces `a = d = 0`, `b = -c`, `M = ±S`,
which is elliptic.

L:RA-069 · §7.1, after (7.3), `B1-PUB.md` l. 2223–2225 · pdf `e08954fc` p. 54. -/
theorem ra_069_neg_reading (M : SL(2, ℤ))
    (h : ModularGroup.S * M * ModularGroup.S⁻¹ = -M⁻¹) :
    M 0 0 = 0 ∧ M 1 1 = 0 ∧ M 0 1 = -M 1 0 ∧ (M = ModularGroup.S ∨ M = -ModularGroup.S) ∧
      |(M : Matrix (Fin 2) (Fin 2) ℤ).trace| < 2 := by
  rw [ra_aux_SL_ext] at h
  obtain ⟨c1, c2, c3, c4⟩ := ra_aux_conj_S M
  obtain ⟨n1, n2, n3, n4⟩ := ra_aux_neg M⁻¹
  obtain ⟨i1, i2, i3, i4⟩ := ra_aux_inv M
  rw [c1, c2, c3, c4, n1, n2, n3, n4, i1, i2, i3, i4] at h
  obtain ⟨h1, h2, h3, h4⟩ := h
  have hd : M 1 1 = 0 := by linarith
  have ha : M 0 0 = 0 := by linarith
  have hb : M 0 1 = -M 1 0 := by linarith
  have hdet := ra_aux_det M
  rw [ha, hd, hb] at hdet
  have hc : M 1 0 * M 1 0 = 1 := by linarith
  refine ⟨ha, hd, hb, ?_, ?_⟩
  · rcases Int.eq_one_or_neg_one_of_mul_eq_one' hc with ⟨h5, -⟩ | ⟨h5, -⟩
    · left; rw [ra_aux_SL_ext]; simp [ModularGroup.coe_S, ha, hd, hb, h5]
    · right; rw [ra_aux_SL_ext]
      simp [ModularGroup.coe_S, Matrix.SpecialLinearGroup.coe_neg, ha, hd, hb, h5]
  · rw [Matrix.trace_fin_two, ha, hd]; norm_num

/-- RA-069 — l. 2224–2225: for hyperbolic `M` the two readings of (7.3) coincide.

L:RA-069 · §7.1, after (7.3), `B1-PUB.md` l. 2223–2225 · pdf `e08954fc` p. 54. -/
theorem ra_069_psl_reading (M : SL(2, ℤ)) (hM : IsHyp M) :
    (ModularGroup.S * M * ModularGroup.S⁻¹ = M⁻¹ ∨
        ModularGroup.S * M * ModularGroup.S⁻¹ = -M⁻¹) ↔ M 0 1 = M 1 0 := by
  constructor
  · rintro (h | h)
    · exact (ra_069_symm_iff M).1 h
    · exfalso
      have := (ra_069_neg_reading M h).2.2.2.2
      unfold IsHyp at hM; linarith
  · intro h; exact Or.inl ((ra_069_symm_iff M).2 h)

/-- RA-069 — (7.4): the fixed points of `M` solve `c z² + (d - a) z - b = 0`.

L:RA-069 · §7.1, (7.4), `B1-PUB.md` l. 2225–2227 · pdf `e08954fc` p. 54. -/
theorem ra_069_fixed_points (M : SL(2, ℤ)) (r : ℝ) (hr : IsBdryFix M r) :
    (M 1 0 : ℝ) * r ^ 2 + ((M 1 1 : ℝ) - M 0 0) * r - M 0 1 = 0 := by
  obtain ⟨hne, heq⟩ := hr
  rw [div_eq_iff hne] at heq
  linear_combination -heq

lemma ra_aux_vieta (M : SL(2, ℤ)) (r₁ r₂ : ℝ) (h12 : r₁ ≠ r₂)
    (h₁ : IsBdryFix M r₁) (h₂ : IsBdryFix M r₂) :
    (M 1 0 : ℝ) * (r₁ + r₂) = M 0 0 - M 1 1 ∧ (M 1 0 : ℝ) * (r₁ * r₂) = -M 0 1 := by
  have e1 := ra_069_fixed_points M r₁ h₁
  have e2 := ra_069_fixed_points M r₂ h₂
  have hsub : r₁ - r₂ ≠ 0 := sub_ne_zero.mpr h12
  have hs : (M 1 0 : ℝ) * (r₁ + r₂) = M 0 0 - M 1 1 := by
    have h0 : (r₁ - r₂) * ((M 1 0 : ℝ) * (r₁ + r₂) - (M 0 0 - M 1 1)) = 0 := by
      linear_combination e1 - e2
    rcases mul_eq_zero.mp h0 with h | h
    · exact absurd h hsub
    · linarith
  exact ⟨hs, by linear_combination -e1 + r₁ * hs⟩

lemma ra_aux_hyp_cR (M : SL(2, ℤ)) (hM : IsHyp M) : (M 1 0 : ℝ) ≠ 0 := by
  exact_mod_cast ra_aux_hyp_c M hM

/-- RA-069 — l. 2229: the root product of (7.4) is `-b/c`.

L:RA-069 · §7.1, after (7.4), `B1-PUB.md` l. 2227–2229 · pdf `e08954fc` p. 54. -/
theorem ra_069_root_product (M : SL(2, ℤ)) (hM : IsHyp M) (r₁ r₂ : ℝ) (h12 : r₁ ≠ r₂)
    (h₁ : IsBdryFix M r₁) (h₂ : IsBdryFix M r₂) :
    (M 1 0 : ℝ) ≠ 0 ∧ r₁ * r₂ = -(M 0 1 : ℝ) / M 1 0 := by
  have hc := ra_aux_hyp_cR M hM
  refine ⟨hc, ?_⟩
  rw [eq_div_iff hc]
  linear_combination (ra_aux_vieta M r₁ r₂ h12 h₁ h₂).2

/-- RA-069 — (7.5): `b = c` iff `z₊ z₋ = -1`.

L:RA-069 · §7.1, (7.5), `B1-PUB.md` l. 2229–2231 · pdf `e08954fc` p. 54. -/
theorem ra_069_b_eq_c (M : SL(2, ℤ)) (hM : IsHyp M) (r₁ r₂ : ℝ) (h12 : r₁ ≠ r₂)
    (h₁ : IsBdryFix M r₁) (h₂ : IsBdryFix M r₂) :
    M 0 1 = M 1 0 ↔ r₁ * r₂ = -1 := by
  have hc := ra_aux_hyp_cR M hM
  have hp := (ra_aux_vieta M r₁ r₂ h12 h₁ h₂).2
  constructor
  · intro h
    have h' : (M 0 1 : ℝ) = M 1 0 := by exact_mod_cast h
    apply mul_left_cancel₀ hc
    linear_combination hp - h'
  · intro h
    have h' : (M 0 1 : ℝ) = M 1 0 := by
      rw [h] at hp; linarith
    exact_mod_cast h'

/-- the fixed point `(a - d + s) / (2c)` for any square root `s` of `tr² - 4`. -/
lemma ra_aux_fix_of_root (M : SL(2, ℤ)) (hc : (M 1 0 : ℝ) ≠ 0) (s : ℝ)
    (hs : s ^ 2 = ((M 0 0 : ℝ) + M 1 1) ^ 2 - 4) :
    IsBdryFix M (((M 0 0 : ℝ) - M 1 1 + s) / (2 * M 1 0)) := by
  set r := ((M 0 0 : ℝ) - M 1 1 + s) / (2 * M 1 0) with hr
  have hdet := ra_aux_detR M
  have hx : 2 * (M 1 0 : ℝ) * r = M 0 0 - M 1 1 + s := by
    rw [hr]; field_simp
  have hden : (M 1 0 : ℝ) * r + M 1 1 ≠ 0 := by
    intro h0
    have : s = -((M 0 0 : ℝ) + M 1 1) := by linarith
    rw [this] at hs; nlinarith
  refine ⟨hden, ?_⟩
  rw [div_eq_iff hden]
  have hq : 4 * (M 1 0 : ℝ) * ((M 1 0 : ℝ) * r ^ 2 + ((M 1 1 : ℝ) - M 0 0) * r - M 0 1) = 0 := by
    linear_combination (2 * (M 1 0 : ℝ) * r + ((M 0 0 : ℝ) - M 1 1 + s) +
      2 * ((M 1 1 : ℝ) - M 0 0)) * hx + hs + 4 * hdet
  have hq' : (M 1 0 : ℝ) * r ^ 2 + ((M 1 1 : ℝ) - M 0 0) * r - M 0 1 = 0 := by
    rcases mul_eq_zero.mp hq with h | h
    · exfalso; exact hc (by linarith)
    · exact h
  linear_combination -hq'

lemma ra_aux_trR (M : SL(2, ℤ)) (hM : IsHyp M) : 4 < ((M 0 0 : ℝ) + M 1 1) ^ 2 := by
  unfold IsHyp at hM
  rw [Matrix.trace_fin_two] at hM
  have h3 : (3 : ℤ) ≤ |M 0 0 + M 1 1| := hM
  have h9 : (9 : ℤ) ≤ (M 0 0 + M 1 1) ^ 2 := by
    rw [← sq_abs]; nlinarith
  have : (9 : ℝ) ≤ ((M 0 0 : ℝ) + M 1 1) ^ 2 := by exact_mod_cast h9
  linarith

lemma ra_aux_exists_fix (M : SL(2, ℤ)) (hM : IsHyp M) :
    ∃ r₁ r₂ : ℝ, r₁ ≠ r₂ ∧ IsBdryFix M r₁ ∧ IsBdryFix M r₂ := by
  have hc := ra_aux_hyp_cR M hM
  have h4 := ra_aux_trR M hM
  set Δ := ((M 0 0 : ℝ) + M 1 1) ^ 2 - 4 with hΔ
  have hΔpos : 0 < Δ := by linarith
  have hsq : Real.sqrt Δ ^ 2 = Δ := Real.sq_sqrt hΔpos.le
  have hpos : 0 < Real.sqrt Δ := Real.sqrt_pos.mpr hΔpos
  refine ⟨((M 0 0 : ℝ) - M 1 1 + Real.sqrt Δ) / (2 * M 1 0),
    ((M 0 0 : ℝ) - M 1 1 + -Real.sqrt Δ) / (2 * M 1 0), ?_,
    ra_aux_fix_of_root M hc _ hsq, ra_aux_fix_of_root M hc _ (by rw [neg_sq]; exact hsq)⟩
  intro h
  rw [div_left_inj' (mul_ne_zero two_ne_zero hc)] at h
  linarith

/-- the axis of a hyperbolic `M`, as the zero set of `c |z|² + (d - a) Re z - b`. -/
def ra_aux_F (M : SL(2, ℤ)) (z : ℍ) : ℝ :=
  (M 1 0 : ℝ) * (z.re ^ 2 + z.im ^ 2) + ((M 1 1 : ℝ) - M 0 0) * z.re - M 0 1

lemma ra_aux_mem_axis (M : SL(2, ℤ)) (hM : IsHyp M) (z : ℍ) :
    z ∈ axis M ↔ ra_aux_F M z = 0 := by
  unfold ra_aux_F
  constructor
  · rintro ⟨r₁, r₂, h12, h₁, h₂, hz⟩
    obtain ⟨hs, hp⟩ := ra_aux_vieta M r₁ r₂ h12 h₁ h₂
    linear_combination (M 1 0 : ℝ) * hz + z.re * hs - hp
  · intro hF
    obtain ⟨r₁, r₂, h12, h₁, h₂⟩ := ra_aux_exists_fix M hM
    obtain ⟨hs, hp⟩ := ra_aux_vieta M r₁ r₂ h12 h₁ h₂
    refine ⟨r₁, r₂, h12, h₁, h₂, ?_⟩
    have hc := ra_aux_hyp_cR M hM
    apply mul_left_cancel₀ hc
    linear_combination hF - z.re * hs + hp

/-- RA-069 — l. 2232–2234: `z₊ z₋ = -1` iff `z ↦ -1/z` preserves the endpoint pair,
iff the axis passes through `i`.

L:RA-069 · §7.1, after (7.5), `B1-PUB.md` l. 2233–2234 · pdf `e08954fc` p. 54. -/
theorem ra_069_through_i (M : SL(2, ℤ)) (hM : IsHyp M) (r₁ r₂ : ℝ) (h12 : r₁ ≠ r₂)
    (h₁ : IsBdryFix M r₁) (h₂ : IsBdryFix M r₂) :
    (r₁ * r₂ = -1 ↔ ({-1 / r₁, -1 / r₂} : Set ℝ) = {r₁, r₂}) ∧
      (r₁ * r₂ = -1 ↔ UpperHalfPlane.I ∈ axis M) := by
  constructor
  · constructor
    · intro h
      have h1 : r₁ ≠ 0 := by rintro rfl; simp at h
      have h2 : r₂ ≠ 0 := by rintro rfl; simp at h
      have e1 : -1 / r₁ = r₂ := by field_simp; linarith
      have e2 : -1 / r₂ = r₁ := by field_simp; linarith
      rw [e1, e2, Set.pair_comm]
    · intro h
      have hm : r₁ ∈ ({-1 / r₁, -1 / r₂} : Set ℝ) := by rw [h]; simp
      have hm2 : r₂ ∈ ({-1 / r₁, -1 / r₂} : Set ℝ) := by rw [h]; simp
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hm hm2
      by_cases h1 : r₁ = 0
      · subst h1
        rcases hm2 with h3 | h3
        · simp at h3; exact absurd h3.symm h12
        · by_cases h2 : r₂ = 0
          · exact absurd h2.symm h12
          · field_simp at h3; nlinarith [sq_nonneg r₂]
      · rcases hm with h3 | h3
        · field_simp at h3; nlinarith [sq_nonneg r₁]
        · by_cases h2 : r₂ = 0
          · subst h2; simp at h3; exact absurd h3 h1
          · field_simp at h3; linarith
  · rw [← ra_069_b_eq_c M hM r₁ r₂ h12 h₁ h₂, ra_aux_mem_axis M hM]
    unfold ra_aux_F
    simp only [UpperHalfPlane.I_re, UpperHalfPlane.I_im]
    constructor
    · intro h; have : (M 0 1 : ℝ) = M 1 0 := by exact_mod_cast h
      rw [this]; ring
    · intro h; have : (M 0 1 : ℝ) = M 1 0 := by linarith
      exact_mod_cast this

/-- RA-069 — (7.3) with (7.5): for hyperbolic `M`, the axis passes through `i` iff `b = c`.

L:RA-069 · §7.1, (7.3) with (7.5), `B1-PUB.md` l. 2219–2234 · pdf `e08954fc` p. 54. -/
theorem ra_069_axis_i (M : SL(2, ℤ)) (hM : IsHyp M) :
    UpperHalfPlane.I ∈ axis M ↔ M 0 1 = M 1 0 := by
  rw [ra_aux_mem_axis M hM]
  unfold ra_aux_F
  simp only [UpperHalfPlane.I_re, UpperHalfPlane.I_im]
  constructor
  · intro h; have : (M 0 1 : ℝ) = M 1 0 := by linarith
    exact_mod_cast this
  · intro h; have : (M 0 1 : ℝ) = M 1 0 := by exact_mod_cast h
    rw [this]; ring

lemma ra_aux_coe_smul (g : SL(2, ℤ)) (z : ℍ) :
    ((g • z : ℍ) : ℂ) = ((g 0 0 : ℂ) * z + g 0 1) / ((g 1 0 : ℂ) * z + g 1 1) := by
  rw [UpperHalfPlane.coe_specialLinearGroup_apply]; simp

lemma ra_aux_den_ne (g : SL(2, ℤ)) (z : ℍ) : ((g 1 0 : ℂ) * z + g 1 1) ≠ 0 := by
  intro h
  have him := congrArg Complex.im h
  have hre := congrArg Complex.re h
  simp at him hre
  have hy := z.im_pos
  rcases him with h1 | h1
  · rw [h1] at hre; simp at hre
    have hdet := ra_aux_det g
    rw [h1, hre] at hdet; simp at hdet
  · linarith

lemma ra_aux_F_conj (γ M : SL(2, ℤ)) (z : ℍ) :
    ra_aux_F (γ⁻¹ * M * γ) z =
      Complex.normSq ((γ 1 0 : ℂ) * z + γ 1 1) * ra_aux_F M (γ • z) := by
  have hden := ra_aux_den_ne γ z
  have hD : Complex.normSq ((γ 1 0 : ℂ) * z + γ 1 1) ≠ 0 := by
    rwa [Ne, Complex.normSq_eq_zero]
  have hw := ra_aux_coe_smul γ z
  set D : ℝ := ((γ 1 0 : ℝ) * z.re + γ 1 1) ^ 2 + ((γ 1 0 : ℝ) * z.im) ^ 2 with hDdef
  have hN : Complex.normSq ((γ 1 0 : ℂ) * z + γ 1 1) = D := by
    rw [Complex.normSq_apply]; simp; ring
  have hD' : D ≠ 0 := by rw [← hN]; exact hD
  have hre : (γ • z).re = (((γ 0 0 : ℝ) * z.re + γ 0 1) * ((γ 1 0 : ℝ) * z.re + γ 1 1) +
      (γ 0 0 : ℝ) * z.im * ((γ 1 0 : ℝ) * z.im)) / D := by
    have : (γ • z).re = (((γ • z : ℍ) : ℂ)).re := rfl
    rw [this, hw, Complex.div_re, hN]; simp; ring
  have him : (γ • z).im = ((γ 0 0 : ℝ) * z.im * ((γ 1 0 : ℝ) * z.re + γ 1 1) -
      ((γ 0 0 : ℝ) * z.re + γ 0 1) * ((γ 1 0 : ℝ) * z.im)) / D := by
    have : (γ • z).im = (((γ • z : ℍ) : ℂ)).im := rfl
    rw [this, hw, Complex.div_im, hN]; simp; ring
  unfold ra_aux_F
  rw [hN, hre, him]
  have e00 : (γ⁻¹ * M * γ) 0 0 = γ 1 1 * (M 0 0 * γ 0 0 + M 0 1 * γ 1 0) -
      γ 0 1 * (M 1 0 * γ 0 0 + M 1 1 * γ 1 0) := by
    simp [Matrix.SpecialLinearGroup.coe_inv, Matrix.adjugate_fin_two, Matrix.mul_apply,
      Fin.sum_univ_two, Matrix.vecMul, dotProduct]; ring
  have e01 : (γ⁻¹ * M * γ) 0 1 = γ 1 1 * (M 0 0 * γ 0 1 + M 0 1 * γ 1 1) -
      γ 0 1 * (M 1 0 * γ 0 1 + M 1 1 * γ 1 1) := by
    simp [Matrix.SpecialLinearGroup.coe_inv, Matrix.adjugate_fin_two, Matrix.mul_apply,
      Fin.sum_univ_two, Matrix.vecMul, dotProduct]; ring
  have e10 : (γ⁻¹ * M * γ) 1 0 = -γ 1 0 * (M 0 0 * γ 0 0 + M 0 1 * γ 1 0) +
      γ 0 0 * (M 1 0 * γ 0 0 + M 1 1 * γ 1 0) := by
    simp [Matrix.SpecialLinearGroup.coe_inv, Matrix.adjugate_fin_two, Matrix.mul_apply,
      Fin.sum_univ_two, Matrix.vecMul, dotProduct]; ring
  have e11 : (γ⁻¹ * M * γ) 1 1 = -γ 1 0 * (M 0 0 * γ 0 1 + M 0 1 * γ 1 1) +
      γ 0 0 * (M 1 0 * γ 0 1 + M 1 1 * γ 1 1) := by
    simp [Matrix.SpecialLinearGroup.coe_inv, Matrix.adjugate_fin_two, Matrix.mul_apply,
      Fin.sum_univ_two, Matrix.vecMul, dotProduct]; ring
  rw [e00, e01, e10, e11]
  push_cast
  field_simp
  ring

lemma ra_aux_trace_conj (g M : SL(2, ℤ)) :
    ((g * M * g⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ).trace =
      (M : Matrix (Fin 2) (Fin 2) ℤ).trace := by
  rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.trace_mul_comm,
    ← Matrix.SpecialLinearGroup.coe_mul]
  simp

lemma ra_aux_hyp_conj (g M : SL(2, ℤ)) (hM : IsHyp M) : IsHyp (g * M * g⁻¹) := by
  unfold IsHyp at *; rwa [ra_aux_trace_conj]

lemma ra_aux_axis_conj (γ M : SL(2, ℤ)) (hM : IsHyp M) (z : ℍ) :
    z ∈ axis (γ⁻¹ * M * γ) ↔ γ • z ∈ axis M := by
  have hN : IsHyp (γ⁻¹ * M * γ) := by
    have := ra_aux_hyp_conj γ⁻¹ M hM; rwa [inv_inv] at this
  rw [ra_aux_mem_axis _ hN, ra_aux_mem_axis _ hM, ra_aux_F_conj]
  have hD : Complex.normSq ((γ 1 0 : ℂ) * z + γ 1 1) ≠ 0 := by
    rw [Ne, Complex.normSq_eq_zero]; exact ra_aux_den_ne γ z
  constructor
  · intro h; rcases mul_eq_zero.mp h with h | h
    · exact absurd h hD
    · exact h
  · intro h; rw [h, mul_zero]

lemma ra_aux_sq_neg_one (J : SL(2, ℤ)) (hJ : J * J = -1) :
    J 1 1 = -J 0 0 ∧ J 0 0 ^ 2 + J 0 1 * J 1 0 = -1 := by
  have h := congrArg (fun A : SL(2, ℤ) => (A : Matrix (Fin 2) (Fin 2) ℤ)) hJ
  have h00 := congrFun (congrFun h 0) 0
  have h10 := congrFun (congrFun h 1) 0
  simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.SpecialLinearGroup.coe_neg] at h00 h10
  have htr : J 0 0 + J 1 1 = 0 := by
    by_contra hne
    have hc : J 1 0 = 0 := by
      have : J 1 0 * (J 0 0 + J 1 1) = 0 := by linear_combination h10
      rcases mul_eq_zero.mp this with h0 | h0
      · exact h0
      · exact absurd h0 hne
    rw [hc] at h00; nlinarith [sq_nonneg (J 0 0)]
  exact ⟨by linarith, by linear_combination h00⟩

lemma ra_aux_fix_fd (K : SL(2, ℤ)) (hK : K * K = -1) (w : ℍ) (hw : K • w = w)
    (hfd : w ∈ ModularGroup.fd) : K = ModularGroup.S ∨ K = -ModularGroup.S := by
  obtain ⟨hd, hdet⟩ := ra_aux_sq_neg_one K hK
  have hcw := congrArg (fun z : ℍ => (z : ℂ)) hw
  rw [ra_aux_coe_smul, div_eq_iff (ra_aux_den_ne K w)] at hcw
  have hre := congrArg Complex.re hcw
  have him := congrArg Complex.im hcw
  simp [hd] at hre him
  have hy := w.im_pos
  have hdetR : ((K 0 0 : ℝ)) ^ 2 + (K 0 1 : ℝ) * K 1 0 = -1 := by exact_mod_cast hdet
  have hx : (K 0 0 : ℝ) = K 1 0 * w.re := by
    have : w.im * (2 * ((K 0 0 : ℝ) - K 1 0 * w.re)) = 0 := by linear_combination him
    rcases mul_eq_zero.mp this with h0 | h0
    · linarith
    · linarith
  have hcy : (K 1 0 : ℝ) ^ 2 * w.im ^ 2 = 1 := by
    linear_combination (K 1 0 : ℝ) * hre + ((K 0 0 : ℝ) - K 1 0 * w.re) * hx - hdetR
  obtain ⟨hn, hr⟩ := hfd
  rw [Complex.normSq_apply] at hn
  have hn' : 1 ≤ w.re ^ 2 + w.im ^ 2 := by simpa [sq] using hn
  have hx2 : w.re ^ 2 ≤ 1 / 4 := by
    rw [abs_le] at hr; nlinarith
  have hc2 : ((K 1 0 : ℝ)) ^ 2 < 2 := by
    nlinarith [sq_nonneg ((K 1 0 : ℝ)), sq_nonneg (K 1 0 * w.re)]
  have ha2 : ((K 0 0 : ℝ)) ^ 2 < 1 := by
    rw [hx]; nlinarith [sq_nonneg ((K 1 0 : ℝ))]
  have hc2' : K 1 0 ^ 2 < 2 := by exact_mod_cast hc2
  have ha2' : K 0 0 ^ 2 < 1 := by exact_mod_cast ha2
  have hc0 : K 1 0 ≠ 0 := by
    intro h0; rw [h0] at hcy; simp at hcy
  have ha0 : K 0 0 = 0 := by nlinarith
  have hcases : K 1 0 = 1 ∨ K 1 0 = -1 := by
    have h1 : K 1 0 ≤ 1 := by nlinarith
    have h2 : -1 ≤ K 1 0 := by nlinarith
    omega
  rw [ha0] at hdet hd
  rcases hcases with hc | hc
  · left
    have hb : K 0 1 = -1 := by rw [hc] at hdet; linarith
    rw [ra_aux_SL_ext]; simp [ModularGroup.coe_S, ha0, hb, hc, hd]
  · right
    have hb : K 0 1 = 1 := by rw [hc] at hdet; linarith
    rw [ra_aux_SL_ext]
    simp [ModularGroup.coe_S, Matrix.SpecialLinearGroup.coe_neg, ha0, hb, hc, hd]

lemma ra_aux_torsion_pos (J : SL(2, ℤ)) (hJ : J * J = -1) (hc : 0 < J 1 0) :
    ∃ δ : SL(2, ℤ), δ * J * δ⁻¹ = ModularGroup.S ∨ δ * J * δ⁻¹ = -ModularGroup.S := by
  obtain ⟨hd, hdet⟩ := ra_aux_sq_neg_one J hJ
  have hcR : (0 : ℝ) < J 1 0 := by exact_mod_cast hc
  have hcC : (J 1 0 : ℂ) ≠ 0 := by exact_mod_cast hc.ne'
  let p : ℍ := ⟨((J 0 0 : ℂ) + Complex.I) / (J 1 0), by
    simp [Complex.div_im]; positivity⟩
  have hp : J • p = p := by
    apply UpperHalfPlane.ext
    rw [ra_aux_coe_smul, div_eq_iff (ra_aux_den_ne J p)]
    show (J 0 0 : ℂ) * (((J 0 0 : ℂ) + Complex.I) / (J 1 0)) + J 0 1 =
      ((J 0 0 : ℂ) + Complex.I) / (J 1 0) *
        ((J 1 0 : ℂ) * (((J 0 0 : ℂ) + Complex.I) / (J 1 0)) + J 1 1)
    rw [hd]
    have hdetC : ((J 0 0 : ℂ)) ^ 2 + (J 0 1 : ℂ) * J 1 0 = -1 := by exact_mod_cast hdet
    field_simp
    push_cast
    linear_combination hdetC - Complex.I_sq
  obtain ⟨δ, hδ⟩ := ModularGroup.exists_smul_mem_fd p
  refine ⟨δ, ra_aux_fix_fd (δ * J * δ⁻¹) ?_ (δ • p) ?_ hδ⟩
  · calc δ * J * δ⁻¹ * (δ * J * δ⁻¹) = δ * (J * J) * δ⁻¹ := by group
      _ = -1 := by rw [hJ]; simp
  · rw [mul_smul, mul_smul, inv_smul_smul, hp]

/-- the torsion lemma: an element `J` with `J² = -1` is conjugate to `S` or `-S`. -/
lemma ra_aux_torsion (J : SL(2, ℤ)) (hJ : J * J = -1) :
    ∃ δ : SL(2, ℤ), δ * J * δ⁻¹ = ModularGroup.S ∨ δ * J * δ⁻¹ = -ModularGroup.S := by
  obtain ⟨hd, hdet⟩ := ra_aux_sq_neg_one J hJ
  have hc : J 1 0 ≠ 0 := by
    intro h; rw [h] at hdet; nlinarith [sq_nonneg (J 0 0)]
  rcases lt_or_gt_of_ne hc with hneg | hpos
  · have h' : (-J) * (-J) = -1 := by rw [neg_mul_neg]; exact hJ
    have hc' : 0 < (-J) 1 0 := by
      simp [Matrix.SpecialLinearGroup.coe_neg]; linarith
    obtain ⟨δ, hδ⟩ := ra_aux_torsion_pos (-J) h' hc'
    refine ⟨δ, ?_⟩
    rw [mul_neg, neg_mul] at hδ
    rcases hδ with h | h
    · right; rw [← h, neg_neg]
    · left; exact neg_injective h
  · exact ra_aux_torsion_pos J hJ hpos

lemma ra_aux_recip_pos (M g : SL(2, ℤ)) (hM : IsHyp M)
    (h : g * M * g⁻¹ = M⁻¹ ∨ g * M * g⁻¹ = -M⁻¹) : g * M * g⁻¹ = M⁻¹ := by
  rcases h with h | h
  · exact h
  · exfalso
    have ht := congrArg (fun A : SL(2, ℤ) => (A : Matrix (Fin 2) (Fin 2) ℤ).trace) h
    simp only [ra_aux_trace_conj] at ht
    rw [Matrix.SpecialLinearGroup.coe_neg, Matrix.trace_neg, Matrix.SpecialLinearGroup.coe_inv,
      Matrix.adjugate_fin_two, Matrix.trace_fin_two_of, Matrix.trace_fin_two] at ht
    unfold IsHyp at hM
    rw [Matrix.trace_fin_two] at hM
    have h0 : M 0 0 + M 1 1 = 0 := by linarith
    rw [h0] at hM; simp at hM

lemma ra_aux_recip_sq (M g : SL(2, ℤ)) (hM : IsHyp M) (h : g * M * g⁻¹ = M⁻¹) :
    g * g = -1 := by
  have h' : g * M = M⁻¹ * g := by rw [← h]; group
  have h10 := congrArg (fun A : SL(2, ℤ) => (A : Matrix (Fin 2) (Fin 2) ℤ) 1 0) h'
  simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.SpecialLinearGroup.coe_inv,
    Matrix.adjugate_fin_two] at h10
  have hc := ra_aux_hyp_c M hM
  have htr : g 0 0 + g 1 1 = 0 := by
    have : M 1 0 * (g 0 0 + g 1 1) = 0 := by linear_combination h10
    rcases mul_eq_zero.mp this with h0 | h0
    · exact absurd h0 hc
    · exact h0
  have hdet := ra_aux_det g
  rw [ra_aux_SL_ext]
  simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.SpecialLinearGroup.coe_neg]
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination g 0 0 * htr - hdet
  · linear_combination g 0 1 * htr
  · linear_combination g 1 0 * htr
  · linear_combination g 1 1 * htr - hdet

lemma ra_aux_symm_of (N : SL(2, ℤ)) (h : N 0 1 = N 1 0) :
    (N : Matrix (Fin 2) (Fin 2) ℤ).IsSymm :=
  Matrix.IsSymm.ext (fun i j => by fin_cases i <;> fin_cases j <;> simp [h])

lemma ra_aux_threads_symm (M : SL(2, ℤ)) (hM : IsHyp M) : Threads M ↔ HasSymmRep M := by
  constructor
  · rintro ⟨γ, hγ⟩
    have hI : UpperHalfPlane.I ∈ axis (γ⁻¹ * M * γ) := (ra_aux_axis_conj γ M hM _).2 hγ
    have hN : IsHyp (γ⁻¹ * M * γ) := by
      have := ra_aux_hyp_conj γ⁻¹ M hM; rwa [inv_inv] at this
    have hsym := (ra_069_axis_i _ hN).1 hI
    refine ⟨γ⁻¹, ?_⟩
    rw [inv_inv]
    exact ra_aux_symm_of _ hsym
  · rintro ⟨g, hg⟩
    have hN : IsHyp (g * M * g⁻¹) := ra_aux_hyp_conj g M hM
    have hsym : (g * M * g⁻¹) 0 1 = (g * M * g⁻¹) 1 0 := (hg.apply 0 1).symm
    have hI := (ra_069_axis_i _ hN).2 hsym
    refine ⟨g⁻¹, ?_⟩
    have e : g * M * g⁻¹ = (g⁻¹)⁻¹ * M * g⁻¹ := by rw [inv_inv]
    rw [e] at hI
    exact (ra_aux_axis_conj g⁻¹ M hM UpperHalfPlane.I).1 hI

/-- RA-070 — Thm 7.1 (i)⇔(ii)⇔(iii)⇔(iv), for a hyperbolic representative `M`.

L:RA-070 · §7.1, Theorem 7.1 (i)–(iv), `B1-PUB.md` l. 2236–2247 · pdf `e08954fc` p. 55. -/
theorem ra_070_equivalences (M : SL(2, ℤ)) (hM : IsHyp M) :
    List.TFAE [Threads M, Reciprocal M, HasSymmRep M, InvertedOnAxis M] := by
  tfae_have 1 ↔ 3 := ra_aux_threads_symm M hM
  tfae_have 3 → 4 := by
    rintro ⟨g, hg⟩
    have hN := ra_aux_hyp_conj g M hM
    have hsym : (g * M * g⁻¹) 0 1 = (g * M * g⁻¹) 1 0 := (hg.apply 0 1).symm
    exact ⟨g, ModularGroup.S, ra_069_S.2.2.1, Or.inl ((ra_069_symm_iff _).2 hsym),
      UpperHalfPlane.I, ra_069_S.2.2.2.2.2, (ra_069_axis_i _ hN).2 hsym⟩
  tfae_have 4 → 2 := by
    rintro ⟨g, J, -, hJ, -⟩
    refine ⟨g⁻¹ * J * g, ?_⟩
    have e : g⁻¹ * J * g * M * (g⁻¹ * J * g)⁻¹ = g⁻¹ * (J * (g * M * g⁻¹) * J⁻¹) * g := by
      group
    rcases hJ with h | h
    · left; rw [e, h]; group
    · right; rw [e, h]; simp only [mul_neg, neg_mul]; congr 1; group
  tfae_have 2 → 3 := by
    rintro ⟨g, hg⟩
    have h1 := ra_aux_recip_pos M g hM hg
    have hsq := ra_aux_recip_sq M g hM h1
    obtain ⟨δ, hδ⟩ := ra_aux_torsion g hsq
    refine ⟨δ, ?_⟩
    have key : (δ * g * δ⁻¹) * (δ * M * δ⁻¹) * (δ * g * δ⁻¹)⁻¹ = (δ * M * δ⁻¹)⁻¹ := by
      have e : (δ * g * δ⁻¹) * (δ * M * δ⁻¹) * (δ * g * δ⁻¹)⁻¹ = δ * (g * M * g⁻¹) * δ⁻¹ := by
        group
      rw [e, h1]; group
    have hS : ModularGroup.S * (δ * M * δ⁻¹) * ModularGroup.S⁻¹ = (δ * M * δ⁻¹)⁻¹ := by
      rcases hδ with h | h
      · rw [← h]; exact key
      · have hinv : (-ModularGroup.S)⁻¹ = -ModularGroup.S⁻¹ :=
          inv_eq_of_mul_eq_one_right (by rw [neg_mul_neg, mul_inv_cancel])
        rw [h, hinv, neg_mul, mul_neg, neg_mul, neg_neg] at key
        exact key
    exact ra_aux_symm_of _ ((ra_069_symm_iff _).1 hS)
  tfae_finish

lemma ra_aux_bdry_neg (M : SL(2, ℤ)) (r : ℝ) : IsBdryFix (-M) r ↔ IsBdryFix M r := by
  obtain ⟨n1, n2, n3, n4⟩ := ra_aux_neg M
  unfold IsBdryFix
  rw [n1, n2, n3, n4]
  push_cast
  have e1 : -(M 1 0 : ℝ) * r + -(M 1 1 : ℝ) = -((M 1 0 : ℝ) * r + M 1 1) := by ring
  have e2 : -(M 0 0 : ℝ) * r + -(M 0 1 : ℝ) = -((M 0 0 : ℝ) * r + M 0 1) := by ring
  rw [e1, e2, neg_div_neg_eq, neg_ne_zero]

/-- RA-070 — Thm 7.1 (i), "some — hence of every — representative".

L:RA-070 · §7.1, Theorem 7.1 (i), `B1-PUB.md` l. 2239–2240 (with
l. 2210–2211) · pdf `e08954fc` p. 55. -/
theorem ra_070_threads_class (M : SL(2, ℤ)) (hM : IsHyp M) :
    (∀ g : SL(2, ℤ), Threads (g * M * g⁻¹) ↔ Threads M) ∧ (Threads (-M) ↔ Threads M) := by
  constructor
  · intro g
    have e : g * M * g⁻¹ = (g⁻¹)⁻¹ * M * g⁻¹ := by rw [inv_inv]
    constructor
    · rintro ⟨γ, hγ⟩
      rw [e, ra_aux_axis_conj g⁻¹ M hM] at hγ
      exact ⟨g⁻¹ * γ, by rwa [mul_smul]⟩
    · rintro ⟨γ, hγ⟩
      refine ⟨g * γ, ?_⟩
      rw [e, ra_aux_axis_conj g⁻¹ M hM, ← mul_smul, inv_mul_cancel_left]
      exact hγ
  · have h : axis (-M) = axis M := by
      ext z; simp only [axis, Set.mem_ofPred_eq, ra_aux_bdry_neg]
    unfold Threads; rw [h]

/-- RA-072 — (7.9): the symmetric representative of trace 6 lies in `SL(2, ℤ)`.

L:RA-072 · §7.1, Example 7.3, (7.9), `B1-PUB.md` l. 2295–2296 · pdf `e08954fc` p. 56. -/
theorem ra_072_det : (!![5, 2; 2, 1] : Matrix (Fin 2) (Fin 2) ℤ).det = 1 := by
  rw [Matrix.det_fin_two_of]; norm_num

lemma ra_aux_mat_ext (A B : Matrix (Fin 2) (Fin 2) ℤ)
    (h : A 0 0 = B 0 0 ∧ A 0 1 = B 0 1 ∧ A 1 0 = B 1 0 ∧ A 1 1 = B 1 1) : A = B := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  ext i j; fin_cases i <;> fin_cases j <;> assumption

/-- RA-072 — Ex 7.3 (7.9)–(7.11).

L:RA-072 · §7.1, Example 7.3, (7.9)–(7.11), `B1-PUB.md` l. 2295–2305 · pdf `e08954fc` p. 56. -/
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
  have hσm : (σ₂ : Matrix (Fin 2) (Fin 2) ℤ) = !![2, -5; 1, -2] := by
    subst hσ
    have h2 : (ModularGroup.T ^ 2 : SL(2, ℤ)) = ModularGroup.T ^ ((2 : ℕ) : ℤ) :=
      (zpow_natCast _ _).symm
    rw [h2, Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mul,
      ModularGroup.coe_T_zpow, ModularGroup.coe_T_zpow, ModularGroup.coe_S]
    apply ra_aux_mat_ext
    simp [Matrix.mul_apply, Fin.sum_univ_two]
  have m00 : M 0 0 = 5 := by rw [hM]; rfl
  have m01 : M 0 1 = 2 := by rw [hM]; rfl
  have m10 : M 1 0 = 2 := by rw [hM]; rfl
  have m11 : M 1 1 = 1 := by rw [hM]; rfl
  have s00 : σ₂ 0 0 = 2 := by rw [hσm]; rfl
  have s01 : σ₂ 0 1 = -5 := by rw [hσm]; rfl
  have s10 : σ₂ 1 0 = 1 := by rw [hσm]; rfl
  have s11 : σ₂ 1 1 = -2 := by rw [hσm]; rfl
  have hσS : ((σ₂ * ModularGroup.S : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) =
      !![-5, -2; -2, -1] := by
    apply ra_aux_mat_ext
    simp [Matrix.mul_apply, Fin.sum_univ_two, ModularGroup.coe_S, s00, s01, s10, s11]
  have hσSM : σ₂ * ModularGroup.S = -M := by
    rw [ra_aux_SL_ext]
    simp [hσS, Matrix.SpecialLinearGroup.coe_neg, m00, m01, m10, m11]
  refine ⟨?_, ?_, ra_069_S.2.2.1, ra_069_S.2.2.2.2.2, ?_, hσm, ?_, ?_, ?_, ?_, hσS, hσSM, ?_⟩
  · rw [hM, Matrix.trace_fin_two_of]; norm_num
  · exact ra_aux_symm_of M (by rw [m01, m10])
  · exact (ra_069_symm_iff M).2 (by rw [m01, m10])
  · rw [hσm, Matrix.trace_fin_two_of]; norm_num
  · rw [ra_aux_SL_ext]
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.SpecialLinearGroup.coe_neg,
      s00, s01, s10, s11]
  · refine ⟨⟨2 + Complex.I, by simp⟩, rfl, ?_⟩
    apply UpperHalfPlane.ext
    rw [ra_aux_coe_smul, div_eq_iff (ra_aux_den_ne _ _)]
    show (σ₂ 0 0 : ℂ) * (2 + Complex.I) + σ₂ 0 1 =
      (2 + Complex.I) * ((σ₂ 1 0 : ℂ) * (2 + Complex.I) + σ₂ 1 1)
    rw [s00, s01, s10, s11]
    push_cast
    linear_combination -Complex.I_sq
  · left
    rw [ra_aux_SL_ext]
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.SpecialLinearGroup.coe_inv,
      Matrix.adjugate_fin_two, s00, s01, s10, s11, m00, m01, m10, m11]
  · rw [hσSM, QuotientGroup.eq]
    have hinv : (-M)⁻¹ = -M⁻¹ := inv_eq_of_mul_eq_one_right (by rw [neg_mul_neg, mul_inv_cancel])
    rw [hinv, neg_mul, inv_mul_cancel]
    exact Subgroup.mem_center_iff.mpr (fun g => by rw [mul_neg_one, neg_one_mul])

/-- RA-073 — §7.2 (7.12): a symmetric `[[a, b], [b, t - a]]` has determinant 1 iff
`a (t - a) - b² = 1` iff `(2a - t)² + (2b)² = t² - 4`.

L:RA-073 · §7.2, (7.12), `B1-PUB.md` l. 2309–2314 · pdf `e08954fc` p. 56. -/
theorem ra_073_symmetric_core (t a b : ℤ) :
    ((!![a, b; b, t - a] : Matrix (Fin 2) (Fin 2) ℤ).det = 1 ↔ a * (t - a) - b ^ 2 = 1) ∧
      (a * (t - a) - b ^ 2 = 1 ↔ (2 * a - t) ^ 2 + (2 * b) ^ 2 = t ^ 2 - 4) := by
  constructor
  · rw [Matrix.det_fin_two_of]; constructor <;> intro h <;> linear_combination h
  · constructor
    · intro h; linear_combination -4 * h
    · intro h
      have h4 : (4 : ℤ) * (a * (t - a) - b ^ 2) = 4 * 1 := by linear_combination -h
      exact mul_left_cancel₀ (by norm_num) h4

/-- RA-073 — §7.2: `t² - 4 ≡ 0, 1 (mod 4)`, so every two-square representation of `t² - 4`
has an even leg.

L:RA-073 · §7.2, after (7.12), `B1-PUB.md` l. 2316–2318 · pdf `e08954fc` p. 56. -/
theorem ra_073_even_leg (t : ℤ) :
    ((t ^ 2 - 4) % 4 = 0 ∨ (t ^ 2 - 4) % 4 = 1) ∧
      ∀ x y : ℤ, x ^ 2 + y ^ 2 = t ^ 2 - 4 → Even x ∨ Even y := by
  have hmod : (t ^ 2 - 4) % 4 = 0 ∨ (t ^ 2 - 4) % 4 = 1 := by
    rcases Int.even_or_odd' t with ⟨m, rfl | rfl⟩
    · have e : (2 * m) ^ 2 - 4 = 4 * (m ^ 2 - 1) := by ring
      rw [e]; generalize m ^ 2 - 1 = X; omega
    · have e : (2 * m + 1) ^ 2 - 4 = 4 * (m ^ 2 + m - 1) + 1 := by ring
      rw [e]; generalize m ^ 2 + m - 1 = X; omega
  refine ⟨hmod, ?_⟩
  intro x y hxy
  by_contra hne
  rw [not_or] at hne
  obtain ⟨hx, hy⟩ := hne
  rw [Int.not_even_iff_odd] at hx hy
  obtain ⟨k, rfl⟩ := hx
  obtain ⟨l, rfl⟩ := hy
  have e : (2 * k + 1) ^ 2 + (2 * l + 1) ^ 2 = 4 * (k ^ 2 + k + l ^ 2 + l) + 2 := by ring
  rw [e] at hxy
  rw [← hxy] at hmod
  generalize k ^ 2 + k + l ^ 2 + l = X at hmod
  omega

/-- a symmetric hyperbolic element threads (its axis passes through `i`). -/
lemma ra_aux_symm_threads (N : SL(2, ℤ)) (hN : IsHyp N) (h : N 0 1 = N 1 0) : Threads N :=
  ⟨1, by rw [one_smul]; exact (ra_069_axis_i N hN).2 h⟩

/-- `t² - 4` is not a square for `t ≥ 3`. -/
lemma ra_aux_not_sq (t x : ℤ) (ht : 3 ≤ t) : t ^ 2 - 4 ≠ x ^ 2 := by
  intro h
  rcases le_or_gt |x| (t - 1) with hx | hx
  · have h0 : 0 ≤ |x| := abs_nonneg x
    have : |x| ^ 2 ≤ (t - 1) ^ 2 := by nlinarith
    rw [sq_abs] at this; nlinarith
  · have : t ^ 2 ≤ |x| ^ 2 := by nlinarith
    rw [sq_abs] at this; nlinarith

/-- RA-073 — Thm 7.4 (7.13): some class of trace `t` threads iff (7.13) is solvable.

L:RA-073 · §7.2, Theorem 7.4, (7.13), `B1-PUB.md` l. 2320–2323 · pdf `e08954fc` p. 56. -/
theorem ra_073_criterion (t : ℕ) (ht : 3 ≤ t) :
    (∃ M : SL(2, ℤ), ((M : Matrix (Fin 2) (Fin 2) ℤ).trace = t ∨
        (M : Matrix (Fin 2) (Fin 2) ℤ).trace = -t) ∧ Threads M) ↔
      ∃ s b : ℤ, (t : ℤ) ^ 2 - 4 = s ^ 2 + (2 * b) ^ 2 ∧ b ≠ 0 := by
  have ht' : (3 : ℤ) ≤ t := by exact_mod_cast ht
  constructor
  · rintro ⟨M, htr, hth⟩
    have hM : IsHyp M := by
      unfold IsHyp
      rcases htr with h | h <;> rw [h] <;> simp [abs_of_nonneg] <;> omega
    obtain ⟨g, hg⟩ := (ra_aux_threads_symm M hM).1 hth
    have hsym : (g * M * g⁻¹) 0 1 = (g * M * g⁻¹) 1 0 := (hg.apply 0 1).symm
    have htrN : (g * M * g⁻¹) 0 0 + (g * M * g⁻¹) 1 1 = t ∨
        (g * M * g⁻¹) 0 0 + (g * M * g⁻¹) 1 1 = -t := by
      rw [← Matrix.trace_fin_two, ra_aux_trace_conj]; exact htr
    have hdet := ra_aux_det (g * M * g⁻¹)
    refine ⟨(g * M * g⁻¹) 0 0 - (g * M * g⁻¹) 1 1, (g * M * g⁻¹) 0 1, ?_, ?_⟩
    · rcases htrN with h | h
      · linear_combination 4 * hdet - 4 * (g * M * g⁻¹) 0 1 * hsym -
          ((g * M * g⁻¹) 0 0 + (g * M * g⁻¹) 1 1 + t) * h
      · linear_combination 4 * hdet - 4 * (g * M * g⁻¹) 0 1 * hsym -
          ((g * M * g⁻¹) 0 0 + (g * M * g⁻¹) 1 1 - t) * h
    · intro hb
      rw [hb, zero_mul, sub_zero] at hdet
      rcases Int.eq_one_or_neg_one_of_mul_eq_one' hdet with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;>
        rcases htrN with h | h <;> rw [h1, h2] at h <;> omega
  · rintro ⟨s, b, h, -⟩
    have hpar : Even ((t : ℤ) + s) := by
      have h' : Even ((t : ℤ) ^ 2 - 4) ↔ Even (s ^ 2 + (2 * b) ^ 2) := by rw [h]
      have h4e : Even (4 : ℤ) := ⟨2, by norm_num⟩
      rw [Int.even_add]
      simp [Int.even_sub, Int.even_add, Int.even_pow, h4e, parity_simps] at h'
      rw [Int.even_coe_nat]; exact h'
    obtain ⟨k, hk⟩ := hpar
    have hdet : k * ((t : ℤ) - k) - b * b = 1 := by
      have h4 : (4 : ℤ) * (k * ((t : ℤ) - k) - b * b) = 4 * 1 := by
        have hs : s = 2 * k - t := by linarith
        rw [hs] at h; linear_combination h
      exact mul_left_cancel₀ (by norm_num) h4
    let N : SL(2, ℤ) := ⟨!![k, b; b, (t : ℤ) - k], by rw [Matrix.det_fin_two_of]; exact hdet⟩
    have htrN : (N : Matrix (Fin 2) (Fin 2) ℤ).trace = t := by
      show (!![k, b; b, (t : ℤ) - k] : Matrix (Fin 2) (Fin 2) ℤ).trace = t
      rw [Matrix.trace_fin_two_of]; ring
    have hN : IsHyp N := by
      unfold IsHyp; rw [htrN]; simp; omega
    exact ⟨N, Or.inl htrN, ra_aux_symm_threads N hN rfl⟩

/-- RA-073 — Thm 7.4 (7.14), `t` odd.

L:RA-073 · §7.2, Theorem 7.4, (7.14), `B1-PUB.md` l. 2323–2325 · pdf `e08954fc` p. 56. -/
theorem ra_073_odd (t : ℕ) (ht : 3 ≤ t) (hodd : Odd t) :
    (∃ s b : ℤ, (t : ℤ) ^ 2 - 4 = s ^ 2 + (2 * b) ^ 2 ∧ b ≠ 0) ↔
      ∃ x y : ℕ, t ^ 2 - 4 = x ^ 2 + y ^ 2 := by
  have h4 : 4 ≤ t ^ 2 := by nlinarith
  have hcast : ((t ^ 2 - 4 : ℕ) : ℤ) = (t : ℤ) ^ 2 - 4 := by push_cast [h4]; ring
  have ht' : (3 : ℤ) ≤ t := by exact_mod_cast ht
  constructor
  · rintro ⟨s, b, h, -⟩
    refine ⟨s.natAbs, (2 * b).natAbs, ?_⟩
    have : ((t ^ 2 - 4 : ℕ) : ℤ) = ((s.natAbs ^ 2 + (2 * b).natAbs ^ 2 : ℕ) : ℤ) := by
      rw [hcast, h]; push_cast; rw [sq_abs, sq_abs]
    exact_mod_cast this
  · rintro ⟨x, y, h⟩
    have hZ : (t : ℤ) ^ 2 - 4 = (x : ℤ) ^ 2 + (y : ℤ) ^ 2 := by rw [← hcast, h]; push_cast; ring
    have hoddZ : Odd ((t : ℤ) ^ 2 - 4) := by
      have : Odd (t : ℤ) := by exact_mod_cast hodd
      have h4e : Even (4 : ℤ) := ⟨2, by norm_num⟩
      rw [Int.odd_sub]; simp [this.pow, h4e, parity_simps]
    rw [hZ, Int.odd_add] at hoddZ
    have hpx : ¬Even (x : ℤ) ↔ Even (y : ℤ) := by
      rw [← Int.not_even_iff_odd, Int.even_pow, Int.even_pow] at hoddZ; simpa using hoddZ
    rcases Int.even_or_odd (y : ℤ) with hy | hy
    · obtain ⟨b, hb⟩ := hy
      refine ⟨x, b, by rw [hZ, hb]; ring, ?_⟩
      rintro rfl
      apply ra_aux_not_sq t x ht'
      rw [hZ]; simp at hb; rw [hb]; ring
    · have hx : Even (x : ℤ) := by
        rcases Int.even_or_odd (x : ℤ) with h' | h'
        · exact h'
        · exfalso; exact (Int.not_even_iff_odd.mpr hy) (hpx.mp (Int.not_even_iff_odd.mpr h'))
      obtain ⟨b, hb⟩ := hx
      refine ⟨y, b, by rw [hZ, hb]; ring, ?_⟩
      rintro rfl
      apply ra_aux_not_sq t y ht'
      rw [hZ]; simp at hb; rw [hb]; ring

/-- RA-073 — Thm 7.4 (7.14), `t` even.

L:RA-073 · §7.2, Theorem 7.4, (7.14), `B1-PUB.md` l. 2323–2325 · pdf `e08954fc` p. 56. -/
theorem ra_073_even (t : ℕ) (ht : 3 ≤ t) (heven : Even t) :
    (∃ s b : ℤ, (t : ℤ) ^ 2 - 4 = s ^ 2 + (2 * b) ^ 2 ∧ b ≠ 0) ↔
      ∃ x y : ℕ, (t ^ 2 - 4) / 4 = x ^ 2 + y ^ 2 := by
  obtain ⟨m, rfl⟩ := heven
  have hm : 2 ≤ m := by omega
  have hdiv : ((m + m) ^ 2 - 4) / 4 = m ^ 2 - 1 := by
    have e : (m + m) ^ 2 = 4 * m ^ 2 := by ring
    have hm2 : 1 ≤ m ^ 2 := by nlinarith
    rw [e]; generalize m ^ 2 = P at hm2 ⊢; omega
  have hm1 : 1 ≤ m ^ 2 := by nlinarith
  have hcast : ((m ^ 2 - 1 : ℕ) : ℤ) = (m : ℤ) ^ 2 - 1 := by push_cast [hm1]; ring
  rw [hdiv]
  push_cast
  constructor
  · rintro ⟨s, b, h, -⟩
    have hs : Even s := by
      have h' : Even (((m : ℤ) + m) ^ 2 - 4) ↔ Even (s ^ 2 + (2 * b) ^ 2) := by rw [h]
      have h4e : Even (4 : ℤ) := ⟨2, by norm_num⟩
      simp [Int.even_sub, Int.even_add, Int.even_pow, h4e, parity_simps] at h'
      exact h'
    obtain ⟨x', hx'⟩ := hs
    refine ⟨x'.natAbs, b.natAbs, ?_⟩
    have : ((m ^ 2 - 1 : ℕ) : ℤ) = ((x'.natAbs ^ 2 + b.natAbs ^ 2 : ℕ) : ℤ) := by
      rw [hcast]; push_cast; rw [sq_abs, sq_abs]
      rw [hx'] at h
      exact mul_left_cancel₀ (show (4 : ℤ) ≠ 0 by norm_num) (by linear_combination h)
    exact_mod_cast this
  · rintro ⟨x, y, h⟩
    have hZ : (m : ℤ) ^ 2 - 1 = (x : ℤ) ^ 2 + (y : ℤ) ^ 2 := by rw [← hcast, h]; push_cast; ring
    by_cases hy : y = 0
    · refine ⟨2 * y, x, by linear_combination 4 * hZ, ?_⟩
      intro hx; subst hy
      have : ((x : ℤ)) = 0 := hx
      rw [this] at hZ; push_cast at hZ; nlinarith
    · refine ⟨2 * x, y, by linear_combination 4 * hZ, by exact_mod_cast hy⟩

lemma ra_aux_two_sq (n : ℕ) :
    (∃ x y : ℕ, n = x ^ 2 + y ^ 2) ↔
      ∀ q : ℕ, q.Prime → q % 4 = 3 → Even (padicValNat q n) := by
  rw [Nat.eq_sq_add_sq_iff]
  constructor
  · intro h q hq hq3
    by_cases hmem : q ∈ n.primeFactors
    · exact h q hmem hq3
    · rw [Nat.mem_primeFactors] at hmem
      by_cases hn : n = 0
      · subst hn; simp
      · have hnd : ¬ q ∣ n := fun hd => hmem ⟨hq, hd, hn⟩
        rw [padicValNat.eq_zero_of_not_dvd hnd]; exact ⟨0, rfl⟩
  · intro h q hmem hq3
    exact h q (Nat.prime_of_mem_primeFactors hmem) hq3

/-- RA-073 — Thm 7.4, the two-squares form: no prime `≡ 3 (mod 4)` divides the relevant
quantity to an odd power.

L:RA-073 · §7.2, Theorem 7.4, after (7.14), `B1-PUB.md` l. 2326–2327 · pdf `e08954fc` p. 56. -/
theorem ra_073_two_squares (t : ℕ) (ht : 3 ≤ t) :
    (Odd t → ((∃ x y : ℕ, t ^ 2 - 4 = x ^ 2 + y ^ 2) ↔
      ∀ q : ℕ, q.Prime → q % 4 = 3 → Even (padicValNat q (t ^ 2 - 4)))) ∧
    (Even t → ((∃ x y : ℕ, (t ^ 2 - 4) / 4 = x ^ 2 + y ^ 2) ↔
      ∀ q : ℕ, q.Prime → q % 4 = 3 → Even (padicValNat q ((t ^ 2 - 4) / 4)))) := by
  exact
    ⟨fun _ => ra_aux_two_sq _, fun _ => ra_aux_two_sq _⟩

/-- RA-074 — Thm 7.5 (7.15) and its witness `(s, b) = (u², u) = (t - 2, Tr η)`.

L:RA-074 · §7.2, Theorem 7.5, (7.15), `B1-PUB.md` l. 2345–2350 · pdf `e08954fc` p. 57. -/
theorem ra_074_witness (u t : ℤ) (hu : 1 ≤ u) (ht : t = u ^ 2 + 2) :
    t ^ 2 - 4 = (t - 2) * (t + 2) ∧ (t - 2) * (t + 2) = u ^ 2 * (u ^ 2 + 4) ∧
      u ^ 2 * (u ^ 2 + 4) = (u ^ 2) ^ 2 + (2 * u) ^ 2 ∧
      t ^ 2 - 4 = (u ^ 2) ^ 2 + (2 * u) ^ 2 ∧ u ≠ 0 ∧ u ^ 2 = t - 2 := by
  subst ht
  exact ⟨by ring, by ring, by ring, by ring, by omega, by ring⟩

/-- RA-074 — Thm 7.5: `t = u² + 2` is the trace of `η²`, `η = ½(u + v√D)` of norm `-1`,
and `Tr η = u`.

L:RA-074 · §7.2, Theorem 7.5, `B1-PUB.md` l. 2345–2347 · pdf `e08954fc` p. 57. -/
theorem ra_074_trace_eta (u v : ℤ) (D : ℕ) (hu : 1 ≤ u) (hN : u ^ 2 - D * v ^ 2 = -4) :
    ((u + v * Real.sqrt D) / 2) * ((u - v * Real.sqrt D) / 2) = -1 ∧
      (u + v * Real.sqrt D) / 2 + (u - v * Real.sqrt D) / 2 = u ∧
      ((u + v * Real.sqrt D) / 2) ^ 2 + ((u - v * Real.sqrt D) / 2) ^ 2 = u ^ 2 + 2 := by
  have hq : Real.sqrt D ^ 2 = D := Real.sq_sqrt (Nat.cast_nonneg D)
  have hN' : (u : ℝ) ^ 2 - D * (v : ℝ) ^ 2 = -4 := by exact_mod_cast hN
  refine ⟨?_, by ring, ?_⟩
  · linear_combination (1 / 4 : ℝ) * hN' - ((v : ℝ) ^ 2 / 4) * hq
  · linear_combination ((v : ℝ) ^ 2 / 2) * hq - (1 / 2 : ℝ) * hN'

/-- RA-074 — Thm 7.5: every trace `u² + 2` threads (GRADE-QUESTION: reuses [Ax, Thr]).

L:RA-074 · §7.2, Theorem 7.5, `B1-PUB.md` l. 2349–2350 · pdf `e08954fc` p. 57. -/
theorem ra_074_threads (u : ℤ) (hu : 1 ≤ u) :
    ∃ M : SL(2, ℤ), ((M : Matrix (Fin 2) (Fin 2) ℤ).trace = u ^ 2 + 2 ∨
      (M : Matrix (Fin 2) (Fin 2) ℤ).trace = -(u ^ 2 + 2)) ∧ Threads M := by
  let N : SL(2, ℤ) := ⟨!![u ^ 2 + 1, u; u, 1], by rw [Matrix.det_fin_two_of]; ring⟩
  have htrN : (N : Matrix (Fin 2) (Fin 2) ℤ).trace = u ^ 2 + 2 := by
    show (!![u ^ 2 + 1, u; u, 1] : Matrix (Fin 2) (Fin 2) ℤ).trace = u ^ 2 + 2
    rw [Matrix.trace_fin_two_of]; ring
  have hN : IsHyp N := by
    unfold IsHyp; rw [htrN, abs_of_pos (by positivity)]; nlinarith
  exact ⟨N, Or.inl htrN, ra_aux_symm_threads N hN rfl⟩

lemma ra_aux_not_isSquare (n : ℕ) (k : ℕ) (hk : k ^ 2 < n) (hk1 : n < (k + 1) ^ 2) :
    ¬ IsSquare n := by
  rintro ⟨r, hr⟩
  rcases le_or_gt r k with h | h
  · have : r * r ≤ k ^ 2 := by nlinarith
    omega
  · have : (k + 1) ^ 2 ≤ r * r := by nlinarith
    omega

/-- RA-077 — Ex 7.7, the table row `t = 15`.

L:RA-077 · §7.2, Example 7.7, table row 15, `B1-PUB.md` l. 2398–2403 · pdf `e08954fc` p. 58. -/
theorem ra_077_fifteen :
    (15 : ℤ) - 2 = 13 ∧ (15 : ℤ) + 2 = 17 ∧ Nat.Prime 13 ∧ 13 % 4 = 1 ∧ Nat.Prime 17 ∧
      17 % 4 = 1 ∧ ¬ IsSquare (13 : ℕ) ∧ ¬ IsSquare (17 : ℕ) ∧
      (13 : ℤ) = 2 ^ 2 + 3 ^ 2 ∧ (17 : ℤ) = 1 ^ 2 + 4 ^ 2 ∧
      (15 : ℤ) ^ 2 - 4 = 221 ∧ (221 : ℤ) = 13 * 17 ∧ (221 : ℤ) = 11 ^ 2 + (2 * 5) ^ 2 := by
  exact
    ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
      ra_aux_not_isSquare 13 3 (by norm_num) (by norm_num),
      ra_aux_not_isSquare 17 4 (by norm_num) (by norm_num),
      by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- RA-077 — Ex 7.7, the table row `t = 39`.

L:RA-077 · §7.2, Example 7.7, table row 39, `B1-PUB.md` l. 2398–2404 · pdf `e08954fc` p. 58. -/
theorem ra_077_thirtynine :
    (39 : ℤ) - 2 = 37 ∧ (39 : ℤ) + 2 = 41 ∧ Nat.Prime 37 ∧ 37 % 4 = 1 ∧ Nat.Prime 41 ∧
      41 % 4 = 1 ∧ ¬ IsSquare (37 : ℕ) ∧ ¬ IsSquare (41 : ℕ) ∧
      (37 : ℤ) = 1 ^ 2 + 6 ^ 2 ∧ (41 : ℤ) = 4 ^ 2 + 5 ^ 2 ∧
      (39 : ℤ) ^ 2 - 4 = 1517 ∧ (1517 : ℤ) = 37 * 41 ∧ (1517 : ℤ) = 29 ^ 2 + (2 * 13) ^ 2 := by
  exact
    ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
      ra_aux_not_isSquare 37 6 (by norm_num) (by norm_num),
      ra_aux_not_isSquare 41 6 (by norm_num) (by norm_num),
      by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- RA-077 — (7.18) and the forced even coordinate of 221.

L:RA-077 · §7.2, Example 7.7, (7.17)–(7.18), `B1-PUB.md` l. 2406–2411 · pdf `e08954fc` p. 58. -/
theorem ra_077_gaussian :
    (⟨2, 3⟩ : GaussianInt) * ⟨1, -4⟩ = ⟨14, -5⟩ ∧ (14 : ℤ) ^ 2 + 5 ^ 2 = 221 ∧
      Odd (221 : ℤ) ∧ ∀ x y : ℤ, x ^ 2 + y ^ 2 = 221 → (Even x ↔ ¬ Even y) := by
  refine ⟨by decide, by norm_num, by decide, ?_⟩
  intro x y h
  rcases Int.even_or_odd' x with ⟨k, rfl | rfl⟩ <;> rcases Int.even_or_odd' y with ⟨l, rfl | rfl⟩
  · exfalso
    have e : (2 * k) ^ 2 + (2 * l) ^ 2 = 4 * (k ^ 2 + l ^ 2) := by ring
    rw [e] at h; generalize k ^ 2 + l ^ 2 = X at h; omega
  · simp [parity_simps]
  · simp [parity_simps]
  · exfalso
    have e : (2 * k + 1) ^ 2 + (2 * l + 1) ^ 2 = 4 * (k ^ 2 + k + l ^ 2 + l) + 2 := by ring
    rw [e] at h; generalize k ^ 2 + k + l ^ 2 + l = X at h; omega

end RootAtlas.Reciprocity
