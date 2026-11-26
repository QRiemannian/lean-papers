import Mathlib

/-!
# Unit RootAtlas.CorrectedRemarks (`RootAtlas/CorrectedRemarks`) — proofs

Paper: *The Root Atlas of the Modular Neighborhood*, in its corrected edition (served pdf prefix
`cd949595`; corrected source `Orchestrator/Papers/B1/draft/B1-PUB.md`, prefix `4d107d33`; line
numbers are lines of that source).

This module imports Mathlib only, opens the same namespace as the Challenge, restates its six
definitions byte-identically, and proves its seven theorems under the identical names and
statements. Specs: `specs/RA-046-rem-ce.md` §5, `specs/RA-050a-attr-ce.md` §5,
`specs/RA-085a-exact-ce.md` §5. Open theorems: none.
-/

open scoped goldenRatio MatrixGroups UpperHalfPlane

namespace RootAtlas.CorrectedRemarks

/-! ## Definitions (restated; bodies byte-identical to the neighbours') -/

/-- Θ(G), the realized trace set, up to sign.
Defining locus (corrected `B1-PUB.md`, `4d107d33`): §1.5 l. 282–284.
Spec `specs/RA-046-rem-ce.md` §3; body byte-identical to `RootAtlas.EvenStages.realizedTraceSet`
(`RootAtlas/EvenStages/Challenge.lean` l. 50–52). -/
def realizedTraceSet (G : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℝ)) : Set ℝ :=
  {t | ∃ g ∈ G, Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = t ∨
    Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -t}

/-- The real `2 × 2` matrices, the ambient of the matrices of (5.2).
Defining locus (corrected `B1-PUB.md`, `4d107d33`): (5.2) l. 1416–1420.
Spec `specs/RA-050a-attr-ce.md` §3; body byte-identical to `RootAtlas.Golden.RMat`
(`RootAtlas/Golden/Challenge.lean` l. 47). -/
abbrev RMat := Matrix (Fin 2) (Fin 2) ℝ

/-- `S = [[0, −1], [1, 0]]`.
Defining locus (corrected `B1-PUB.md`, `4d107d33`): (5.2) l. 1418.
Spec `specs/RA-050a-attr-ce.md` §3; body byte-identical to `RootAtlas.Golden.S`
(`RootAtlas/Golden/Challenge.lean` l. 50). -/
noncomputable def S : RMat := !![0, -1; 1, 0]

/-- `T = [[1, λ₅], [0, 1]]`, `λ₅ = φ`.
Defining locus (corrected `B1-PUB.md`, `4d107d33`): (5.2) l. 1419, with (5.15) l. 1540.
Spec `specs/RA-050a-attr-ce.md` §3; body byte-identical to `RootAtlas.Golden.T`
(`RootAtlas/Golden/Challenge.lean` l. 53). -/
noncomputable def T : RMat := !![1, φ; 0, 1]

/-- `R = T S`.
Defining locus (corrected `B1-PUB.md`, `4d107d33`): (5.16) l. 1548.
Spec `specs/RA-050a-attr-ce.md` §3; body byte-identical to `RootAtlas.Golden.R`
(`RootAtlas/Golden/Challenge.lean` l. 56). -/
noncomputable def R : RMat := T * S

/-- The word `W = R^{a₁} S ⋯ R^{a_k} S`; its class is the cyclic word `(a₁, …, a_k)` of syllable
count `k`.
Defining locus (corrected `B1-PUB.md`, `4d107d33`): (5.17) l. 1552; the cyclic word l. 1554–1555.
Spec `specs/RA-050a-attr-ce.md` §3; body byte-identical to `RootAtlas.Golden.word`
(`RootAtlas/Golden/Challenge.lean` l. 69). -/
noncomputable def word (w : List ℕ) : RMat := (w.map fun a => R ^ a * S).prod

/-! ## RA-046-rem-ce -/

