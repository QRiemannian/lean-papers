import Mathlib

/-!
# Unit RA-Realization (`RootAtlas/Realization`) — proofs

The proofs of the twenty theorems of `RootAtlas/Realization/Challenge.lean` (legs L:RA-087a,
L:RA-090, L:RA-091a, L:RA-091b, L:RA-092, L:RA-093 of *The Root Atlas of the Modular
Neighborhood*, served pdf sha256 prefix `e08954fc`). This module imports `Mathlib` only and does
not import the Challenge: it restates the Challenge's five definitions byte-identically and proves
each theorem under the identical name and statement text. Helper lemmas carry the prefix `rlz`.
-/

namespace RootAtlas.Realization

/-! ## Helper lemmas (Solution-only) -/

/-- Chebyshev-type coefficients: `rlzCheb s 0 = 0`, `rlzCheb s 1 = 1`,
`rlzCheb s (n + 2) = s * rlzCheb s (n + 1) - rlzCheb s n`. -/
noncomputable def rlzCheb (s : ℝ) : ℕ → ℝ
  | 0 => 0
  | 1 => 1
  | (n + 2) => s * rlzCheb s (n + 1) - rlzCheb s n

lemma rlzCheb_sin (θ : ℝ) (n : ℕ) :
    rlzCheb (2 * Real.cos θ) n * Real.sin θ = Real.sin (n * θ) ∧
      rlzCheb (2 * Real.cos θ) (n + 1) * Real.sin θ = Real.sin ((n + 1 : ℕ) * θ) := by
  induction n with
  | zero => simp [rlzCheb]
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    have h1 := ih.1
    have h2 := ih.2
    show (2 * Real.cos θ * rlzCheb (2 * Real.cos θ) (n + 1) - rlzCheb (2 * Real.cos θ) n) *
      Real.sin θ = _
    have e : (2 * Real.cos θ * rlzCheb (2 * Real.cos θ) (n + 1) - rlzCheb (2 * Real.cos θ) n) *
        Real.sin θ = 2 * Real.cos θ * (rlzCheb (2 * Real.cos θ) (n + 1) * Real.sin θ) -
          rlzCheb (2 * Real.cos θ) n * Real.sin θ := by ring
    rw [e, h1, h2]
    push_cast
    have a1 : ((n : ℝ) + 1 + 1) * θ = ((n : ℝ) + 1) * θ + θ := by ring
    have a2 : (n : ℝ) * θ = ((n : ℝ) + 1) * θ - θ := by ring
    rw [a1, a2, Real.sin_add, Real.sin_sub]
    ring

/-- Cayley–Hamilton for a 2 × 2 matrix of determinant 1. -/
lemma rlz_sq (M : Matrix (Fin 2) (Fin 2) ℝ) (h : M.det = 1) :
    M * M = M.trace • M - 1 := by
  rw [Matrix.det_fin_two] at h
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.trace_fin_two] <;>
    first | linear_combination -h | linear_combination h | ring1

lemma rlz_pow (M : Matrix (Fin 2) (Fin 2) ℝ) (h : M.det = 1) (n : ℕ) :
    M ^ (n + 1) = rlzCheb M.trace (n + 1) • M - rlzCheb M.trace n • 1 := by
  induction n with
  | zero => simp [rlzCheb]
  | succ n ih =>
    rw [pow_succ, ih, sub_mul, smul_mul_assoc, smul_mul_assoc, rlz_sq M h, one_mul]
    show _ = (M.trace * rlzCheb M.trace (n + 1) - rlzCheb M.trace n) • M -
      rlzCheb M.trace (n + 1) • 1
    module

lemma rlz_trace_pow (M : Matrix (Fin 2) (Fin 2) ℝ) (h : M.det = 1) (θ : ℝ)
    (hθ : M.trace = 2 * Real.cos θ) (n : ℕ) :
    (M ^ n).trace = 2 * Real.cos (n * θ) ∧
      (M ^ (n + 1)).trace = 2 * Real.cos ((n + 1 : ℕ) * θ) := by
  induction n with
  | zero => norm_num [hθ, Matrix.trace_one]
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    have e : M ^ (n + 1 + 1) = M.trace • M ^ (n + 1) - M ^ n := by
      rw [pow_succ, pow_succ, mul_assoc, rlz_sq M h, Matrix.mul_sub, Matrix.mul_smul,
        mul_one, ← pow_succ]
    rw [e, Matrix.trace_sub, Matrix.trace_smul, ih.1, ih.2, hθ, smul_eq_mul]
    push_cast
    have a1 : ((n : ℝ) + 1 + 1) * θ = ((n : ℝ) + 1) * θ + θ := by ring
    have a2 : (n : ℝ) * θ = ((n : ℝ) + 1) * θ - θ := by ring
    rw [a1, a2, Real.cos_add, Real.cos_sub]
    ring

/-- If `sin (N θ) = 0`, `N ≥ 1`, the trace is `2 cos θ` and `sin θ ≠ 0`, then `M ^ N` is the
scalar `cos (N θ)`. -/
lemma rlz_pow_scalar (M : Matrix (Fin 2) (Fin 2) ℝ) (h : M.det = 1) (θ : ℝ)
    (hθ : M.trace = 2 * Real.cos θ) (hs : Real.sin θ ≠ 0) (n : ℕ)
    (hN : Real.sin ((n + 1 : ℕ) * θ) = 0) :
    M ^ (n + 1) = Real.cos ((n + 1 : ℕ) * θ) • (1 : Matrix (Fin 2) (Fin 2) ℝ) := by
  rw [rlz_pow M h n, hθ]
  obtain ⟨h1, h2⟩ := rlzCheb_sin θ n
  have hb : rlzCheb (2 * Real.cos θ) (n + 1) = 0 := by
    rw [hN] at h2
    rcases mul_eq_zero.mp h2 with h | h
    · exact h
    · exact absurd h hs
  have ha : rlzCheb (2 * Real.cos θ) n = -Real.cos ((n + 1 : ℕ) * θ) := by
    have e : (n : ℝ) * θ = ((n + 1 : ℕ) : ℝ) * θ - θ := by push_cast; ring
    rw [e, Real.sin_sub, hN] at h1
    have : (rlzCheb (2 * Real.cos θ) n + Real.cos ((n + 1 : ℕ) * θ)) * Real.sin θ = 0 := by
      linear_combination h1
    rcases mul_eq_zero.mp this with h | h
    · linarith
    · exact absurd h hs
  rw [hb, ha]
  simp


lemma rlz_pow_rec (M : Matrix (Fin 2) (Fin 2) ℝ) (h : M.det = 1) (n : ℕ) :
    M ^ (n + 2) = M.trace • M ^ (n + 1) - M ^ n := by
  rw [pow_succ, pow_succ, mul_assoc, rlz_sq M h, Matrix.mul_sub, Matrix.mul_smul,
    mul_one, ← pow_succ]

/-! ### Integer traces -/

