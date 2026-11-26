import Mathlib

/-!
# Unit RootAtlas.Generation (`RootAtlas/Generation`) — proofs

Proofs of the statements of `RootAtlas/Generation/Challenge.lean` (legs RA-015b, RA-039a,
RA-039b, RA-039e1 and RA-042b of *The Root Atlas of the Modular Neighborhood*; served source
`B1-PUB.md`, sha256 prefix `4467dd95`; served pdf prefix `e08954fc`). This module imports
Mathlib only, opens the same namespace, restates the eleven definitions of the Challenge
byte-identically, and proves each theorem under its own name and statement. Helper lemmas carry
the prefix `gn_`; the helper definitions are `gnW` (w_p in SL(2, ℝ)), `gnL` (the lower
translation [[1, 0], [x, 1]] as a word in S and T) and `gnF` (the first rung T·w_p).

Helpers restated (never imported) from `RootAtlas/Floors/Solution.lean` (the Γ0(p) membership,
w_p, the two-coset decomposition, the trace of w_p·γ, the PSL-order helpers) and from
`RootAtlas/EvenStages/Solution.lean` (the values λ₃, λ₄, λ₆); each carries its source line.

The generation of Γ0(p) for p = 2, 3 is proved here in its conjugated form, by a Euclid
reduction on the lower-left entry (`gn_euclid`).

All seven theorems of the Challenge are proved here; none is absent, none is OPEN.
-/

open scoped MatrixGroups

namespace RootAtlas.Generation

/-! ## Definitions (spec `specs/RA-039b.md` §3; every locus is a line of `B1-PUB.md`) -/

/-- [Fr] Γ0(p) inside SL(2, ℝ). (1.2) l. 36–41, §3.1 l. 726–727. -/
noncomputable def gamma0R (p : ℕ) : Subgroup SL(2, ℝ) :=
  (CongruenceSubgroup.Gamma0 p).map (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ))

/-- [Fr] The Fricke involution w_p = (1/√p)[[0, −1], [p, 0]]. (1.2) l. 40, (3.1) l. 729. -/
noncomputable def wMat (p : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
  (Real.sqrt p)⁻¹ • !![0, -1; (p : ℝ), 0]

/-- [Fr] Γ0(p)⁺ = ⟨Γ0(p), w_p⟩ in SL(2, ℝ). (1.2) l. 41, (3.2) l. 733. -/
noncomputable def gamma0Plus (p : ℕ) : Subgroup SL(2, ℝ) :=
  Subgroup.closure ((gamma0R p : Set SL(2, ℝ)) ∪ {g | (g : Matrix (Fin 2) (Fin 2) ℝ) = wMat p})

/-- [Fr] The floor element Tⁿ w_p of (3.5), l. 755–756; n = 1 is the first rung. -/
noncomputable def floorN (p n : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
  (Real.sqrt p)⁻¹ • !![(n : ℝ) * p, -1; (p : ℝ), 0]

/-- [Hk] λ_q = 2 cos(π/q), (1.1) l. 32, (5.2) l. 1415; used at q ≥ 3 only. -/
noncomputable def heckeLambda (q : ℕ) : ℝ := 2 * Real.cos (Real.pi / q)

/-- [Hk] S = [[0, −1], [1, 0]], (5.2) l. 1413. -/
noncomputable def heckeS : SL(2, ℝ) :=
  ⟨!![0, -1; 1, 0], by norm_num [Matrix.det_fin_two_of]⟩

/-- [Hk] T_λ = [[1, λ], [0, 1]], (5.2) l. 1414. -/
noncomputable def heckeT (lam : ℝ) : SL(2, ℝ) :=
  ⟨!![1, lam; 0, 1], by norm_num [Matrix.det_fin_two_of]⟩

/-- [Hk] The Hecke group G(λ) = ⟨S, T_λ⟩ in SL(2, ℝ), (5.2) l. 1411–1412. -/
noncomputable def heckeGroup (lam : ℝ) : Subgroup SL(2, ℝ) :=
  Subgroup.closure {heckeS, heckeT lam}

/-- [Hk] R = TS, the elliptic generator, (5.16) l. 1541. -/
noncomputable def heckeR (lam : ℝ) : SL(2, ℝ) := heckeT lam * heckeS

/-- [Hk] λ is a Hecke parameter of the page: λ_q with q ≥ 3 ((1.1)), or 2 (q = ∞, l. 1242). -/
def IsHeckeParam (lam : ℝ) : Prop :=
  (∃ q : ℕ, 3 ≤ q ∧ lam = heckeLambda q) ∨ lam = 2

/-- diag(x, x⁻¹) in SL(2, ℝ); at x = p^{1/4} the conjugacy of l. 1234, l. 1935. -/
noncomputable def diagSL (x : ℝ) (hx : x ≠ 0) : SL(2, ℝ) :=
  ⟨!![x, 0; 0, x⁻¹], by simp [Matrix.det_fin_two_of, hx]⟩

/-! ## Helpers restated from `RootAtlas/Floors/Solution.lean` (prefix `fl_` → `gn_`) -/

/-- Restated from `Floors/Solution.lean` l. 123 (`fl_coe_map`). -/
theorem gn_coe_map (γ : SL(2, ℤ)) :
    ((Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ) γ : SL(2, ℝ)) :
      Matrix (Fin 2) (Fin 2) ℝ) = (γ : Matrix (Fin 2) (Fin 2) ℤ).map (Int.cast : ℤ → ℝ) := rfl

/-- Restated from `Floors/Solution.lean` l. 127 (`fl_mem_gamma0R`). -/
theorem gn_mem_gamma0R {p : ℕ} {g : SL(2, ℝ)} :
    g ∈ gamma0R p ↔ ∃ γ ∈ CongruenceSubgroup.Gamma0 p,
      (g : Matrix (Fin 2) (Fin 2) ℝ) = (γ : Matrix (Fin 2) (Fin 2) ℤ).map (Int.cast : ℤ → ℝ) := by
  unfold gamma0R
  rw [Subgroup.mem_map]
  constructor
  · rintro ⟨γ, hγ, rfl⟩; exact ⟨γ, hγ, rfl⟩
  · rintro ⟨γ, hγ, h⟩; exact ⟨γ, hγ, Subtype.ext h.symm⟩

/-- Restated from `Floors/Solution.lean` l. 136 (`fl_gamma0_dvd`). -/
theorem gn_gamma0_dvd {p : ℕ} {γ : SL(2, ℤ)} (hγ : γ ∈ CongruenceSubgroup.Gamma0 p) :
    (p : ℤ) ∣ (γ : Matrix (Fin 2) (Fin 2) ℤ) 1 0 := by
  rw [CongruenceSubgroup.Gamma0_mem] at hγ
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).1 hγ

/-- Restated from `Floors/Solution.lean` l. 141 (`fl_gamma0_of_dvd`). -/
theorem gn_gamma0_of_dvd {p : ℕ} {γ : SL(2, ℤ)}
    (h : (p : ℤ) ∣ (γ : Matrix (Fin 2) (Fin 2) ℤ) 1 0) :
    γ ∈ CongruenceSubgroup.Gamma0 p := by
  rw [CongruenceSubgroup.Gamma0_mem]
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).2 h

/-- Restated from `Floors/Solution.lean` l. 146 (`fl_sqrt_pos`). -/
theorem gn_sqrt_pos {p : ℕ} (hp : 0 < p) : 0 < Real.sqrt p :=
  Real.sqrt_pos.2 (by exact_mod_cast hp)

/-- Restated from `Floors/Solution.lean` l. 148 (`fl_sq_sqrt`). -/
theorem gn_sq_sqrt (p : ℕ) : Real.sqrt p ^ 2 = p := Real.sq_sqrt (by positivity)

/-- Restated from `Floors/Solution.lean` l. 150 (`fl_wMat_det`). -/
theorem gn_wMat_det {p : ℕ} (hp : 0 < p) : (wMat p).det = 1 := by
  have hs := gn_sqrt_pos hp
  have hsq := gn_sq_sqrt p
  simp [wMat, Matrix.det_fin_two]
  field_simp
  linear_combination -hsq

