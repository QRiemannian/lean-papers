import Mathlib

/-!
# RootAtlas.QuadInt — Challenge (leg L:RA-078)

"The Root Atlas of the Modular Neighborhood", Proposition 7.8 (a), (b), (7.19)–(7.21),
`B1-PUB.md` l. 2419–2437; served pdf sha256 prefix `e08954fc`. Statements from
`specs/RA-078.md` §5 (V1-GREEN 2026-11-23T11:56:11Z).

Conventions (spec §3, kept exactly):
* "Trace t is reciprocal" is `IsReciprocalTrace t`: some `M : SL(2, ℤ)` of trace `t` or `-t`
  whose image in `PSL(2, ℤ)` = `Matrix.ProjectiveSpecialLinearGroup (Fin 2) ℤ`, taken through
  `QuotientGroup.mk`, is conjugate in `PSL(2, ℤ)` to its own inverse (traces up to sign,
  l. 280–282; reciprocal classes, l. 2209–2211).
* (7.20) is an exact identity of matrices in `SL(2, ℤ)`, with `ModularGroup.S` = (7.1)'s S.
* N(ε) is read on the maximal order of ℚ(√d), d the squarefree part of t² − 4
  (`t ^ 2 - 4 = f ^ 2 * d`, `Squarefree d`): its units are (x + y√d)/2 with x² − d y² = ±4
  (`IsUnitPair`), ε = (u + v√d)/2 the fundamental unit (`IsFundUnit`), N(ε) = (u² − d v²)/4.
-/

open Matrix MatrixGroups

namespace RootAtlas.QuadInt

/-- §7.1 (l. 2209–2211) with traces up to sign (l. 280–282): "trace t is reciprocal" — some
element of PSL(2,ℤ) of trace ±t is conjugate in PSL(2,ℤ) to its own inverse.
Existential reading as at Thm 7.4, `B1-PUB.md` l. 2320. -/
def IsReciprocalTrace (t : ℤ) : Prop :=
  ∃ M : SL(2, ℤ),
    ((M : Matrix (Fin 2) (Fin 2) ℤ).trace = t ∨ (M : Matrix (Fin 2) (Fin 2) ℤ).trace = -t) ∧
      IsConj (QuotientGroup.mk M : PSL(2, ℤ)) (QuotientGroup.mk M)⁻¹

/-- (x + y√d)/2 has norm ±1, i.e. x² − d y² = ±4 (units of the maximal order, d squarefree).
Defining locus: §1.5 `B1-PUB.md` l. 286–287; the coordinate form of (7.21), l. 2433–2434. -/
def IsUnitPair (d x y : ℤ) : Prop :=
  x ^ 2 - d * y ^ 2 = 4 ∨ x ^ 2 - d * y ^ 2 = -4

/-- ε = (u + v√d)/2 is the fundamental unit: a unit > 1 generating the units up to sign.
Defining locus: Prop 7.8 `B1-PUB.md` l. 2420; §1.5 l. 286–287. -/
def IsFundUnit (d u v : ℤ) : Prop :=
  IsUnitPair d u v ∧ 1 < ((u : ℝ) + v * Real.sqrt d) / 2 ∧
    ∀ x y : ℤ, IsUnitPair d x y → ∃ k : ℤ,
      ((x : ℝ) + y * Real.sqrt d) / 2 = (((u : ℝ) + v * Real.sqrt d) / 2) ^ k ∨
      ((x : ℝ) + y * Real.sqrt d) / 2 = -(((u : ℝ) + v * Real.sqrt d) / 2) ^ k

/-!
## Proof helpers (Solution only; not statements)

`ra_aux_sym` / `ra_aux_recip`: a symmetric `!![a, b; b, c]` of determinant 1 is inverted by
`ModularGroup.S` ((7.3)), hence its trace is reciprocal. `ra_aux_recip_of_sum`: the (7.12) step —
t² − 4 a sum of two squares gives such a symmetric matrix of trace t. `ra_aux_no_neg4` and
`ra_aux_gen`: the descent by μ = (t + f√d)/2 (norm +1); `ra_aux_par`: the parity that keeps the
descended pair integral.
-/