/-- Helper: an element of `Γ0(2)` has even integer trace (`c` even forces `a d` odd). -/
theorem crm_gamma0_two_even {γ : SL(2, ℤ)} (hγ : γ ∈ CongruenceSubgroup.Gamma0 2) :
    Even ((γ : Matrix (Fin 2) (Fin 2) ℤ) 0 0 + (γ : Matrix (Fin 2) (Fin 2) ℤ) 1 1) := by
  rw [CongruenceSubgroup.Gamma0_mem] at hγ
  have hc : (2 : ℤ) ∣ (γ : Matrix (Fin 2) (Fin 2) ℤ) 1 0 :=
    (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).1 hγ
  have hdet := γ.det_coe
  rw [Matrix.det_fin_two] at hdet
  obtain ⟨k, hk⟩ := hc
  rw [hk] at hdet
  have hodd : Odd ((γ : Matrix (Fin 2) (Fin 2) ℤ) 0 0 * (γ : Matrix (Fin 2) (Fin 2) ℤ) 1 1) :=
    ⟨(γ : Matrix (Fin 2) (Fin 2) ℤ) 0 1 * k, by linear_combination hdet⟩
  obtain ⟨ha, hd⟩ := Int.odd_mul.1 hodd
  exact ha.add_odd hd

/-- Helper: the trace of the image of `γ ∈ SL(2, ℤ)` in `SL(2, ℝ)` is the cast of its trace. -/
theorem crm_map_trace (γ : SL(2, ℤ)) :
    Matrix.trace ((Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ) γ :
      Matrix.SpecialLinearGroup (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) =
      (((γ : Matrix (Fin 2) (Fin 2) ℤ) 0 0 + (γ : Matrix (Fin 2) (Fin 2) ℤ) 1 1 : ℤ) : ℝ) := by
  rw [Matrix.trace_fin_two]
  simp

/-- Helper: every trace of `Γ0(2)` (up to sign) above 2 is at least 4 (the traces are even). -/
theorem crm_gamma0_two_ge_four :
    ∀ t ∈ realizedTraceSet ((CongruenceSubgroup.Gamma0 2).map
        (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ))), 2 < t → 4 ≤ t := by
  rintro t ⟨g, hg, ht⟩ h2
  obtain ⟨γ, hγ, rfl⟩ := Subgroup.mem_map.1 hg
  obtain ⟨m, hm⟩ := crm_gamma0_two_even hγ
  rw [crm_map_trace, hm] at ht
  push_cast at ht
  rcases ht with h | h
  · have h1 : (1 : ℝ) < m := by linarith
    have h1' : (1 : ℤ) < m := by exact_mod_cast h1
    have h2' : (2 : ℝ) ≤ m := by exact_mod_cast (show (2 : ℤ) ≤ m by omega)
    linarith
  · have h1 : (m : ℝ) < -1 := by linarith
    have h1' : m < (-1 : ℤ) := by exact_mod_cast h1
    have h2' : (m : ℝ) ≤ -2 := by exact_mod_cast (show m ≤ (-2 : ℤ) by omega)
    linarith

/-- RA-046-rem-ce — Rem 5.4 at `p = 2`, corrected B1-PUB l. 1521 (the trace set of `Γ0(2)`, the
integer side, up to sign): every trace above 2 is at least 3.
Spec `specs/RA-046-rem-ce.md` §5. -/
theorem ra_046_rem_ce_int_side_ge_three :
    ∀ t ∈ realizedTraceSet ((CongruenceSubgroup.Gamma0 2).map
        (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ))), 2 < t → 3 ≤ t := by
  rintro t ⟨g, hg, ht⟩ h2
  obtain ⟨γ, -, rfl⟩ := Subgroup.mem_map.1 hg
  rw [crm_map_trace] at ht
  set n : ℤ := (γ : Matrix (Fin 2) (Fin 2) ℤ) 0 0 + (γ : Matrix (Fin 2) (Fin 2) ℤ) 1 1
  rcases ht with h | h
  · have h1 : (2 : ℤ) < n := by exact_mod_cast (show (2 : ℝ) < n by linarith)
    have h3 : (3 : ℝ) ≤ n := by exact_mod_cast (show (3 : ℤ) ≤ n by omega)
    linarith
  · have h1 : n < (-2 : ℤ) := by exact_mod_cast (show (n : ℝ) < -2 by linarith)
    have h3 : (n : ℝ) ≤ -3 := by exact_mod_cast (show n ≤ (-3 : ℤ) by omega)
    linarith

