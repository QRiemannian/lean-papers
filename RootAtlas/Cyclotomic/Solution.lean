import Mathlib

/-!
# Unit RootAtlas.Cyclotomic (`RootAtlas/Cyclotomic`) — proofs

The Solution module of the unit: it imports `Mathlib` only (not the Challenge module), restates
the Challenge's namespace, `open` lines and the five definitions `fixedGap`, `halfProd`,
`IsFundDisc`, `IsUnitPair`, `IsFundUnit` unchanged, and proves each of the 41 theorems under the
Challenge's name and statement text. Helper lemmas are `private` and carry the `ra_aux_` prefix.

The proof routes, in brief: the degree [ℚ(λ_q) : ℚ] = ½φ(2q) from the ℚ-linear bijection
ℚ(λ) × ℚ(λ) ≅ ℚ(ζ), (a, b) ↦ a + bζ (ζ a primitive 2q-th root, λ = ζ + ζ⁻¹ real, ζ not real);
the maximal real subfield of ℚ(ζ₂q) as ℚ(λ_q) from the same decomposition; Φ_q(−1) from
∏_{d ∣ n} Φ_d = Xⁿ − 1 (odd q) and the expansion relations Φ_m(X²) = Φ_{2m}(X)·Φ_m(X) or
Φ_{2m}(X) (even q); the unit criterion from Φ_q(Y − 1) = Y·g(Y) + Φ_q(−1) and the conjugates
of (1 + η)⁻¹; H(m) from ∏_{k<m} (1 − ωᵏ) = m; the fundamental units by descent on ε^ℤ.
-/

namespace RootAtlas.Cyclotomic

open Real in
/-- γ(m) = 2 sin(π/m), the fixed-point gap of (2.2) (l. 350–353) and §1.5 (l. 295–297).
Key γH. Defining locus: (2.2), `B1-PUB.md` l. 350–353, and §1.5 l. 295–297. Used by L:RA-009. -/
noncomputable def fixedGap (m : ℕ) : ℝ := 2 * Real.sin (π / m)

open Real in
/-- H(m) = ∏_{k=1}^{⌈m/2⌉-1} 2 sin(kπ/m), the cone-point half-product of (2.3) (l. 355–357).
Key γH. Defining locus: (2.3), `B1-PUB.md` l. 355–357. Used by L:RA-009. -/
noncomputable def halfProd (m : ℕ) : ℝ :=
  ∏ k ∈ Finset.Icc 1 (⌈(m : ℝ) / 2⌉₊ - 1), 2 * Real.sin (k * π / m)

/-- Fundamental discriminant (positive form), restated from `ms13IsFundDisc`
(`lean-papers/ModularSurface/Now/Solution.lean:387`), body byte-identical.
Key Fd. Defining locus: "field discriminant", `B1-PUB.md` l. 286, l. 3040–3041; §3's
"fundamental discriminant", l. 787. Used by L:RA-096, L:RA-018, L:RA-101a. -/
def IsFundDisc (D : ℕ) : Prop :=
  (D ≡ 1 [MOD 4] ∧ Squarefree D) ∨
  (∃ m : ℕ, D = 4 * m ∧ (m ≡ 2 [MOD 4] ∨ m ≡ 3 [MOD 4]) ∧ Squarefree m)

/-- (x + y√D)/2 has norm ±1: x² − D y² = ±4 (the form of (3.9), (3.15)).
Key Fd. Defining locus: (3.9), `B1-PUB.md` l. 789; the unit η = ½(a + b√5), l. 3076–3077.
Used by L:RA-096, L:RA-018, L:RA-101a. -/
def IsUnitPair (D : ℕ) (x y : ℤ) : Prop :=
  x ^ 2 - (D : ℤ) * y ^ 2 = 4 ∨ x ^ 2 - (D : ℤ) * y ^ 2 = -4

/-- ε = (u + v√D)/2 is the fundamental unit: a unit > 1 generating the units up to sign.
Key Fd. Defining locus: "fundamental unit", `B1-PUB.md` l. 286–287, l. 3039, l. 3045–3046;
ε_D > 1 from (2.5), l. 372–375. Used by L:RA-096, L:RA-018, L:RA-101a. -/
def IsFundUnit (D : ℕ) (u v : ℤ) : Prop :=
  IsUnitPair D u v ∧ 1 < ((u : ℝ) + v * Real.sqrt D) / 2 ∧
    ∀ x y : ℤ, IsUnitPair D x y → ∃ k : ℤ,
      ((x : ℝ) + y * Real.sqrt D) / 2 = (((u : ℝ) + v * Real.sqrt D) / 2) ^ k ∨
      ((x : ℝ) + y * Real.sqrt D) / 2 = -(((u : ℝ) + v * Real.sqrt D) / 2) ^ k

section RaAux

open Polynomial IntermediateField Real

private lemma ra_aux_prim_not_real {n : ℕ} (hn : 3 ≤ n) {ζ : ℂ} (hζ : IsPrimitiveRoot ζ n) :
    star ζ ≠ ζ := by
  intro h
  have hn0 : n ≠ 0 := by omega
  have hnorm : ‖ζ‖ = 1 := Complex.norm_eq_one_of_pow_eq_one hζ.pow_eq_one hn0
  have him : ζ.im = 0 := by
    have h2 := congrArg Complex.im h
    rw [Complex.star_def, Complex.conj_im] at h2
    linarith
  have hre : ζ.re ^ 2 = 1 := by
    have h1 := Complex.sq_norm ζ
    rw [hnorm, Complex.normSq_apply, him] at h1
    nlinarith
  have hsq : ζ ^ 2 = 1 := by
    have hz : ζ = (ζ.re : ℂ) := Complex.ext (by simp) (by simp [him])
    rw [hz, ← Complex.ofReal_pow, hre, Complex.ofReal_one]
  have := (hζ.pow_eq_one_iff_dvd 2).mp hsq
  have := Nat.le_of_dvd (by norm_num) this
  omega

private lemma ra_aux_decomp {ζ : ℂ} (hζ0 : ζ ≠ 0) (hint : IsIntegral ℚ ζ)
    (E : IntermediateField ℚ ℂ) (hE : ζ + ζ⁻¹ ∈ E) :
    ∀ y ∈ ℚ⟮ζ⟯, ∃ a ∈ E, ∃ b ∈ E, y = a + b * ζ := by
  intro y hy
  rw [← IntermediateField.mem_toSubalgebra,
    IntermediateField.adjoin_simple_toSubalgebra_of_isAlgebraic hint.isAlgebraic] at hy
  induction hy using Algebra.adjoin_induction with
  | mem x hx =>
    rw [Set.mem_singleton_iff.mp hx]
    exact ⟨0, E.zero_mem, 1, E.one_mem, by ring⟩
  | algebraMap r => exact ⟨algebraMap ℚ ℂ r, E.algebraMap_mem r, 0, E.zero_mem, by ring⟩
  | add x z _ _ hx hz =>
    obtain ⟨a, ha, b, hb, rfl⟩ := hx
    obtain ⟨c, hc, d, hd, rfl⟩ := hz
    exact ⟨a + c, E.add_mem ha hc, b + d, E.add_mem hb hd, by ring⟩
  | mul x z _ _ hx hz =>
    obtain ⟨a, ha, b, hb, rfl⟩ := hx
    obtain ⟨c, hc, d, hd, rfl⟩ := hz
    refine ⟨a * c - b * d, E.sub_mem (E.mul_mem ha hc) (E.mul_mem hb hd),
      a * d + b * c + b * d * (ζ + ζ⁻¹),
      E.add_mem (E.add_mem (E.mul_mem ha hd) (E.mul_mem hb hc)) (E.mul_mem (E.mul_mem hb hd) hE),
      ?_⟩
    linear_combination (-(b * d)) * (inv_mul_cancel₀ hζ0)

private lemma ra_aux_real_of_mem (x : ℝ) : ∀ y ∈ ℚ⟮((x : ℝ) : ℂ)⟯, star y = y := by
  intro y hy
  have hle : ℚ⟮((x : ℝ) : ℂ)⟯ ≤ (Complex.ofRealAm.restrictScalars ℚ).fieldRange := by
    rw [IntermediateField.adjoin_simple_le_iff]
    exact ⟨x, rfl⟩
  obtain ⟨r, rfl⟩ := hle hy
  simp

private lemma ra_aux_cheb {w : ℂ} (hw : w ≠ 0) (E : IntermediateField ℚ ℂ) (hE : w + w⁻¹ ∈ E) :
    ∀ j : ℕ, w ^ j + (w ^ j)⁻¹ ∈ E := by
  have key : ∀ j : ℕ, w ^ j + (w ^ j)⁻¹ ∈ E ∧ w ^ (j + 1) + (w ^ (j + 1))⁻¹ ∈ E := by
    intro j
    induction j with
    | zero =>
      refine ⟨?_, by simpa using hE⟩
      simp only [pow_zero, inv_one]
      exact E.add_mem E.one_mem E.one_mem
    | succ j ih =>
      refine ⟨ih.2, ?_⟩
      have h : w ^ (j + 1 + 1) + (w ^ (j + 1 + 1))⁻¹ =
          (w + w⁻¹) * (w ^ (j + 1) + (w ^ (j + 1))⁻¹) - (w ^ j + (w ^ j)⁻¹) := by
        field_simp
        ring
      rw [h]
      exact E.sub_mem (E.mul_mem hE ih.2) ih.1
  exact fun j => (key j).1

/-- the core count: for ζ a primitive n-th root (n ≥ 3) and x real with x = ζ + ζ⁻¹,
x is integral and 2 [ℚ(x) : ℚ] = φ(n). -/
private lemma ra_aux_finrank {n : ℕ} (hn : 3 ≤ n) {ζ : ℂ} (hζ : IsPrimitiveRoot ζ n)
    (x : ℝ) (hx : (x : ℂ) = ζ + ζ⁻¹) :
    IsIntegral ℚ x ∧ Module.finrank ℚ ℚ⟮x⟯ * 2 = n.totient := by
  have hnpos : 0 < n := by omega
  have hζ0 : ζ ≠ 0 := hζ.ne_zero (by omega)
  have hζZ : IsIntegral ℤ ζ := hζ.isIntegral hnpos
  have hζiZ : IsIntegral ℤ ζ⁻¹ := hζ.inv.isIntegral hnpos
  have hxC : IsIntegral ℤ (x : ℂ) := hx ▸ hζZ.add hζiZ
  have hxZ : IsIntegral ℤ x :=
    (isIntegral_algHom_iff (Complex.ofRealHom.toIntAlgHom) Complex.ofReal_injective).mp hxC
  have hxQ : IsIntegral ℚ x := hxZ.tower_top
  have hζQ : IsIntegral ℚ ζ := hζZ.tower_top
  refine ⟨hxQ, ?_⟩
  have : FiniteDimensional ℚ ℚ⟮x⟯ := IntermediateField.adjoin.finiteDimensional hxQ
  set F := ℚ⟮x⟯ with hF
  let ι : ℝ →ₐ[ℚ] ℂ := Complex.ofRealAm.restrictScalars ℚ
  have hι : ∀ r : ℝ, ι r = (r : ℂ) := fun _ => rfl
  let L : (F × F) →ₗ[ℚ] ℂ :=
    LinearMap.coprod (ι.toLinearMap ∘ₗ F.val.toLinearMap)
      ((LinearMap.mulRight ℚ ζ) ∘ₗ ι.toLinearMap ∘ₗ F.val.toLinearMap)
  have hL : ∀ a b : F, L (a, b) = ((a : ℝ) : ℂ) + ((b : ℝ) : ℂ) * ζ := fun _ _ => rfl
  have hreal := ra_aux_prim_not_real hn hζ
  have himζ : ζ.im ≠ 0 := by
    intro h
    apply hreal
    apply Complex.ext <;> simp [h]
  have hinj : Function.Injective L := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    rintro ⟨a, b⟩ hab
    rw [hL] at hab
    have h2 := congrArg Complex.im hab
    simp only [Complex.add_im, Complex.ofReal_im, Complex.mul_im, Complex.ofReal_re, zero_mul,
      add_zero, zero_add, Complex.zero_im] at h2
    have hb : (b : ℝ) = 0 := by
      rcases mul_eq_zero.mp h2 with h | h
      · exact h
      · exact absurd h himζ
    have hb' : b = 0 := Subtype.ext hb
    subst hb'
    have ha : (a : ℝ) = 0 := by
      have h3 := congrArg Complex.re hab
      simpa using h3
    have ha' : a = 0 := Subtype.ext ha
    subst ha'
    rfl
  -- F maps into ℚ⟮ζ⟯
  have hFle : ∀ a ∈ F, ((a : ℝ) : ℂ) ∈ ℚ⟮ζ⟯ := by
    have : F ≤ IntermediateField.comap ι ℚ⟮ζ⟯ := by
      rw [hF, IntermediateField.adjoin_simple_le_iff]
      change ι x ∈ ℚ⟮ζ⟯
      rw [hι, hx]
      exact add_mem (mem_adjoin_simple_self ℚ ζ) (inv_mem (mem_adjoin_simple_self ℚ ζ))
    exact fun a ha => this ha
  have hrange : LinearMap.range L = Subalgebra.toSubmodule ℚ⟮ζ⟯.toSubalgebra := by
    ext y
    constructor
    · rintro ⟨⟨a, b⟩, rfl⟩
      rw [hL]
      change ((a : ℝ) : ℂ) + ((b : ℝ) : ℂ) * ζ ∈ ℚ⟮ζ⟯
      exact add_mem (hFle a a.2) (mul_mem (hFle b b.2) (mem_adjoin_simple_self ℚ ζ))
    · intro hy
      have hy' : y ∈ ℚ⟮ζ⟯ := hy
      have hE : ζ + ζ⁻¹ ∈ F.map ι := (IntermediateField.mem_map _).mpr
        ⟨x, mem_adjoin_simple_self ℚ x, by rw [hι, hx]⟩
      obtain ⟨a, ha, b, hb, rfl⟩ := ra_aux_decomp hζ0 hζQ _ hE y hy'
      obtain ⟨a', ha', rfl⟩ := (IntermediateField.mem_map _).mp ha
      obtain ⟨b', hb', rfl⟩ := (IntermediateField.mem_map _).mp hb
      exact ⟨(⟨a', ha'⟩, ⟨b', hb'⟩), rfl⟩
  have hK : Module.finrank ℚ ℚ⟮ζ⟯ = n.totient := by
    rw [IntermediateField.adjoin.finrank hζQ, ← cyclotomic_eq_minpoly_rat hζ hnpos,
      natDegree_cyclotomic]
  have h1 : Module.finrank ℚ ℚ⟮ζ⟯ = Module.finrank ℚ (LinearMap.range L) := by
    rw [hrange, Subalgebra.finrank_toSubmodule, IntermediateField.finrank_eq_finrank_subalgebra]
  rw [LinearMap.finrank_range_of_inj hinj, Module.finrank_prod, hK] at h1
  omega

private lemma ra_aux_two_cos (θ : ℝ) :
    ((2 * Real.cos θ : ℝ) : ℂ) = Complex.exp (θ * Complex.I) + (Complex.exp (θ * Complex.I))⁻¹ := by
  push_cast
  rw [Complex.two_cos, ← Complex.exp_neg, neg_mul]

/-- 2cos(2πk/n), k coprime to n ≥ 3: integral, and [ℚ(·) : ℚ]·2 = φ(n). -/
private lemma ra_aux_cos_finrank (n k : ℕ) (hn : 3 ≤ n) (hk : k.Coprime n) :
    IsIntegral ℚ (2 * Real.cos (2 * π * k / n)) ∧
      Module.finrank ℚ ℚ⟮(2 * Real.cos (2 * π * k / n) : ℝ)⟯ * 2 = n.totient := by
  have hn0 : n ≠ 0 := by omega
  have hζ := Complex.isPrimitiveRoot_exp_of_coprime k n hn0 hk
  apply ra_aux_finrank hn hζ
  rw [ra_aux_two_cos]
  have e : ((2 * π * k / n : ℝ) : ℂ) * Complex.I = 2 * ↑π * Complex.I * (↑k / ↑n) := by
    push_cast; ring
  rw [e]

private lemma ra_aux_lam_finrank (q : ℕ) (hq : 3 ≤ q) :
    IsIntegral ℚ (2 * Real.cos (π / q)) ∧
      Module.finrank ℚ ℚ⟮(2 * Real.cos (π / q) : ℝ)⟯ * 2 = (2 * q).totient := by
  have h := ra_aux_cos_finrank (2 * q) 1 (by omega) (Nat.coprime_one_left _)
  have hq0 : (q : ℝ) ≠ 0 := by positivity
  have e : 2 * π * ((1 : ℕ) : ℝ) / ((2 * q : ℕ) : ℝ) = π / q := by
    push_cast
    field_simp
  rw [e] at h
  exact h

private lemma ra_aux_lam_minpoly_deg (q : ℕ) (hq : 3 ≤ q) :
    (minpoly ℚ (2 * Real.cos (π / q))).natDegree * 2 = (2 * q).totient := by
  obtain ⟨hi, hf⟩ := ra_aux_lam_finrank q hq
  rw [← IntermediateField.adjoin.finrank hi]
  exact hf

/-- one primitive n-th root generates the same real field as any other. -/
private lemma ra_aux_same_real_field {n : ℕ} (hn : 0 < n) {ζ ξ : ℂ} (hζ : IsPrimitiveRoot ζ n)
    (hξ : IsPrimitiveRoot ξ n) : ℚ⟮ζ + ζ⁻¹⟯ = ℚ⟮ξ + ξ⁻¹⟯ := by
  have : NeZero n := ⟨by omega⟩
  have hζ0 : ζ ≠ 0 := hζ.ne_zero (by omega)
  have hξ0 : ξ ≠ 0 := hξ.ne_zero (by omega)
  apply le_antisymm
  · rw [IntermediateField.adjoin_simple_le_iff]
    obtain ⟨i, -, hi⟩ := hξ.eq_pow_of_pow_eq_one hζ.pow_eq_one
    rw [← hi]
    exact ra_aux_cheb hξ0 _ (mem_adjoin_simple_self ℚ _) i
  · rw [IntermediateField.adjoin_simple_le_iff]
    obtain ⟨i, -, hi⟩ := hζ.eq_pow_of_pow_eq_one hξ.pow_eq_one
    rw [← hi]
    exact ra_aux_cheb hζ0 _ (mem_adjoin_simple_self ℚ _) i