private lemma ra_aux_sym (a b c : ℤ) (h : a * c - b * b = 1) :
    ∃ M : SL(2, ℤ), (M : Matrix (Fin 2) (Fin 2) ℤ) = !![a, b; b, c] ∧
      ModularGroup.S * M * ModularGroup.S⁻¹ = M⁻¹ := by
  obtain ⟨M, hM⟩ : ∃ M : SL(2, ℤ), (M : Matrix (Fin 2) (Fin 2) ℤ) = !![a, b; b, c] :=
    ⟨⟨!![a, b; b, c], by rw [Matrix.det_fin_two_of]; linarith⟩, rfl⟩
  refine ⟨M, hM, ?_⟩
  ext i j
  rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mul,
    Matrix.SpecialLinearGroup.coe_inv, Matrix.SpecialLinearGroup.coe_inv, hM, ModularGroup.coe_S,
    Matrix.adjugate_fin_two_of, Matrix.adjugate_fin_two_of]
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

private lemma ra_aux_recip (a b c : ℤ) (h : a * c - b * b = 1) : IsReciprocalTrace (a + c) := by
  obtain ⟨M, hM, hS⟩ := ra_aux_sym a b c h
  refine ⟨M, Or.inl (by rw [hM, Matrix.trace_fin_two_of]), ?_⟩
  refine isConj_iff.mpr ⟨(QuotientGroup.mk ModularGroup.S : PSL(2, ℤ)), ?_⟩
  rw [← QuotientGroup.mk_inv, ← QuotientGroup.mk_mul, ← QuotientGroup.mk_mul, hS,
    QuotientGroup.mk_inv]

private lemma ra_aux_recip_of_sum (t A B : ℤ) (h : t ^ 2 - 4 = A ^ 2 + B ^ 2) :
    IsReciprocalTrace t := by
  have key : ∃ s b : ℤ, t ^ 2 - 4 = s ^ 2 + (2 * b) ^ 2 ∧ t + s = 2 * ((t + s) / 2) := by
    obtain ⟨a, ha | ha⟩ := Int.even_or_odd' A <;> obtain ⟨b, hb | hb⟩ := Int.even_or_odd' B <;>
      obtain ⟨c, hc | hc⟩ := Int.even_or_odd' t <;> subst ha hb hc <;>
      first
      | exact ⟨2 * a, b, by linear_combination h, by omega⟩
      | exact ⟨2 * a + 1, b, by linear_combination h, by omega⟩
      | exact ⟨2 * b, a, by linear_combination h, by omega⟩
      | exact ⟨2 * b + 1, a, by linear_combination h, by omega⟩
      | (exfalso; ring_nf at h; omega)
  obtain ⟨s, b, hsb, hα⟩ := key
  set α := (t + s) / 2
  have hdet : α * (t - α) - b * b = 1 := by
    have : 4 * (α * (t - α) - b * b) = 4 := by
      linear_combination hsb + (s + 2 * α - t) * hα
    linarith
  have := ra_aux_recip α b (t - α) hdet
  rwa [add_sub_cancel] at this

private lemma ra_aux_par (d x y : ℤ) (hd : d % 2 = 1)
    (h : x ^ 2 - d * y ^ 2 = -4 ∨ x ^ 2 - d * y ^ 2 = 4) : 2 ∣ x - y := by
  obtain ⟨m, rfl⟩ : ∃ m, d = 2 * m + 1 := ⟨d / 2, by omega⟩
  have key : ((x - y : ℤ) : ZMod 2) = 0 := by
    rcases h with h | h <;>
    · have h2 := congrArg (Int.cast : ℤ → ZMod 2) h
      push_cast at h2 ⊢
      generalize (x : ZMod 2) = a at h2 ⊢
      generalize (y : ZMod 2) = b at h2 ⊢
      generalize (m : ZMod 2) = c at h2 ⊢
      revert a b c; decide
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).mp key