lemma rlz_map_trace (g' : Matrix.SpecialLinearGroup (Fin 2) ℤ) :
    Matrix.trace ((Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ) g' :
      Matrix.SpecialLinearGroup (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) =
        ((Matrix.trace (g' : Matrix (Fin 2) (Fin 2) ℤ) : ℤ) : ℝ) := by
  simp [Matrix.trace_fin_two]

lemma rlz_realized_iff (t : ℝ) :
    (∃ g ∈ (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom ℝ)).range,
        Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = t ∨
          Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -t) ↔ ∃ n : ℤ, (n : ℝ) = t := by
  constructor
  · rintro ⟨g, ⟨g', rfl⟩, h⟩
    have htr := rlz_map_trace g'
    rcases h with h | h
    · exact ⟨_, htr ▸ h⟩
    · exact ⟨-(Matrix.trace (g' : Matrix (Fin 2) (Fin 2) ℤ)), by push_cast; linarith⟩
  · rintro ⟨n, rfl⟩
    let g' : Matrix.SpecialLinearGroup (Fin 2) ℤ :=
      ⟨!![n, -1; 1, 0], by simp [Matrix.det_fin_two_of]⟩
    refine ⟨Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ) g', ⟨g', rfl⟩, Or.inl ?_⟩
    rw [rlz_map_trace]
    simp [g', Matrix.trace_fin_two]

lemma rlz_companion_mem (n : ℤ) :
    ∃ g ∈ (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom ℝ)).range,
      Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = n := by
  let g' : Matrix.SpecialLinearGroup (Fin 2) ℤ :=
    ⟨!![n, -1; 1, 0], by simp [Matrix.det_fin_two_of]⟩
  refine ⟨Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ) g', ⟨g', rfl⟩, ?_⟩
  rw [rlz_map_trace]
  simp [g', Matrix.trace_fin_two]

lemma rlz_int_trace (g : Matrix.SpecialLinearGroup (Fin 2) ℝ)
    (hg : g ∈ (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom ℝ)).range) :
    ∃ n : ℤ, Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = n := by
  obtain ⟨n, hn⟩ := (rlz_realized_iff (Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ))).mp
    ⟨g, hg, Or.inl rfl⟩
  exact ⟨n, hn.symm⟩

lemma rlz_not_int (t : ℝ) (m : ℤ) (h1 : (m : ℝ) < t) (h2 : t < m + 1) (n : ℤ) :
    (n : ℝ) ≠ t ∧ (n : ℝ) ≠ -t := by
  have key : ∀ k : ℤ, (k : ℝ) ≠ t := by
    intro k hk
    subst hk
    have a : m < k := by exact_mod_cast h1
    have b : k < m + 1 := by exact_mod_cast h2
    omega
  refine ⟨key n, fun h => key (-n) ?_⟩
  push_cast
  linarith

/-! ### Hyperbolic elements generate discrete cyclic groups -/

lemma rlz_hyp_growth (M : Matrix (Fin 2) (Fin 2) ℝ) (h : M.det = 1) (hM : 2 < |M.trace|)
    (n : ℕ) : |M.trace| ≤ |(M ^ (n + 1)).trace| := by
  have step : ∀ k : ℕ, |M.trace| - 2 ≤ |(M ^ (k + 1)).trace| - |(M ^ k).trace| := by
    intro k
    induction k with
    | zero => simp [Matrix.trace_one]
    | succ k ih =>
      have e := congrArg Matrix.trace (rlz_pow_rec M h k)
      rw [Matrix.trace_sub, Matrix.trace_smul, smul_eq_mul] at e
      rw [e]
      have t1 : |M.trace * (M ^ (k + 1)).trace| - |(M ^ k).trace| ≤
          |M.trace * (M ^ (k + 1)).trace - (M ^ k).trace| := abs_sub_abs_le_abs_sub _ _
      rw [abs_mul] at t1
      have t2 : 0 ≤ |(M ^ (k + 1)).trace| := abs_nonneg _
      nlinarith
  induction n with
  | zero => simp
  | succ n ih => linarith [step (n + 1)]

lemma rlz_hyp_pow (A : Matrix.SpecialLinearGroup (Fin 2) ℝ)
    (hA : 2 < |Matrix.trace (A : Matrix (Fin 2) (Fin 2) ℝ)|) (k : ℤ) (hk : k ≠ 0) :
    |Matrix.trace (A : Matrix (Fin 2) (Fin 2) ℝ)| ≤
      |Matrix.trace ((A ^ k : Matrix.SpecialLinearGroup (Fin 2) ℝ) :
        Matrix (Fin 2) (Fin 2) ℝ)| := by
  have hinv : Matrix.trace ((A⁻¹ : Matrix.SpecialLinearGroup (Fin 2) ℝ) :
      Matrix (Fin 2) (Fin 2) ℝ) = Matrix.trace (A : Matrix (Fin 2) (Fin 2) ℝ) := by
    rw [Matrix.SpecialLinearGroup.coe_inv, Matrix.adjugate_fin_two]
    simp [Matrix.trace_fin_two]
    ring
  obtain ⟨n, rfl | rfl⟩ := k.eq_nat_or_neg
  · obtain ⟨j, rfl⟩ : ∃ j, n = j + 1 := ⟨n - 1, by omega⟩
    rw [zpow_natCast, Matrix.SpecialLinearGroup.coe_pow]
    exact rlz_hyp_growth _ (Matrix.SpecialLinearGroup.det_coe A) hA j
  · obtain ⟨j, rfl⟩ : ∃ j, n = j + 1 := ⟨n - 1, by omega⟩
    rw [zpow_neg, zpow_natCast, ← inv_pow, Matrix.SpecialLinearGroup.coe_pow]
    rw [← hinv] at hA ⊢
    exact rlz_hyp_growth _ (Matrix.SpecialLinearGroup.det_coe _) hA j

lemma rlz_hyp_discrete (A : Matrix.SpecialLinearGroup (Fin 2) ℝ)
    (hA : 2 < |Matrix.trace (A : Matrix (Fin 2) (Fin 2) ℝ)|) :
    DiscreteTopology (Subgroup.zpowers A) := by
  rw [discreteTopology_iff_isOpen_singleton_one]
  have hset : ({1} : Set (Subgroup.zpowers A)) =
      (fun x : Subgroup.zpowers A =>
        |Matrix.trace (((x : Matrix.SpecialLinearGroup (Fin 2) ℝ)) : Matrix (Fin 2) (Fin 2) ℝ)|) ⁻¹'
        Set.Iio |Matrix.trace (A : Matrix (Fin 2) (Fin 2) ℝ)| := by
    ext ⟨x, hx⟩
    simp only [Set.mem_singleton_iff, Set.mem_preimage, Set.mem_Iio]
    constructor
    · intro h1
      have : x = 1 := congrArg Subtype.val h1
      subst this
      simp [Matrix.trace_one]
      linarith
    · intro hlt
      obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
      by_cases hk : k = 0
      · subst hk
        rfl
      · exact absurd (rlz_hyp_pow A hA k hk) (not_le.mpr hlt)
  rw [hset]
  refine isOpen_Iio.preimage ?_
  exact continuous_abs.comp (Continuous.matrix_trace
    (Matrix.SpecialLinearGroup.isClosedEmbedding_val.continuous.comp continuous_subtype_val))

/-! ### Elliptic elements of discrete subgroups have finite order -/

lemma rlz_discrete_finOrder (H : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℝ))
    (hH : DiscreteTopology H) (g : Matrix.SpecialLinearGroup (Fin 2) ℝ) (hg : g ∈ H)
    (hs : |Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ)| < 2) : IsOfFinOrder g := by
  set s := Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) with hs_def
  set θ := Real.arccos (s / 2) with hθ
  have hs2 := abs_lt.mp hs
  have hcos : Real.cos θ = s / 2 := Real.cos_arccos (by linarith) (by linarith)
  have hsin : 0 < Real.sin θ := by
    rw [hθ, Real.sin_arccos]
    apply Real.sqrt_pos.mpr
    nlinarith
  have htr : s = 2 * Real.cos θ := by rw [hcos]; ring
  have hbound : ∀ n : ℕ, |rlzCheb s n| ≤ 1 / Real.sin θ := by
    intro n
    have := (rlzCheb_sin θ n).1
    rw [← htr] at this
    rw [le_div_iff₀ hsin]
    calc |rlzCheb s n| * Real.sin θ = |rlzCheb s n * Real.sin θ| := by
          rw [abs_mul, abs_of_pos hsin]
      _ = |Real.sin (n * θ)| := by rw [this]
      _ ≤ 1 := Real.abs_sin_le_one _
  set G : Matrix (Fin 2) (Fin 2) ℝ := (g : Matrix (Fin 2) (Fin 2) ℝ) with hG
  set B := |G 0 0| + |G 0 1| + |G 1 0| + |G 1 1| with hB
  have hGB : ∀ i j, |G i j| ≤ B := by
    have a1 := abs_nonneg (G 0 0)
    have a2 := abs_nonneg (G 0 1)
    have a3 := abs_nonneg (G 1 0)
    have a4 := abs_nonneg (G 1 1)
    rw [Fin.forall_fin_two]
    refine ⟨?_, ?_⟩ <;> rw [Fin.forall_fin_two] <;> constructor <;> linarith
  set C := 1 / Real.sin θ * (B + 1) + 1 with hC
  have hC1 : 1 ≤ C := by
    have : 0 ≤ 1 / Real.sin θ * (B + 1) := by
      apply mul_nonneg (le_of_lt (by positivity))
      linarith [abs_nonneg (G 0 0), abs_nonneg (G 0 1), abs_nonneg (G 1 0), abs_nonneg (G 1 1)]
    linarith
  set K : Set (Matrix (Fin 2) (Fin 2) ℝ) := {M | ∀ i j, |M i j| ≤ C} with hK
  have hKc : IsCompact K := by
    have e : K = Set.pi Set.univ (fun _ => Set.pi Set.univ (fun _ => Set.Icc (-C) C)) := by
      ext M
      simp only [K, Set.mem_ofPred_eq, abs_le]
      exact ⟨fun h i _ j _ => h i j, fun h i j => h i trivial j trivial⟩
    rw [e]
    exact isCompact_univ_pi (fun _ => isCompact_univ_pi (fun _ => isCompact_Icc))
  have : T2Space (Matrix.SpecialLinearGroup (Fin 2) ℝ) :=
    Matrix.SpecialLinearGroup.isClosedEmbedding_val.isEmbedding.t2Space
  have hHc : IsClosed (H : Set (Matrix.SpecialLinearGroup (Fin 2) ℝ)) :=
    Subgroup.isClosed_of_discrete
  have hι : Topology.IsClosedEmbedding
      (fun h : H => ((h : Matrix.SpecialLinearGroup (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ)) :=
    Matrix.SpecialLinearGroup.isClosedEmbedding_val.comp hHc.isClosedEmbedding_subtypeVal
  have hAfin := (hι.isCompact_preimage hKc).finite_of_discrete
  by_contra hfo
  have hinj := injective_pow_iff_not_isOfFinOrder.mpr hfo
  let F : ℕ → H := fun n => ⟨g ^ n, H.pow_mem hg n⟩
  have hFinj : Function.Injective F := by
    intro a b hab
    exact hinj (congrArg Subtype.val hab)
  apply Set.infinite_range_of_injective hFinj
  refine hAfin.subset ?_
  rintro _ ⟨n, rfl⟩
  show ∀ i j, |((g ^ n : Matrix.SpecialLinearGroup (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) i j| ≤ C
  intro i j
  rw [Matrix.SpecialLinearGroup.coe_pow]
  rcases n with _ | n
  · rw [pow_zero, Matrix.one_apply]
    split_ifs <;> simp <;> linarith
  · rw [rlz_pow G (Matrix.SpecialLinearGroup.det_coe g) n, ← hs_def]
    simp only [Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul, Matrix.one_apply]
    have h1 := hbound (n + 1)
    have h2 := hbound n
    have h3 := hGB i j
    have hpos : 0 ≤ 1 / Real.sin θ := le_of_lt (by positivity)
    have e1 : |rlzCheb s (n + 1) * G i j| ≤ 1 / Real.sin θ * B := by
      rw [abs_mul]
      exact mul_le_mul h1 h3 (abs_nonneg _) hpos
    have e2 : |rlzCheb s n * (if i = j then 1 else 0)| ≤ 1 / Real.sin θ := by
      rw [abs_mul]
      split_ifs
      · rw [abs_one, mul_one]; exact h2
      · rw [abs_zero, mul_zero]; exact hpos
    calc |rlzCheb s (n + 1) * G i j - rlzCheb s n * (if i = j then 1 else 0)|
        ≤ |rlzCheb s (n + 1) * G i j| + |rlzCheb s n * (if i = j then 1 else 0)| :=
          abs_sub _ _
      _ ≤ C := by rw [hC]; nlinarith

lemma rlz_finOrder_trace (g : Matrix.SpecialLinearGroup (Fin 2) ℝ) (hfo : IsOfFinOrder g)
    (hs : |Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ)| < 2) :
    ∃ (j : ℤ) (n : ℕ), 0 < n ∧
      Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = 2 * Real.cos (j * Real.pi / n) := by
  set s := Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) with hs_def
  set θ := Real.arccos (s / 2) with hθ
  have hs2 := abs_lt.mp hs
  have hcos : Real.cos θ = s / 2 := Real.cos_arccos (by linarith) (by linarith)
  have hsin : 0 < Real.sin θ := by
    rw [hθ, Real.sin_arccos]
    apply Real.sqrt_pos.mpr
    nlinarith
  have htr : s = 2 * Real.cos θ := by rw [hcos]; ring
  obtain ⟨n, hn, hpow⟩ := isOfFinOrder_iff_pow_eq_one.mp hfo
  obtain ⟨N, rfl⟩ : ∃ N, n = N + 1 := ⟨n - 1, by omega⟩
  set G : Matrix (Fin 2) (Fin 2) ℝ := (g : Matrix (Fin 2) (Fin 2) ℝ) with hG
  have hmat : G ^ (N + 1) = 1 := by
    rw [hG, ← Matrix.SpecialLinearGroup.coe_pow, hpow]
    rfl
  rw [rlz_pow G (Matrix.SpecialLinearGroup.det_coe g) N, ← hs_def] at hmat
  have hdet : G 0 0 * G 1 1 - G 0 1 * G 1 0 = 1 := by
    rw [← Matrix.det_fin_two]; exact Matrix.SpecialLinearGroup.det_coe g
  have htrG : s = G 0 0 + G 1 1 := by rw [hs_def, Matrix.trace_fin_two]
  have hzero : rlzCheb s (N + 1) = 0 := by
    by_contra ha
    have e00 := congrFun (congrFun hmat 0) 0
    have e01 := congrFun (congrFun hmat 0) 1
    have e10 := congrFun (congrFun hmat 1) 0
    have e11 := congrFun (congrFun hmat 1) 1
    simp at e00 e01 e10 e11
    rcases e01 with e01 | e01
    · exact ha e01
    rcases e10 with e10 | e10
    · exact ha e10
    have hd : G 0 0 = G 1 1 := by
      have : rlzCheb s (N + 1) * (G 0 0 - G 1 1) = 0 := by linear_combination e00 - e11
      rcases mul_eq_zero.mp this with h | h
      · exact absurd h ha
      · linarith
    rw [e01, e10, ← hd] at hdet
    rw [← hd] at htrG
    nlinarith
  have hsinN := (rlzCheb_sin θ N).2
  rw [← htr, hzero, zero_mul] at hsinN
  obtain ⟨j, hj⟩ := Real.sin_eq_zero_iff.mp hsinN.symm
  refine ⟨j, N + 1, by omega, ?_⟩
  rw [htr]
  congr 2
  have hN : ((N + 1 : ℕ) : ℝ) ≠ 0 := by positivity
  field_simp
  linarith

lemma rlz_rot_finOrder (t : ℝ) (ht : |t| < 2) (k m : ℤ) (hm : 1 ≤ m)
    (hkm : t = 2 * Real.cos (k * Real.pi / m)) :
    ∃ M : Matrix.SpecialLinearGroup (Fin 2) ℝ, IsOfFinOrder M ∧
      Matrix.trace (M : Matrix (Fin 2) (Fin 2) ℝ) = t := by
  set θ := k * Real.pi / m with hθ
  have hsin : Real.sin θ ≠ 0 := by
    intro h0
    have := Real.sin_sq_add_cos_sq θ
    rw [h0] at this
    have hc : Real.cos θ = 1 ∨ Real.cos θ = -1 := by
      have : (Real.cos θ - 1) * (Real.cos θ + 1) = 0 := by nlinarith
      rcases mul_eq_zero.mp this with h | h
      · left; linarith
      · right; linarith
    rcases hc with hc | hc <;> rw [hkm, hc] at ht <;> norm_num at ht
  obtain ⟨m', rfl⟩ := Int.eq_ofNat_of_zero_le (by omega : (0 : ℤ) ≤ m)
  have hm' : 1 ≤ m' := by omega
  let M : Matrix.SpecialLinearGroup (Fin 2) ℝ :=
    ⟨!![t, -1; 1, 0], by simp [Matrix.det_fin_two_of]⟩
  have hMtr : Matrix.trace (M : Matrix (Fin 2) (Fin 2) ℝ) = t := by
    simp [M, Matrix.trace_fin_two]
  refine ⟨M, ?_, hMtr⟩
  obtain ⟨n, hn⟩ : ∃ n : ℕ, 2 * m' = n + 1 := ⟨2 * m' - 1, by omega⟩
  have hNθ : ((n + 1 : ℕ) : ℝ) * θ = (2 * k : ℤ) * Real.pi := by
    rw [← hn, hθ]
    have : (m' : ℝ) ≠ 0 := by positivity
    push_cast
    field_simp
  have hsN : Real.sin ((n + 1 : ℕ) * θ) = 0 := by rw [hNθ]; exact Real.sin_int_mul_pi _
  have hcN : Real.cos ((n + 1 : ℕ) * θ) = 1 := by
    rw [hNθ]
    have := Real.cos_int_mul_two_pi k
    rw [← this]
    congr 1
    push_cast
    ring
  have hpow := rlz_pow_scalar (M : Matrix (Fin 2) (Fin 2) ℝ)
    (Matrix.SpecialLinearGroup.det_coe M) θ (by rw [hMtr, hkm]) hsin n hsN
  rw [hcN, one_smul] at hpow
  refine isOfFinOrder_iff_pow_eq_one.mpr ⟨n + 1, by omega, ?_⟩
  ext i j
  rw [Matrix.SpecialLinearGroup.coe_pow, hpow]
  rfl


/-! ### Numerical enclosures -/

lemma rlz_cos_tendsto (x : ℝ) :
    Filter.Tendsto (fun n => ∑ i ∈ Finset.range n,
      (-1) ^ i * (x ^ (2 * i) / ((2 * i).factorial : ℝ))) Filter.atTop (nhds (Real.cos x)) := by
  have h := (Real.hasSum_cos x).tendsto_sum_nat
  have e : (fun n => ∑ i ∈ Finset.range n, (-1) ^ i * x ^ (2 * i) / ((2 * i).factorial : ℝ)) =
      (fun n => ∑ i ∈ Finset.range n, (-1) ^ i * (x ^ (2 * i) / ((2 * i).factorial : ℝ))) := by
    funext n
    simp only [mul_div_assoc]
  rw [e] at h
  exact h

lemma rlz_cos_antitone (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    Antitone (fun i : ℕ => x ^ (2 * i) / ((2 * i).factorial : ℝ)) := by
  apply antitone_nat_of_succ_le
  intro n
  have hp : x ^ (2 * (n + 1)) ≤ x ^ (2 * n) := pow_le_pow_of_le_one h0 h1 (by omega)
  have hfac : ((2 * n).factorial : ℝ) ≤ ((2 * (n + 1)).factorial : ℝ) := by
    exact_mod_cast Nat.factorial_le (by omega)
  have hpos : (0 : ℝ) < (2 * n).factorial := by exact_mod_cast Nat.factorial_pos _
  have hx : 0 ≤ x ^ (2 * n) := pow_nonneg h0 _
  calc x ^ (2 * (n + 1)) / ((2 * (n + 1)).factorial : ℝ)
      ≤ x ^ (2 * n) / ((2 * (n + 1)).factorial : ℝ) := by gcongr
    _ ≤ x ^ (2 * n) / ((2 * n).factorial : ℝ) := by gcongr

lemma rlz_arccos_between (c a b : ℝ) (k : ℕ) (hc0 : -1 ≤ c) (hc1 : c ≤ 1) (ha : 0 ≤ a)
    (ha1 : a ≤ 1) (hb0 : 0 ≤ b) (hb : b ≤ 1)
    (hlo : c < ∑ i ∈ Finset.range (2 * k), (-1) ^ i * (a ^ (2 * i) / ((2 * i).factorial : ℝ)))
    (hhi : ∑ i ∈ Finset.range (2 * k + 1), (-1) ^ i * (b ^ (2 * i) / ((2 * i).factorial : ℝ))
      < c) :
    a < Real.arccos c ∧ Real.arccos c < b := by
  have hcosa := Antitone.alternating_series_le_tendsto (rlz_cos_tendsto a)
    (rlz_cos_antitone a ha ha1) k
  have hcosb := Antitone.tendsto_le_alternating_series (rlz_cos_tendsto b)
    (rlz_cos_antitone b hb0 hb) k
  have hpi : (1 : ℝ) ≤ Real.pi := by linarith [Real.pi_gt_three]
  constructor
  · have := Real.strictAntiOn_arccos ⟨hc0, hc1⟩ ⟨Real.neg_one_le_cos a, Real.cos_le_one a⟩
      (by linarith : c < Real.cos a)
    rwa [Real.arccos_cos ha (by linarith)] at this
  · have := Real.strictAntiOn_arccos ⟨Real.neg_one_le_cos b, Real.cos_le_one b⟩ ⟨hc0, hc1⟩
      (by linarith : Real.cos b < c)
    rwa [Real.arccos_cos hb0 (by linarith)] at this

lemma rlz_ratio_check (d X p e a b : ℝ) (k : ℕ) (hX : |(2 - d) ^ 2 - 4| = X) (hXpos : 0 < X)
    (hc0 : -1 ≤ (2 - d) / 2) (hc1 : (2 - d) / 2 ≤ 1) (ha : 0 ≤ a) (ha1 : a ≤ 1) (hb0 : 0 ≤ b)
    (hb : b ≤ 1)
    (hlo : (2 - d) / 2 <
      ∑ i ∈ Finset.range (2 * k), (-1) ^ i * (a ^ (2 * i) / ((2 * i).factorial : ℝ)))
    (hhi : ∑ i ∈ Finset.range (2 * k + 1), (-1) ^ i * (b ^ (2 * i) / ((2 * i).factorial : ℝ))
      < (2 - d) / 2)
    (he : 0 ≤ e) (hpe : 0 ≤ p - e) (h1 : X * (p - e) ^ 2 ≤ (2 * a) ^ 2)
    (h2 : (2 * b) ^ 2 ≤ X * (p + e) ^ 2) :
    |2 * Real.arccos ((2 - d) / 2) / Real.sqrt |(2 - d) ^ 2 - 4| - p| ≤ e := by
  obtain ⟨hφa, hφb⟩ := rlz_arccos_between _ a b k hc0 hc1 ha ha1 hb0 hb hlo hhi
  rw [hX]
  have hS : 0 < Real.sqrt X := Real.sqrt_pos.mpr hXpos
  have hpe' : 0 ≤ p + e := by linarith
  have k1 : (p - e) * Real.sqrt X ≤ 2 * a := by
    have := Real.sqrt_le_sqrt h1
    rw [Real.sqrt_mul hXpos.le, Real.sqrt_sq hpe, Real.sqrt_sq (by linarith)] at this
    linarith [mul_comm (p - e) (Real.sqrt X)]
  have k2 : 2 * b ≤ (p + e) * Real.sqrt X := by
    have := Real.sqrt_le_sqrt h2
    rw [Real.sqrt_mul hXpos.le, Real.sqrt_sq hpe', Real.sqrt_sq (by linarith)] at this
    linarith [mul_comm (p + e) (Real.sqrt X)]
  rw [abs_le]
  constructor
  · have : p - e ≤ 2 * Real.arccos ((2 - d) / 2) / Real.sqrt X := by
      rw [le_div_iff₀ hS]
      linarith
    linarith
  · have : 2 * Real.arccos ((2 - d) / 2) / Real.sqrt X ≤ p + e := by
      rw [div_le_iff₀ hS]
      linarith
    linarith

lemma rlz_arcosh_three_halves :
    Real.arcosh (3 / 2) = Real.log (3 / 2 + Real.sqrt (5 / 4)) := by
  rw [Real.arcosh]
  norm_num

lemma rlz_gap_lower : (1.924847300 : ℝ) ≤ 2 * Real.arcosh (3 / 2) := by
  rw [rlz_arcosh_three_halves]
  have hs : (1118033988749894 / 10 ^ 15 : ℝ) ≤ Real.sqrt (5 / 4) := by
    rw [Real.le_sqrt (by norm_num) (by norm_num)]
    norm_num
  have he := Real.exp_bound' (x := 96242365 / 10 ^ 8) (by norm_num) (by norm_num)
    (n := 16) (by norm_num)
  have hnum : (∑ m ∈ Finset.range 16, (96242365 / 10 ^ 8 : ℝ) ^ m / (m.factorial : ℝ)) +
      (96242365 / 10 ^ 8 : ℝ) ^ 16 * (16 + 1) / ((Nat.factorial 16 : ℝ) * 16) ≤
        3 / 2 + 1118033988749894 / 10 ^ 15 := by
    norm_num [Finset.sum_range_succ, Nat.factorial]
  have hy : Real.exp (96242365 / 10 ^ 8) ≤ 3 / 2 + Real.sqrt (5 / 4) := by
    push_cast at he
    linarith
  have := (Real.le_log_iff_exp_le (by positivity)).mpr hy
  norm_num at this ⊢
  linarith

lemma rlz_gap_upper : 2 * Real.arcosh (3 / 2) < 1.924847301 := by
  rw [rlz_arcosh_three_halves]
  have hs : Real.sqrt (5 / 4) ≤ (1118033988749895 / 10 ^ 15 : ℝ) := by
    rw [Real.sqrt_le_left (by norm_num)]
    norm_num
  have he := Real.sum_le_exp_of_nonneg (x := 9624236505 / 10 ^ 10) (by norm_num) 16
  have hnum : 3 / 2 + 1118033988749895 / 10 ^ 15 <
      ∑ i ∈ Finset.range 16, (9624236505 / 10 ^ 10 : ℝ) ^ i / (i.factorial : ℝ) := by
    norm_num [Finset.sum_range_succ, Nat.factorial]
  have hy : 3 / 2 + Real.sqrt (5 / 4) < Real.exp (9624236505 / 10 ^ 10) := by linarith
  have := (Real.log_lt_iff_lt_exp (by positivity)).mpr hy
  norm_num at this ⊢
  linarith


/-! ## L:RA-087a — Theorem 8.1 (every integer is a trace) -/

/-- RA-087a — Thm 8.1 (8.5): Θ(PSL(2,ℤ)) = ℤ up to sign. PSL(2,ℤ) is read as the image of
SL(2,ℤ) in SL(2,ℝ); a value t is realized when some g has trace t or −t.

L:RA-087a · §8.2, Theorem 8.1, (8.5)–(8.6) · `B1-PUB.md` l. 2647–2679 (statement
l. 2649–2654) · served pdf p. 64, sha256 prefix `e08954fc`. -/
theorem ra_087a_trace_set :
    {t : ℝ | ∃ g ∈ (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom ℝ)).range,
        Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = t ∨
          Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -t} =
      Set.range (Int.cast : ℤ → ℝ) := by
  ext t
  exact rlz_realized_iff t

/-- RA-087a — Thm 8.1, the elliptic part: the realized values with |t| < 2 are 0, 1, −1.

L:RA-087a · §8.2, Theorem 8.1 · `B1-PUB.md` l. 2647–2679 (statement l. 2649–2654) · served pdf
p. 64, sha256 prefix `e08954fc`. -/
theorem ra_087a_elliptic :
    {t : ℝ | |t| < 2 ∧
        ∃ g ∈ (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom ℝ)).range,
          Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = t ∨
            Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -t} =
      {0, 1, -1} := by
  ext t
  simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
  rw [rlz_realized_iff]
  constructor
  · rintro ⟨ht, n, rfl⟩
    have h1 : -2 < n := by have := (abs_lt.mp ht).1; exact_mod_cast this
    have h2 : n < 2 := by have := (abs_lt.mp ht).2; exact_mod_cast this
    have : n = 0 ∨ n = 1 ∨ n = -1 := by omega
    rcases this with rfl | rfl | rfl <;> simp
  · rintro (rfl | rfl | rfl)
    · exact ⟨by norm_num, 0, by simp⟩
    · exact ⟨by norm_num, 1, by simp⟩
    · exact ⟨by norm_num, -1, by simp⟩

/-- RA-087a — Thm 8.1, the parabolic value: ±2 is realized by T = [[1, 1], [0, 1]], (3.5).

L:RA-087a · §8.2, Theorem 8.1; T at (3.5) · `B1-PUB.md` l. 2647–2679 (statement
l. 2649–2654; (3.5) l. 756) · served pdf p. 64, sha256 prefix `e08954fc`. -/
theorem ra_087a_parabolic :
    ∃ g : Matrix.SpecialLinearGroup (Fin 2) ℤ,
      (g : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 1; 0, 1] ∧
        Matrix.trace (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ) g :
          Matrix (Fin 2) (Fin 2) ℝ) = 2 := by
  let g' : Matrix.SpecialLinearGroup (Fin 2) ℤ :=
    ⟨!![1, 1; 0, 1], by simp [Matrix.det_fin_two_of]⟩
  refine ⟨g', rfl, ?_⟩
  rw [rlz_map_trace]
  simp [g', Matrix.trace_fin_two]

/-- RA-087a — Thm 8.1, the hyperbolic part: the realized values t > 2 are the integers t ≥ 3.

L:RA-087a · §8.2, Theorem 8.1 · `B1-PUB.md` l. 2647–2679 (statement l. 2649–2654) · served pdf
p. 64, sha256 prefix `e08954fc`. -/
theorem ra_087a_hyperbolic :
    {t : ℝ | 2 < t ∧
        ∃ g ∈ (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom ℝ)).range,
          Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = t ∨
            Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -t} =
      {t : ℝ | ∃ n : ℤ, 3 ≤ n ∧ t = n} := by
  ext t
  simp only [Set.mem_ofPred_eq]
  rw [rlz_realized_iff]
  constructor
  · rintro ⟨ht, n, rfl⟩
    have : (2 : ℤ) < n := by exact_mod_cast ht
    exact ⟨n, by omega, rfl⟩
  · rintro ⟨n, hn, rfl⟩
    exact ⟨by exact_mod_cast (by omega : (2 : ℤ) < n), n, rfl⟩

/-! ## L:RA-090 — Proposition 8.8 (the two layers) and Remark 8.9 (the approach is empty) -/

/-- RA-090 — Prop 8.8(a): the surd, the rotation angle and the translation length vary
continuously over their parts of the ambient trace interval (8.3).

L:RA-090 · §8.5, Proposition 8.8 (a) · `B1-PUB.md` l. 2854–2892 (statement l. 2859–2876) ·
served pdf p. 68, sha256 prefix `e08954fc`. -/
theorem ra_090_continuous :
    ContinuousOn (fun t : ℝ => Real.sqrt |t ^ 2 - 4|) (Set.Ici (-2)) ∧
    ContinuousOn (fun t : ℝ => 2 * Real.arccos (t / 2)) (Set.Ioo (-2) 2) ∧
    ContinuousOn (fun t : ℝ => 2 * Real.arcosh (t / 2)) (Set.Ioi 2) := by
  refine ⟨?_, ?_, ?_⟩
  · exact (Real.continuous_sqrt.comp
      (continuous_abs.comp ((continuous_pow 2).sub continuous_const))).continuousOn
  · exact (continuous_const.mul
      (Real.continuous_arccos.comp (continuous_id.div_const 2))).continuousOn
  · refine continuousOn_const.mul ?_
    refine Real.continuousOn_arcosh.comp (continuous_id.div_const 2).continuousOn ?_
    intro t ht
    simp only [Set.mem_Ioi] at ht
    simp only [Set.mem_Ici]
    linarith

/-- RA-090 — Prop 8.8(a), (8.24) and the seam: with δ = 2 − t, √((2 − t)(2 + t)) =
2√δ (1 + O(δ)) as δ → 0⁺; the surd and the angle both tend to 0 as t → 2⁻, and the ratio of
the angle to the surd tends to 1.

L:RA-090 · §8.5, Proposition 8.8 (a), (8.24) · `B1-PUB.md` l. 2854–2892 (statement
l. 2859–2876) · served pdf p. 68, sha256 prefix `e08954fc`. -/
theorem ra_090_seam :
    Asymptotics.IsBigO (nhdsWithin 0 (Set.Ioi 0))
      (fun δ : ℝ => Real.sqrt ((2 - (2 - δ)) * (2 + (2 - δ))) / (2 * Real.sqrt δ) - 1)
      (fun δ : ℝ => δ) ∧
    Filter.Tendsto (fun t : ℝ => Real.sqrt |t ^ 2 - 4|) (nhdsWithin 2 (Set.Iio 2)) (nhds 0) ∧
    Filter.Tendsto (fun t : ℝ => 2 * Real.arccos (t / 2)) (nhdsWithin 2 (Set.Iio 2))
      (nhds 0) ∧
    Filter.Tendsto (fun t : ℝ => 2 * Real.arccos (t / 2) / Real.sqrt |t ^ 2 - 4|)
      (nhdsWithin 2 (Set.Iio 2)) (nhds 1) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · apply Asymptotics.IsBigO.of_bound 1
    filter_upwards [Ioo_mem_nhdsGT (show (0 : ℝ) < 4 by norm_num)] with δ hδ
    obtain ⟨h0, h4⟩ := hδ
    rw [Real.norm_eq_abs, Real.norm_eq_abs, one_mul, abs_of_pos h0]
    have e1 : (2 - (2 - δ)) * (2 + (2 - δ)) = δ * (4 - δ) := by ring
    have hsd : 0 < Real.sqrt δ := Real.sqrt_pos.mpr h0
    rw [e1, Real.sqrt_mul h0.le,
      show Real.sqrt δ * Real.sqrt (4 - δ) / (2 * Real.sqrt δ) = Real.sqrt (4 - δ) / 2 by
        field_simp]
    have hs4 : Real.sqrt (4 - δ) ≤ 2 := by
      rw [Real.sqrt_le_left (by norm_num)]
      linarith
    have hs4' : 2 - δ / 2 ≤ Real.sqrt (4 - δ) := by
      rw [Real.le_sqrt (by linarith) (by linarith)]
      nlinarith
    rw [abs_le]
    constructor <;> linarith
  · have hc : Continuous fun t : ℝ => Real.sqrt |t ^ 2 - 4| :=
      Real.continuous_sqrt.comp (continuous_abs.comp ((continuous_pow 2).sub continuous_const))
    have := (hc.tendsto 2).mono_left (nhdsWithin_le_nhds (s := Set.Iio 2))
    convert this using 2
    norm_num
  · have hc : Continuous fun t : ℝ => 2 * Real.arccos (t / 2) :=
      continuous_const.mul (Real.continuous_arccos.comp (continuous_id.div_const 2))
    have := (hc.tendsto 2).mono_left (nhdsWithin_le_nhds (s := Set.Iio 2))
    convert this using 2
    norm_num
  · have hcont : ContinuousAt (fun t : ℝ => (Real.sinc (Real.arccos (t / 2)))⁻¹) 2 := by
      apply ContinuousAt.inv₀
      · exact (Real.continuous_sinc.comp
          (Real.continuous_arccos.comp (continuous_id.div_const 2))).continuousAt
      · norm_num [Real.sinc_zero]
    have h1 := hcont.tendsto.mono_left (nhdsWithin_le_nhds (s := Set.Iio 2))
    have hval : (Real.sinc (Real.arccos (2 / 2)))⁻¹ = 1 := by
      norm_num [Real.sinc_zero]
    rw [hval] at h1
    apply h1.congr'
    filter_upwards [Ioo_mem_nhdsLT (show (0 : ℝ) < 2 by norm_num)] with t ht
    obtain ⟨h0, h2⟩ := ht
    have hφpos : 0 < Real.arccos (t / 2) := Real.arccos_pos.mpr (by linarith)
    have hsin : Real.sin (Real.arccos (t / 2)) = Real.sqrt (1 - (t / 2) ^ 2) :=
      Real.sin_arccos _
    have hsinpos : 0 < Real.sin (Real.arccos (t / 2)) := by
      rw [hsin]
      apply Real.sqrt_pos.mpr
      nlinarith
    have hsq : Real.sqrt |t ^ 2 - 4| = 2 * Real.sin (Real.arccos (t / 2)) := by
      rw [hsin, abs_of_neg (by nlinarith), show -(t ^ 2 - 4) = 2 ^ 2 * (1 - (t / 2) ^ 2) by ring,
        Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
    show _ = 2 * Real.arccos (t / 2) / Real.sqrt |t ^ 2 - 4|
    rw [Real.sinc_of_ne_zero hφpos.ne', hsq]
    field_simp

/-- RA-090 — Prop 8.8(a), the four printed ratios of the angle to the surd at t = 2 − δ, read
as rounded to nine decimals: |value − printed| ≤ 5·10⁻¹⁰.

L:RA-090 · §8.5, Proposition 8.8 (a) · `B1-PUB.md` l. 2854–2892 (statement l. 2859–2876) ·
served pdf p. 68, sha256 prefix `e08954fc`. -/
theorem ra_090_ratio_values :
    ∀ p ∈ ([((1 : ℝ) / 10, (1.017007305 : ℝ)), (1 / 10 ^ 2, 1.001670007),
        (1 / 10 ^ 4, 1.000016667), (1 / 10 ^ 6, 1.000000167)] : List (ℝ × ℝ)),
      |2 * Real.arccos ((2 - p.1) / 2) / Real.sqrt (abs ((2 - p.1) ^ 2 - 4)) - p.2| ≤
        5 / 10 ^ 10 := by
  intro p hp
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl
  · exact rlz_ratio_check (1 / 10) (39 / 100) _ _ (31756042929152136 / 10 ^ 17)
      (31756042929152137 / 10 ^ 17) 4
      (by rw [abs_of_neg (by norm_num)]; norm_num) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num [Finset.sum_range_succ, Nat.factorial])
      (by norm_num [Finset.sum_range_succ, Nat.factorial])
      (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact rlz_ratio_check (1 / 10 ^ 2) (399 / 10000) _ _ (100041713611540029 / 10 ^ 18)
      (100041713611540030 / 10 ^ 18) 3
      (by rw [abs_of_neg (by norm_num)]; norm_num) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num [Finset.sum_range_succ, Nat.factorial])
      (by norm_num [Finset.sum_range_succ, Nat.factorial])
      (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact rlz_ratio_check (1 / 10 ^ 4) (39999 / 10 ^ 8) _ _ (1000004166713542364 / 10 ^ 20)
      (1000004166713542365 / 10 ^ 20) 3
      (by rw [abs_of_neg (by norm_num)]; norm_num) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num [Finset.sum_range_succ, Nat.factorial])
      (by norm_num [Finset.sum_range_succ, Nat.factorial])
      (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · exact rlz_ratio_check (1 / 10 ^ 6) (3999999 / 10 ^ 12) _ _
      (10000000416666713541 / 10 ^ 22) (10000000416666713542 / 10 ^ 22) 2
      (by rw [abs_of_neg (by norm_num)]; norm_num) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num [Finset.sum_range_succ, Nat.factorial])
      (by norm_num [Finset.sum_range_succ, Nat.factorial])
      (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- RA-090 — Prop 8.8(b), (8.25): on the elliptic trace line |t| < 2, some element of
PSL(2,ℤ) has trace t (up to sign) exactly when t ∈ {0, ±1}.

L:RA-090 · §8.5, Proposition 8.8 (b), (8.25) · `B1-PUB.md` l. 2854–2892 (statement
l. 2859–2876) · served pdf p. 69, sha256 prefix `e08954fc`. -/
theorem ra_090_indicator (t : ℝ) (ht : |t| < 2) :
    (∃ g ∈ (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom ℝ)).range,
        Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = t ∨
          Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -t) ↔
      t ∈ ({0, 1, -1} : Set ℝ) := by
  rw [rlz_realized_iff]
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · rintro ⟨n, rfl⟩
    have h1 : -2 < n := by have := (abs_lt.mp ht).1; exact_mod_cast this
    have h2 : n < 2 := by have := (abs_lt.mp ht).2; exact_mod_cast this
    have : n = 0 ∨ n = 1 ∨ n = -1 := by omega
    rcases this with rfl | rfl | rfl <;> simp
  · rintro (rfl | rfl | rfl)
    · exact ⟨0, by simp⟩
    · exact ⟨1, by simp⟩
    · exact ⟨-1, by simp⟩

/-- RA-090 — Prop 8.8(b): at the five probed values no element of PSL(2,ℤ) has that trace
(up to sign).

L:RA-090 · §8.5, Proposition 8.8 (b) · `B1-PUB.md` l. 2854–2892 (statement l. 2859–2876) ·
served pdf p. 69, sha256 prefix `e08954fc`. -/
theorem ra_090_probes :
    ∀ t ∈ ({0.5, 1.5, Real.sqrt 2, Real.sqrt 3, 1.99} : Set ℝ),
      ∀ g ∈ (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom ℝ)).range,
        Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) ≠ t ∧
          Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) ≠ -t := by
  intro t ht g hg
  obtain ⟨n, hn⟩ := rlz_int_trace g hg
  rw [hn]
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl
  · exact rlz_not_int _ 0 (by norm_num) (by norm_num) n
  · exact rlz_not_int _ 1 (by norm_num) (by norm_num) n
  · refine rlz_not_int _ 1 ?_ ?_ n
    · push_cast
      exact (Real.lt_sqrt (by norm_num)).mpr (by norm_num)
    · push_cast
      exact (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  · refine rlz_not_int _ 1 ?_ ?_ n
    · push_cast
      exact (Real.lt_sqrt (by norm_num)).mpr (by norm_num)
    · push_cast
      exact (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  · exact rlz_not_int _ 1 (by norm_num) (by norm_num) n

/-- RA-090 — Rem 8.9: no trace of PSL(2,ℤ) in (2, 3) (up to sign); every hyperbolic length
2 arcosh(|t|/2), (5.1), is at least 2 arcosh(3/2); the trace-3 class realizes it; and
2 arcosh(3/2) = 1.924847300… (truncated reading).

L:RA-090 · §8.5, Remark 8.9; (5.1) · `B1-PUB.md` l. 2854–2892 (Remark 8.9 l. 2888–2892;
(5.1) l. 1399) · served pdf p. 69, sha256 prefix `e08954fc`. -/
theorem ra_090_length_gap :
    (∀ g ∈ (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom ℝ)).range,
        ¬ (2 < |Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ)| ∧
          |Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ)| < 3)) ∧
    (∀ g ∈ (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom ℝ)).range,
        2 < |Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ)| →
          2 * Real.arcosh (3 / 2) ≤
            2 * Real.arcosh (|Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ)| / 2)) ∧
    (∃ g ∈ (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom ℝ)).range,
        Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = 3) ∧
    (1.924847300 : ℝ) ≤ 2 * Real.arcosh (3 / 2) ∧ 2 * Real.arcosh (3 / 2) < 1.924847301 := by
  refine ⟨?_, ?_, ?_, rlz_gap_lower, rlz_gap_upper⟩
  · rintro g hg ⟨h1, h2⟩
    obtain ⟨n, hn⟩ := rlz_int_trace g hg
    rw [hn, ← Int.cast_abs] at h1 h2
    have a : (2 : ℤ) < |n| := by exact_mod_cast h1
    have b : |n| < (3 : ℤ) := by exact_mod_cast h2
    omega
  · intro g hg h
    obtain ⟨n, hn⟩ := rlz_int_trace g hg
    rw [hn, ← Int.cast_abs] at h ⊢
    have a : (2 : ℤ) < |n| := by exact_mod_cast h
    have b : (3 : ℝ) ≤ ((|n| : ℤ) : ℝ) := by exact_mod_cast (by omega : (3 : ℤ) ≤ |n|)
    have := (Real.arcosh_le_arcosh (by norm_num) (by linarith)).mpr
      (by linarith : (3 : ℝ) / 2 ≤ ((|n| : ℤ) : ℝ) / 2)
    linarith
  · obtain ⟨g, hg, h⟩ := rlz_companion_mem 3
    exact ⟨g, hg, by rw [h]; norm_num⟩