/-- RA-046-rem-ce — Rem 5.4 at `p = 2`, corrected B1-PUB l. 1521–1523 (real numbers): `3 > 2√2`,
the size margin `3 − 2√2` is positive, and `4 − 2√2` is wider.
Spec `specs/RA-046-rem-ce.md` §5. -/
theorem ra_046_rem_ce_p2_reals :
    2 * Real.sqrt 2 < 3 ∧ 0 < 3 - 2 * Real.sqrt 2 ∧ 3 - 2 * Real.sqrt 2 < 4 - 2 * Real.sqrt 2 := by
  have h := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  have h0 := Real.sqrt_nonneg 2
  have h1 : 2 * Real.sqrt 2 < 3 := by nlinarith
  exact ⟨h1, by linarith, by linarith⟩

/-- RA-046-rem-ce — Rem 5.4 at `p = 2`, corrected B1-PUB l. 1522–1524 (the trace set of `Γ0(2)`,
up to sign): every trace above 2 is at least 4. Spec `specs/RA-046-rem-ce.md` §5. -/
theorem ra_046_rem_ce_parity_margin :
    ∀ t ∈ realizedTraceSet ((CongruenceSubgroup.Gamma0 2).map
        (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ))), 2 < t → 4 ≤ t :=
  crm_gamma0_two_ge_four

/-- RA-046-rem-ce — Rem 5.4 at `p = 3`, corrected B1-PUB l. 1525 (real numbers): `3 < 2√3`.
Spec `specs/RA-046-rem-ce.md` §5. -/
theorem ra_046_rem_ce_p3_real : (3 : ℝ) < 2 * Real.sqrt 3 := by
  have h := Real.sq_sqrt (show (0 : ℝ) ≤ 3 by norm_num)
  have h0 := Real.sqrt_nonneg 3
  nlinarith

/-! ## RA-050a-attr-ce -/

/-- Helper: `R = [[φ, −1], [1, 0]]`. -/
theorem crm_R : R = !![φ, -1; 1, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [R, T, S, Matrix.mul_apply, Fin.sum_univ_two]

/-- Helper: `R S = [[−1, −φ], [0, −1]]`. -/
theorem crm_RS : R ^ 1 * S = !![-1, -φ; 0, -1] := by
  rw [pow_one, crm_R]
  ext i j; fin_cases i <;> fin_cases j <;> simp [S, Matrix.mul_apply, Fin.sum_univ_two]

/-- Helper: `R⁴ S = [[−1, 0], [−φ, −1]]` (`φ² = φ + 1`). -/
theorem crm_R4S : R ^ 4 * S = !![-1, 0; -φ, -1] := by
  have h2 : R ^ 2 = !![φ, -φ; φ, -1] := by
    rw [sq, crm_R]
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
    linear_combination Real.goldenRatio_sq
  have h4 : R ^ 4 = !![0, -1; 1, -φ] := by
    rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, h2, sq]
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;>
      first
        | linear_combination Real.goldenRatio_sq
        | linear_combination -Real.goldenRatio_sq
  rw [h4]
  ext i j; fin_cases i <;> fin_cases j <;> simp [S, Matrix.mul_apply, Fin.sum_univ_two]

