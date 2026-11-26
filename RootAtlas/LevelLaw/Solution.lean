import Mathlib

/-!
# Unit RootAtlas.LevelLaw (`RootAtlas/LevelLaw`) — proofs

Proofs of the statements of `RootAtlas/LevelLaw/Challenge.lean` (legs RA-022, RA-030, RA-033,
RA-059, RA-060, RA-068 of *The Root Atlas of the Modular Neighborhood*; served source
`B1-PUB.md`, sha256 prefix `4467dd95`; served PDF prefix `e08954fc`). This module imports
Mathlib only, opens the same namespace, restates the five definitions of the Challenge
byte-identically, and proves each theorem under its own name and statement. Helper lemmas carry
the prefix `ll_`.
-/

namespace RootAtlas.LevelLaw

/-- Fundamental discriminant (positive form), restated from `ms13IsFundDisc`
(`lean-papers/ModularSurface/Now/Solution.lean:387`), body byte-identical.
Defining locus: "a fundamental discriminant", Theorem 3.3, `B1-PUB.md` l. 787 (and l. 1874). -/
def IsFundDisc (D : ℕ) : Prop :=
  (D ≡ 1 [MOD 4] ∧ Squarefree D) ∨
  (∃ m : ℕ, D = 4 * m ∧ (m ≡ 2 [MOD 4] ∨ m ≡ 3 [MOD 4]) ∧ Squarefree m)

/-- (x + y√D)/2 has norm ±1: x² − D y² = ±4 (the form of (3.9), (3.15)).
Defining locus: (3.9) and (3.15), `B1-PUB.md` l. 789, l. 803–805. -/
def IsUnitPair (D : ℕ) (x y : ℤ) : Prop :=
  x ^ 2 - (D : ℤ) * y ^ 2 = 4 ∨ x ^ 2 - (D : ℤ) * y ^ 2 = -4

/-- ε = (u + v√D)/2 is the fundamental unit: a unit > 1 generating the units up to sign.
Defining locus: "whose fundamental unit", Theorem 3.3, `B1-PUB.md` l. 787–788. -/
def IsFundUnit (D : ℕ) (u v : ℤ) : Prop :=
  IsUnitPair D u v ∧ 1 < ((u : ℝ) + v * Real.sqrt D) / 2 ∧
    ∀ x y : ℤ, IsUnitPair D x y → ∃ k : ℤ,
      ((x : ℝ) + y * Real.sqrt D) / 2 = (((u : ℝ) + v * Real.sqrt D) / 2) ^ k ∨
      ((x : ℝ) + y * Real.sqrt D) / 2 = -(((u : ℝ) + v * Real.sqrt D) / 2) ^ k