/-! ## L:RA-091a — Theorem 8.10 (the elliptic criterion), the equivalence -/

/-- RA-091a — Thm 8.10 (8.26), with m ≥ 1 (RC-11): for |t| < 2, t is the trace (up to sign)
of an element of some discrete subgroup of SL(2,ℝ) iff t = 2 cos(kπ/m), k m : ℤ, m ≥ 1.

L:RA-091a · §8.6, Theorem 8.10, (8.26) · `B1-PUB.md` l. 2894–2922 (the equivalence
l. 2901–2903) · served pdf p. 69, sha256 prefix `e08954fc` · count held: RC-11. -/
theorem ra_091a_elliptic_criterion (t : ℝ) (ht : |t| < 2) :
    (∃ H : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℝ), DiscreteTopology H ∧
        ∃ g ∈ H, Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = t ∨
          Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -t) ↔
      ∃ k m : ℤ, 1 ≤ m ∧ t = 2 * Real.cos (k * Real.pi / m) := by
  constructor
  · rintro ⟨H, hH, g, hg, htr⟩
    have hs : |Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ)| < 2 := by
      rcases htr with h | h <;> rw [h] <;> simpa [abs_neg] using ht
    obtain ⟨j, n, hn, hj⟩ := rlz_finOrder_trace g (rlz_discrete_finOrder H hH g hg hs) hs
    have hn' : (n : ℝ) ≠ 0 := by positivity
    rcases htr with h | h
    · refine ⟨j, n, by omega, ?_⟩
      rw [← h, hj]
      norm_cast
    · refine ⟨n - j, n, by omega, ?_⟩
      have e : (((n : ℤ) - j : ℤ) : ℝ) * Real.pi / ((n : ℤ) : ℝ) =
          Real.pi - j * Real.pi / n := by
        push_cast
        field_simp
      rw [e, Real.cos_pi_sub]
      linarith
  · rintro ⟨k, m, hm, hkm⟩
    obtain ⟨M, hfo, hM⟩ := rlz_rot_finOrder t ht k m hm hkm
    have hfin : ((Subgroup.zpowers M : Set (Matrix.SpecialLinearGroup (Fin 2) ℝ))).Finite :=
      finite_zpowers.mpr hfo
    have : Finite (Subgroup.zpowers M) := hfin.to_subtype
    exact ⟨Subgroup.zpowers M, inferInstance, M, Subgroup.mem_zpowers M, Or.inl hM⟩