private lemma ra_aux_sqf (p q : ℕ) (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q) :
    Squarefree ((p * q : ℕ) : ℤ) :=
  Int.squarefree_natCast.mpr ((Nat.squarefree_mul ((Nat.coprime_primes hp hq).mpr hpq)).mpr
    ⟨hp.prime.squarefree, hq.prime.squarefree⟩)

private lemma ra_aux_no_neg4 (d t f : ℤ) (htf : t ^ 2 - d * f ^ 2 = 4) (ht : 3 ≤ t)
    (hf : 0 ≤ f) (hgap : f ^ 2 < t - 2)
    (hpar : ∀ x y : ℤ, x ^ 2 - d * y ^ 2 = -4 → 2 ∣ x * t - d * y * f ∧ 2 ∣ y * t - x * f) :
    ¬ ∃ x y : ℤ, x ^ 2 - d * y ^ 2 = -4 := by
  rintro ⟨x, y, h⟩
  suffices H : ∀ n : ℕ, ∀ x y : ℤ, y.natAbs = n → x ^ 2 - d * y ^ 2 ≠ -4 from H _ x y rfl h
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro x y hn h
  set x₀ := |x| with hx₀
  set y₀ := |y| with hy₀
  have hx0 : 0 ≤ x₀ := abs_nonneg x
  have h0 : x₀ ^ 2 - d * y₀ ^ 2 = -4 := by rw [hx₀, hy₀, sq_abs, sq_abs]; exact h
  have hy0 : 0 ≤ y₀ := abs_nonneg y
  have hy1 : 1 ≤ y₀ := by
    by_contra hc
    have hz : y₀ = 0 := by omega
    rw [hz] at h0; nlinarith
  obtain ⟨⟨X, hX⟩, ⟨Y, hY⟩⟩ := hpar x₀ y₀ h0
  have hN : X ^ 2 - d * Y ^ 2 = -4 := by
    have : (2 * X) ^ 2 - d * (2 * Y) ^ 2 = -16 := by
      rw [← hX, ← hY]; linear_combination (t ^ 2 - d * f ^ 2) * h0 + (-4) * htf
    linarith
  have hsq : (x₀ * f) ^ 2 = y₀ ^ 2 * (t ^ 2 - 4) - 4 * f ^ 2 := by
    linear_combination f ^ 2 * h0 - y₀ ^ 2 * htf
  have hxf : 0 ≤ x₀ * f := mul_nonneg hx0 hf
  have hup : y₀ * (t - 2) < x₀ * f := by
    by_contra hc; rw [not_lt] at hc
    have := mul_self_le_mul_self hxf hc
    nlinarith
  have hlo : x₀ * f < y₀ * (t + 2) := by
    by_contra hc; rw [not_lt] at hc
    have := mul_self_le_mul_self (by nlinarith) hc
    nlinarith
  have hlt : Y.natAbs < n := by
    have h1 : -2 * y₀ < 2 * Y := by rw [← hY]; nlinarith
    have h2 : 2 * Y < 2 * y₀ := by rw [← hY]; nlinarith
    rw [hy₀] at h1 h2
    have := abs_nonneg y
    rcases abs_cases y with ⟨ha, _⟩ | ⟨ha, _⟩ <;> rw [ha] at h1 h2 <;> omega
  exact ih _ hlt X Y rfl hN