/-- Helper: the constant word `(a^k)` is `(R^a S)^k`. -/
theorem crm_word_rep (a k : ℕ) : word (List.replicate k a) = (R ^ a * S) ^ k := by
  simp [word, List.map_replicate, List.prod_replicate]

/-- Helper: `[[−1, −φ], [0, −1]]^k = (−1)^k [[1, kφ], [0, 1]]`. -/
theorem crm_powA (k : ℕ) : (!![-1, -φ; 0, -1] : RMat) ^ k =
    !![(-1) ^ k, (-1) ^ k * (k * φ); 0, (-1) ^ k] := by
  induction k with
  | zero => ext i j; fin_cases i <;> fin_cases j <;> simp
  | succ k ih =>
    rw [pow_succ, ih]
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two, pow_succ]
    ring

/-- Helper: `[[−1, 0], [−φ, −1]]^k = (−1)^k [[1, 0], [kφ, 1]]`. -/
theorem crm_powB (k : ℕ) : (!![-1, 0; -φ, -1] : RMat) ^ k =
    !![(-1) ^ k, 0; (-1) ^ k * (k * φ), (-1) ^ k] := by
  induction k with
  | zero => ext i j; fin_cases i <;> fin_cases j <;> simp
  | succ k ih =>
    rw [pow_succ, ih]
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two, pow_succ]
    ring

/-- Helper: for `a ∈ {1, 4}` and `k ≥ 1`, the constant word `(a^k)` has trace `2 (−1)^k` and is
neither `1` nor `−1` (an off-diagonal entry is `(−1)^k k φ ≠ 0`). -/
theorem crm_const_word (a : ℕ) (ha : a ∈ ({1, 4} : Finset ℕ)) (k : ℕ) (hk : 1 ≤ k) :
    (word (List.replicate k a)).trace = 2 * (-1) ^ k ∧
      word (List.replicate k a) ≠ 1 ∧ word (List.replicate k a) ≠ -1 := by
  have hk0 : (k : ℝ) ≠ 0 := by exact_mod_cast (show k ≠ 0 by omega)
  have hs : ((-1 : ℝ) ^ k) ≠ 0 := pow_ne_zero _ (by norm_num)
  have hoff : (-1 : ℝ) ^ k * (k * φ) ≠ 0 :=
    mul_ne_zero hs (mul_ne_zero hk0 Real.goldenRatio_ne_zero)
  simp only [Finset.mem_insert, Finset.mem_singleton] at ha
  rcases ha with rfl | rfl
  · rw [crm_word_rep, crm_RS, crm_powA]
    refine ⟨?_, ?_, ?_⟩
    · rw [Matrix.trace_fin_two]; simp; ring
    · intro h
      have e := congrFun (congrFun h 0) 1
      exact hoff (by simpa using e)
    · intro h
      have e := congrFun (congrFun h 0) 1
      exact hoff (by simpa using e)
  · rw [crm_word_rep, crm_R4S, crm_powB]
    refine ⟨?_, ?_, ?_⟩
    · rw [Matrix.trace_fin_two]; simp; ring
    · intro h
      have e := congrFun (congrFun h 1) 0
      exact hoff (by simpa using e)
    · intro h
      have e := congrFun (congrFun h 1) 0
      exact hoff (by simpa using e)

/-- Helper: `|2 (−1)^k| = 2` and `2 (−1)^k ∈ {2, −2}`. -/
theorem crm_two_sign (k : ℕ) :
    |(2 : ℝ) * (-1) ^ k| = 2 ∧ ((2 : ℝ) * (-1) ^ k = 2 ∨ (2 : ℝ) * (-1) ^ k = -2) := by
  rcases neg_one_pow_eq_or ℝ k with h | h <;> rw [h] <;> norm_num