/-- Φ_n(−1) = 1 for odd n > 1 (strong induction on ∏_{d ∣ n} Φ_d = Xⁿ − 1 at −1). -/
private lemma ra_aux_cyc_odd : ∀ n : ℕ, Odd n → 1 < n → eval (-1) (cyclotomic n ℤ) = 1 := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro hodd h1
  have hpos : 0 < n := by omega
  have hev := congrArg (eval (-1)) (prod_cyclotomic_eq_X_pow_sub_one hpos ℤ)
  rw [eval_prod, eval_sub, eval_pow, eval_X, eval_one, hodd.neg_one_pow,
    ← Nat.insert_self_properDivisors (by omega), Finset.prod_insert Nat.self_notMem_properDivisors]
    at hev
  have hprop : ∏ d ∈ n.properDivisors, eval (-1) (cyclotomic d ℤ) = -2 := by
    rw [← Finset.insert_erase (Nat.one_mem_properDivisors_iff_one_lt.mpr h1),
      Finset.prod_insert (Finset.notMem_erase _ _), Finset.prod_eq_one]
    · simp [cyclotomic_one]
    · intro d hd
      have hd1 : d ≠ 1 := Finset.ne_of_mem_erase hd
      have hdp := Nat.mem_properDivisors.mp (Finset.mem_of_mem_erase hd)
      have hd0 : d ≠ 0 := by rintro rfl; simp at hdp; omega
      exact ih d hdp.2 (Odd.of_dvd_nat hodd hdp.1) (by omega)
  rw [hprop] at hev
  linarith

/-- Φ_{2m}(−1) = Φ_m(1) for m ≥ 2. -/
private lemma ra_aux_cyc_even (m : ℕ) (hm : 2 ≤ m) :
    eval (-1) (cyclotomic (2 * m) ℤ) = eval 1 (cyclotomic m ℤ) := by
  rcases Nat.even_or_odd m with he | ho
  · have h := congrArg (eval (-1))
      (cyclotomic_expand_eq_cyclotomic Nat.prime_two (even_iff_two_dvd.mp he) ℤ)
    rw [expand_eval] at h
    rw [mul_comm, ← h]
    norm_num
  · have hnd : ¬ 2 ∣ m := by
      rw [← even_iff_two_dvd]; exact Nat.not_even_iff_odd.mpr ho
    have h := congrArg (eval (-1)) (cyclotomic_expand_eq_cyclotomic_mul Nat.prime_two hnd ℤ)
    rw [expand_eval, eval_mul, ra_aux_cyc_odd m ho (by omega), mul_one] at h
    rw [mul_comm, ← h]
    norm_num

/-- the value of Φ_q(−1): p at q = 2p^k (k ≥ 1), else 1, for q ≥ 3. -/
private lemma ra_aux_cyc_val_tpp (q p k : ℕ) (hp : p.Prime) (hk : 1 ≤ k) (hq : q = 2 * p ^ k) :
    eval (-1) (cyclotomic q ℤ) = p := by
  have : Fact p.Prime := ⟨hp⟩
  have h2 : 2 ≤ p ^ k := by
    calc 2 ≤ p := hp.two_le
      _ = p ^ 1 := (pow_one p).symm
      _ ≤ p ^ k := Nat.pow_le_pow_right hp.pos hk
  rw [hq, ra_aux_cyc_even _ h2]
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  exact eval_one_cyclotomic_prime_pow j

private lemma ra_aux_cyc_val_other (q : ℕ) (hq : 3 ≤ q)
    (h : ¬ ∃ p k : ℕ, p.Prime ∧ 1 ≤ k ∧ q = 2 * p ^ k) :
    eval (-1) (cyclotomic q ℤ) = 1 := by
  rcases Nat.even_or_odd q with ⟨m, hm⟩ | ho
  · have hm2 : 2 ≤ m := by omega
    rw [show q = 2 * m by omega, ra_aux_cyc_even m hm2]
    apply eval_one_cyclotomic_not_prime_pow
    intro p hp k hpk
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · simp at hpk; omega
    · exact h ⟨p, k, hp, hk, by omega⟩
  · exact ra_aux_cyc_odd q ho (by omega)

private lemma ra_aux_cyc_val_ne_zero (q : ℕ) (hq : 3 ≤ q) : eval (-1) (cyclotomic q ℤ) ≠ 0 := by
  by_cases h : ∃ p k : ℕ, p.Prime ∧ 1 ≤ k ∧ q = 2 * p ^ k
  · obtain ⟨p, k, hp, hk, hqk⟩ := h
    rw [ra_aux_cyc_val_tpp q p k hp hk hqk]
    exact_mod_cast hp.ne_zero
  · rw [ra_aux_cyc_val_other q hq h]; norm_num

/-- (1 + η)⁻¹ is an algebraic integer iff |Φ_q(−1)| = 1, for η a primitive q-th root, q ≥ 3. -/
private lemma ra_aux_inv_one_add (q : ℕ) (hq : 3 ≤ q) {η : ℂ} (hη : IsPrimitiveRoot η q) :
    IsIntegral ℤ (1 + η)⁻¹ ↔ |eval (-1) (cyclotomic q ℤ)| = 1 := by
  have hqpos : 0 < q := by omega
  set c : ℤ := eval (-1) (cyclotomic q ℤ) with hc
  have hc0 : c ≠ 0 := ra_aux_cyc_val_ne_zero q hq
  have hηZ : IsIntegral ℤ η := hη.isIntegral hqpos
  have hηQ : IsIntegral ℚ η := hηZ.tower_top
  have : NeZero (q : ℂ) := ⟨by exact_mod_cast (show q ≠ 0 by omega)⟩
  -- Φ_q(−1) as the product ∏ (1 + μ) over the primitive q-th roots
  have hprod : ((c : ℤ) : ℂ) = ∏ μ ∈ primitiveRoots q ℂ, (1 + μ) := by
    have h1 : ((c : ℤ) : ℂ) = eval (-1) (cyclotomic q ℂ) := by
      have h := eval_intCast_map (Int.castRingHom ℂ) (cyclotomic q ℤ) (-1)
      rw [map_cyclotomic] at h
      simp only [Int.cast_neg, Int.cast_one, eq_intCast] at h
      rw [h, hc]
    rw [h1, cyclotomic_eq_prod_X_sub_primitiveRoots hη, eval_prod]
    simp only [eval_sub, eval_X, eval_C]
    rw [show (fun μ => (-1 : ℂ) - μ) = fun μ => -(1 + μ) by funext μ; ring, Finset.prod_neg,
      hη.card_primitiveRoots, (Nat.totient_even (by omega)).neg_one_pow, one_mul]
  constructor
  · intro hint
    -- every conjugate (1 + μ)⁻¹ is integral
    have hall : ∀ μ ∈ primitiveRoots q ℂ, IsIntegral ℤ (1 + μ)⁻¹ := by
      intro μ hμ
      have hμp : IsPrimitiveRoot μ q := (mem_primitiveRoots hqpos).mp hμ
      have hroot : μ ∈ (minpoly ℚ η).aroots ℂ := by
        rw [← cyclotomic_eq_minpoly_rat hη hqpos, mem_aroots]
        refine ⟨cyclotomic_ne_zero q ℚ, ?_⟩
        rw [aeval_def, eval₂_eq_eval_map, map_cyclotomic]
        exact (isRoot_cyclotomic_iff.mpr hμp)
      set ψ := (algHomAdjoinIntegralEquiv ℚ hηQ).symm ⟨μ, hroot⟩ with hψ
      have hψg : ψ (AdjoinSimple.gen ℚ η) = μ :=
        algHomAdjoinIntegralEquiv_symm_apply_gen ℚ hηQ ⟨μ, hroot⟩
      set t : ℚ⟮η⟯ := (1 + AdjoinSimple.gen ℚ η)⁻¹ with ht
      have htC : (t : ℂ) = (1 + η)⁻¹ := by simp [ht]
      have htZ : IsIntegral ℤ t := by
        have := (isIntegral_algHom_iff ((ℚ⟮η⟯).val.restrictScalars ℤ)
          Subtype.val_injective (x := t)).mp
        apply this
        change IsIntegral ℤ (t : ℂ)
        rw [htC]; exact hint
      have hψt : ψ t = (1 + μ)⁻¹ := by
        rw [ht, map_inv₀, map_add, map_one, hψg]
      rw [← hψt]
      exact htZ.map (ψ.restrictScalars ℤ)
    have hP : IsIntegral ℤ (∏ μ ∈ primitiveRoots q ℂ, (1 + μ)⁻¹) := IsIntegral.prod _ hall
    rw [Finset.prod_inv_distrib, ← hprod] at hP
    have hP' : IsIntegral ℤ (algebraMap ℚ ℂ ((c : ℚ)⁻¹)) := by
      simpa using hP
    have hPQ : IsIntegral ℤ ((c : ℚ)⁻¹) :=
      (isIntegral_algHom_iff ((Algebra.ofId ℚ ℂ).restrictScalars ℤ)
        (algebraMap ℚ ℂ).injective).mp hP'
    obtain ⟨y, hy⟩ := IsIntegrallyClosed.isIntegral_iff.mp hPQ
    have hyc : c * y = 1 := by
      have : (c : ℚ) * (y : ℚ) = 1 := by
        rw [show (y : ℚ) = algebraMap ℤ ℚ y from rfl, hy]
        field_simp
      exact_mod_cast this
    rcases Int.eq_one_or_neg_one_of_mul_eq_one hyc with h | h <;> rw [h] <;> norm_num
  · intro habs
    have hc1 : c * c = 1 := by
      rcases abs_eq (zero_le_one) |>.mp habs with h | h <;> rw [h] <;> norm_num
    set P : ℤ[X] := (cyclotomic q ℤ).comp (X - 1) with hP
    have hP0 : P.coeff 0 = c := by
      rw [coeff_zero_eq_eval_zero, hP, eval_comp]
      simp [hc]
    have hroot : aeval (1 + η) P = 0 := by
      rw [hP, aeval_comp]
      simp only [map_sub, aeval_X, map_one, add_sub_cancel_left]
      rw [aeval_def, eval₂_eq_eval_map, map_cyclotomic]
      exact (isRoot_cyclotomic_iff.mpr hη)
    have hdecomp := congrArg (aeval (1 + η)) (divX_mul_X_add P)
    rw [map_add, map_mul, aeval_X, aeval_C, hroot, hP0] at hdecomp
    -- hdecomp : aeval (1+η) P.divX * (1 + η) + c = 0
    rw [algebraMap_int_eq, eq_intCast] at hdecomp
    have hinv : (1 + η)⁻¹ = algebraMap ℤ ℂ (-c) * aeval (1 + η) P.divX := by
      have hcc : ((c : ℂ)) * (c : ℂ) = 1 := by exact_mod_cast hc1
      rw [algebraMap_int_eq, eq_intCast]
      apply inv_eq_of_mul_eq_one_right
      push_cast
      linear_combination (-(c : ℂ)) * hdecomp + hcc
    rw [hinv]
    refine IsIntegral.mul isIntegral_algebraMap ?_
    have hmem := aeval_mem_adjoin_singleton ℤ (p := P.divX) (1 + η)
    have hle := adjoin_le_integralClosure (R := ℤ) (isIntegral_one.add hηZ)
    exact hle hmem

private lemma ra_aux_lam_eq (q : ℕ) (hq : 1 ≤ q) :
    ((2 * Real.cos (π / q) : ℝ) : ℂ) =
      Complex.exp (2 * π * Complex.I * ((1 : ℕ) / (2 * q : ℕ))) +
        (Complex.exp (2 * π * Complex.I * ((1 : ℕ) / (2 * q : ℕ))))⁻¹ := by
  rw [ra_aux_two_cos]
  have hq0 : (q : ℂ) ≠ 0 := by exact_mod_cast (show q ≠ 0 by omega)
  have e : ((π / q : ℝ) : ℂ) * Complex.I =
      2 * ↑π * Complex.I * (((1 : ℕ) : ℂ) / ((2 * q : ℕ) : ℂ)) := by
    push_cast; field_simp
  rw [e]

/-- λ_q is a unit (λ_q, λ_q⁻¹ algebraic integers) iff |Φ_q(−1)| = 1, for q ≥ 3. -/
private lemma ra_aux_unit_iff (q : ℕ) (hq : 3 ≤ q) :
    (IsIntegral ℤ (2 * Real.cos (π / q)) ∧ IsIntegral ℤ (2 * Real.cos (π / q))⁻¹) ↔
      |Polynomial.eval (-1) (Polynomial.cyclotomic q ℤ)| = 1 := by
  set ζ₀ : ℂ := Complex.exp (2 * π * Complex.I * ((1 : ℕ) / (2 * q : ℕ))) with hζ₀def
  have hζ₀ : IsPrimitiveRoot ζ₀ (2 * q) :=
    Complex.isPrimitiveRoot_exp_of_coprime 1 (2 * q) (by omega) (Nat.coprime_one_left _)
  have hlam := ra_aux_lam_eq q (by omega)
  rw [← hζ₀def] at hlam
  have hη : IsPrimitiveRoot (ζ₀ ^ 2) q := hζ₀.pow (by omega) rfl
  have hζ0 : ζ₀ ≠ 0 := hζ₀.ne_zero (by omega)
  have hiff : ∀ r : ℝ, IsIntegral ℤ r ↔ IsIntegral ℤ (r : ℂ) := fun r =>
    (isIntegral_algHom_iff (Complex.ofRealHom.toIntAlgHom) Complex.ofReal_injective).symm
  rw [hiff, hiff, Complex.ofReal_inv, hlam, ← ra_aux_inv_one_add q hq hη]
  have hζZ : IsIntegral ℤ ζ₀ := hζ₀.isIntegral (by omega)
  have hζiZ : IsIntegral ℤ ζ₀⁻¹ := hζ₀.inv.isIntegral (by omega)
  have hrel : (ζ₀ + ζ₀⁻¹)⁻¹ = ζ₀ * (1 + ζ₀ ^ 2)⁻¹ := by
    rw [show ζ₀ + ζ₀⁻¹ = ζ₀⁻¹ * (1 + ζ₀ ^ 2) by field_simp; ring, mul_inv, inv_inv]
  have hrel2 : (1 + ζ₀ ^ 2)⁻¹ = ζ₀⁻¹ * (ζ₀ + ζ₀⁻¹)⁻¹ := by
    rw [hrel, ← mul_assoc, inv_mul_cancel₀ hζ0, one_mul]
  constructor
  · rintro ⟨-, h⟩
    rw [hrel2]
    exact hζiZ.mul h
  · intro h
    exact ⟨hζZ.add hζiZ, hrel ▸ hζZ.mul h⟩

private lemma ra_aux_not_tpp (q a b : ℕ) (ha : a.Prime) (hb : b.Prime) (hab : a ≠ b)
    (hqa : 2 * a ∣ q) (hqb : 2 * b ∣ q) : ¬ ∃ p k : ℕ, p.Prime ∧ 1 ≤ k ∧ q = 2 * p ^ k := by
  rintro ⟨p, k, hp, hk, rfl⟩
  have h1 : a ∣ p ^ k := Nat.dvd_of_mul_dvd_mul_left (by norm_num) hqa
  have h2 : b ∣ p ^ k := Nat.dvd_of_mul_dvd_mul_left (by norm_num) hqb
  have e1 := (Nat.prime_dvd_prime_iff_eq ha hp).mp (ha.dvd_of_dvd_pow h1)
  have e2 := (Nat.prime_dvd_prime_iff_eq hb hp).mp (hb.dvd_of_dvd_pow h2)
  exact hab (e1.trans e2.symm)

/-- the table of q = 2p^k on 3 ≤ q ≤ 30. -/
private lemma ra_aux_tpp_table (q : ℕ) (h3 : 3 ≤ q) (h30 : q ≤ 30) :
    (∃ p k : ℕ, p.Prime ∧ 1 ≤ k ∧ q = 2 * p ^ k) ↔
      q ∈ ({4, 6, 8, 10, 14, 16, 18, 22, 26} : Finset ℕ) := by
  interval_cases q <;>
  first
  | exact iff_of_true ⟨2, 1, Nat.prime_two, le_refl _, rfl⟩ (by decide)
  | exact iff_of_true ⟨2, 2, Nat.prime_two, by norm_num, rfl⟩ (by decide)
  | exact iff_of_true ⟨2, 3, Nat.prime_two, by norm_num, rfl⟩ (by decide)
  | exact iff_of_true ⟨3, 1, Nat.prime_three, le_refl _, rfl⟩ (by decide)
  | exact iff_of_true ⟨3, 2, Nat.prime_three, by norm_num, rfl⟩ (by decide)
  | exact iff_of_true ⟨5, 1, Nat.prime_five, le_refl _, rfl⟩ (by decide)
  | exact iff_of_true ⟨7, 1, by norm_num, le_refl _, rfl⟩ (by decide)
  | exact iff_of_true ⟨11, 1, by norm_num, le_refl _, rfl⟩ (by decide)
  | exact iff_of_true ⟨13, 1, by norm_num, le_refl _, rfl⟩ (by decide)
  | exact iff_of_false (by rintro ⟨p, k, -, -, h⟩; omega) (by decide)
  | (refine iff_of_false (ra_aux_not_tpp _ 2 3 Nat.prime_two Nat.prime_three ?_ ?_ ?_) ?_ <;>
      decide)
  | (refine iff_of_false (ra_aux_not_tpp _ 2 5 Nat.prime_two Nat.prime_five ?_ ?_ ?_) ?_ <;>
      decide)
  | (refine iff_of_false (ra_aux_not_tpp _ 2 7 Nat.prime_two (by norm_num) ?_ ?_ ?_) ?_ <;>
      decide)
  | (refine iff_of_false (ra_aux_not_tpp _ 3 5 Nat.prime_three Nat.prime_five ?_ ?_ ?_) ?_ <;>
      decide)

private lemma ra_aux_phi_iff (q : ℕ) (hq : 3 ≤ q) :
    |Polynomial.eval (-1) (Polynomial.cyclotomic q ℤ)| = 1 ↔
      ¬ ∃ p k : ℕ, p.Prime ∧ 1 ≤ k ∧ q = 2 * p ^ k := by
  constructor
  · rintro h ⟨p, k, hp, hk, hqk⟩
    rw [ra_aux_cyc_val_tpp q p k hp hk hqk] at h
    have h2 := hp.two_le
    rw [abs_of_nonneg (by positivity)] at h
    omega
  · intro h
    rw [ra_aux_cyc_val_other q hq h]
    norm_num

private lemma ra_aux_unit_iff' (q : ℕ) (hq : 3 ≤ q) (h30 : q ≤ 30) :
    (IsIntegral ℤ (2 * Real.cos (π / q)) ∧ IsIntegral ℤ (2 * Real.cos (π / q))⁻¹) ↔
      q ∉ ({4, 6, 8, 10, 14, 16, 18, 22, 26} : Finset ℕ) := by
  rw [ra_aux_unit_iff q hq, ra_aux_phi_iff q hq, ra_aux_tpp_table q hq h30]