private lemma ra_aux_gen (d t f : ℤ) (hd : 0 < d) (htf : t ^ 2 - d * f ^ 2 = 4) (ht : 3 ≤ t)
    (hf : 0 ≤ f) (hgap : f ^ 2 < t + 2)
    (hpar : ∀ x y : ℤ, x ^ 2 - d * y ^ 2 = 4 → 2 ∣ x * t - d * y * f ∧ 2 ∣ y * t - x * f ∧
      2 ∣ x * t + d * y * f ∧ 2 ∣ x * f + y * t) :
    ∀ x y : ℤ, x ^ 2 - d * y ^ 2 = 4 → ∃ k : ℤ,
      ((x : ℝ) + y * Real.sqrt d) / 2 = (((t : ℝ) + f * Real.sqrt d) / 2) ^ k ∨
      ((x : ℝ) + y * Real.sqrt d) / 2 = -(((t : ℝ) + f * Real.sqrt d) / 2) ^ k := by
  set s := Real.sqrt d with hs_def
  have hs : s * s = (d : ℝ) := Real.mul_self_sqrt (by exact_mod_cast hd.le)
  have hs0 : 0 ≤ s := Real.sqrt_nonneg _
  have htfR : (t : ℝ) ^ 2 - d * f ^ 2 = 4 := by exact_mod_cast htf
  set μ : ℝ := ((t : ℝ) + f * s) / 2 with hμ
  have hμ0 : μ ≠ 0 := by
    have : (3 : ℝ) ≤ t := by exact_mod_cast ht
    have : (0 : ℝ) ≤ f := by exact_mod_cast hf
    rw [hμ]; positivity
  -- multiplication by μ in coordinates
  have hmul : ∀ x y X Y : ℤ, 2 * X = x * t + d * y * f → 2 * Y = x * f + y * t →
      ((x : ℝ) + y * s) / 2 * μ = ((X : ℝ) + Y * s) / 2 := by
    intro x y X Y hX hY
    have hXR : (2 : ℝ) * X = x * t + d * y * f := by exact_mod_cast hX
    have hYR : (2 : ℝ) * Y = x * f + y * t := by exact_mod_cast hY
    rw [hμ]
    linear_combination (y * f / 4) * hs - (1 / 4) * hXR - (s / 4) * hYR
  have hdiv : ∀ x y X Y : ℤ, 2 * X = x * t - d * y * f → 2 * Y = y * t - x * f →
      ((X : ℝ) + Y * s) / 2 * μ = ((x : ℝ) + y * s) / 2 := by
    intro x y X Y hX hY
    have hXR : (2 : ℝ) * X = x * t - d * y * f := by exact_mod_cast hX
    have hYR : (2 : ℝ) * Y = y * t - x * f := by exact_mod_cast hY
    rw [hμ]
    linear_combination ((s * f + t) / 8) * hXR + ((s * t + s ^ 2 * f) / 8) * hYR +
      ((f * y * t - x * f ^ 2) / 8) * hs + ((x + y * s) / 8) * htfR
  -- the descent, by strong induction on |y|
  suffices H : ∀ n : ℕ, ∀ x y : ℤ, y.natAbs = n → x ^ 2 - d * y ^ 2 = 4 → ∃ k : ℤ,
      ((x : ℝ) + y * s) / 2 = μ ^ k ∨ ((x : ℝ) + y * s) / 2 = -μ ^ k from
    fun x y h => H _ x y rfl h
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  have main : ∀ x y : ℤ, y.natAbs = n → 0 ≤ x → x ^ 2 - d * y ^ 2 = 4 → ∃ k : ℤ,
      ((x : ℝ) + y * s) / 2 = μ ^ k ∨ ((x : ℝ) + y * s) / 2 = -μ ^ k := by
    intro x y hn hx h
    have hsq : (x * f) ^ 2 = y ^ 2 * (t ^ 2 - 4) + 4 * f ^ 2 := by
      linear_combination f ^ 2 * h - y ^ 2 * htf
    have hxf : 0 ≤ x * f := mul_nonneg hx hf
    rcases lt_trichotomy y 0 with hy | hy | hy
    · -- y < 0: multiply by μ
      obtain ⟨-, -, ⟨X, hX⟩, ⟨Y, hY⟩⟩ := hpar x y h
      have hN : X ^ 2 - d * Y ^ 2 = 4 := by
        have : (2 * X) ^ 2 - d * (2 * Y) ^ 2 = 16 := by
          rw [← hX, ← hY]; linear_combination (t ^ 2 - d * f ^ 2) * h + 4 * htf
        linarith
      have hup : -y * (t - 2) < x * f := by
        by_contra hc; rw [not_lt] at hc
        have := mul_self_le_mul_self hxf hc
        nlinarith
      have hlo : x * f < -y * (t + 2) := by
        by_contra hc; rw [not_lt] at hc
        have := mul_self_le_mul_self (by nlinarith) hc
        have hy2 : 1 ≤ y ^ 2 := by nlinarith
        have h3 : (t + 2) * 1 ≤ (t + 2) * y ^ 2 := mul_le_mul_of_nonneg_left hy2 (by linarith)
        nlinarith
      have hlt : Y.natAbs < n := by
        have h1 : 2 * y < 2 * Y := by rw [← hY]; nlinarith
        have h2 : 2 * Y < -2 * y := by rw [← hY]; nlinarith
        omega
      obtain ⟨k, hk⟩ := ih _ hlt X Y rfl hN
      have e := hmul x y X Y (by linarith) (by linarith)
      refine ⟨k - 1, ?_⟩
      rw [zpow_sub_one₀ hμ0]
      rcases hk with hk | hk
      · left; rw [← hk, ← e]; field_simp
      · right; rw [← neg_mul, ← hk, ← e]; field_simp
    · -- y = 0
      subst hy
      have hx2 : x = 2 := by nlinarith
      refine ⟨0, Or.inl ?_⟩
      rw [hx2]; norm_num
    · -- y > 0: divide by μ
      obtain ⟨⟨X, hX⟩, ⟨Y, hY⟩, -, -⟩ := hpar x y h
      have hN : X ^ 2 - d * Y ^ 2 = 4 := by
        have : (2 * X) ^ 2 - d * (2 * Y) ^ 2 = 16 := by
          rw [← hX, ← hY]; linear_combination (t ^ 2 - d * f ^ 2) * h + 4 * htf
        linarith
      have hup : y * (t - 2) < x * f := by
        by_contra hc; rw [not_lt] at hc
        have := mul_self_le_mul_self hxf hc
        nlinarith
      have hlo : x * f < y * (t + 2) := by
        by_contra hc; rw [not_lt] at hc
        have := mul_self_le_mul_self (by nlinarith) hc
        have hy2 : 1 ≤ y ^ 2 := by nlinarith
        have h3 : (t + 2) * 1 ≤ (t + 2) * y ^ 2 := mul_le_mul_of_nonneg_left hy2 (by linarith)
        nlinarith
      have hlt : Y.natAbs < n := by
        have h1 : -2 * y < 2 * Y := by rw [← hY]; nlinarith
        have h2 : 2 * Y < 2 * y := by rw [← hY]; nlinarith
        omega
      obtain ⟨k, hk⟩ := ih _ hlt X Y rfl hN
      have e := hdiv x y X Y (by linarith) (by linarith)
      refine ⟨k + 1, ?_⟩
      rw [zpow_add_one₀ hμ0]
      rcases hk with hk | hk
      · left; rw [← e, hk]
      · right; rw [← e, hk, neg_mul]
  intro x y hn h
  rcases le_or_gt 0 x with hx | hx
  · exact main x y hn hx h
  · obtain ⟨k, hk⟩ := main (-x) (-y) (by rw [Int.natAbs_neg, hn]) (by linarith)
      (by linear_combination h)
    refine ⟨k, ?_⟩
    push_cast at hk
    rcases hk with hk | hk
    · right; linarith
    · left; linarith