/-- RA-050a-attr-ce — Rem 5.7, corrected B1-PUB l. 1646: `±2` are the traces of the parabolic
constant words `(1^k)`, `(4^k)` at the census depth `1 ≤ k ≤ 12` — the set of their traces is
`{2, −2}`, sign-distinguished — and each is parabolic (`|tr| = 2`, not `±1`; l. 1159–1160).
Spec `specs/RA-050a-attr-ce.md` §5. -/
theorem ra_050a_attr_ce_constant_words :
    {t : ℝ | ∃ a ∈ ({1, 4} : Finset ℕ), ∃ k ∈ Finset.Icc 1 12,
        (word (List.replicate k a)).trace = t} = {2, -2} ∧
      ∀ a ∈ ({1, 4} : Finset ℕ), ∀ k ∈ Finset.Icc 1 12,
        |(word (List.replicate k a)).trace| = 2 ∧
          word (List.replicate k a) ≠ 1 ∧ word (List.replicate k a) ≠ -1 := by
  refine ⟨?_, fun a ha k hk => ?_⟩
  · ext t
    simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
    constructor
    · rintro ⟨a, ha, k, hk, rfl⟩
      rw [(crm_const_word a ha k (Finset.mem_Icc.1 hk).1).1]
      exact (crm_two_sign k).2
    · rintro (rfl | rfl)
      · refine ⟨1, by simp, 2, by simp, ?_⟩
        rw [(crm_const_word 1 (by simp) 2 (by norm_num)).1]; norm_num
      · refine ⟨1, by simp, 1, by simp, ?_⟩
        rw [(crm_const_word 1 (by simp) 1 (by norm_num)).1]; norm_num
  · obtain ⟨h1, h2, h3⟩ := crm_const_word a ha k (Finset.mem_Icc.1 hk).1
    exact ⟨by rw [h1]; exact (crm_two_sign k).1, h2, h3⟩

/-- RA-050a-attr-ce — Rem 5.7, corrected B1-PUB l. 1645: `S`, of trace `0`, is elliptic
(`|tr| < 2`, not `±1`; l. 1159–1160). Spec `specs/RA-050a-attr-ce.md` §5. -/
theorem ra_050a_attr_ce_elliptic_S : |S.trace| < 2 ∧ S ≠ 1 ∧ S ≠ -1 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [Matrix.trace_fin_two]; simp [S]
  · intro h
    have e := congrFun (congrFun h 0) 0
    simp [S] at e
  · intro h
    have e := congrFun (congrFun h 0) 0
    simp [S] at e

/-! ## RA-085a-exact-ce -/

/-- RA-085a-exact-ce — §7, corrected B1-PUB l. 2606: at `t = 4φ`, `t^σ = 2 − 2√5` exactly, with
`t^σ = x + yψ` for `t = x + yφ`, `x, y ∈ ℤ` (the second real place of `K = ℚ(√5)`, l. 2587).
Spec `specs/RA-085a-exact-ce.md` §5. -/
theorem ra_085a_exact_ce_four_phi :
    (∃ x y : ℤ, (x : ℝ) + y * φ = 4 * φ) ∧
      ∀ x y : ℤ, (x : ℝ) + y * φ = 4 * φ → (x : ℝ) + y * ψ = 2 - 2 * Real.sqrt 5 := by
  refine ⟨⟨0, 4, by push_cast; ring⟩, fun x y h => ?_⟩
  have hy : y = 4 := by
    by_contra hy
    have hne : ((4 : ℝ) - y) ≠ 0 := by
      intro h0
      apply hy
      exact_mod_cast (show (y : ℝ) = 4 by linarith)
    have hq : φ = ((x : ℤ) : ℝ) / ((4 - y : ℤ) : ℝ) := by
      push_cast
      rw [eq_div_iff hne]
      linear_combination -h
    exact Real.goldenRatio_irrational.ne_rational x (4 - y) hq
  subst hy
  have hx : (x : ℝ) = 0 := by push_cast at h; linarith
  rw [hx]
  push_cast
  rw [Real.goldenConj]
  ring

end RootAtlas.CorrectedRemarks