private lemma ra_aux_totient_small : ∀ n : ℕ, n.totient ≤ 4 → n ≤ 12 := by
  have key : ∀ n ≤ 60, n.totient ≤ 4 → n ≤ 12 := by decide
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro h
  rcases Nat.lt_or_ge n 2 with hn | hn
  · omega
  have hpp : n.minFac.Prime := Nat.minFac_prime (by omega)
  obtain ⟨m, hm⟩ := Nat.minFac_dvd n
  have hm0 : m ≠ 0 := by rintro rfl; omega
  have hmn : m < n := by
    have := hpp.two_le
    rw [hm]; nlinarith [Nat.pos_of_ne_zero hm0]
  have hnpos : 0 < n.totient := Nat.totient_pos.mpr (by omega)
  have htm : m.totient ≤ 4 :=
    le_trans (Nat.le_of_dvd hnpos (Nat.totient_dvd_of_dvd (Dvd.intro_left _ hm.symm))) h
  have hm12 := ih m hmn htm
  have htp : n.minFac.totient ≤ 4 :=
    le_trans (Nat.le_of_dvd hnpos (Nat.totient_dvd_of_dvd ⟨m, hm⟩)) h
  rw [Nat.totient_prime hpp] at htp
  have hp5 : n.minFac ≤ 5 := by omega
  have hn60 : n ≤ 60 := by
    calc n = n.minFac * m := hm
      _ ≤ 5 * 12 := Nat.mul_le_mul hp5 hm12
  exact key n hn60 h

private lemma ra_aux_lam_finrank_val (q d : ℕ) (hq : 3 ≤ q) (hd : (2 * q).totient = 2 * d) :
    Module.finrank ℚ ℚ⟮(2 * Real.cos (π / q) : ℝ)⟯ = d := by
  have := (ra_aux_lam_finrank q hq).2
  omega

private lemma ra_aux_lam_deg_val (q d : ℕ) (hq : 3 ≤ q) (hd : (2 * q).totient = 2 * d) :
    (minpoly ℚ (2 * Real.cos (π / q))).natDegree = d := by
  have := ra_aux_lam_minpoly_deg q hq
  omega

private lemma ra_aux_quadratic_iff (q : ℕ) (hq : 3 ≤ q) :
    Module.finrank ℚ ℚ⟮(2 * Real.cos (π / q) : ℝ)⟯ = 2 ↔ q ∈ ({4, 5, 6} : Finset ℕ) := by
  have h := (ra_aux_lam_finrank q hq).2
  constructor
  · intro h2
    rw [h2] at h
    have h12 := ra_aux_totient_small (2 * q) (by omega)
    have h6 : q ≤ 6 := by omega
    interval_cases q <;> first | decide | (revert h; decide)
  · intro hm
    have h4 : (2 * q).totient = 4 := by
      simp only [Finset.mem_insert, Finset.mem_singleton] at hm
      rcases hm with rfl | rfl | rfl <;> decide
    omega

private lemma ra_aux_degree_q (q : ℕ) (hq : 3 ≤ q) :
    (Module.finrank ℚ ℚ⟮(2 * Real.cos (π / q) : ℝ)⟯ : ℚ) = (Nat.totient (2 * q) : ℚ) / 2 := by
  have h := (ra_aux_lam_finrank q hq).2
  have h' : (Module.finrank ℚ ℚ⟮(2 * Real.cos (π / q) : ℝ)⟯ : ℚ) * 2 =
      (Nat.totient (2 * q) : ℚ) := by
    exact_mod_cast h
  linarith

private lemma ra_aux_lam4 : 2 * Real.cos (π / 4) = Real.sqrt 2 := by
  rw [Real.cos_pi_div_four]; ring

private lemma ra_aux_lam5 : 2 * Real.cos (π / 5) = Real.goldenRatio := by
  rw [Real.cos_pi_div_five, Real.goldenRatio]; ring

private lemma ra_aux_lam6 : 2 * Real.cos (π / 6) = Real.sqrt 3 := by
  rw [Real.cos_pi_div_six]; ring

private lemma ra_aux_sqrt8 : Real.sqrt 8 = 2 * Real.sqrt 2 := by
  rw [show (8 : ℝ) = 2 ^ 2 * 2 by norm_num, Real.sqrt_mul (by norm_num),
    Real.sqrt_sq (by norm_num)]

private lemma ra_aux_sqrt12 : Real.sqrt 12 = 2 * Real.sqrt 3 := by
  rw [show (12 : ℝ) = 2 ^ 2 * 3 by norm_num, Real.sqrt_mul (by norm_num),
    Real.sqrt_sq (by norm_num)]

private lemma ra_aux_adjoin_two_mul (x : ℝ) : ℚ⟮(2 * x : ℝ)⟯ = ℚ⟮x⟯ := by
  apply le_antisymm
  · rw [adjoin_simple_le_iff]
    exact mul_mem (by simp) (mem_adjoin_simple_self ℚ x)
  · rw [adjoin_simple_le_iff]
    have h : (2 * x) / 2 ∈ ℚ⟮(2 * x : ℝ)⟯ := div_mem (mem_adjoin_simple_self ℚ _) (by simp)
    rwa [mul_div_cancel_left₀ x (by norm_num : (2 : ℝ) ≠ 0)] at h

private lemma ra_aux_tf5 : ℚ⟮Real.goldenRatio⟯ = ℚ⟮Real.sqrt 5⟯ := by
  apply le_antisymm
  · rw [adjoin_simple_le_iff, Real.goldenRatio]
    exact div_mem (add_mem (one_mem _) (mem_adjoin_simple_self ℚ _)) (by simp)
  · rw [adjoin_simple_le_iff]
    have hmem : 2 * Real.goldenRatio - 1 ∈ ℚ⟮Real.goldenRatio⟯ :=
      sub_mem (mul_mem (by simp) (mem_adjoin_simple_self ℚ _)) (by simp)
    rwa [show 2 * Real.goldenRatio - 1 = Real.sqrt 5 by rw [Real.goldenRatio]; ring] at hmem

private lemma ra_aux_fd8 : IsFundDisc 8 :=
  Or.inr ⟨2, rfl, Or.inl rfl, Nat.prime_two.prime.squarefree⟩

private lemma ra_aux_fd5 : IsFundDisc 5 :=
  Or.inl ⟨rfl, Nat.prime_five.prime.squarefree⟩

private lemma ra_aux_fd12 : IsFundDisc 12 :=
  Or.inr ⟨3, rfl, Or.inr rfl, Nat.prime_three.prime.squarefree⟩

private lemma ra_aux_minpoly_of (x : ℝ) (p : ℚ[X]) (hp : p.Monic) (hroot : aeval x p = 0)
    (hdeg : p.natDegree ≤ (minpoly ℚ x).natDegree) : minpoly ℚ x = p := by
  have hint : IsIntegral ℚ x := ⟨p, hp, by rwa [← aeval_def]⟩
  exact (eq_of_monic_of_dvd_of_natDegree_le (minpoly.monic hint) hp
    (minpoly.dvd ℚ x hroot) hdeg).symm

private lemma ra_aux_norm_gen (x : ℝ) (hx : IsIntegral ℚ x) :
    Algebra.norm ℚ (AdjoinSimple.gen ℚ x) =
      (-1) ^ (minpoly ℚ x).natDegree * (minpoly ℚ x).coeff 0 := by
  have h := Algebra.PowerBasis.norm_gen_eq_coeff_zero_minpoly
    (IntermediateField.adjoin.powerBasis hx)
  rw [IntermediateField.adjoin.powerBasis_gen, IntermediateField.adjoin.powerBasis_dim,
    IntermediateField.minpoly_gen] at h
  exact h

private lemma ra_aux_deg4 : (minpoly ℚ (2 * Real.cos (π / 4))).natDegree = 2 := by
  have h := ra_aux_lam_deg_val 4 2 (by norm_num) (by decide)
  simpa only [Nat.cast_ofNat] using h

private lemma ra_aux_deg5 : (minpoly ℚ (2 * Real.cos (π / 5))).natDegree = 2 := by
  have h := ra_aux_lam_deg_val 5 2 (by norm_num) (by decide)
  simpa only [Nat.cast_ofNat] using h

private lemma ra_aux_deg6 : (minpoly ℚ (2 * Real.cos (π / 6))).natDegree = 2 := by
  have h := ra_aux_lam_deg_val 6 2 (by norm_num) (by decide)
  simpa only [Nat.cast_ofNat] using h

private lemma ra_aux_mp4 : minpoly ℚ (2 * Real.cos (π / 4)) = X ^ 2 - 2 := by
  apply ra_aux_minpoly_of _ _ (by monicity!)
  · rw [ra_aux_lam4]
    simp only [map_sub, map_pow, aeval_X, map_ofNat]
    rw [Real.sq_sqrt (by norm_num)]; ring
  · rw [ra_aux_deg4]; compute_degree!

private lemma ra_aux_mp5 : minpoly ℚ (2 * Real.cos (π / 5)) = X ^ 2 - X - 1 := by
  apply ra_aux_minpoly_of _ _ (by monicity!)
  · rw [ra_aux_lam5]
    simp only [map_sub, map_pow, aeval_X, map_one]
    rw [Real.goldenRatio_sq]; ring
  · rw [ra_aux_deg5]; compute_degree!

private lemma ra_aux_mp6 : minpoly ℚ (2 * Real.cos (π / 6)) = X ^ 2 - 3 := by
  apply ra_aux_minpoly_of _ _ (by monicity!)
  · rw [ra_aux_lam6]
    simp only [map_sub, map_pow, aeval_X, map_ofNat]
    rw [Real.sq_sqrt (by norm_num)]; ring
  · rw [ra_aux_deg6]; compute_degree!

private lemma ra_aux_int_lam (q : ℕ) (hq : 3 ≤ q) : IsIntegral ℚ (2 * Real.cos (π / q)) :=
  (ra_aux_lam_finrank q hq).1

private lemma ra_aux_norm4 : Algebra.norm ℚ (AdjoinSimple.gen ℚ (2 * Real.cos (π / 4))) = -2 := by
  have hi := ra_aux_int_lam 4 (by norm_num)
  simp only [Nat.cast_ofNat] at hi
  rw [ra_aux_norm_gen _ hi, ra_aux_deg4, ra_aux_mp4]
  simp

private lemma ra_aux_norm5 : Algebra.norm ℚ (AdjoinSimple.gen ℚ (2 * Real.cos (π / 5))) = -1 := by
  have hi := ra_aux_int_lam 5 (by norm_num)
  simp only [Nat.cast_ofNat] at hi
  rw [ra_aux_norm_gen _ hi, ra_aux_deg5, ra_aux_mp5]
  simp

private lemma ra_aux_norm6 : Algebra.norm ℚ (AdjoinSimple.gen ℚ (2 * Real.cos (π / 6))) = -3 := by
  have hi := ra_aux_int_lam 6 (by norm_num)
  simp only [Nat.cast_ofNat] at hi
  rw [ra_aux_norm_gen _ hi, ra_aux_deg6, ra_aux_mp6]
  simp
private lemma ra_aux_sin_sym (m i j : ℕ) (hm : m ≠ 0) (hij : i + j = m) :
    2 * Real.sin ((i : ℝ) * π / m) = 2 * Real.sin ((j : ℝ) * π / m) := by
  have hmR : (m : ℝ) ≠ 0 := by exact_mod_cast hm
  have h : (i : ℝ) = m - j := by
    rw [← hij]; push_cast; ring
  have : (i : ℝ) * π / m = π - (j : ℝ) * π / m := by
    rw [h]; field_simp
  rw [this, Real.sin_pi_sub]

private lemma ra_aux_sin_prod (n : ℕ) :
    ∏ k ∈ Finset.range n, 2 * Real.sin (((k + 1 : ℕ) : ℝ) * π / ((n + 1 : ℕ) : ℝ)) =
      ((n + 1 : ℕ) : ℝ) := by
  have hω := Complex.isPrimitiveRoot_exp (n + 1) (by omega)
  have h := hω.prod_one_sub_pow_eq_order
  have h2 := congrArg (fun z : ℂ => ‖z‖) h
  simp only [norm_prod] at h2
  have hn : ‖((n : ℂ) + 1)‖ = ((n + 1 : ℕ) : ℝ) := by
    rw [show ((n : ℂ) + 1) = (((n + 1 : ℕ) : ℝ) : ℂ) by push_cast; ring, Complex.norm_real,
      Real.norm_eq_abs, abs_of_nonneg (by positivity)]
  rw [hn] at h2
  refine Eq.trans ?_ h2
  apply Finset.prod_congr rfl
  intro k hk
  rw [Finset.mem_range] at hk
  rw [norm_sub_rev, ← Complex.exp_nat_mul]
  have e : ((k + 1 : ℕ) : ℂ) * (2 * ↑π * Complex.I / ((n + 1 : ℕ) : ℂ)) =
      Complex.I * ((2 * π * ((k + 1 : ℕ) : ℝ) / ((n + 1 : ℕ) : ℝ) : ℝ) : ℂ) := by
    push_cast; ring
  rw [e, Complex.norm_exp_I_mul_ofReal_sub_one, Real.norm_eq_abs]
  have harg : 2 * π * ((k + 1 : ℕ) : ℝ) / ((n + 1 : ℕ) : ℝ) / 2 =
      ((k + 1 : ℕ) : ℝ) * π / ((n + 1 : ℕ) : ℝ) := by ring
  rw [harg, abs_of_pos]
  apply mul_pos two_pos
  apply Real.sin_pos_of_pos_of_lt_pi
  · positivity
  · have hk' : ((k + 1 : ℕ) : ℝ) < ((n + 1 : ℕ) : ℝ) := by exact_mod_cast (by omega : k + 1 < n + 1)
    rw [div_lt_iff₀ (by positivity)]
    nlinarith [Real.pi_pos]

private lemma ra_aux_ceil (m : ℕ) : ⌈(m : ℝ) / 2⌉₊ - 1 = (m - 1) / 2 := by
  rcases Nat.even_or_odd' m with ⟨j, rfl | rfl⟩
  · rw [show ((2 * j : ℕ) : ℝ) / 2 = (j : ℝ) by push_cast; ring, Nat.ceil_natCast]
    omega
  · have : ⌈((2 * j + 1 : ℕ) : ℝ) / 2⌉₊ = j + 1 := by
      rw [Nat.ceil_eq_iff (by omega)]
      push_cast
      constructor <;> linarith
    rw [this]
    omega

private lemma ra_aux_halfProd_range (m : ℕ) :
    halfProd m = ∏ k ∈ Finset.range ((m - 1) / 2), 2 * Real.sin (((k + 1 : ℕ) : ℝ) * π / m) := by
  unfold halfProd
  rw [ra_aux_ceil]
  have himg : Finset.Icc 1 ((m - 1) / 2) = (Finset.range ((m - 1) / 2)).image (· + 1) := by
    ext x
    simp only [Finset.mem_Icc, Finset.mem_image, Finset.mem_range]
    constructor
    · rintro ⟨h1, h2⟩
      exact ⟨x - 1, by omega, by omega⟩
    · rintro ⟨a, ha, rfl⟩
      omega
  rw [himg, Finset.prod_image (fun a _ b _ h => by simpa using h)]

private lemma ra_aux_H_pos (m : ℕ) : 0 < halfProd m := by
  rw [ra_aux_halfProd_range]
  apply Finset.prod_pos
  intro k hk
  rw [Finset.mem_range] at hk
  apply mul_pos two_pos
  have hm : 0 < m := by omega
  apply Real.sin_pos_of_pos_of_lt_pi (by positivity)
  have hk' : ((k + 1 : ℕ) : ℝ) < (m : ℝ) := by exact_mod_cast (by omega : k + 1 < m)
  rw [div_lt_iff₀ (by positivity)]
  nlinarith [Real.pi_pos]

private lemma ra_aux_H_odd (h : ℕ) : halfProd (2 * h + 1) ^ 2 = ((2 * h + 1 : ℕ) : ℝ) := by
  have hP := ra_aux_sin_prod (h + h)
  rw [Finset.prod_range_add] at hP
  rw [ra_aux_halfProd_range, show (2 * h + 1 - 1) / 2 = h by omega]
  rw [show h + h + 1 = 2 * h + 1 by ring] at hP
  have hrefl : ∏ k ∈ Finset.range h,
      2 * Real.sin (((h + k + 1 : ℕ) : ℝ) * π / ((2 * h + 1 : ℕ) : ℝ)) =
      ∏ k ∈ Finset.range h, 2 * Real.sin (((k + 1 : ℕ) : ℝ) * π / ((2 * h + 1 : ℕ) : ℝ)) := by
    rw [← Finset.prod_range_reflect
      (fun k => 2 * Real.sin (((k + 1 : ℕ) : ℝ) * π / ((2 * h + 1 : ℕ) : ℝ))) h]
    apply Finset.prod_congr rfl
    intro k hk
    rw [Finset.mem_range] at hk
    exact ra_aux_sin_sym _ _ _ (by omega) (by omega)
  rw [hrefl] at hP
  rw [sq]
  exact hP