/-- The floor element N = Tⁿ w_p of (3.5), as a real matrix.
Defining locus: Proposition 3.1, (3.5), `B1-PUB.md` l. 755–756. -/
noncomputable def floorN (p n : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
  (Real.sqrt p)⁻¹ • !![(n : ℝ) * p, -1; (p : ℝ), 0]

/-- μ is the larger eigenvalue of M: an eigenvalue, and no eigenvalue of M exceeds it.
Defining locus: "λ_N its larger eigenvalue", Proposition 3.13, `B1-PUB.md` l. 1094–1095. -/
def IsLargerEigenvalue (M : Matrix (Fin 2) (Fin 2) ℝ) (μ : ℝ) : Prop :=
  Module.End.HasEigenvalue (Matrix.toLin' M) μ ∧
    ∀ ν : ℝ, Module.End.HasEigenvalue (Matrix.toLin' M) ν → ν ≤ μ

/-! ## Helpers: the larger eigenvalue of a real 2 × 2 matrix -/

theorem ll_hasEig_iff (M : Matrix (Fin 2) (Fin 2) ℝ) (ν : ℝ) :
    Module.End.HasEigenvalue (Matrix.toLin' M) ν ↔ ν ^ 2 - M.trace * ν + M.det = 0 := by
  rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin',
    Matrix.charpoly_fin_two]
  simp [Polynomial.IsRoot]

theorem ll_isLarger_of (M : Matrix (Fin 2) (Fin 2) ℝ) (μ : ℝ)
    (h : μ ^ 2 - M.trace * μ + M.det = 0) (h2 : M.trace ≤ 2 * μ) : IsLargerEigenvalue M μ := by
  refine ⟨(ll_hasEig_iff M μ).2 h, fun ν hν => ?_⟩
  have hν := (ll_hasEig_iff M ν).1 hν
  have : (ν - μ) * (ν - (M.trace - μ)) = 0 := by linear_combination hν - h
  rcases mul_eq_zero.1 this with h' | h' <;> linarith

theorem ll_isLarger_root {M : Matrix (Fin 2) (Fin 2) ℝ} {μ : ℝ} (h : IsLargerEigenvalue M μ) :
    μ ^ 2 - M.trace * μ + M.det = 0 ∧ M.trace ≤ 2 * μ := by
  have h1 := (ll_hasEig_iff M μ).1 h.1
  refine ⟨h1, ?_⟩
  have h2 : Module.End.HasEigenvalue (Matrix.toLin' M) (M.trace - μ) :=
    (ll_hasEig_iff M _).2 (by linear_combination h1)
  linarith [h.2 _ h2]

theorem ll_isLarger_unique {M : Matrix (Fin 2) (Fin 2) ℝ} {μ ν : ℝ}
    (h : IsLargerEigenvalue M μ) (h' : IsLargerEigenvalue M ν) : μ = ν :=
  le_antisymm (h'.2 μ h.1) (h.2 ν h'.1)

theorem ll_trace_mul_self (M : Matrix (Fin 2) (Fin 2) ℝ) :
    (M * M).trace = M.trace ^ 2 - 2 * M.det := by
  simp [Matrix.trace_fin_two, Matrix.det_fin_two, Matrix.mul_apply, Fin.sum_univ_two]
  ring

theorem ll_isLarger_sq (M : Matrix (Fin 2) (Fin 2) ℝ) (μ : ℝ) (h : IsLargerEigenvalue M μ)
    (hdet : M.det = 1) (htr : 0 ≤ M.trace) : IsLargerEigenvalue (M * M) (μ ^ 2) := by
  obtain ⟨h1, h2⟩ := ll_isLarger_root h
  rw [hdet] at h1
  apply ll_isLarger_of
  · rw [ll_trace_mul_self, Matrix.det_mul, hdet]
    linear_combination (μ ^ 2 + M.trace * μ + 1) * h1
  · rw [ll_trace_mul_self, hdet]
    nlinarith [mul_nonneg htr (sub_nonneg.2 h2)]

theorem ll_floorN_trace (p n : ℕ) (hp : 0 < p) : (floorN p n).trace = n * Real.sqrt p := by
  have hs : 0 < Real.sqrt p := Real.sqrt_pos.2 (by exact_mod_cast hp)
  have hsq : Real.sqrt p ^ 2 = p := Real.sq_sqrt (by positivity)
  simp [floorN, Matrix.trace_fin_two]
  field_simp
  linear_combination (-(n : ℝ)) * hsq

theorem ll_floorN_det (p n : ℕ) (hp : 0 < p) : (floorN p n).det = 1 := by
  have hs : 0 < Real.sqrt p := Real.sqrt_pos.2 (by exact_mod_cast hp)
  have hsq : Real.sqrt p ^ 2 = p := Real.sq_sqrt (by positivity)
  simp [floorN, Matrix.det_fin_two]
  field_simp
  linear_combination -hsq

theorem ll_floorN_trace' (t p n : ℕ) (hp : 0 < p) (htpn : t + 2 = p * n ^ 2) :
    (floorN p n).trace = Real.sqrt ((t : ℝ) + 2) := by
  rw [ll_floorN_trace p n hp]
  have : ((t : ℝ) + 2) = (n : ℝ) ^ 2 * p := by
    have := congrArg (Nat.cast : ℕ → ℝ) htpn
    push_cast at this
    linear_combination this
  rw [this, Real.sqrt_mul (by positivity), Real.sqrt_sq (by positivity)]

/-- The floor element's larger eigenvalue, (√(t + 2) + √(t − 2))/2. -/
theorem ll_core (t p n : ℕ) (ht : 2 ≤ t) (hp : 0 < p) (htpn : t + 2 = p * n ^ 2) :
    IsLargerEigenvalue (floorN p n) ((Real.sqrt ((t : ℝ) + 2) + Real.sqrt ((t : ℝ) - 2)) / 2) := by
  have ht' : (2 : ℝ) ≤ t := by exact_mod_cast ht
  have ha : Real.sqrt ((t : ℝ) + 2) ^ 2 = t + 2 := Real.sq_sqrt (by positivity)
  have hb : Real.sqrt ((t : ℝ) - 2) ^ 2 = t - 2 := Real.sq_sqrt (by linarith)
  apply ll_isLarger_of
  · rw [ll_floorN_trace' t p n hp htpn, ll_floorN_det p n hp]
    linear_combination (1 / 4) * hb - (1 / 4) * ha
  · rw [ll_floorN_trace' t p n hp htpn]
    have := Real.sqrt_nonneg ((t : ℝ) - 2)
    linarith

/-! ## Helpers: the squarefree decomposition is unique -/

theorem ll_sqf_unique (p q a b : ℕ) (hp : Squarefree p) (hq : Squarefree q)
    (hpos : 0 < p * a ^ 2) (h : p * a ^ 2 = q * b ^ 2) : p = q ∧ a = b := by
  have ha : 0 < a := by
    rcases Nat.eq_zero_or_pos a with h0 | h0
    · subst h0; simp at hpos
    · exact h0
  have hp0 : 0 < p := by
    rcases Nat.eq_zero_or_pos p with h0 | h0
    · subst h0; simp at hpos
    · exact h0
  have hb : 0 < b := by
    rcases Nat.eq_zero_or_pos b with h0 | h0
    · subst h0
      exfalso
      have : p * a ^ 2 = 0 := by simpa using h
      exact (Nat.pos_iff_ne_zero.1 hpos) this
    · exact h0
  have hg0 : 0 < Nat.gcd a b := Nat.gcd_pos_of_pos_left b ha
  have hcop : Nat.Coprime (a / Nat.gcd a b) (b / Nat.gcd a b) := Nat.coprime_div_gcd_div_gcd hg0
  set g := Nat.gcd a b with hg
  set a' := a / g with ha'
  set b' := b / g with hb'
  have hA : a = g * a' := (Nat.mul_div_cancel' (Nat.gcd_dvd_left a b)).symm
  have hB : b = g * b' := (Nat.mul_div_cancel' (Nat.gcd_dvd_right a b)).symm
  have h' : p * a' ^ 2 = q * b' ^ 2 := by
    have h2 : (p * a' ^ 2) * g ^ 2 = (q * b' ^ 2) * g ^ 2 := by
      calc (p * a' ^ 2) * g ^ 2 = p * (g * a') ^ 2 := by ring
        _ = q * (g * b') ^ 2 := by rw [← hA, ← hB]; exact h
        _ = (q * b' ^ 2) * g ^ 2 := by ring
    exact Nat.eq_of_mul_eq_mul_right (by positivity) h2
  have ha1 : a' = 1 := by
    have hd : a' ^ 2 ∣ q * b' ^ 2 := ⟨p, by rw [← h']; ring⟩
    have hd' : a' ^ 2 ∣ q := (Nat.Coprime.pow 2 2 hcop).dvd_of_dvd_mul_right hd
    exact Nat.isUnit_iff.1 (hq a' (by rwa [← sq]))
  have hb1 : b' = 1 := by
    have hd : b' ^ 2 ∣ p * a' ^ 2 := ⟨q, by rw [h']; ring⟩
    have hd' : b' ^ 2 ∣ p := (Nat.Coprime.pow 2 2 hcop.symm).dvd_of_dvd_mul_right hd
    exact Nat.isUnit_iff.1 (hp b' (by rwa [← sq]))
  rw [ha1, hb1] at h'
  refine ⟨by simpa using h', ?_⟩
  rw [hA, hB, ha1, hb1]

/-! ## Helpers: the half-integer units (x + y√D)/2, x² − Dy² = ±4 -/

/-- r is a value (x + y√D)/2 with (x, y) a unit pair. -/
def llS (D : ℕ) (r : ℝ) : Prop :=
  ∃ x y : ℤ, IsUnitPair D x y ∧ r = ((x : ℝ) + y * Real.sqrt D) / 2

theorem ll_S_one (D : ℕ) : llS D 1 :=
  ⟨2, 0, Or.inl (by ring), by push_cast; ring⟩

theorem ll_S_neg {D : ℕ} {r : ℝ} (h : llS D r) : llS D (-r) := by
  obtain ⟨x, y, hxy, rfl⟩ := h
  refine ⟨-x, -y, ?_, by push_cast; ring⟩
  rcases hxy with h | h
  · exact Or.inl (by linear_combination h)
  · exact Or.inr (by linear_combination h)

theorem ll_S_inv {D : ℕ} {r : ℝ} (h : llS D r) : llS D r⁻¹ := by
  obtain ⟨x, y, hxy, rfl⟩ := h
  have hs : Real.sqrt D ^ 2 = D := Real.sq_sqrt (by positivity)
  rcases hxy with h | h
  · have hR : (x : ℝ) ^ 2 - D * (y : ℝ) ^ 2 = 4 := by exact_mod_cast h
    refine ⟨x, -y, Or.inl (by linear_combination h), ?_⟩
    apply inv_eq_of_mul_eq_one_right
    push_cast
    linear_combination (1 / 4) * hR - ((y : ℝ) ^ 2 / 4) * hs
  · have hR : (x : ℝ) ^ 2 - D * (y : ℝ) ^ 2 = -4 := by exact_mod_cast h
    refine ⟨-x, y, Or.inr (by linear_combination h), ?_⟩
    apply inv_eq_of_mul_eq_one_right
    push_cast
    linear_combination (-1 / 4) * hR + ((y : ℝ) ^ 2 / 4) * hs

theorem ll_S_ne_zero {D : ℕ} {r : ℝ} (h : llS D r) : r ≠ 0 := by
  obtain ⟨x, y, hxy, rfl⟩ := h
  have hs : Real.sqrt D ^ 2 = D := Real.sq_sqrt (by positivity)
  intro h0
  have hprod : (((x : ℝ) + y * Real.sqrt D) / 2) * (((x : ℝ) - y * Real.sqrt D) / 2) =
      ((x : ℝ) ^ 2 - D * (y : ℝ) ^ 2) / 4 := by
    linear_combination (-(y : ℝ) ^ 2 / 4) * hs
  rw [h0, zero_mul] at hprod
  rcases hxy with h | h
  · have hR : (x : ℝ) ^ 2 - D * (y : ℝ) ^ 2 = 4 := by exact_mod_cast h
    rw [hR] at hprod; norm_num at hprod
  · have hR : (x : ℝ) ^ 2 - D * (y : ℝ) ^ 2 = -4 := by exact_mod_cast h
    rw [hR] at hprod; norm_num at hprod

theorem ll_parity (D : ℕ) (hD4 : D % 4 = 0 ∨ D % 4 = 1) (x y : ℤ) (h : IsUnitPair D x y) :
    (D % 4 = 0 → Even x) ∧ (D % 4 = 1 → (Even x ↔ Even y)) := by
  have hsq : ∀ z : ℤ, Even (z ^ 2) ↔ Even z := fun z => Int.even_pow' two_ne_zero
  refine ⟨fun h0 => ?_, fun h1 => ?_⟩
  · obtain ⟨k, hk⟩ : ∃ k, D = 4 * k := ⟨D / 4, by omega⟩
    subst hk
    rw [← hsq]
    rcases h with h | h
    · exact ⟨2 * k * y ^ 2 + 2, by push_cast at h; linear_combination h⟩
    · exact ⟨2 * k * y ^ 2 - 2, by push_cast at h; linear_combination h⟩
  · obtain ⟨k, hk⟩ : ∃ k, D = 4 * k + 1 := ⟨D / 4, by omega⟩
    subst hk
    have he : Even (x ^ 2 - y ^ 2) := by
      rcases h with h | h
      · exact ⟨2 * k * y ^ 2 + 2, by push_cast at h; linear_combination h⟩
      · exact ⟨2 * k * y ^ 2 - 2, by push_cast at h; linear_combination h⟩
    rw [Int.even_sub, hsq, hsq] at he
    exact he

theorem ll_S_mul {D : ℕ} (hD4 : D % 4 = 0 ∨ D % 4 = 1) {r s : ℝ} (hr : llS D r) (hs : llS D s) :
    llS D (r * s) := by
  obtain ⟨x, y, hxy, rfl⟩ := hr
  obtain ⟨a, b, hab, rfl⟩ := hs
  have hsD : Real.sqrt D ^ 2 = D := Real.sq_sqrt (by positivity)
  obtain ⟨px0, px1⟩ := ll_parity D hD4 x y hxy
  obtain ⟨pa0, pa1⟩ := ll_parity D hD4 a b hab
  have hev : Even (x * a + D * y * b) ∧ Even (x * b + y * a) := by
    rcases hD4 with h0 | h1
    · have hDe : Even (D : ℤ) := by
        obtain ⟨k, hk⟩ : ∃ k, D = 4 * k := ⟨D / 4, by omega⟩
        exact ⟨2 * k, by rw [hk]; push_cast; ring⟩
      have ex := px0 h0
      have ea := pa0 h0
      simp only [Int.even_add, Int.even_mul]
      tauto
    · have hDo : ¬ Even (D : ℤ) := by
        obtain ⟨k, hk⟩ : ∃ k, D = 4 * k + 1 := ⟨D / 4, by omega⟩
        rw [hk, Int.not_even_iff_odd]
        exact ⟨2 * k, by push_cast; ring⟩
      have ex := px1 h1
      have ea := pa1 h1
      simp only [Int.even_add, Int.even_mul]
      tauto
  obtain ⟨⟨X, hX⟩, ⟨Y, hY⟩⟩ := hev
  have key : 4 * (X ^ 2 - D * Y ^ 2) = (x ^ 2 - D * y ^ 2) * (a ^ 2 - D * b ^ 2) := by
    linear_combination (-(x * a + D * y * b + (X + X))) * hX
      + ((D : ℤ) * (x * b + y * a + (Y + Y))) * hY
  refine ⟨X, Y, ?_, ?_⟩
  · rcases hxy with h1 | h1 <;> rcases hab with h2 | h2 <;> rw [h1, h2] at key
    · exact Or.inl (by linarith)
    · exact Or.inr (by linarith)
    · exact Or.inr (by linarith)
    · exact Or.inl (by linarith)
  · have hXR : (x : ℝ) * a + D * y * b = X + X := by exact_mod_cast hX
    have hYR : (x : ℝ) * b + y * a = Y + Y := by exact_mod_cast hY
    linear_combination (1 / 4 : ℝ) * hXR + (Real.sqrt D / 4) * hYR
      + ((y : ℝ) * b / 4) * hsD

theorem ll_S_zpow {D : ℕ} (hD4 : D % 4 = 0 ∨ D % 4 = 1) {ε : ℝ} (h : llS D ε) (k : ℤ) :
    llS D (ε ^ k) := by
  have h0 : ε ≠ 0 := ll_S_ne_zero h
  induction k using Int.induction_on with
  | zero => simpa using ll_S_one D
  | succ k ih =>
    rw [zpow_add_one₀ h0]
    exact ll_S_mul hD4 ih h
  | pred k ih =>
    rw [zpow_sub_one₀ h0]
    exact ll_S_mul hD4 ih (ll_S_inv h)

/-- "The least unit > 1 generates": the descent to `IsFundUnit`. -/
theorem ll_fund_of_min (D : ℕ) (hD4 : D % 4 = 0 ∨ D % 4 = 1) (u v : ℤ) (huv : IsUnitPair D u v)
    (h1 : 1 < ((u : ℝ) + v * Real.sqrt D) / 2)
    (hmin : ∀ x y : ℤ, IsUnitPair D x y → 1 < ((x : ℝ) + y * Real.sqrt D) / 2 →
      ((u : ℝ) + v * Real.sqrt D) / 2 ≤ ((x : ℝ) + y * Real.sqrt D) / 2) :
    IsFundUnit D u v := by
  refine ⟨huv, h1, fun x y hxy => ?_⟩
  set ε := ((u : ℝ) + v * Real.sqrt D) / 2 with hε
  set η := ((x : ℝ) + y * Real.sqrt D) / 2 with hη
  have hSε : llS D ε := ⟨u, v, huv, rfl⟩
  have hSη : llS D η := ⟨x, y, hxy, rfl⟩
  have hη0 : η ≠ 0 := ll_S_ne_zero hSη
  obtain ⟨n, hn1, hn2⟩ := exists_mem_Ico_zpow (abs_pos.2 hη0) h1
  have hεn : 0 < ε ^ n := zpow_pos (by linarith) n
  have hSabs : llS D |η| := by
    rcases abs_choice η with h | h
    · rw [h]; exact hSη
    · rw [h]; exact ll_S_neg hSη
  have hSζ : llS D (|η| * (ε ^ n)⁻¹) := ll_S_mul hD4 hSabs (ll_S_inv (ll_S_zpow hD4 hSε n))
  have hζ1 : 1 ≤ |η| * (ε ^ n)⁻¹ := by
    rw [le_mul_inv_iff₀ hεn, one_mul]; exact hn1
  have hζ2 : |η| * (ε ^ n)⁻¹ < ε := by
    rw [mul_inv_lt_iff₀ hεn]
    rw [zpow_add_one₀ (by linarith)] at hn2
    linarith [mul_comm (ε ^ n) ε]
  have hζ : |η| * (ε ^ n)⁻¹ = 1 := by
    rcases hζ1.lt_or_eq with h | h
    · exfalso
      obtain ⟨a, b, hab, hζe⟩ := hSζ
      rw [hζe] at h hζ2
      have := hmin a b hab h
      linarith
    · exact h.symm
  have habs : |η| = ε ^ n := (mul_inv_eq_one₀ hεn.ne').1 hζ
  refine ⟨n, ?_⟩
  rcases abs_choice η with h | h
  · left; rw [← h, habs]
  · right; rw [← habs, h, neg_neg]

/-- A finite certificate for `IsFundUnit`: no unit pair with 0 < y < v, and at y = v nothing below
u. Both conditions are bounded, so they are decided. -/
theorem ll_fund_of_check (D : ℕ) (hD4 : D % 4 = 0 ∨ D % 4 = 1) (hD3 : 3 ≤ D) (u v B : ℕ)
    (hu : 0 < u) (hv : 0 < v) (huv : IsUnitPair D u v) (hB : D * v * v + 4 ≤ B * B)
    (hlow : ∀ y : ℕ, y < v → ∀ x : ℕ, x < B → 0 < y →
      x * x ≠ D * y * y + 4 ∧ x * x + 4 ≠ D * y * y)
    (htop : ∀ x : ℕ, x < B → x * x + 4 = D * v * v → u ≤ x) :
    IsFundUnit D u v := by
  have hs0 : 0 < Real.sqrt D := Real.sqrt_pos.2 (by exact_mod_cast (by omega : 0 < D))
  have hsD : Real.sqrt D ^ 2 = D := Real.sq_sqrt (by positivity)
  have huR : (0 : ℝ) < u := by exact_mod_cast hu
  have hvR : (0 : ℝ) < v := by exact_mod_cast hv
  have hD3R : (3 : ℝ) ≤ D := by exact_mod_cast hD3
  apply ll_fund_of_min D hD4 u v huv
  · -- ε > 1
    have hvs : 1 < (v : ℝ) * Real.sqrt D := by
      have : (1 : ℝ) ≤ v := by exact_mod_cast hv
      have h3 : (1 : ℝ) < Real.sqrt D := by
        rw [Real.lt_sqrt (by norm_num)]; linarith
      nlinarith
    push_cast
    have : (1 : ℝ) ≤ u := by exact_mod_cast hu
    linarith
  · intro x y hxy hη
    -- (x + y√D)(x − y√D) = ±4 and x + y√D > 2 give x > 0, y > 0
    have hprod : ((x : ℝ) + y * Real.sqrt D) * ((x : ℝ) - y * Real.sqrt D) = 4 ∨
        ((x : ℝ) + y * Real.sqrt D) * ((x : ℝ) - y * Real.sqrt D) = -4 := by
      rcases hxy with h | h
      · left
        have hR : (x : ℝ) ^ 2 - D * (y : ℝ) ^ 2 = 4 := by exact_mod_cast h
        linear_combination hR - (y : ℝ) ^ 2 * hsD
      · right
        have hR : (x : ℝ) ^ 2 - D * (y : ℝ) ^ 2 = -4 := by exact_mod_cast h
        linear_combination hR - (y : ℝ) ^ 2 * hsD
    have hP : 2 < (x : ℝ) + y * Real.sqrt D := by linarith
    have hQ1 : (x : ℝ) - y * Real.sqrt D < 2 := by
      by_contra hc; push_neg at hc
      rcases hprod with h | h <;> nlinarith
    have hQ2 : -2 < (x : ℝ) - y * Real.sqrt D := by
      by_contra hc; push_neg at hc
      rcases hprod with h | h <;> nlinarith
    have hx0 : (0 : ℝ) < x := by linarith
    have hys : (0 : ℝ) < y * Real.sqrt D := by linarith
    have hy0 : (0 : ℝ) < y := by
      by_contra hc; push_neg at hc
      nlinarith
    have hxz : 0 < x := by exact_mod_cast hx0
    have hyz : 0 < y := by exact_mod_cast hy0
    -- the integer claim: u ≤ x and v ≤ y
    suffices hle : (u : ℤ) ≤ x ∧ (v : ℤ) ≤ y by
      have h1 : (u : ℝ) ≤ x := by exact_mod_cast hle.1
      have h2 : (v : ℝ) ≤ y := by exact_mod_cast hle.2
      push_cast
      have : (v : ℝ) * Real.sqrt D ≤ y * Real.sqrt D :=
        mul_le_mul_of_nonneg_right h2 hs0.le
      linarith
    lift x to ℕ using hxz.le
    lift y to ℕ using hyz.le
    have hxy' : x * x = D * y * y + 4 ∨ x * x + 4 = D * y * y := by
      rcases hxy with h | h
      · left
        have : ((x * x : ℕ) : ℤ) = ((D * y * y + 4 : ℕ) : ℤ) := by
          push_cast; linear_combination h
        exact_mod_cast this
      · right
        have : ((x * x + 4 : ℕ) : ℤ) = ((D * y * y : ℕ) : ℤ) := by
          push_cast; linear_combination h
        exact_mod_cast this
    have huv' : u * u = D * v * v + 4 ∨ u * u + 4 = D * v * v := by
      rcases huv with h | h
      · left
        have : ((u * u : ℕ) : ℤ) = ((D * v * v + 4 : ℕ) : ℤ) := by
          push_cast; linear_combination h
        exact_mod_cast this
      · right
        have : ((u * u + 4 : ℕ) : ℤ) = ((D * v * v : ℕ) : ℤ) := by
          push_cast; linear_combination h
        exact_mod_cast this
    have hy1 : 0 < y := by exact_mod_cast hyz
    rcases lt_trichotomy y v with hlt | heq | hgt
    · exfalso
      have hxB : x < B := by
        by_contra hc; push_neg at hc
        have h1 : B * B ≤ x * x := Nat.mul_le_mul hc hc
        have h2 : D * y * y < D * v * v := by
          have hyy : y * y < v * v := Nat.mul_self_lt_mul_self hlt
          have h3 : D * (y * y) < D * (v * v) := Nat.mul_lt_mul_of_pos_left hyy (by omega)
          have e1 : D * y * y = D * (y * y) := by ring
          have e2 : D * v * v = D * (v * v) := by ring
          omega
        rcases hxy' with h | h <;> omega
      obtain ⟨h1, h2⟩ := hlow y hlt x hxB hy1
      rcases hxy' with h | h
      · exact h1 h
      · exact h2 h
    · subst heq
      refine ⟨?_, le_refl _⟩
      have : u ≤ x := by
        rcases hxy' with h | h
        · -- x² = Dv² + 4 ≥ u²
          by_contra hc; push_neg at hc
          have := Nat.mul_self_lt_mul_self hc
          rcases huv' with h' | h' <;> omega
        · have hxB : x < B := by
            by_contra hc; push_neg at hc
            have h1 : B * B ≤ x * x := Nat.mul_le_mul hc hc
            omega
          exact htop x hxB h
      exact_mod_cast this
    · refine ⟨?_, by exact_mod_cast hgt.le⟩
      have : u ≤ x := by
        by_contra hc; push_neg at hc
        have h1 := Nat.mul_self_lt_mul_self hc
        -- y ≥ v + 1, so D y² − 4 ≥ D v² + 4 ≥ u²
        have hy2 : (v + 1) * (v + 1) ≤ y * y := Nat.mul_le_mul hgt hgt
        have h3 : D * ((v + 1) * (v + 1)) ≤ D * (y * y) := Nat.mul_le_mul_left D hy2
        have h4 : D * v * v + 8 ≤ D * ((v + 1) * (v + 1)) := by nlinarith
        have h5 : D * y * y = D * (y * y) := by ring
        rcases hxy' with h | h <;> rcases huv' with h' | h' <;> omega
      exact_mod_cast this

/-- Positivity of the coordinates of a fundamental unit of norm −1. -/
theorem ll_pos_of_fund (D : ℕ) (hD1 : 1 < D) (u v : ℤ) (hε : IsFundUnit D u v)
    (hN : u ^ 2 - D * v ^ 2 = -4) : 0 < u ∧ 0 < v := by
  have hs0 : 0 < Real.sqrt D := Real.sqrt_pos.2 (by exact_mod_cast (by omega : 0 < D))
  have hsD : Real.sqrt D ^ 2 = D := Real.sq_sqrt (by positivity)
  have hR : (u : ℝ) ^ 2 - D * (v : ℝ) ^ 2 = -4 := by exact_mod_cast hN
  have hprod : ((u : ℝ) + v * Real.sqrt D) * ((u : ℝ) - v * Real.sqrt D) = -4 := by
    linear_combination hR - (v : ℝ) ^ 2 * hsD
  have hP : 2 < (u : ℝ) + v * Real.sqrt D := by linarith [hε.2.1]
  have hQ1 : (u : ℝ) - v * Real.sqrt D < 0 := by
    by_contra hc; push_neg at hc; nlinarith
  have hQ2 : -2 < (u : ℝ) - v * Real.sqrt D := by
    by_contra hc; push_neg at hc; nlinarith
  have hu0 : (0 : ℝ) < u := by linarith
  have hvs : (0 : ℝ) < v * Real.sqrt D := by linarith
  have hv0 : (0 : ℝ) < v := by
    by_contra hc; push_neg at hc; nlinarith
  exact ⟨by exact_mod_cast hu0, by exact_mod_cast hv0⟩

/-- At t = u² + 2 with u, v ≥ 0 and u² − Dv² = −4, the floor's larger eigenvalue is (u + v√D)/2. -/
theorem ll_eps_larger (D : ℕ) (u v : ℤ) (hu : 0 ≤ u) (hv : 0 ≤ v) (hN : u ^ 2 - D * v ^ 2 = -4)
    (t p n : ℕ) (ht : (t : ℤ) = u ^ 2 + 2) (hp : 0 < p) (htpn : t + 2 = p * n ^ 2) :
    IsLargerEigenvalue (floorN p n) (((u : ℝ) + v * Real.sqrt D) / 2) := by
  have htR : (t : ℝ) = (u : ℝ) ^ 2 + 2 := by exact_mod_cast ht
  have hR : (u : ℝ) ^ 2 - D * (v : ℝ) ^ 2 = -4 := by exact_mod_cast hN
  have huR : (0 : ℝ) ≤ u := by exact_mod_cast hu
  have hvR : (0 : ℝ) ≤ v := by exact_mod_cast hv
  have h2 : 2 ≤ t := by
    have : (2 : ℤ) ≤ t := by rw [ht]; nlinarith
    exact_mod_cast this
  have e1 : Real.sqrt ((t : ℝ) + 2) = v * Real.sqrt D := by
    have : (t : ℝ) + 2 = (v : ℝ) ^ 2 * D := by linear_combination htR + hR
    rw [this, Real.sqrt_mul (by positivity), Real.sqrt_sq hvR]
  have e2 : Real.sqrt ((t : ℝ) - 2) = u := by
    have : (t : ℝ) - 2 = (u : ℝ) ^ 2 := by linear_combination htR
    rw [this, Real.sqrt_sq huR]
  have := ll_core t p n h2 hp htpn
  rw [e1, e2] at this
  convert this using 1
  ring

/-! ## Helpers: degrees over ℚ -/

theorem ll_rat_sep (a : ℝ) (A : ℕ) (ha : a ^ 2 = A) (ha0 : 0 ≤ a) (hA : ¬ IsSquare A)
    (p q : ℚ) (h : (p : ℝ) + q * a = 0) : p = 0 ∧ q = 0 := by
  have hirr : Irrational a := by
    have : a = Real.sqrt A := by rw [← ha, Real.sqrt_sq ha0]
    rw [this]; exact irrational_sqrt_natCast_iff.2 hA
  by_cases hq : q = 0
  · subst hq
    simp at h
    exact ⟨h, rfl⟩
  · exfalso
    apply hirr
    refine ⟨-p / q, ?_⟩
    have hq' : (q : ℝ) ≠ 0 := by exact_mod_cast hq
    push_cast
    field_simp
    linear_combination -h

theorem ll_rat_nsq (A : ℕ) (hA : ¬ IsSquare A) (q r : ℚ) (h : q ^ 2 = A * r ^ 2) : r = 0 := by
  by_contra hr
  apply hA
  rw [← Rat.isSquare_natCast_iff]
  refine ⟨q / r, ?_⟩
  field_simp
  linear_combination -h

theorem ll_lin4 (a b : ℝ) (A B : ℕ) (ha : a ^ 2 = A) (hb : b ^ 2 = B) (ha0 : 0 ≤ a)
    (hb0 : 0 ≤ b) (hA : ¬ IsSquare A) (hB : ¬ IsSquare B) (hAB : ¬ IsSquare (A * B))
    (hApos : 0 < A) (x y z w : ℚ) (h : (x : ℝ) + y * a + z * b + w * (a * b) = 0) :
    x = 0 ∧ y = 0 ∧ z = 0 ∧ w = 0 := by
  obtain ⟨E1, -⟩ := ll_rat_sep a A ha ha0 hA (x ^ 2 + y ^ 2 * A - B * z ^ 2 - A * B * w ^ 2)
    (2 * x * y - 2 * B * z * w) (by
      push_cast
      linear_combination (x + y * a - (z + w * a) * b) * h + (w ^ 2 * B - y ^ 2) * ha
        + (z ^ 2 + 2 * z * w * a + w ^ 2 * a ^ 2) * hb)
  obtain ⟨E2, -⟩ := ll_rat_sep b B hb hb0 hB (x ^ 2 + z ^ 2 * B - A * y ^ 2 - A * B * w ^ 2)
    (2 * x * z - 2 * A * y * w) (by
      push_cast
      linear_combination (x + z * b - (y + w * b) * a) * h + (w ^ 2 * A - z ^ 2) * hb
        + (y ^ 2 + 2 * y * w * b + w ^ 2 * b ^ 2) * ha)
  have hw : w = 0 := ll_rat_nsq (A * B) hAB x w (by push_cast; linear_combination (E1 + E2) / 2)
  have hx : x = 0 := by
    subst hw
    have : x ^ 2 = 0 := by linear_combination (E1 + E2) / 2
    exact pow_eq_zero_iff (two_ne_zero) |>.1 this
  have hz : z = 0 :=
    ll_rat_nsq (A * B) hAB (A * y) z (by push_cast; linear_combination (A : ℚ) * (E1 - E2) / 2)
  have hy : y = 0 := by
    subst hz
    have hA' : (A : ℚ) ≠ 0 := by exact_mod_cast hApos.ne'
    have : (A : ℚ) * y ^ 2 = 0 := by linear_combination (E1 - E2) / 2
    rcases mul_eq_zero.1 this with h' | h'
    · exact absurd h' hA'
    · exact pow_eq_zero_iff (two_ne_zero) |>.1 h'
  exact ⟨hx, hy, hz, hw⟩

theorem ll_nsq_dec (c : ℕ) (h : ∀ r : ℕ, r < c + 1 → r * r ≠ c) : ¬ IsSquare c := by
  rintro ⟨r, hr⟩
  have := Nat.le_mul_self r
  exact h r (by omega) hr.symm

theorem ll_not_both (t : ℕ) (ht : 3 ≤ t) : ¬ (IsSquare (t + 2) ∧ IsSquare (t - 2)) := by
  rintro ⟨⟨k, hk⟩, ⟨m, hm⟩⟩
  have e : k * k = m * m + 4 := by omega
  have hkm : m < k := by
    by_contra hc; push_neg at hc
    have := Nat.mul_le_mul hc hc
    omega
  rcases Nat.lt_or_ge k (m + 2) with h | h
  · have hk' : k = m + 1 := by omega
    subst hk'
    have : (m + 1) * (m + 1) = m * m + 2 * m + 1 := by ring
    omega
  · have h2 := Nat.mul_le_mul h h
    have : (m + 2) * (m + 2) = m * m + 4 * m + 4 := by ring
    have hm1 : 1 ≤ m := by
      rcases Nat.eq_zero_or_pos m with h0 | h0
      · subst h0; omega
      · exact h0
    omega

theorem ll_nsq_prod (t : ℕ) (ht : 3 ≤ t) : ¬ IsSquare ((t + 2) * (t - 2)) := by
  rintro ⟨r, hr⟩
  obtain ⟨s, rfl⟩ : ∃ s, t = s + 2 := ⟨t - 2, by omega⟩
  have e : (s + 2 + 2) * (s + 2 - 2) = s * s + 4 * s := by
    rw [Nat.add_sub_cancel]; ring
  rw [e] at hr
  rcases Nat.lt_or_ge r (s + 2) with h | h
  · have h1 : r ≤ s + 1 := by omega
    have h2 := Nat.mul_le_mul h1 h1
    have : (s + 1) * (s + 1) = s * s + 2 * s + 1 := by ring
    omega
  · have h2 := Nat.mul_le_mul h h
    have : (s + 2) * (s + 2) = s * s + 4 * s + 4 := by ring
    omega

open Polynomial in
theorem ll_deg_two (μ : ℝ) (c d : ℚ) (h : μ ^ 2 - c * μ + d = 0)
    (hirr : μ ∉ Set.range ((↑) : ℚ → ℝ)) :
    Module.finrank ℚ (IntermediateField.adjoin ℚ ({μ} : Set ℝ)) = 2 := by
  have hmon : (X ^ 2 - C c * X + C d : ℚ[X]).Monic := by monicity!
  have hP : aeval μ (X ^ 2 - C c * X + C d : ℚ[X]) = 0 := by
    simp only [map_add, map_sub, map_mul, map_pow, aeval_X, aeval_C, eq_ratCast]
    exact h
  have hint : IsIntegral ℚ μ := ⟨_, hmon, by rwa [← aeval_def]⟩
  rw [IntermediateField.adjoin.finrank hint]
  apply le_antisymm
  · have hd : (X ^ 2 - C c * X + C d : ℚ[X]).natDegree ≤ 2 := by compute_degree
    exact (natDegree_le_natDegree (minpoly.min ℚ μ hmon hP)).trans hd
  · refine (minpoly.two_le_natDegree_iff hint).2 ?_
    rintro ⟨q, hq⟩
    exact hirr ⟨q, by rw [← hq, eq_ratCast]⟩

open Polynomial in
theorem ll_deg_four (t : ℕ) (ht : 3 ≤ t) (h1 : ¬ IsSquare (t + 2)) (h2 : ¬ IsSquare (t - 2)) :
    Module.finrank ℚ (IntermediateField.adjoin ℚ
      ({(Real.sqrt ((t : ℝ) + 2) + Real.sqrt ((t : ℝ) - 2)) / 2} : Set ℝ)) = 4 := by
  have ht' : (2 : ℝ) ≤ t := by exact_mod_cast (by omega : 2 ≤ t)
  set a := Real.sqrt ((t : ℝ) + 2) with ha_def
  set b := Real.sqrt ((t : ℝ) - 2) with hb_def
  have ha : a ^ 2 = (t : ℝ) + 2 := Real.sq_sqrt (by positivity)
  have hb : b ^ 2 = (t : ℝ) - 2 := Real.sq_sqrt (by linarith)
  have haN : a ^ 2 = ((t + 2 : ℕ) : ℝ) := by push_cast; exact ha
  have hbN : b ^ 2 = ((t - 2 : ℕ) : ℝ) := by rw [Nat.cast_sub (by omega)]; push_cast; exact hb
  have ha0 : 0 ≤ a := Real.sqrt_nonneg _
  have hb0 : 0 ≤ b := Real.sqrt_nonneg _
  set μ := (a + b) / 2 with hμ
  have hP : aeval μ (X ^ 4 - C (t : ℚ) * X ^ 2 + 1 : ℚ[X]) = 0 := by
    simp only [map_add, map_sub, map_mul, map_pow, aeval_X, aeval_C, eq_ratCast, map_one]
    push_cast
    have hμ2 : μ ^ 2 = ((t : ℝ) + a * b) / 2 := by
      rw [hμ]; linear_combination (1 / 4) * ha + (1 / 4) * hb
    have hab2 : (a * b) ^ 2 = (t : ℝ) ^ 2 - 4 := by
      linear_combination b ^ 2 * ha + ((t : ℝ) + 2) * hb
    linear_combination (μ ^ 2 + ((t : ℝ) + a * b) / 2 - t) * hμ2 + (1 / 4) * hab2
  have hmon : (X ^ 4 - C (t : ℚ) * X ^ 2 + 1 : ℚ[X]).Monic := by monicity!
  have hint : IsIntegral ℚ μ := ⟨_, hmon, by rwa [← aeval_def]⟩
  rw [IntermediateField.adjoin.finrank hint]
  apply le_antisymm
  · have hd : (X ^ 4 - C (t : ℚ) * X ^ 2 + 1 : ℚ[X]).natDegree ≤ 4 := by compute_degree
    exact (natDegree_le_natDegree (minpoly.min ℚ μ hmon hP)).trans hd
  · by_contra hlt
    push_neg at hlt
    have hm := minpoly.aeval ℚ μ
    rw [aeval_eq_sum_range' hlt] at hm
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, pow_zero, pow_one,
      Algebra.smul_def, eq_ratCast, mul_one] at hm
    set c0 := (minpoly ℚ μ).coeff 0
    set c1 := (minpoly ℚ μ).coeff 1
    set c2 := (minpoly ℚ μ).coeff 2
    set c3 := (minpoly ℚ μ).coeff 3
    obtain ⟨hx, hy, hz, hw⟩ := ll_lin4 a b (t + 2) (t - 2) haN hbN ha0 hb0 h1 h2
      (ll_nsq_prod t ht) (by omega) (c0 + c2 * t / 2) (c1 / 2 + c3 * (t - 1) / 2)
      (c1 / 2 + c3 * (t + 1) / 2) (c2 / 2) (by
        push_cast
        rw [hμ] at hm
        linear_combination hm - ((c2 : ℝ) / 4 + (c3 : ℝ) * (a + 3 * b) / 8) * ha
          - ((c2 : ℝ) / 4 + (c3 : ℝ) * (3 * a + b) / 8) * hb)
    have e2 : c2 = 0 := by linear_combination 2 * hw
    have e0 : c0 = 0 := by linear_combination hx - (t : ℚ) * hw
    have e3 : c3 = 0 := by linear_combination hz - hy
    have e1 : c1 = 0 := by linear_combination 2 * hy - ((t : ℚ) - 1) * e3
    apply minpoly.ne_zero hint
    ext i
    rw [coeff_zero]
    rcases Nat.lt_or_ge i 4 with hi | hi
    · interval_cases i
      · exact e0
      · exact e1
      · exact e2
      · exact e3
    · exact coeff_eq_zero_of_natDegree_lt (lt_of_lt_of_le hlt hi)

theorem ll_degree (t : ℕ) (ht : 3 ≤ t) :
    (Module.finrank ℚ (IntermediateField.adjoin ℚ
      ({(Real.sqrt ((t : ℝ) + 2) + Real.sqrt ((t : ℝ) - 2)) / 2} : Set ℝ)) = 2 ↔
        IsSquare (t + 2) ∨ IsSquare (t - 2)) ∧
    (¬ IsSquare (t + 2) → ¬ IsSquare (t - 2) →
      Module.finrank ℚ (IntermediateField.adjoin ℚ
        ({(Real.sqrt ((t : ℝ) + 2) + Real.sqrt ((t : ℝ) - 2)) / 2} : Set ℝ)) = 4) := by
  have ht' : (2 : ℝ) ≤ t := by exact_mod_cast (by omega : 2 ≤ t)
  have ha : Real.sqrt ((t : ℝ) + 2) ^ 2 = (t : ℝ) + 2 := Real.sq_sqrt (by positivity)
  have hb : Real.sqrt ((t : ℝ) - 2) ^ 2 = (t : ℝ) - 2 := Real.sq_sqrt (by linarith)
  have haN : Real.sqrt ((t : ℝ) + 2) ^ 2 = ((t + 2 : ℕ) : ℝ) := by push_cast; exact ha
  have hbN : Real.sqrt ((t : ℝ) - 2) ^ 2 = ((t - 2 : ℕ) : ℝ) := by
    rw [Nat.cast_sub (by omega)]; push_cast; exact hb
  have two : IsSquare (t + 2) ∨ IsSquare (t - 2) → Module.finrank ℚ (IntermediateField.adjoin ℚ
      ({(Real.sqrt ((t : ℝ) + 2) + Real.sqrt ((t : ℝ) - 2)) / 2} : Set ℝ)) = 2 := by
    rintro (⟨k, hk⟩ | ⟨m, hm⟩)
    · have hnb : ¬ IsSquare (t - 2) := fun h' => ll_not_both t ht ⟨⟨k, hk⟩, h'⟩
      have hak : Real.sqrt ((t : ℝ) + 2) = k := by
        have : (t : ℝ) + 2 = (k : ℝ) ^ 2 := by
          have := congrArg (Nat.cast : ℕ → ℝ) hk; push_cast at this; linear_combination this
        rw [this, Real.sqrt_sq (by positivity)]
      apply ll_deg_two _ (k : ℚ) 1
      · push_cast
        rw [hak]
        have hk' : (t : ℝ) + 2 = (k : ℝ) ^ 2 := by rw [← hak, ha]
        linear_combination (1 / 4) * hb + (1 / 4) * hk'
      · rintro ⟨q, hq⟩
        have := ll_rat_sep _ _ hbN (Real.sqrt_nonneg _) hnb (k - 2 * q) 1 (by
          push_cast; rw [hq, hak]; ring)
        exact one_ne_zero this.2
    · have hna : ¬ IsSquare (t + 2) := fun h' => ll_not_both t ht ⟨h', ⟨m, hm⟩⟩
      have hbm : Real.sqrt ((t : ℝ) - 2) = m := by
        have : (t : ℝ) - 2 = (m : ℝ) ^ 2 := by
          have := congrArg (Nat.cast : ℕ → ℝ) hm
          rw [Nat.cast_sub (by omega)] at this; push_cast at this; linear_combination this
        rw [this, Real.sqrt_sq (by positivity)]
      apply ll_deg_two _ (m : ℚ) (-1)
      · push_cast
        rw [hbm]
        have hm' : (t : ℝ) - 2 = (m : ℝ) ^ 2 := by rw [← hbm, hb]
        linear_combination (1 / 4) * ha + (1 / 4) * hm'
      · rintro ⟨q, hq⟩
        have := ll_rat_sep _ _ haN (Real.sqrt_nonneg _) hna (m - 2 * q) 1 (by
          push_cast; rw [hq, hbm]; ring)
        exact one_ne_zero this.2
  refine ⟨⟨fun h => ?_, two⟩, ll_deg_four t ht⟩
  by_contra hc
  push_neg at hc
  rw [ll_deg_four t ht hc.1 hc.2] at h
  norm_num at h

theorem ll_sqf (n : ℕ) (hn : 0 < n) (h : ∀ k ∈ Finset.Icc 2 n, ¬ (k * k ∣ n)) : Squarefree n := by
  intro x hx
  rw [Nat.isUnit_iff]
  by_contra hx1
  have hx0 : x ≠ 0 := by
    rintro rfl
    simp at hx
    omega
  have hxn : x ≤ n := Nat.le_of_dvd hn (dvd_trans (dvd_mul_right x x) hx)
  exact h x (Finset.mem_Icc.mpr ⟨by omega, hxn⟩) hx

/-! ## RA-022 -/

theorem ra_022_level_law_general (D : ℕ) (hD : IsFundDisc D) (hD1 : 1 < D) (u v : ℕ)
    (huv : (u : ℤ) ^ 2 - D * v ^ 2 = -4) :
    let ε : ℝ := (u + v * Real.sqrt D) / 2
    let ε' : ℝ := (u - v * Real.sqrt D) / 2
    ∃ t p n : ℕ, t = u ^ 2 + 2 ∧ ε ^ 2 + ε' ^ 2 = t ∧
      t + 2 = u ^ 2 + 4 ∧ u ^ 2 + 4 = v ^ 2 * D ∧
      Squarefree p ∧ (∃ s : ℕ, D = p * s ^ 2 ∧ n = v * s) ∧ t + 2 = p * n ^ 2 ∧
      (∀ p' n' : ℕ, Squarefree p' → t + 2 = p' * n' ^ 2 → p' = p ∧ n' = n) ∧
      (n : ℝ) = v * Real.sqrt ((D : ℝ) / p) ∧
      IsLargerEigenvalue (floorN p n) ε := by
  intro ε ε'
  obtain ⟨p, s, hps, hp⟩ := Nat.sq_mul_squarefree D
  have hp0 : 0 < p := Nat.pos_of_ne_zero hp.ne_zero
  have hs0 : 0 < s := by
    rcases Nat.eq_zero_or_pos s with h | h
    · subst h; simp at hps; omega
    · exact h
  have hnat : u ^ 2 + 4 = v ^ 2 * D := by
    have : ((u ^ 2 + 4 : ℕ) : ℤ) = ((v ^ 2 * D : ℕ) : ℤ) := by
      push_cast; linear_combination huv
    exact_mod_cast this
  have htpn : u ^ 2 + 2 + 2 = p * (v * s) ^ 2 := by
    rw [show u ^ 2 + 2 + 2 = u ^ 2 + 4 by ring, hnat, ← hps]; ring
  have hsD : Real.sqrt D ^ 2 = D := Real.sq_sqrt (by positivity)
  have hnatR : (u : ℝ) ^ 2 + 4 = (v : ℝ) ^ 2 * D := by exact_mod_cast hnat
  refine ⟨u ^ 2 + 2, p, v * s, rfl, ?_, by ring, hnat, hp, ⟨s, by rw [← hps]; ring, rfl⟩,
    htpn, ?_, ?_, ?_⟩
  · show (((u : ℝ) + v * Real.sqrt D) / 2) ^ 2 + (((u : ℝ) - v * Real.sqrt D) / 2) ^ 2 =
      ((u ^ 2 + 2 : ℕ) : ℝ)
    push_cast
    linear_combination ((v : ℝ) ^ 2 / 2) * hsD - (1 / 2) * hnatR
  · intro p' n' hp' h'
    have hpos : 0 < p' * n' ^ 2 := by rw [← h']; omega
    obtain ⟨h1, h2⟩ := ll_sqf_unique p' p n' (v * s) hp' hp hpos (by rw [← h', htpn])
    exact ⟨h1, h2⟩
  · have hDp : (D : ℝ) / p = (s : ℝ) ^ 2 := by
      have hp0' : (p : ℝ) ≠ 0 := by exact_mod_cast hp0.ne'
      rw [← hps]; push_cast; field_simp
    rw [hDp, Real.sqrt_sq (by positivity)]
    push_cast; ring
  · have := ll_eps_larger D u v (by positivity) (by positivity) huv (u ^ 2 + 2) p (v * s)
      (by push_cast; ring) hp0 htpn
    show IsLargerEigenvalue (floorN p (v * s)) (((u : ℝ) + v * Real.sqrt D) / 2)
    simpa using this

theorem ra_022_level_law (D : ℕ) (hD : IsFundDisc D) (hD1 : 1 < D) (u v : ℤ)
    (hε : IsFundUnit D u v) (hN : u ^ 2 - D * v ^ 2 = -4) :
    let ε : ℝ := (u + v * Real.sqrt D) / 2
    let ε' : ℝ := (u - v * Real.sqrt D) / 2
    ∃ t p n : ℕ, (t : ℤ) = u ^ 2 + 2 ∧ ε ^ 2 + ε' ^ 2 = t ∧
      (t : ℤ) + 2 = u ^ 2 + 4 ∧ u ^ 2 + 4 = v ^ 2 * D ∧
      Squarefree p ∧ (∃ s : ℕ, D = p * s ^ 2 ∧ (n : ℤ) = v * s) ∧ t + 2 = p * n ^ 2 ∧
      (∀ p' n' : ℕ, Squarefree p' → t + 2 = p' * n' ^ 2 → p' = p ∧ n' = n) ∧
      (n : ℝ) = v * Real.sqrt ((D : ℝ) / p) ∧
      IsLargerEigenvalue (floorN p n) ε := by
  obtain ⟨hu, hv⟩ := ll_pos_of_fund D hD1 u v hε hN
  lift u to ℕ using hu.le
  lift v to ℕ using hv.le
  intro ε ε'
  obtain ⟨t, p, n, h1, h2, h3, h4, h5, ⟨s, hs1, hs2⟩, h6, h7, h8, h9⟩ :=
    ra_022_level_law_general D hD hD1 u v hN
  refine ⟨t, p, n, by exact_mod_cast h1, ?_, by rw [h1]; push_cast; ring,
    by exact_mod_cast h4, h5, ⟨s, hs1, by exact_mod_cast hs2⟩, h6, h7, ?_, ?_⟩
  · simpa [ε, ε'] using h2
  · simpa using h8
  · simpa [ε] using h9

/-! ## RA-030 -/

theorem ra_030_kernel_minimal (t p n₀ : ℕ) (ht : 3 ≤ t) (hp : Squarefree p)
    (h₀ : t + 2 = p * n₀ ^ 2) :
    (0 < p ∧ 0 < n₀ ∧ p * n₀ ^ 2 = t + 2) ∧
      ∀ Q n : ℕ, 0 < Q → 0 < n → Q * n ^ 2 = t + 2 → p ≤ Q := by
  have hp0 : 0 < p := Nat.pos_of_ne_zero hp.ne_zero
  have hn0 : 0 < n₀ := by
    rcases Nat.eq_zero_or_pos n₀ with h | h
    · subst h; simp at h₀
    · exact h
  refine ⟨⟨hp0, hn0, h₀.symm⟩, fun Q n hQ hn hQn => ?_⟩
  obtain ⟨q, s, hqs, hq⟩ := Nat.sq_mul_squarefree Q
  have hs0 : 0 < s := by
    rcases Nat.eq_zero_or_pos s with h | h
    · subst h; simp at hqs; omega
    · exact h
  have hpos : 0 < q * (s * n) ^ 2 := by
    have hq0 : 0 < q := Nat.pos_of_ne_zero hq.ne_zero
    positivity
  obtain ⟨h1, -⟩ := ll_sqf_unique q p (s * n) n₀ hq hp hpos (by
    rw [← h₀, ← hQn, ← hqs]; ring)
  subst h1
  rw [← hqs]
  exact Nat.le_mul_of_pos_left q (by positivity)

theorem ra_030_not_only :
    ∃ t p n₀ Q n : ℕ, 3 ≤ t ∧ Squarefree p ∧ t + 2 = p * n₀ ^ 2 ∧
      0 < Q ∧ 0 < n ∧ Q * n ^ 2 = t + 2 ∧ Q ≠ p := by
  exact ⟨7, 1, 3, 9, 1, by norm_num, squarefree_one, by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num⟩

/-! ## RA-033 -/

theorem ra_033_degree_dichotomy (t p n : ℕ) (ht : 3 ≤ t) (hp : Squarefree p)
    (htpn : t + 2 = p * n ^ 2) :
    ∃ μ : ℝ, IsLargerEigenvalue (floorN p n) μ ∧
      μ + μ⁻¹ = Real.sqrt (t + 2) ∧ μ - μ⁻¹ = Real.sqrt (t - 2) ∧
      IntermediateField.adjoin ℚ ({Real.sqrt (t + 2), Real.sqrt (t - 2)} : Set ℝ) ≤
        IntermediateField.adjoin ℚ ({μ} : Set ℝ) ∧
      (Module.finrank ℚ (IntermediateField.adjoin ℚ ({μ} : Set ℝ)) = 2 ↔
        IsSquare (t + 2) ∨ IsSquare (t - 2)) ∧
      (¬ IsSquare (t + 2) → ¬ IsSquare (t - 2) →
        Module.finrank ℚ (IntermediateField.adjoin ℚ ({μ} : Set ℝ)) = 4) := by
  have hp0 : 0 < p := Nat.pos_of_ne_zero hp.ne_zero
  have ht' : (2 : ℝ) ≤ t := by exact_mod_cast (by omega : 2 ≤ t)
  have ha : Real.sqrt ((t : ℝ) + 2) ^ 2 = (t : ℝ) + 2 := Real.sq_sqrt (by positivity)
  have hb : Real.sqrt ((t : ℝ) - 2) ^ 2 = (t : ℝ) - 2 := Real.sq_sqrt (by linarith)
  have hinv : ((Real.sqrt ((t : ℝ) + 2) + Real.sqrt ((t : ℝ) - 2)) / 2)⁻¹ =
      (Real.sqrt ((t : ℝ) + 2) - Real.sqrt ((t : ℝ) - 2)) / 2 := by
    apply inv_eq_of_mul_eq_one_right
    linear_combination (1 / 4) * ha - (1 / 4) * hb
  refine ⟨_, ll_core t p n (by omega) hp0 htpn, ?_, ?_, ?_, (ll_degree t ht).1,
    (ll_degree t ht).2⟩
  · rw [hinv]; ring
  · rw [hinv]; ring
  · rw [IntermediateField.adjoin_le_iff]
    have hμ := IntermediateField.mem_adjoin_simple_self ℚ
      ((Real.sqrt ((t : ℝ) + 2) + Real.sqrt ((t : ℝ) - 2)) / 2)
    have hμi := inv_mem hμ
    rw [hinv] at hμi
    intro z hz
    rw [SetLike.mem_coe]
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hz
    rcases hz with rfl | rfl
    · convert add_mem hμ hμi using 1; ring
    · convert sub_mem hμ hμi using 1; ring

theorem ra_033_families :
    (∀ D : ℕ, IsFundDisc D → 1 < D → ∀ u v : ℤ, IsFundUnit D u v →
      u ^ 2 - D * v ^ 2 = -4 → ∀ t p n : ℕ, (t : ℤ) = u ^ 2 + 2 → Squarefree p →
      t + 2 = p * n ^ 2 → (t : ℤ) - 2 = u ^ 2 ∧
        ∃ μ : ℝ, IsLargerEigenvalue (floorN p n) μ ∧ μ = (u + v * Real.sqrt D) / 2 ∧
          Module.finrank ℚ (IntermediateField.adjoin ℚ ({μ} : Set ℝ)) = 2) ∧
    (∀ t n : ℕ, 3 ≤ t → t + 2 = n ^ 2 →
      ∃ μ : ℝ, IsLargerEigenvalue (floorN 1 n) μ ∧
        Module.finrank ℚ (IntermediateField.adjoin ℚ ({μ} : Set ℝ)) = 2 ∧
        μ ∈ IntermediateField.adjoin ℚ ({Real.sqrt ((t : ℝ) ^ 2 - 4)} : Set ℝ)) := by
  refine ⟨fun D hD hD1 u v hε hN t p n ht hp htpn => ?_, fun t n ht htn => ?_⟩
  · obtain ⟨hu, hv⟩ := ll_pos_of_fund D hD1 u v hε hN
    have hp0 : 0 < p := Nat.pos_of_ne_zero hp.ne_zero
    refine ⟨by linear_combination ht, _, ll_eps_larger D u v hu.le hv.le hN t p n ht hp0 htpn,
      rfl, ?_⟩
    have ht3 : 3 ≤ t := by
      have : (3 : ℤ) ≤ t := by rw [ht]; nlinarith
      exact_mod_cast this
    have hsq : IsSquare (t - 2) := by
      refine ⟨u.natAbs, ?_⟩
      have : ((t - 2 : ℕ) : ℤ) = ((u.natAbs * u.natAbs : ℕ) : ℤ) := by
        rw [Nat.cast_sub (by omega)]
        rw [Nat.cast_mul, Int.natAbs_mul_self']
        push_cast
        linear_combination ht
      exact_mod_cast this
    have hfin := (ll_degree t ht3).1.2 (Or.inr hsq)
    have hμeq : ((u : ℝ) + v * Real.sqrt D) / 2 =
        (Real.sqrt ((t : ℝ) + 2) + Real.sqrt ((t : ℝ) - 2)) / 2 :=
      ll_isLarger_unique (ll_eps_larger D u v hu.le hv.le hN t p n ht hp0 htpn)
        (ll_core t p n (by omega) hp0 htpn)
    rw [hμeq]
    exact hfin
  · have htpn : t + 2 = 1 * n ^ 2 := by rw [htn]; ring
    have hn0 : 0 < n := by
      rcases Nat.eq_zero_or_pos n with h | h
      · subst h; simp at htn
      · exact h
    have ht' : (2 : ℝ) ≤ t := by exact_mod_cast (by omega : 2 ≤ t)
    refine ⟨_, ll_core t 1 n (by omega) one_pos htpn,
      (ll_degree t ht).1.2 (Or.inl ⟨n, by rw [htn]; ring⟩), ?_⟩
    have han : Real.sqrt ((t : ℝ) + 2) = n := by
      have : (t : ℝ) + 2 = (n : ℝ) ^ 2 := by exact_mod_cast htn
      rw [this, Real.sqrt_sq (by positivity)]
    have hnR : (0 : ℝ) < n := by exact_mod_cast hn0
    have hc : Real.sqrt ((t : ℝ) ^ 2 - 4) = n * Real.sqrt ((t : ℝ) - 2) := by
      have : (t : ℝ) ^ 2 - 4 = (n : ℝ) ^ 2 * ((t : ℝ) - 2) := by
        have : (t : ℝ) + 2 = (n : ℝ) ^ 2 := by exact_mod_cast htn
        rw [← this]; ring
      rw [this, Real.sqrt_mul (by positivity), Real.sqrt_sq (by positivity)]
    have hmem := IntermediateField.mem_adjoin_simple_self ℚ (Real.sqrt ((t : ℝ) ^ 2 - 4))
    have key : (Real.sqrt ((t : ℝ) + 2) + Real.sqrt ((t : ℝ) - 2)) / 2 =
        ((n : ℝ) + Real.sqrt ((t : ℝ) ^ 2 - 4) / n) / 2 := by
      have hn' : (n : ℝ) ≠ 0 := hnR.ne'
      rw [han, hc]; field_simp
    rw [key]
    refine div_mem (add_mem (natCast_mem _ n) (div_mem hmem (natCast_mem _ n))) ?_
    exact ofNat_mem _ 2

theorem ll_eight_one (D u v p n : ℕ) (hD : IsFundDisc D) (hfu : IsFundUnit D u v)
    (hN : (u : ℤ) ^ 2 - D * v ^ 2 = 4) (ht : 3 ≤ u) (hp : Squarefree p)
    (hpn : u + 2 = p * n ^ 2) (h1 : ¬ IsSquare (u + 2)) (h2 : ¬ IsSquare (u - 2)) :
    IsFundDisc D ∧
      ∃ u v : ℤ, IsFundUnit D u v ∧ u ^ 2 - D * v ^ 2 = 4 ∧
        ∃ t p n : ℕ, (t : ℤ) = u ∧ 3 ≤ t ∧ Squarefree p ∧ t + 2 = p * n ^ 2 ∧
          ∃ μ : ℝ, IsLargerEigenvalue (floorN p n) μ ∧
            Module.finrank ℚ (IntermediateField.adjoin ℚ ({μ} : Set ℝ)) = 4 ∧
            μ = Real.sqrt (((u : ℝ) + v * Real.sqrt D) / 2) := by
  have hp0 : 0 < p := Nat.pos_of_ne_zero hp.ne_zero
  refine ⟨hD, u, v, hfu, hN, u, p, n, rfl, ht, hp, hpn, _,
    ll_core u p n (by omega) hp0 hpn, ll_deg_four u ht h1 h2, ?_⟩
  have ht' : (2 : ℝ) ≤ u := by exact_mod_cast (by omega : 2 ≤ u)
  have ha : Real.sqrt ((u : ℝ) + 2) ^ 2 = (u : ℝ) + 2 := Real.sq_sqrt (by positivity)
  have hb : Real.sqrt ((u : ℝ) - 2) ^ 2 = (u : ℝ) - 2 := Real.sq_sqrt (by linarith)
  have hR : (u : ℝ) ^ 2 - D * (v : ℝ) ^ 2 = 4 := by exact_mod_cast hN
  have hab : Real.sqrt ((u : ℝ) + 2) * Real.sqrt ((u : ℝ) - 2) = v * Real.sqrt D := by
    rw [← Real.sqrt_mul (by positivity)]
    have : ((u : ℝ) + 2) * ((u : ℝ) - 2) = (v : ℝ) ^ 2 * D := by linear_combination hR
    rw [this, Real.sqrt_mul (by positivity), Real.sqrt_sq (by positivity)]
  have hμ0 : 0 ≤ (Real.sqrt ((u : ℝ) + 2) + Real.sqrt ((u : ℝ) - 2)) / 2 := by positivity
  have hsq : (((u : ℤ) : ℝ) + ((v : ℤ) : ℝ) * Real.sqrt D) / 2 =
      ((Real.sqrt ((u : ℝ) + 2) + Real.sqrt ((u : ℝ) - 2)) / 2) ^ 2 := by
    push_cast
    linear_combination (-1 / 4) * ha - (1 / 4) * hb - (1 / 2) * hab
  rw [hsq, Real.sqrt_sq hμ0]

theorem ra_033_eight :
    ∀ D ∈ ({12, 21, 24, 28, 33, 44, 56, 57} : Finset ℕ), IsFundDisc D ∧
      ∃ u v : ℤ, IsFundUnit D u v ∧ u ^ 2 - D * v ^ 2 = 4 ∧
        ∃ t p n : ℕ, (t : ℤ) = u ∧ 3 ≤ t ∧ Squarefree p ∧ t + 2 = p * n ^ 2 ∧
          ∃ μ : ℝ, IsLargerEigenvalue (floorN p n) μ ∧
            Module.finrank ℚ (IntermediateField.adjoin ℚ ({μ} : Set ℝ)) = 4 ∧
            μ = Real.sqrt (((u : ℝ) + v * Real.sqrt D) / 2) := by
  intro D hD
  simp only [Finset.mem_insert, Finset.mem_singleton] at hD
  rcases hD with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ll_eight_one 12 4 1 6 1
      (Or.inr ⟨3, rfl, Or.inr rfl, ll_sqf 3 (by norm_num) (by decide)⟩)
      (ll_fund_of_check 12 (by norm_num) (by norm_num) 4 1 4 (by norm_num) (by norm_num)
        (by norm_num [IsUnitPair]) (by norm_num) (by decide +kernel) (by decide +kernel))
      (by norm_num) (by norm_num) (ll_sqf 6 (by norm_num) (by decide)) (by norm_num)
      (ll_nsq_dec _ (by decide)) (ll_nsq_dec _ (by decide))
  · exact ll_eight_one 21 5 1 7 1
      (Or.inl ⟨rfl, ll_sqf 21 (by norm_num) (by decide)⟩)
      (ll_fund_of_check 21 (by norm_num) (by norm_num) 5 1 5 (by norm_num) (by norm_num)
        (by norm_num [IsUnitPair]) (by norm_num) (by decide +kernel) (by decide +kernel))
      (by norm_num) (by norm_num) (ll_sqf 7 (by norm_num) (by decide)) (by norm_num)
      (ll_nsq_dec _ (by decide)) (ll_nsq_dec _ (by decide))
  · exact ll_eight_one 24 10 2 3 2
      (Or.inr ⟨6, rfl, Or.inl rfl, ll_sqf 6 (by norm_num) (by decide)⟩)
      (ll_fund_of_check 24 (by norm_num) (by norm_num) 10 2 10 (by norm_num) (by norm_num)
        (by norm_num [IsUnitPair]) (by norm_num) (by decide +kernel) (by decide +kernel))
      (by norm_num) (by norm_num) (ll_sqf 3 (by norm_num) (by decide)) (by norm_num)
      (ll_nsq_dec _ (by decide)) (ll_nsq_dec _ (by decide))
  · exact ll_eight_one 28 16 3 2 3
      (Or.inr ⟨7, rfl, Or.inr rfl, ll_sqf 7 (by norm_num) (by decide)⟩)
      (ll_fund_of_check 28 (by norm_num) (by norm_num) 16 3 16 (by norm_num) (by norm_num)
        (by norm_num [IsUnitPair]) (by norm_num) (by decide +kernel) (by decide +kernel))
      (by norm_num) (by norm_num) (ll_sqf 2 (by norm_num) (by decide)) (by norm_num)
      (ll_nsq_dec _ (by decide)) (ll_nsq_dec _ (by decide))
  · exact ll_eight_one 33 46 8 3 4
      (Or.inl ⟨rfl, ll_sqf 33 (by norm_num) (by decide)⟩)
      (ll_fund_of_check 33 (by norm_num) (by norm_num) 46 8 46 (by norm_num) (by norm_num)
        (by norm_num [IsUnitPair]) (by norm_num) (by decide +kernel) (by decide +kernel))
      (by norm_num) (by norm_num) (ll_sqf 3 (by norm_num) (by decide)) (by norm_num)
      (ll_nsq_dec _ (by decide +kernel)) (ll_nsq_dec _ (by decide +kernel))
  · exact ll_eight_one 44 20 3 22 1
      (Or.inr ⟨11, rfl, Or.inr rfl, ll_sqf 11 (by norm_num) (by decide)⟩)
      (ll_fund_of_check 44 (by norm_num) (by norm_num) 20 3 20 (by norm_num) (by norm_num)
        (by norm_num [IsUnitPair]) (by norm_num) (by decide +kernel) (by decide +kernel))
      (by norm_num) (by norm_num) (ll_sqf 22 (by norm_num) (by decide)) (by norm_num)
      (ll_nsq_dec _ (by decide +kernel)) (ll_nsq_dec _ (by decide +kernel))
  · exact ll_eight_one 56 30 4 2 4
      (Or.inr ⟨14, rfl, Or.inl rfl, ll_sqf 14 (by norm_num) (by decide)⟩)
      (ll_fund_of_check 56 (by norm_num) (by norm_num) 30 4 30 (by norm_num) (by norm_num)
        (by norm_num [IsUnitPair]) (by norm_num) (by decide +kernel) (by decide +kernel))
      (by norm_num) (by norm_num) (ll_sqf 2 (by norm_num) (by decide)) (by norm_num)
      (ll_nsq_dec _ (by decide +kernel)) (ll_nsq_dec _ (by decide +kernel))
  · exact ll_eight_one 57 302 40 19 4
      (Or.inl ⟨rfl, ll_sqf 57 (by norm_num) (by decide)⟩)
      (ll_fund_of_check 57 (by norm_num) (by norm_num) 302 40 302 (by norm_num) (by norm_num)
        (by norm_num [IsUnitPair]) (by norm_num) (by decide +kernel) (by decide +kernel))
      (by norm_num) (by norm_num) (ll_sqf 19 (by norm_num) (by decide)) (by norm_num)
      (ll_nsq_dec _ (by decide +kernel)) (ll_nsq_dec _ (by decide +kernel))

/-! ## RA-059 -/

theorem ll_closure_iff (z : ℤ√2) :
    z ∈ Subring.closure ({⟨0, 2⟩} : Set (ℤ√2)) ↔ Even z.im := by
  constructor
  · intro hz
    induction hz using Subring.closure_induction with
    | mem x hx =>
      rw [Set.mem_singleton_iff] at hx
      subst hx
      exact ⟨1, rfl⟩
    | zero => exact ⟨0, rfl⟩
    | one => exact ⟨0, rfl⟩
    | add x y _ _ hx hy =>
      rw [Zsqrtd.im_add]; exact hx.add hy
    | neg x _ hx =>
      rw [Zsqrtd.im_neg]; exact hx.neg
    | mul x y _ _ hx hy =>
      rw [Zsqrtd.im_mul]
      exact (hy.mul_left _).add (hx.mul_right _)
  · rintro ⟨k, hk⟩
    have : z = (z.re : ℤ√2) + (k : ℤ√2) * ⟨0, 2⟩ := by
      ext <;> simp [hk] <;> ring
    rw [this]
    exact add_mem (intCast_mem _ _) (mul_mem (intCast_mem _ _)
      (Subring.subset_closure (Set.mem_singleton _)))

theorem ra_059_conductor :
    (6 : ℤ) ^ 2 - 4 = 32 ∧ (32 : ℤ) = 2 ^ 2 * 8 ∧ IsFundDisc 8 ∧
    (∀ f D₀ : ℕ, IsFundDisc D₀ → 32 = f ^ 2 * D₀ → f = 2 ∧ D₀ = 8) ∧
    (∃ B C : ℤ, (⟨0, 2⟩ : ℤ√2) ^ 2 + (B : ℤ√2) * ⟨0, 2⟩ + (C : ℤ√2) = 0 ∧
      B ^ 2 - 4 * C = 32) ∧
    (∀ ω : ℤ√2, (∃ B C : ℤ, ω ^ 2 + (B : ℤ√2) * ω + (C : ℤ√2) = 0 ∧ B ^ 2 - 4 * C = 32) →
      Subring.closure {ω} = Subring.closure ({⟨0, 2⟩} : Set (ℤ√2))) ∧
    (∀ z : ℤ√2, z ∈ Subring.closure ({⟨0, 2⟩} : Set (ℤ√2)) ↔ Even z.im) ∧
    (⟨1, 1⟩ : ℤ√2) ∉ Subring.closure ({⟨0, 2⟩} : Set (ℤ√2)) ∧
    (⟨1, 1⟩ : ℤ√2) ^ 2 = ⟨3, 2⟩ ∧
    (⟨3, 2⟩ : ℤ√2) ∈ Subring.closure ({⟨0, 2⟩} : Set (ℤ√2)) := by
  refine ⟨by norm_num, by norm_num, Or.inr ⟨2, rfl, Or.inl rfl, Nat.prime_two.squarefree⟩,
    ?_, ?_, ?_, ll_closure_iff, ?_, ?_, ?_⟩
  · intro f D₀ hD hf
    have hD0 : 0 < D₀ := by
      rcases Nat.eq_zero_or_pos D₀ with h | h
      · subst h; simp at hf
      · exact h
    have hf' : f * f * D₀ = 32 := by rw [hf]; ring
    clear hf
    have hf5 : f ≤ 5 := by
      by_contra hc; push_neg at hc
      have h36 : 36 ≤ f * f := Nat.mul_le_mul hc hc
      have : 36 * 1 ≤ f * f * D₀ := Nat.mul_le_mul h36 hD0
      omega
    unfold IsFundDisc Nat.ModEq at hD
    interval_cases f <;> first
      | omega
      | exact ⟨rfl, by omega⟩
      | (rcases hD with ⟨h1, -⟩ | ⟨m, hm, hm4, -⟩ <;> omega)
  · exact ⟨0, -8, by decide, by norm_num⟩
  · rintro ω ⟨B, C, hω, hBC⟩
    have hre := congrArg Zsqrtd.re hω
    have him := congrArg Zsqrtd.im hω
    simp only [sq, Zsqrtd.re_add, Zsqrtd.re_mul, Zsqrtd.re_intCast, Zsqrtd.im_intCast,
      Zsqrtd.im_add, Zsqrtd.im_mul, Zsqrtd.re_zero, Zsqrtd.im_zero] at hre him
    have hb : ω.im ≠ 0 := by
      intro h0
      rw [h0] at hre
      have hsq : (2 * ω.re + B) ^ 2 = 32 := by linear_combination 4 * hre + hBC
      have h1 : -6 < 2 * ω.re + B := by nlinarith
      have h2 : 2 * ω.re + B < 6 := by nlinarith
      generalize 2 * ω.re + B = k at hsq h1 h2
      interval_cases k <;> norm_num at hsq
    have hB : B = -2 * ω.re := by
      have : ω.im * (2 * ω.re + B) = 0 := by linear_combination him
      rcases mul_eq_zero.1 this with h | h
      · exact absurd h hb
      · linear_combination h
    have hC : C = ω.re ^ 2 - 2 * ω.im ^ 2 := by
      rw [hB] at hre; linear_combination hre
    have him2 : (ω.im - 2) * (ω.im + 2) = 0 := by
      rw [hB, hC] at hBC
      have h8 : 8 * (ω.im ^ 2 - 4) = 0 := by linear_combination hBC
      have h4 : ω.im ^ 2 - 4 = 0 := by omega
      linear_combination h4
    have hcase : ω.im = 2 ∨ ω.im = -2 := by
      rcases mul_eq_zero.1 him2 with h | h
      · left; linarith
      · right; linarith
    have h2mem : (⟨0, 2⟩ : ℤ√2) ∈ Subring.closure {ω} := by
      have hωm : ω ∈ Subring.closure {ω} := Subring.subset_closure (Set.mem_singleton _)
      have hrm : (ω.re : ℤ√2) ∈ Subring.closure {ω} := intCast_mem _ _
      rcases hcase with h | h
      · have e : (⟨0, 2⟩ : ℤ√2) = ω - ω.re := by ext <;> simp [h]
        rw [e]; exact sub_mem hωm hrm
      · have e : (⟨0, 2⟩ : ℤ√2) = ω.re - ω := by ext <;> simp [h]
        rw [e]; exact sub_mem hrm hωm
    have hωmem : ω ∈ Subring.closure ({⟨0, 2⟩} : Set (ℤ√2)) := by
      rw [ll_closure_iff]
      rcases hcase with h | h <;> rw [h] <;> decide
    apply le_antisymm
    · rw [Subring.closure_le, Set.singleton_subset_iff]; exact hωmem
    · rw [Subring.closure_le, Set.singleton_subset_iff]; exact h2mem
  · rw [ll_closure_iff]; decide
  · decide
  · rw [ll_closure_iff]; decide

theorem ra_059_fundamental_unit :
    (∀ z ∈ Subring.closure ({⟨0, 2⟩} : Set (ℤ√2)), z.norm ≠ -1) ∧
    (⟨3, 2⟩ : ℤ√2).norm = 1 ∧ (1 : ℝ) < 3 + 2 * Real.sqrt 2 ∧
    (∃ e : (ℤ√2)ˣ, (e : ℤ√2) = ⟨3, 2⟩ ∧
      ∀ z : (ℤ√2)ˣ, (z : ℤ√2) ∈ Subring.closure ({⟨0, 2⟩} : Set (ℤ√2)) →
        ∃ k : ℤ, z = e ^ k ∨ z = -e ^ k) ∧
    ∀ M : Matrix (Fin 2) (Fin 2) ℤ, M.det = 1 → M.trace = 6 →
      IsLargerEigenvalue (M.map (Int.cast : ℤ → ℝ)) (3 + 2 * Real.sqrt 2) := by
  have hA : ∀ z ∈ Subring.closure ({⟨0, 2⟩} : Set (ℤ√2)), z.norm ≠ -1 := by
    intro z hz hn
    obtain ⟨k, hk⟩ := (ll_closure_iff z).1 hz
    rw [Zsqrtd.norm_def, hk] at hn
    have h4 : ((z.re : ZMod 4)) ^ 2 - 8 * (k : ZMod 4) ^ 2 = -1 := by
      have := congrArg (Int.cast : ℤ → ZMod 4) hn
      push_cast at this
      linear_combination this
    revert h4
    generalize (z.re : ZMod 4) = a
    generalize (k : ZMod 4) = b
    revert a b
    decide
  refine ⟨hA, by decide, ?_, ?_, ?_⟩
  · have := Real.sqrt_nonneg 2; linarith
  · let e : (ℤ√2)ˣ := ⟨⟨3, 2⟩, ⟨3, -2⟩, by decide, by decide⟩
    refine ⟨e, rfl, fun z hz => ?_⟩
    have hzn : (z : ℤ√2).norm = 1 := by
      have hu : IsUnit (z : ℤ√2).norm := (Zsqrtd.isUnit_iff_norm_isUnit _).1 z.isUnit
      rcases Int.isUnit_iff.1 hu with h | h
      · exact h
      · exact absurd h (hA _ hz)
    have hp : (z : ℤ√2).re ^ 2 - 2 * (z : ℤ√2).im ^ 2 = 1 := by
      rw [Zsqrtd.norm_def] at hzn; linear_combination hzn
    let s : Pell.Solution₁ 2 := Pell.Solution₁.mk _ _ hp
    let a₁ : Pell.Solution₁ 2 := Pell.Solution₁.mk 3 2 (by norm_num)
    have hfund : Pell.IsFundamental a₁ := by
      refine ⟨by simp [a₁], by simp [a₁], fun {b} hb => ?_⟩
      simp only [a₁, Pell.Solution₁.x_mk]
      by_contra hlt
      push_neg at hlt
      have hb2 : b.x = 2 := by omega
      have := b.prop
      rw [hb2] at this
      (norm_num at this) <;> omega
    obtain ⟨n, hn⟩ := hfund.eq_zpow_or_neg_zpow s
    have hze : z = Unitary.toUnits s := Units.ext rfl
    have he : e = Unitary.toUnits a₁ := Units.ext rfl
    have hpow : Unitary.toUnits (a₁ ^ n) = e ^ n := by
      rw [he]; exact map_zpow Unitary.toUnits a₁ n
    refine ⟨n, ?_⟩
    rcases hn with h | h
    · left; rw [hze, h, hpow]
    · right
      rw [hze, h, ← hpow]
      apply Units.ext
      rw [Units.val_neg]
      rfl
  · intro M hdet htr
    have hs : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
    have htrR : (M.map (Int.cast : ℤ → ℝ)).trace = 6 := by
      rw [Matrix.trace_fin_two] at htr ⊢
      simp only [Matrix.map_apply]
      exact_mod_cast htr
    have hdetR : (M.map (Int.cast : ℤ → ℝ)).det = 1 := by
      rw [Matrix.det_fin_two] at hdet ⊢
      simp only [Matrix.map_apply]
      exact_mod_cast hdet
    apply ll_isLarger_of
    · rw [htrR, hdetR]; linear_combination 4 * hs
    · rw [htrR]; have := Real.sqrt_nonneg 2; linarith

/-! ## RA-060 -/

theorem ra_060_length_reading (D : ℕ) (hD : IsFundDisc D) (hD1 : 1 < D) (u v : ℤ)
    (hε : IsFundUnit D u v) (hN : u ^ 2 - D * v ^ 2 = -4) (t p n : ℕ)
    (ht : (t : ℤ) = u ^ 2 + 2) (hp : Squarefree p) (htpn : t + 2 = p * n ^ 2) :
    let ε : ℝ := (u + v * Real.sqrt D) / 2
    ∃ μ μ₂ : ℝ, IsLargerEigenvalue (floorN p n) μ ∧
      IsLargerEigenvalue (floorN p n * floorN p n) μ₂ ∧ μ₂ = μ ^ 2 ∧
      2 * Real.log μ = 2 * Real.log ε ∧ 2 * Real.log μ₂ = 4 * Real.log ε ∧
      2 * Real.log μ₂ = 2 * (2 * Real.log μ) := by
  intro ε
  obtain ⟨hu, hv⟩ := ll_pos_of_fund D hD1 u v hε hN
  have hp0 : 0 < p := Nat.pos_of_ne_zero hp.ne_zero
  have hL := ll_eps_larger D u v hu.le hv.le hN t p n ht hp0 htpn
  have htr : 0 ≤ (floorN p n).trace := by
    rw [ll_floorN_trace p n hp0]; positivity
  refine ⟨ε, ε ^ 2, hL, ll_isLarger_sq _ _ hL (ll_floorN_det p n hp0) htr, rfl, rfl, ?_, ?_⟩
  · rw [Real.log_pow]; push_cast; ring
  · rw [Real.log_pow]; push_cast; ring

theorem ra_060_companion :
    IsFundUnit 5 1 1 ∧ ((1 : ℝ) + 1 * Real.sqrt 5) / 2 = Real.goldenRatio ∧
    ∀ M : Matrix (Fin 2) (Fin 2) ℤ, M.det = 1 → M.trace = 3 →
      ∃ μ : ℝ, IsLargerEigenvalue (M.map (Int.cast : ℤ → ℝ)) μ ∧
        2 * Real.log μ = 4 * Real.log Real.goldenRatio := by
  have hfu : IsFundUnit 5 1 1 := by
    have := ll_fund_of_check 5 (by norm_num) (by norm_num) 1 1 3 (by norm_num) (by norm_num)
      (by norm_num [IsUnitPair]) (by norm_num) (by decide) (by decide)
    exact_mod_cast this
  refine ⟨hfu, by rw [one_mul]; try rfl, fun M hdet htr => ⟨Real.goldenRatio ^ 2, ?_, ?_⟩⟩
  · have htrR : (M.map (Int.cast : ℤ → ℝ)).trace = 3 := by
      rw [Matrix.trace_fin_two] at htr ⊢
      simp only [Matrix.map_apply]
      exact_mod_cast htr
    have hdetR : (M.map (Int.cast : ℤ → ℝ)).det = 1 := by
      rw [Matrix.det_fin_two] at hdet ⊢
      simp only [Matrix.map_apply]
      exact_mod_cast hdet
    have hφ := Real.goldenRatio_sq
    have hφ1 := Real.one_lt_goldenRatio
    apply ll_isLarger_of
    · rw [htrR, hdetR]
      linear_combination (Real.goldenRatio ^ 2 + Real.goldenRatio - 1) * hφ
    · rw [htrR, hφ]; linarith
  · rw [Real.log_pow]; push_cast; ring

/-! ## RA-068 -/

theorem ra_068_vacuous (D : ℕ) (hD : IsFundDisc D) (hD5 : 5 ≤ D) (hD204 : D ≤ 204) (u v : ℤ)
    (hε : IsFundUnit D u v) (hN : u ^ 2 - D * v ^ 2 = -4) (t p n : ℕ)
    (ht : (t : ℤ) = u ^ 2 + 2) (hp : Squarefree p) (htpn : t + 2 = p * n ^ 2) :
    (n : ℤ) ^ 2 * p - 4 = v ^ 2 * D - 4 ∧ (v : ℤ) ^ 2 * D - 4 = u ^ 2 ∧
      IsSquare ((n : ℤ) ^ 2 * p - 4) := by
  have hZ : (t : ℤ) + 2 = p * n ^ 2 := by exact_mod_cast htpn
  refine ⟨by linear_combination -hZ + ht + hN, by linear_combination -hN, u, ?_⟩
  linear_combination -hZ + ht

theorem ra_068_seventeen :
    IsFundDisc 17 ∧ ∃ u v : ℤ, IsFundUnit 17 u v ∧ u ^ 2 - 17 * v ^ 2 = -4 := by
  refine ⟨Or.inl ⟨rfl, ll_sqf 17 (by norm_num) (by decide)⟩, 8, 2, ?_, by norm_num⟩
  have := ll_fund_of_check 17 (by norm_num) (by norm_num) 8 2 9 (by norm_num) (by norm_num)
    (by norm_num [IsUnitPair]) (by norm_num) (by decide +kernel) (by decide +kernel)
  exact_mod_cast this

end RootAtlas.LevelLaw