private lemma ra_aux_no221 : ¬ ∃ x y : ℤ, x ^ 2 - 221 * y ^ 2 = -4 :=
  ra_aux_no_neg4 221 15 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (fun x y h => by have := ra_aux_par 221 x y (by norm_num) (Or.inl h); omega)

private lemma ra_aux_no1517 : ¬ ∃ x y : ℤ, x ^ 2 - 1517 * y ^ 2 = -4 :=
  ra_aux_no_neg4 1517 39 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (fun x y h => by have := ra_aux_par 1517 x y (by norm_num) (Or.inl h); omega)

private lemma ra_aux_no205 : ¬ ∃ x y : ℤ, x ^ 2 - 205 * y ^ 2 = -4 :=
  ra_aux_no_neg4 205 43 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (fun x y h => by have := ra_aux_par 205 x y (by norm_num) (Or.inl h); omega)

private lemma ra_aux_fund221 : IsFundUnit 221 15 1 := by
  refine ⟨Or.inl (by norm_num), ?_, ?_⟩
  · have := Real.sqrt_nonneg ((221 : ℤ) : ℝ)
    push_cast at this ⊢
    linarith
  · intro x y hxy
    rcases hxy with h | h
    · exact ra_aux_gen 221 15 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
        (by norm_num)
        (fun x y h => by have := ra_aux_par 221 x y (by norm_num) (Or.inr h); omega) x y h
    · exact absurd ⟨x, y, h⟩ ra_aux_no221

