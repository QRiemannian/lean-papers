import Mathlib

/-!
# Unit RootAtlas.Surds (`RootAtlas/Surds`) — proofs

The proofs of the statements of `RootAtlas/Surds/Challenge.lean` (legs RA-006, RA-008, RA-010,
RA-011, RA-014a, RA-014b, RA-019, RA-041, RA-042a, RA-054, RA-097 of *The Root Atlas of the Modular
Neighborhood*; served PDF prefix `e08954fc`). This module imports Mathlib only; it restates the
three definitions of the challenge byte-identically and proves each theorem under the identical name
and statement. Helper lemmas are named `aux_…`. The two theorems of RA-014b (`ra_014b_r3e`,
`ra_014b_r5d`) stay stated in the challenge and are absent here (OPEN): the values L(1, χ) they
assert need `HurwitzZeta.sinZeta a 1` (equivalently `hurwitzZetaOdd a 0`) and
`HurwitzZeta.cosZeta a 1` at a ∉ ℤ, neither of which is at the pin.
-/

namespace RootAtlas.Surds

/-- M-T1, the fixed-point gap γ(m) = √(4 − λ_m²) with λ_m = 2cos(π/m) written inline (its first
expression, so that "= 2 sin(π/m)" stays a claim). Defining locus: (2.2), §2.1, `B1-PUB.md` l. 353;
λ_m from (2.1), l. 337–339. Used by RA-006, RA-010, RA-014a. -/
noncomputable def gap (m : ℕ) : ℝ := Real.sqrt (4 - (2 * Real.cos (Real.pi / m)) ^ 2)

/-- M-T2, the cone-point half-product H(m) = ∏_{k=1}^{⌈m/2⌉−1} 2 sin(kπ/m), transcribed literally.
Defining locus: (2.3), §2.1, `B1-PUB.md` l. 357. Used by RA-006, RA-008, RA-010, RA-014a, RA-019,
RA-097. -/
noncomputable def H (m : ℕ) : ℝ :=
  ∏ k ∈ Finset.Icc 1 (⌈(m : ℚ) / 2⌉₊ - 1), 2 * Real.sin (k * Real.pi / m)

/-- Fundamental discriminant, positive form: D ≡ 1 (mod 4) squarefree, or D = 4m with
m ≡ 2, 3 (mod 4) squarefree. Restated (copied, not imported) from `ms13IsFundDisc`,
lean-papers/ModularSurface/Now/Solution.lean:387. The D₀ of (2.4), (2.12). Defining locus:
"the fundamental discriminant D₀", §2.1, `B1-PUB.md` l. 364–367 ((2.4) l. 367), and (2.12),
l. 441. Used by RA-006, RA-011, RA-014a. -/
def IsFundDisc (D : ℕ) : Prop :=
  (D ≡ 1 [MOD 4] ∧ Squarefree D) ∨
  (∃ m : ℕ, D = 4 * m ∧ (m ≡ 2 [MOD 4] ∨ m ≡ 3 [MOD 4]) ∧ Squarefree m)

/-- π/m is positive for m ≥ 2. -/
lemma aux_pi_div_pos (m : ℕ) (hm : 2 ≤ m) : 0 < Real.pi / m := by
  have : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  positivity

/-- π/m ≤ π/2 for m ≥ 2. -/
lemma aux_pi_div_le (m : ℕ) (hm : 2 ≤ m) : Real.pi / m ≤ Real.pi / 2 := by
  have : (2 : ℝ) ≤ m := by exact_mod_cast hm
  gcongr

/-- A fundamental discriminant is positive. -/
lemma aux_fundDisc_pos {D : ℕ} (hD : IsFundDisc D) : 0 < D := by
  rcases hD with ⟨h1, _⟩ | ⟨m, rfl, hm, _⟩
  · unfold Nat.ModEq at h1
    omega
  · unfold Nat.ModEq at hm
    omega

/-- The core of a fundamental discriminant: D = s (s ≡ 1 mod 4) or D = 4s (s ≡ 2, 3 mod 4),
s squarefree. -/
lemma aux_fd_core {D : ℕ} (hD : IsFundDisc D) : ∃ s : ℕ, Squarefree s ∧
    ((D = s ∧ s % 4 = 1) ∨ (D = 4 * s ∧ (s % 4 = 2 ∨ s % 4 = 3))) := by
  rcases hD with ⟨h1, hs⟩ | ⟨m, rfl, hm, hs⟩
  · unfold Nat.ModEq at h1
    exact ⟨D, hs, Or.inl ⟨rfl, by omega⟩⟩
  · unfold Nat.ModEq at hm
    exact ⟨m, hs, Or.inr ⟨rfl, by omega⟩⟩

