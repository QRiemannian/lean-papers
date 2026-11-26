import Mathlib

/-!
# Unit RootAtlas.Descent (`RootAtlas/Descent`) — proofs

Proofs of the legs RA-025, RA-026 and RA-028 of the paper *The Root Atlas of the Modular
Neighborhood*: Theorem 3.6(a)/(b) and Remark 3.8, §3.3. Served PDF sha256 prefix `e08954fc`;
served source `B1-PUB.md` prefix `4467dd95`. This unit is PROVED BEYOND THE AGREED SCOPE where it
lands.

The fourteen definitions below are restated byte-identically from `Challenge.lean`; this file
imports Mathlib only. Helper lemmas carry the prefix `ds_`.

Status of the ten theorems in this file (seat L, proofs part 1, the closing part):
* PROVED (all ten, by the printed route): `ra_025_attach`, `ra_025_transport`,
  `ra_025_class_invariant`, `ra_025_necessity`, `ra_026_sufficiency`, `ra_028_level`,
  `ra_028_lists`, `ra_028_all_descend`, `ra_028_some_fails`, `ra_028_some_descends`.
* OPEN: none. NOT YET: none.
-/

open scoped MatrixGroups

namespace RootAtlas.Descent

/-- Γ0(p) inside SL(2, ℝ). Restated from `RootAtlas/Floors/Challenge.lean:46`.
Defining locus: §3.1, `B1-PUB.md` l. 726. Spec `specs/RA-025.md` §3. -/
noncomputable def gamma0R (p : ℕ) : Subgroup SL(2, ℝ) :=
  (CongruenceSubgroup.Gamma0 p).map (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ))