private lemma ra_aux_sqf221 : Squarefree (221 : ℤ) := by
  have := ra_aux_sqf 13 17 (by norm_num) (by norm_num) (by norm_num)
  norm_num at this
  exact this

private lemma ra_aux_sqf1517 : Squarefree (1517 : ℤ) := by
  have := ra_aux_sqf 37 41 (by norm_num) (by norm_num) (by norm_num)
  norm_num at this
  exact this

private lemma ra_aux_sqf205 : Squarefree (205 : ℤ) := by
  have := ra_aux_sqf 5 41 (by norm_num) (by norm_num) (by norm_num)
  norm_num at this
  exact this

private lemma ra_aux_recip15 : IsReciprocalTrace 15 := by
  have := ra_aux_recip 2 5 13 (by norm_num); norm_num at this; exact this

private lemma ra_aux_recip39 : IsReciprocalTrace 39 := by
  have := ra_aux_recip 34 13 5 (by norm_num); norm_num at this; exact this

private lemma ra_aux_recip43 : IsReciprocalTrace 43 := by
  have := ra_aux_recip 26 21 17 (by norm_num); norm_num at this; exact this

/-- RA-078 (a) — Prop 7.8(a): N(ε) = −1 for the fundamental unit of ℚ(√(t²−4)) forces the
prime factors of the squarefree part to be 2 or ≡ 1 mod 4, sums of two squares, t² − 4 a sum
of two squares, and trace t reciprocal.
L:RA-078 · Proposition 7.8 (a) · `B1-PUB.md` l. 2419–2424 · pdf sha256 `e08954fc`. -/
theorem ra_078_a (t : ℤ) (ht : 3 ≤ t) (f d u v : ℤ) (hfd : t ^ 2 - 4 = f ^ 2 * d)
    (hd : Squarefree d) (hε : IsFundUnit d u v) (hN : u ^ 2 - d * v ^ 2 = -4) :
    (∀ p : ℕ, p.Prime → (p : ℤ) ∣ d → p = 2 ∨ p % 4 = 1) ∧
      (∀ p : ℕ, p.Prime → (p : ℤ) ∣ d → ∃ a b : ℕ, p = a ^ 2 + b ^ 2) ∧
      (∃ a b : ℤ, t ^ 2 - 4 = a ^ 2 + b ^ 2) ∧ IsReciprocalTrace t := by
  have hp1 : ∀ p : ℕ, p.Prime → (p : ℤ) ∣ d → p = 2 ∨ p % 4 = 1 := by
    intro p hp hpd
    rcases hp.eq_two_or_odd with h2 | hodd
    · exact Or.inl h2
    right
    have := Fact.mk hp
    have hd0 : ((d : ℤ) : ZMod p) = 0 := (ZMod.intCast_zmod_eq_zero_iff_dvd d p).mpr hpd
    have hu : ((u : ℤ) : ZMod p) ^ 2 + 4 = 0 := by
      have := congrArg (Int.cast : ℤ → ZMod p) hN
      push_cast at this
      rw [hd0] at this
      linear_combination this
    have h2 : (2 : ZMod p) ≠ 0 := by
      intro h2
      have h2' : ((2 : ℕ) : ZMod p) = 0 := by exact_mod_cast h2
      rw [ZMod.natCast_eq_zero_iff] at h2'
      have := Nat.le_of_dvd (by norm_num) h2'
      have := hp.two_le
      omega
    have hsq : IsSquare (-1 : ZMod p) := ⟨(u : ZMod p) * 2⁻¹, by
      have h22 : (2 : ZMod p) * 2⁻¹ = 1 := mul_inv_cancel₀ h2
      linear_combination (-(2⁻¹ : ZMod p) ^ 2) * hu + ((2 : ZMod p) * 2⁻¹ + 1) * h22⟩
    have := ZMod.exists_sq_eq_neg_one_iff.mp hsq
    omega
  have hp2 : ∀ p : ℕ, p.Prime → (p : ℤ) ∣ d → ∃ a b : ℕ, p = a ^ 2 + b ^ 2 := by
    intro p hp hpd
    rcases hp1 p hp hpd with h2 | h1
    · exact ⟨1, 1, by rw [h2]; norm_num⟩
    · have := Fact.mk hp
      obtain ⟨a, b, hab⟩ := Nat.Prime.sq_add_sq (p := p) (by omega)
      exact ⟨a, b, hab.symm⟩
  have hdpos : 0 < d := by
    by_contra hc
    rw [not_lt] at hc
    nlinarith [sq_nonneg f]
  have hsum : ∃ a b : ℤ, t ^ 2 - 4 = a ^ 2 + b ^ 2 := by
    obtain ⟨a, b, hab⟩ := (Nat.eq_sq_add_sq_iff (n := d.natAbs)).mpr (by
      intro q hq hq3
      rw [Nat.mem_primeFactors] at hq
      rcases hp1 q hq.1 (Int.ofNat_dvd_left.mpr hq.2.1) with h | h <;> omega)
    refine ⟨f * a, f * b, ?_⟩
    have hd' : d = (a : ℤ) ^ 2 + (b : ℤ) ^ 2 := by
      have := Int.natAbs_of_nonneg hdpos.le
      rw [← this]
      exact_mod_cast hab
    rw [hfd, hd']
    ring
  obtain ⟨a, b, hab⟩ := hsum
  exact ⟨hp1, hp2, ⟨a, b, hab⟩, ra_aux_recip_of_sum t a b hab⟩

/-- RA-078 (b) — Prop 7.8(b), "The converse fails": reciprocity of trace t does not force
N(ε) = −1 for the fundamental unit ε of ℚ(√(t²−4)).
L:RA-078 · Proposition 7.8 (b) · `B1-PUB.md` l. 2419–2420, l. 2426 · pdf sha256 `e08954fc`. -/
theorem ra_078_b_converse_fails :
    ¬ ∀ t : ℤ, 3 ≤ t → IsReciprocalTrace t → ∀ f d u v : ℤ, t ^ 2 - 4 = f ^ 2 * d →
      Squarefree d → IsFundUnit d u v → u ^ 2 - d * v ^ 2 = -4 := by
  intro h
  have := h 15 (by norm_num) ra_aux_recip15 1 221 15 1 (by norm_num) ra_aux_sqf221 ra_aux_fund221
  norm_num at this

/-- RA-078 (b) — (7.19)–(7.21) at t = 15, with "x² − 221y² = −1 is not solvable" and the
classical necessary condition (both prime factors of 221 are ≡ 1 mod 4).
L:RA-078 · Proposition 7.8 (b), (7.19)–(7.21) · `B1-PUB.md` l. 2428–2437
· pdf sha256 `e08954fc`. -/
theorem ra_078_b_fifteen :
    ((221 : ℤ) = 13 * 17 ∧ (221 : ℤ) = 5 ^ 2 + 14 ^ 2 ∧ (221 : ℤ) = 11 ^ 2 + 10 ^ 2) ∧
    (IsReciprocalTrace 15 ∧ (2 * 2 - 15 : ℤ) ^ 2 + (2 * 5) ^ 2 = 221 ∧
      ∃ M : SL(2, ℤ), (M : Matrix (Fin 2) (Fin 2) ℤ) = !![2, 5; 5, 13] ∧
        ModularGroup.S * M * ModularGroup.S⁻¹ = M⁻¹) ∧
    ((15 : ℤ) ^ 2 - 4 = 1 ^ 2 * 221 ∧ Squarefree (221 : ℤ) ∧ IsFundUnit 221 15 1 ∧
      (15 : ℤ) ^ 2 - 221 * 1 ^ 2 = 4) ∧
    (¬ ∃ x y : ℤ, x ^ 2 - 221 * y ^ 2 = -1) ∧
    (∀ p : ℕ, p.Prime → p ∣ 221 → p % 4 = 1) := by
  refine ⟨⟨by norm_num, by norm_num, by norm_num⟩, ⟨ra_aux_recip15, by norm_num,
    ra_aux_sym 2 5 13 (by norm_num)⟩, ⟨by norm_num, ra_aux_sqf221, ra_aux_fund221, by norm_num⟩,
    ?_, ?_⟩
  · rintro ⟨x, y, h⟩
    exact ra_aux_no221 ⟨2 * x, 2 * y, by linear_combination 4 * h⟩
  · intro p hp hpd
    have h13 : Nat.Prime 13 := by norm_num
    have h17 : Nat.Prime 17 := by norm_num
    rw [show (221 : ℕ) = 13 * 17 by norm_num] at hpd
    rcases (Nat.Prime.dvd_mul hp).mp hpd with h | h
    · rw [(Nat.prime_dvd_prime_iff_eq hp h13).mp h]
    · rw [(Nat.prime_dvd_prime_iff_eq hp h17).mp h]

/-- RA-078 (b) — Prop 7.8(b): at t = 15, 39, 43 trace t is reciprocal while the maximal order
of ℚ(√(t²−4)) = ℚ(√d), t² − 4 = f²d with d squarefree, has no unit of norm −1.
L:RA-078 · Proposition 7.8 (b) · `B1-PUB.md` l. 2426–2428 · pdf sha256 `e08954fc`. -/
theorem ra_078_b_fails :
    (IsReciprocalTrace 15 ∧ (15 : ℤ) ^ 2 - 4 = 1 ^ 2 * 221 ∧ Squarefree (221 : ℤ) ∧
      ¬ ∃ x y : ℤ, x ^ 2 - 221 * y ^ 2 = -4) ∧
    (IsReciprocalTrace 39 ∧ (39 : ℤ) ^ 2 - 4 = 1 ^ 2 * 1517 ∧ Squarefree (1517 : ℤ) ∧
      ¬ ∃ x y : ℤ, x ^ 2 - 1517 * y ^ 2 = -4) ∧
    (IsReciprocalTrace 43 ∧ (43 : ℤ) ^ 2 - 4 = 3 ^ 2 * 205 ∧ Squarefree (205 : ℤ) ∧
      ¬ ∃ x y : ℤ, x ^ 2 - 205 * y ^ 2 = -4) := by
  exact ⟨⟨ra_aux_recip15, by norm_num, ra_aux_sqf221, ra_aux_no221⟩,
    ⟨ra_aux_recip39, by norm_num, ra_aux_sqf1517, ra_aux_no1517⟩,
    ⟨ra_aux_recip43, by norm_num, ra_aux_sqf205, ra_aux_no205⟩⟩

end RootAtlas.QuadInt