/-! ## L:RA-091b — Theorem 8.10, the *Moreover* sentence (the Hecke family) -/

/-- λ_q = 2 cos(π/q): (1.1) l. 32, (5.2) l. 1415.

Defining locus: `B1-PUB.md` (1.1) l. 32 and (5.2) l. 1415 · served pdf sha256 prefix
`e08954fc`. -/
noncomputable def heckeLambda (q : ℕ) : ℝ := 2 * Real.cos (Real.pi / q)

/-- S = [[0, −1], [1, 0]], the matrix of z ↦ −1/z: (5.2) l. 1413, (7.1) l. 2206.

Defining locus: `B1-PUB.md` (5.2) l. 1413, (7.1) l. 2206, §1 l. 29 · served pdf sha256
prefix `e08954fc`. -/
noncomputable def heckeS : Matrix.SpecialLinearGroup (Fin 2) ℝ :=
  ⟨!![0, -1; 1, 0], by simp [Matrix.det_fin_two_of]⟩

/-- T = [[1, λ_q], [0, 1]], the matrix of z ↦ z + λ_q: (5.2) l. 1414.

Defining locus: `B1-PUB.md` (5.2) l. 1414, §1 l. 30 · served pdf sha256 prefix `e08954fc`. -/
noncomputable def heckeT (q : ℕ) : Matrix.SpecialLinearGroup (Fin 2) ℝ :=
  ⟨!![1, heckeLambda q; 0, 1], by simp [Matrix.det_fin_two_of]⟩