/-- w_p as an element of SL(2, ℝ). Restated from `Floors/Solution.lean` l. 158 (`flW`). -/
noncomputable def gnW (p : ℕ) (hp : 0 < p) : SL(2, ℝ) := ⟨wMat p, gn_wMat_det hp⟩

theorem gn_W_coe {p : ℕ} (hp : 0 < p) :
    ((gnW p hp : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) = wMat p :=
  rfl

theorem gn_W_mem {p : ℕ} (hp : 0 < p) : gnW p hp ∈ gamma0Plus p :=
  Subgroup.subset_closure (Or.inr rfl)

theorem gn_gamma0R_le {p : ℕ} : gamma0R p ≤ gamma0Plus p :=
  fun _ hg => Subgroup.subset_closure (Or.inl hg)

/-- Restated from `Floors/Solution.lean` l. 171 (`fl_trace_w_mul`). -/
theorem gn_trace_w_mul (p : ℕ) (H : Matrix (Fin 2) (Fin 2) ℝ) :
    (wMat p * H).trace = (Real.sqrt p)⁻¹ * (p * H 0 1 - H 1 0) := by
  rw [Matrix.trace_fin_two]
  simp only [wMat, Matrix.smul_apply, Matrix.mul_apply, Fin.sum_univ_two]
  simp
  ring

/-- Restated from `Floors/Solution.lean` l. 183 (`fl_trace_w_gamma`). -/
theorem gn_trace_w_gamma {p : ℕ} (hp : 0 < p) {γ : SL(2, ℤ)}
    (hγ : γ ∈ CongruenceSubgroup.Gamma0 p) :
    ∃ k : ℤ, (wMat p * (γ : Matrix (Fin 2) (Fin 2) ℤ).map (Int.cast : ℤ → ℝ)).trace =
      k * Real.sqrt p := by
  obtain ⟨c, hc⟩ := gn_gamma0_dvd hγ
  refine ⟨(γ : Matrix (Fin 2) (Fin 2) ℤ) 0 1 - c, ?_⟩
  rw [gn_trace_w_mul]
  have hs := gn_sqrt_pos hp
  have hsq := gn_sq_sqrt p
  simp only [Matrix.map_apply, hc]
  push_cast
  field_simp
  linear_combination (-((γ : Matrix (Fin 2) (Fin 2) ℤ) 0 1 - (c : ℝ))) * hsq

/-- Restated from `Floors/Solution.lean` l. 198 (`fl_conj`). -/
theorem gn_conj {p : ℕ} (hp : 0 < p) {h : SL(2, ℝ)} (hh : h ∈ gamma0R p) :
    ∃ h' ∈ gamma0R p, h * gnW p hp = gnW p hp * h' ∧ gnW p hp * h = h' * gnW p hp := by
  obtain ⟨γ, hγ, hg⟩ := gn_mem_gamma0R.1 hh
  obtain ⟨c, hc⟩ := gn_gamma0_dvd hγ
  set a := (γ : Matrix (Fin 2) (Fin 2) ℤ) 0 0
  set b := (γ : Matrix (Fin 2) (Fin 2) ℤ) 0 1
  set d := (γ : Matrix (Fin 2) (Fin 2) ℤ) 1 1
  have hdet : a * d - b * (p * c) = 1 := by
    have := γ.2
    rw [Matrix.det_fin_two, hc] at this
    linear_combination this
  let γ' : SL(2, ℤ) := ⟨!![d, -c; -(p : ℤ) * b, a], by
    rw [Matrix.det_fin_two_of]; linear_combination hdet⟩
  have hγ' : γ' ∈ CongruenceSubgroup.Gamma0 p := gn_gamma0_of_dvd ⟨-b, by simp [γ']⟩
  have hs := gn_sqrt_pos hp
  have hsq := gn_sq_sqrt p
  refine ⟨Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ) γ', gn_mem_gamma0R.2 ⟨γ', hγ', rfl⟩,
    ?_, ?_⟩
  · apply Subtype.ext
    simp only [Matrix.SpecialLinearGroup.coe_mul, gn_W_coe, gn_coe_map, hg]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [wMat, γ', Matrix.mul_apply, Fin.sum_univ_two, hc, a, b, d] <;> try ring
  · apply Subtype.ext
    simp only [Matrix.SpecialLinearGroup.coe_mul, gn_W_coe, gn_coe_map, hg]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [wMat, γ', Matrix.mul_apply, Fin.sum_univ_two, hc, a, b, d] <;> try ring

/-- Restated from `Floors/Solution.lean` l. 228 (`fl_wMat_sq`). -/
theorem gn_wMat_sq {p : ℕ} (hp : 0 < p) : wMat p * wMat p = -1 := by
  have hs := gn_sqrt_pos hp
  have hsq := gn_sq_sqrt p
  ext i j
  fin_cases i <;> fin_cases j <;> simp [wMat, Matrix.mul_apply, Fin.sum_univ_two] <;>
    field_simp <;> linear_combination (-1 : ℝ) * hsq

/-- Restated from `Floors/Solution.lean` l. 235 (`fl_W_sq_mem`). -/
theorem gn_W_sq_mem {p : ℕ} (hp : 0 < p) : gnW p hp * gnW p hp ∈ gamma0R p := by
  apply gn_mem_gamma0R.2
  refine ⟨-1, gn_gamma0_of_dvd (by simp), ?_⟩
  rw [Matrix.SpecialLinearGroup.coe_mul, gn_W_coe, gn_wMat_sq hp]
  ext i j
  fin_cases i <;> fin_cases j <;> simp

/-- Restated from `Floors/Solution.lean` l. 242 (`fl_cosets_SL`). -/
theorem gn_cosets_SL {p : ℕ} (hp : 0 < p) (g : SL(2, ℝ)) :
    (∃ h ∈ gamma0R p,
        (g : Matrix (Fin 2) (Fin 2) ℝ) = wMat p * (h : Matrix (Fin 2) (Fin 2) ℝ)) ↔
      ∃ h ∈ gamma0R p, g = gnW p hp * h := by
  constructor
  · rintro ⟨h, hh, e⟩
    exact ⟨h, hh, Subtype.ext (by rw [Matrix.SpecialLinearGroup.coe_mul, gn_W_coe]; exact e)⟩
  · rintro ⟨h, hh, rfl⟩
    exact ⟨h, hh, by rw [Matrix.SpecialLinearGroup.coe_mul, gn_W_coe]⟩

/-- The two cosets of Γ0(p) in Γ0(p)⁺. Restated from `Floors/Solution.lean` l. 252
(`ra_002a_two_cosets`), adapted: the hypothesis `Squarefree p` is replaced by `0 < p`, the only
use the proof makes of it. -/
theorem gn_two_cosets {p : ℕ} (hp0 : 0 < p) (g : SL(2, ℝ)) :
    g ∈ gamma0Plus p ↔
      g ∈ gamma0R p ∨
        ∃ h ∈ gamma0R p,
          (g : Matrix (Fin 2) (Fin 2) ℝ) = wMat p * (h : Matrix (Fin 2) (Fin 2) ℝ) := by
  rw [gn_cosets_SL hp0]
  set W := gnW p hp0 with hW
  have hWW := gn_W_sq_mem hp0
  constructor
  · intro hg
    induction hg using Subgroup.closure_induction with
    | mem x hx =>
      rcases hx with hx | hx
      · exact Or.inl hx
      · right
        refine ⟨1, one_mem _, Subtype.ext ?_⟩
        rw [mul_one, hW, gn_W_coe]
        exact hx
    | one => exact Or.inl (one_mem _)
    | mul x y _ _ hx hy =>
      rcases hx with hx | ⟨h1, hh1, rfl⟩ <;> rcases hy with hy | ⟨h2, hh2, rfl⟩
      · exact Or.inl (mul_mem hx hy)
      · obtain ⟨x', hx', e1, -⟩ := gn_conj hp0 hx
        right
        refine ⟨x' * h2, mul_mem hx' hh2, ?_⟩
        rw [← mul_assoc, e1, mul_assoc]
      · right
        exact ⟨h1 * y, mul_mem hh1 hy, by rw [mul_assoc]⟩
      · obtain ⟨h1', hh1', e1, -⟩ := gn_conj hp0 hh1
        left
        have : W * h1 * (W * h2) = W * W * (h1' * h2) := by
          rw [show W * h1 * (W * h2) = W * (h1 * W) * h2 by simp only [mul_assoc], e1]
          simp only [mul_assoc]
          rfl
        rw [this]
        exact mul_mem hWW (mul_mem hh1' hh2)
    | inv x _ hx =>
      rcases hx with hx | ⟨h, hh, rfl⟩
      · exact Or.inl (inv_mem hx)
      · obtain ⟨k, hk, e, -⟩ := gn_conj hp0 (inv_mem hh)
        right
        refine ⟨k * (W * W)⁻¹, mul_mem hk (inv_mem hWW), ?_⟩
        calc (W * h)⁻¹ = h⁻¹ * W * (W * W)⁻¹ := by group
          _ = W * k * (W * W)⁻¹ := by rw [e]
          _ = W * (k * (W * W)⁻¹) := by rw [mul_assoc]
  · rintro (h | ⟨h, hh, rfl⟩)
    · exact gn_gamma0R_le h
    · exact mul_mem (gn_W_mem hp0) (gn_gamma0R_le hh)

/-- Restated from `Floors/Solution.lean` l. 374 (`fl_mk_eq_one_iff`). -/
theorem gn_mk_eq_one_iff (g : SL(2, ℝ)) :
    (QuotientGroup.mk g : PSL(2, ℝ)) = 1 ↔
      (g : Matrix (Fin 2) (Fin 2) ℝ) = 1 ∨ (g : Matrix (Fin 2) (Fin 2) ℝ) = -1 := by
  rw [QuotientGroup.eq_one_iff, Matrix.SpecialLinearGroup.mem_center_iff]
  constructor
  · rintro ⟨r, hr, e⟩
    simp only [Fintype.card_fin] at hr
    have hr' : r * r = 1 := by rw [← sq]; exact hr
    rcases mul_self_eq_one_iff.1 hr' with rfl | rfl
    · left; rw [← e]; ext i j; fin_cases i <;> fin_cases j <;> simp
    · right; rw [← e]; ext i j; fin_cases i <;> fin_cases j <;> simp
  · rintro (h | h)
    · exact ⟨1, by simp, by rw [h]; ext i j; fin_cases i <;> fin_cases j <;> simp⟩
    · exact ⟨-1, by simp, by rw [h]; ext i j; fin_cases i <;> fin_cases j <;> simp⟩

/-- Restated from `Floors/Solution.lean` l. 390 (`fl_sq`). -/
theorem gn_sq (M : Matrix (Fin 2) (Fin 2) ℝ) (h : M.det = 1) : M ^ 2 = M.trace • M - 1 := by
  rw [Matrix.det_fin_two] at h
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sq, Matrix.mul_apply, Fin.sum_univ_two, Matrix.trace_fin_two] <;>
    first | linear_combination -h | ring

/-- Restated from `Floors/Solution.lean` l. 408 (`fl_ne_one_of_trace`). -/
theorem gn_ne_one_of_trace (g : SL(2, ℝ)) (h : (g : Matrix (Fin 2) (Fin 2) ℝ).trace ≠ 2)
    (h' : (g : Matrix (Fin 2) (Fin 2) ℝ).trace ≠ -2) : (QuotientGroup.mk g : PSL(2, ℝ)) ≠ 1 := by
  intro e
  rcases (gn_mk_eq_one_iff g).1 e with e | e
  · apply h; rw [e]; simp
  · apply h'; rw [e]; simp

/-- Restated from `Floors/Solution.lean` l. 414 (`fl_mk_pow`). -/
theorem gn_mk_pow (g : SL(2, ℝ)) (n : ℕ) :
    (QuotientGroup.mk g : PSL(2, ℝ)) ^ n = QuotientGroup.mk (g ^ n) :=
  rfl

/-- Restated from `Floors/Solution.lean` l. 417 (`fl_pow_eq_one`). -/
theorem gn_pow_eq_one (g : SL(2, ℝ)) (n : ℕ)
    (h : (g : Matrix (Fin 2) (Fin 2) ℝ) ^ n = 1 ∨ (g : Matrix (Fin 2) (Fin 2) ℝ) ^ n = -1) :
    (QuotientGroup.mk g : PSL(2, ℝ)) ^ n = 1 := by
  rw [gn_mk_pow, gn_mk_eq_one_iff, Matrix.SpecialLinearGroup.coe_pow]
  exact h

/-- Restated from `Floors/Solution.lean` l. 503 (`fl_scalar_of`). -/
theorem gn_scalar_of (g : SL(2, ℝ)) (t c : ℝ) (ht : t ≠ 0)
    (h : t • (g : Matrix (Fin 2) (Fin 2) ℝ) = c • 1) :
    (g : Matrix (Fin 2) (Fin 2) ℝ) = 1 ∨ (g : Matrix (Fin 2) (Fin 2) ℝ) = -1 := by
  have e := fun i j => congrFun (congrFun h i) j
  have h00 := e 0 0
  have h01 := e 0 1
  have h10 := e 1 0
  have h11 := e 1 1
  simp only [Matrix.smul_apply, Matrix.one_apply, smul_eq_mul] at h00 h01 h10 h11
  norm_num at h00 h01 h10 h11
  rcases h01 with h01 | h01
  · exact absurd h01 ht
  rcases h10 with h10 | h10
  · exact absurd h10 ht
  have hd : (g : Matrix (Fin 2) (Fin 2) ℝ) 0 0 = (g : Matrix (Fin 2) (Fin 2) ℝ) 1 1 :=
    mul_left_cancel₀ ht (h00.trans h11.symm)
  have hdet := g.2
  rw [Matrix.det_fin_two, h01, h10, ← hd] at hdet
  rcases mul_self_eq_one_iff.1 (by simpa using hdet) with h1 | h1
  · left; ext i j; fin_cases i <;> fin_cases j <;> simp [h1, h01, h10, ← hd]
  · right; ext i j; fin_cases i <;> fin_cases j <;> simp [h1, h01, h10, ← hd]

/-! ## D3 — the trace lemma: traces of Γ0(p)⁺ lie in ℤ ∪ √p·ℤ, and conjugation keeps them -/

theorem gn_trace_mem {p : ℕ} (hp : 0 < p) {g : SL(2, ℝ)} (hg : g ∈ gamma0Plus p) :
    (∃ k : ℤ, (g : Matrix (Fin 2) (Fin 2) ℝ).trace = k) ∨
      ∃ k : ℤ, (g : Matrix (Fin 2) (Fin 2) ℝ).trace = k * Real.sqrt p := by
  rcases (gn_two_cosets hp g).1 hg with h | ⟨h, hh, e⟩
  · left
    obtain ⟨γ, -, e⟩ := gn_mem_gamma0R.1 h
    exact ⟨(γ : Matrix (Fin 2) (Fin 2) ℤ).trace, by rw [e]; simp [Matrix.trace_fin_two]⟩
  · right
    obtain ⟨γ, hγ, e'⟩ := gn_mem_gamma0R.1 hh
    rw [e, e']
    exact gn_trace_w_gamma hp hγ

theorem gn_trace_conj (g h : SL(2, ℝ)) :
    ((MulAut.conj g h : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ).trace =
      (h : Matrix (Fin 2) (Fin 2) ℝ).trace := by
  have e : ((g⁻¹ : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) * (g : Matrix (Fin 2) (Fin 2) ℝ) = 1 := by
    rw [← Matrix.SpecialLinearGroup.coe_mul, inv_mul_cancel, Matrix.SpecialLinearGroup.coe_one]
  rw [MulAut.conj_apply, Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mul,
    Matrix.trace_mul_cycle, e, one_mul]

/-! ## D1 — the Hecke group: T-translations, −1, the lower translation -/

theorem gn_S_coe : ((heckeS : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) = !![0, -1; 1, 0] := rfl

theorem gn_T_coe (x : ℝ) : ((heckeT x : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) = !![1, x; 0, 1] :=
  rfl

theorem gn_R_coe (x : ℝ) :
    ((heckeR x : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) = !![x, -1; 1, 0] := by
  rw [heckeR, Matrix.SpecialLinearGroup.coe_mul, gn_T_coe, gn_S_coe]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

theorem gn_S_mem (s : ℝ) : heckeS ∈ heckeGroup s := Subgroup.subset_closure (by simp)

theorem gn_T_mem (s : ℝ) : heckeT s ∈ heckeGroup s := Subgroup.subset_closure (by simp)

theorem gn_R_mem (s : ℝ) : heckeR s ∈ heckeGroup s := mul_mem (gn_T_mem s) (gn_S_mem s)

theorem gn_T_add (x y : ℝ) : heckeT x * heckeT y = heckeT (x + y) := by
  apply Subtype.ext
  rw [Matrix.SpecialLinearGroup.coe_mul, gn_T_coe, gn_T_coe, gn_T_coe]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]; ring

theorem gn_T_zero : heckeT 0 = 1 := by
  apply Subtype.ext
  rw [gn_T_coe, Matrix.SpecialLinearGroup.coe_one]
  ext i j; fin_cases i <;> fin_cases j <;> simp

theorem gn_T_inv (x : ℝ) : (heckeT x)⁻¹ = heckeT (-x) :=
  inv_eq_of_mul_eq_one_right (by rw [gn_T_add, add_neg_cancel, gn_T_zero])

theorem gn_T_zmul_mem (s : ℝ) (k : ℤ) : heckeT (k * s) ∈ heckeGroup s := by
  induction k using Int.induction_on with
  | zero => rw [Int.cast_zero, zero_mul, gn_T_zero]; exact one_mem _
  | succ n ih =>
    rw [show (((n : ℤ) + 1 : ℤ) : ℝ) * s = (n : ℤ) * s + s by push_cast; ring, ← gn_T_add]
    exact mul_mem ih (gn_T_mem s)
  | pred n ih =>
    rw [show ((-(n : ℤ) - 1 : ℤ) : ℝ) * s = (-(n : ℤ) : ℤ) * s + -s by push_cast; ring,
      ← gn_T_add, ← gn_T_inv]
    exact mul_mem ih (inv_mem (gn_T_mem s))

theorem gn_neg_one_eq : heckeS * heckeS = -1 := by
  apply Subtype.ext
  rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_neg,
    Matrix.SpecialLinearGroup.coe_one, gn_S_coe]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

/-- The lower translation [[1, 0], [x, 1]] = S·T(−x)·S³. -/
noncomputable def gnL (x : ℝ) : SL(2, ℝ) := heckeS * heckeT (-x) * (heckeS * heckeS * heckeS)

theorem gn_L_coe (x : ℝ) : ((gnL x : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) = !![1, 0; x, 1] := by
  simp only [gnL, Matrix.SpecialLinearGroup.coe_mul, gn_S_coe, gn_T_coe]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

theorem gn_L_mem (s : ℝ) (m : ℤ) : gnL (m * s) ∈ heckeGroup s := by
  have hT : heckeT (-(m * s)) ∈ heckeGroup s := by
    rw [show -((m : ℝ) * s) = ((-m : ℤ) : ℝ) * s by push_cast; ring]
    exact gn_T_zmul_mem s (-m)
  exact mul_mem (mul_mem (gn_S_mem s) hT)
    (mul_mem (mul_mem (gn_S_mem s) (gn_S_mem s)) (gn_S_mem s))

/-! ## λ values (restated from `RootAtlas/EvenStages/Solution.lean` l. 99–110) -/

theorem gn_lam3 : heckeLambda 3 = 1 := by
  rw [heckeLambda]; push_cast; rw [Real.cos_pi_div_three]; ring

theorem gn_lam4 : heckeLambda 4 = Real.sqrt ((2 : ℕ) : ℝ) := by
  rw [heckeLambda]; push_cast; rw [Real.cos_pi_div_four]; ring

theorem gn_lam5 : heckeLambda 5 = (1 + Real.sqrt 5) / 2 := by
  rw [heckeLambda]; push_cast; rw [Real.cos_pi_div_five]; ring

theorem gn_lam6 : heckeLambda 6 = Real.sqrt ((3 : ℕ) : ℝ) := by
  rw [heckeLambda]; push_cast; rw [Real.cos_pi_div_six]; ring

/-- Every Hecke parameter of the page lies in [1, 2]. -/
theorem gn_lam_range {lam : ℝ} (h : IsHeckeParam lam) : 1 ≤ lam ∧ lam ≤ 2 := by
  rcases h with ⟨q, hq, rfl⟩ | rfl
  · have hq' : (3 : ℝ) ≤ q := by exact_mod_cast hq
    have hpi := Real.pi_pos
    have h1 : Real.pi / q ≤ Real.pi / 3 := div_le_div_of_nonneg_left hpi.le (by norm_num) hq'
    have h0 : 0 ≤ Real.pi / q := by positivity
    have hc : Real.cos (Real.pi / 3) ≤ Real.cos (Real.pi / q) :=
      Real.cos_le_cos_of_nonneg_of_le_pi h0 (by linarith) h1
    rw [Real.cos_pi_div_three] at hc
    have := Real.cos_le_one (Real.pi / q)
    unfold heckeLambda
    constructor <;> linarith
  · norm_num

/-! ## D2 — conjugation by D = diag(x, x⁻¹) -/

theorem gn_conj_coe (x : ℝ) (hx : x ≠ 0) (g : SL(2, ℝ)) :
    ((MulAut.conj (diagSL x hx) g : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) =
      !![(g : Matrix (Fin 2) (Fin 2) ℝ) 0 0, x ^ 2 * (g : Matrix (Fin 2) (Fin 2) ℝ) 0 1;
        (g : Matrix (Fin 2) (Fin 2) ℝ) 1 0 / x ^ 2, (g : Matrix (Fin 2) (Fin 2) ℝ) 1 1] := by
  rw [MulAut.conj_apply, Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mul,
    Matrix.SpecialLinearGroup.coe_inv]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [diagSL, Matrix.adjugate_fin_two, Matrix.mul_apply, Matrix.vecMul, dotProduct,
      Fin.sum_univ_two] <;>
    field_simp

/-! ## D4 — integrality of G(n) for an integer n -/

theorem gn_int_mem (n : ℤ) {g : SL(2, ℝ)} (hg : g ∈ heckeGroup (n : ℝ)) :
    ∃ A : Matrix (Fin 2) (Fin 2) ℤ,
      (g : Matrix (Fin 2) (Fin 2) ℝ) = (Int.castRingHom ℝ).mapMatrix A := by
  induction hg using Subgroup.closure_induction with
  | mem x hx =>
    rcases hx with rfl | rfl
    · exact ⟨!![0, -1; 1, 0], by
        rw [gn_S_coe]; ext i j; fin_cases i <;> fin_cases j <;> simp⟩
    · exact ⟨!![1, n; 0, 1], by
        rw [gn_T_coe]; ext i j; fin_cases i <;> fin_cases j <;> simp⟩
  | one => exact ⟨1, by rw [Matrix.SpecialLinearGroup.coe_one, map_one]⟩
  | mul x y _ _ hx hy =>
    obtain ⟨A, hA⟩ := hx
    obtain ⟨B, hB⟩ := hy
    exact ⟨A * B, by rw [Matrix.SpecialLinearGroup.coe_mul, hA, hB, map_mul]⟩
  | inv x _ hx =>
    obtain ⟨A, hA⟩ := hx
    exact ⟨A.adjugate, by rw [Matrix.SpecialLinearGroup.coe_inv, hA, RingHom.map_adjugate]⟩

theorem gn_int_trace (n : ℤ) {g : SL(2, ℝ)} (hg : g ∈ heckeGroup (n : ℝ)) :
    ∃ m : ℤ, (g : Matrix (Fin 2) (Fin 2) ℝ).trace = m := by
  obtain ⟨A, hA⟩ := gn_int_mem n hg
  exact ⟨A.trace, by rw [hA]; simp [Matrix.trace_fin_two]⟩

/-! ## The first rung T·w_p -/

/-- The first rung T·w_p as an element of SL(2, ℝ). -/
noncomputable def gnF (p : ℕ) (hp : 0 < p) : SL(2, ℝ) :=
  Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ) ModularGroup.T * gnW p hp

theorem gn_castT_mem (p : ℕ) :
    Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ) ModularGroup.T ∈ gamma0R p :=
  gn_mem_gamma0R.2 ⟨ModularGroup.T, gn_gamma0_of_dvd (by simp [ModularGroup.coe_T]), rfl⟩

theorem gn_castT_coe :
    ((Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ) ModularGroup.T : SL(2, ℝ)) :
      Matrix (Fin 2) (Fin 2) ℝ) = !![1, 1; 0, 1] := by
  rw [gn_coe_map, ModularGroup.coe_T]
  ext i j; fin_cases i <;> fin_cases j <;> simp

theorem gn_F_mem (p : ℕ) (hp : 0 < p) : gnF p hp ∈ gamma0Plus p :=
  mul_mem (gn_gamma0R_le (gn_castT_mem p)) (gn_W_mem hp)

theorem gn_F_coe (p : ℕ) (hp : 0 < p) :
    ((gnF p hp : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) = floorN p 1 := by
  rw [gnF, Matrix.SpecialLinearGroup.coe_mul, gn_castT_coe, gn_W_coe]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [wMat, floorN, Matrix.mul_apply, Fin.sum_univ_two]

theorem gn_F_trace (p : ℕ) (hp : 0 < p) :
    ((gnF p hp : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ).trace = Real.sqrt p := by
  have hs := gn_sqrt_pos hp
  have hsq := gn_sq_sqrt p
  rw [gn_F_coe, Matrix.trace_fin_two]
  simp [floorN]
  field_simp
  linarith

/-! ## D5 — the generation lemma, Euclid form, at p = 2, 3

The conjugate D_p Γ0(p) D_p⁻¹ consists of the matrices [[a, √p b], [√p c, d]] with
a d − p b c = 1. Each lies in G(√p): left multiplication by T_{√p}^k sends a ↦ a + k p c, by the
lower translation [[1, 0], [m √p, 1]] sends c ↦ c + m a; choosing k, m by the nearest-integer
division, 4|c'| ≤ 2|a'| ≤ p|c| < 4|c| for p ≤ 3, and at c = 0 the matrix is ±T_{√p}^b. -/

theorem gn_ne_zero_of_det {p : ℕ} (hp : 2 ≤ p) {a b c d : ℤ} (h : a * d - p * b * c = 1) :
    a ≠ 0 := by
  rintro rfl
  have hd : (p : ℤ) ∣ 1 := ⟨-(b * c), by linear_combination -h⟩
  have := Int.eq_one_of_dvd_one (by positivity) hd
  omega

theorem gn_round (a n : ℤ) (hn : n ≠ 0) : ∃ k : ℤ, 2 * |a + k * n| ≤ |n| := by
  have h1 := Int.mul_ediv_add_emod a n
  have h2 := Int.emod_nonneg a hn
  have h3 : a % n < |n| := by
    have := Int.emod_lt a hn
    rwa [Int.natCast_natAbs] at this
  by_cases h : 2 * (a % n) ≤ |n|
  · refine ⟨-(a / n), ?_⟩
    rw [show a + -(a / n) * n = a % n by linear_combination -h1, abs_of_nonneg h2]
    exact h
  · rw [not_le] at h
    rcases lt_or_gt_of_ne hn with hneg | hpos
    · refine ⟨-(a / n) + 1, ?_⟩
      have hn' : |n| = -n := abs_of_neg hneg
      rw [hn'] at h h3
      rw [show a + (-(a / n) + 1) * n = a % n + n by linear_combination -h1, hn',
        abs_of_neg (by linarith)]
      linarith
    · refine ⟨-(a / n) - 1, ?_⟩
      have hn' : |n| = n := abs_of_pos hpos
      rw [hn'] at h h3
      rw [show a + (-(a / n) - 1) * n = a % n - n by linear_combination -h1, hn',
        abs_of_neg (by linarith)]
      linarith

theorem gn_euclid (p : ℕ) (hp2 : 2 ≤ p) (hp3 : p ≤ 3) (n : ℕ) :
    ∀ (a b c d : ℤ), c.natAbs = n → a * d - p * b * c = 1 → ∀ g : SL(2, ℝ),
      (g : Matrix (Fin 2) (Fin 2) ℝ) =
          !![(a : ℝ), Real.sqrt p * b; Real.sqrt p * c, (d : ℝ)] →
        g ∈ heckeGroup (Real.sqrt p) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro a b c d hn hdet g hg
  have hss : Real.sqrt p * Real.sqrt p = p := Real.mul_self_sqrt (Nat.cast_nonneg p)
  by_cases hc : c = 0
  · subst hc
    have had : a * d = 1 := by linear_combination hdet
    rcases Int.eq_one_or_neg_one_of_mul_eq_one' had with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · have : g = heckeT (b * Real.sqrt p) := by
        apply Subtype.ext
        rw [hg, gn_T_coe]
        ext i j; fin_cases i <;> fin_cases j <;> simp [mul_comm]
      rw [this]; exact gn_T_zmul_mem _ b
    · have : g = heckeS * heckeS * heckeT ((-b : ℤ) * Real.sqrt p) := by
        apply Subtype.ext
        rw [hg, Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mul, gn_S_coe,
          gn_T_coe]
        ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two, mul_comm]
      rw [this]
      exact mul_mem (mul_mem (gn_S_mem _) (gn_S_mem _)) (gn_T_zmul_mem _ _)
  · have hpc : (p : ℤ) * c ≠ 0 := mul_ne_zero (by exact_mod_cast (show p ≠ 0 by omega)) hc
    obtain ⟨k, hk⟩ := gn_round a (p * c) hpc
    obtain ⟨a1, ha1⟩ : ∃ a1 : ℤ, a1 = a + k * (p * c) := ⟨_, rfl⟩
    obtain ⟨b1, hb1⟩ : ∃ b1 : ℤ, b1 = b + k * d := ⟨_, rfl⟩
    have hdet1 : a1 * d - p * b1 * c = 1 := by rw [ha1, hb1]; linear_combination hdet
    have ha10 : a1 ≠ 0 := gn_ne_zero_of_det hp2 hdet1
    obtain ⟨m, hm⟩ := gn_round c a1 ha10
    obtain ⟨c2, hc2⟩ : ∃ c2 : ℤ, c2 = c + m * a1 := ⟨_, rfl⟩
    obtain ⟨d2, hd2⟩ : ∃ d2 : ℤ, d2 = d + p * m * b1 := ⟨_, rfl⟩
    have hdet2 : a1 * d2 - p * b1 * c2 = 1 := by rw [hc2, hd2]; linear_combination hdet1
    have hlt : c2.natAbs < n := by
      have e1 : |(p : ℤ) * c| = p * |c| := by
        rw [abs_mul, abs_of_nonneg (by positivity : (0 : ℤ) ≤ p)]
      have hp3' : (p : ℤ) ≤ 3 := by exact_mod_cast hp3
      have e2 : (p : ℤ) * |c| ≤ 3 * |c| := mul_le_mul_of_nonneg_right hp3' (abs_nonneg c)
      have e3 : 0 < |c| := abs_pos.2 hc
      rw [← ha1, e1] at hk
      rw [← hc2] at hm
      have : |c2| < |c| := by linarith
      have h1 := Int.natCast_natAbs c2
      have h2 := Int.natCast_natAbs c
      omega
    have hg1 : ((heckeT (k * Real.sqrt p) * g : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) =
        !![(a1 : ℝ), Real.sqrt p * b1; Real.sqrt p * c, (d : ℝ)] := by
      rw [Matrix.SpecialLinearGroup.coe_mul, gn_T_coe, hg, ha1, hb1]
      ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;>
        first | linear_combination | linear_combination ((k : ℝ) * c) * hss
    have hg2 : ((gnL (m * Real.sqrt p) * (heckeT (k * Real.sqrt p) * g) : SL(2, ℝ)) :
          Matrix (Fin 2) (Fin 2) ℝ) =
        !![(a1 : ℝ), Real.sqrt p * b1; Real.sqrt p * c2, (d2 : ℝ)] := by
      rw [Matrix.SpecialLinearGroup.coe_mul, hg1, gn_L_coe, hc2, hd2]
      ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;>
        first | linear_combination | linear_combination ((m : ℝ) * b1) * hss
    have hmem := ih c2.natAbs hlt a1 b1 c2 d2 rfl hdet2 _ hg2
    have e : g = (heckeT (k * Real.sqrt p))⁻¹ * ((gnL (m * Real.sqrt p))⁻¹ *
        (gnL (m * Real.sqrt p) * (heckeT (k * Real.sqrt p) * g))) := by group
    rw [e]
    exact mul_mem (inv_mem (gn_T_zmul_mem _ k)) (mul_mem (inv_mem (gn_L_mem _ m)) hmem)

/-! ## The identification of (4.8) at p = 2, 3 -/

theorem gn_conj_gamma0_mem (p : ℕ) (hp2 : 2 ≤ p) (hp3 : p ≤ 3) (x : ℝ) (hx : x ≠ 0)
    (hx2 : x ^ 2 = Real.sqrt p) {h : SL(2, ℝ)} (hh : h ∈ gamma0R p) :
    MulAut.conj (diagSL x hx) h ∈ heckeGroup (Real.sqrt p) := by
  obtain ⟨γ, hγ, e⟩ := gn_mem_gamma0R.1 hh
  obtain ⟨c, hc⟩ := gn_gamma0_dvd hγ
  have hdet : (γ : Matrix (Fin 2) (Fin 2) ℤ) 0 0 * (γ : Matrix (Fin 2) (Fin 2) ℤ) 1 1 -
      p * (γ : Matrix (Fin 2) (Fin 2) ℤ) 0 1 * c = 1 := by
    have := γ.2
    rw [Matrix.det_fin_two, hc] at this
    linear_combination this
  have hs := gn_sqrt_pos (show 0 < p by omega)
  have hss : Real.sqrt p * Real.sqrt p = p := Real.mul_self_sqrt (Nat.cast_nonneg p)
  refine gn_euclid p hp2 hp3 _ _ _ c _ rfl hdet _ ?_
  rw [gn_conj_coe, hx2, e]
  ext i j; fin_cases i <;> fin_cases j <;> simp [hc]
  field_simp
  simp only [gn_sq_sqrt]; ring1

theorem gn_conj_W (p : ℕ) (hp : 0 < p) (x : ℝ) (hx : x ≠ 0) (hx2 : x ^ 2 = Real.sqrt p)
    (g : SL(2, ℝ)) (hg : (g : Matrix (Fin 2) (Fin 2) ℝ) = wMat p) :
    MulAut.conj (diagSL x hx) g = heckeS := by
  have hs := gn_sqrt_pos hp
  have hss : Real.sqrt p * Real.sqrt p = p := Real.mul_self_sqrt (Nat.cast_nonneg p)
  apply Subtype.ext
  rw [gn_conj_coe, hx2, gn_S_coe, hg]
  ext i j; fin_cases i <;> fin_cases j <;> simp [wMat] <;> field_simp
  rw [gn_sq_sqrt]

theorem gn_conj_T (p : ℕ) (x : ℝ) (hx : x ≠ 0) (hx2 : x ^ 2 = Real.sqrt p) :
    MulAut.conj (diagSL x hx) (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ) ModularGroup.T) =
      heckeT (Real.sqrt p) := by
  apply Subtype.ext
  rw [gn_conj_coe, hx2, gn_castT_coe, gn_T_coe]
  ext i j; fin_cases i <;> fin_cases j <;> simp

theorem gn_level (p : ℕ) (hp2 : 2 ≤ p) (hp3 : p ≤ 3) (x : ℝ) (hx : x ≠ 0)
    (hx2 : x ^ 2 = Real.sqrt p) (lam : ℝ) (hlam : lam = Real.sqrt p) :
    (gamma0Plus p).map (MulAut.conj (diagSL x hx)).toMonoidHom = heckeGroup lam := by
  subst hlam
  have hp : 0 < p := by omega
  apply le_antisymm
  · rw [Subgroup.map_le_iff_le_comap, gamma0Plus, Subgroup.closure_le]
    rintro g (hg | hg)
    · simp only [SetLike.mem_coe, Subgroup.mem_comap, MulEquiv.coe_toMonoidHom]
      exact gn_conj_gamma0_mem p hp2 hp3 x hx hx2 hg
    · simp only [SetLike.mem_coe, Subgroup.mem_comap, MulEquiv.coe_toMonoidHom]
      rw [gn_conj_W p hp x hx hx2 g hg]
      exact gn_S_mem _
  · rw [heckeGroup, Subgroup.closure_le]
    rintro y (rfl | rfl)
    · exact Subgroup.mem_map.2 ⟨gnW p hp, gn_W_mem hp, gn_conj_W p hp x hx hx2 _ (gn_W_coe hp)⟩
    · exact Subgroup.mem_map.2 ⟨_, gn_gamma0R_le (gn_castT_mem p), gn_conj_T p x hx hx2⟩

theorem gn_x2 (r : ℝ) : Real.sqrt (Real.sqrt r) ^ 2 = Real.sqrt r :=
  Real.sq_sqrt (Real.sqrt_nonneg _)

/-! ## Level one: Γ0(1) = SL(2, ℤ) = ⟨S, T⟩ -/

theorem gn_gamma0_one : CongruenceSubgroup.Gamma0 1 = ⊤ :=
  eq_top_iff.2 fun _ _ => CongruenceSubgroup.Gamma0_mem.2 (Subsingleton.elim _ _)

theorem gn_castS :
    Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ) ModularGroup.S = heckeS := by
  apply Subtype.ext
  rw [gn_coe_map, ModularGroup.coe_S, gn_S_coe]
  ext i j; fin_cases i <;> fin_cases j <;> simp

theorem gn_castT :
    Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ) ModularGroup.T = heckeT 1 :=
  Subtype.ext (by rw [gn_castT_coe, gn_T_coe])

theorem gn_gamma0R_one : gamma0R 1 = heckeGroup 1 := by
  rw [gamma0R, gn_gamma0_one, ← SpecialLinearGroup.SL2Z_generators, MonoidHom.map_closure,
    Set.image_pair, gn_castS, gn_castT, heckeGroup]

/-! ## Order five in PSL(2, ℝ) -/

theorem gn_pow_step (M : Matrix (Fin 2) (Fin 2) ℝ) (h : M.det = 1) (n : ℕ) (α β : ℝ)
    (hn : M ^ n = α • M - β • 1) : M ^ (n + 1) = (α * M.trace - β) • M - α • 1 := by
  rw [pow_succ, hn, sub_mul, smul_mul_assoc, smul_mul_assoc, one_mul, ← sq, gn_sq M h]
  module

theorem gn_pow5 (M : Matrix (Fin 2) (Fin 2) ℝ) (h : M.det = 1) :
    M ^ 5 = (M.trace ^ 4 - 3 * M.trace ^ 2 + 1) • M - (M.trace ^ 3 - 2 * M.trace) • 1 := by
  have h1 : M ^ 1 = (1 : ℝ) • M - (0 : ℝ) • 1 := by simp
  have h2 := gn_pow_step M h 1 _ _ h1
  have h3 := gn_pow_step M h 2 _ _ h2
  have h4 := gn_pow_step M h 3 _ _ h3
  have h5 := gn_pow_step M h 4 _ _ h4
  rw [h5]
  module

/-! ## RA-039b (spec `specs/RA-039b.md`) — Theorem 4.5, (4.8) -/

/-- RA-039b — (4.8) at p = 1: Γ0(1)⁺ = G(3), literal equality of subgroups of SL(2, ℝ)
(w₁ = S by (1.2)/(3.1); G(3) = PSL(2, ℤ), l. 33–34).
Locus: §4.2, Theorem 4.5, (4.8), `B1-PUB.md` l. 1236–1238 (proof l. 1248–1253);
pdf `e08954fc`. -/
theorem ra_039b_level_one : gamma0Plus 1 = heckeGroup (heckeLambda 3) := by
  rw [gn_lam3, ← gn_gamma0R_one]
  apply le_antisymm
  · rw [gamma0Plus, Subgroup.closure_le]
    rintro g (hg | hg)
    · exact hg
    · have hS : g = heckeS := by
        apply Subtype.ext
        rw [show (g : Matrix (Fin 2) (Fin 2) ℝ) = wMat 1 from hg, gn_S_coe]
        ext i j; fin_cases i <;> fin_cases j <;> simp [wMat]
      rw [SetLike.mem_coe, hS, gn_gamma0R_one]
      exact gn_S_mem 1
  · exact gn_gamma0R_le

/-- RA-039b — (4.8) at p = 2: the conjugate of Γ0(2)⁺ by D₂ = diag(2^{1/4}, 2^{−1/4}) is
G(4) = ⟨S, T_{λ₄}⟩ (the identification up to conjugacy, l. 1233–1234, l. 1935).
Locus: §4.2, Theorem 4.5, (4.8), `B1-PUB.md` l. 1236–1238 (proof l. 1248–1253);
pdf `e08954fc`. -/
theorem ra_039b_level_two :
    (gamma0Plus 2).map
        (MulAut.conj (diagSL (Real.sqrt (Real.sqrt 2)) (by positivity))).toMonoidHom =
      heckeGroup (heckeLambda 4) :=
  gn_level 2 (by norm_num) (by norm_num) _ _ (by rw [gn_x2]; norm_num) _ gn_lam4

/-- RA-039b — (4.8) at p = 3: the conjugate of Γ0(3)⁺ by D₃ = diag(3^{1/4}, 3^{−1/4}) is
G(6) = ⟨S, T_{λ₆}⟩ (the identification up to conjugacy, l. 1233–1234, l. 1935).
Locus: §4.2, Theorem 4.5, (4.8), `B1-PUB.md` l. 1236–1238 (proof l. 1248–1253);
pdf `e08954fc`. -/
theorem ra_039b_level_three :
    (gamma0Plus 3).map
        (MulAut.conj (diagSL (Real.sqrt (Real.sqrt 3)) (by positivity))).toMonoidHom =
      heckeGroup (heckeLambda 6) :=
  gn_level 3 (by norm_num) (by norm_num) _ _ (by rw [gn_x2]; norm_num) _ gn_lam6

/-! ## RA-015b (spec `specs/RA-015b.md`) — Proposition 2.8, first clause -/

/-- RA-015b — Proposition 2.8's first clause "G(4) = Γ0(2)⁺": G(4) = ⟨S, T_{λ₄}⟩ is the
conjugate of Γ0(2)⁺ by D₂ = diag(2^{1/4}, 2^{−1/4}) (the identification up to conjugacy).
Locus: §2.4, Proposition 2.8, `B1-PUB.md` l. 593–594 (the clause at l. 594);
pdf `e08954fc`. -/
theorem ra_015b_g4_eq :
    heckeGroup (heckeLambda 4) =
      (gamma0Plus 2).map
        (MulAut.conj (diagSL (Real.sqrt (Real.sqrt 2)) (by positivity))).toMonoidHom :=
  ra_039b_level_two.symm

/-! ## RA-039a (spec `specs/RA-039a.md`) — Theorem 4.5, the non-Hecke clauses -/

/-- RA-039a — for squarefree p ≥ 5 no conjugate of Γ0(p)⁺ by an element of SL(2, ℝ) is a
Hecke group G(λ), λ = λ_q (q ≥ 3) or λ = 2 (q = ∞): "the first floor with √p > 2 is not",
the "only if" of "precisely when p < 4", and "Γ0(6)⁺ … is not a Hecke group".
Locus: §4.2, Theorem 4.5, `B1-PUB.md` l. 1236–1246 (the clauses at l. 1239, l. 1244 and
l. 1245–1246); pdf `e08954fc`. -/
theorem ra_039a_not_hecke (p : ℕ) (hp : 5 ≤ p) (hsq : Squarefree p) (lam : ℝ)
    (hlam : IsHeckeParam lam) (g : SL(2, ℝ)) :
    (gamma0Plus p).map (MulAut.conj g).toMonoidHom ≠ heckeGroup lam := by
  intro hEq
  have hp0 : 0 < p := by omega
  obtain ⟨hl1, hl2⟩ := gn_lam_range hlam
  have hsp : 2 < Real.sqrt p := by
    rw [show (2 : ℝ) = Real.sqrt 4 by
      rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_lt_sqrt (by norm_num) (by exact_mod_cast (show 4 < p by omega))
  have hR : heckeR lam ∈ (gamma0Plus p).map (MulAut.conj g).toMonoidHom := by
    rw [hEq]; exact gn_R_mem lam
  obtain ⟨h, hh, e⟩ := Subgroup.mem_map.1 hR
  have htr : (h : Matrix (Fin 2) (Fin 2) ℝ).trace = lam := by
    have hRt : ((heckeR lam : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ).trace = lam := by
      rw [gn_R_coe, Matrix.trace_fin_two]; simp
    rw [← hRt, ← e]
    simp only [MulEquiv.coe_toMonoidHom]
    exact (gn_trace_conj g h).symm
  rcases gn_trace_mem hp0 hh with ⟨k, hk⟩ | ⟨k, hk⟩
  · rw [htr] at hk
    subst hk
    have hF : MulAut.conj g (gnF p hp0) ∈ heckeGroup ((k : ℤ) : ℝ) := by
      rw [← hEq]; exact Subgroup.mem_map_of_mem _ (gn_F_mem p hp0)
    obtain ⟨m, hm⟩ := gn_int_trace k hF
    rw [gn_trace_conj, gn_F_trace] at hm
    have hpm : (p : ℤ) = m ^ 2 := by
      have : (p : ℝ) = (m : ℝ) ^ 2 := by rw [← hm, gn_sq_sqrt]
      exact_mod_cast this
    have hpn : p = m.natAbs * m.natAbs := by
      have : (p : ℤ) = ((m.natAbs * m.natAbs : ℕ) : ℤ) := by
        rw [Nat.cast_mul, Int.natCast_natAbs, ← sq, sq_abs]; exact hpm
      exact_mod_cast this
    have hu := hsq m.natAbs ⟨1, by rw [mul_one]; exact hpn⟩
    rw [Nat.isUnit_iff] at hu
    rw [hu] at hpn
    omega
  · rw [htr] at hk
    rcases le_or_gt k 0 with hk0 | hk0
    · have : (k : ℝ) ≤ 0 := by exact_mod_cast hk0
      nlinarith [Real.sqrt_nonneg (p : ℝ)]
    · have : (1 : ℝ) ≤ k := by exact_mod_cast hk0
      nlinarith

/-! ## RA-039e1 (spec `specs/RA-039e1.md`) — Theorem 4.5, the torsion clause's orders -/

/-- RA-039e1 — the element-order part of "in torsion ({2,2,2} against {2,5})": some element
of G(5) has order 5 in PSL(2, ℝ), and no element of Γ0(5)⁺ does.
Locus: §4.2, Theorem 4.5, `B1-PUB.md` l. 1239–1240 (theorem l. 1236–1246); pdf `e08954fc`. -/
theorem ra_039e1_order_five :
    (∃ g ∈ heckeGroup (heckeLambda 5), orderOf (QuotientGroup.mk g : PSL(2, ℝ)) = 5) ∧
      ∀ g ∈ gamma0Plus 5, orderOf (QuotientGroup.mk g : PSL(2, ℝ)) ≠ 5 := by
  constructor
  · refine ⟨heckeR (heckeLambda 5), gn_R_mem _, ?_⟩
    set t := heckeLambda 5 with ht
    have ht' : t = (1 + Real.sqrt 5) / 2 := gn_lam5
    have h5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
    have hq : t ^ 2 = t + 1 := by rw [ht']; linear_combination (1 / 4 : ℝ) * h5
    have htr : ((heckeR t : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ).trace = t := by
      rw [gn_R_coe, Matrix.trace_fin_two]; simp
    have hM5 : ((heckeR t : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) ^ 5 = -1 := by
      rw [gn_pow5 _ (heckeR t).2, htr,
        show t ^ 4 - 3 * t ^ 2 + 1 = 0 by linear_combination (t ^ 2 + t - 1) * hq,
        show t ^ 3 - 2 * t = 1 by linear_combination (t + 1) * hq]
      simp
    have : Fact (Nat.Prime 5) := ⟨by norm_num⟩
    apply orderOf_eq_prime
    · exact gn_pow_eq_one _ 5 (Or.inr hM5)
    · apply gn_ne_one_of_trace <;> rw [htr] <;> intro h <;> rw [h] at hq <;> norm_num at hq
  · intro g hg h5
    have hp : 0 < 5 := by norm_num
    have hx5 : (QuotientGroup.mk g : PSL(2, ℝ)) ^ 5 = 1 := by
      rw [← h5]; exact pow_orderOf_eq_one _
    have hx1 : (QuotientGroup.mk g : PSL(2, ℝ)) ≠ 1 := by
      intro e; rw [e, orderOf_one] at h5; norm_num at h5
    have hpm : (g : Matrix (Fin 2) (Fin 2) ℝ) ^ 5 = 1 ∨
        (g : Matrix (Fin 2) (Fin 2) ℝ) ^ 5 = -1 := by
      rw [gn_mk_pow, gn_mk_eq_one_iff, Matrix.SpecialLinearGroup.coe_pow] at hx5
      exact hx5
    have hα : (g : Matrix (Fin 2) (Fin 2) ℝ).trace ^ 4 -
        3 * (g : Matrix (Fin 2) (Fin 2) ℝ).trace ^ 2 + 1 = 0 := by
      by_contra hne
      apply hx1
      rw [gn_mk_eq_one_iff]
      have h5' := gn_pow5 (g : Matrix (Fin 2) (Fin 2) ℝ) g.2
      rcases hpm with e | e
      · refine gn_scalar_of g _ ((g : Matrix (Fin 2) (Fin 2) ℝ).trace ^ 3 -
          2 * (g : Matrix (Fin 2) (Fin 2) ℝ).trace + 1) hne ?_
        have := h5'.symm.trans e
        rw [sub_eq_iff_eq_add] at this
        rw [this]; module
      · refine gn_scalar_of g _ ((g : Matrix (Fin 2) (Fin 2) ℝ).trace ^ 3 -
          2 * (g : Matrix (Fin 2) (Fin 2) ℝ).trace - 1) hne ?_
        have := h5'.symm.trans e
        rw [sub_eq_iff_eq_add] at this
        rw [this]; module
    rcases gn_trace_mem hp hg with ⟨k, hk⟩ | ⟨k, hk⟩
    · rw [hk] at hα
      have hz : k ^ 4 - 3 * k ^ 2 + 1 = 0 := by exact_mod_cast hα
      have hz2 : k ^ 2 * (3 - k ^ 2) = 1 := by linear_combination -hz
      rcases Int.eq_one_or_neg_one_of_mul_eq_one' hz2 with ⟨h1, -⟩ | ⟨h1, -⟩
      · have h4 : k ^ 4 = (k ^ 2) ^ 2 := by ring
        rw [h4, h1] at hz
        norm_num at hz
      · nlinarith [sq_nonneg k]
    · rw [hk] at hα
      have h5r : Real.sqrt ((5 : ℕ) : ℝ) ^ 2 = 5 := by rw [Real.sq_sqrt (by positivity)]; norm_num
      have hz : ((25 * k ^ 4 - 15 * k ^ 2 + 1 : ℤ) : ℝ) = 0 := by
        push_cast
        linear_combination hα +
          (-(k : ℝ) ^ 4 * (Real.sqrt ((5 : ℕ) : ℝ) ^ 2 + 5) + 3 * (k : ℝ) ^ 2) * h5r
      have hz' : 25 * k ^ 4 - 15 * k ^ 2 + 1 = 0 := by exact_mod_cast hz
      omega

/-! ## RA-042b (spec `specs/RA-042b.md`) — Corollary 4.10, the first rung -/

theorem gn_conj_F (p : ℕ) (hp : 0 < p) (x : ℝ) (hx : x ≠ 0) (hx2 : x ^ 2 = Real.sqrt p) :
    MulAut.conj (diagSL x hx) (gnF p hp) = heckeR (Real.sqrt p) := by
  have hs := gn_sqrt_pos hp
  have hss : Real.sqrt p * Real.sqrt p = p := Real.mul_self_sqrt (Nat.cast_nonneg p)
  apply Subtype.ext
  rw [gn_conj_coe, hx2, gn_F_coe, gn_R_coe]
  ext i j; fin_cases i <;> fin_cases j <;> simp [floorN] <;> field_simp <;>
    first | ring1 | rw [gn_sq_sqrt]

/-- RA-042b — "the first rung of the floor being the elliptic generator of the Hecke group":
the first rung T·w_p ((3.5), n = 1) lies in Γ0(p)⁺ and goes to R = T_{λ_q}S under the
identification of (4.8) — literally at p = 1 (q = 3), by D_p at p = 2 (q = 4) and p = 3 (q = 6).
Locus: §4.4, Corollary 4.10, (4.14), `B1-PUB.md` l. 1346–1352 (the clause at l. 1349; proof
l. 1354–1355); pdf `e08954fc`. -/
theorem ra_042b_first_rung :
    (∃ g ∈ gamma0Plus 1, (g : Matrix (Fin 2) (Fin 2) ℝ) = floorN 1 1 ∧
        g = heckeR (heckeLambda 3)) ∧
      (∃ g ∈ gamma0Plus 2, (g : Matrix (Fin 2) (Fin 2) ℝ) = floorN 2 1 ∧
        MulAut.conj (diagSL (Real.sqrt (Real.sqrt 2)) (by positivity)) g =
          heckeR (heckeLambda 4)) ∧
      ∃ g ∈ gamma0Plus 3, (g : Matrix (Fin 2) (Fin 2) ℝ) = floorN 3 1 ∧
        MulAut.conj (diagSL (Real.sqrt (Real.sqrt 3)) (by positivity)) g =
          heckeR (heckeLambda 6) := by
  refine ⟨⟨heckeR (heckeLambda 3), ?_, ?_, rfl⟩,
    ⟨gnF 2 (by norm_num), gn_F_mem _ _, gn_F_coe _ _, ?_⟩,
    gnF 3 (by norm_num), gn_F_mem _ _, gn_F_coe _ _, ?_⟩
  · rw [ra_039b_level_one]; exact gn_R_mem _
  · rw [gn_R_coe, gn_lam3]
    ext i j; fin_cases i <;> fin_cases j <;> simp [floorN]
  · rw [gn_lam4]; exact gn_conj_F 2 _ _ _ (by rw [gn_x2]; norm_num)
  · rw [gn_lam6]; exact gn_conj_F 3 _ _ _ (by rw [gn_x2]; norm_num)

end RootAtlas.Generation