/-- The squarefree part is determined: g² s = g'² s' with s, s' squarefree forces s = s'. -/
lemma aux_sqfree_unique {g s g' s' : ℕ} (hs : Squarefree s) (hs' : Squarefree s')
    (hg : g ≠ 0) (hg' : g' ≠ 0) (h : g ^ 2 * s = g' ^ 2 * s') : s = s' := by
  have hs0 : s ≠ 0 := hs.ne_zero
  have hs0' : s' ≠ 0 := hs'.ne_zero
  apply Nat.eq_of_factorization_eq hs0 hs0'
  intro p
  have h1 := congrArg (fun n => n.factorization p) h
  simp only [Nat.factorization_mul (pow_ne_zero 2 hg) hs0,
    Nat.factorization_mul (pow_ne_zero 2 hg') hs0', Nat.factorization_pow,
    Finsupp.add_apply, Finsupp.smul_apply, smul_eq_mul] at h1
  have e1 := hs.natFactorization_le_one p
  have e2 := hs'.natFactorization_le_one p
  omega

/-- Uniqueness of the conductor / fundamental-discriminant pair. -/
lemma aux_unique {f D f' D' : ℕ} (hf : 0 < f) (hf' : 0 < f') (hD : IsFundDisc D)
    (hD' : IsFundDisc D') (h : f ^ 2 * D = f' ^ 2 * D') : f = f' ∧ D = D' := by
  obtain ⟨s, hs, hsD⟩ := aux_fd_core hD
  obtain ⟨s', hs', hsD'⟩ := aux_fd_core hD'
  have hDD : D = D' := by
    rcases hsD with ⟨hDs, h1⟩ | ⟨hDs, h1⟩ <;> rcases hsD' with ⟨hDs', h2⟩ | ⟨hDs', h2⟩ <;>
      rw [hDs, hDs'] at h ⊢
    · exact aux_sqfree_unique hs hs' (by omega) (by omega) h
    · have : s = s' := aux_sqfree_unique (g := f) (g' := 2 * f') hs hs' (by omega) (by omega)
        (by calc f ^ 2 * s = f' ^ 2 * (4 * s') := h
              _ = (2 * f') ^ 2 * s' := by ring)
      omega
    · have : s = s' := aux_sqfree_unique (g := 2 * f) (g' := f') hs hs' (by omega) (by omega)
        (by calc (2 * f) ^ 2 * s = f ^ 2 * (4 * s) := by ring
              _ = f' ^ 2 * s' := h)
      omega
    · have : s = s' := aux_sqfree_unique (g := 2 * f) (g' := 2 * f') hs hs' (by omega) (by omega)
        (by calc (2 * f) ^ 2 * s = f ^ 2 * (4 * s) := by ring
              _ = f' ^ 2 * (4 * s') := h
              _ = (2 * f') ^ 2 * s' := by ring)
      omega
  subst hDD
  refine ⟨?_, rfl⟩
  have hD0 : 0 < D := aux_fundDisc_pos hD
  have h2 : f ^ 2 = f' ^ 2 := Nat.eq_of_mul_eq_mul_right hD0 h
  exact Nat.pow_left_injective two_ne_zero h2

/-- Existence of a conductor / fundamental-discriminant pair for N ≡ 0, 1 (mod 4). -/
lemma aux_exists (N : ℕ) (hN : 0 < N) (hmod : N % 4 = 0 ∨ N % 4 = 1) :
    ∃ f D : ℕ, 0 < f ∧ IsFundDisc D ∧ N = f ^ 2 * D := by
  obtain ⟨a, b, ha, hb, hab, hsq⟩ := Nat.sq_mul_squarefree_of_pos hN
  have ha4 : a % 4 ≠ 0 := by
    intro h
    have h22 : 2 * 2 ∣ a := by omega
    have := hsq 2 h22
    norm_num at this
  have key : (b ^ 2 * a) % 4 = ((b % 4) ^ 2 % 4 * (a % 4)) % 4 := by
    rw [Nat.mul_mod, Nat.pow_mod]
  rw [hab] at key
  by_cases h1 : a % 4 = 1
  · exact ⟨b, a, hb, Or.inl ⟨by unfold Nat.ModEq; omega, hsq⟩, hab.symm⟩
  · have hbe : b % 2 = 0 := by
      by_contra hbo
      have : b % 4 = 1 ∨ b % 4 = 3 := by omega
      rcases this with h | h <;> rw [h] at key <;> norm_num at key <;> omega
    obtain ⟨c, rfl⟩ : 2 ∣ b := Nat.dvd_of_mod_eq_zero hbe
    refine ⟨c, 4 * a, by omega, Or.inr ⟨a, rfl, by unfold Nat.ModEq; omega, hsq⟩, ?_⟩
    rw [← hab]
    ring

/-- RA-006 (a) — (2.2): γ(m) = 2 sin(π/m) at every order m ≥ 2.
Locus: §2.1, (2.2), `B1-PUB.md` l. 349–354 (display l. 353); (2.1), l. 337–339.
PDF prefix `e08954fc`. -/
theorem ra_006_gap (m : ℕ) (hm : 2 ≤ m) : gap m = 2 * Real.sin (Real.pi / m) := by
  have h0 := aux_pi_div_pos m hm
  have h1 := aux_pi_div_le m hm
  have hs : 0 ≤ Real.sin (Real.pi / m) :=
    Real.sin_nonneg_of_nonneg_of_le_pi h0.le (by linarith [Real.pi_pos])
  unfold gap
  rw [show 4 - (2 * Real.cos (Real.pi / m)) ^ 2 = (2 * Real.sin (Real.pi / m)) ^ 2 by
    linear_combination (-4 : ℝ) * Real.sin_sq_add_cos_sq (Real.pi / m)]
  exact Real.sqrt_sq (by linarith)

/-- RA-006 (b) — the conductor f and the fundamental discriminant D₀ of a hyperbolic integer trace t
exist and are unique: t² − 4 = f² D₀.
Locus: §2.1, (2.4), `B1-PUB.md` l. 363–367; (2.12), l. 441. PDF prefix `e08954fc`. -/
theorem ra_006_conductor (t : ℤ) (ht : 2 < |t|) :
    ∃! fD : ℕ × ℕ, 0 < fD.1 ∧ IsFundDisc fD.2 ∧ t ^ 2 - 4 = (fD.1 : ℤ) ^ 2 * fD.2 := by
  obtain ⟨n, hn⟩ : ∃ n : ℕ, |t| = n := ⟨t.natAbs, (Int.natCast_natAbs t).symm⟩
  have hn3 : 3 ≤ n := by omega
  have h4 : 4 ≤ n ^ 2 := by nlinarith
  have ht2 : t ^ 2 - 4 = ((n ^ 2 - 4 : ℕ) : ℤ) := by
    rw [Nat.cast_sub h4]
    push_cast
    rw [← sq_abs, hn]
  have hsq4 : n ^ 2 % 4 = 0 ∨ n ^ 2 % 4 = 1 := by
    have := Nat.mod_lt n (show 4 > 0 by norm_num)
    rw [Nat.pow_mod]
    interval_cases h : n % 4 <;> simp
  have hmod : (n ^ 2 - 4) % 4 = 0 ∨ (n ^ 2 - 4) % 4 = 1 := by omega
  have h9 : 9 ≤ n ^ 2 := by nlinarith
  obtain ⟨f, D, hf, hD, hN⟩ := aux_exists (n ^ 2 - 4) (by omega) hmod
  refine ⟨(f, D), ⟨hf, hD, ?_⟩, ?_⟩
  · rw [ht2, hN]
    push_cast
    ring
  · rintro ⟨f', D'⟩ ⟨hf', hD', h'⟩
    have e : f' ^ 2 * D' = f ^ 2 * D := by
      have : ((f' ^ 2 * D' : ℕ) : ℤ) = ((f ^ 2 * D : ℕ) : ℤ) := by
        rw [← hN, ← ht2]
        push_cast
        simpa using h'.symm
      exact_mod_cast this
    obtain ⟨h1, h2⟩ := aux_unique hf' hf hD' hD e
    exact Prod.ext h1 h2

/-- RA-006 (c) — (2.4): √(t² − 4) = f √D₀ (M-V1 factors through the conductor).
Locus: §2.1, (2.4), `B1-PUB.md` l. 363–367 (display l. 367); (2.12), l. 441.
PDF prefix `e08954fc`. -/
theorem ra_006_eigen_gap (t : ℤ) (f D₀ : ℕ) (ht : 2 < |t|) (hD : IsFundDisc D₀)
    (hfD : t ^ 2 - 4 = (f : ℤ) ^ 2 * D₀) :
    Real.sqrt ((t : ℝ) ^ 2 - 4) = f * Real.sqrt D₀ := by
  have h : ((t : ℝ) ^ 2 - 4) = (f : ℝ) ^ 2 * D₀ := by exact_mod_cast hfD
  rw [h, Real.sqrt_mul (by positivity), Real.sqrt_sq (by positivity)]

/-- RA-008 (a) — Proposition 2.1, (2.6): ∏_{k=1}^{m−1} 2 sin(kπ/m) = m for every m ≥ 2.
Locus: §2.1, Proposition 2.1, (2.6), `B1-PUB.md` l. 378–384 (display l. 380).
PDF prefix `e08954fc`. -/
theorem ra_008_prod_sin (m : ℕ) (hm : 2 ≤ m) :
    ∏ k ∈ Finset.Icc 1 (m - 1), 2 * Real.sin (k * Real.pi / m) = m := by
  obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
  have hm0 : n + 1 ≠ 0 := by omega
  have hμ := Complex.isPrimitiveRoot_exp (n + 1) hm0
  have hprod := hμ.prod_one_sub_pow_eq_order
  have hnorm := congrArg (fun z : ℂ => ‖z‖) hprod
  simp only [norm_prod] at hnorm
  have hR : ‖((n : ℂ) + 1)‖ = (n : ℝ) + 1 := by
    have : ((n : ℂ) + 1) = ((n + 1 : ℕ) : ℂ) := by push_cast; ring
    rw [this, Complex.norm_natCast]
    push_cast
    ring
  rw [hR] at hnorm
  have hfac : ∀ k ∈ Finset.range n,
      ‖1 - Complex.exp (2 * Real.pi * Complex.I / ((n + 1 : ℕ) : ℂ)) ^ (k + 1)‖ =
        2 * Real.sin (((k + 1 : ℕ) : ℝ) * Real.pi / ((n + 1 : ℕ) : ℝ)) := by
    intro k hk
    rw [Finset.mem_range] at hk
    rw [norm_sub_rev, ← Complex.exp_nat_mul]
    have e : ((k + 1 : ℕ) : ℂ) * (2 * Real.pi * Complex.I / ((n + 1 : ℕ) : ℂ)) =
        Complex.I * ((2 * Real.pi * ((k + 1 : ℕ) : ℝ) / ((n + 1 : ℕ) : ℝ) : ℝ) : ℂ) := by
      push_cast
      ring
    rw [e, Complex.norm_exp_I_mul_ofReal_sub_one, Real.norm_eq_abs]
    rw [show 2 * Real.pi * ((k + 1 : ℕ) : ℝ) / ((n + 1 : ℕ) : ℝ) / 2 =
      ((k + 1 : ℕ) : ℝ) * Real.pi / ((n + 1 : ℕ) : ℝ) by ring]
    apply abs_of_nonneg
    apply mul_nonneg (by norm_num)
    apply Real.sin_nonneg_of_nonneg_of_le_pi (by positivity)
    have hpos : (0 : ℝ) < ((n + 1 : ℕ) : ℝ) := by positivity
    rw [div_le_iff₀ hpos]
    have : ((k + 1 : ℕ) : ℝ) ≤ ((n + 1 : ℕ) : ℝ) := by exact_mod_cast (by omega : k + 1 ≤ n + 1)
    nlinarith [Real.pi_pos]
  rw [Finset.prod_congr rfl hfac] at hnorm
  rw [show n + 1 - 1 = n by omega]
  calc ∏ k ∈ Finset.Icc 1 n, 2 * Real.sin (k * Real.pi / ((n + 1 : ℕ) : ℝ))
      = ∏ k ∈ Finset.range n, 2 * Real.sin (((k + 1 : ℕ) : ℝ) * Real.pi / ((n + 1 : ℕ) : ℝ)) := by
        apply Finset.prod_nbij' (fun k => k - 1) (fun k => k + 1)
        · intro a ha
          simp only [Finset.mem_Icc, Finset.mem_range] at ha ⊢
          omega
        · intro a ha
          simp only [Finset.mem_Icc, Finset.mem_range] at ha ⊢
          omega
        · intro a ha
          simp only [Finset.mem_Icc] at ha
          omega
        · intro a ha
          simp only [Finset.mem_range] at ha
          omega
        · intro a ha
          simp only [Finset.mem_Icc] at ha
          rw [Nat.sub_add_cancel ha.1]
    _ = (n : ℝ) + 1 := hnorm
    _ = ((n + 1 : ℕ) : ℝ) := by push_cast; ring

/-- Icc 1 x = Ioc 0 x over ℕ. -/
lemma aux_Icc_one (x : ℕ) : Finset.Icc 1 x = Finset.Ioc 0 x := by
  ext k
  simp only [Finset.mem_Icc, Finset.mem_Ioc]
  omega

/-- ⌈(2r+1)/2⌉₊ = r + 1. -/
lemma aux_ceil_odd (r : ℕ) : ⌈((2 * r + 1 : ℕ) : ℚ) / 2⌉₊ = r + 1 := by
  rw [Nat.ceil_eq_iff (by omega)]
  simp only [Nat.add_sub_cancel]
  push_cast
  constructor
  · rw [lt_div_iff₀ (by norm_num)]
    linarith
  · rw [div_le_iff₀ (by norm_num)]
    linarith

/-- ⌈(n+n)/2⌉₊ = n. -/
lemma aux_ceil_even (n : ℕ) : ⌈((n + n : ℕ) : ℚ) / 2⌉₊ = n := by
  push_cast
  rw [show ((n : ℚ) + n) / 2 = n by ring]
  exact Nat.ceil_natCast n

/-- The pairing k ↦ m − k (Real.sin_pi_sub). -/
lemma aux_sin_reflect (m k : ℕ) (hk : k ≤ m) (hm : m ≠ 0) :
    2 * Real.sin (((m - k : ℕ) : ℝ) * Real.pi / m) = 2 * Real.sin (k * Real.pi / m) := by
  rw [Nat.cast_sub hk]
  have hm' : (m : ℝ) ≠ 0 := by exact_mod_cast hm
  rw [show ((m : ℝ) - k) * Real.pi / m = Real.pi - k * Real.pi / m by field_simp]
  rw [Real.sin_pi_sub]

/-- The reflected half of the product. -/
lemma aux_reflect (m a : ℕ) (ha : a < m) :
    ∏ k ∈ Finset.Ioc a (m - 1), 2 * Real.sin (k * Real.pi / m) =
      ∏ k ∈ Finset.Ioc 0 (m - 1 - a), 2 * Real.sin (k * Real.pi / m) := by
  apply Finset.prod_nbij' (fun k => m - k) (fun k => m - k)
  · intro x hx
    simp only [Finset.mem_Ioc] at hx ⊢
    omega
  · intro x hx
    simp only [Finset.mem_Ioc] at hx ⊢
    omega
  · intro x hx
    simp only [Finset.mem_Ioc] at hx
    omega
  · intro x hx
    simp only [Finset.mem_Ioc] at hx
    omega
  · intro x hx
    simp only [Finset.mem_Ioc] at hx
    exact (aux_sin_reflect m x (by omega) (by omega)).symm

/-- H(m) ≥ 0. -/
lemma aux_H_nonneg (m : ℕ) : 0 ≤ H m := by
  unfold H
  apply Finset.prod_nonneg
  intro k hk
  simp only [Finset.mem_Icc] at hk
  have hc : ⌈(m : ℚ) / 2⌉₊ ≤ m := by
    rw [Nat.ceil_le]
    have : (0 : ℚ) ≤ m := by positivity
    linarith
  have hkm : k ≤ m := by omega
  have hm : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  apply mul_nonneg (by norm_num)
  apply Real.sin_nonneg_of_nonneg_of_le_pi (by positivity)
  rw [div_le_iff₀ hm]
  have : (k : ℝ) ≤ m := by exact_mod_cast hkm
  nlinarith [Real.pi_pos]

/-- The squared fold: H(m)² = m (m odd), 2 H(m)² = m (m even). -/
lemma aux_H_sq (m : ℕ) (hm : 2 ≤ m) : (Odd m → H m ^ 2 = m) ∧ (Even m → 2 * H m ^ 2 = m) := by
  have hP := ra_008_prod_sin m hm
  rw [aux_Icc_one] at hP
  constructor
  · rintro ⟨r, rfl⟩
    have hH : H (2 * r + 1) = ∏ k ∈ Finset.Ioc 0 r,
        2 * Real.sin (k * Real.pi / ((2 * r + 1 : ℕ) : ℝ)) := by
      unfold H
      rw [aux_ceil_odd, aux_Icc_one, Nat.add_sub_cancel]
    rw [← Finset.prod_Ioc_consecutive _ (Nat.zero_le r) (show r ≤ 2 * r + 1 - 1 by omega),
      aux_reflect (2 * r + 1) r (by omega), show 2 * r + 1 - 1 - r = r by omega] at hP
    rw [hH, sq]
    exact hP
  · rintro ⟨n, rfl⟩
    obtain ⟨n', rfl⟩ : ∃ n', n = n' + 1 := ⟨n - 1, by omega⟩
    have hH : H (n' + 1 + (n' + 1)) = ∏ k ∈ Finset.Ioc 0 n',
        2 * Real.sin (k * Real.pi / ((n' + 1 + (n' + 1) : ℕ) : ℝ)) := by
      unfold H
      rw [aux_ceil_even, aux_Icc_one, Nat.add_sub_cancel]
    have hmid : 2 * Real.sin (((n' + 1 : ℕ) : ℝ) * Real.pi / ((n' + 1 + (n' + 1) : ℕ) : ℝ)) = 2 := by
      rw [show ((n' + 1 : ℕ) : ℝ) * Real.pi / ((n' + 1 + (n' + 1) : ℕ) : ℝ) = Real.pi / 2 by
        push_cast
        field_simp
        ring]
      rw [Real.sin_pi_div_two]
      ring
    rw [← Finset.prod_Ioc_consecutive _ (Nat.zero_le (n' + 1))
        (show n' + 1 ≤ n' + 1 + (n' + 1) - 1 by omega),
      aux_reflect (n' + 1 + (n' + 1)) (n' + 1) (by omega),
      show n' + 1 + (n' + 1) - 1 - (n' + 1) = n' by omega,
      Finset.prod_Ioc_succ_top (Nat.zero_le n'), hmid] at hP
    rw [hH]
    linear_combination hP

/-- RA-008 (b) — Proposition 2.1, (2.7): H(m) = √m (m odd), H(m) = √(m/2) (m even).
Locus: §2.1, Proposition 2.1, (2.7), `B1-PUB.md` l. 378–384 (display l. 382–383);
H from (2.3), l. 357. PDF prefix `e08954fc`. -/
theorem ra_008_fold (m : ℕ) (hm : 2 ≤ m) :
    (Odd m → H m = Real.sqrt m) ∧ (Even m → H m = Real.sqrt ((m : ℝ) / 2)) := by
  obtain ⟨h1, h2⟩ := aux_H_sq m hm
  have hH := aux_H_nonneg m
  constructor
  · intro ho
    rw [← h1 ho, Real.sqrt_sq hH]
  · intro he
    rw [← h2 he, show 2 * H m ^ 2 / 2 = H m ^ 2 by ring, Real.sqrt_sq hH]

/-- RA-008 (c) — Proposition 2.1, "In particular": H(m) is the square root of an integer, so
deg_ℚ H(m) ≤ 2 (with H(m) integral over ℚ).
Locus: §2.1, Proposition 2.1, `B1-PUB.md` l. 378–384 (the last sentence, l. 384–385).
PDF prefix `e08954fc`. -/
theorem ra_008_deg (m : ℕ) (hm : 2 ≤ m) :
    (∃ n : ℕ, H m = Real.sqrt n) ∧ IsIntegral ℚ (H m) ∧
      (minpoly ℚ (H m)).natDegree ≤ 2 := by
  obtain ⟨n, hn⟩ : ∃ n : ℕ, H m = Real.sqrt n := by
    rcases Nat.even_or_odd m with he | ho
    · refine ⟨m / 2, ?_⟩
      rw [(ra_008_fold m hm).2 he]
      congr 1
      obtain ⟨k, rfl⟩ := he
      rw [show (k + k) / 2 = k by omega]
      push_cast
      ring
    · exact ⟨m, (ra_008_fold m hm).1 ho⟩
  have hroot : Polynomial.aeval (H m) (Polynomial.X ^ 2 - Polynomial.C (n : ℚ)) = 0 := by
    simp only [map_sub, map_pow, Polynomial.aeval_X, Polynomial.aeval_C, hn]
    rw [Real.sq_sqrt (Nat.cast_nonneg _)]
    simp
  have hmonic : (Polynomial.X ^ 2 - Polynomial.C (n : ℚ)).Monic :=
    Polynomial.monic_X_pow_sub_C _ (by norm_num)
  have hint : IsIntegral ℚ (H m) := ⟨_, hmonic, hroot⟩
  refine ⟨⟨n, hn⟩, hint, ?_⟩
  have hdeg := minpoly.min ℚ (H m) hmonic hroot
  rw [Polynomial.degree_X_pow_sub_C (by norm_num)] at hdeg
  exact Polynomial.natDegree_le_of_degree_le hdeg

/-- 2cos(π/4) = √2. -/
lemma aux_cos4 : 2 * Real.cos (Real.pi / 4) = Real.sqrt 2 := by
  rw [Real.cos_pi_div_four]
  ring

/-- 2sin(π/4) = √2. -/
lemma aux_sin4 : 2 * Real.sin (Real.pi / 4) = Real.sqrt 2 := by
  rw [Real.sin_pi_div_four]
  ring

/-- γ(4) = √2. -/
lemma aux_gap4 : gap 4 = Real.sqrt 2 := by
  rw [ra_006_gap 4 (by norm_num)]
  simp only [Nat.cast_ofNat]
  exact aux_sin4

/-- H(4) = √2. -/
lemma aux_H4 : H 4 = Real.sqrt 2 := by
  rw [(ra_008_fold 4 (by norm_num)).2 ⟨2, rfl⟩]
  norm_num

/-- cos(π/m) = sin(π/m) forces m = 4 (sin injective on [−π/2, π/2]). -/
lemma aux_cos_eq_sin (m : ℕ) (hm : 2 ≤ m)
    (h : 2 * Real.cos (Real.pi / m) = 2 * Real.sin (Real.pi / m)) : m = 4 := by
  have h0 := aux_pi_div_pos m hm
  have h1 := aux_pi_div_le m hm
  have hcs : Real.sin (Real.pi / 2 - Real.pi / m) = Real.sin (Real.pi / m) := by
    rw [Real.sin_pi_div_two_sub]
    linarith
  have hinj := Real.injOn_sin ⟨by linarith [Real.pi_pos], by linarith⟩
    ⟨by linarith, by linarith⟩ hcs
  have e : Real.pi / m = Real.pi / 4 := by linarith
  have hmpos : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  rw [div_eq_div_iff hmpos.ne' (by norm_num)] at e
  have e2 := mul_left_cancel₀ Real.pi_ne_zero e
  have : (m : ℝ) = 4 := by linarith
  exact_mod_cast this

/-- RA-010 (a) — Remark 2.3, (2.11): at order 4 the defining trace, the gap and the half-product
are one number, √2.
Locus: §2.1, Remark 2.3, (2.11), `B1-PUB.md` l. 415–420 (display l. 417). PDF prefix `e08954fc`. -/
theorem ra_010_coincidence :
    2 * Real.cos (Real.pi / 4) = 2 * Real.sin (Real.pi / 4) ∧
      2 * Real.sin (Real.pi / 4) = Real.sqrt 2 ∧
      gap 4 = Real.sqrt 2 ∧ H 4 = Real.sqrt 2 := by
  exact ⟨by rw [aux_cos4, aux_sin4], aux_sin4, aux_gap4, aux_H4⟩

/-- RA-010 (b) — Remark 2.3: the triple coincidence holds at order m ≥ 2 exactly when m = 4
("at no other order whatever").
Locus: §2.1, Remark 2.3, `B1-PUB.md` l. 415–420. PDF prefix `e08954fc`. -/
theorem ra_010_triple_unique (m : ℕ) (hm : 2 ≤ m) :
    (2 * Real.cos (Real.pi / m) = gap m ∧ gap m = H m) ↔ m = 4 := by
  constructor
  · rintro ⟨h1, _⟩
    rw [ra_006_gap m hm] at h1
    exact aux_cos_eq_sin m hm h1
  · rintro rfl
    refine ⟨?_, by rw [aux_gap4, aux_H4]⟩
    simp only [Nat.cast_ofNat]
    rw [aux_cos4, aux_gap4]

/-- RA-010 (b) — Remark 2.3: 2cos(π/m) = 2sin(π/m) already forces m = 4 ("Uniqueness here is
unbounded").
Locus: §2.1, Remark 2.3, `B1-PUB.md` l. 415–420 (l. 419–420). PDF prefix `e08954fc`. -/
theorem ra_010_cos_eq_sin (m : ℕ) (hm : 2 ≤ m)
    (h : 2 * Real.cos (Real.pi / m) = 2 * Real.sin (Real.pi / m)) : m = 4 := by
  exact aux_cos_eq_sin m hm h

/-- √(a² b) = a √b for a, b ≥ 0. -/
lemma aux_sqrt_sq_mul (a b : ℝ) (ha : 0 ≤ a) :
    Real.sqrt (a ^ 2 * b) = a * Real.sqrt b := by
  rw [Real.sqrt_mul (by positivity), Real.sqrt_sq ha]

/-- RA-011 (a) — Proposition 2.4: by (2.4) the eigenvalue gap and the field discriminant agree
exactly when the conductor f = 1.
Locus: §2.1, Proposition 2.4, `B1-PUB.md` l. 422–424; (2.4) l. 367; (2.12) l. 441.
PDF prefix `e08954fc`. -/
theorem ra_011_separation (t : ℤ) (f D₀ : ℕ) (ht : 2 < |t|) (hD : IsFundDisc D₀)
    (hfD : t ^ 2 - 4 = (f : ℤ) ^ 2 * D₀) :
    Real.sqrt ((t : ℝ) ^ 2 - 4) = Real.sqrt D₀ ↔ f = 1 := by
  rw [ra_006_eigen_gap t f D₀ ht hD hfD]
  have hD0 : 0 < D₀ := aux_fundDisc_pos hD
  have hs : 0 < Real.sqrt D₀ := Real.sqrt_pos.mpr (by exact_mod_cast hD0)
  constructor
  · intro h
    have h2 : (f : ℝ) * Real.sqrt D₀ = 1 * Real.sqrt D₀ := by rw [h, one_mul]
    have h3 : (f : ℝ) = 1 := mul_right_cancel₀ hs.ne' h2
    exact_mod_cast h3
  · rintro rfl
    simp

lemma aux_fd5 : IsFundDisc 5 := Or.inl ⟨by decide, Nat.prime_five.squarefree⟩

lemma aux_fd13 : IsFundDisc 13 := Or.inl ⟨by decide, (by norm_num : Nat.Prime 13).squarefree⟩

lemma aux_fd21 : IsFundDisc 21 := Or.inl ⟨by decide, by
  rw [show (21 : ℕ) = 3 * 7 by norm_num, Nat.squarefree_mul_iff]
  exact ⟨by norm_num, Nat.prime_three.squarefree, (by norm_num : Nat.Prime 7).squarefree⟩⟩

lemma aux_fd77 : IsFundDisc 77 := Or.inl ⟨by decide, by
  rw [show (77 : ℕ) = 7 * 11 by norm_num, Nat.squarefree_mul_iff]
  exact ⟨by norm_num, (by norm_num : Nat.Prime 7).squarefree,
    (by norm_num : Nat.Prime 11).squarefree⟩⟩

lemma aux_fd8 : IsFundDisc 8 := Or.inr ⟨2, by norm_num, Or.inl (by decide), Nat.prime_two.squarefree⟩

lemma aux_fd12 : IsFundDisc 12 :=
  Or.inr ⟨3, by norm_num, Or.inr (by decide), Nat.prime_three.squarefree⟩

lemma aux_fd24 : IsFundDisc 24 := Or.inr ⟨6, by norm_num, Or.inl (by decide), by
  rw [show (6 : ℕ) = 2 * 3 by norm_num, Nat.squarefree_mul_iff]
  exact ⟨by norm_num, Nat.prime_two.squarefree, Nat.prime_three.squarefree⟩⟩

lemma aux_fd60 : IsFundDisc 60 := Or.inr ⟨15, by norm_num, Or.inr (by decide), by
  rw [show (15 : ℕ) = 3 * 5 by norm_num, Nat.squarefree_mul_iff]
  exact ⟨by norm_num, Nat.prime_three.squarefree, Nat.prime_five.squarefree⟩⟩

lemma aux_fd140 : IsFundDisc 140 := Or.inr ⟨35, by norm_num, Or.inr (by decide), by
  rw [show (35 : ℕ) = 5 * 7 by norm_num, Nat.squarefree_mul_iff]
  exact ⟨by norm_num, Nat.prime_five.squarefree, (by norm_num : Nat.Prime 7).squarefree⟩⟩

/-- RA-011 (b) — Table 2.1's caption over its whole range: for 3 ≤ t ≤ 12, f > 1 exactly at the four
printed rows.
Locus: §2.1, Table 2.1, `B1-PUB.md` l. 426–433. PDF prefix `e08954fc`. -/
theorem ra_011_table (t f D₀ : ℕ) (ht3 : 3 ≤ t) (ht12 : t ≤ 12) (hD : IsFundDisc D₀)
    (hfD : (t : ℤ) ^ 2 - 4 = (f : ℤ) ^ 2 * D₀) :
    1 < f ↔ (t, D₀, f) ∈ ({(6, 8, 2), (7, 5, 3), (10, 24, 2), (11, 13, 3)} :
      Finset (ℕ × ℕ × ℕ)) := by
  have hN : f ^ 2 * D₀ = t ^ 2 - 4 := by
    have h4 : 4 ≤ t ^ 2 := by nlinarith
    have : ((f ^ 2 * D₀ : ℕ) : ℤ) = ((t ^ 2 - 4 : ℕ) : ℤ) := by
      rw [Nat.cast_sub h4]
      push_cast
      linarith
    exact_mod_cast this
  have hf0 : 0 < f := by
    rcases Nat.eq_zero_or_pos f with rfl | h
    · have h9 : 9 ≤ t ^ 2 := by nlinarith
      simp at hN
      omega
    · exact h
  interval_cases t
  · obtain ⟨rfl, rfl⟩ := aux_unique (f' := 1) (D' := 5) hf0 (by norm_num) hD aux_fd5
      (by rw [hN]; norm_num)
    decide
  · obtain ⟨rfl, rfl⟩ := aux_unique (f' := 1) (D' := 12) hf0 (by norm_num) hD aux_fd12
      (by rw [hN]; norm_num)
    decide
  · obtain ⟨rfl, rfl⟩ := aux_unique (f' := 1) (D' := 21) hf0 (by norm_num) hD aux_fd21
      (by rw [hN]; norm_num)
    decide
  · obtain ⟨rfl, rfl⟩ := aux_unique (f' := 2) (D' := 8) hf0 (by norm_num) hD aux_fd8
      (by rw [hN]; norm_num)
    decide
  · obtain ⟨rfl, rfl⟩ := aux_unique (f' := 3) (D' := 5) hf0 (by norm_num) hD aux_fd5
      (by rw [hN]; norm_num)
    decide
  · obtain ⟨rfl, rfl⟩ := aux_unique (f' := 1) (D' := 60) hf0 (by norm_num) hD aux_fd60
      (by rw [hN]; norm_num)
    decide
  · obtain ⟨rfl, rfl⟩ := aux_unique (f' := 1) (D' := 77) hf0 (by norm_num) hD aux_fd77
      (by rw [hN]; norm_num)
    decide
  · obtain ⟨rfl, rfl⟩ := aux_unique (f' := 2) (D' := 24) hf0 (by norm_num) hD aux_fd24
      (by rw [hN]; norm_num)
    decide
  · obtain ⟨rfl, rfl⟩ := aux_unique (f' := 3) (D' := 13) hf0 (by norm_num) hD aux_fd13
      (by rw [hN]; norm_num)
    decide
  · obtain ⟨rfl, rfl⟩ := aux_unique (f' := 1) (D' := 140) hf0 (by norm_num) hD aux_fd140
      (by rw [hN]; norm_num)
    decide

/-- RA-011 (c) — Table 2.1's rows: t² − 4 = f² D₀ with D₀ a fundamental discriminant.
Locus: §2.1, Table 2.1, `B1-PUB.md` l. 426–433 (rows l. 430–433). PDF prefix `e08954fc`. -/
theorem ra_011_rows :
    (6 ^ 2 - 4 = 32 ∧ 32 = 2 ^ 2 * 8 ∧ IsFundDisc 8) ∧
      (7 ^ 2 - 4 = 45 ∧ 45 = 3 ^ 2 * 5 ∧ IsFundDisc 5) ∧
      (10 ^ 2 - 4 = 96 ∧ 96 = 2 ^ 2 * 24 ∧ IsFundDisc 24) ∧
      (11 ^ 2 - 4 = 117 ∧ 117 = 3 ^ 2 * 13 ∧ IsFundDisc 13) := by
  exact ⟨⟨by norm_num, by norm_num, aux_fd8⟩, ⟨by norm_num, by norm_num, aux_fd5⟩,
    ⟨by norm_num, by norm_num, aux_fd24⟩, ⟨by norm_num, by norm_num, aux_fd13⟩⟩

/-- RA-011 (d) — Table 2.1's "returns" columns: √32 = 4√2, √8 = 2√2, √45 = 3√5, √117 = 3√13.
Locus: §2.1, Table 2.1, `B1-PUB.md` l. 426–433 (rows l. 430–433). PDF prefix `e08954fc`. -/
theorem ra_011_returns :
    Real.sqrt 32 = 4 * Real.sqrt 2 ∧ Real.sqrt 8 = 2 * Real.sqrt 2 ∧
      Real.sqrt 45 = 3 * Real.sqrt 5 ∧ Real.sqrt 117 = 3 * Real.sqrt 13 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [show (32 : ℝ) = 4 ^ 2 * 2 by norm_num, aux_sqrt_sq_mul 4 2 (by norm_num)]
  · rw [show (8 : ℝ) = 2 ^ 2 * 2 by norm_num, aux_sqrt_sq_mul 2 2 (by norm_num)]
  · rw [show (45 : ℝ) = 3 ^ 2 * 5 by norm_num, aux_sqrt_sq_mul 3 5 (by norm_num)]
  · rw [show (117 : ℝ) = 3 ^ 2 * 13 by norm_num, aux_sqrt_sq_mul 3 13 (by norm_num)]

/-- H(1) = 1 (the empty product). -/
lemma aux_H1 : H 1 = 1 := by
  have : ⌈((1 : ℕ) : ℚ) / 2⌉₊ = 1 := by
    rw [Nat.ceil_eq_iff (by norm_num)]
    norm_num
  unfold H
  rw [this]
  simp

/-- RA-014a — Proposition 2.7, (2.15): for odd n, H(2n) = √(2n/2) = √n = H(n).
Locus: §2.3, Proposition 2.7, (2.15), `B1-PUB.md` l. 544–548 (display l. 545); (2.7) l. 382–383.
PDF prefix `e08954fc`. -/
theorem ra_014a_forced (n : ℕ) (hn : Odd n) :
    H (2 * n) = Real.sqrt (2 * (n : ℝ) / 2) ∧ Real.sqrt (2 * (n : ℝ) / 2) = Real.sqrt n ∧
      Real.sqrt n = H n := by
  have hn1 : 1 ≤ n := hn.pos
  refine ⟨?_, by congr 1; ring, ?_⟩
  · rw [(ra_008_fold (2 * n) (by omega)).2 (even_two_mul n)]
    push_cast
    ring_nf
  · rcases Nat.lt_or_ge n 2 with h | h
    · have : n = 1 := by omega
      subst this
      rw [aux_H1]
      simp
    · exact ((ra_008_fold n h).1 hn).symm

/-- RA-014a — Proposition 2.7, "Hence": H(6) = H(3) and H(10) = H(5) (R3-a ↔ R3-b, R5-a ↔ R5-b).
Locus: §2.3, Proposition 2.7, `B1-PUB.md` l. 544–548. PDF prefix `e08954fc`. -/
theorem ra_014a_forced_instances : H 6 = H 3 ∧ H 10 = H 5 := by
  have h3 := ra_014a_forced 3 ⟨1, rfl⟩
  have h5 := ra_014a_forced 5 ⟨2, rfl⟩
  exact ⟨h3.1.trans (h3.2.1.trans h3.2.2), h5.1.trans (h5.2.1.trans h5.2.2)⟩

/-- RA-014a — Table 2.3, the √2 torsion seats R2-a, R2-b, R2-c.
Locus: §2.3, Table 2.3, `B1-PUB.md` l. 503–511 (rows l. 507–509); Proposition 2.6, l. 513–516.
PDF prefix `e08954fc`. -/
theorem ra_014a_sqrt2_torsion :
    (2 * Real.sin (Real.pi / 4) = Real.sqrt 2 ∧ gap 4 = Real.sqrt 2) ∧
      (H 4 = Real.sqrt (4 / 2) ∧ Real.sqrt (4 / 2) = Real.sqrt 2) ∧
      2 * Real.cos (Real.pi / 4) = Real.sqrt 2 := by
  refine ⟨⟨aux_sin4, aux_gap4⟩, ⟨?_, by norm_num⟩, aux_cos4⟩
  rw [(ra_008_fold 4 (by norm_num)).2 ⟨2, rfl⟩]
  norm_num

/-- RA-014a — Table 2.3 R2-e: t ↦ √(4 − t²) is an involution of [0, 2] whose only fixed point
there is √2.
Locus: §2.3, Table 2.3 row R2-e, `B1-PUB.md` l. 511; Proposition 2.6, l. 513–516.
PDF prefix `e08954fc`. -/
theorem ra_014a_involution :
    (∀ t ∈ Set.Icc (0 : ℝ) 2, Real.sqrt (4 - Real.sqrt (4 - t ^ 2) ^ 2) = t) ∧
      ∀ t ∈ Set.Icc (0 : ℝ) 2, (Real.sqrt (4 - t ^ 2) = t ↔ t = Real.sqrt 2) := by
  constructor
  · rintro t ⟨h0, h2⟩
    have h4 : 0 ≤ 4 - t ^ 2 := by nlinarith
    rw [Real.sq_sqrt h4, show (4 : ℝ) - (4 - t ^ 2) = t ^ 2 by ring, Real.sqrt_sq h0]
  · rintro t ⟨h0, h2⟩
    have h4 : 0 ≤ 4 - t ^ 2 := by nlinarith
    constructor
    · intro h
      have e : 4 - t ^ 2 = t ^ 2 := by
        calc 4 - t ^ 2 = Real.sqrt (4 - t ^ 2) ^ 2 := (Real.sq_sqrt h4).symm
          _ = t ^ 2 := by rw [h]
      have ht2 : t ^ 2 = 2 := by linarith
      rw [← ht2, Real.sqrt_sq h0]
    · rintro rfl
      rw [Real.sq_sqrt (by norm_num)]
      norm_num

/-- RA-014a — Proposition 2.6: the order-indexed descriptions γ(m), H(m), λ_m coincide only at
m = 4 ("coincide only there").
Locus: §2.3, Proposition 2.6, `B1-PUB.md` l. 513–516; (2.11) l. 417. PDF prefix `e08954fc`. -/
theorem ra_014a_only_there (m : ℕ) (hm : 2 ≤ m)
    (h : gap m = H m ∧ H m = 2 * Real.cos (Real.pi / m)) : m = 4 := by
  have h1 : 2 * Real.cos (Real.pi / m) = 2 * Real.sin (Real.pi / m) := by
    rw [← ra_006_gap m hm, h.1, h.2]
  exact ra_010_cos_eq_sin m hm h1

/-- (√2)² = 2. -/
lemma aux_s2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)

/-- A lower bound for log(1 + √2) (exponential series, mathlib's `Real.exp_bound'`). -/
lemma aux_log_silver_lo : (0.8813725 : ℝ) ≤ Real.log (1 + Real.sqrt 2) := by
  rw [Real.le_log_iff_exp_le (by positivity)]
  have hs : (1.414213 : ℝ) ≤ Real.sqrt 2 := by
    rw [Real.le_sqrt (by norm_num) (by norm_num)]
    norm_num
  have hb := Real.exp_bound' (x := 0.8813725) (by norm_num) (by norm_num) (n := 14) (by norm_num)
  have hsum : (∑ m ∈ Finset.range 14, (0.8813725 : ℝ) ^ m / (m.factorial : ℝ)) +
      (0.8813725 : ℝ) ^ 14 * ((14 : ℕ) + 1) / (((14 : ℕ).factorial : ℝ) * (14 : ℕ)) ≤ 2.414213 := by
    norm_num [Finset.sum_range_succ, Nat.factorial]
  linarith

/-- An upper bound for log(1 + √2) (exponential series, mathlib's `Real.sum_le_exp_of_nonneg`). -/
lemma aux_log_silver_hi : Real.log (1 + Real.sqrt 2) < 0.881375 := by
  rw [Real.log_lt_iff_lt_exp (by positivity)]
  have hs : Real.sqrt 2 < 1.4142136 := by
    rw [Real.sqrt_lt' (by norm_num)]
    norm_num
  have hb := Real.sum_le_exp_of_nonneg (x := 0.881375) (by norm_num) 14
  have hsum : (2.4142136 : ℝ) < ∑ i ∈ Finset.range 14, (0.881375 : ℝ) ^ i / (i.factorial : ℝ) := by
    norm_num [Finset.sum_range_succ, Nat.factorial]
  linarith

/-- RA-014a — Table 2.3 R2-d and the paragraph after Proposition 2.6: M = [[5, 2], [2, 1]], anchors
1 ± √2, ℓ = 4 log(1 + √2) = 3.52549…, conductor f = 2 over D₀ = 8 at t = 6.
Locus: §2.3, Table 2.3 row R2-d, `B1-PUB.md` l. 510; l. 518–522; ℓ = 2 arccosh(|t|/2), l. 283–284.
PDF prefix `e08954fc`. -/
theorem ra_014a_sqrt2_traveling :
    (!![5, 2; 2, 1] : Matrix (Fin 2) (Fin 2) ℤ).det = 1 ∧
      (!![5, 2; 2, 1] : Matrix (Fin 2) (Fin 2) ℤ).trace = 6 ∧
      (∀ z : ℝ, (5 * z + 2) / (2 * z + 1) = z ↔
        z = 1 + Real.sqrt 2 ∨ z = 1 - Real.sqrt 2) ∧
      2 * Real.arcosh (6 / 2) = 4 * Real.log (1 + Real.sqrt 2) ∧
      3.52549 ≤ 4 * Real.log (1 + Real.sqrt 2) ∧ 4 * Real.log (1 + Real.sqrt 2) < 3.52550 ∧
      ((6 : ℤ) ^ 2 - 4 = 2 ^ 2 * 8 ∧ IsFundDisc 8) := by
  have s2 := aux_s2
  refine ⟨by rw [Matrix.det_fin_two_of]; norm_num, by rw [Matrix.trace_fin_two_of]; norm_num,
    ?_, ?_, ?_, ?_, by norm_num, aux_fd8⟩
  · intro z
    constructor
    · intro h
      have hz : 2 * z + 1 ≠ 0 := by
        intro h0
        rw [h0, div_zero] at h
        linarith
      rw [div_eq_iff hz] at h
      have hq : (z - (1 + Real.sqrt 2)) * (z - (1 - Real.sqrt 2)) = 0 := by
        linear_combination (-1 / 2 : ℝ) * h - s2
      rcases mul_eq_zero.mp hq with h1 | h1
      · left
        linarith
      · right
        linarith
    · have hs0 : 0 ≤ Real.sqrt 2 := Real.sqrt_nonneg 2
      have hs1 : Real.sqrt 2 < 3 / 2 := by nlinarith
      rintro (rfl | rfl)
      · rw [div_eq_iff (by nlinarith)]
        linear_combination (-2 : ℝ) * s2
      · rw [div_eq_iff (by nlinarith)]
        linear_combination (-2 : ℝ) * s2
  · rw [show (6 : ℝ) / 2 = 3 by norm_num, Real.arcosh,
      show (3 : ℝ) ^ 2 - 1 = 2 ^ 2 * 2 by norm_num, aux_sqrt_sq_mul 2 2 (by norm_num),
      show (3 : ℝ) + 2 * Real.sqrt 2 = (1 + Real.sqrt 2) ^ 2 by linear_combination -s2,
      Real.log_pow]
    push_cast
    ring
  · linarith [aux_log_silver_lo]
  · linarith [aux_log_silver_hi]

/-- RA-014a — Table 2.4, the √3 seats R3-a, R3-b, R3-c, R3-d.
Locus: §2.3, Table 2.4, `B1-PUB.md` l. 524–532 (rows l. 528–531); ℓ = 2 arccosh(|t|/2), l. 283–284.
PDF prefix `e08954fc`. -/
theorem ra_014a_sqrt3 :
    (gap 3 = H 3 ∧ H 3 = Real.sqrt 3) ∧
      (H 6 = Real.sqrt (6 / 2) ∧ Real.sqrt (6 / 2) = Real.sqrt 3) ∧
      2 * Real.cos (Real.pi / 6) = Real.sqrt 3 ∧
      ((4 : ℤ) ^ 2 - 4 = 1 ^ 2 * 12 ∧ IsFundDisc 12) ∧
      2 * Real.arcosh (4 / 2) = 2 * Real.log (2 + Real.sqrt 3) ∧
      (2 + Real.sqrt 3) * (2 - Real.sqrt 3) = 1 := by
  have s3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hH3 : H 3 = Real.sqrt 3 := by
    rw [(ra_008_fold 3 (by norm_num)).1 ⟨1, rfl⟩]
    norm_num
  refine ⟨⟨?_, hH3⟩, ⟨?_, by norm_num⟩, ?_, ⟨by norm_num, aux_fd12⟩, ?_, ?_⟩
  · rw [hH3, ra_006_gap 3 (by norm_num)]
    simp only [Nat.cast_ofNat]
    rw [Real.sin_pi_div_three]
    ring
  · rw [(ra_008_fold 6 (by norm_num)).2 ⟨3, rfl⟩]
    norm_num
  · rw [Real.cos_pi_div_six]
    ring
  · rw [show (4 : ℝ) / 2 = 2 by norm_num, Real.arcosh]
    norm_num
  · linear_combination -s3

/-- H(5) = √5. -/
lemma aux_H5 : H 5 = Real.sqrt 5 := by
  rw [(ra_008_fold 5 (by norm_num)).1 ⟨2, rfl⟩]
  norm_num

/-- H(5) as the two printed factors. -/
lemma aux_H5_factors : H 5 = 2 * Real.sin (Real.pi / 5) * (2 * Real.sin (2 * Real.pi / 5)) := by
  have hc : ⌈((5 : ℕ) : ℚ) / 2⌉₊ = 3 := by
    rw [Nat.ceil_eq_iff (by norm_num)]
    norm_num
  unfold H
  rw [hc, show 3 - 1 = 2 by norm_num, show Finset.Icc 1 2 = {1, 2} by rfl,
    Finset.prod_pair (by norm_num)]
  norm_num

/-- φ + φ⁻¹ = √5. -/
lemma aux_phi_sum : Real.goldenRatio + Real.goldenRatio⁻¹ = Real.sqrt 5 := by
  rw [Real.inv_goldenRatio, ← sub_eq_add_neg, Real.goldenRatio_sub_goldenConj]

/-- φ² − φ⁻² = √5. -/
lemma aux_phi_sq_diff : Real.goldenRatio ^ 2 - Real.goldenRatio⁻¹ ^ 2 = Real.sqrt 5 := by
  rw [Real.inv_goldenRatio, neg_sq,
    show Real.goldenRatio ^ 2 - Real.goldenConj ^ 2 =
      (Real.goldenRatio - Real.goldenConj) * (Real.goldenRatio + Real.goldenConj) by ring,
    Real.goldenRatio_sub_goldenConj, Real.goldenRatio_add_goldenConj, mul_one]

/-- √(3² − 4) = √5. -/
lemma aux_sqrt_3sq : Real.sqrt (3 ^ 2 - 4) = Real.sqrt 5 := by norm_num

/-- RA-014a — Table 2.5, the √5 seats R5-a, R5-b, R5-c.
Locus: §2.3, Table 2.5, `B1-PUB.md` l. 534–542 (rows l. 538–540); ℓ = 2 arccosh(|t|/2), l. 283–284;
φ from (9.2), l. 3010. PDF prefix `e08954fc`. -/
theorem ra_014a_sqrt5 :
    (H 5 = 2 * Real.sin (Real.pi / 5) * (2 * Real.sin (2 * Real.pi / 5)) ∧
        2 * Real.sin (Real.pi / 5) * (2 * Real.sin (2 * Real.pi / 5)) = Real.sqrt 5) ∧
      (H 10 = Real.sqrt (10 / 2) ∧ Real.sqrt (10 / 2) = Real.sqrt 5) ∧
      (Real.sqrt (3 ^ 2 - 4) = Real.goldenRatio ^ 2 - Real.goldenRatio⁻¹ ^ 2 ∧
        Real.goldenRatio ^ 2 - Real.goldenRatio⁻¹ ^ 2 = Real.sqrt 5) ∧
      2 * Real.arcosh (3 / 2) = 4 * Real.log Real.goldenRatio ∧
      ((3 : ℤ) ^ 2 - 4 = 1 ^ 2 * 5 ∧ IsFundDisc 5) := by
  refine ⟨⟨aux_H5_factors, aux_H5_factors.symm.trans aux_H5⟩, ⟨?_, by norm_num⟩,
    ⟨aux_sqrt_3sq.trans aux_phi_sq_diff.symm, aux_phi_sq_diff⟩, ?_, ⟨by norm_num, aux_fd5⟩⟩
  · rw [(ra_008_fold 10 (by norm_num)).2 ⟨5, rfl⟩]
    norm_num
  · have e : Real.sqrt ((3 / 2 : ℝ) ^ 2 - 1) = (1 / 2) * Real.sqrt 5 := by
      rw [show (3 / 2 : ℝ) ^ 2 - 1 = (1 / 2) ^ 2 * 5 by norm_num,
        aux_sqrt_sq_mul (1 / 2) 5 (by norm_num)]
    have e2 : (3 / 2 : ℝ) + 1 / 2 * Real.sqrt 5 = Real.goldenRatio ^ 2 := by
      rw [Real.goldenRatio_sq]
      unfold Real.goldenRatio
      ring
    rw [Real.arcosh, e, e2, Real.log_pow]
    push_cast
    ring

/-- RA-019 — Remark 2.12, (2.24): H(10) = √(10/2) = √5 = 2.2360679774997896964… (the printed
nineteen decimals as an interval).
Locus: §2, Remark 2.12, (2.24), `B1-PUB.md` l. 700–708 (display l. 704). PDF prefix `e08954fc`. -/
theorem ra_019_h10 :
    H 10 = Real.sqrt (10 / 2) ∧ Real.sqrt (10 / 2) = Real.sqrt 5 ∧
      (2.2360679774997896964 : ℝ) ≤ Real.sqrt 5 ∧ Real.sqrt 5 < 2.2360679774997896965 := by
  refine ⟨?_, by norm_num, ?_, ?_⟩
  · rw [(ra_008_fold 10 (by norm_num)).2 ⟨5, rfl⟩]
    norm_num
  · rw [Real.le_sqrt (by norm_num) (by norm_num)]
    norm_num
  · rw [Real.sqrt_lt' (by norm_num)]
    norm_num

/-- RA-041 — (4.11): λ_q² = 4cos²(π/q) = 2 + 2cos(2π/q), λ_q = 2cos(π/q) of (4.10).
Locus: §4.4, (4.10)–(4.11), `B1-PUB.md` l. 1312–1322 (displays l. 1318, l. 1322).
PDF prefix `e08954fc`. -/
theorem ra_041_sq (q : ℕ) (hq : 3 ≤ q) :
    (2 * Real.cos (Real.pi / q)) ^ 2 = 4 * Real.cos (Real.pi / q) ^ 2 ∧
      4 * Real.cos (Real.pi / q) ^ 2 = 2 + 2 * Real.cos (2 * Real.pi / q) := by
  refine ⟨by ring, ?_⟩
  rw [Real.cos_sq (Real.pi / q), show 2 * (Real.pi / q) = 2 * Real.pi / q by ring]
  ring

/-- From 2π/q = π c: q c = 2. -/
lemma aux_q_eq (q : ℕ) (hq : 0 < q) (c : ℝ) (h : 2 * Real.pi / q = Real.pi * c) :
    (q : ℝ) * c = 2 := by
  have hq' : (q : ℝ) ≠ 0 := by exact_mod_cast hq.ne'
  rw [div_eq_iff hq'] at h
  have e : Real.pi * 2 = Real.pi * (q * c) := by linear_combination h
  have := mul_left_cancel₀ Real.pi_ne_zero e
  linarith

/-- λ_3² = 1. -/
lemma aux_val3 : (2 * Real.cos (Real.pi / 3)) ^ 2 = 1 := by
  rw [Real.cos_pi_div_three]
  norm_num

/-- λ_4² = 2. -/
lemma aux_val4 : (2 * Real.cos (Real.pi / 4)) ^ 2 = 2 := by
  rw [aux_cos4, Real.sq_sqrt (by norm_num)]

/-- λ_6² = 3. -/
lemma aux_val6 : (2 * Real.cos (Real.pi / 6)) ^ 2 = 3 := by
  rw [Real.cos_pi_div_six, show 2 * (Real.sqrt 3 / 2) = Real.sqrt 3 by ring,
    Real.sq_sqrt (by norm_num)]

/-- RA-041 — Proposition 4.9, (4.13): for integers q ≥ 3, λ_q² ∈ ℚ iff q ∈ {3, 4, 6}.
Locus: §4.4, Proposition 4.9, (4.13), `B1-PUB.md` l. 1328–1330. PDF prefix `e08954fc`. -/
theorem ra_041_rational_iff (q : ℕ) (hq : 3 ≤ q) :
    (∃ r : ℚ, (2 * Real.cos (Real.pi / q)) ^ 2 = r) ↔ q ∈ ({3, 4, 6} : Finset ℕ) := by
  constructor
  · rintro ⟨r, hr⟩
    have hq0 : 0 < q := by omega
    have hqR : (3 : ℝ) ≤ q := by exact_mod_cast hq
    have hsq := ra_041_sq q hq
    have hθ : ∃ r : ℚ, 2 * Real.pi / q = r * Real.pi := ⟨2 / q, by push_cast; ring⟩
    have hcos : ∃ s : ℚ, Real.cos (2 * Real.pi / q) = s := ⟨(r - 2) / 2, by
      push_cast
      linarith [hsq.1, hsq.2]⟩
    have hbnd : 2 * Real.pi / q ∈ Set.Icc 0 Real.pi := by
      constructor
      · positivity
      · rw [div_le_iff₀ (by positivity)]
        nlinarith [Real.pi_pos]
    have hpos : 0 < 2 * Real.pi / q := by positivity
    have hlt : 2 * Real.pi / q < Real.pi := by
      rw [div_lt_iff₀ (by positivity)]
      nlinarith [Real.pi_pos]
    have hn := niven_angle_eq hθ hcos hbnd
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hn
    rcases hn with h | h | h | h | h
    · linarith
    · have := aux_q_eq q hq0 (1 / 3) (by rw [h]; ring)
      have h6 : q = 6 := by
        have : (q : ℝ) = 6 := by linarith
        exact_mod_cast this
      simp [h6]
    · have := aux_q_eq q hq0 (1 / 2) (by rw [h]; ring)
      have h4 : q = 4 := by
        have : (q : ℝ) = 4 := by linarith
        exact_mod_cast this
      simp [h4]
    · have := aux_q_eq q hq0 (2 / 3) h
      have h3 : q = 3 := by
        have : (q : ℝ) = 3 := by linarith
        exact_mod_cast this
      simp [h3]
    · linarith
  · intro h
    simp only [Finset.mem_insert, Finset.mem_singleton] at h
    rcases h with rfl | rfl | rfl
    · exact ⟨1, by simp only [Nat.cast_ofNat]; rw [aux_val3]; norm_num⟩
    · exact ⟨2, by simp only [Nat.cast_ofNat]; rw [aux_val4]; norm_num⟩
    · exact ⟨3, by simp only [Nat.cast_ofNat]; rw [aux_val6]; norm_num⟩

/-- RA-041 — Proposition 4.9, (4.13): λ_3² = 1, λ_4² = 2, λ_6² = 3.
Locus: §4.4, Proposition 4.9, (4.13), `B1-PUB.md` l. 1328–1330. PDF prefix `e08954fc`. -/
theorem ra_041_values :
    (2 * Real.cos (Real.pi / 3)) ^ 2 = 1 ∧ (2 * Real.cos (Real.pi / 4)) ^ 2 = 2 ∧
      (2 * Real.cos (Real.pi / 6)) ^ 2 = 3 := by
  exact ⟨aux_val3, aux_val4, aux_val6⟩

/-- RA-042a — Corollary 4.10, (4.14) term by term: p = λ_q² on orders q ≥ 3 and levels p (p ≥ 1
squarefree) exactly at (3, 1), (4, 2), (6, 3).
Locus: §4.4, Corollary 4.10, (4.14), `B1-PUB.md` l. 1346–1352 (display l. 1348); p in the notation
of Theorem 4.5, l. 1236. PDF prefix `e08954fc`. -/
theorem ra_042a_term_by_term (q p : ℕ) (hq : 3 ≤ q) (hp : 1 ≤ p) (hsq : Squarefree p) :
    (p : ℝ) = (2 * Real.cos (Real.pi / q)) ^ 2 ↔
      (q, p) ∈ ({(3, 1), (4, 2), (6, 3)} : Finset (ℕ × ℕ)) := by
  constructor
  · intro h
    have hq3 : q ∈ ({3, 4, 6} : Finset ℕ) :=
      (ra_041_rational_iff q hq).1 ⟨p, by rw [← h]; norm_cast⟩
    simp only [Finset.mem_insert, Finset.mem_singleton] at hq3
    rcases hq3 with rfl | rfl | rfl
    · have e : (p : ℝ) = 1 := by rw [h]; simp only [Nat.cast_ofNat]; exact aux_val3
      have : p = 1 := by exact_mod_cast e
      simp [this]
    · have e : (p : ℝ) = 2 := by rw [h]; simp only [Nat.cast_ofNat]; exact aux_val4
      have : p = 2 := by exact_mod_cast e
      simp [this]
    · have e : (p : ℝ) = 3 := by rw [h]; simp only [Nat.cast_ofNat]; exact aux_val6
      have : p = 3 := by exact_mod_cast e
      simp [this]
  · intro h
    simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at h
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · simp only [Nat.cast_ofNat, Nat.cast_one]
      rw [aux_val3]
    · simp only [Nat.cast_ofNat]
      rw [aux_val4]
    · simp only [Nat.cast_ofNat]
      rw [aux_val6]

/-- RA-042a — Corollary 4.10: the two enumerations are one, read through (4.14); the level side
read as √p < 2 (Prop 4.1, l. 1163–1164).
Locus: §4.4, Corollary 4.10, `B1-PUB.md` l. 1346–1352. PDF prefix `e08954fc`. -/
theorem ra_042a_one_enumeration (p : ℕ) (hp : 1 ≤ p) (hsq : Squarefree p) :
    Real.sqrt p < 2 ↔ ∃ q : ℕ, 3 ≤ q ∧ (p : ℝ) = (2 * Real.cos (Real.pi / q)) ^ 2 := by
  constructor
  · intro h
    have hp4 : p < 4 := by
      have h0 : 0 ≤ Real.sqrt p := Real.sqrt_nonneg _
      have h1 := Real.sq_sqrt (Nat.cast_nonneg (α := ℝ) p)
      have : (p : ℝ) < 4 := by nlinarith
      exact_mod_cast this
    interval_cases p
    · exact ⟨3, le_refl _, (ra_042a_term_by_term 3 1 (by norm_num) hp hsq).2 (by decide)⟩
    · exact ⟨4, by norm_num, (ra_042a_term_by_term 4 2 (by norm_num) hp hsq).2 (by decide)⟩
    · exact ⟨6, by norm_num, (ra_042a_term_by_term 6 3 (by norm_num) hp hsq).2 (by decide)⟩
  · rintro ⟨q, hq, h⟩
    have hm := (ra_042a_term_by_term q p hq hp hsq).1 h
    simp only [Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at hm
    rcases hm with ⟨_, rfl⟩ | ⟨_, rfl⟩ | ⟨_, rfl⟩ <;>
      · rw [Real.sqrt_lt' (by norm_num)]
        norm_num

/-- TST = [[λ, λ² − 1], [1, λ]]. -/
lemma aux_TST (l : ℝ) :
    (!![1, l; 0, 1] * !![0, -1; 1, 0] * !![1, l; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ) =
      !![l, l ^ 2 - 1; 1, l] := by
  rw [Matrix.mul_fin_two, Matrix.mul_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> ring

/-- tr((TST)²) = 4λ² − 2. -/
lemma aux_tr_sq (l : ℝ) :
    ((!![l, l ^ 2 - 1; 1, l] : Matrix (Fin 2) (Fin 2) ℝ) ^ 2).trace = 4 * l ^ 2 - 2 := by
  rw [sq, Matrix.mul_fin_two, Matrix.trace_fin_two_of]
  ring

/-- RA-054 — Remark 5.11, (5.34): TST has trace 2λ_q and tr((TST)²) = 4λ_q² − 2.
Locus: §5, Remark 5.11, (5.34), `B1-PUB.md` l. 1730–1739 (display l. 1733); G(q)'s generators
l. 334–335. PDF prefix `e08954fc`. -/
theorem ra_054_square_trace (q : ℕ) (hq : 3 ≤ q) :
    let lam := 2 * Real.cos (Real.pi / q)
    let M : Matrix (Fin 2) (Fin 2) ℝ := !![1, lam; 0, 1] * !![0, -1; 1, 0] * !![1, lam; 0, 1]
    M.trace = 2 * lam ∧ (M ^ 2).trace = 4 * lam ^ 2 - 2 := by
  intro lam M
  have hM : M = !![lam, lam ^ 2 - 1; 1, lam] := aux_TST lam
  rw [hM, aux_tr_sq, Matrix.trace_fin_two_of]
  exact ⟨by ring, rfl⟩

/-- λ_5 = 2cos(π/5) = φ. -/
lemma aux_lam5 : 2 * Real.cos (Real.pi / 5) = Real.goldenRatio := by
  rw [Real.cos_pi_div_five]
  unfold Real.goldenRatio
  ring

/-- 4φ + 2 is irrational. -/
lemma aux_irr : Irrational (4 * Real.goldenRatio + 2) := by
  have h := (Real.goldenRatio_irrational.natCast_mul (m := 4) (by norm_num)).add_natCast 2
  simpa using h

/-- RA-054 — Remark 5.11: tr((TST)²) is 6 at q = 4, 10 at q = 6, and 4φ + 2 ∉ ℤ at q = 5 (5.35).
Locus: §5, Remark 5.11, (5.34)–(5.35), `B1-PUB.md` l. 1730–1739 (displays l. 1733, l. 1735).
PDF prefix `e08954fc`. -/
theorem ra_054_values :
    let M (q : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
      !![1, 2 * Real.cos (Real.pi / q); 0, 1] * !![0, -1; 1, 0] *
        !![1, 2 * Real.cos (Real.pi / q); 0, 1]
    (M 4 ^ 2).trace = 6 ∧ (M 6 ^ 2).trace = 10 ∧
      (M 5 ^ 2).trace = 4 * Real.goldenRatio + 2 ∧
      ¬ ∃ n : ℤ, 4 * Real.goldenRatio + 2 = n := by
  intro M
  have hM : ∀ q : ℕ, M q = !![2 * Real.cos (Real.pi / q), (2 * Real.cos (Real.pi / q)) ^ 2 - 1;
      1, 2 * Real.cos (Real.pi / q)] := fun q => aux_TST _
  rw [hM, hM, hM, aux_tr_sq, aux_tr_sq, aux_tr_sq]
  simp only [Nat.cast_ofNat]
  rw [aux_val4, aux_val6, aux_lam5, Real.goldenRatio_sq]
  refine ⟨by norm_num, by norm_num, by ring, ?_⟩
  rintro ⟨n, hn⟩
  exact aux_irr.ne_int n hn

/-- RA-054 — Remark 5.11: the block at q = 5 is not repairable by any choice of representative (the
trace is a conjugation invariant).
Locus: §5, Remark 5.11, `B1-PUB.md` l. 1730–1739 (l. 1736–1739). PDF prefix `e08954fc`. -/
theorem ra_054_no_integer_representative :
    let lam := 2 * Real.cos (Real.pi / 5)
    let M : Matrix (Fin 2) (Fin 2) ℝ := !![1, lam; 0, 1] * !![0, -1; 1, 0] * !![1, lam; 0, 1]
    ¬ ∃ (P : Matrix (Fin 2) (Fin 2) ℝ) (N : Matrix (Fin 2) (Fin 2) ℤ), P.det = 1 ∧ N.det = 1 ∧
      (P * M ^ 2 * P⁻¹ = N.map (↑) ∨ P * M ^ 2 * P⁻¹ = -N.map (↑)) := by
  intro lam M
  rintro ⟨P, N, hP, hN, h⟩
  have hPu : IsUnit P.det := by rw [hP]; exact isUnit_one
  have htr : (P * M ^ 2 * P⁻¹).trace = (M ^ 2).trace := by
    rw [Matrix.trace_mul_comm, ← Matrix.mul_assoc, Matrix.nonsing_inv_mul _ hPu, Matrix.one_mul]
  have hM2 : (M ^ 2).trace = 4 * Real.goldenRatio + 2 := by
    have hM : M = !![lam, lam ^ 2 - 1; 1, lam] := aux_TST lam
    rw [hM, aux_tr_sq]
    show 4 * (2 * Real.cos (Real.pi / 5)) ^ 2 - 2 = _
    rw [aux_lam5, Real.goldenRatio_sq]
    ring
  have hint : (N.map (Int.cast : ℤ → ℝ)).trace = ((N.trace : ℤ) : ℝ) := by
    rw [Matrix.trace_fin_two, Matrix.trace_fin_two]
    simp
  rcases h with h | h
  · rw [h, hint, hM2] at htr
    exact aux_irr.ne_int N.trace htr.symm
  · rw [h, Matrix.trace_neg, hint, hM2] at htr
    exact aux_irr.ne_int (-N.trace) (by push_cast; linarith)

/-- RA-097 — Proposition 9.3, (9.12): H(5) = φ + φ⁻¹ = √5 and √(3² − 4) = φ² − φ⁻² = √5.
Locus: §9.2, Proposition 9.3, (9.12), `B1-PUB.md` l. 3101–3110 (display l. 3103–3104).
PDF prefix `e08954fc`. -/
theorem ra_097_two_routes :
    (H 5 = Real.goldenRatio + Real.goldenRatio⁻¹ ∧
        Real.goldenRatio + Real.goldenRatio⁻¹ = Real.sqrt 5) ∧
      (Real.sqrt (3 ^ 2 - 4) = Real.goldenRatio ^ 2 - Real.goldenRatio⁻¹ ^ 2 ∧
        Real.goldenRatio ^ 2 - Real.goldenRatio⁻¹ ^ 2 = Real.sqrt 5) := by
  exact ⟨⟨aux_H5.trans aux_phi_sum.symm, aux_phi_sum⟩,
    ⟨aux_sqrt_3sq.trans aux_phi_sq_diff.symm, aux_phi_sq_diff⟩⟩

/-- RA-097 — Proposition 9.3, (9.13): φ² − φ⁻² = (φ − φ⁻¹)(φ + φ⁻¹).
Locus: §9.2, Proposition 9.3, (9.13), `B1-PUB.md` l. 3101–3110 (display l. 3106).
PDF prefix `e08954fc`. -/
theorem ra_097_factor :
    Real.goldenRatio ^ 2 - Real.goldenRatio⁻¹ ^ 2 =
      (Real.goldenRatio - Real.goldenRatio⁻¹) * (Real.goldenRatio + Real.goldenRatio⁻¹) := by
  ring

/-- RA-097 (beyond the print: read over a variable x ≠ 0) — Proposition 9.3, (9.14):
x² − x⁻² = x + x⁻¹ iff x − x⁻¹ = 1 iff x² − x − 1 = 0.
Locus: §9.2, Proposition 9.3, (9.13)–(9.14), `B1-PUB.md` l. 3101–3110 (display l. 3108).
PDF prefix `e08954fc`. -/
theorem ra_097_seam_iff (x : ℝ) (hx : x ≠ 0) :
    (x ^ 2 - x⁻¹ ^ 2 = x + x⁻¹ ↔ x - x⁻¹ = 1) ∧ (x - x⁻¹ = 1 ↔ x ^ 2 - x - 1 = 0) := by
  have kplus : x * (x + x⁻¹) = x ^ 2 + 1 := by rw [mul_add, mul_inv_cancel₀ hx]; ring
  have kminus : x * (x - x⁻¹) = x ^ 2 - 1 := by rw [mul_sub, mul_inv_cancel₀ hx]; ring
  have hsum : x + x⁻¹ ≠ 0 := by
    intro h
    rw [h, mul_zero] at kplus
    nlinarith [sq_nonneg x]
  constructor
  · rw [show x ^ 2 - x⁻¹ ^ 2 = (x - x⁻¹) * (x + x⁻¹) by ring]
    constructor
    · intro h
      exact mul_right_cancel₀ hsum (h.trans (one_mul _).symm)
    · intro h
      rw [h, one_mul]
  · constructor
    · intro h
      rw [h] at kminus
      linarith
    · intro h
      have e : x * (x - x⁻¹) = x * 1 := by rw [kminus]; linarith
      exact mul_left_cancel₀ hx e

/-- RA-097 — Remark 9.4: for a monic quadratic x² − sx + n the roots have sum s and product n.
Locus: §9.2, Remark 9.4, `B1-PUB.md` l. 3112–3117 (l. 3112–3113). PDF prefix `e08954fc`. -/
theorem ra_097_vieta {K : Type*} [Field K] (s n r₁ r₂ : K)
    (h : (Polynomial.X ^ 2 - Polynomial.C s * Polynomial.X + Polynomial.C n : Polynomial K) =
      (Polynomial.X - Polynomial.C r₁) * (Polynomial.X - Polynomial.C r₂)) :
    r₁ + r₂ = s ∧ r₁ * r₂ = n := by
  have e : (Polynomial.X - Polynomial.C r₁) * (Polynomial.X - Polynomial.C r₂) =
      (Polynomial.X ^ 2 - Polynomial.C (r₁ + r₂) * Polynomial.X + Polynomial.C (r₁ * r₂) :
        Polynomial K) := by
    simp only [map_add, map_mul]
    ring
  rw [e] at h
  have h1 := congrArg (fun p => Polynomial.coeff p 1) h
  have h0 := congrArg (fun p => Polynomial.coeff p 0) h
  simp [Polynomial.coeff_X, Polynomial.coeff_C] at h1 h0
  exact ⟨by linear_combination h1, by linear_combination -h0⟩

/-- RA-097 — Remark 9.4: φ − φ⁻¹ = φ + φ′ once φφ′ = −1, and that sum is s = 1.
Locus: §9.2, Remark 9.4, `B1-PUB.md` l. 3112–3117 (l. 3114–3115). PDF prefix `e08954fc`. -/
theorem ra_097_sum_reading :
    (∀ x y : ℝ, x ≠ 0 → x * y = -1 → x - x⁻¹ = x + y) ∧
      Real.goldenRatio * Real.goldenConj = -1 ∧
      Real.goldenRatio - Real.goldenRatio⁻¹ = Real.goldenRatio + Real.goldenConj ∧
      Real.goldenRatio + Real.goldenConj = 1 := by
  refine ⟨fun x y hx hxy => ?_, Real.goldenRatio_mul_goldenConj, ?_,
    Real.goldenRatio_add_goldenConj⟩
  · have e : x * (y + x⁻¹) = 0 := by rw [mul_add, mul_inv_cancel₀ hx, hxy]; ring
    have e2 := (mul_eq_zero.mp e).resolve_left hx
    linear_combination -e2
  · rw [Real.inv_goldenRatio]
    ring

/-- RA-097 — Remark 9.4: a unit of norm −1 with another trace, 1 + √2, would not close the seam.
Locus: §9.2, Remark 9.4, `B1-PUB.md` l. 3112–3117 (l. 3116–3117). PDF prefix `e08954fc`. -/
theorem ra_097_silver_open :
    (1 + Real.sqrt 2) * (1 - Real.sqrt 2) = -1 ∧ (1 + Real.sqrt 2) + (1 - Real.sqrt 2) ≠ 1 ∧
      (1 + Real.sqrt 2) ^ 2 - (1 + Real.sqrt 2)⁻¹ ^ 2 ≠
        (1 + Real.sqrt 2) + (1 + Real.sqrt 2)⁻¹ := by
  have s2 := aux_s2
  have hs : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  have hinv : (1 + Real.sqrt 2)⁻¹ = Real.sqrt 2 - 1 :=
    inv_eq_of_mul_eq_one_right (by linear_combination s2)
  refine ⟨by linear_combination -s2, by ring_nf; norm_num, ?_⟩
  rw [hinv]
  intro h
  nlinarith

end RootAtlas.Surds