/-- The Fricke involution w_p = (1/√p)[[0, −1], [p, 0]], (3.1). Restated from Floors l. 53.
Defining locus: (3.1), `B1-PUB.md` l. 729. Spec `specs/RA-025.md` §3. -/
noncomputable def wMat (p : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
  (Real.sqrt p)⁻¹ • !![0, -1; (p : ℝ), 0]

/-- The Fricke coset Γ0(p) w_p, l. 735. Restated from Floors l. 66.
Defining locus: §3.1, `B1-PUB.md` l. 735. Spec `specs/RA-025.md` §3. -/
noncomputable def frickeCoset (p : ℕ) : Set (Matrix (Fin 2) (Fin 2) ℝ) :=
  {M | ∃ h ∈ gamma0R p, M = (h : Matrix (Fin 2) (Fin 2) ℝ) * wMat p}

/-- An integral binary quadratic form A x² + B x y + C y², the triple (A, B, C).
Defining locus: (3.3), `B1-PUB.md` l. 743–746; Theorem 3.6, l. 857. Spec `specs/RA-025.md` §3. -/
@[ext] structure BinForm where
  A : ℤ
  B : ℤ
  C : ℤ

/-- The discriminant B² − 4AC.
Defining locus: `B1-PUB.md` l. 746–748; (3.24), l. 895. Spec `specs/RA-025.md` §3. -/
def BinForm.disc (q : BinForm) : ℤ := q.B ^ 2 - 4 * q.A * q.C

/-- The content: the gcd of the three coefficients.
Defining locus: `B1-PUB.md` l. 748–749; §1.5, l. 288–289. Spec `specs/RA-025.md` §3. -/
def BinForm.content (q : BinForm) : ℕ := Int.gcd (Int.gcd q.A q.B) q.C

/-- q ∘ g: the form (x, y) ↦ q(αx + βy, γx + δy) for g = [[α, β], [γ, δ]] ∈ SL(2, ℤ).
Defining locus: "class", `B1-PUB.md` l. 748, l. 857; Step 2's transformed form, l. 909–910.
Spec `specs/RA-025.md` §3. -/
def BinForm.comp (q : BinForm) (g : SL(2, ℤ)) : BinForm where
  A := q.A * g 0 0 ^ 2 + q.B * g 0 0 * g 1 0 + q.C * g 1 0 ^ 2
  B := 2 * q.A * g 0 0 * g 0 1 + q.B * (g 0 0 * g 1 1 + g 0 1 * g 1 0) + 2 * q.C * g 1 0 * g 1 1
  C := q.A * g 0 1 ^ 2 + q.B * g 0 1 * g 1 1 + q.C * g 1 1 ^ 2

/-- Proper equivalence: q' = q ∘ g for some g ∈ SL(2, ℤ).
Defining locus: "class", `B1-PUB.md` l. 748, l. 857; proper by Example 3.7's count,
l. 960–968. Spec `specs/RA-025.md` §3. -/
def BinForm.ProperEquiv (q q' : BinForm) : Prop := ∃ g : SL(2, ℤ), q' = q.comp g

/-- The fixed-point form (C, D − A, −B) of M = [[A, B], [C, D]], (3.3).
Defining locus: (3.3), `B1-PUB.md` l. 743–746. Spec `specs/RA-025.md` §3. -/
def fixedForm (M : Matrix (Fin 2) (Fin 2) ℤ) : BinForm := ⟨M 1 0, M 1 1 - M 0 0, -M 0 1⟩

/-- The trace-t matrix attached to q = (A, B, C): [[(t − B)/2, −C], [A, (t + B)/2]].
Defining locus: (3.3) read backwards, `B1-PUB.md` l. 743–749. Spec `specs/RA-025.md` §3. -/
def attach (t : ℤ) (q : BinForm) : Matrix (Fin 2) (Fin 2) ℤ :=
  !![(t - q.B) / 2, -q.C; q.A, (t + q.B) / 2]

/-- The conjugacy class of ±M in PSL(2, ℤ) contains N² for some N in the Fricke coset.
Defining locus: `B1-PUB.md` l. 739–741. Spec `specs/RA-025.md` §3. -/
def ClassDescends (p : ℕ) (M : Matrix (Fin 2) (Fin 2) ℤ) : Prop :=
  ∃ g : SL(2, ℤ), ∃ N ∈ frickeCoset p,
    ((g : Matrix (Fin 2) (Fin 2) ℤ) * M * ((g⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ)).map
        (Int.cast : ℤ → ℝ) = N * N ∨
    ((g : Matrix (Fin 2) (Fin 2) ℤ) * M * ((g⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ)).map
        (Int.cast : ℤ → ℝ) = -(N * N)

/-- The form q of discriminant t² − 4 descends from Γ0(p)⁺: its attached matrix's class does.
Defining locus: `B1-PUB.md` l. 740–741 through (3.3), l. 748–749. Spec `specs/RA-025.md` §3. -/
def Descends (p : ℕ) (t : ℤ) (q : BinForm) : Prop := ClassDescends p (attach t q)

/-- (3.34).
Defining locus: (3.34), `B1-PUB.md` l. 979 (17 traces). Spec `specs/RA-028.md` §3. -/
def tracesN1 : Finset ℕ := {3, 4, 5, 8, 9, 11, 12, 13, 15, 17, 19, 20, 21, 24, 27, 28, 29}

/-- (3.35).
Defining locus: (3.35), `B1-PUB.md` l. 981 (11 traces). Spec `specs/RA-028.md` §3. -/
def tracesN2 : Finset ℕ := {6, 7, 10, 14, 16, 18, 22, 23, 25, 26, 30}


/-! ## Helpers: the forms machinery -/

theorem ds_det (g : SL(2, ℤ)) : g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := by
  have h := g.2
  rw [Matrix.det_fin_two] at h
  exact h

theorem ds_comp_comp (q : BinForm) (g h : SL(2, ℤ)) : (q.comp g).comp h = q.comp (g * h) := by
  ext <;> simp [BinForm.comp, Matrix.SpecialLinearGroup.coe_mul, Matrix.mul_apply,
    Fin.sum_univ_two] <;> ring

theorem ds_comp_one (q : BinForm) : q.comp 1 = q := by
  ext <;> simp [BinForm.comp]

theorem ds_disc_comp (q : BinForm) (g : SL(2, ℤ)) : (q.comp g).disc = q.disc := by
  have hg := ds_det g
  simp only [BinForm.disc, BinForm.comp]
  linear_combination (q.B ^ 2 - 4 * q.A * q.C) * (g 0 0 * g 1 1 - g 0 1 * g 1 0 + 1) * hg

theorem ds_content_dvd (q : BinForm) :
    (q.content : ℤ) ∣ q.A ∧ (q.content : ℤ) ∣ q.B ∧ (q.content : ℤ) ∣ q.C := by
  unfold BinForm.content
  refine ⟨?_, ?_, Int.gcd_dvd_right _ _⟩
  · exact (Int.gcd_dvd_left _ _).trans (Int.gcd_dvd_left _ _)
  · exact (Int.gcd_dvd_left _ _).trans (Int.gcd_dvd_right _ _)

theorem ds_dvd_content (q : BinForm) (k : ℤ) (hA : k ∣ q.A) (hB : k ∣ q.B) (hC : k ∣ q.C) :
    k ∣ (q.content : ℤ) := by
  unfold BinForm.content
  exact Int.dvd_coe_gcd (Int.dvd_coe_gcd hA hB) hC

theorem ds_content_dvd_comp (q : BinForm) (g : SL(2, ℤ)) :
    q.content ∣ (q.comp g).content := by
  obtain ⟨hA, hB, hC⟩ := ds_content_dvd q
  have := ds_dvd_content (q.comp g) q.content
    (by simp only [BinForm.comp]
        exact dvd_add (dvd_add (hA.mul_right _) ((hB.mul_right _).mul_right _)) (hC.mul_right _))
    (by simp only [BinForm.comp]
        refine dvd_add (dvd_add ?_ (hB.mul_right _)) ?_
        · exact (((dvd_mul_of_dvd_right hA 2).mul_right _).mul_right _)
        · exact (((dvd_mul_of_dvd_right hC 2).mul_right _).mul_right _))
    (by simp only [BinForm.comp]
        exact dvd_add (dvd_add (hA.mul_right _) ((hB.mul_right _).mul_right _)) (hC.mul_right _))
  exact Int.natCast_dvd_natCast.mp this

theorem ds_content_comp (q : BinForm) (g : SL(2, ℤ)) : (q.comp g).content = q.content := by
  refine Nat.dvd_antisymm ?_ (ds_content_dvd_comp q g)
  have h := ds_content_dvd_comp (q.comp g) g⁻¹
  rwa [ds_comp_comp, mul_inv_cancel, ds_comp_one] at h

theorem ds_parity (t : ℤ) (q : BinForm) (hq : q.disc = t ^ 2 - 4) : 2 ∣ t - q.B := by
  have h1 : Even (t ^ 2 - q.B ^ 2) :=
    ⟨2 - 2 * q.A * q.C, by unfold BinForm.disc at hq; linarith⟩
  rw [Int.even_sub, Int.even_pow, Int.even_pow] at h1
  rw [← even_iff_two_dvd, Int.even_sub]
  simpa using h1

theorem ds_coe_mul_inv (g : SL(2, ℤ)) :
    (g : Matrix (Fin 2) (Fin 2) ℤ) * ((g⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) = 1 := by
  rw [← Matrix.SpecialLinearGroup.coe_mul, mul_inv_cancel, Matrix.SpecialLinearGroup.coe_one]

theorem ds_classDescends_conj (p : ℕ) (M : Matrix (Fin 2) (Fin 2) ℤ) (g : SL(2, ℤ)) :
    ClassDescends p (((g⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) * M *
      (g : Matrix (Fin 2) (Fin 2) ℤ)) ↔ ClassDescends p M := by
  have hg1 := ds_coe_mul_inv g
  have hg2 := ds_coe_mul_inv g⁻¹
  rw [inv_inv] at hg2
  constructor
  · rintro ⟨h, N, hN, H⟩
    refine ⟨h * g⁻¹, N, hN, ?_⟩
    have e : ((h * g⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) * M *
        (((h * g⁻¹)⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) =
        (h : Matrix (Fin 2) (Fin 2) ℤ) * (((g⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) * M *
          (g : Matrix (Fin 2) (Fin 2) ℤ)) * ((h⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) := by
      rw [mul_inv_rev, inv_inv]
      simp only [Matrix.SpecialLinearGroup.coe_mul, Matrix.mul_assoc]
    rw [e]
    exact H
  · rintro ⟨h, N, hN, H⟩
    refine ⟨h * g, N, hN, ?_⟩
    have e : ((h * g : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) *
        (((g⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) * M * (g : Matrix (Fin 2) (Fin 2) ℤ)) *
        (((h * g)⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) =
        (h : Matrix (Fin 2) (Fin 2) ℤ) * M * ((h⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) := by
      rw [mul_inv_rev]
      simp only [Matrix.SpecialLinearGroup.coe_mul, Matrix.mul_assoc]
      rw [← Matrix.mul_assoc (g : Matrix (Fin 2) (Fin 2) ℤ), hg1, Matrix.one_mul,
        ← Matrix.mul_assoc (g : Matrix (Fin 2) (Fin 2) ℤ), hg1, Matrix.one_mul]
    rw [e]
    exact H

/-! ## RA-025: the attached matrix and the transport -/

theorem ra_025_attach (t : ℤ) (q : BinForm) (hq : q.disc = t ^ 2 - 4) :
    (attach t q).det = 1 ∧ (attach t q).trace = t ∧ fixedForm (attach t q) = q ∧
      ∀ M : Matrix (Fin 2) (Fin 2) ℤ, M.trace = t → fixedForm M = q → M = attach t q := by
  obtain ⟨k, hk⟩ := ds_parity t q hq
  have e1 : (t - q.B) / 2 = k := by omega
  have e2 : (t + q.B) / 2 = k + q.B := by omega
  unfold BinForm.disc at hq
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp only [attach, Matrix.det_fin_two_of, e1, e2]
    have h4 : 4 * (k * (k + q.B) - -q.C * q.A) = 4 * 1 := by
      have ht : t = 2 * k + q.B := by linarith
      subst ht
      linear_combination -hq
    linarith
  · simp only [attach, Matrix.trace_fin_two_of, e1, e2]
    linarith
  · ext <;> simp [fixedForm, attach, e1, e2]
  · intro M hM hf
    have hA : M 1 0 = q.A := by rw [← hf]; rfl
    have hB : M 1 1 - M 0 0 = q.B := by rw [← hf]; rfl
    have hC : -M 0 1 = q.C := by rw [← hf]; rfl
    rw [Matrix.trace_fin_two] at hM
    ext i j
    fin_cases i <;> fin_cases j <;> simp [attach, e1, e2] <;> omega

theorem ra_025_transport (M : Matrix (Fin 2) (Fin 2) ℤ) (g : SL(2, ℤ)) :
    fixedForm (((g⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) * M * (g : Matrix (Fin 2) (Fin 2) ℤ))
      = (fixedForm M).comp g := by
  rw [Matrix.SpecialLinearGroup.coe_inv, Matrix.adjugate_fin_two]
  ext <;> simp [fixedForm, BinForm.comp, Matrix.mul_apply, Fin.sum_univ_two, Matrix.vecMul,
    dotProduct] <;> ring

theorem ds_attach_conj (t : ℤ) (q : BinForm) (hq : q.disc = t ^ 2 - 4) (g : SL(2, ℤ)) :
    attach t (q.comp g) = ((g⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) * attach t q *
      (g : Matrix (Fin 2) (Fin 2) ℤ) := by
  have hq' : (q.comp g).disc = t ^ 2 - 4 := by rw [ds_disc_comp, hq]
  obtain ⟨-, htr, hff, -⟩ := ra_025_attach t q hq
  refine ((ra_025_attach t (q.comp g) hq').2.2.2 _ ?_ ?_).symm
  · rw [Matrix.trace_mul_cycle, ds_coe_mul_inv, Matrix.one_mul, htr]
  · rw [ra_025_transport, hff]

theorem ra_025_class_invariant (p : ℕ) (t : ℤ) (q : BinForm) (hq : q.disc = t ^ 2 - 4)
    (g : SL(2, ℤ)) :
    (q.comp g).disc = q.disc ∧ (q.comp g).content = q.content ∧
      (Descends p t (q.comp g) ↔ Descends p t q) := by
  refine ⟨ds_disc_comp q g, ds_content_comp q g, ?_⟩
  unfold Descends
  rw [ds_attach_conj t q hq g, ds_classDescends_conj]

/-! ## Helpers: the Fricke coset in the shape (3.20), and N² in the shape (3.21) -/

/-- The Fricke-coset element (1/√p)[[pa, b], [pc, pd]] of (3.20). -/
noncomputable def ds_fm (p : ℕ) (a b c d : ℤ) : Matrix (Fin 2) (Fin 2) ℝ :=
  (Real.sqrt p)⁻¹ • !![(p : ℝ) * a, b; (p : ℝ) * c, (p : ℝ) * d]

/-- The integer matrix N² of (3.21). -/
def ds_K (p : ℕ) (a b c d : ℤ) : Matrix (Fin 2) (Fin 2) ℤ :=
  !![(p : ℤ) * a ^ 2 + b * c, b * (a + d); (p : ℤ) * c * (a + d), b * c + (p : ℤ) * d ^ 2]

theorem ds_mem_gamma0R {p : ℕ} {g : SL(2, ℝ)} :
    g ∈ gamma0R p ↔ ∃ γ ∈ CongruenceSubgroup.Gamma0 p,
      (g : Matrix (Fin 2) (Fin 2) ℝ) = (γ : Matrix (Fin 2) (Fin 2) ℤ).map (Int.cast : ℤ → ℝ) := by
  -- copied from `RootAtlas/Floors/Solution.lean` l. 127 (`fl_mem_gamma0R`)
  unfold gamma0R
  rw [Subgroup.mem_map]
  constructor
  · rintro ⟨γ, hγ, rfl⟩; exact ⟨γ, hγ, rfl⟩
  · rintro ⟨γ, hγ, h⟩; exact ⟨γ, hγ, Subtype.ext h.symm⟩

theorem ds_mul_w (p : ℕ) (γ : Matrix (Fin 2) (Fin 2) ℤ) :
    γ.map (Int.cast : ℤ → ℝ) * wMat p = (Real.sqrt p)⁻¹ •
      !![(p : ℝ) * γ 0 1, -(γ 0 0 : ℝ); (p : ℝ) * γ 1 1, -(γ 1 0 : ℝ)] := by
  unfold wMat
  rw [Matrix.mul_smul]
  congr 1
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> ring

/-- (3.20), both directions, at every level p ≥ 1 (p = 1 included, where w₁ = S). -/
theorem ds_coset_iff {p : ℕ} (N : Matrix (Fin 2) (Fin 2) ℝ) :
    N ∈ frickeCoset p ↔ ∃ a b c d : ℤ, (p : ℤ) * a * d - b * c = 1 ∧ N = ds_fm p a b c d := by
  constructor
  · rintro ⟨h, hh, rfl⟩
    obtain ⟨γ, hγ, e⟩ := ds_mem_gamma0R.1 hh
    rw [CongruenceSubgroup.Gamma0_mem, ZMod.intCast_zmod_eq_zero_iff_dvd] at hγ
    obtain ⟨c', hc'⟩ := hγ
    have hdet := ds_det γ
    refine ⟨γ 0 1, -γ 0 0, γ 1 1, -c', ?_, ?_⟩
    · rw [hc'] at hdet
      linear_combination hdet
    · rw [e, ds_mul_w, ds_fm]
      congr 1
      ext i j
      fin_cases i <;> fin_cases j <;> simp [hc']
  · rintro ⟨a, b, c, d, hu, rfl⟩
    let γ : SL(2, ℤ) := ⟨!![-b, a; -((p : ℤ) * d), c], by
      rw [Matrix.det_fin_two_of]; linear_combination hu⟩
    have hγ : γ ∈ CongruenceSubgroup.Gamma0 p := by
      rw [CongruenceSubgroup.Gamma0_mem, ZMod.intCast_zmod_eq_zero_iff_dvd]
      exact ⟨-d, by simp [γ]⟩
    refine ⟨Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ) γ, ds_mem_gamma0R.2 ⟨γ, hγ, rfl⟩, ?_⟩
    change _ = (γ : Matrix (Fin 2) (Fin 2) ℤ).map (Int.cast : ℤ → ℝ) * wMat p
    rw [ds_mul_w, ds_fm]
    congr 1
    ext i j
    fin_cases i <;> fin_cases j <;> simp [γ]

/-- (3.21): N² = K for N of the shape (3.20). -/
theorem ds_fm_sq {p : ℕ} (hp : 0 < p) (a b c d : ℤ) :
    ds_fm p a b c d * ds_fm p a b c d = (ds_K p a b c d).map (Int.cast : ℤ → ℝ) := by
  have hp' : (p : ℝ) ≠ 0 := by exact_mod_cast hp.ne'
  have hs : (Real.sqrt p)⁻¹ * (Real.sqrt p)⁻¹ = (p : ℝ)⁻¹ := by
    rw [← mul_inv, Real.mul_self_sqrt (Nat.cast_nonneg p)]
  unfold ds_fm
  rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul, hs]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [ds_K] <;>
    field_simp

theorem ds_trace_K (p : ℕ) (a b c d : ℤ) (hu : (p : ℤ) * a * d - b * c = 1) :
    (ds_K p a b c d).trace = (p : ℤ) * (a + d) ^ 2 - 2 := by
  rw [ds_K, Matrix.trace_fin_two_of]
  linear_combination (-2 : ℤ) * hu

/-- (3.22): the fixed-point form of N². -/
theorem ds_fixedForm_K (p : ℕ) (a b c d : ℤ) :
    fixedForm (ds_K p a b c d) =
      ⟨(p : ℤ) * c * (a + d), (p : ℤ) * (a + d) * (d - a), -b * (a + d)⟩ := by
  ext <;> simp [fixedForm, ds_K]; ring

theorem ds_trace_conj (M : Matrix (Fin 2) (Fin 2) ℤ) (g : SL(2, ℤ)) :
    ((g : Matrix (Fin 2) (Fin 2) ℤ) * M * ((g⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ)).trace =
      M.trace := by
  have h := ds_coe_mul_inv g⁻¹
  rw [inv_inv] at h
  rw [Matrix.trace_mul_cycle, h, Matrix.one_mul]

theorem ds_fixedForm_conj (t : ℤ) (q : BinForm) (hq : q.disc = t ^ 2 - 4) (g : SL(2, ℤ)) :
    fixedForm ((g : Matrix (Fin 2) (Fin 2) ℤ) * attach t q *
      ((g⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ)) = q.comp g⁻¹ := by
  have h := ra_025_transport (attach t q) g⁻¹
  rw [inv_inv, (ra_025_attach t q hq).2.2.1] at h
  exact h

/-! ## RA-025: Theorem 3.6(a) -/

theorem ra_025_necessity (t p n : ℕ) (ht : 3 ≤ t) (hp : Squarefree p) (hn : 1 ≤ n)
    (htpn : t + 2 = p * n ^ 2) (q : BinForm) (hq : q.disc = (t : ℤ) ^ 2 - 4)
    (hd : Descends p t q) : n ∣ q.content := by
  have hp0 : 0 < p := Nat.pos_of_ne_zero hp.ne_zero
  have htpn' : (t : ℤ) + 2 = (p : ℤ) * (n : ℤ) ^ 2 := by exact_mod_cast htpn
  have ht' : (3 : ℤ) ≤ t := by exact_mod_cast ht
  obtain ⟨g, N, hN, H⟩ := hd
  obtain ⟨a, b, c, d, hu, rfl⟩ := (ds_coset_iff N).1 hN
  rw [ds_fm_sq hp0] at H
  set M' := (g : Matrix (Fin 2) (Fin 2) ℤ) * attach (t : ℤ) q *
    ((g⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) with hM'
  have hinj : Function.Injective (fun X : Matrix (Fin 2) (Fin 2) ℤ => X.map (Int.cast : ℤ → ℝ)) :=
    Matrix.map_injective Int.cast_injective
  have htr : M'.trace = t := by
    rw [hM', ds_trace_conj, (ra_025_attach t q hq).2.1]
  have hK := ds_trace_K p a b c d hu
  rcases H with H | H
  · have e : M' = ds_K p a b c d := hinj H
    rw [e, hK] at htr
    have hsq : (a + d) ^ 2 = (n : ℤ) ^ 2 := by
      have hp1 : (0 : ℤ) < p := by exact_mod_cast hp0
      have : (p : ℤ) * (a + d) ^ 2 = (p : ℤ) * (n : ℤ) ^ 2 := by linarith
      exact mul_left_cancel₀ hp1.ne' this
    have hnd : (n : ℤ) ∣ a + d :=
      (Int.pow_dvd_pow_iff two_ne_zero).1 (by rw [hsq])
    have hff : fixedForm M' = q.comp g⁻¹ := ds_fixedForm_conj t q hq g
    rw [e, ds_fixedForm_K] at hff
    have hA : (n : ℤ) ∣ (q.comp g⁻¹).A := by
      rw [← hff]; exact hnd.mul_left _
    have hB : (n : ℤ) ∣ (q.comp g⁻¹).B := by
      rw [← hff]; exact (hnd.mul_left _).mul_right _
    have hC : (n : ℤ) ∣ (q.comp g⁻¹).C := by
      rw [← hff]; exact hnd.mul_left _
    have := ds_dvd_content _ _ hA hB hC
    rw [ds_content_comp] at this
    exact Int.natCast_dvd_natCast.mp this
  · have e : M' = -ds_K p a b c d := hinj (by show M'.map _ = _; rw [H]; ext i j; simp)
    rw [e, Matrix.trace_neg, hK] at htr
    have : (0 : ℤ) ≤ (p : ℤ) * (a + d) ^ 2 := by positivity
    linarith

/-! ## Helpers: Theorem 3.6(b), Step 1 (a primitive vector at which q is ≡ 0 mod p) -/

/-- The value q(x, y) = A x² + B x y + C y². -/
def ds_val (q : BinForm) (x y : ℤ) : ℤ := q.A * x ^ 2 + q.B * x * y + q.C * y ^ 2

/-- The page's per-prime choice: (1, 0) if ℓ ∣ A; (−B, 2A) if ℓ is odd and ℓ ∤ A; (C, 1) if
ℓ = 2 ∤ A. The second clause records that the vector is non-zero modulo ℓ. -/
theorem ds_local (q : BinForm) (ℓ : ℕ) (hℓ : ℓ.Prime) (hd : (ℓ : ℤ) ∣ q.disc) :
    ∃ x y u w : ℤ, (ℓ : ℤ) ∣ ds_val q x y ∧ (ℓ : ℤ) ∣ u * x + w * y - 1 := by
  have hℓZ : Prime (ℓ : ℤ) := Nat.prime_iff_prime_int.1 hℓ
  by_cases hA : (ℓ : ℤ) ∣ q.A
  · exact ⟨1, 0, 1, 0, by simpa [ds_val] using hA, by simp⟩
  by_cases h2 : ℓ = 2
  · subst h2
    refine ⟨q.C, 1, 0, 1, ?_, by simp⟩
    have hB : Even q.B := by
      have h' : (2 : ℤ) ∣ q.B ^ 2 := by
        have : q.B ^ 2 = q.disc + 2 * (2 * q.A * q.C) := by unfold BinForm.disc; ring
        rw [this]
        exact dvd_add (by exact_mod_cast hd) (dvd_mul_right _ _)
      exact even_iff_two_dvd.2 (Int.prime_two.dvd_of_dvd_pow h')
    have hA' : Odd q.A :=
      Int.not_even_iff_odd.1 (fun h => hA (by exact_mod_cast even_iff_two_dvd.1 h))
    have e : ds_val q q.C 1 = q.C * (q.A * q.C + q.B + 1) := by unfold ds_val; ring
    rw [e]
    push_cast
    rcases Int.even_or_odd q.C with hC | hC
    · exact (even_iff_two_dvd.1 hC).mul_right _
    · exact (even_iff_two_dvd.1 ((hA'.mul hC).add_even hB).add_one).mul_left _
  · have h2A : ¬ (ℓ : ℤ) ∣ 2 * q.A := by
      intro h
      rcases hℓZ.dvd_or_dvd h with h | h
      · have : ℓ ∣ 2 := by exact_mod_cast h
        exact h2 ((Nat.prime_dvd_prime_iff_eq hℓ Nat.prime_two).1 this)
      · exact hA h
    obtain ⟨s, r, hsr⟩ := (Irreducible.coprime_iff_not_dvd hℓZ.irreducible).2 h2A
    refine ⟨-q.B, 2 * q.A, 0, r, ?_, ⟨-s, by linear_combination hsr⟩⟩
    have e : ds_val q (-q.B) (2 * q.A) = -q.A * q.disc := by unfold ds_val BinForm.disc; ring
    rw [e]
    exact hd.mul_left _

theorem ds_val_congr (q : BinForm) (k x y X Y : ℤ) (hX : k ∣ X - x) (hY : k ∣ Y - y)
    (h : k ∣ ds_val q x y) : k ∣ ds_val q X Y := by
  obtain ⟨i, hi⟩ := hX
  obtain ⟨j, hj⟩ := hY
  have eX : X = x + k * i := by linarith
  have eY : Y = y + k * j := by linarith
  subst eX eY
  have e : ds_val q (x + k * i) (y + k * j) = ds_val q x y + k * (q.A * (2 * x * i + k * i ^ 2) +
      q.B * (x * j + i * y + k * i * j) + q.C * (2 * y * j + k * j ^ 2)) := by
    unfold ds_val; ring
  rw [e]
  exact dvd_add h (dvd_mul_right _ _)

theorem ds_lin_congr (k u w x y U W X Y : ℤ) (hU : k ∣ U - u) (hW : k ∣ W - w) (hX : k ∣ X - x)
    (hY : k ∣ Y - y) (h : k ∣ u * x + w * y - 1) : k ∣ U * X + W * Y - 1 := by
  obtain ⟨i1, h1⟩ := hU
  obtain ⟨i2, h2⟩ := hW
  obtain ⟨i3, h3⟩ := hX
  obtain ⟨i4, h4⟩ := hY
  have e1 : U = u + k * i1 := by linarith
  have e2 : W = w + k * i2 := by linarith
  have e3 : X = x + k * i3 := by linarith
  have e4 : Y = y + k * i4 := by linarith
  subst e1 e2 e3 e4
  have e : (u + k * i1) * (x + k * i3) + (w + k * i2) * (y + k * i4) - 1 = (u * x + w * y - 1) +
      k * (u * i3 + i1 * x + k * i1 * i3 + w * i4 + i2 * y + k * i2 * i4) := by ring
  rw [e]
  exact dvd_add h (dvd_mul_right _ _)

/-- Step 1's Chinese remainder theorem over the primes of a squarefree m, by induction over
prime powers and coprime products. -/
theorem ds_crt (q : BinForm) (m : ℕ) (hm : Squarefree m) (hd : (m : ℤ) ∣ q.disc) :
    ∃ x y u w : ℤ, (m : ℤ) ∣ ds_val q x y ∧ (m : ℤ) ∣ u * x + w * y - 1 := by
  revert hm hd
  refine Nat.recOnPrimeCoprime (motive := fun m => Squarefree m → (m : ℤ) ∣ q.disc →
    ∃ x y u w : ℤ, (m : ℤ) ∣ ds_val q x y ∧ (m : ℤ) ∣ u * x + w * y - 1) ?_ ?_ ?_ m
  · intro hm
    exact absurd hm not_squarefree_zero
  · intro ℓ k hℓ hm hd
    rcases k with _ | _ | k
    · exact ⟨1, 0, 1, 0, by simp, by simp⟩
    · simp only [zero_add, pow_one] at hd ⊢
      exact ds_local q ℓ hℓ hd
    · exfalso
      have h : ℓ * ℓ ∣ ℓ ^ (k + 1 + 1) := ⟨ℓ ^ k, by ring⟩
      exact hℓ.one_lt.ne' (Nat.isUnit_iff.1 (hm ℓ h))
  · intro a b _ _ hab iha ihb hm hd
    push_cast at hd
    obtain ⟨x1, y1, u1, w1, h1, h1'⟩ :=
      iha (Squarefree.of_mul_left hm) (dvd_of_mul_right_dvd hd)
    obtain ⟨x2, y2, u2, w2, h2, h2'⟩ :=
      ihb (Squarefree.of_mul_right hm) (dvd_of_mul_left_dvd hd)
    have hcop : IsCoprime (a : ℤ) (b : ℤ) := Nat.isCoprime_iff_coprime.2 hab
    obtain ⟨s, r, hsr⟩ := hcop
    have ca : ∀ z1 z2 : ℤ, (a : ℤ) ∣ (z1 * (r * b) + z2 * (s * a)) - z1 :=
      fun z1 z2 => ⟨s * (z2 - z1), by linear_combination z1 * hsr⟩
    have cb : ∀ z1 z2 : ℤ, (b : ℤ) ∣ (z1 * (r * b) + z2 * (s * a)) - z2 :=
      fun z1 z2 => ⟨r * (z1 - z2), by linear_combination z2 * hsr⟩
    refine ⟨x1 * (r * b) + x2 * (s * a), y1 * (r * b) + y2 * (s * a),
      u1 * (r * b) + u2 * (s * a), w1 * (r * b) + w2 * (s * a), ?_, ?_⟩
    · push_cast
      exact IsCoprime.mul_dvd ⟨s, r, hsr⟩ (ds_val_congr q _ _ _ _ _ (ca _ _) (ca _ _) h1)
        (ds_val_congr q _ _ _ _ _ (cb _ _) (cb _ _) h2)
    · push_cast
      exact IsCoprime.mul_dvd ⟨s, r, hsr⟩
        (ds_lin_congr _ _ _ _ _ _ _ _ _ (ca _ _) (ca _ _) (ca _ _) (ca _ _) h1')
        (ds_lin_congr _ _ _ _ _ _ _ _ _ (cb _ _) (cb _ _) (cb _ _) (cb _ _) h2')

/-- Step 1 closed: a primitive vector (x, y) with m ∣ q(x, y). -/
theorem ds_primitive (q : BinForm) (m : ℕ) (hm : Squarefree m) (hd : (m : ℤ) ∣ q.disc) :
    ∃ x y : ℤ, IsCoprime x y ∧ (m : ℤ) ∣ ds_val q x y := by
  obtain ⟨x, y, u, w, hv, hu⟩ := ds_crt q m hm hd
  by_cases h0 : Int.gcd x y = 0
  · obtain ⟨rfl, rfl⟩ := Int.gcd_eq_zero_iff.1 h0
    have h1 : (m : ℤ) ∣ 1 := by
      have := dvd_neg.2 hu
      simpa using this
    exact ⟨1, 0, isCoprime_one_left, h1.trans (one_dvd _)⟩
  · have hpos : 0 < Int.gcd x y := Nat.pos_of_ne_zero h0
    set d := Int.gcd x y with hd'
    obtain ⟨x0, hx0⟩ : (d : ℤ) ∣ x := Int.gcd_dvd_left x y
    obtain ⟨y0, hy0⟩ : (d : ℤ) ∣ y := Int.gcd_dvd_right x y
    have hdz : (d : ℤ) ≠ 0 := by exact_mod_cast h0
    have ex : x / d = x0 := by rw [hx0]; exact Int.mul_ediv_cancel_left _ hdz
    have ey : y / d = y0 := by rw [hy0]; exact Int.mul_ediv_cancel_left _ hdz
    have hcop : IsCoprime x0 y0 := by
      rw [Int.isCoprime_iff_gcd_eq_one, ← ex, ← ey]
      exact Int.gcd_div_gcd_div_gcd hpos
    refine ⟨x0, y0, hcop, ?_⟩
    obtain ⟨k, hk⟩ := hu
    have hdm : IsCoprime (m : ℤ) (d : ℤ) :=
      ⟨-k, u * x0 + w * y0, by rw [hx0, hy0] at hk; linear_combination hk⟩
    have e : ds_val q x y = (d : ℤ) ^ 2 * ds_val q x0 y0 := by
      rw [hx0, hy0]; unfold ds_val; ring
    rw [e] at hv
    exact (hdm.pow_right (n := 2)).dvd_of_dvd_mul_left hv

/-! ## Helpers: Theorem 3.6(b), Step 2 (transport; p ∣ A″ and then p ∣ B″) -/

theorem ds_step2 (q : BinForm) (p : ℕ) (hp : Squarefree p) (hd : (p : ℤ) ∣ q.disc) :
    ∃ g : SL(2, ℤ), (p : ℤ) ∣ (q.comp g).A ∧ (p : ℤ) ∣ (q.comp g).B := by
  obtain ⟨x, y, ⟨u, w, huw⟩, hv⟩ := ds_primitive q p hp hd
  let g : SL(2, ℤ) := ⟨!![x, -w; y, u], by rw [Matrix.det_fin_two_of]; linear_combination huw⟩
  have hA : (p : ℤ) ∣ (q.comp g).A := by
    have e : (q.comp g).A = ds_val q x y := by simp [BinForm.comp, ds_val, g]
    rw [e]; exact hv
  refine ⟨g, hA, ?_⟩
  have hB2 : (p : ℤ) ∣ (q.comp g).B ^ 2 := by
    have e : (q.comp g).B ^ 2 = (q.comp g).disc + 4 * (q.comp g).A * (q.comp g).C := by
      unfold BinForm.disc; ring
    rw [e, ds_disc_comp]
    exact dvd_add hd ((hA.mul_left _).mul_right _)
  exact ((Int.squarefree_natCast.2 hp).dvd_pow_iff_dvd two_ne_zero).1 hB2

/-! ## Helpers: Theorem 3.6(b), Steps 3–4 -/

/-- Steps 3–4: from A″ = p c, B″ = p B₁, C″ = −b and the discriminant p (p n² − 4) ((3.28)),
the parity n ≡ B₁ (mod 2) of (3.29), the integers a = (n − B₁)/2, d = (n + B₁)/2 of (3.27),
and the unit condition p a d − b c = 1 of (3.30). -/
theorem ds_step34 (p : ℕ) (hp : Squarefree p) (n c B1 b : ℤ)
    (hdisc : ((p : ℤ) * B1) ^ 2 - 4 * ((p : ℤ) * c) * (-b) = (p : ℤ) * ((p : ℤ) * n ^ 2 - 4)) :
    ∃ a d : ℤ, a + d = n ∧ d - a = B1 ∧ (p : ℤ) * a * d - b * c = 1 := by
  have hp0 : (p : ℤ) ≠ 0 := by exact_mod_cast hp.ne_zero
  have h329 : (p : ℤ) * (n ^ 2 - B1 ^ 2) = 4 * (1 + c * b) := by
    have h : (p : ℤ) * ((p : ℤ) * (n ^ 2 - B1 ^ 2) - 4 * (1 + c * b)) = 0 := by
      linear_combination -hdisc
    rcases mul_eq_zero.1 h with h | h
    · exact absurd h hp0
    · linarith
  have hev : Even (n - B1) := by
    by_contra hodd
    rw [Int.not_even_iff_odd] at hodd
    have hodd2 : Odd (n + B1) := by
      have e : n + B1 = (n - B1) + 2 * B1 := by ring
      rw [e]; exact hodd.add_even (even_two_mul B1)
    have ho : Odd (n ^ 2 - B1 ^ 2) := by
      have e : n ^ 2 - B1 ^ 2 = (n - B1) * (n + B1) := by ring
      rw [e]; exact hodd.mul hodd2
    obtain ⟨j, hj⟩ := ho
    have h4 : (4 : ℤ) ∣ (p : ℤ) * (n ^ 2 - B1 ^ 2) := ⟨1 + c * b, h329⟩
    have h2 : IsCoprime (2 : ℤ) (n ^ 2 - B1 ^ 2) := ⟨-j, 1, by rw [hj]; ring⟩
    have hc4 : IsCoprime ((2 : ℤ) ^ 2) (n ^ 2 - B1 ^ 2) := h2.pow_left
    have h4p : (4 : ℤ) ∣ (p : ℤ) := by
      have := hc4.dvd_of_dvd_mul_right (by norm_num; exact h4)
      norm_num at this
      exact this
    have h4p' : 2 * 2 ∣ p := by exact_mod_cast h4p
    exact absurd (Nat.isUnit_iff.1 (hp 2 h4p')) (by norm_num)
  obtain ⟨a, ha⟩ := hev
  refine ⟨a, n - a, by ring, by linarith, ?_⟩
  have h : (4 : ℤ) * ((p : ℤ) * a * (n - a) - b * c) = 4 * 1 := by
    have hn : n = 2 * a + B1 := by linarith
    subst hn
    linear_combination h329
  linarith

/-! ## RA-026: Theorem 3.6(b) -/

theorem ra_026_sufficiency (t p n : ℕ) (ht : 3 ≤ t) (hp : Squarefree p) (hn : 1 ≤ n)
    (htpn : t + 2 = p * n ^ 2) (q : BinForm) (hq : q.disc = (t : ℤ) ^ 2 - 4)
    (hc : n ∣ q.content) : Descends p t q := by
  have hp0 : 0 < p := Nat.pos_of_ne_zero hp.ne_zero
  have htpn' : (t : ℤ) + 2 = (p : ℤ) * (n : ℤ) ^ 2 := by exact_mod_cast htpn
  have hn0 : (n : ℤ) ≠ 0 := by exact_mod_cast (show n ≠ 0 by omega)
  have hcZ : (n : ℤ) ∣ (q.content : ℤ) := Int.natCast_dvd_natCast.2 hc
  obtain ⟨hA, hB, hC⟩ := ds_content_dvd q
  obtain ⟨A', hA'⟩ := hcZ.trans hA
  obtain ⟨B', hB'⟩ := hcZ.trans hB
  obtain ⟨C', hC'⟩ := hcZ.trans hC
  let q' : BinForm := ⟨A', B', C'⟩
  -- (3.23): q = n q', and q' has discriminant p (p n² − 4)
  have hdisc' : q'.disc = (p : ℤ) * ((p : ℤ) * (n : ℤ) ^ 2 - 4) := by
    have h1 : q.disc = (n : ℤ) ^ 2 * q'.disc := by
      simp only [BinForm.disc, hA', hB', hC', q']; ring
    have h2 : (t : ℤ) ^ 2 - 4 = (n : ℤ) ^ 2 * ((p : ℤ) * ((p : ℤ) * (n : ℤ) ^ 2 - 4)) := by
      have ht2 : (t : ℤ) = (p : ℤ) * (n : ℤ) ^ 2 - 2 := by linarith
      rw [ht2]; ring
    rw [hq, h2] at h1
    exact (mul_left_cancel₀ (pow_ne_zero 2 hn0) h1).symm
  -- Steps 1–2
  obtain ⟨g, ⟨c, hc''⟩, ⟨B1, hB1⟩⟩ :=
    ds_step2 q' p hp (by rw [hdisc']; exact dvd_mul_right _ _)
  -- Steps 3–4
  have hD : ((p : ℤ) * B1) ^ 2 - 4 * ((p : ℤ) * c) * (-(-(q'.comp g).C)) =
      (p : ℤ) * ((p : ℤ) * (n : ℤ) ^ 2 - 4) := by
    rw [neg_neg, ← hc'', ← hB1, ← hdisc', ← ds_disc_comp q' g]
    rfl
  obtain ⟨a, d, had, hda, hu⟩ := ds_step34 p hp n c B1 (-(q'.comp g).C) hD
  -- the coset element (3.31), its square, and (3.32)
  have hqg : q.comp g =
      ⟨(n : ℤ) * (q'.comp g).A, (n : ℤ) * (q'.comp g).B, (n : ℤ) * (q'.comp g).C⟩ := by
    ext <;> simp [BinForm.comp, hA', hB', hC', q'] <;> ring
  have hfK : fixedForm (ds_K p a (-(q'.comp g).C) c d) = q.comp g := by
    rw [ds_fixedForm_K, hqg, hc'', hB1, had, hda]
    ext <;> simp <;> ring
  have htK : (ds_K p a (-(q'.comp g).C) c d).trace = (t : ℤ) := by
    rw [ds_trace_K p a _ c d hu, had]
    linarith
  have hdiscg : (q.comp g).disc = (t : ℤ) ^ 2 - 4 := by rw [ds_disc_comp, hq]
  have hKatt := (ra_025_attach _ _ hdiscg).2.2.2 _ htK hfK
  have hdg : Descends p t (q.comp g) := by
    unfold Descends ClassDescends
    rw [← hKatt]
    refine ⟨1, ds_fm p a (-(q'.comp g).C) c d, (ds_coset_iff _).2 ⟨a, _, c, d, hu, rfl⟩,
      Or.inl ?_⟩
    rw [ds_fm_sq hp0]
    simp
  exact (ra_025_class_invariant p t q hq g).2.2.1 hdg

/-! ## Helpers: Remark 3.8 -/

/-- n = 1 exactly when t + 2 is squarefree (the factorisation (3.4) read at n). -/
theorem ds_n_eq_one_iff (t p n : ℕ) (hp : Squarefree p) (htpn : t + 2 = p * n ^ 2) :
    n = 1 ↔ Squarefree (t + 2) := by
  constructor
  · rintro rfl
    rw [htpn]
    simpa using hp
  · intro h
    exact Nat.isUnit_iff.1 (h n ⟨p, by rw [htpn]; ring⟩)

/-- (3.34) is the set of traces 3 ≤ t ≤ 30 with t + 2 squarefree. -/
theorem ds_tracesN1_iff (t : ℕ) (ht : 3 ≤ t) (ht' : t ≤ 30) :
    t ∈ tracesN1 ↔ Squarefree (t + 2) := by
  interval_cases t <;> simp [tracesN1, Nat.squarefree_iff_nodup_primeFactorsList]

/-- (3.35) is the complement of (3.34) in 3 ≤ t ≤ 30. -/
theorem ds_tracesN2_iff (t : ℕ) (ht : 3 ≤ t) (ht' : t ≤ 30) :
    t ∈ tracesN2 ↔ t ∉ tracesN1 := by
  interval_cases t <;> simp [tracesN1, tracesN2]

/-- The form (1, t, 1): discriminant t² − 4, content 1. -/
theorem ds_unit_form (t : ℤ) :
    (⟨1, t, 1⟩ : BinForm).disc = t ^ 2 - 4 ∧ (⟨1, t, 1⟩ : BinForm).content = 1 := by
  refine ⟨by simp [BinForm.disc], ?_⟩
  simp [BinForm.content]

/-! ## RA-028: Remark 3.8 -/

theorem ra_028_level (t : ℕ) (ht : 3 ≤ t) (ht' : t ≤ 30) :
    ∃ p n : ℕ, Squarefree p ∧ 1 ≤ n ∧ t + 2 = p * n ^ 2 := by
  obtain ⟨a, b, hab, ha⟩ := Nat.sq_mul_squarefree (t + 2)
  refine ⟨a, b, ha, ?_, by rw [← hab]; ring⟩
  rcases Nat.eq_zero_or_pos b with hb | hb
  · subst hb; simp at hab
  · exact hb

theorem ra_028_lists (t p n : ℕ) (ht : 3 ≤ t) (ht' : t ≤ 30) (hp : Squarefree p) (hn : 1 ≤ n)
    (htpn : t + 2 = p * n ^ 2) :
    (n = 1 ↔ t ∈ tracesN1) ∧ (2 ≤ n ↔ t ∈ tracesN2) := by
  have h1 : n = 1 ↔ t ∈ tracesN1 := by
    rw [ds_n_eq_one_iff t p n hp htpn, ds_tracesN1_iff t ht ht']
  refine ⟨h1, ?_⟩
  rw [ds_tracesN2_iff t ht ht', ← h1]
  omega

theorem ra_028_all_descend (t p n : ℕ) (ht : 3 ≤ t) (ht' : t ≤ 30) (hp : Squarefree p)
    (hn : 1 ≤ n) (htpn : t + 2 = p * n ^ 2) :
    (∀ q : BinForm, q.disc = (t : ℤ) ^ 2 - 4 → Descends p t q) ↔ t ∈ tracesN1 := by
  rw [← (ra_028_lists t p n ht ht' hp hn htpn).1]
  constructor
  · intro H
    obtain ⟨hd, hc⟩ := ds_unit_form (t : ℤ)
    have := ra_025_necessity t p n ht hp hn htpn _ hd (H _ hd)
    rw [hc] at this
    exact Nat.dvd_one.1 this
  · rintro rfl q hq
    exact ra_026_sufficiency t p 1 ht hp le_rfl htpn q hq (one_dvd _)

theorem ra_028_some_fails (t p n : ℕ) (ht : 3 ≤ t) (ht' : t ≤ 30) (hp : Squarefree p)
    (hn : 1 ≤ n) (htpn : t + 2 = p * n ^ 2) :
    (∃ q : BinForm, q.disc = (t : ℤ) ^ 2 - 4 ∧ ¬ Descends p t q) ↔ t ∈ tracesN2 := by
  rw [← (ra_028_lists t p n ht ht' hp hn htpn).2]
  constructor
  · rintro ⟨q, hq, hnd⟩
    by_contra h2
    have hn1 : n = 1 := by omega
    subst hn1
    exact hnd (ra_026_sufficiency t p 1 ht hp le_rfl htpn q hq (one_dvd _))
  · intro h2
    obtain ⟨hd, hc⟩ := ds_unit_form (t : ℤ)
    refine ⟨_, hd, fun hdesc => ?_⟩
    have := ra_025_necessity t p n ht hp hn htpn _ hd hdesc
    rw [hc] at this
    have := Nat.dvd_one.1 this
    omega

theorem ra_028_some_descends (t p n : ℕ) (ht : 3 ≤ t) (ht' : t ≤ 30) (hp : Squarefree p)
    (hn : 1 ≤ n) (htpn : t + 2 = p * n ^ 2) :
    ∃ q : BinForm, q.disc = (t : ℤ) ^ 2 - 4 ∧ Descends p t q := by
  have htpn' : (t : ℤ) + 2 = (p : ℤ) * (n : ℤ) ^ 2 := by exact_mod_cast htpn
  let q : BinForm := ⟨(n : ℤ) * p, -((n : ℤ) * n * p), n⟩
  have hq : q.disc = (t : ℤ) ^ 2 - 4 := by
    have ht2 : (t : ℤ) = (p : ℤ) * (n : ℤ) ^ 2 - 2 := by linarith
    rw [ht2]
    simp only [BinForm.disc, q]
    ring
  refine ⟨q, hq, ra_026_sufficiency t p n ht hp hn htpn q hq ?_⟩
  have := ds_dvd_content q n (dvd_mul_right _ _) (by simp only [q]; exact
    (dvd_neg.2 ((dvd_mul_right _ _).mul_right _))) (dvd_refl _)
  exact Int.natCast_dvd_natCast.mp this

end RootAtlas.Descent