/-- G(q) = ⟨S, T⟩: (5.2) l. 1411, §1 l. 29–30. In SL(2,ℝ) it is the full preimage of the
paper's G(q) ⊂ PSL(2,ℝ) (it contains S² = −1).

Defining locus: `B1-PUB.md` (5.2) l. 1411, §1 l. 29–30 · served pdf sha256 prefix
`e08954fc`. -/
noncomputable def heckeGroup (q : ℕ) : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℝ) :=
  Subgroup.closure {heckeS, heckeT q}

/-- U = R = TS, the elliptic generator of G(q), of order q: (5.16) l. 1541, Cor 4.10 l. 1349.

Defining locus: `B1-PUB.md` (5.16) l. 1540–1541, Cor 4.10 l. 1349, Thm 8.10 l. 2905–2906 ·
served pdf sha256 prefix `e08954fc`. -/
noncomputable def heckeU (q : ℕ) : Matrix.SpecialLinearGroup (Fin 2) ℝ := heckeT q * heckeS

/-! ### Hecke-group helpers (Solution-only) -/

lemma rlz_heckeU_coe (q : ℕ) :
    ((heckeU q : Matrix.SpecialLinearGroup (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) =
      !![heckeLambda q, -1; 1, 0] := by
  rw [heckeU, Matrix.SpecialLinearGroup.coe_mul]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [heckeT, heckeS, Matrix.mul_apply, Fin.sum_univ_two]

lemma rlz_heckeU_trace (q : ℕ) :
    Matrix.trace ((heckeU q : Matrix.SpecialLinearGroup (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) =
      2 * Real.cos (Real.pi / q) := by
  rw [rlz_heckeU_coe, Matrix.trace_fin_two]
  simp [heckeLambda]

lemma rlz_heckeU_mem (q : ℕ) : heckeU q ∈ heckeGroup q :=
  Subgroup.mul_mem _ (Subgroup.subset_closure (by simp)) (Subgroup.subset_closure (by simp))

lemma rlz_heckeU_pow_trace (q k : ℕ) :
    Matrix.trace ((heckeU q ^ k : Matrix.SpecialLinearGroup (Fin 2) ℝ) :
      Matrix (Fin 2) (Fin 2) ℝ) = 2 * Real.cos (k * (Real.pi / q)) := by
  rw [Matrix.SpecialLinearGroup.coe_pow]
  exact (rlz_trace_pow _ (Matrix.SpecialLinearGroup.det_coe _) (Real.pi / q)
    (rlz_heckeU_trace q) k).1

/-- RA-091b — Thm 8.10 "Moreover", (8.27): for m ≥ 3 and 1 ≤ k < m, U^k lies in G(m) and has
trace 2 cos(kπ/m).

L:RA-091b · §8.6, Theorem 8.10 (Moreover), (8.27) · `B1-PUB.md` l. 2894–2922 (Moreover
l. 2904–2906; (8.27) l. 2918) · served pdf p. 69, sha256 prefix `e08954fc`. -/
theorem ra_091b_powers (m : ℕ) (hm : 3 ≤ m) (k : ℕ) (hk : 1 ≤ k) (hkm : k < m) :
    heckeU m ^ k ∈ heckeGroup m ∧
      Matrix.trace ((heckeU m ^ k : Matrix.SpecialLinearGroup (Fin 2) ℝ) :
        Matrix (Fin 2) (Fin 2) ℝ) = 2 * Real.cos (k * Real.pi / m) := by
  refine ⟨Subgroup.pow_mem _ (rlz_heckeU_mem m) k, ?_⟩
  rw [rlz_heckeU_pow_trace]
  congr 1
  rw [mul_div_assoc]

/-- RA-091b — U is the elliptic generator of order m, (5.16): U^m = −1 and U^k ≠ ±1 for
1 ≤ k < m (order m in PSL(2,ℝ)).

L:RA-091b · §8.6, Theorem 8.10 (Moreover); (5.16) · `B1-PUB.md` l. 2894–2922 (Moreover
l. 2904–2906; (5.16) l. 1540–1541) · served pdf p. 69, sha256 prefix `e08954fc`. -/
theorem ra_091b_U_order (m : ℕ) (hm : 3 ≤ m) :
    ((heckeU m ^ m : Matrix.SpecialLinearGroup (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) = -1 ∧
      ∀ k : ℕ, 1 ≤ k → k < m →
        ((heckeU m ^ k : Matrix.SpecialLinearGroup (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) ≠ 1 ∧
          ((heckeU m ^ k : Matrix.SpecialLinearGroup (Fin 2) ℝ) :
            Matrix (Fin 2) (Fin 2) ℝ) ≠ -1 := by
  have hm0 : (0 : ℝ) < m := by
    have : (3 : ℝ) ≤ m := by exact_mod_cast hm
    linarith
  have hθ0 : 0 < Real.pi / m := div_pos Real.pi_pos hm0
  have hθπ : Real.pi / m < Real.pi := by
    rw [div_lt_iff₀ hm0]
    have : (3 : ℝ) ≤ m := by exact_mod_cast hm
    nlinarith [Real.pi_pos]
  have hsin : Real.sin (Real.pi / m) ≠ 0 :=
    (Real.sin_pos_of_pos_of_lt_pi hθ0 hθπ).ne'
  constructor
  · obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
    have hmul : ((n + 1 : ℕ) : ℝ) * (Real.pi / ((n + 1 : ℕ) : ℝ)) = Real.pi := by
      field_simp
    rw [Matrix.SpecialLinearGroup.coe_pow,
      rlz_pow_scalar _ (Matrix.SpecialLinearGroup.det_coe _) (Real.pi / ((n + 1 : ℕ) : ℝ))
        (rlz_heckeU_trace _) hsin n (by rw [hmul]; exact Real.sin_pi), hmul, Real.cos_pi]
    simp
  · intro k hk hkm
    have htr := rlz_heckeU_pow_trace m k
    have hk0 : (0 : ℝ) < k := by exact_mod_cast hk
    have hkm' : (k : ℝ) < m := by exact_mod_cast hkm
    have hx0 : 0 < (k : ℝ) * (Real.pi / m) := mul_pos hk0 hθ0
    have hxπ : (k : ℝ) * (Real.pi / m) < Real.pi := by
      rw [mul_div_assoc', div_lt_iff₀ hm0]
      nlinarith [Real.pi_pos]
    have hc1 : Real.cos ((k : ℝ) * (Real.pi / m)) < 1 := by
      have := Real.cos_lt_cos_of_nonneg_of_le_pi le_rfl hxπ.le hx0
      rwa [Real.cos_zero] at this
    have hc2 : -1 < Real.cos ((k : ℝ) * (Real.pi / m)) := by
      have := Real.cos_lt_cos_of_nonneg_of_le_pi hx0.le le_rfl hxπ
      rwa [Real.cos_pi] at this
    constructor
    · intro h
      rw [h, Matrix.trace_one] at htr
      norm_num at htr
      linarith
    · intro h
      rw [h, Matrix.trace_neg, Matrix.trace_one] at htr
      norm_num at htr
      linarith

/-- RA-091b — Thm 8.10 "Moreover", last clause: the one value 2 cos(π/2) = 0 of m = 2 is the
trace of S, and S lies in every G(q).

L:RA-091b · §8.6, Theorem 8.10 (Moreover) · `B1-PUB.md` l. 2894–2922 (Moreover
l. 2904–2906) · served pdf p. 69, sha256 prefix `e08954fc`. -/
theorem ra_091b_S (q : ℕ) (hq : 3 ≤ q) :
    heckeS ∈ heckeGroup q ∧
      Matrix.trace (heckeS : Matrix (Fin 2) (Fin 2) ℝ) = 2 * Real.cos (1 * Real.pi / 2) := by
  refine ⟨Subgroup.subset_closure (by simp), ?_⟩
  rw [one_mul, Real.cos_pi_div_two]
  simp [heckeS, Matrix.trace_fin_two]

/-- RA-091b — Thm 8.10 "Moreover", head clause: every value t, |t| < 2, of the form (8.26)
(m ≥ 1, RC-11) is realized (up to sign) inside some Hecke group G(q), q ≥ 3.

L:RA-091b · §8.6, Theorem 8.10 (Moreover), (8.26) · `B1-PUB.md` l. 2894–2922 (Moreover
l. 2904–2906) · served pdf p. 69, sha256 prefix `e08954fc`. -/
theorem ra_091b_family (t : ℝ) (ht : |t| < 2)
    (h : ∃ k m : ℤ, 1 ≤ m ∧ t = 2 * Real.cos (k * Real.pi / m)) :
    ∃ q : ℕ, 3 ≤ q ∧ ∃ g ∈ heckeGroup q,
      Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = t ∨
        Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -t := by
  obtain ⟨k, m, hm, rfl⟩ := h
  obtain ⟨m', rfl⟩ := Int.eq_ofNat_of_zero_le (by omega : (0 : ℤ) ≤ m)
  have hm' : 1 ≤ m' := by omega
  have hm0 : (m' : ℝ) ≠ 0 := by positivity
  have h8 : (8 * (m' : ℤ)) ≠ 0 := by omega
  set d := 4 * k / (8 * (m' : ℤ)) with hd
  have hr : 0 ≤ 4 * k % (8 * (m' : ℤ)) := Int.emod_nonneg _ h8
  set j := (4 * k % (8 * (m' : ℤ))).toNat with hj
  have hjz : ((j : ℕ) : ℤ) = 4 * k - 8 * m' * d := by
    rw [hj, Int.toNat_of_nonneg hr]
    have := Int.mul_ediv_add_emod (4 * k) (8 * (m' : ℤ))
    rw [← hd] at this
    linarith
  have hjr : ((j : ℕ) : ℝ) = 4 * k - 8 * m' * d := by
    have := congrArg (fun z : ℤ => (z : ℝ)) hjz
    push_cast at this
    exact this
  refine ⟨4 * m', by omega, heckeU (4 * m') ^ j, Subgroup.pow_mem _ (rlz_heckeU_mem _) _,
    Or.inl ?_⟩
  rw [rlz_heckeU_pow_trace, hjr]
  congr 1
  push_cast
  rw [show ((4 : ℝ) * k - 8 * m' * d) * (Real.pi / (4 * m')) =
      k * Real.pi / m' - d * (2 * Real.pi) by field_simp; ring]
  exact Real.cos_sub_int_mul_two_pi _ _

/-! ## L:RA-092 — Corollary 8.11 (the elliptic interval is almost entirely unrealized) -/

/-- RA-092 — Cor 8.11, first sentence: all but countably many points of (−2, 2) are
universally unrealized — the points of (−2, 2) realized (up to sign) in some discrete
subgroup of SL(2,ℝ) form a countable set.

L:RA-092 · §8.6, Corollary 8.11 · `B1-PUB.md` l. 2924–2935 (statement l. 2924–2927; the
coinage l. 2897–2899) · served pdf p. 70, sha256 prefix `e08954fc`. -/
theorem ra_092_cocountable :
    (Set.Ioo (-2 : ℝ) 2 ∩
      {t : ℝ | ∃ H : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℝ), DiscreteTopology H ∧
        ∃ g ∈ H, Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = t ∨
          Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -t}).Countable := by
  apply (Set.countable_range (fun p : ℤ × ℤ => 2 * Real.cos (p.1 * Real.pi / p.2))).mono
  rintro t ⟨ht, H, hH, g, hg, htr⟩
  have ht' : |t| < 2 := abs_lt.mpr ⟨ht.1, ht.2⟩
  obtain ⟨k, m, -, hkm⟩ := (ra_091a_elliptic_criterion t ht').mp ⟨H, hH, g, hg, htr⟩
  exact ⟨(k, m), hkm.symm⟩

/-- RA-092 — Cor 8.11, second sentence: a rational t with |t| < 2 other than 0, ±1 is
universally unrealized.

L:RA-092 · §8.6, Corollary 8.11 · `B1-PUB.md` l. 2924–2935 (statement l. 2924–2927) · served
pdf p. 70, sha256 prefix `e08954fc`. -/
theorem ra_092_rational (r : ℚ) (hr : |(r : ℝ)| < 2) (h0 : r ≠ 0) (h1 : r ≠ 1)
    (h2 : r ≠ -1) :
    ¬ ∃ H : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℝ), DiscreteTopology H ∧
        ∃ g ∈ H, Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = r ∨
          Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -r := by
  rintro ⟨H, hH, g, hg, htr⟩
  obtain ⟨k, m, hm, hkm⟩ := (ra_091a_elliptic_criterion r hr).mp ⟨H, hH, g, hg, htr⟩
  have hm0 : (m : ℝ) ≠ 0 := by exact_mod_cast (by omega : m ≠ 0)
  have hθ : ∃ q : ℚ, (k : ℝ) * Real.pi / m = q * Real.pi :=
    ⟨(k : ℚ) / m, by push_cast; field_simp⟩
  have hc : ∃ q : ℚ, Real.cos (k * Real.pi / m) = q := ⟨r / 2, by push_cast; linarith⟩
  have hn := niven hθ hc
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hn
  have hr2 := abs_lt.mp hr
  rcases hn with h | h | h | h | h <;> rw [h] at hkm
  · linarith [hr2.1]
  · exact h2 (by exact_mod_cast (by linarith : (r : ℝ) = -1))
  · exact h0 (by exact_mod_cast (by linarith : (r : ℝ) = 0))
  · exact h1 (by exact_mod_cast (by linarith : (r : ℝ) = 1))
  · linarith [hr2.2]

/-- RA-092 — Cor 8.11, the reason it cites [11]: the rational values of 2 cos(rπ), r ∈ ℚ,
are exactly 0, ±1, ±2.

L:RA-092 · §8.6, Corollary 8.11 · `B1-PUB.md` l. 2924–2935 (statement l. 2924–2927) · served
pdf p. 70, sha256 prefix `e08954fc`. -/
theorem ra_092_niven_values :
    {x : ℚ | ∃ r : ℚ, 2 * Real.cos (r * Real.pi) = x} = {0, 1, -1, 2, -2} := by
  ext x
  simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · rintro ⟨r, hr⟩
    have hn := niven ⟨r, rfl⟩ ⟨x / 2, by push_cast; linarith⟩
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hn
    rcases hn with h | h | h | h | h <;> rw [h] at hr
    · right; right; right; right; exact_mod_cast (by linarith : (x : ℝ) = -2)
    · right; right; left; exact_mod_cast (by linarith : (x : ℝ) = -1)
    · left; exact_mod_cast (by linarith : (x : ℝ) = 0)
    · right; left; exact_mod_cast (by linarith : (x : ℝ) = 1)
    · right; right; right; left; exact_mod_cast (by linarith : (x : ℝ) = 2)
  · rintro (rfl | rfl | rfl | rfl | rfl)
    · refine ⟨1 / 2, ?_⟩
      push_cast
      rw [show (1 / 2 : ℝ) * Real.pi = Real.pi / 2 by ring, Real.cos_pi_div_two]
      norm_num
    · refine ⟨1 / 3, ?_⟩
      push_cast
      rw [show (1 / 3 : ℝ) * Real.pi = Real.pi / 3 by ring, Real.cos_pi_div_three]
      norm_num
    · refine ⟨2 / 3, ?_⟩
      push_cast
      rw [show (2 / 3 : ℝ) * Real.pi = Real.pi - Real.pi / 3 by ring, Real.cos_pi_sub,
        Real.cos_pi_div_three]
      norm_num
    · refine ⟨0, ?_⟩
      push_cast
      simp
    · refine ⟨1, ?_⟩
      push_cast
      simp

/-! ## L:RA-093 — Theorem 8.12 (no hyperbolic trace is universally unrealized) -/

/-- RA-093 — Thm 8.12: for every real t > 2 some discrete subgroup of SL(2,ℝ) contains an
element of trace t (up to sign).

L:RA-093 · §8.6, Theorem 8.12 · `B1-PUB.md` l. 2937–2963 (statement l. 2940–2941) · served
pdf p. 70, sha256 prefix `e08954fc`. -/
theorem ra_093_hyperbolic (t : ℝ) (ht : 2 < t) :
    ∃ H : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℝ), DiscreteTopology H ∧
      ∃ g ∈ H, Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = t ∨
        Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -t := by
  let A : Matrix.SpecialLinearGroup (Fin 2) ℝ :=
    ⟨!![t, -1; 1, 0], by simp [Matrix.det_fin_two_of]⟩
  have hA : Matrix.trace (A : Matrix (Fin 2) (Fin 2) ℝ) = t := by
    simp [A, Matrix.trace_fin_two]
  refine ⟨Subgroup.zpowers A, rlz_hyp_discrete A ?_, A, Subgroup.mem_zpowers A, Or.inl hA⟩
  rw [hA, abs_of_pos (by linarith)]
  exact ht

/-- RA-093 — Thm 8.12, the printed witness (8.28) and Step 2: for any hyperbolic A the
translation length 2 arcosh(|tr A|/2) is positive and the cyclic group ⟨A⟩ is discrete.

L:RA-093 · §8.6, Theorem 8.12, (8.28)–(8.29) · `B1-PUB.md` l. 2937–2963 (Steps 1–2
l. 2945–2956) · served pdf p. 70, sha256 prefix `e08954fc`. -/
theorem ra_093_witness (A : Matrix.SpecialLinearGroup (Fin 2) ℝ)
    (hA : 2 < |Matrix.trace (A : Matrix (Fin 2) (Fin 2) ℝ)|) :
    0 < 2 * Real.arcosh (|Matrix.trace (A : Matrix (Fin 2) (Fin 2) ℝ)| / 2) ∧
      DiscreteTopology (Subgroup.zpowers A) := by
  refine ⟨?_, rlz_hyp_discrete A hA⟩
  have := Real.arcosh_pos (by linarith : (1 : ℝ) <
    |Matrix.trace (A : Matrix (Fin 2) (Fin 2) ℝ)| / 2)
  linarith

end RootAtlas.Realization