private lemma ra_aux_H_even (h : ℕ) : 2 * halfProd (2 * h + 2) ^ 2 = ((2 * h + 2 : ℕ) : ℝ) := by
  have hP := ra_aux_sin_prod (h + (h + 1))
  rw [Finset.prod_range_add, Finset.prod_range_succ'] at hP
  rw [ra_aux_halfProd_range, show (2 * h + 2 - 1) / 2 = h by omega]
  rw [show h + (h + 1) + 1 = 2 * h + 2 by ring] at hP
  have hrefl : ∏ k ∈ Finset.range h,
      2 * Real.sin (((h + (k + 1) + 1 : ℕ) : ℝ) * π / ((2 * h + 2 : ℕ) : ℝ)) =
      ∏ k ∈ Finset.range h, 2 * Real.sin (((k + 1 : ℕ) : ℝ) * π / ((2 * h + 2 : ℕ) : ℝ)) := by
    rw [← Finset.prod_range_reflect
      (fun k => 2 * Real.sin (((k + 1 : ℕ) : ℝ) * π / ((2 * h + 2 : ℕ) : ℝ))) h]
    apply Finset.prod_congr rfl
    intro k hk
    rw [Finset.mem_range] at hk
    exact ra_aux_sin_sym _ _ _ (by omega) (by omega)
  have hmid : 2 * Real.sin (((h + 0 + 1 : ℕ) : ℝ) * π / ((2 * h + 2 : ℕ) : ℝ)) = 2 := by
    have : ((h + 0 + 1 : ℕ) : ℝ) * π / ((2 * h + 2 : ℕ) : ℝ) = π / 2 := by
      push_cast; field_simp; ring
    rw [this, Real.sin_pi_div_two, mul_one]
  rw [hrefl, hmid] at hP
  rw [show ∀ P : ℝ, 2 * P ^ 2 = P * (P * 2) from fun P => by ring]
  exact hP

private lemma ra_aux_H_sq_ge (m : ℕ) (hm : 1 ≤ m) : (m : ℝ) ≤ 2 * halfProd m ^ 2 := by
  rcases Nat.even_or_odd' m with ⟨j, rfl | rfl⟩
  · obtain ⟨h, rfl⟩ : ∃ h, j = h + 1 := ⟨j - 1, by omega⟩
    rw [show 2 * (h + 1) = 2 * h + 2 by ring, ra_aux_H_even]
  · rw [ra_aux_H_odd]
    have : (0 : ℝ) ≤ ((2 * j + 1 : ℕ) : ℝ) := by positivity
    linarith

private lemma ra_aux_H_sq_rat (m : ℕ) (hm : 1 ≤ m) : ∃ r : ℚ, halfProd m ^ 2 = r := by
  rcases Nat.even_or_odd' m with ⟨j, rfl | rfl⟩
  · obtain ⟨h, rfl⟩ : ∃ h, j = h + 1 := ⟨j - 1, by omega⟩
    refine ⟨((2 * h + 2 : ℕ) : ℚ) / 2, ?_⟩
    have := ra_aux_H_even h
    rw [show 2 * (h + 1) = 2 * h + 2 by ring]
    push_cast at this ⊢
    linarith
  · exact ⟨((2 * j + 1 : ℕ) : ℚ), by rw [ra_aux_H_odd]; push_cast; ring⟩

private lemma ra_aux_H_deg (m : ℕ) (hm : 1 ≤ m) :
    IsIntegral ℚ (halfProd m) ∧ (minpoly ℚ (halfProd m)).natDegree ≤ 2 := by
  obtain ⟨r, hr⟩ := ra_aux_H_sq_rat m hm
  have hroot : aeval (halfProd m) (X ^ 2 - C r) = 0 := by
    simp only [map_sub, map_pow, aeval_X, aeval_C, eq_ratCast, hr, sub_self]
  have hmon : (X ^ 2 - C r).Monic := monic_X_pow_sub_C r two_ne_zero
  have hint : IsIntegral ℚ (halfProd m) := ⟨X ^ 2 - C r, hmon, by rwa [← aeval_def]⟩
  refine ⟨hint, ?_⟩
  calc (minpoly ℚ (halfProd m)).natDegree ≤ (X ^ 2 - C r).natDegree :=
        natDegree_le_of_dvd (minpoly.dvd ℚ _ hroot) hmon.ne_zero
    _ = 2 := natDegree_X_pow_sub_C

private lemma ra_aux_gap_deg (m n k d : ℕ) (hn : 3 ≤ n) (hk : k.Coprime n)
    (he : π / 2 - π / m = 2 * π * k / n) (hd : n.totient = 2 * d) :
    (minpoly ℚ (fixedGap m)).natDegree = d := by
  have hfg : fixedGap m = 2 * Real.cos (2 * π * k / n) := by
    unfold fixedGap
    rw [← he, Real.cos_pi_div_two_sub]
  obtain ⟨hi, hf⟩ := ra_aux_cos_finrank n k hn hk
  rw [hfg, ← IntermediateField.adjoin.finrank hi]
  omega

private lemma ra_aux_rat_deg (x : ℝ) (r : ℚ) (hx : x = r) : (minpoly ℚ x).natDegree = 1 := by
  rw [minpoly.natDegree_eq_one_iff]
  exact ⟨r, by rw [hx, eq_ratCast]⟩

private lemma ra_aux_gap2 : fixedGap 2 = 2 := by
  unfold fixedGap
  rw [show π / ((2 : ℕ) : ℝ) = π / 2 by norm_num, Real.sin_pi_div_two, mul_one]

private lemma ra_aux_gap3 : fixedGap 3 = Real.sqrt 3 := by
  unfold fixedGap
  rw [show π / ((3 : ℕ) : ℝ) = π / 3 by norm_num, Real.sin_pi_div_three]
  ring

private lemma ra_aux_gap4 : fixedGap 4 = Real.sqrt 2 := by
  unfold fixedGap
  rw [show π / ((4 : ℕ) : ℝ) = π / 4 by norm_num, Real.sin_pi_div_four]
  ring

private lemma ra_aux_gap6 : fixedGap 6 = 1 := by
  unfold fixedGap
  rw [show π / ((6 : ℕ) : ℝ) = π / 6 by norm_num, Real.sin_pi_div_six]
  ring

private lemma ra_aux_H_val (m : ℕ) (c : ℝ) (h : halfProd m ^ 2 = c) :
    halfProd m = Real.sqrt c := by
  rw [← h, Real.sqrt_sq (ra_aux_H_pos m).le]

private lemma ra_aux_H3 : halfProd 3 = Real.sqrt 3 :=
  ra_aux_H_val 3 3 (by have := ra_aux_H_odd 1; norm_num at this; exact this)

private lemma ra_aux_H4 : halfProd 4 = Real.sqrt 2 := by
  apply ra_aux_H_val 4 2
  have := ra_aux_H_even 1
  norm_num at this
  linarith

private lemma ra_aux_H5 : halfProd 5 = Real.sqrt 5 :=
  ra_aux_H_val 5 5 (by have := ra_aux_H_odd 2; norm_num at this; exact this)

private lemma ra_aux_H2 : halfProd 2 = 1 := by
  rw [ra_aux_halfProd_range]
  simp
private lemma ra_aux_sl_trace (t : ℤ) :
    ∃ A : Matrix.SpecialLinearGroup (Fin 2) ℤ, Matrix.trace (A : Matrix (Fin 2) (Fin 2) ℤ) = t :=
  ⟨⟨!![t, -1; 1, 0], by simp [Matrix.det_fin_two_of]⟩, by simp [Matrix.trace_fin_two_of]⟩

private lemma ra_aux_trace_nat (D : ℕ) (hD : 1 ≤ D) (t : ℤ) (h3 : 3 ≤ t) (h40 : t ≤ 40)
    (hf : ∃ f : ℤ, t ^ 2 - 4 = f ^ 2 * D) :
    ∃ n a : ℕ, (n : ℤ) = t ∧ n ≤ 40 ∧ a ≤ 40 ∧ 3 ≤ n ∧ n ^ 2 = a ^ 2 * D + 4 := by
  obtain ⟨f, hf⟩ := hf
  have h1 : (f.natAbs : ℤ) ^ 2 = f ^ 2 := Int.natAbs_sq f
  have h2 : ((t.toNat : ℕ) : ℤ) = t := Int.toNat_of_nonneg (by omega)
  have hD' : (1 : ℤ) ≤ D := by exact_mod_cast hD
  refine ⟨t.toNat, f.natAbs, h2, by omega, ?_, by omega, ?_⟩
  · by_contra hc
    push Not at hc
    have h41 : (41 : ℤ) ≤ f.natAbs := by exact_mod_cast hc
    have : (41 : ℤ) ^ 2 ≤ (f.natAbs : ℤ) ^ 2 := by nlinarith
    nlinarith
  · have : ((t.toNat ^ 2 : ℕ) : ℤ) = ((f.natAbs ^ 2 * D + 4 : ℕ) : ℤ) := by
      push_cast
      rw [sq_abs, h2]
      linarith
    exact_mod_cast this

/-- descent: a set of reals closed under ±, ·ε, ·ε⁻¹, with no element in [1, ε) but 1, is ±ε^ℤ. -/
private lemma ra_aux_descent {ε : ℝ} (hε : 1 < ε) (S : Set ℝ)
    (h0 : ∀ r ∈ S, r ≠ 0) (hneg : ∀ r ∈ S, -r ∈ S)
    (hmul : ∀ r ∈ S, r * ε ∈ S) (hdiv : ∀ r ∈ S, r * ε⁻¹ ∈ S)
    (hkey : ∀ r ∈ S, 1 ≤ r → r < ε → r = 1) :
    ∀ r ∈ S, ∃ k : ℤ, r = ε ^ k ∨ r = -ε ^ k := by
  have hε0 : ε ≠ 0 := by positivity
  have hz : ∀ k : ℤ, ∀ r ∈ S, r * ε ^ k ∈ S := by
    intro k
    induction k using Int.induction_on with
    | zero => intro r hr; simpa using hr
    | succ k ih =>
      intro r hr
      rw [zpow_add_one₀ hε0, ← mul_assoc]
      exact hmul _ (ih r hr)
    | pred k ih =>
      intro r hr
      rw [zpow_sub_one₀ hε0, ← mul_assoc]
      exact hdiv _ (ih r hr)
  intro r hr
  have habs : |r| ∈ S := by
    rcases abs_choice r with h | h <;> rw [h]
    · exact hr
    · exact hneg r hr
  have hpos : 0 < |r| := abs_pos.mpr (h0 r hr)
  obtain ⟨k, hk1, hk2⟩ := exists_mem_Ico_zpow hpos hε
  have hεk : 0 < ε ^ k := zpow_pos (by linarith) k
  have hv := hz (-k) |r| habs
  rw [zpow_neg] at hv
  have hv1 : 1 ≤ |r| * (ε ^ k)⁻¹ := by
    rw [← div_eq_mul_inv, le_div_iff₀ hεk, one_mul]; exact hk1
  have hv2 : |r| * (ε ^ k)⁻¹ < ε := by
    rw [← div_eq_mul_inv, div_lt_iff₀ hεk, ← zpow_one_add₀ hε0, add_comm]
    simpa using hk2
  have h1 := hkey _ hv hv1 hv2
  have habs' : |r| = ε ^ k := by
    rw [← div_eq_mul_inv, div_eq_one_iff_eq hεk.ne'] at h1
    exact h1
  refine ⟨k, ?_⟩
  rcases abs_choice r with h | h
  · left; rw [← h, habs']
  · right; rw [← habs', h, neg_neg]

-- D = 5: units a + bφ of norm ±1

private lemma ra_aux_key5 (a b : ℤ) (hN : a ^ 2 + a * b - b ^ 2 = 1 ∨ a ^ 2 + a * b - b ^ 2 = -1)
    (hlo : 1 ≤ (a : ℝ) + b * Real.goldenRatio)
    (hhi : (a : ℝ) + b * Real.goldenRatio < Real.goldenRatio) :
    (a : ℝ) + b * Real.goldenRatio = 1 := by
  have hsq := Real.goldenRatio_sq
  have hφ1 := Real.one_lt_goldenRatio
  have hφ2 := Real.goldenRatio_lt_two
  set x : ℝ := a + b * Real.goldenRatio with hx
  set x' : ℝ := a + b * (1 - Real.goldenRatio) with hx'
  have hxx' : x * x' = ((a ^ 2 + a * b - b ^ 2 : ℤ) : ℝ) := by
    rw [hx, hx']; push_cast; linear_combination (-(b : ℝ) ^ 2) * Real.goldenRatio_sq
  have e1 : (x - x') ^ 2 = 5 * (b : ℝ) ^ 2 := by
    rw [hx, hx']; linear_combination (4 * (b : ℝ) ^ 2) * Real.goldenRatio_sq
  have e2 : (x + x') ^ 2 = (2 * (a : ℝ) + b) ^ 2 := by rw [hx, hx']; ring
  have hN2 : x ^ 2 * x' ^ 2 = 1 := by
    rw [← mul_pow, hxx']
    rcases hN with h | h <;> rw [h] <;> norm_num
  have hlo2 : 1 ≤ x ^ 2 := by nlinarith
  have hx'2 : x' ^ 2 ≤ 1 := by
    by_contra h
    have := one_lt_mul_of_le_of_lt hlo2 (lt_of_not_ge h)
    linarith
  have hx2 : x ^ 2 < 4 := by nlinarith
  have hcross : -2 ≤ 2 * (x * x') ∧ 2 * (x * x') ≤ 2 := by
    rw [hxx']
    rcases hN with h | h <;> rw [h] <;> norm_num
  have hm : (x - x') ^ 2 = x ^ 2 + x' ^ 2 - 2 * (x * x') := by ring
  have hp : (x + x') ^ 2 = x ^ 2 + x' ^ 2 + 2 * (x * x') := by ring
  have hb : 5 * (b : ℝ) ^ 2 < 7 := by linarith [hcross.1]
  have hs : (2 * (a : ℝ) + b) ^ 2 < 7 := by linarith [hcross.2]
  have hbZ : b ^ 2 < 2 := by
    have h : ((b ^ 2 : ℤ) : ℝ) < 2 := by push_cast; linarith
    exact_mod_cast h
  have hsZ : (2 * a + b) ^ 2 < 7 := by
    have h : (((2 * a + b) ^ 2 : ℤ) : ℝ) < 7 := by push_cast; linarith
    exact_mod_cast h
  have hbA := abs_lt.mp (abs_lt_of_sq_lt_sq (by linarith : b ^ 2 < 2 ^ 2) (by norm_num))
  have hsA := abs_lt.mp
    (abs_lt_of_sq_lt_sq (by linarith : (2 * a + b) ^ 2 < 3 ^ 2) (by norm_num))
  have ha1 : -1 ≤ a := by omega
  have ha2 : a ≤ 1 := by omega
  have hb1 : -1 ≤ b := by omega
  have hb2 : b ≤ 1 := by omega
  clear_value x x'
  subst hx
  interval_cases a <;> interval_cases b <;>
    first | omega | (norm_num; done) | (norm_num at hlo; done) | (norm_num at hhi; done) |
      (norm_num at hlo hhi; linarith)

private lemma ra_aux_gen5 (x y : ℤ) (h : x ^ 2 - 5 * y ^ 2 = 4 ∨ x ^ 2 - 5 * y ^ 2 = -4) :
    ∃ k : ℤ, ((x : ℝ) + y * Real.sqrt 5) / 2 = Real.goldenRatio ^ k ∨
      ((x : ℝ) + y * Real.sqrt 5) / 2 = -Real.goldenRatio ^ k := by
  set S : Set ℝ := {r | ∃ a b : ℤ, r = a + b * Real.goldenRatio ∧
    (a ^ 2 + a * b - b ^ 2 = 1 ∨ a ^ 2 + a * b - b ^ 2 = -1)} with hS
  have hsq := Real.goldenRatio_sq
  have hφ0 : Real.goldenRatio ≠ 0 := Real.goldenRatio_ne_zero
  apply ra_aux_descent Real.one_lt_goldenRatio S
  · rintro r ⟨a, b, rfl, hN⟩ h0
    have : ((a : ℝ) + b * Real.goldenRatio) * (a + b * (1 - Real.goldenRatio)) =
        ((a ^ 2 + a * b - b ^ 2 : ℤ) : ℝ) := by
      push_cast; linear_combination (-(b : ℝ) ^ 2) * Real.goldenRatio_sq
    rw [h0, zero_mul] at this
    rcases hN with h | h <;> rw [h] at this <;> norm_num at this
  · rintro r ⟨a, b, rfl, hN⟩
    exact ⟨-a, -b, by push_cast; ring, by rcases hN with h | h <;> [left; right] <;> linarith⟩
  · rintro r ⟨a, b, rfl, hN⟩
    refine ⟨b, a + b, by push_cast; linear_combination (b : ℝ) * Real.goldenRatio_sq, ?_⟩
    rcases hN with h | h <;> [right; left] <;> nlinarith
  · rintro r ⟨a, b, rfl, hN⟩
    have hinv : Real.goldenRatio⁻¹ = Real.goldenRatio - 1 := by
      apply inv_eq_of_mul_eq_one_right
      linear_combination Real.goldenRatio_sq
    refine ⟨b - a, a, by rw [hinv]; push_cast; linear_combination (b : ℝ) * Real.goldenRatio_sq, ?_⟩
    rcases hN with h | h <;> [right; left] <;> nlinarith
  · rintro r ⟨a, b, rfl, hN⟩ hlo hhi
    exact ra_aux_key5 a b hN hlo hhi
  · -- (x + y√5)/2 = a + bφ with a = (x - y)/2, b = y
    have hpar : ∃ a : ℤ, x - y = 2 * a := by
      rcases Int.even_or_odd x with ⟨u, hu⟩ | ⟨u, hu⟩ <;>
      rcases Int.even_or_odd y with ⟨v, hv⟩ | ⟨v, hv⟩ <;> subst hu hv
      · exact ⟨u - v, by ring⟩
      · exfalso; rcases h with h | h <;> ring_nf at h <;> omega
      · exfalso; rcases h with h | h <;> ring_nf at h <;> omega
      · exact ⟨u - v, by ring⟩
    obtain ⟨a, ha⟩ := hpar
    refine ⟨a, y, ?_, ?_⟩
    · rw [Real.goldenRatio]
      have : (x : ℝ) = 2 * a + y := by
        have : ((x - y : ℤ) : ℝ) = ((2 * a : ℤ) : ℝ) := by rw [ha]
        push_cast at this; linarith
      rw [this]; ring
    · have hx : x = 2 * a + y := by omega
      subst hx
      rcases h with h | h <;> [left; right] <;> nlinarith

private lemma ra_aux_fu5 : IsFundUnit 5 1 1 := by
  have hε : ((1 : ℤ) + (1 : ℤ) * Real.sqrt ((5 : ℕ) : ℝ)) / 2 = Real.goldenRatio := by
    push_cast; rw [Real.goldenRatio]; ring
  refine ⟨Or.inr (by norm_num), ?_, ?_⟩
  · rw [hε]; exact Real.one_lt_goldenRatio
  · intro x y hxy
    rw [hε]
    have h5 : ((5 : ℕ) : ℝ) = 5 := by norm_num
    rw [h5]
    exact ra_aux_gen5 x y (by simpa [IsUnitPair] using hxy)

-- D = 8: units a + b√2 of norm ±1

private lemma ra_aux_key8 (a b : ℤ) (hN : a ^ 2 - 2 * b ^ 2 = 1 ∨ a ^ 2 - 2 * b ^ 2 = -1)
    (hlo : 1 ≤ (a : ℝ) + b * Real.sqrt 2) (hhi : (a : ℝ) + b * Real.sqrt 2 < 1 + Real.sqrt 2) :
    (a : ℝ) + b * Real.sqrt 2 = 1 := by
  have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hs1 : (1.41 : ℝ) < Real.sqrt 2 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have hs2 : Real.sqrt 2 < 1.42 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  set x : ℝ := a + b * Real.sqrt 2 with hx
  set x' : ℝ := a - b * Real.sqrt 2 with hx'
  have hxx' : x * x' = ((a ^ 2 - 2 * b ^ 2 : ℤ) : ℝ) := by
    rw [hx, hx']; push_cast; linear_combination (-(b : ℝ) ^ 2) * h2
  have e1 : (x - x') ^ 2 = 8 * (b : ℝ) ^ 2 := by
    rw [hx, hx']; linear_combination (4 * (b : ℝ) ^ 2) * h2
  have e2 : (x + x') ^ 2 = 4 * (a : ℝ) ^ 2 := by rw [hx, hx']; ring
  have hN2 : x ^ 2 * x' ^ 2 = 1 := by
    rw [← mul_pow, hxx']
    rcases hN with h | h <;> rw [h] <;> norm_num
  have hlo2 : 1 ≤ x ^ 2 := by nlinarith
  have hx'2 : x' ^ 2 ≤ 1 := by
    by_contra h
    have := one_lt_mul_of_le_of_lt hlo2 (lt_of_not_ge h)
    linarith
  have hx2 : x ^ 2 < 5.9 := by nlinarith
  have hcross : -2 ≤ 2 * (x * x') ∧ 2 * (x * x') ≤ 2 := by
    rw [hxx']
    rcases hN with h | h <;> rw [h] <;> norm_num
  have hm : (x - x') ^ 2 = x ^ 2 + x' ^ 2 - 2 * (x * x') := by ring
  have hp : (x + x') ^ 2 = x ^ 2 + x' ^ 2 + 2 * (x * x') := by ring
  have hbZ : b ^ 2 < 2 := by
    have h : ((b ^ 2 : ℤ) : ℝ) < 2 := by push_cast; linarith [hcross.1]
    exact_mod_cast h
  have haZ : a ^ 2 < 4 := by
    have h : ((a ^ 2 : ℤ) : ℝ) < 4 := by push_cast; linarith [hcross.2]
    exact_mod_cast h
  have hbA := abs_lt.mp (abs_lt_of_sq_lt_sq (by linarith : b ^ 2 < 2 ^ 2) (by norm_num))
  have haA := abs_lt.mp (abs_lt_of_sq_lt_sq (by linarith : a ^ 2 < 2 ^ 2) (by norm_num))
  have ha1 : -1 ≤ a := by omega
  have ha2 : a ≤ 1 := by omega
  have hb1 : -1 ≤ b := by omega
  have hb2 : b ≤ 1 := by omega
  clear_value x x'
  subst hx
  interval_cases a <;> interval_cases b <;>
    first | omega | (norm_num; done) | (norm_num at hlo; done) | (norm_num at hhi; done) |
      (norm_num at hlo hhi; linarith)

private lemma ra_aux_gen8 (a y : ℤ) (h : a ^ 2 - 2 * y ^ 2 = 1 ∨ a ^ 2 - 2 * y ^ 2 = -1) :
    ∃ k : ℤ, (a : ℝ) + y * Real.sqrt 2 = (1 + Real.sqrt 2) ^ k ∨
      (a : ℝ) + y * Real.sqrt 2 = -(1 + Real.sqrt 2) ^ k := by
  set S : Set ℝ := {r | ∃ a b : ℤ, r = a + b * Real.sqrt 2 ∧
    (a ^ 2 - 2 * b ^ 2 = 1 ∨ a ^ 2 - 2 * b ^ 2 = -1)} with hS
  have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hε : 1 < 1 + Real.sqrt 2 := by
    have := Real.sqrt_pos.mpr (by norm_num : (0 : ℝ) < 2); linarith
  apply ra_aux_descent hε S
  · rintro r ⟨a, b, rfl, hN⟩ h0
    have : ((a : ℝ) + b * Real.sqrt 2) * (a - b * Real.sqrt 2) = ((a ^ 2 - 2 * b ^ 2 : ℤ) : ℝ) := by
      push_cast; linear_combination (-(b : ℝ) ^ 2) * h2
    rw [h0, zero_mul] at this
    rcases hN with h | h <;> rw [h] at this <;> norm_num at this
  · rintro r ⟨a, b, rfl, hN⟩
    exact ⟨-a, -b, by push_cast; ring, by rcases hN with h | h <;> [left; right] <;> linarith⟩
  · rintro r ⟨a, b, rfl, hN⟩
    refine ⟨a + 2 * b, a + b, by push_cast; linear_combination (b : ℝ) * h2, ?_⟩
    rcases hN with h | h <;> [right; left] <;> nlinarith
  · rintro r ⟨a, b, rfl, hN⟩
    have hinv : (1 + Real.sqrt 2)⁻¹ = Real.sqrt 2 - 1 := by
      apply inv_eq_of_mul_eq_one_right
      linear_combination h2
    refine ⟨2 * b - a, a - b, by rw [hinv]; push_cast; linear_combination (b : ℝ) * h2, ?_⟩
    rcases hN with h | h <;> [right; left] <;> nlinarith
  · rintro r ⟨a, b, rfl, hN⟩ hlo hhi
    exact ra_aux_key8 a b hN hlo hhi
  · exact ⟨a, y, rfl, h⟩

private lemma ra_aux_fu8 : IsFundUnit 8 2 1 := by
  have h8 : Real.sqrt ((8 : ℕ) : ℝ) = 2 * Real.sqrt 2 := by
    rw [show ((8 : ℕ) : ℝ) = 8 by norm_num, ra_aux_sqrt8]
  have hε : (((2 : ℤ) : ℝ) + ((1 : ℤ) : ℝ) * Real.sqrt ((8 : ℕ) : ℝ)) / 2 = 1 + Real.sqrt 2 := by
    rw [h8]; push_cast; ring
  refine ⟨Or.inr (by norm_num), ?_, ?_⟩
  · rw [hε]; have := Real.sqrt_pos.mpr (by norm_num : (0 : ℝ) < 2); linarith
  · intro x y hxy
    rw [hε, h8]
    have hxy' : x ^ 2 - 8 * y ^ 2 = 4 ∨ x ^ 2 - 8 * y ^ 2 = -4 := by simpa [IsUnitPair] using hxy
    obtain ⟨a, rfl⟩ : ∃ a, x = 2 * a := by
      rcases Int.even_or_odd x with ⟨u, hu⟩ | ⟨u, hu⟩
      · exact ⟨u, by omega⟩
      · exfalso; subst hu; rcases hxy' with h | h <;> ring_nf at h <;> omega
    have hN : a ^ 2 - 2 * y ^ 2 = 1 ∨ a ^ 2 - 2 * y ^ 2 = -1 := by
      rcases hxy' with h | h <;> [left; right] <;> nlinarith
    obtain ⟨k, hk⟩ := ra_aux_gen8 a y hN
    refine ⟨k, ?_⟩
    have e : (((2 * a : ℤ) : ℝ) + y * (2 * Real.sqrt 2)) / 2 = (a : ℝ) + y * Real.sqrt 2 := by
      push_cast; ring
    rw [e]
    exact hk

-- D = 12: units a + b√3 of norm ±1

private lemma ra_aux_key12 (a b : ℤ) (hN : a ^ 2 - 3 * b ^ 2 = 1 ∨ a ^ 2 - 3 * b ^ 2 = -1)
    (hlo : 1 ≤ (a : ℝ) + b * Real.sqrt 3) (hhi : (a : ℝ) + b * Real.sqrt 3 < 2 + Real.sqrt 3) :
    (a : ℝ) + b * Real.sqrt 3 = 1 := by
  have h3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hs1 : (1.73 : ℝ) < Real.sqrt 3 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have hs2 : Real.sqrt 3 < 1.74 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  set x : ℝ := a + b * Real.sqrt 3 with hx
  set x' : ℝ := a - b * Real.sqrt 3 with hx'
  have hxx' : x * x' = ((a ^ 2 - 3 * b ^ 2 : ℤ) : ℝ) := by
    rw [hx, hx']; push_cast; linear_combination (-(b : ℝ) ^ 2) * h3
  have e1 : (x - x') ^ 2 = 12 * (b : ℝ) ^ 2 := by
    rw [hx, hx']; linear_combination (4 * (b : ℝ) ^ 2) * h3
  have e2 : (x + x') ^ 2 = 4 * (a : ℝ) ^ 2 := by rw [hx, hx']; ring
  have hN2 : x ^ 2 * x' ^ 2 = 1 := by
    rw [← mul_pow, hxx']
    rcases hN with h | h <;> rw [h] <;> norm_num
  have hlo2 : 1 ≤ x ^ 2 := by nlinarith
  have hx'2 : x' ^ 2 ≤ 1 := by
    by_contra h
    have := one_lt_mul_of_le_of_lt hlo2 (lt_of_not_ge h)
    linarith
  have hx2 : x ^ 2 < 14 := by nlinarith
  have hcross : -2 ≤ 2 * (x * x') ∧ 2 * (x * x') ≤ 2 := by
    rw [hxx']
    rcases hN with h | h <;> rw [h] <;> norm_num
  have hm : (x - x') ^ 2 = x ^ 2 + x' ^ 2 - 2 * (x * x') := by ring
  have hp : (x + x') ^ 2 = x ^ 2 + x' ^ 2 + 2 * (x * x') := by ring
  have hbZ : b ^ 2 < 2 := by
    have h : ((b ^ 2 : ℤ) : ℝ) < 2 := by push_cast; linarith [hcross.1]
    exact_mod_cast h
  have haZ : a ^ 2 < 5 := by
    have h : ((a ^ 2 : ℤ) : ℝ) < 5 := by push_cast; linarith [hcross.2]
    exact_mod_cast h
  have hbA := abs_lt.mp (abs_lt_of_sq_lt_sq (by linarith : b ^ 2 < 2 ^ 2) (by norm_num))
  have haA := abs_lt.mp (abs_lt_of_sq_lt_sq (by linarith : a ^ 2 < 3 ^ 2) (by norm_num))
  have ha1 : -2 ≤ a := by omega
  have ha2 : a ≤ 2 := by omega
  have hb1 : -1 ≤ b := by omega
  have hb2 : b ≤ 1 := by omega
  clear_value x x'
  subst hx
  interval_cases a <;> interval_cases b <;>
    first | omega | (norm_num; done) | (norm_num at hlo; done) | (norm_num at hhi; done) |
      (norm_num at hlo hhi; linarith)

private lemma ra_aux_gen12 (a y : ℤ) (h : a ^ 2 - 3 * y ^ 2 = 1 ∨ a ^ 2 - 3 * y ^ 2 = -1) :
    ∃ k : ℤ, (a : ℝ) + y * Real.sqrt 3 = (2 + Real.sqrt 3) ^ k ∨
      (a : ℝ) + y * Real.sqrt 3 = -(2 + Real.sqrt 3) ^ k := by
  set S : Set ℝ := {r | ∃ a b : ℤ, r = a + b * Real.sqrt 3 ∧
    (a ^ 2 - 3 * b ^ 2 = 1 ∨ a ^ 2 - 3 * b ^ 2 = -1)} with hS
  have h3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hε : 1 < 2 + Real.sqrt 3 := by have := Real.sqrt_nonneg 3; linarith
  apply ra_aux_descent hε S
  · rintro r ⟨a, b, rfl, hN⟩ h0
    have : ((a : ℝ) + b * Real.sqrt 3) * (a - b * Real.sqrt 3) = ((a ^ 2 - 3 * b ^ 2 : ℤ) : ℝ) := by
      push_cast; linear_combination (-(b : ℝ) ^ 2) * h3
    rw [h0, zero_mul] at this
    rcases hN with h | h <;> rw [h] at this <;> norm_num at this
  · rintro r ⟨a, b, rfl, hN⟩
    exact ⟨-a, -b, by push_cast; ring, by rcases hN with h | h <;> [left; right] <;> linarith⟩
  · rintro r ⟨a, b, rfl, hN⟩
    refine ⟨2 * a + 3 * b, a + 2 * b, by push_cast; linear_combination (b : ℝ) * h3, ?_⟩
    rcases hN with h | h <;> [left; right] <;> nlinarith
  · rintro r ⟨a, b, rfl, hN⟩
    have hinv : (2 + Real.sqrt 3)⁻¹ = 2 - Real.sqrt 3 := by
      apply inv_eq_of_mul_eq_one_right
      linear_combination (-1 : ℝ) * h3
    refine ⟨2 * a - 3 * b, 2 * b - a,
      by rw [hinv]; push_cast; linear_combination (-(b : ℝ)) * h3, ?_⟩
    rcases hN with h | h <;> [left; right] <;> nlinarith
  · rintro r ⟨a, b, rfl, hN⟩ hlo hhi
    exact ra_aux_key12 a b hN hlo hhi
  · exact ⟨a, y, rfl, h⟩

private lemma ra_aux_fu12 : IsFundUnit 12 4 1 := by
  have h12 : Real.sqrt ((12 : ℕ) : ℝ) = 2 * Real.sqrt 3 := by
    rw [show ((12 : ℕ) : ℝ) = 12 by norm_num, ra_aux_sqrt12]
  have hε : (((4 : ℤ) : ℝ) + ((1 : ℤ) : ℝ) * Real.sqrt ((12 : ℕ) : ℝ)) / 2 = 2 + Real.sqrt 3 := by
    rw [h12]; push_cast; ring
  refine ⟨Or.inl (by norm_num), ?_, ?_⟩
  · rw [hε]; have := Real.sqrt_nonneg 3; linarith
  · intro x y hxy
    rw [hε, h12]
    have hxy' : x ^ 2 - 12 * y ^ 2 = 4 ∨ x ^ 2 - 12 * y ^ 2 = -4 := by simpa [IsUnitPair] using hxy
    obtain ⟨a, rfl⟩ : ∃ a, x = 2 * a := by
      rcases Int.even_or_odd x with ⟨u, hu⟩ | ⟨u, hu⟩
      · exact ⟨u, by omega⟩
      · exfalso; subst hu; rcases hxy' with h | h <;> ring_nf at h <;> omega
    have hN : a ^ 2 - 3 * y ^ 2 = 1 ∨ a ^ 2 - 3 * y ^ 2 = -1 := by
      rcases hxy' with h | h <;> [left; right] <;> nlinarith
    obtain ⟨k, hk⟩ := ra_aux_gen12 a y hN
    refine ⟨k, ?_⟩
    have e : (((2 * a : ℤ) : ℝ) + y * (2 * Real.sqrt 3)) / 2 = (a : ℝ) + y * Real.sqrt 3 := by
      push_cast; ring
    rw [e]
    exact hk
private lemma ra_aux_cyc_rat (q : ℕ) :
    eval (-1) (cyclotomic q ℚ) = ((eval (-1) (cyclotomic q ℤ) : ℤ) : ℚ) := by
  have h := eval_intCast_map (Int.castRingHom ℚ) (cyclotomic q ℤ) (-1)
  rw [map_cyclotomic] at h
  simpa using h

private lemma ra_aux_cyc3 : eval (-1) (cyclotomic 3 ℚ) = 1 := by
  rw [ra_aux_cyc_rat, ra_aux_cyc_odd 3 ⟨1, rfl⟩ (by norm_num)]; norm_num

private lemma ra_aux_cyc4 : eval (-1) (cyclotomic 4 ℚ) = 2 := by
  rw [ra_aux_cyc_rat, ra_aux_cyc_val_tpp 4 2 1 Nat.prime_two le_rfl (by norm_num)]; norm_num

private lemma ra_aux_cyc5 : eval (-1) (cyclotomic 5 ℚ) = 1 := by
  rw [ra_aux_cyc_rat, ra_aux_cyc_odd 5 ⟨2, rfl⟩ (by norm_num)]; norm_num

private lemma ra_aux_cyc6 : eval (-1) (cyclotomic 6 ℚ) = 3 := by
  rw [ra_aux_cyc_rat, ra_aux_cyc_val_tpp 6 3 1 Nat.prime_three le_rfl (by norm_num)]; norm_num

private lemma ra_aux_cyc7 : eval (-1) (cyclotomic 7 ℚ) = 1 := by
  rw [ra_aux_cyc_rat, ra_aux_cyc_odd 7 ⟨3, rfl⟩ (by norm_num)]; norm_num

private lemma ra_aux_cyc8 : eval (-1) (cyclotomic 8 ℚ) = 2 := by
  rw [ra_aux_cyc_rat, ra_aux_cyc_val_tpp 8 2 2 Nat.prime_two (by norm_num) (by norm_num)]
  norm_num

private lemma ra_aux_norm3 : Algebra.norm ℚ (AdjoinSimple.gen ℚ (2 * Real.cos (π / 3))) = 1 := by
  have hi := ra_aux_int_lam 3 (by norm_num)
  have hd := ra_aux_lam_deg_val 3 1 (by norm_num) (by decide)
  simp only [Nat.cast_ofNat] at hi hd
  have hv : 2 * Real.cos (π / 3) = 1 := by rw [Real.cos_pi_div_three]; ring
  have hmp : minpoly ℚ (2 * Real.cos (π / 3)) = X - 1 := by
    apply ra_aux_minpoly_of _ _ (by monicity!)
    · rw [hv]; simp
    · rw [hd]; compute_degree!
  rw [ra_aux_norm_gen _ hi, hd, hmp]
  simp

private lemma ra_aux_c7 :
    (2 * Real.cos (π / 7)) ^ 3 - (2 * Real.cos (π / 7)) ^ 2 - 2 * (2 * Real.cos (π / 7)) + 1 =
      0 := by
  set c := Real.cos (π / 7) with hc
  have h3 : Real.cos (3 * (π / 7)) = 4 * c ^ 3 - 3 * c := Real.cos_three_mul _
  have h4 : Real.cos (4 * (π / 7)) = 2 * (2 * c ^ 2 - 1) ^ 2 - 1 := by
    rw [show 4 * (π / 7) = 2 * (2 * (π / 7)) by ring, Real.cos_two_mul, Real.cos_two_mul]
  have h43 : Real.cos (4 * (π / 7)) = -Real.cos (3 * (π / 7)) := by
    rw [show 4 * (π / 7) = π - 3 * (π / 7) by ring, Real.cos_pi_sub]
  have hcpos : 0 < c :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩
  have key : (c + 1) * (8 * c ^ 3 - 4 * c ^ 2 - 4 * c + 1) = 0 := by
    linear_combination (-1 : ℝ) * h4 + (-1 : ℝ) * h3 + h43
  rcases mul_eq_zero.mp key with h | h
  · linarith
  · linear_combination h

private lemma ra_aux_c8 :
    (2 * Real.cos (π / 8)) ^ 4 - 4 * (2 * Real.cos (π / 8)) ^ 2 + 2 = 0 := by
  set c := Real.cos (π / 8) with hc
  have h4 : Real.cos (4 * (π / 8)) = 2 * (2 * c ^ 2 - 1) ^ 2 - 1 := by
    rw [show 4 * (π / 8) = 2 * (2 * (π / 8)) by ring, Real.cos_two_mul, Real.cos_two_mul]
  have h0 : Real.cos (4 * (π / 8)) = 0 := by
    rw [show 4 * (π / 8) = π / 2 by ring, Real.cos_pi_div_two]
  linear_combination (-2 : ℝ) * h4 + 2 * h0

private lemma ra_aux_mp7 : minpoly ℚ (2 * Real.cos (π / 7)) = X ^ 3 - X ^ 2 - 2 * X + 1 := by
  have hd := ra_aux_lam_deg_val 7 3 (by norm_num) (by decide)
  simp only [Nat.cast_ofNat] at hd
  apply ra_aux_minpoly_of _ _ (by monicity!)
  · simp only [map_add, map_sub, map_mul, map_pow, aeval_X, map_one, map_ofNat]
    exact ra_aux_c7
  · rw [hd]; compute_degree!

private lemma ra_aux_mp8 : minpoly ℚ (2 * Real.cos (π / 8)) = X ^ 4 - 4 * X ^ 2 + 2 := by
  have hd := ra_aux_lam_deg_val 8 4 (by norm_num) (by decide)
  simp only [Nat.cast_ofNat] at hd
  apply ra_aux_minpoly_of _ _ (by monicity!)
  · simp only [map_add, map_sub, map_mul, map_pow, aeval_X, map_ofNat]
    exact ra_aux_c8
  · rw [hd]; compute_degree!

private lemma ra_aux_norm7 : Algebra.norm ℚ (AdjoinSimple.gen ℚ (2 * Real.cos (π / 7))) = -1 := by
  have hi := ra_aux_int_lam 7 (by norm_num)
  have hd := ra_aux_lam_deg_val 7 3 (by norm_num) (by decide)
  simp only [Nat.cast_ofNat] at hi hd
  rw [ra_aux_norm_gen _ hi, hd, ra_aux_mp7]
  simp; norm_num

private lemma ra_aux_norm8 : Algebra.norm ℚ (AdjoinSimple.gen ℚ (2 * Real.cos (π / 8))) = 2 := by
  have hi := ra_aux_int_lam 8 (by norm_num)
  have hd := ra_aux_lam_deg_val 8 4 (by norm_num) (by decide)
  simp only [Nat.cast_ofNat] at hi hd
  rw [ra_aux_norm_gen _ hi, hd, ra_aux_mp8]
  simp; norm_num

private lemma ra_aux_fund_units :
    (IsFundUnit 8 2 1 ∧ ((2 : ℝ) + 1 * Real.sqrt 8) / 2 = 1 + Real.sqrt 2 ∧
        2 * Real.cos (π / 4) ≠ ((2 : ℝ) + 1 * Real.sqrt 8) / 2) ∧
      (IsFundUnit 5 1 1 ∧ ((1 : ℝ) + 1 * Real.sqrt 5) / 2 = Real.goldenRatio ∧
        2 * Real.cos (π / 5) = ((1 : ℝ) + 1 * Real.sqrt 5) / 2) ∧
      (IsFundUnit 12 4 1 ∧ ((4 : ℝ) + 1 * Real.sqrt 12) / 2 = 2 + Real.sqrt 3 ∧
        2 * Real.cos (π / 6) ≠ ((4 : ℝ) + 1 * Real.sqrt 12) / 2) := by
  have e8 : ((2 : ℝ) + 1 * Real.sqrt 8) / 2 = 1 + Real.sqrt 2 := by rw [ra_aux_sqrt8]; ring
  have e5 : ((1 : ℝ) + 1 * Real.sqrt 5) / 2 = Real.goldenRatio := by rw [Real.goldenRatio]; ring
  have e12 : ((4 : ℝ) + 1 * Real.sqrt 12) / 2 = 2 + Real.sqrt 3 := by rw [ra_aux_sqrt12]; ring
  refine ⟨⟨ra_aux_fu8, e8, ?_⟩, ⟨ra_aux_fu5, e5, by rw [e5, ra_aux_lam5]⟩, ⟨ra_aux_fu12, e12, ?_⟩⟩
  · rw [e8, ra_aux_lam4]; linarith
  · rw [e12, ra_aux_lam6]; linarith

private lemma ra_aux_units :
    ¬ (IsIntegral ℤ (2 * Real.cos (π / 4)) ∧ IsIntegral ℤ (2 * Real.cos (π / 4))⁻¹) ∧
      (IsIntegral ℤ (2 * Real.cos (π / 5)) ∧ IsIntegral ℤ (2 * Real.cos (π / 5))⁻¹) ∧
      ¬ (IsIntegral ℤ (2 * Real.cos (π / 6)) ∧ IsIntegral ℤ (2 * Real.cos (π / 6))⁻¹) := by
  have h4 := ra_aux_unit_iff' 4 (by norm_num) (by norm_num)
  have h5 := ra_aux_unit_iff' 5 (by norm_num) (by norm_num)
  have h6 := ra_aux_unit_iff' 6 (by norm_num) (by norm_num)
  simp only [Nat.cast_ofNat] at h4 h5 h6
  rw [h4, h5, h6]
  decide

private lemma ra_aux_squares :
    (2 * Real.cos (π / 4)) ^ 2 = 2 ∧
      ((2 * Real.cos (π / 5)) ^ 2 = Real.goldenRatio + 1 ∧
        Irrational ((2 * Real.cos (π / 5)) ^ 2)) ∧
      (2 * Real.cos (π / 6)) ^ 2 = 3 := by
  refine ⟨by rw [ra_aux_lam4, Real.sq_sqrt (by norm_num)], ⟨?_, ?_⟩,
    by rw [ra_aux_lam6, Real.sq_sqrt (by norm_num)]⟩
  · rw [ra_aux_lam5, Real.goldenRatio_sq]
  · rw [ra_aux_lam5, Real.goldenRatio_sq]
    have := Real.goldenRatio_irrational.add_intCast 1
    simpa using this

end RaAux

open IntermediateField Real in
/-- RA-003 — (1.4), first clause: [ℚ(λ_q) : ℚ] = ½ φ(2q) for every q ≥ 3.
L:RA-003. Locus: §1.3, (1.4), `B1-PUB.md` l. 122–129 (display l. 122–123); domain (2.1),
l. 338; Thm 2.10, l. 642–647. PDF prefix `e08954fc`. -/
theorem ra_003_degree (q : ℕ) (hq : 3 ≤ q) :
    (Module.finrank ℚ ℚ⟮(2 * Real.cos (π / q) : ℝ)⟯ : ℚ) = (Nat.totient (2 * q) : ℚ) / 2 := by
  exact ra_aux_degree_q q hq

open IntermediateField Real in
/-- RA-003 — (1.4), second clause: [ℚ(λ_q) : ℚ] = 2 ⇔ q ∈ {4, 5, 6}, for q ≥ 3.
L:RA-003. Locus: §1.3, (1.4), `B1-PUB.md` l. 122–129 (display l. 122–123); domain (2.1),
l. 338; Thm 2.10, l. 642–647. PDF prefix `e08954fc`. -/
theorem ra_003_quadratic_iff (q : ℕ) (hq : 3 ≤ q) :
    Module.finrank ℚ ℚ⟮(2 * Real.cos (π / q) : ℝ)⟯ = 2 ↔ q ∈ ({4, 5, 6} : Finset ℕ) := by
  exact ra_aux_quadratic_iff q hq

/-- RA-009 — Prop 2.2, the agreement clause: on 2 ≤ m ≤ 12, γ(m) = H(m) ⇔ m ∈ {3, 4}.
L:RA-009. Locus: §2.1, Proposition 2.2, `B1-PUB.md` l. 402–413 (statement l. 402–409).
PDF prefix `e08954fc`. -/
theorem ra_009_agree_iff (m : ℕ) (h2 : 2 ≤ m) (h12 : m ≤ 12) :
    fixedGap m = halfProd m ↔ m = 3 ∨ m = 4 := by
  constructor
  · intro h
    by_contra hne
    push Not at hne
    rcases Nat.lt_or_ge m 3 with hm | hm
    · have hm2 : m = 2 := by omega
      subst hm2
      rw [ra_aux_gap2, ra_aux_H2] at h
      norm_num at h
    · have hm5 : 5 ≤ m := by omega
      have hge := ra_aux_H_sq_ge m (by omega)
      have hmR : (5 : ℝ) ≤ m := by exact_mod_cast hm5
      have hγ : fixedGap m < 13 / 10 := by
        unfold fixedGap
        have hpos : 0 ≤ Real.pi / m := by positivity
        have h1 := Real.sin_le hpos
        have h3 : Real.pi / m ≤ Real.pi / 5 :=
          div_le_div_of_nonneg_left Real.pi_pos.le (by norm_num) hmR
        have h4 := Real.pi_lt_d2
        linarith
      have hHpos := ra_aux_H_pos m
      rw [← h] at hge hHpos
      nlinarith
  · rintro (rfl | rfl)
    · rw [ra_aux_gap3, ra_aux_H3]
    · rw [ra_aux_gap4, ra_aux_H4]

/-- RA-009 — (2.8): γ(3) = H(3) = √3 and γ(4) = H(4) = √2.
L:RA-009. Locus: §2.1, Proposition 2.2, (2.8), `B1-PUB.md` l. 402–409.
PDF prefix `e08954fc`. -/
theorem ra_009_values :
    fixedGap 3 = Real.sqrt 3 ∧ halfProd 3 = Real.sqrt 3 ∧
      fixedGap 4 = Real.sqrt 2 ∧ halfProd 4 = Real.sqrt 2 := by
  exact ⟨ra_aux_gap3, ra_aux_H3, ra_aux_gap4, ra_aux_H4⟩

/-- RA-009 — (2.9): deg_ℚ γ(m) for m = 2, …, 12.
L:RA-009. Locus: §2.1, Proposition 2.2, (2.9), `B1-PUB.md` l. 402–409.
PDF prefix `e08954fc`. -/
theorem ra_009_degrees :
    [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12].map (fun m : ℕ => (minpoly ℚ (fixedGap m)).natDegree) =
      [1, 2, 2, 4, 1, 6, 4, 6, 2, 10, 4] := by
  simp only [List.map_cons, List.map_nil]
  rw [ra_aux_rat_deg _ 2 (by rw [ra_aux_gap2]; norm_num),
    ra_aux_gap_deg 3 12 1 2 (by norm_num) (by norm_num) (by push_cast; ring) (by decide),
    ra_aux_gap_deg 4 8 1 2 (by norm_num) (by norm_num) (by push_cast; ring) (by decide),
    ra_aux_gap_deg 5 20 3 4 (by norm_num) (by norm_num) (by push_cast; ring) (by decide),
    ra_aux_rat_deg _ 1 (by rw [ra_aux_gap6]; norm_num),
    ra_aux_gap_deg 7 28 5 6 (by norm_num) (by norm_num) (by push_cast; ring) (by decide),
    ra_aux_gap_deg 8 16 3 4 (by norm_num) (by norm_num) (by push_cast; ring) (by decide),
    ra_aux_gap_deg 9 36 7 6 (by norm_num) (by norm_num) (by push_cast; ring) (by decide),
    ra_aux_gap_deg 10 5 1 2 (by norm_num) (by norm_num) (by push_cast; ring) (by decide),
    ra_aux_gap_deg 11 44 9 10 (by norm_num) (by norm_num) (by push_cast; ring) (by decide),
    ra_aux_gap_deg 12 24 5 4 (by norm_num) (by norm_num) (by push_cast; ring) (by decide)]

/-- RA-009 — "against deg_ℚ H(m) ≤ 2 throughout", on m = 2, …, 12.
L:RA-009. Locus: §2.1, Proposition 2.2, `B1-PUB.md` l. 402–409 (the H clause after (2.9)).
PDF prefix `e08954fc`. -/
theorem ra_009_halfProd_degree (m : ℕ) (h2 : 2 ≤ m) (h12 : m ≤ 12) :
    IsIntegral ℚ (halfProd m) ∧ (minpoly ℚ (halfProd m)).natDegree ≤ 2 := by
  exact ra_aux_H_deg m (by omega)

open Real in
/-- RA-009 — (2.10): γ(5) = 2 sin(π/5) = 1.1755705… of degree 4; H(5) = √5 of degree 2.
L:RA-009. Locus: §2.1, Proposition 2.2, (2.10), `B1-PUB.md` l. 402–409.
PDF prefix `e08954fc`. -/
theorem ra_009_order_five :
    fixedGap 5 = 2 * Real.sin (π / 5) ∧
      (1.1755705 : ℝ) ≤ fixedGap 5 ∧ fixedGap 5 < 1.1755706 ∧
      (minpoly ℚ (fixedGap 5)).natDegree = 4 ∧
      halfProd 5 = Real.sqrt 5 ∧ (minpoly ℚ (halfProd 5)).natDegree = 2 := by
  have hfg : fixedGap 5 = 2 * Real.sin (π / 5) := by
    unfold fixedGap; norm_num
  have hs : 0 < Real.sin (π / 5) :=
    Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith [Real.pi_pos])
  have hsq : (2 * Real.sin (π / 5)) ^ 2 = (5 - Real.sqrt 5) / 2 := by
    have h1 := Real.sin_sq_add_cos_sq (π / 5)
    rw [Real.cos_pi_div_five] at h1
    have h5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
    nlinarith
  have hlo : (2.23606797 : ℝ) < Real.sqrt 5 := by
    rw [Real.lt_sqrt (by norm_num)]; norm_num
  have hhi : Real.sqrt 5 < (2.23606798 : ℝ) := by
    rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨hfg, ?_, ?_, ?_, ra_aux_H5, ?_⟩
  · rw [hfg]
    by_contra hc
    push Not at hc
    have h1 := mul_self_lt_mul_self (by positivity) hc
    nlinarith
  · rw [hfg]
    by_contra hc
    push Not at hc
    have h1 := mul_self_le_mul_self (by norm_num) hc
    nlinarith
  · exact ra_aux_gap_deg 5 20 3 4 (by norm_num) (by norm_num) (by push_cast; ring) (by decide)
  · have hint := (ra_aux_H_deg 5 (by norm_num)).1
    have hle := (ra_aux_H_deg 5 (by norm_num)).2
    have hne1 : (minpoly ℚ (halfProd 5)).natDegree ≠ 1 := by
      rw [Ne, minpoly.natDegree_eq_one_iff]
      rintro ⟨r, hr⟩
      rw [ra_aux_H5] at hr
      exact Nat.prime_five.irrational_sqrt ⟨r, by simpa using hr⟩
    have hpos := minpoly.natDegree_pos hint
    omega

open IntermediateField Real in
/-- RA-016 — (2.18): ℚ(λ_q) = ℚ(ζ₂q)⁺ as one subfield of ℂ, for every q ≥ 3.
L:RA-016. Locus: §2.5, Theorem 2.10, (2.18), `B1-PUB.md` l. 636–678 (statement l. 642–655).
PDF prefix `e08954fc`. -/
theorem ra_016_trace_field (q : ℕ) (hq : 3 ≤ q) (ζ : ℂ) (hζ : IsPrimitiveRoot ζ (2 * q)) :
    (NumberField.maximalRealSubfield ℚ⟮ζ⟯).map (algebraMap ℚ⟮ζ⟯ ℂ) =
      (ℚ⟮((2 * Real.cos (π / q) : ℝ) : ℂ)⟯).toSubfield := by
  have hn : 3 ≤ 2 * q := by omega
  have hnpos : 0 < 2 * q := by omega
  have hζ0 : ζ ≠ 0 := hζ.ne_zero (by omega)
  have hζQ : IsIntegral ℚ ζ := (hζ.isIntegral hnpos).tower_top
  -- the standard root
  set ζ₀ : ℂ := Complex.exp (2 * π * Complex.I * ((1 : ℕ) / (2 * q : ℕ))) with hζ₀def
  have hζ₀ : IsPrimitiveRoot ζ₀ (2 * q) :=
    Complex.isPrimitiveRoot_exp_of_coprime 1 (2 * q) (by omega) (Nat.coprime_one_left _)
  have hlam : ((2 * Real.cos (π / q) : ℝ) : ℂ) = ζ₀ + ζ₀⁻¹ := by
    rw [ra_aux_two_cos, hζ₀def]
    have hq0 : (q : ℂ) ≠ 0 := by exact_mod_cast (show q ≠ 0 by omega)
    have e : ((π / q : ℝ) : ℂ) * Complex.I =
        2 * ↑π * Complex.I * (((1 : ℕ) : ℂ) / ((2 * q : ℕ) : ℂ)) := by
      push_cast; field_simp
    rw [e]
  have hEq : ℚ⟮((2 * Real.cos (π / q) : ℝ) : ℂ)⟯ = ℚ⟮ζ + ζ⁻¹⟯ := by
    rw [hlam]; exact ra_aux_same_real_field hnpos hζ₀ hζ
  have hnotreal := ra_aux_prim_not_real hn hζ
  apply le_antisymm
  · rintro y hy
    obtain ⟨z, hz, rfl⟩ := Subfield.mem_map.mp hy
    have hreal : star ((z : ℂ)) = (z : ℂ) := (NumberField.mem_maximalRealSubfield_iff z).mp hz
      (algebraMap ℚ⟮ζ⟯ ℂ)
    have hE : ζ + ζ⁻¹ ∈ ℚ⟮((2 * Real.cos (π / q) : ℝ) : ℂ)⟯ := by
      rw [hEq]; exact mem_adjoin_simple_self ℚ _
    obtain ⟨a, ha, b, hb, hab⟩ := ra_aux_decomp hζ0 hζQ _ hE (z : ℂ) z.2
    have hra := ra_aux_real_of_mem _ a ha
    have hrb := ra_aux_real_of_mem _ b hb
    have hb0 : b = 0 := by
      rw [hab, star_add, star_mul, hra, hrb] at hreal
      have h2 : b * (star ζ - ζ) = 0 := by linear_combination hreal
      rcases mul_eq_zero.mp h2 with h | h
      · exact h
      · exact absurd (sub_eq_zero.mp h) hnotreal
    change (z : ℂ) ∈ ℚ⟮((2 * Real.cos (π / q) : ℝ) : ℂ)⟯
    rw [hab, hb0, zero_mul, add_zero]
    exact ha
  · rw [IntermediateField.adjoin_toSubfield, Subfield.closure_le]
    rintro y (⟨r, rfl⟩ | hy)
    · rw [eq_ratCast]
      exact SubfieldClass.ratCast_mem _ r
    · rw [Set.mem_singleton_iff] at hy
      subst hy
      have : NeZero (2 * q) := ⟨by omega⟩
      obtain ⟨i, -, hi⟩ := hζ.eq_pow_of_pow_eq_one hζ₀.pow_eq_one
      set g : ℚ⟮ζ⟯ := AdjoinSimple.gen ℚ ζ with hg
      have hgζ : algebraMap ℚ⟮ζ⟯ ℂ g = ζ := AdjoinSimple.algebraMap_gen ℚ ζ
      refine Subfield.mem_map.mpr ⟨g ^ i + (g ^ i)⁻¹, ?_, ?_⟩
      · rw [NumberField.mem_maximalRealSubfield_iff]
        intro φ
        have hpow : (φ g) ^ (2 * q) = 1 := by
          rw [← map_pow]
          have : g ^ (2 * q) = 1 := by
            apply Subtype.ext
            simp [hg, hζ.pow_eq_one]
          rw [this, map_one]
        have hnorm : ‖φ g ^ i‖ = 1 := by
          rw [norm_pow, Complex.norm_eq_one_of_pow_eq_one hpow (by omega), one_pow]
        rw [map_add, map_inv₀, map_pow, Complex.inv_eq_conj hnorm, star_add, Complex.star_def,
          Complex.conj_conj, add_comm]
      · rw [map_add, map_inv₀, map_pow, hgζ, hi, hlam]

open IntermediateField Real in
/-- RA-016 — (2.19): [ℚ(λ_q) : ℚ] = ½ φ(2q), for every q ≥ 3.
L:RA-016. Locus: §2.5, Theorem 2.10, (2.19), `B1-PUB.md` l. 642–655.
PDF prefix `e08954fc`. -/
theorem ra_016_degree (q : ℕ) (hq : 3 ≤ q) :
    (Module.finrank ℚ ℚ⟮(2 * Real.cos (π / q) : ℝ)⟯ : ℚ) = (Nat.totient (2 * q) : ℚ) / 2 := by
  exact ra_003_degree q hq

open IntermediateField Real in
/-- RA-016 — (2.20): [ℚ(λ_q) : ℚ] = 2 ⇔ q ∈ {4, 5, 6}, for every q ≥ 3.
L:RA-016. Locus: §2.5, Theorem 2.10, (2.20), `B1-PUB.md` l. 642–655.
PDF prefix `e08954fc`. -/
theorem ra_016_quadratic_iff (q : ℕ) (hq : 3 ≤ q) :
    Module.finrank ℚ ℚ⟮(2 * Real.cos (π / q) : ℝ)⟯ = 2 ↔ q ∈ ({4, 5, 6} : Finset ℕ) := by
  exact ra_aux_quadratic_iff q hq

open IntermediateField Real in
/-- RA-016 — (2.22): the degrees [ℚ(λ_q) : ℚ] at q = 3, …, 12.
L:RA-016. Locus: §2.5, Theorem 2.10, Verification, (2.22), `B1-PUB.md` l. 674–678.
PDF prefix `e08954fc`. -/
theorem ra_016_degree_list :
    [3, 4, 5, 6, 7, 8, 9, 10, 11, 12].map
        (fun q : ℕ => Module.finrank ℚ ℚ⟮(2 * Real.cos (π / q) : ℝ)⟯) =
      [1, 2, 2, 2, 3, 4, 3, 4, 5, 4] := by
  simp only [List.map_cons, List.map_nil]
  rw [ra_aux_lam_finrank_val 3 1 (by norm_num) (by decide),
    ra_aux_lam_finrank_val 4 2 (by norm_num) (by decide),
    ra_aux_lam_finrank_val 5 2 (by norm_num) (by decide),
    ra_aux_lam_finrank_val 6 2 (by norm_num) (by decide),
    ra_aux_lam_finrank_val 7 3 (by norm_num) (by decide),
    ra_aux_lam_finrank_val 8 4 (by norm_num) (by decide),
    ra_aux_lam_finrank_val 9 3 (by norm_num) (by decide),
    ra_aux_lam_finrank_val 10 4 (by norm_num) (by decide),
    ra_aux_lam_finrank_val 11 5 (by norm_num) (by decide),
    ra_aux_lam_finrank_val 12 4 (by norm_num) (by decide)]

open Real in
/-- RA-018 — Table 2.8, λ_q column: λ₄ = √2, λ₅ = φ, λ₆ = √3.
L:RA-018. Locus: §2.5, Proposition 2.11, Table 2.8, `B1-PUB.md` l. 680–695.
PDF prefix `e08954fc`. -/
theorem ra_018_parameters :
    2 * Real.cos (π / 4) = Real.sqrt 2 ∧ 2 * Real.cos (π / 5) = Real.goldenRatio ∧
      2 * Real.cos (π / 6) = Real.sqrt 3 := by
  exact ⟨ra_aux_lam4, ra_aux_lam5, ra_aux_lam6⟩

open IntermediateField Real in
/-- RA-018 — Table 2.8, trace field column: ℚ(√2), ℚ(√5), ℚ(√3).
L:RA-018. Locus: §2.5, Proposition 2.11, Table 2.8, `B1-PUB.md` l. 680–695.
PDF prefix `e08954fc`. -/
theorem ra_018_trace_fields :
    ℚ⟮(2 * Real.cos (π / 4) : ℝ)⟯ = ℚ⟮Real.sqrt 2⟯ ∧
      ℚ⟮(2 * Real.cos (π / 5) : ℝ)⟯ = ℚ⟮Real.sqrt 5⟯ ∧
      ℚ⟮(2 * Real.cos (π / 6) : ℝ)⟯ = ℚ⟮Real.sqrt 3⟯ := by
  refine ⟨by rw [ra_aux_lam4], by rw [ra_aux_lam5, ra_aux_tf5], by rw [ra_aux_lam6]⟩

open IntermediateField Real in
/-- RA-018 — Table 2.8, field disc. column: 8, 5, 12 (D fundamental, ℚ(λ_q) = ℚ(√D)).
L:RA-018. Locus: §2.5, Proposition 2.11, Table 2.8, `B1-PUB.md` l. 680–695; indexing
l. 286–287. PDF prefix `e08954fc`. -/
theorem ra_018_field_discs :
    (IsFundDisc 8 ∧ ℚ⟮(2 * Real.cos (π / 4) : ℝ)⟯ = ℚ⟮Real.sqrt 8⟯) ∧
      (IsFundDisc 5 ∧ ℚ⟮(2 * Real.cos (π / 5) : ℝ)⟯ = ℚ⟮Real.sqrt 5⟯) ∧
      (IsFundDisc 12 ∧ ℚ⟮(2 * Real.cos (π / 6) : ℝ)⟯ = ℚ⟮Real.sqrt 12⟯) := by
  refine ⟨⟨ra_aux_fd8, ?_⟩, ⟨ra_aux_fd5, by rw [ra_aux_lam5, ra_aux_tf5]⟩, ⟨ra_aux_fd12, ?_⟩⟩
  · rw [ra_aux_lam4, ra_aux_sqrt8, ra_aux_adjoin_two_mul]
  · rw [ra_aux_lam6, ra_aux_sqrt12, ra_aux_adjoin_two_mul]

open scoped MatrixGroups in
/-- RA-018 — Table 2.8, disc 8: X(1) traces t ≤ 40 are 6 (f = 2) and 34 (f = 12).
L:RA-018. Locus: §2.5, Proposition 2.11, Table 2.8, `B1-PUB.md` l. 680–695; (2.4),
l. 363–367. PDF prefix `e08954fc`. -/
theorem ra_018_traces_disc8 :
    (∀ tf ∈ [((6 : ℤ), (2 : ℤ)), (34, 12)],
      (∃ A : SL(2, ℤ), Matrix.trace (A : Matrix (Fin 2) (Fin 2) ℤ) = tf.1) ∧
        tf.1 ^ 2 - 4 = tf.2 ^ 2 * 8) ∧
      ∀ t : ℤ, 3 ≤ t → t ≤ 40 → (∃ f : ℤ, t ^ 2 - 4 = f ^ 2 * 8) → t = 6 ∨ t = 34 := by
  refine ⟨?_, ?_⟩
  · intro tf htf
    simp only [List.mem_cons, List.not_mem_nil, or_false] at htf
    rcases htf with rfl | rfl <;> exact ⟨ra_aux_sl_trace _, by norm_num⟩
  · intro t h3 h40 hf
    obtain ⟨n, a, rfl, hn, ha, h3', he⟩ := ra_aux_trace_nat 8 (by norm_num) t h3 h40
      (by simpa using hf)
    have key : ∀ n ≤ 40, ∀ a ≤ 40, 3 ≤ n → n ^ 2 = a ^ 2 * 8 + 4 → n = 6 ∨ n = 34 := by decide
    rcases key n hn a ha h3' he with rfl | rfl <;> norm_num

open scoped MatrixGroups in
/-- RA-018 — Table 2.8, disc 5: X(1) traces t ≤ 40 are 3 (f = 1), 7 (f = 3), 18 (f = 8).
L:RA-018. Locus: §2.5, Proposition 2.11, Table 2.8, `B1-PUB.md` l. 680–695; (2.4),
l. 363–367. PDF prefix `e08954fc`. -/
theorem ra_018_traces_disc5 :
    (∀ tf ∈ [((3 : ℤ), (1 : ℤ)), (7, 3), (18, 8)],
      (∃ A : SL(2, ℤ), Matrix.trace (A : Matrix (Fin 2) (Fin 2) ℤ) = tf.1) ∧
        tf.1 ^ 2 - 4 = tf.2 ^ 2 * 5) ∧
      ∀ t : ℤ, 3 ≤ t → t ≤ 40 → (∃ f : ℤ, t ^ 2 - 4 = f ^ 2 * 5) →
        t = 3 ∨ t = 7 ∨ t = 18 := by
  refine ⟨?_, ?_⟩
  · intro tf htf
    simp only [List.mem_cons, List.not_mem_nil, or_false] at htf
    rcases htf with rfl | rfl | rfl <;> exact ⟨ra_aux_sl_trace _, by norm_num⟩
  · intro t h3 h40 hf
    obtain ⟨n, a, rfl, hn, ha, h3', he⟩ := ra_aux_trace_nat 5 (by norm_num) t h3 h40
      (by simpa using hf)
    have key : ∀ n ≤ 40, ∀ a ≤ 40, 3 ≤ n → n ^ 2 = a ^ 2 * 5 + 4 →
        n = 3 ∨ n = 7 ∨ n = 18 := by decide
    rcases key n hn a ha h3' he with rfl | rfl | rfl <;> norm_num

open scoped MatrixGroups in
/-- RA-018 — Table 2.8, disc 12: X(1) traces t ≤ 40 are 4 (f = 1) and 14 (f = 4).
L:RA-018. Locus: §2.5, Proposition 2.11, Table 2.8, `B1-PUB.md` l. 680–695; (2.4),
l. 363–367. PDF prefix `e08954fc`. -/
theorem ra_018_traces_disc12 :
    (∀ tf ∈ [((4 : ℤ), (1 : ℤ)), (14, 4)],
      (∃ A : SL(2, ℤ), Matrix.trace (A : Matrix (Fin 2) (Fin 2) ℤ) = tf.1) ∧
        tf.1 ^ 2 - 4 = tf.2 ^ 2 * 12) ∧
      ∀ t : ℤ, 3 ≤ t → t ≤ 40 → (∃ f : ℤ, t ^ 2 - 4 = f ^ 2 * 12) → t = 4 ∨ t = 14 := by
  refine ⟨?_, ?_⟩
  · intro tf htf
    simp only [List.mem_cons, List.not_mem_nil, or_false] at htf
    rcases htf with rfl | rfl <;> exact ⟨ra_aux_sl_trace _, by norm_num⟩
  · intro t h3 h40 hf
    obtain ⟨n, a, rfl, hn, ha, h3', he⟩ := ra_aux_trace_nat 12 (by norm_num) t h3 h40
      (by simpa using hf)
    have key : ∀ n ≤ 40, ∀ a ≤ 40, 3 ≤ n → n ^ 2 = a ^ 2 * 12 + 4 → n = 4 ∨ n = 14 := by decide
    rcases key n hn a ha h3' he with rfl | rfl <;> norm_num

open Real in
/-- RA-018 — Table 2.8, λ_q = ε? column: ε₈ = 1 + √2 ≠ λ₄; ε₅ = φ = λ₅; ε₁₂ = 2 + √3 ≠ λ₆.
L:RA-018. Locus: §2.5, Proposition 2.11, Table 2.8, `B1-PUB.md` l. 680–695; ε_D,
l. 286–287. PDF prefix `e08954fc`. -/
theorem ra_018_fund_units :
    (IsFundUnit 8 2 1 ∧ ((2 : ℝ) + 1 * Real.sqrt 8) / 2 = 1 + Real.sqrt 2 ∧
        2 * Real.cos (π / 4) ≠ ((2 : ℝ) + 1 * Real.sqrt 8) / 2) ∧
      (IsFundUnit 5 1 1 ∧ ((1 : ℝ) + 1 * Real.sqrt 5) / 2 = Real.goldenRatio ∧
        2 * Real.cos (π / 5) = ((1 : ℝ) + 1 * Real.sqrt 5) / 2) ∧
      (IsFundUnit 12 4 1 ∧ ((4 : ℝ) + 1 * Real.sqrt 12) / 2 = 2 + Real.sqrt 3 ∧
        2 * Real.cos (π / 6) ≠ ((4 : ℝ) + 1 * Real.sqrt 12) / 2) := by
  exact ra_aux_fund_units

open IntermediateField Real in
/-- RA-018 — Table 2.8: N(λ₄) = −2, N(λ₅) = −1, N(λ₆) = −3 (field norm of ℚ(λ_q)/ℚ).
L:RA-018. Locus: §2.5, Proposition 2.11, Table 2.8, `B1-PUB.md` l. 680–695.
PDF prefix `e08954fc`. -/
theorem ra_018_norms :
    Algebra.norm ℚ (AdjoinSimple.gen ℚ (2 * Real.cos (π / 4))) = -2 ∧
      Algebra.norm ℚ (AdjoinSimple.gen ℚ (2 * Real.cos (π / 5))) = -1 ∧
      Algebra.norm ℚ (AdjoinSimple.gen ℚ (2 * Real.cos (π / 6))) = -3 := by
  exact ⟨ra_aux_norm4, ra_aux_norm5, ra_aux_norm6⟩

open IntermediateField Real in
/-- RA-018 — (2.23): |N(λ_q)| = |Φ_q(−1)| for 3 ≤ q ≤ 8, with values 1, 2, 1, 3, 1, 2.
L:RA-018. Locus: §2.5, Proposition 2.11, (2.23), `B1-PUB.md` l. 680–695.
PDF prefix `e08954fc`. -/
theorem ra_018_norm_cyclotomic :
    (∀ q : ℕ, 3 ≤ q → q ≤ 8 →
        |Algebra.norm ℚ (AdjoinSimple.gen ℚ (2 * Real.cos (π / q)))| =
          |Polynomial.eval (-1) (Polynomial.cyclotomic q ℚ)|) ∧
      [3, 4, 5, 6, 7, 8].map (fun q : ℕ => |Polynomial.eval (-1) (Polynomial.cyclotomic q ℚ)|) =
        [1, 2, 1, 3, 1, 2] := by
  refine ⟨?_, ?_⟩
  · intro q h3 h8
    interval_cases q <;> simp only [Nat.cast_ofNat]
    · rw [ra_aux_norm3, ra_aux_cyc3]
    · rw [ra_aux_norm4, ra_aux_cyc4]; norm_num
    · rw [ra_aux_norm5, ra_aux_cyc5]; norm_num
    · rw [ra_aux_norm6, ra_aux_cyc6]; norm_num
    · rw [ra_aux_norm7, ra_aux_cyc7]; norm_num
    · rw [ra_aux_norm8, ra_aux_cyc8]
  · simp only [List.map_cons, List.map_nil]
    rw [ra_aux_cyc3, ra_aux_cyc4, ra_aux_cyc5, ra_aux_cyc6, ra_aux_cyc7, ra_aux_cyc8]
    norm_num

open Real in
/-- RA-095a — (9.2): λ₅ = 2cos(π/5) = ½(1 + √5) = φ.
L:RA-095a. Locus: §9.1, (9.2), `B1-PUB.md` l. 3010. PDF prefix `e08954fc`. -/
theorem ra_095a_lambda5 :
    2 * Real.cos (π / 5) = (1 + Real.sqrt 5) / 2 ∧ (1 + Real.sqrt 5) / 2 = Real.goldenRatio := by
  refine ⟨?_, by rw [Real.goldenRatio]⟩
  rw [Real.cos_pi_div_five]; ring

/-- RA-095a — (9.3): det T = det A = 1 and T⁻¹AT = (1 1; 1 2), as printed.
L:RA-095a. Locus: §9.1, (9.3), `B1-PUB.md` l. 3022–3024. PDF prefix `e08954fc`. -/
theorem ra_095a_matrices :
    (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℤ).det = 1 ∧
      (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ).det = 1 ∧
      (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℤ)⁻¹ * !![2, 1; 1, 1] * !![1, 1; 0, 1] =
        !![1, 1; 1, 2] := by
  refine ⟨by simp [Matrix.det_fin_two_of], by simp [Matrix.det_fin_two_of], ?_⟩
  rw [Matrix.inv_def, Matrix.det_fin_two_of, Matrix.adjugate_fin_two_of]
  simp

open scoped MatrixGroups in
/-- RA-095a — the two matrices lie in one conjugacy class of PSL(2, ℤ) (SL(2, ℤ) up to sign).
L:RA-095a. Locus: §9.1, the class/trace sentence after (9.3), `B1-PUB.md` l. 3026–3027.
PDF prefix `e08954fc`. -/
theorem ra_095a_one_class :
    ∃ g : SL(2, ℤ),
      ((g⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) * !![2, 1; 1, 1] *
            (g : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 1; 1, 2] ∨
        ((g⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) * !![2, 1; 1, 1] *
            (g : Matrix (Fin 2) (Fin 2) ℤ) = -!![1, 1; 1, 2] := by
  let g : SL(2, ℤ) := ⟨!![1, 1; 0, 1], by simp [Matrix.det_fin_two_of]⟩
  refine ⟨g, Or.inl ?_⟩
  have hgc : (g : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 1; 0, 1] := rfl
  rw [Matrix.SpecialLinearGroup.coe_inv, hgc, Matrix.adjugate_fin_two_of]
  simp

/-- RA-095a — both have trace 3.
L:RA-095a. Locus: §9.1, the class/trace sentence after (9.3), `B1-PUB.md` l. 3026–3027.
PDF prefix `e08954fc`. -/
theorem ra_095a_traces :
    Matrix.trace (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ) = 3 ∧
      Matrix.trace (!![1, 1; 1, 2] : Matrix (Fin 2) (Fin 2) ℤ) = 3 := by
  refine ⟨?_, ?_⟩ <;> simp [Matrix.trace_fin_two_of]

/-- RA-095a — (9.4): fixed points c z² + (d − a) z − b = 0 of A = (2 1; 1 1) and of
T⁻¹AT = (1 1; 1 2), respectively.
L:RA-095a. Locus: §9.1, (9.4), `B1-PUB.md` l. 3029–3030. PDF prefix `e08954fc`. -/
theorem ra_095a_fixed_points :
    {z : ℝ | (1 : ℝ) * z ^ 2 + ((1 : ℝ) - 2) * z - 1 = 0} =
        {Real.goldenRatio, -Real.goldenRatio⁻¹} ∧
      {z : ℝ | (1 : ℝ) * z ^ 2 + ((2 : ℝ) - 1) * z - 1 = 0} =
        {(-1 + Real.sqrt 5) / 2, (-1 - Real.sqrt 5) / 2} := by
  have h5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  have hφ : Real.goldenRatio ≠ 0 := Real.goldenRatio_ne_zero
  have hinv : -Real.goldenRatio⁻¹ = (1 - Real.sqrt 5) / 2 := by
    rw [Real.inv_goldenRatio, Real.goldenConj]; ring
  refine ⟨?_, ?_⟩
  · ext z
    simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
    rw [hinv, Real.goldenRatio]
    constructor
    · intro h
      have : (z - (1 + Real.sqrt 5) / 2) * (z - (1 - Real.sqrt 5) / 2) = 0 := by
        linear_combination h + (-1 / 4 : ℝ) * h5
      rcases mul_eq_zero.mp this with h1 | h1
      · left; linarith
      · right; linarith
    · rintro (rfl | rfl) <;> linear_combination (1 / 4 : ℝ) * h5
  · ext z
    simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
    constructor
    · intro h
      have : (z - (-1 + Real.sqrt 5) / 2) * (z - (-1 - Real.sqrt 5) / 2) = 0 := by
        linear_combination h + (-1 / 4 : ℝ) * h5
      rcases mul_eq_zero.mp this with h1 | h1
      · left; linarith
      · right; linarith
    · rintro (rfl | rfl) <;> linear_combination (1 / 4 : ℝ) * h5

open IntermediateField Real in
/-- RA-096 — Thm 9.1: λ₅ = 2cos(π/5) is the fundamental unit ε₅ of ℚ(√5) (index 5), and
N(ε₅) = −1.
L:RA-096. Locus: §9.2, Theorem 9.1, (9.5)–(9.6), `B1-PUB.md` l. 3043–3090 (statement
l. 3045–3047); (9.5), l. 3037, with l. 3039–3041. PDF prefix `e08954fc`. -/
theorem ra_096_lambda5_fund_unit :
    IsFundDisc 5 ∧
      ∃ u v : ℤ, IsFundUnit 5 u v ∧
        2 * Real.cos (π / 5) = ((u : ℝ) + v * Real.sqrt 5) / 2 ∧
        Algebra.norm ℚ (AdjoinSimple.gen ℚ (((u : ℝ) + v * Real.sqrt 5) / 2)) = -1 := by
  refine ⟨ra_aux_fd5, 1, 1, ra_aux_fu5, ?_, ?_⟩
  · rw [ra_aux_lam5, Real.goldenRatio]; push_cast; ring
  · have hx : (((1 : ℤ) : ℝ) + ((1 : ℤ) : ℝ) * Real.sqrt 5) / 2 = 2 * Real.cos (π / 5) := by
      rw [ra_aux_lam5, Real.goldenRatio]; push_cast; ring
    have hi : IsIntegral ℚ ((((1 : ℤ) : ℝ) + ((1 : ℤ) : ℝ) * Real.sqrt 5) / 2) := by
      rw [hx]; have := ra_aux_int_lam 5 (by norm_num); simpa only [Nat.cast_ofNat] using this
    rw [ra_aux_norm_gen _ hi, hx, ra_aux_deg5, ra_aux_mp5]
    simp

open Real in
/-- RA-100 — Prop 9.7, first equivalence: λ_q is a unit ⇔ |Φ_q(−1)| = 1 (q ≥ 3).
L:RA-100. Locus: §9.3, Proposition 9.7, `B1-PUB.md` l. 3176–3190 (statement l. 3178–3184).
PDF prefix `e08954fc`. -/
theorem ra_100_unit_iff (q : ℕ) (hq : 3 ≤ q) :
    (IsIntegral ℤ (2 * Real.cos (π / q)) ∧ IsIntegral ℤ (2 * Real.cos (π / q))⁻¹) ↔
      |Polynomial.eval (-1) (Polynomial.cyclotomic q ℤ)| = 1 := by
  exact ra_aux_unit_iff q hq

/-- RA-100 — Prop 9.7, second equivalence: |Φ_q(−1)| = 1 ⇔ q is not 2p^k (q ≥ 3).
L:RA-100. Locus: §9.3, Proposition 9.7, `B1-PUB.md` l. 3178–3184. PDF prefix `e08954fc`. -/
theorem ra_100_phi_iff (q : ℕ) (hq : 3 ≤ q) :
    |Polynomial.eval (-1) (Polynomial.cyclotomic q ℤ)| = 1 ↔
      ¬ ∃ p k : ℕ, p.Prime ∧ 1 ≤ k ∧ q = 2 * p ^ k := by
  exact ra_aux_phi_iff q hq

/-- RA-100 — (9.18), first case: |Φ_q(−1)| = p when q = 2p^k, p prime, k ≥ 1.
L:RA-100. Locus: §9.3, Proposition 9.7, (9.18), `B1-PUB.md` l. 3178–3184.
PDF prefix `e08954fc`. -/
theorem ra_100_value_two_prime_pow (q p k : ℕ) (hq : 3 ≤ q) (hp : p.Prime) (hk : 1 ≤ k)
    (hqpk : q = 2 * p ^ k) :
    |Polynomial.eval (-1) (Polynomial.cyclotomic q ℤ)| = p := by
  rw [ra_aux_cyc_val_tpp q p k hp hk hqpk]
  simp

/-- RA-100 — (9.18), second case: |Φ_q(−1)| = 1 otherwise.
L:RA-100. Locus: §9.3, Proposition 9.7, (9.18), `B1-PUB.md` l. 3178–3184.
PDF prefix `e08954fc`. -/
theorem ra_100_value_other (q : ℕ) (hq : 3 ≤ q)
    (h : ¬ ∃ p k : ℕ, p.Prime ∧ 1 ≤ k ∧ q = 2 * p ^ k) :
    |Polynomial.eval (-1) (Polynomial.cyclotomic q ℤ)| = 1 := by
  rw [ra_aux_cyc_val_other q hq h]
  norm_num

open Real in
/-- RA-100 — (9.19): 4 = 2·2¹, 6 = 2·3¹, 5 ≠ 2p^k, so among q = 4, 5, 6 only λ₅ is a unit.
L:RA-100. Locus: §9.3, Proposition 9.7, (9.19), `B1-PUB.md` l. 3178–3184.
PDF prefix `e08954fc`. -/
theorem ra_100_three_groups :
    (4 = 2 * 2 ^ 1 ∧ Nat.Prime 2) ∧ (6 = 2 * 3 ^ 1 ∧ Nat.Prime 3) ∧
      (¬ ∃ p k : ℕ, p.Prime ∧ 1 ≤ k ∧ 5 = 2 * p ^ k) ∧
      ∀ q ∈ ({4, 5, 6} : Finset ℕ),
        ((IsIntegral ℤ (2 * Real.cos (π / q)) ∧ IsIntegral ℤ (2 * Real.cos (π / q))⁻¹) ↔
          q = 5) := by
  refine ⟨⟨by norm_num, Nat.prime_two⟩, ⟨by norm_num, Nat.prime_three⟩, ?_, ?_⟩
  · rintro ⟨p, k, -, -, h⟩
    omega
  · intro q hq
    have h3 : 3 ≤ q := by simp at hq; omega
    have h30 : q ≤ 30 := by simp at hq; omega
    rw [ra_aux_unit_iff' q h3 h30]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hq
    rcases hq with rfl | rfl | rfl <;> decide

open Real in
/-- RA-100 — the printed lists on 3 ≤ q ≤ 30: the non-units (each 2p^k) and the even units.
L:RA-100. Locus: §9.3, Proposition 9.7, Verification, `B1-PUB.md` l. 3187–3190.
PDF prefix `e08954fc`. -/
theorem ra_100_to_thirty :
    {q : ℕ | 3 ≤ q ∧ q ≤ 30 ∧
        ¬ (IsIntegral ℤ (2 * Real.cos (π / q)) ∧ IsIntegral ℤ (2 * Real.cos (π / q))⁻¹)} =
        {4, 6, 8, 10, 14, 16, 18, 22, 26} ∧
      {q : ℕ | 3 ≤ q ∧ q ≤ 30 ∧ Even q ∧
        (IsIntegral ℤ (2 * Real.cos (π / q)) ∧ IsIntegral ℤ (2 * Real.cos (π / q))⁻¹)} =
        {12, 20, 24, 28, 30} ∧
      ∀ q ∈ ({4, 6, 8, 10, 14, 16, 18, 22, 26} : Finset ℕ),
        ∃ p k : ℕ, p.Prime ∧ 1 ≤ k ∧ q = 2 * p ^ k := by
  refine ⟨?_, ?_, ?_⟩
  · ext q
    simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
    constructor
    · rintro ⟨h3, h30, h⟩
      rw [ra_aux_unit_iff' q h3 h30, not_not] at h
      interval_cases q <;> revert h <;> decide
    · intro h
      have h3 : 3 ≤ q := by omega
      refine ⟨h3, by omega, ?_⟩
      rw [ra_aux_unit_iff' q h3 (by omega), not_not]
      rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide
  · ext q
    simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
    constructor
    · rintro ⟨h3, h30, he, h⟩
      rw [ra_aux_unit_iff' q h3 h30] at h
      interval_cases q <;> revert h he <;> decide
    · intro h
      have h3 : 3 ≤ q := by omega
      refine ⟨h3, by omega, ?_, ?_⟩
      · rcases h with rfl | rfl | rfl | rfl | rfl <;> decide
      · rw [ra_aux_unit_iff' q h3 (by omega)]
        rcases h with rfl | rfl | rfl | rfl | rfl <;> decide
  · intro q hq
    have h3 : 3 ≤ q := by simp at hq; omega
    have h30 : q ≤ 30 := by simp at hq; omega
    exact (ra_aux_tpp_table q h3 h30).mpr hq

open IntermediateField Real in
/-- RA-101a — (9.20): {q ≥ 3 : deg_ℚ ℚ(λ_q) = 2} = {4, 5, 6}.
L:RA-101a. Locus: §9.4, (9.20), `B1-PUB.md` l. 3197. PDF prefix `e08954fc`. -/
theorem ra_101a_quadratic_set :
    {q : ℕ | 3 ≤ q ∧ Module.finrank ℚ ℚ⟮(2 * Real.cos (π / q) : ℝ)⟯ = 2} = {4, 5, 6} := by
  ext q
  simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · rintro ⟨h3, h⟩
    have := (ra_aux_quadratic_iff q h3).mp h
    simpa using this
  · intro h
    have h3 : 3 ≤ q := by omega
    refine ⟨h3, (ra_aux_quadratic_iff q h3).mpr ?_⟩
    simpa using h

open Real in
/-- RA-101a — the λ_q row.
L:RA-101a. Locus: §9.4, the table, `B1-PUB.md` l. 3204–3206. PDF prefix `e08954fc`. -/
theorem ra_101a_parameters :
    2 * Real.cos (π / 4) = Real.sqrt 2 ∧ 2 * Real.cos (π / 5) = Real.goldenRatio ∧
      2 * Real.cos (π / 6) = Real.sqrt 3 := by
  exact ⟨ra_aux_lam4, ra_aux_lam5, ra_aux_lam6⟩

open Polynomial Real in
/-- RA-101a — the minimal polynomial row: x² − 2, x² − x − 1, x² − 3.
L:RA-101a. Locus: §9.4, the table, `B1-PUB.md` l. 3204–3213. PDF prefix `e08954fc`. -/
theorem ra_101a_minpolys :
    minpoly ℚ (2 * Real.cos (π / 4)) = X ^ 2 - 2 ∧
      minpoly ℚ (2 * Real.cos (π / 5)) = X ^ 2 - X - 1 ∧
      minpoly ℚ (2 * Real.cos (π / 6)) = X ^ 2 - 3 := by
  exact ⟨ra_aux_mp4, ra_aux_mp5, ra_aux_mp6⟩

open IntermediateField Real in
/-- RA-101a — the trace field row: ℚ(√2), ℚ(√5), ℚ(√3).
L:RA-101a. Locus: §9.4, the table, `B1-PUB.md` l. 3204–3213. PDF prefix `e08954fc`. -/
theorem ra_101a_trace_fields :
    ℚ⟮(2 * Real.cos (π / 4) : ℝ)⟯ = ℚ⟮Real.sqrt 2⟯ ∧
      ℚ⟮(2 * Real.cos (π / 5) : ℝ)⟯ = ℚ⟮Real.sqrt 5⟯ ∧
      ℚ⟮(2 * Real.cos (π / 6) : ℝ)⟯ = ℚ⟮Real.sqrt 3⟯ := by
  exact ra_018_trace_fields

open IntermediateField Real in
/-- RA-101a — the field discriminant row: 8, 5, 12.
L:RA-101a. Locus: §9.4, the table, `B1-PUB.md` l. 3204–3213; indexing l. 286–287.
PDF prefix `e08954fc`. -/
theorem ra_101a_field_discs :
    (IsFundDisc 8 ∧ ℚ⟮(2 * Real.cos (π / 4) : ℝ)⟯ = ℚ⟮Real.sqrt 8⟯) ∧
      (IsFundDisc 5 ∧ ℚ⟮(2 * Real.cos (π / 5) : ℝ)⟯ = ℚ⟮Real.sqrt 5⟯) ∧
      (IsFundDisc 12 ∧ ℚ⟮(2 * Real.cos (π / 6) : ℝ)⟯ = ℚ⟮Real.sqrt 12⟯) := by
  exact ra_018_field_discs

open IntermediateField Real in
/-- RA-101a — the norm row: N(λ_q) = −2, −1, −3, each equal to ±Φ_q(−1).
L:RA-101a. Locus: §9.4, the table, `B1-PUB.md` l. 3204–3213. PDF prefix `e08954fc`. -/
theorem ra_101a_norms :
    (Algebra.norm ℚ (AdjoinSimple.gen ℚ (2 * Real.cos (π / 4))) = -2 ∧
        ((-2 : ℚ) = Polynomial.eval (-1) (Polynomial.cyclotomic 4 ℚ) ∨
          (-2 : ℚ) = -Polynomial.eval (-1) (Polynomial.cyclotomic 4 ℚ))) ∧
      (Algebra.norm ℚ (AdjoinSimple.gen ℚ (2 * Real.cos (π / 5))) = -1 ∧
        ((-1 : ℚ) = Polynomial.eval (-1) (Polynomial.cyclotomic 5 ℚ) ∨
          (-1 : ℚ) = -Polynomial.eval (-1) (Polynomial.cyclotomic 5 ℚ))) ∧
      (Algebra.norm ℚ (AdjoinSimple.gen ℚ (2 * Real.cos (π / 6))) = -3 ∧
        ((-3 : ℚ) = Polynomial.eval (-1) (Polynomial.cyclotomic 6 ℚ) ∨
          (-3 : ℚ) = -Polynomial.eval (-1) (Polynomial.cyclotomic 6 ℚ))) := by
  refine ⟨⟨ra_aux_norm4, Or.inr ?_⟩, ⟨ra_aux_norm5, Or.inr ?_⟩, ⟨ra_aux_norm6, Or.inr ?_⟩⟩
  · rw [ra_aux_cyc4]
  · rw [ra_aux_cyc5]
  · rw [ra_aux_cyc6]

open Real in
/-- RA-101a — the unit row: λ₄ no, λ₅ yes, λ₆ no (a unit: λ and λ⁻¹ algebraic integers).
L:RA-101a. Locus: §9.4, the table, `B1-PUB.md` l. 3204–3213. PDF prefix `e08954fc`. -/
theorem ra_101a_units :
    ¬ (IsIntegral ℤ (2 * Real.cos (π / 4)) ∧ IsIntegral ℤ (2 * Real.cos (π / 4))⁻¹) ∧
      (IsIntegral ℤ (2 * Real.cos (π / 5)) ∧ IsIntegral ℤ (2 * Real.cos (π / 5))⁻¹) ∧
      ¬ (IsIntegral ℤ (2 * Real.cos (π / 6)) ∧ IsIntegral ℤ (2 * Real.cos (π / 6))⁻¹) := by
  exact ra_aux_units

open Real in
/-- RA-101a — the λ_q = ε? row: ε₈ = 1 + √2 ≠ λ₄; ε₅ = φ = λ₅; ε₁₂ = 2 + √3 ≠ λ₆.
L:RA-101a. Locus: §9.4, the table, `B1-PUB.md` l. 3204–3213; ε_D, l. 286–287.
PDF prefix `e08954fc`. -/
theorem ra_101a_fund_units :
    (IsFundUnit 8 2 1 ∧ ((2 : ℝ) + 1 * Real.sqrt 8) / 2 = 1 + Real.sqrt 2 ∧
        2 * Real.cos (π / 4) ≠ ((2 : ℝ) + 1 * Real.sqrt 8) / 2) ∧
      (IsFundUnit 5 1 1 ∧ ((1 : ℝ) + 1 * Real.sqrt 5) / 2 = Real.goldenRatio ∧
        2 * Real.cos (π / 5) = ((1 : ℝ) + 1 * Real.sqrt 5) / 2) ∧
      (IsFundUnit 12 4 1 ∧ ((4 : ℝ) + 1 * Real.sqrt 12) / 2 = 2 + Real.sqrt 3 ∧
        2 * Real.cos (π / 6) ≠ ((4 : ℝ) + 1 * Real.sqrt 12) / 2) := by
  exact ra_aux_fund_units

open Real in
/-- RA-101a — the λ_q² ∈ ℚ row: λ₄² = 2 and λ₆² = 3 rational; λ₅² = φ + 1 irrational.
L:RA-101a. Locus: §9.4, the table, `B1-PUB.md` l. 3204–3213. PDF prefix `e08954fc`. -/
theorem ra_101a_squares :
    (2 * Real.cos (π / 4)) ^ 2 = 2 ∧
      ((2 * Real.cos (π / 5)) ^ 2 = Real.goldenRatio + 1 ∧
        Irrational ((2 * Real.cos (π / 5)) ^ 2)) ∧
      (2 * Real.cos (π / 6)) ^ 2 = 3 := by
  exact ra_aux_squares

end RootAtlas.Cyclotomic
