import Mathlib

/-!
# Unit RootAtlas.Necklace (`RootAtlas/Necklace`) — proofs

The Solution module of the unit: it imports `Mathlib` only (not the Challenge module), restates
the Challenge's namespace, `open scoped` line and the thirteen definitions `wMat`, `Tmat`,
`floorN`, `IsTypeI`, `FrickePlus`, `IsEll`, `IsBdryFix`, `axis`, `IsSemicircle`, `uCoord`,
`IsBead`, `IsVisible`, `BeadLaw` unchanged, and proves the three theorems `ra_063b_floor2`,
`ra_063b_floor5`, `ra_063a_accounting_law` under the Challenge's names and statement text. Helper
lemmas are `private` and carry the `nk_aux_` prefix.

The proof route (RA-063b, both floors): the axis of `N = Tⁿ w_p` is the semicircle of centre `e`,
radius `r` (its real fixed points are `e ± r`); the point of the axis with `u = t` is unique and
explicit (`x = e + r (1 - t²)/(1 + t²)`, `y = 2 r t/(1 + t²)`); `N` carries the point `u = t` to
the point `u = t/ε²`, lies in `Γ0(p)⁺` and normalises `Γ0(p)` (conjugation by `w_p` sends
`[[a, b], [c, d]]` to `[[d, -c/p], [-p b, a]]`), so conjugation by `N` carries beads to beads and
visible points to visible points in both directions. Two base points close the induction on `k`
in steps of two: `u = 1` (the top of the axis) is fixed by the Fricke-coset involution
`F₀ = γ₀ w_p`, and only `±1` in `Γ0(p)` fixes it (the fixed-point equations and `det = 1` force
`c = 0` by integrality); `u = ε` is fixed by the elliptic `E₁ ∈ Γ0(p)`, `E₁ ≠ ±1`. The second
equivalence is `ε ^ k ε' ^ k = (ε ε') ^ k = (-1) ^ k`. RA-063a restricts `k`.
-/

namespace RootAtlas.Necklace

open scoped MatrixGroups UpperHalfPlane

/-- [Fr] The Fricke involution `w_p = (1/√p) [[0, -1], [p, 0]]` as a real matrix (3.1).
Defining locus: (3.1), `B1-PUB.md` l. 729. -/
noncomputable def wMat (p : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
  (√(p : ℝ))⁻¹ • !![0, -1; (p : ℝ), 0]

/-- [Fr] `T = [[1, 1], [0, 1]]` as a real matrix (3.5).
Defining locus: (3.5), `B1-PUB.md` l. 756. -/
def Tmat : Matrix (Fin 2) (Fin 2) ℝ :=
  !![1, 1; 0, 1]

/-- [Fr] The floor element `N = Tⁿ w_p` of Proposition 3.1 (3.5).
Defining locus: (3.5), Proposition 3.1, `B1-PUB.md` l. 752–762; n per floor, (6.19),
l. 2060–2066. -/
noncomputable def floorN (p n : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
  Tmat ^ n * wMat p

/-- [Fr] `g ∈ SL(2, ℝ)` is the image of an element of `Γ0(p) ⊂ SL(2, ℤ)`.
Defining locus: `B1-PUB.md` l. 725–726; l. 1917. -/
def IsTypeI (p : ℕ) (g : SL(2, ℝ)) : Prop :=
  ∃ γ : SL(2, ℤ), γ ∈ CongruenceSubgroup.Gamma0 p ∧ (γ : SL(2, ℝ)) = g

/-- [Fr] `Γ0(p)⁺ = ⟨Γ0(p), w_p⟩` as a subgroup of `SL(2, ℝ)` (3.2).
Defining locus: (3.2), `B1-PUB.md` l. 733; (1.2), l. 41. -/
def FrickePlus (p : ℕ) : Subgroup SL(2, ℝ) :=
  Subgroup.closure
    ({g | IsTypeI p g} ∪ {g | (g : Matrix (Fin 2) (Fin 2) ℝ) = wMat p} : Set SL(2, ℝ))

/-- [Bd] Elliptic: `|tr g| < 2` (so `g ≠ ±1`).
Defining locus: `B1-PUB.md` l. 1913; Theorem 6.8 Leg 2, l. 2076–2085. -/
def IsEll (g : SL(2, ℝ)) : Prop :=
  |(g : Matrix (Fin 2) (Fin 2) ℝ).trace| < 2

/-- [Ax] `x : ℝ` is a fixed point of the Möbius map of `M` on the real line.
Defining locus: `B1-PUB.md` l. 1911 (*the axis of … N*). -/
def IsBdryFix (M : Matrix (Fin 2) (Fin 2) ℝ) (x : ℝ) : Prop :=
  M 1 0 * x + M 1 1 ≠ 0 ∧ (M 0 0 * x + M 0 1) / (M 1 0 * x + M 1 1) = x

/-- [Ax] The axis: the geodesic of `ℍ` between two distinct real fixed points of `M`.
Defining locus: `B1-PUB.md` l. 1911. -/
def axis (M : Matrix (Fin 2) (Fin 2) ℝ) : Set ℍ :=
  {z | ∃ x₁ x₂ : ℝ, x₁ ≠ x₂ ∧ IsBdryFix M x₁ ∧ IsBdryFix M x₂ ∧
    (z.re - x₁) * (z.re - x₂) + z.im ^ 2 = 0}

/-- [Ax] `A` is the semicircle of centre `e` and radius `r` (§6.2).
Defining locus: `B1-PUB.md` l. 1922–1923. -/
def IsSemicircle (A : Set ℍ) (e r : ℝ) : Prop :=
  0 < r ∧ A = {z | (z.re - e) ^ 2 + z.im ^ 2 = r ^ 2}

/-- [Bd] The coordinate `u(z) = (r - (x - e)) / y` of (6.14).
Defining locus: (6.14), `B1-PUB.md` l. 1926–1928. -/
noncomputable def uCoord (e r : ℝ) (z : ℍ) : ℝ :=
  (r - (z.re - e)) / z.im

/-- [Bd] A bead: a point of `A` fixed by an elliptic element of `Γ0(p)⁺`.
Defining locus: `B1-PUB.md` l. 1913–1914. -/
def IsBead (p : ℕ) (A : Set ℍ) (z : ℍ) : Prop :=
  z ∈ A ∧ ∃ g ∈ FrickePlus p, IsEll g ∧ g • z = z

/-- [Bd] Visible: the stabiliser of `z` in `Γ0(p)⁺` meets `Γ0(p)` in an element `≠ ±1`.
Defining locus: `B1-PUB.md` l. 1915–1917. -/
def IsVisible (p : ℕ) (z : ℍ) : Prop :=
  ∃ g ∈ FrickePlus p, g • z = z ∧ IsTypeI p g ∧ g ≠ 1 ∧ g ≠ -1

/-- (6.15) at the point `u = ε ^ k` of `A = axis N`, `ε'` the conjugate of `ε`.
Defining locus: (6.15), `B1-PUB.md` l. 1975; ε at l. 286, (3.9) l. 789, l. 688. -/
def BeadLaw (p : ℕ) (N : Matrix (Fin 2) (Fin 2) ℝ) (e r ε ε' : ℝ) (k : ℤ) : Prop :=
  (∃! z : ℍ, z ∈ axis N ∧ uCoord e r z = ε ^ k) ∧
    ∀ z : ℍ, z ∈ axis N → uCoord e r z = ε ^ k →
      IsBead p (axis N) z ∧ (Odd k ↔ IsVisible p z) ∧
        (IsVisible p z ↔ ε ^ k * ε' ^ k = -1)

/-! ## Helpers (private, prefix `nk_aux_`) -/

open Matrix

/-- The denominator of a Möbius map of `SL(2, ℝ)` does not vanish on `ℍ`. -/
private lemma nk_aux_denom_ne (g : SL(2, ℝ)) (z : ℍ) :
    ((g 1 0 : ℝ) : ℂ) * (z : ℂ) + ((g 1 1 : ℝ) : ℂ) ≠ 0 := by
  intro h
  have him : g 1 0 * z.im = 0 := by
    have := congrArg Complex.im h
    simpa using this
  have hre : g 1 0 * z.re + g 1 1 = 0 := by
    have := congrArg Complex.re h
    simpa using this
  have hc : g 1 0 = 0 := by
    rcases mul_eq_zero.1 him with h1 | h1
    · exact h1
    · exact absurd h1 z.im_pos.ne'
  have hd : g 1 1 = 0 := by linear_combination hre - z.re * hc
  have hdet : g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := by
    have := g.det_coe
    rwa [Matrix.det_fin_two] at this
  rw [hc, hd] at hdet
  norm_num at hdet

/-- `g • z = w` from the two real equations of `g₀₀ z + g₀₁ = w (g₁₀ z + g₁₁)`. -/
private lemma nk_aux_smul_eq {g : SL(2, ℝ)} {z w : ℍ}
    (hre : g 0 0 * z.re + g 0 1 = w.re * (g 1 0 * z.re + g 1 1) - w.im * (g 1 0 * z.im))
    (him : g 0 0 * z.im = w.re * (g 1 0 * z.im) + w.im * (g 1 0 * z.re + g 1 1)) :
    g • z = w := by
  apply UpperHalfPlane.ext
  rw [UpperHalfPlane.coe_specialLinearGroup_apply]
  simp only [Algebra.algebraMap_self, RingHom.id_apply]
  rw [div_eq_iff (nk_aux_denom_ne g z)]
  apply Complex.ext
  · simp only [Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      Complex.add_im, Complex.mul_im, UpperHalfPlane.coe_re, UpperHalfPlane.coe_im]
    linarith
  · simp only [Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      Complex.add_im, Complex.mul_im, UpperHalfPlane.coe_re, UpperHalfPlane.coe_im]
    linarith

/-- The two real equations of a fixed point. -/
private lemma nk_aux_fix_eqs {g : SL(2, ℝ)} {z : ℍ} (h : g • z = z) :
    g 0 0 * z.re + g 0 1 = z.re * (g 1 0 * z.re + g 1 1) - z.im * (g 1 0 * z.im) ∧
    g 0 0 * z.im = z.re * (g 1 0 * z.im) + z.im * (g 1 0 * z.re + g 1 1) := by
  have h' : ((g • z : ℍ) : ℂ) = (z : ℂ) := by rw [h]
  rw [UpperHalfPlane.coe_specialLinearGroup_apply] at h'
  simp only [Algebra.algebraMap_self, RingHom.id_apply] at h'
  rw [div_eq_iff (nk_aux_denom_ne g z)] at h'
  have h1 := congrArg Complex.re h'
  have h2 := congrArg Complex.im h'
  simp only [Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
    Complex.add_im, Complex.mul_im, UpperHalfPlane.coe_re, UpperHalfPlane.coe_im] at h1 h2
  constructor <;> linarith

/-- `Γ0(p)` read in `SL(2, ℝ)` as a subgroup. -/
private def nk_aux_G0R (p : ℕ) : Subgroup SL(2, ℝ) :=
  (CongruenceSubgroup.Gamma0 p).map (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ))

private lemma nk_aux_isTypeI_iff (p : ℕ) (g : SL(2, ℝ)) : IsTypeI p g ↔ g ∈ nk_aux_G0R p := by
  simp only [IsTypeI, nk_aux_G0R, Subgroup.mem_map]

private lemma nk_aux_typeI_mem (p : ℕ) {g : SL(2, ℝ)} (h : IsTypeI p g) : g ∈ FrickePlus p :=
  Subgroup.subset_closure (Or.inl h)

/-- Conjugation by an element of `Γ0(p)⁺` normalising `Γ0(p)` carries beads to beads and visible
points to visible points. -/
private lemma nk_aux_transport {p : ℕ} {h : SL(2, ℝ)} (hF : h ∈ FrickePlus p)
    (hN : ∀ g, IsTypeI p g → IsTypeI p (h * g * h⁻¹)) (z : ℍ) :
    (IsVisible p z → IsVisible p (h • z)) ∧
    ((∃ g ∈ FrickePlus p, IsEll g ∧ g • z = z) →
      ∃ g ∈ FrickePlus p, IsEll g ∧ g • (h • z) = h • z) := by
  have hfix : ∀ g : SL(2, ℝ), g • z = z → (h * g * h⁻¹) • (h • z) = h • z := by
    intro g hg
    rw [mul_smul, mul_smul, inv_smul_smul, hg]
  have hmem : ∀ g ∈ FrickePlus p, h * g * h⁻¹ ∈ FrickePlus p := fun g hg =>
    (FrickePlus p).mul_mem ((FrickePlus p).mul_mem hF hg) ((FrickePlus p).inv_mem hF)
  refine ⟨?_, ?_⟩
  · rintro ⟨g, hg, hgz, hI, h1, hm1⟩
    refine ⟨h * g * h⁻¹, hmem g hg, hfix g hgz, hN g hI, ?_, ?_⟩
    · intro hc
      apply h1
      have : g = h⁻¹ * (h * g * h⁻¹) * h := by group
      rw [this, hc]
      group
    · intro hc
      apply hm1
      have : g = h⁻¹ * (h * g * h⁻¹) * h := by group
      rw [this, hc]
      simp
  · rintro ⟨g, hg, hE, hgz⟩
    refine ⟨h * g * h⁻¹, hmem g hg, ?_, hfix g hgz⟩
    unfold IsEll at hE ⊢
    have htr : ((h * g * h⁻¹ : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ).trace =
        (g : Matrix (Fin 2) (Fin 2) ℝ).trace := by
      rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.trace_mul_comm,
        ← Matrix.SpecialLinearGroup.coe_mul, inv_mul_cancel_left]
    rw [htr]
    exact hE

/-- Conjugation by the Fricke involution normalises `Γ0(p)` (both ways). -/
private lemma nk_aux_W_conj (p : ℕ) (hp : 0 < p) (W : SL(2, ℝ))
    (hW : (W : Matrix (Fin 2) (Fin 2) ℝ) = wMat p) (g : SL(2, ℝ)) (hg : IsTypeI p g) :
    IsTypeI p (W * g * W⁻¹) ∧ IsTypeI p (W⁻¹ * g * W) := by
  obtain ⟨γ, hγ, rfl⟩ := hg
  rw [CongruenceSubgroup.Gamma0_mem, ZMod.intCast_zmod_eq_zero_iff_dvd] at hγ
  obtain ⟨c', hc'⟩ := hγ
  have hdet : γ 0 0 * γ 1 1 - γ 0 1 * γ 1 0 = 1 := by
    have := γ.det_coe
    rwa [Matrix.det_fin_two] at this
  let γ' : SL(2, ℤ) := ⟨!![γ 1 1, -c'; -((p : ℤ) * γ 0 1), γ 0 0], by
    rw [Matrix.det_fin_two_of]
    rw [hc'] at hdet
    linarith⟩
  have hγ' : γ' ∈ CongruenceSubgroup.Gamma0 p := by
    rw [CongruenceSubgroup.Gamma0_mem]
    simp [γ']
  have hs : (√(p : ℝ)) ^ 2 = p := Real.sq_sqrt (by positivity)
  have hs0 : √(p : ℝ) ≠ 0 := by positivity
  have hp0 : (p : ℝ) ≠ 0 := by positivity
  have hc'R : ((γ 1 0 : ℤ) : ℝ) = p * c' := by rw [hc']; push_cast; ring
  have key : ∀ M : SL(2, ℝ), (M : Matrix (Fin 2) (Fin 2) ℝ) =
      !![((γ 1 1 : ℤ) : ℝ), -(c' : ℝ); -((p : ℝ) * (γ 0 1 : ℤ)), ((γ 0 0 : ℤ) : ℝ)] →
      IsTypeI p M := by
    intro M hM
    refine ⟨γ', hγ', ?_⟩
    ext i j
    rw [Matrix.SpecialLinearGroup.coe_matrix_coe, hM]
    fin_cases i <;> fin_cases j <;> simp [γ']
  constructor
  · apply key
    ext i j
    rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mul,
      Matrix.SpecialLinearGroup.coe_inv, hW, Matrix.SpecialLinearGroup.coe_matrix_coe]
    fin_cases i <;> fin_cases j <;>
      simp [wMat, Matrix.adjugate_fin_two, Matrix.mul_apply, Fin.sum_univ_two, Matrix.vecMul,
        dotProduct, hc'R] <;>
      field_simp <;> simp only [hs, mul_comm]
  · apply key
    ext i j
    rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mul,
      Matrix.SpecialLinearGroup.coe_inv, hW, Matrix.SpecialLinearGroup.coe_matrix_coe]
    fin_cases i <;> fin_cases j <;>
      simp [wMat, Matrix.adjugate_fin_two, Matrix.mul_apply, Fin.sum_univ_two, Matrix.vecMul,
        dotProduct, hc'R] <;>
      field_simp <;> simp only [hs, mul_comm]


/-! ### The circle, the coordinate `u`, and the point with `u = t` -/

/-- The point of the semicircle of centre `e`, radius `r` with coordinate `u = t` ((6.14) inverted:
`x = e + r (1 - t²)/(1 + t²)`, `y = 2 r t/(1 + t²)`). -/
private noncomputable def nk_aux_pt (e r t : ℝ) (hr : 0 < r) (ht : 0 < t) : ℍ :=
  ⟨⟨e + r * (1 - t ^ 2) / (1 + t ^ 2), 2 * r * t / (1 + t ^ 2)⟩, by
    change 0 < 2 * r * t / (1 + t ^ 2)
    positivity⟩

private lemma nk_aux_pt_re (e r t : ℝ) (hr : 0 < r) (ht : 0 < t) :
    (nk_aux_pt e r t hr ht).re = e + r * (1 - t ^ 2) / (1 + t ^ 2) := rfl

private lemma nk_aux_pt_im (e r t : ℝ) (hr : 0 < r) (ht : 0 < t) :
    (nk_aux_pt e r t hr ht).im = 2 * r * t / (1 + t ^ 2) := rfl

private lemma nk_aux_pt_congr {e r t₁ t₂ : ℝ} {hr : 0 < r} {h₁ : 0 < t₁} {h₂ : 0 < t₂}
    (h : t₁ = t₂) : nk_aux_pt e r t₁ hr h₁ = nk_aux_pt e r t₂ hr h₂ := by
  subst h
  rfl

private lemma nk_aux_pt_circle (e r t : ℝ) (hr : 0 < r) (ht : 0 < t) :
    ((nk_aux_pt e r t hr ht).re - e) ^ 2 + (nk_aux_pt e r t hr ht).im ^ 2 = r ^ 2 := by
  rw [nk_aux_pt_re, nk_aux_pt_im]
  have hd : (1 + t ^ 2) ≠ 0 := by positivity
  field_simp
  ring

private lemma nk_aux_pt_u (e r t : ℝ) (hr : 0 < r) (ht : 0 < t) :
    uCoord e r (nk_aux_pt e r t hr ht) = t := by
  unfold uCoord
  rw [nk_aux_pt_re, nk_aux_pt_im]
  have hd : (1 + t ^ 2) ≠ 0 := by positivity
  have hr0 : r ≠ 0 := hr.ne'
  have ht0 : t ≠ 0 := ht.ne'
  field_simp
  ring

private lemma nk_aux_pt_unique {e r t : ℝ} (hr : 0 < r) (ht : 0 < t) (z : ℍ)
    (hz : (z.re - e) ^ 2 + z.im ^ 2 = r ^ 2) (hu : uCoord e r z = t) :
    z = nk_aux_pt e r t hr ht := by
  have hy := z.im_pos
  unfold uCoord at hu
  rw [div_eq_iff hy.ne'] at hu
  have h1 : t * (r + (z.re - e)) = z.im := by
    have h2 : z.im * (t * (r + (z.re - e))) = z.im * z.im := by
      linear_combination (-(r + (z.re - e))) * hu - hz
    exact mul_left_cancel₀ hy.ne' h2
  have hd : (1 + t ^ 2) ≠ 0 := by positivity
  have ha : (z.re - e) * (1 + t ^ 2) = r * (1 - t ^ 2) := by
    linear_combination (-1 : ℝ) * hu + t * h1
  have ha' : z.re - e = r * (1 - t ^ 2) / (1 + t ^ 2) := by
    rw [eq_div_iff hd]
    linear_combination ha
  have hre : z.re = (nk_aux_pt e r t hr ht).re := by
    rw [nk_aux_pt_re]
    linarith
  have him : z.im = (nk_aux_pt e r t hr ht).im := by
    rw [nk_aux_pt_im, eq_div_iff hd]
    linear_combination (-(1 + t ^ 2)) * h1 + t * ha
  exact UpperHalfPlane.ext (Complex.ext hre him)

/-- The axis of `M` is the circle of centre `e`, radius `r` once the real fixed points of `M` are
`e ± r`. -/
private lemma nk_aux_axis {M : Matrix (Fin 2) (Fin 2) ℝ} {e r : ℝ} (hr : 0 < r)
    (hfix : ∀ x, IsBdryFix M x ↔ x = e - r ∨ x = e + r) (z : ℍ) :
    z ∈ axis M ↔ (z.re - e) ^ 2 + z.im ^ 2 = r ^ 2 := by
  simp only [axis, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨x₁, x₂, hne, h1, h2, h⟩
    rcases (hfix x₁).1 h1 with rfl | rfl <;> rcases (hfix x₂).1 h2 with rfl | rfl
    · exact absurd rfl hne
    · linear_combination h
    · linear_combination h
    · exact absurd rfl hne
  · intro h
    exact ⟨e - r, e + r, by linarith, (hfix _).2 (Or.inl rfl), (hfix _).2 (Or.inr rfl),
      by linear_combination h⟩

private lemma nk_aux_neg_one_zpow (k : ℤ) : ((-1 : ℝ) ^ k = -1 ↔ Odd k) := by
  rcases Int.even_or_odd k with h | h
  · rw [h.neg_one_zpow]
    constructor
    · intro h'
      norm_num at h'
    · intro h'
      exact absurd h (Int.not_even_iff_odd.2 h')
  · simp [h.neg_one_zpow, h]

private lemma nk_aux_odd_sub_two (k : ℤ) : Odd (k - 2) ↔ Odd k := by
  constructor
  · rintro ⟨m, hm⟩
    exact ⟨m + 1, by omega⟩
  · rintro ⟨m, hm⟩
    exact ⟨m - 1, by omega⟩

/-- The skeleton of the proof of (6.15) for every `k`: two base points (`u = 1`, `u = ε`) and the
step `u ↦ u/ε²` by the floor element `N`. -/
private lemma nk_aux_main (p : ℕ) (N : Matrix (Fin 2) (Fin 2) ℝ) (e r ε ε' : ℝ) (hr : 0 < r)
    (hε : 0 < ε) (hεε' : ε * ε' = -1)
    (hax : ∀ z : ℍ, z ∈ axis N ↔ (z.re - e) ^ 2 + z.im ^ 2 = r ^ 2)
    (Nsl : SL(2, ℝ)) (hNF : Nsl ∈ FrickePlus p)
    (hN1 : ∀ g, IsTypeI p g → IsTypeI p (Nsl * g * Nsl⁻¹))
    (hN2 : ∀ g, IsTypeI p g → IsTypeI p (Nsl⁻¹ * g * Nsl))
    (hstep : ∀ (t : ℝ) (ht : 0 < t) (ht' : 0 < t / ε ^ 2),
      Nsl • nk_aux_pt e r t hr ht = nk_aux_pt e r (t / ε ^ 2) hr ht')
    (h0b : ∃ g ∈ FrickePlus p, IsEll g ∧
      g • nk_aux_pt e r 1 hr one_pos = nk_aux_pt e r 1 hr one_pos)
    (h0v : ¬ IsVisible p (nk_aux_pt e r 1 hr one_pos))
    (h1b : ∃ g ∈ FrickePlus p, IsEll g ∧ g • nk_aux_pt e r ε hr hε = nk_aux_pt e r ε hr hε)
    (h1v : IsVisible p (nk_aux_pt e r ε hr hε)) :
    ∀ k : ℤ, BeadLaw p N e r ε ε' k := by
  let P : ℤ → ℍ := fun k => nk_aux_pt e r (ε ^ k) hr (zpow_pos hε k)
  have hB : ∀ z : ℍ, ((∃ g ∈ FrickePlus p, IsEll g ∧ g • z = z) ↔
      (∃ g ∈ FrickePlus p, IsEll g ∧ g • (Nsl • z) = Nsl • z)) ∧
      (IsVisible p z ↔ IsVisible p (Nsl • z)) := by
    intro z
    have t1 := nk_aux_transport hNF hN1 z
    have hNF' : Nsl⁻¹ ∈ FrickePlus p := (FrickePlus p).inv_mem hNF
    have hN2' : ∀ g, IsTypeI p g → IsTypeI p (Nsl⁻¹ * g * Nsl⁻¹⁻¹) := by
      simpa only [inv_inv] using hN2
    have t2 := nk_aux_transport hNF' hN2' (Nsl • z)
    rw [inv_smul_smul] at t2
    exact ⟨⟨t1.2, t2.2⟩, ⟨t1.1, t2.1⟩⟩
  have hPstep : ∀ k : ℤ, P (k - 2) = Nsl • P k := by
    intro k
    simp only [P]
    rw [hstep (ε ^ k) (zpow_pos hε k) (by positivity)]
    apply nk_aux_pt_congr
    rw [zpow_sub₀ hε.ne']
    norm_cast
  let Q : ℤ → Prop := fun k =>
    (∃ g ∈ FrickePlus p, IsEll g ∧ g • P k = P k) ∧ (Odd k ↔ IsVisible p (P k))
  have hQ : ∀ k, Q k ↔ Q (k - 2) := by
    intro k
    simp only [Q]
    rw [hPstep k, nk_aux_odd_sub_two, ← (hB (P k)).1, ← (hB (P k)).2]
  have hP0 : P 0 = nk_aux_pt e r 1 hr one_pos := nk_aux_pt_congr (zpow_zero ε)
  have hP1 : P 1 = nk_aux_pt e r ε hr hε := nk_aux_pt_congr (zpow_one ε)
  have hQ0 : Q 0 := by
    simp only [Q]
    rw [hP0]
    exact ⟨h0b, by simp [h0v]⟩
  have hQ1 : Q 1 := by
    simp only [Q]
    rw [hP1]
    exact ⟨h1b, by simp [h1v]⟩
  have hall : ∀ m : ℤ, Q (2 * m) ∧ Q (2 * m + 1) := by
    intro m
    induction m using Int.induction_on with
    | zero => simpa using ⟨hQ0, hQ1⟩
    | succ i ih =>
      constructor
      · rw [hQ]
        have : 2 * ((i : ℤ) + 1) - 2 = 2 * i := by ring
        rw [this]
        exact ih.1
      · rw [hQ]
        have : 2 * ((i : ℤ) + 1) + 1 - 2 = 2 * i + 1 := by ring
        rw [this]
        exact ih.2
    | pred i ih =>
      constructor
      · have h := (hQ (2 * (-(i : ℤ)))).1 ih.1
        have : 2 * (-(i : ℤ)) - 2 = 2 * (-(i : ℤ) - 1) := by ring
        rwa [this] at h
      · have h := (hQ (2 * (-(i : ℤ)) + 1)).1 ih.2
        have : 2 * (-(i : ℤ)) + 1 - 2 = 2 * (-(i : ℤ) - 1) + 1 := by ring
        rwa [this] at h
  have hQall : ∀ k, Q k := by
    intro k
    obtain ⟨m, hm | hm⟩ := Int.even_or_odd' k
    · rw [hm]
      exact (hall m).1
    · rw [hm]
      exact (hall m).2
  intro k
  have hmem : P k ∈ axis N := (hax _).2 (nk_aux_pt_circle e r _ hr _)
  have huP : uCoord e r (P k) = ε ^ k := nk_aux_pt_u e r _ hr _
  have huniq : ∀ z : ℍ, z ∈ axis N → uCoord e r z = ε ^ k → z = P k := fun z hz hu =>
    nk_aux_pt_unique hr (zpow_pos hε k) z ((hax z).1 hz) hu
  refine ⟨⟨P k, ⟨hmem, huP⟩, fun z hz => huniq z hz.1 hz.2⟩, ?_⟩
  intro z hz hu
  rw [huniq z hz hu]
  obtain ⟨hb, hv⟩ := hQall k
  refine ⟨⟨hmem, hb⟩, hv, ?_⟩
  rw [← mul_zpow, hεε', nk_aux_neg_one_zpow, hv]


/-! ### The elements `w_p`, `T`, `N = Tⁿ w_p` of `SL(2, ℝ)` -/

private lemma nk_aux_sqrt_sq (p : ℕ) : (√(p : ℝ)) ^ 2 = p := Real.sq_sqrt (by positivity)

/-- `w_p` as an element of `SL(2, ℝ)`. -/
private noncomputable def nk_aux_W (p : ℕ) (hp : 0 < p) : SL(2, ℝ) :=
  ⟨wMat p, by
    have hs := nk_aux_sqrt_sq p
    have hs0 : √(p : ℝ) ≠ 0 := by positivity
    rw [Matrix.det_fin_two]
    simp [wMat]
    field_simp
    linarith⟩

private lemma nk_aux_W_coe (p : ℕ) (hp : 0 < p) :
    ((nk_aux_W p hp : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) = wMat p := rfl

/-- `T` as an element of `SL(2, ℝ)`. -/
private def nk_aux_T : SL(2, ℝ) :=
  ⟨Tmat, by simp [Tmat, Matrix.det_fin_two]⟩

/-- `T` as an element of `SL(2, ℤ)`. -/
private def nk_aux_Tz : SL(2, ℤ) :=
  ⟨!![1, 1; 0, 1], by simp [Matrix.det_fin_two]⟩

private lemma nk_aux_T_typeI (p : ℕ) : IsTypeI p nk_aux_T := by
  refine ⟨nk_aux_Tz, ?_, ?_⟩
  · rw [CongruenceSubgroup.Gamma0_mem]
    simp [nk_aux_Tz]
  · ext i j
    rw [Matrix.SpecialLinearGroup.coe_matrix_coe]
    fin_cases i <;> fin_cases j <;> simp [nk_aux_Tz, nk_aux_T, Tmat]

/-- The floor element `N = Tⁿ w_p` as an element of `SL(2, ℝ)`. -/
private noncomputable def nk_aux_N (p n : ℕ) (hp : 0 < p) : SL(2, ℝ) :=
  nk_aux_T ^ n * nk_aux_W p hp

private lemma nk_aux_N_coe (p n : ℕ) (hp : 0 < p) :
    ((nk_aux_N p n hp : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) = floorN p n := by
  simp only [nk_aux_N, Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_pow,
    nk_aux_W_coe, floorN]
  rfl

private lemma nk_aux_W_mem (p : ℕ) (hp : 0 < p) : nk_aux_W p hp ∈ FrickePlus p :=
  Subgroup.subset_closure (Or.inr rfl)

private lemma nk_aux_N_mem (p n : ℕ) (hp : 0 < p) : nk_aux_N p n hp ∈ FrickePlus p :=
  (FrickePlus p).mul_mem ((FrickePlus p).pow_mem (nk_aux_typeI_mem p (nk_aux_T_typeI p)) n)
    (nk_aux_W_mem p hp)

private lemma nk_aux_N_conj (p n : ℕ) (hp : 0 < p) (g : SL(2, ℝ)) (hg : IsTypeI p g) :
    IsTypeI p (nk_aux_N p n hp * g * (nk_aux_N p n hp)⁻¹) ∧
    IsTypeI p ((nk_aux_N p n hp)⁻¹ * g * nk_aux_N p n hp) := by
  have hT : nk_aux_T ^ n ∈ nk_aux_G0R p :=
    (nk_aux_G0R p).pow_mem ((nk_aux_isTypeI_iff p _).1 (nk_aux_T_typeI p)) n
  have hW := nk_aux_W_conj p hp (nk_aux_W p hp) rfl
  constructor
  · rw [nk_aux_isTypeI_iff]
    have e : nk_aux_N p n hp * g * (nk_aux_N p n hp)⁻¹ =
        nk_aux_T ^ n * (nk_aux_W p hp * g * (nk_aux_W p hp)⁻¹) * (nk_aux_T ^ n)⁻¹ := by
      simp only [nk_aux_N]
      group
    rw [e]
    exact (nk_aux_G0R p).mul_mem ((nk_aux_G0R p).mul_mem hT
      ((nk_aux_isTypeI_iff p _).1 (hW g hg).1)) ((nk_aux_G0R p).inv_mem hT)
  · rw [nk_aux_isTypeI_iff]
    have e : (nk_aux_N p n hp)⁻¹ * g * nk_aux_N p n hp =
        (nk_aux_W p hp)⁻¹ * ((nk_aux_T ^ n)⁻¹ * g * nk_aux_T ^ n) * nk_aux_W p hp := by
      simp only [nk_aux_N]
      group
    rw [e]
    have hg' : IsTypeI p ((nk_aux_T ^ n)⁻¹ * g * nk_aux_T ^ n) := by
      rw [nk_aux_isTypeI_iff]
      exact (nk_aux_G0R p).mul_mem ((nk_aux_G0R p).mul_mem ((nk_aux_G0R p).inv_mem hT)
        ((nk_aux_isTypeI_iff p _).1 hg)) hT
    exact (nk_aux_isTypeI_iff p _).1 (hW _ hg').2

/-- Integer entries of an element of `Γ0(p)` read in `SL(2, ℝ)`. -/
private lemma nk_aux_typeI_entries {p : ℕ} {g : SL(2, ℝ)} (h : IsTypeI p g) :
    ∃ a b c d : ℤ, g 0 0 = a ∧ g 0 1 = b ∧ g 1 0 = c ∧ g 1 1 = d ∧ (p : ℤ) ∣ c ∧
      a * d - b * c = 1 := by
  obtain ⟨γ, hγ, rfl⟩ := h
  rw [CongruenceSubgroup.Gamma0_mem, ZMod.intCast_zmod_eq_zero_iff_dvd] at hγ
  refine ⟨γ 0 0, γ 0 1, γ 1 0, γ 1 1, ?_, ?_, ?_, ?_, hγ, ?_⟩
  · simp
  · simp
  · simp
  · simp
  · have := γ.det_coe
    rwa [Matrix.det_fin_two] at this

private lemma nk_aux_coe_entry (γ : SL(2, ℤ)) (i j : Fin 2) :
    (γ : SL(2, ℝ)) i j = ((γ i j : ℤ) : ℝ) := by
  simp

private lemma nk_aux_eq_pm_one {g : SL(2, ℝ)} {a : ℝ} (ha : a = 1 ∨ a = -1) (h00 : g 0 0 = a)
    (h01 : g 0 1 = 0) (h10 : g 1 0 = 0) (h11 : g 1 1 = a) : g = 1 ∨ g = -1 := by
  rcases ha with rfl | rfl
  · left
    ext i j
    fin_cases i <;> fin_cases j <;> simp [h00, h01, h10, h11]
  · right
    ext i j
    fin_cases i <;> fin_cases j <;> simp [h00, h01, h10, h11]


/-! ### The floor `p = 2` (`n = 2`, `ε = 1 + √2`) -/

private lemma nk_aux_s2 : (√2 : ℝ) ^ 2 = 2 := Real.sq_sqrt (by norm_num)

private lemma nk_aux_floorN22 :
    floorN 2 2 = !![4 * (√2)⁻¹, -(√2)⁻¹; 2 * (√2)⁻¹, 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [floorN, Tmat, wMat, sq, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

private lemma nk_aux_fix2 (x : ℝ) :
    IsBdryFix (floorN 2 2) x ↔ x = 1 - √2 / 2 ∨ x = 1 + √2 / 2 := by
  have hs := nk_aux_s2
  have hs0 : (√2 : ℝ) ≠ 0 := by positivity
  have hu : (√2 : ℝ) * (√2)⁻¹ = 1 := mul_inv_cancel₀ hs0
  simp only [IsBdryFix, nk_aux_floorN22, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one]
  constructor
  · rintro ⟨hne, heq⟩
    rw [div_eq_iff hne] at heq
    have h : (x - (1 - √2 / 2)) * (x - (1 + √2 / 2)) = 0 := by
      linear_combination (-(√2 / 2)) * heq + (-(x ^ 2 - 2 * x + 1 / 2)) * hu + (-1 / 4 : ℝ) * hs
    rcases mul_eq_zero.1 h with h | h
    · left
      linarith
    · right
      linarith
  · intro h
    have hsl : √2 < (2 : ℝ) := by nlinarith
    have hx : x ≠ 0 := by
      rcases h with rfl | rfl
      · intro h0
        linarith
      · positivity
    have hne : 2 * (√2)⁻¹ * x + 0 ≠ 0 := by
      rw [add_zero]
      exact mul_ne_zero (mul_ne_zero two_ne_zero (inv_ne_zero hs0)) hx
    refine ⟨hne, ?_⟩
    rw [div_eq_iff hne]
    rcases h with rfl | rfl <;> linear_combination (-((√2)⁻¹ / 2)) * hs

private lemma nk_aux_hr2 : (0 : ℝ) < √2 / 2 := by positivity

private lemma nk_aux_he2 : (0 : ℝ) < 1 + √2 := by positivity

private lemma nk_aux_step2 (t : ℝ) (ht : 0 < t) (ht' : 0 < t / (1 + √2) ^ 2) :
    nk_aux_N 2 2 two_pos • nk_aux_pt 1 (√2 / 2) t nk_aux_hr2 ht =
      nk_aux_pt 1 (√2 / 2) (t / (1 + √2) ^ 2) nk_aux_hr2 ht' := by
  have hs := nk_aux_s2
  have hs0 : (√2 : ℝ) ≠ 0 := by positivity
  have hc : t / (1 + √2) ^ 2 = (3 - 2 * √2) * t := by
    rw [div_eq_iff (by positivity)]
    linear_combination (t * (1 + 2 * √2)) * hs
  have hpos : 0 < (3 - 2 * √2) * t := by rw [← hc]; exact ht'
  rw [nk_aux_pt_congr (h₂ := hpos) hc]
  have hd1 : (1 + t ^ 2) ≠ 0 := by positivity
  have hd2 : (1 + ((3 - 2 * √2) * t) ^ 2) ≠ 0 := by positivity
  apply nk_aux_smul_eq
  · simp only [nk_aux_N_coe, nk_aux_floorN22, Matrix.of_apply, Matrix.cons_val',
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
      nk_aux_pt_re, nk_aux_pt_im]
    field_simp
    linear_combination (-4 * √2 ^ 2 * t ^ 4 + 4 * √2 ^ 2 * t ^ 2 + 12 * √2 * t ^ 4 - 4 * √2 * t ^ 2
      - 9 * t ^ 4 - 10 * t ^ 2 - 1) * hs
  · simp only [nk_aux_N_coe, nk_aux_floorN22, Matrix.of_apply, Matrix.cons_val',
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
      nk_aux_pt_re, nk_aux_pt_im]
    field_simp
    linear_combination (2 * (2 * √2 * t ^ 2 - 3 * t ^ 2 + 1)) * hs

private lemma nk_aux_pt2_one_re : (nk_aux_pt 1 (√2 / 2) 1 nk_aux_hr2 one_pos).re = 1 := by
  rw [nk_aux_pt_re]
  norm_num

private lemma nk_aux_pt2_one_im : (nk_aux_pt 1 (√2 / 2) 1 nk_aux_hr2 one_pos).im = √2 / 2 := by
  rw [nk_aux_pt_im]
  norm_num

private lemma nk_aux_pt2_eps_re :
    (nk_aux_pt 1 (√2 / 2) (1 + √2) nk_aux_hr2 nk_aux_he2).re = 1 / 2 := by
  have hs := nk_aux_s2
  have hd : (1 + (1 + √2) ^ 2 : ℝ) ≠ 0 := by positivity
  rw [nk_aux_pt_re]
  field_simp
  linear_combination (-√2 - 1) * hs

private lemma nk_aux_pt2_eps_im :
    (nk_aux_pt 1 (√2 / 2) (1 + √2) nk_aux_hr2 nk_aux_he2).im = 1 / 2 := by
  have hs := nk_aux_s2
  have hd : (1 + (1 + √2) ^ 2 : ℝ) ≠ 0 := by positivity
  rw [nk_aux_pt_im]
  field_simp
  linear_combination hs

/-- `γ₀ = [[3, 1], [2, 1]] ∈ Γ0(2)`. -/
private def nk_aux_g02 : SL(2, ℤ) :=
  ⟨!![3, 1; 2, 1], by simp [Matrix.det_fin_two]⟩

/-- The Fricke-coset involution `F₀ = γ₀ w₂` fixing the top of the axis at `p = 2`. -/
private noncomputable def nk_aux_F02 : SL(2, ℝ) :=
  (nk_aux_g02 : SL(2, ℝ)) * nk_aux_W 2 two_pos

private lemma nk_aux_F02_coe : ((nk_aux_F02 : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) =
    !![2 * (√2)⁻¹, -3 * (√2)⁻¹; 2 * (√2)⁻¹, -2 * (√2)⁻¹] := by
  rw [nk_aux_F02, Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_matrix_coe,
    nk_aux_W_coe]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [nk_aux_g02, wMat, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

private lemma nk_aux_g02_typeI : IsTypeI 2 (nk_aux_g02 : SL(2, ℝ)) := by
  refine ⟨nk_aux_g02, ?_, rfl⟩
  rw [CongruenceSubgroup.Gamma0_mem]
  decide

private lemma nk_aux_bead2_top : ∃ g ∈ FrickePlus 2, IsEll g ∧
    g • nk_aux_pt 1 (√2 / 2) 1 nk_aux_hr2 one_pos = nk_aux_pt 1 (√2 / 2) 1 nk_aux_hr2 one_pos := by
  have hs := nk_aux_s2
  have hs0 : (√2 : ℝ) ≠ 0 := by positivity
  refine ⟨nk_aux_F02, (FrickePlus 2).mul_mem (nk_aux_typeI_mem 2 nk_aux_g02_typeI)
    (nk_aux_W_mem 2 two_pos), ?_, ?_⟩
  · unfold IsEll
    rw [nk_aux_F02_coe, Matrix.trace_fin_two_of]
    norm_num
  · apply nk_aux_smul_eq
    · simp only [nk_aux_F02_coe, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
        nk_aux_pt2_one_re, nk_aux_pt2_one_im]
      field_simp
      linear_combination hs
    · simp only [nk_aux_F02_coe, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
        nk_aux_pt2_one_re, nk_aux_pt2_one_im]
      field_simp
      linear_combination (0 : ℝ) * hs

private lemma nk_aux_invis2_top : ¬ IsVisible 2 (nk_aux_pt 1 (√2 / 2) 1 nk_aux_hr2 one_pos) := by
  rintro ⟨g, -, hgz, hI, h1, hm1⟩
  have hs := nk_aux_s2
  have hs0 : (√2 : ℝ) ≠ 0 := by positivity
  obtain ⟨a, b, c, d, ha, hb, hc, hd, hpc, hdet⟩ := nk_aux_typeI_entries hI
  obtain ⟨E1, E2⟩ := nk_aux_fix_eqs hgz
  rw [nk_aux_pt2_one_re, nk_aux_pt2_one_im, ha, hb, hc, hd] at E1
  rw [nk_aux_pt2_one_re, nk_aux_pt2_one_im, ha, hc, hd] at E2
  have R1 : (2 * a + 2 * b : ℝ) = c + 2 * d := by
    linear_combination 2 * E1 + (-(c : ℝ) / 2) * hs
  have R2 : (a : ℝ) = 2 * c + d := by
    have : (√2 / 2) * ((a : ℝ) - 2 * c - d) = 0 := by linear_combination E2
    rcases mul_eq_zero.1 this with h | h
    · exact absurd h (by positivity)
    · linarith
  have Z1 : 2 * a + 2 * b = c + 2 * d := by exact_mod_cast R1
  have Z2 : a = 2 * c + d := by exact_mod_cast R2
  have hb' : 2 * b = -3 * c := by omega
  have hq : 2 * (a - c) ^ 2 + c ^ 2 = 2 := by
    have hd' : d = a - 2 * c := by omega
    subst hd'
    linear_combination 2 * hdet + c * hb'
  have hc1 : c ^ 2 ≤ 2 := by nlinarith
  have hc0 : c = 0 := by
    have : -1 ≤ c ∧ c ≤ 1 := by constructor <;> nlinarith
    omega
  have hb0 : b = 0 := by omega
  have hda : d = a := by omega
  have ha1 : a = 1 ∨ a = -1 := by
    have : a * a = 1 := by rw [hda, hc0] at hdet; linarith
    exact Int.eq_one_or_neg_one_of_mul_eq_one' this |>.elim (fun h => Or.inl h.1)
      (fun h => Or.inr h.1)
  rcases nk_aux_eq_pm_one (a := (a : ℝ)) (by rcases ha1 with h | h <;> simp [h]) ha
    (by rw [hb, hb0]; simp) (by rw [hc, hc0]; simp) (by rw [hd, hda]) with h | h
  · exact h1 h
  · exact hm1 h

/-- `E₁ = [[1, -1], [2, -1]] ∈ Γ0(2)`, the elliptic element fixing `u = ε`. -/
private def nk_aux_E12 : SL(2, ℤ) :=
  ⟨!![1, -1; 2, -1], by simp [Matrix.det_fin_two]⟩

private lemma nk_aux_E12_entries :
    (nk_aux_E12 : SL(2, ℝ)) 0 0 = 1 ∧ (nk_aux_E12 : SL(2, ℝ)) 0 1 = -1 ∧
    (nk_aux_E12 : SL(2, ℝ)) 1 0 = 2 ∧ (nk_aux_E12 : SL(2, ℝ)) 1 1 = -1 := by
  simp only [nk_aux_coe_entry]
  simp [nk_aux_E12]

private lemma nk_aux_E12_typeI : IsTypeI 2 (nk_aux_E12 : SL(2, ℝ)) := by
  refine ⟨nk_aux_E12, ?_, rfl⟩
  rw [CongruenceSubgroup.Gamma0_mem]
  decide

private lemma nk_aux_E12_fix : (nk_aux_E12 : SL(2, ℝ)) •
    nk_aux_pt 1 (√2 / 2) (1 + √2) nk_aux_hr2 nk_aux_he2 =
      nk_aux_pt 1 (√2 / 2) (1 + √2) nk_aux_hr2 nk_aux_he2 := by
  obtain ⟨e00, e01, e10, e11⟩ := nk_aux_E12_entries
  apply nk_aux_smul_eq
  · rw [e00, e01, e10, e11, nk_aux_pt2_eps_re, nk_aux_pt2_eps_im]
    norm_num
  · rw [e00, e10, e11, nk_aux_pt2_eps_re, nk_aux_pt2_eps_im]
    norm_num

private lemma nk_aux_E12_ell : IsEll (nk_aux_E12 : SL(2, ℝ)) := by
  obtain ⟨e00, e01, e10, e11⟩ := nk_aux_E12_entries
  unfold IsEll
  rw [Matrix.trace_fin_two, e00, e11]
  norm_num

private lemma nk_aux_bead2_eps : ∃ g ∈ FrickePlus 2, IsEll g ∧
    g • nk_aux_pt 1 (√2 / 2) (1 + √2) nk_aux_hr2 nk_aux_he2 =
      nk_aux_pt 1 (√2 / 2) (1 + √2) nk_aux_hr2 nk_aux_he2 :=
  ⟨_, nk_aux_typeI_mem 2 nk_aux_E12_typeI, nk_aux_E12_ell, nk_aux_E12_fix⟩

private lemma nk_aux_vis2_eps :
    IsVisible 2 (nk_aux_pt 1 (√2 / 2) (1 + √2) nk_aux_hr2 nk_aux_he2) := by
  obtain ⟨e00, e01, e10, e11⟩ := nk_aux_E12_entries
  refine ⟨_, nk_aux_typeI_mem 2 nk_aux_E12_typeI, nk_aux_E12_fix, nk_aux_E12_typeI, ?_, ?_⟩
  · intro h
    rw [h] at e01
    simp at e01
  · intro h
    rw [h] at e01
    simp at e01


/-! ### The floor `p = 5` (`n = 1`, `ε = φ`) -/

private lemma nk_aux_s5 : (√5 : ℝ) ^ 2 = 5 := Real.sq_sqrt (by norm_num)

private lemma nk_aux_phi : Real.goldenRatio = (1 + √5) / 2 := rfl

private lemma nk_aux_floorN51 :
    floorN 5 1 = !![5 * (√5)⁻¹, -(√5)⁻¹; 5 * (√5)⁻¹, 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [floorN, Tmat, wMat, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

private lemma nk_aux_fix5 (x : ℝ) :
    IsBdryFix (floorN 5 1) x ↔ x = 1 / 2 - √5 / 10 ∨ x = 1 / 2 + √5 / 10 := by
  have hs := nk_aux_s5
  have hs0 : (√5 : ℝ) ≠ 0 := by positivity
  have hu : (√5 : ℝ) * (√5)⁻¹ = 1 := mul_inv_cancel₀ hs0
  simp only [IsBdryFix, nk_aux_floorN51, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one]
  constructor
  · rintro ⟨hne, heq⟩
    rw [div_eq_iff hne] at heq
    have h : (x - (1 / 2 - √5 / 10)) * (x - (1 / 2 + √5 / 10)) = 0 := by
      linear_combination (-(√5 / 5)) * heq + (-(x ^ 2 - x + 1 / 5)) * hu + (-1 / 100 : ℝ) * hs
    rcases mul_eq_zero.1 h with h | h
    · left
      linarith
    · right
      linarith
  · intro h
    have hsl : √5 < (5 : ℝ) := by nlinarith
    have hx : x ≠ 0 := by
      rcases h with rfl | rfl
      · intro h0
        linarith
      · positivity
    have hne : 5 * (√5)⁻¹ * x + 0 ≠ 0 := by
      rw [add_zero]
      exact mul_ne_zero (mul_ne_zero (by norm_num) (inv_ne_zero hs0)) hx
    refine ⟨hne, ?_⟩
    rw [div_eq_iff hne]
    rcases h with rfl | rfl <;> linear_combination (-((√5)⁻¹ / 20)) * hs

private lemma nk_aux_hr5 : (0 : ℝ) < √5 / 10 := by positivity

private lemma nk_aux_step5 (t : ℝ) (ht : 0 < t) (ht' : 0 < t / Real.goldenRatio ^ 2) :
    nk_aux_N 5 1 (by norm_num) • nk_aux_pt (1 / 2) (√5 / 10) t nk_aux_hr5 ht =
      nk_aux_pt (1 / 2) (√5 / 10) (t / Real.goldenRatio ^ 2) nk_aux_hr5 ht' := by
  have hs := nk_aux_s5
  have hs0 : (√5 : ℝ) ≠ 0 := by positivity
  have hc : t / Real.goldenRatio ^ 2 = ((3 - √5) / 2) * t := by
    rw [div_eq_iff (by positivity), nk_aux_phi]
    linear_combination (t * (√5 - 1) / 8) * hs
  have hpos : 0 < ((3 - √5) / 2) * t := by rw [← hc]; exact ht'
  rw [nk_aux_pt_congr (h₂ := hpos) hc]
  have hd1 : (1 + t ^ 2) ≠ 0 := by positivity
  have hd2 : (1 + ((3 - √5) / 2 * t) ^ 2) ≠ 0 := by positivity
  apply nk_aux_smul_eq
  · simp only [nk_aux_N_coe, nk_aux_floorN51, Matrix.of_apply, Matrix.cons_val',
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
      nk_aux_pt_re, nk_aux_pt_im]
    field_simp
    linear_combination (-20 * (√5 ^ 2 * t ^ 4 - √5 ^ 2 * t ^ 2 - 6 * √5 * t ^ 4 + 4 * √5 * t ^ 2
      + 9 * t ^ 4 + 13 * t ^ 2 + 4)) * hs
  · simp only [nk_aux_N_coe, nk_aux_floorN51, Matrix.of_apply, Matrix.cons_val',
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
      nk_aux_pt_re, nk_aux_pt_im]
    field_simp
    linear_combination (10 * (√5 * t ^ 2 - 3 * t ^ 2 + 2)) * hs

private lemma nk_aux_pt5_one_re :
    (nk_aux_pt (1 / 2) (√5 / 10) 1 nk_aux_hr5 one_pos).re = 1 / 2 := by
  rw [nk_aux_pt_re]
  norm_num

private lemma nk_aux_pt5_one_im :
    (nk_aux_pt (1 / 2) (√5 / 10) 1 nk_aux_hr5 one_pos).im = √5 / 10 := by
  rw [nk_aux_pt_im]
  norm_num

private lemma nk_aux_pt5_eps_re :
    (nk_aux_pt (1 / 2) (√5 / 10) Real.goldenRatio nk_aux_hr5 Real.goldenRatio_pos).re = 2 / 5 := by
  have hs := nk_aux_s5
  rw [nk_aux_pt_re, nk_aux_phi]
  have hd : (1 + ((1 + √5) / 2) ^ 2 : ℝ) ≠ 0 := by positivity
  field_simp
  linear_combination (-10 * (√5 + 1)) * hs

private lemma nk_aux_pt5_eps_im :
    (nk_aux_pt (1 / 2) (√5 / 10) Real.goldenRatio nk_aux_hr5 Real.goldenRatio_pos).im = 1 / 5 := by
  have hs := nk_aux_s5
  rw [nk_aux_pt_im, nk_aux_phi]
  have hd : (1 + ((1 + √5) / 2) ^ 2 : ℝ) ≠ 0 := by positivity
  field_simp
  linear_combination 10 * hs

/-- `γ₀ = [[3, 1], [5, 2]] ∈ Γ0(5)`. -/
private def nk_aux_g05 : SL(2, ℤ) :=
  ⟨!![3, 1; 5, 2], by simp [Matrix.det_fin_two]⟩

/-- The Fricke-coset involution `F₀ = γ₀ w₅` fixing the top of the axis at `p = 5`. -/
private noncomputable def nk_aux_F05 : SL(2, ℝ) :=
  (nk_aux_g05 : SL(2, ℝ)) * nk_aux_W 5 (by norm_num)

private lemma nk_aux_F05_coe : ((nk_aux_F05 : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) =
    !![5 * (√5)⁻¹, -3 * (√5)⁻¹; 10 * (√5)⁻¹, -5 * (√5)⁻¹] := by
  rw [nk_aux_F05, Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_matrix_coe,
    nk_aux_W_coe]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [nk_aux_g05, wMat, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

private lemma nk_aux_g05_typeI : IsTypeI 5 (nk_aux_g05 : SL(2, ℝ)) := by
  refine ⟨nk_aux_g05, ?_, rfl⟩
  rw [CongruenceSubgroup.Gamma0_mem]
  decide

private lemma nk_aux_bead5_top : ∃ g ∈ FrickePlus 5, IsEll g ∧
    g • nk_aux_pt (1 / 2) (√5 / 10) 1 nk_aux_hr5 one_pos =
      nk_aux_pt (1 / 2) (√5 / 10) 1 nk_aux_hr5 one_pos := by
  have hs := nk_aux_s5
  have hs0 : (√5 : ℝ) ≠ 0 := by positivity
  refine ⟨nk_aux_F05, (FrickePlus 5).mul_mem (nk_aux_typeI_mem 5 nk_aux_g05_typeI)
    (nk_aux_W_mem 5 (by norm_num)), ?_, ?_⟩
  · unfold IsEll
    rw [nk_aux_F05_coe, Matrix.trace_fin_two_of]
    norm_num
  · apply nk_aux_smul_eq
    · simp only [nk_aux_F05_coe, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
        nk_aux_pt5_one_re, nk_aux_pt5_one_im]
      field_simp
      linear_combination 4 * hs
    · simp only [nk_aux_F05_coe, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
        nk_aux_pt5_one_re, nk_aux_pt5_one_im]
      field_simp
      linear_combination (0 : ℝ) * hs

private lemma nk_aux_invis5_top :
    ¬ IsVisible 5 (nk_aux_pt (1 / 2) (√5 / 10) 1 nk_aux_hr5 one_pos) := by
  rintro ⟨g, -, hgz, hI, h1, hm1⟩
  have hs := nk_aux_s5
  obtain ⟨a, b, c, d, ha, hb, hc, hd, hpc, hdet⟩ := nk_aux_typeI_entries hI
  obtain ⟨E1, E2⟩ := nk_aux_fix_eqs hgz
  rw [nk_aux_pt5_one_re, nk_aux_pt5_one_im, ha, hb, hc, hd] at E1
  rw [nk_aux_pt5_one_re, nk_aux_pt5_one_im, ha, hc, hd] at E2
  have R1 : (10 * a + 20 * b : ℝ) = 4 * c + 10 * d := by
    linear_combination 20 * E1 + (-(c : ℝ) / 5) * hs
  have R2 : (a : ℝ) = c + d := by
    have : (√5 / 10) * ((a : ℝ) - c - d) = 0 := by linear_combination E2
    rcases mul_eq_zero.1 this with h | h
    · exact absurd h (by positivity)
    · linarith
  have Z1 : 10 * a + 20 * b = 4 * c + 10 * d := by exact_mod_cast R1
  have Z2 : a = c + d := by exact_mod_cast R2
  have hb' : 10 * b = -3 * c := by omega
  have hq : 5 * (2 * a - c) ^ 2 + c ^ 2 = 20 := by
    have hd' : d = a - c := by omega
    subst hd'
    linear_combination 20 * hdet + 2 * c * hb'
  have hc0 : c = 0 := by
    have : -4 ≤ c ∧ c ≤ 4 := by constructor <;> nlinarith
    omega
  have hb0 : b = 0 := by omega
  have hda : d = a := by omega
  have ha1 : a = 1 ∨ a = -1 := by
    have : a * a = 1 := by rw [hda, hc0] at hdet; linarith
    exact Int.eq_one_or_neg_one_of_mul_eq_one' this |>.elim (fun h => Or.inl h.1)
      (fun h => Or.inr h.1)
  rcases nk_aux_eq_pm_one (a := (a : ℝ)) (by rcases ha1 with h | h <;> simp [h]) ha
    (by rw [hb, hb0]; simp) (by rw [hc, hc0]; simp) (by rw [hd, hda]) with h | h
  · exact h1 h
  · exact hm1 h

/-- `E₁ = [[2, -1], [5, -2]] ∈ Γ0(5)`, the elliptic element fixing `u = φ`. -/
private def nk_aux_E15 : SL(2, ℤ) :=
  ⟨!![2, -1; 5, -2], by simp [Matrix.det_fin_two]⟩

private lemma nk_aux_E15_entries :
    (nk_aux_E15 : SL(2, ℝ)) 0 0 = 2 ∧ (nk_aux_E15 : SL(2, ℝ)) 0 1 = -1 ∧
    (nk_aux_E15 : SL(2, ℝ)) 1 0 = 5 ∧ (nk_aux_E15 : SL(2, ℝ)) 1 1 = -2 := by
  simp only [nk_aux_coe_entry]
  simp [nk_aux_E15]

private lemma nk_aux_E15_typeI : IsTypeI 5 (nk_aux_E15 : SL(2, ℝ)) := by
  refine ⟨nk_aux_E15, ?_, rfl⟩
  rw [CongruenceSubgroup.Gamma0_mem]
  decide

private lemma nk_aux_E15_fix : (nk_aux_E15 : SL(2, ℝ)) •
    nk_aux_pt (1 / 2) (√5 / 10) Real.goldenRatio nk_aux_hr5 Real.goldenRatio_pos =
      nk_aux_pt (1 / 2) (√5 / 10) Real.goldenRatio nk_aux_hr5 Real.goldenRatio_pos := by
  obtain ⟨e00, e01, e10, e11⟩ := nk_aux_E15_entries
  apply nk_aux_smul_eq
  · rw [e00, e01, e10, e11, nk_aux_pt5_eps_re, nk_aux_pt5_eps_im]
    norm_num
  · rw [e00, e10, e11, nk_aux_pt5_eps_re, nk_aux_pt5_eps_im]
    norm_num

private lemma nk_aux_E15_ell : IsEll (nk_aux_E15 : SL(2, ℝ)) := by
  obtain ⟨e00, e01, e10, e11⟩ := nk_aux_E15_entries
  unfold IsEll
  rw [Matrix.trace_fin_two, e00, e11]
  norm_num

private lemma nk_aux_bead5_eps : ∃ g ∈ FrickePlus 5, IsEll g ∧
    g • nk_aux_pt (1 / 2) (√5 / 10) Real.goldenRatio nk_aux_hr5 Real.goldenRatio_pos =
      nk_aux_pt (1 / 2) (√5 / 10) Real.goldenRatio nk_aux_hr5 Real.goldenRatio_pos :=
  ⟨_, nk_aux_typeI_mem 5 nk_aux_E15_typeI, nk_aux_E15_ell, nk_aux_E15_fix⟩

private lemma nk_aux_vis5_eps :
    IsVisible 5 (nk_aux_pt (1 / 2) (√5 / 10) Real.goldenRatio nk_aux_hr5 Real.goldenRatio_pos) := by
  obtain ⟨e00, e01, e10, e11⟩ := nk_aux_E15_entries
  refine ⟨_, nk_aux_typeI_mem 5 nk_aux_E15_typeI, nk_aux_E15_fix, nk_aux_E15_typeI, ?_, ?_⟩
  · intro h
    rw [h] at e01
    simp at e01
  · intro h
    rw [h] at e01
    simp at e01

/-! ## The theorems -/

/-- RA-063b, floor `p = 2` (`n = 2`, `ε = ε₈ = 1 + √2`): Theorem 6.5 for every `k : ℤ`.
Leg `L:RA-063b`; served locus §6.2, Theorem 6.5, (6.15), `B1-PUB.md` l. 1974–1993; served PDF
sha256 prefix `e08954fc`. -/
theorem ra_063b_floor2 :
    IsSemicircle (axis (floorN 2 2)) 1 (√2 / 2) ∧
      ∀ k : ℤ, BeadLaw 2 (floorN 2 2) 1 (√2 / 2) (1 + √2) (1 - √2) k := by
  have hax := nk_aux_axis nk_aux_hr2 nk_aux_fix2
  refine ⟨⟨nk_aux_hr2, Set.ext hax⟩, ?_⟩
  exact nk_aux_main 2 (floorN 2 2) 1 (√2 / 2) (1 + √2) (1 - √2) nk_aux_hr2 nk_aux_he2
    (by linear_combination (-1 : ℝ) * nk_aux_s2) hax (nk_aux_N 2 2 two_pos)
    (nk_aux_N_mem 2 2 two_pos) (fun g hg => (nk_aux_N_conj 2 2 two_pos g hg).1)
    (fun g hg => (nk_aux_N_conj 2 2 two_pos g hg).2) nk_aux_step2 nk_aux_bead2_top
    nk_aux_invis2_top nk_aux_bead2_eps nk_aux_vis2_eps

/-- RA-063b, floor `p = 5` (`n = 1`, `ε = φ`): Theorem 6.5 for every `k : ℤ`.
Leg `L:RA-063b`; served locus §6.2, Theorem 6.5, (6.15), `B1-PUB.md` l. 1974–1993; served PDF
sha256 prefix `e08954fc`. -/
theorem ra_063b_floor5 :
    IsSemicircle (axis (floorN 5 1)) (1 / 2) (√5 / 10) ∧
      ∀ k : ℤ, BeadLaw 5 (floorN 5 1) (1 / 2) (√5 / 10) Real.goldenRatio Real.goldenConj k := by
  have hax := nk_aux_axis nk_aux_hr5 nk_aux_fix5
  refine ⟨⟨nk_aux_hr5, Set.ext hax⟩, ?_⟩
  exact nk_aux_main 5 (floorN 5 1) (1 / 2) (√5 / 10) Real.goldenRatio Real.goldenConj nk_aux_hr5
    Real.goldenRatio_pos Real.goldenRatio_mul_goldenConj hax (nk_aux_N 5 1 (by norm_num))
    (nk_aux_N_mem 5 1 (by norm_num)) (fun g hg => (nk_aux_N_conj 5 1 (by norm_num) g hg).1)
    (fun g hg => (nk_aux_N_conj 5 1 (by norm_num) g hg).2) nk_aux_step5 nk_aux_bead5_top
    nk_aux_invis5_top nk_aux_bead5_eps nk_aux_vis5_eps

/-- RA-063a — Theorem 6.5 as printed: on both floors, at every bead of Observation 6.4
(`-5 ≤ k ≤ 5` at `p = 2`, `-8 ≤ k ≤ 10` at `p = 5`), `k` odd ⇔ visible ⇔ `N(ε ^ k) = -1`.
Leg `L:RA-063a`; served locus §6.2, Theorem 6.5, (6.15), `B1-PUB.md` l. 1974–1993; served PDF
sha256 prefix `e08954fc`. -/
theorem ra_063a_accounting_law :
    (IsSemicircle (axis (floorN 2 2)) 1 (√2 / 2) ∧
      ∀ k : ℤ, -5 ≤ k → k ≤ 5 →
        BeadLaw 2 (floorN 2 2) 1 (√2 / 2) (1 + √2) (1 - √2) k) ∧
    (IsSemicircle (axis (floorN 5 1)) (1 / 2) (√5 / 10) ∧
      ∀ k : ℤ, -8 ≤ k → k ≤ 10 →
        BeadLaw 5 (floorN 5 1) (1 / 2) (√5 / 10) Real.goldenRatio Real.goldenConj k) := by
  exact ⟨⟨ra_063b_floor2.1, fun k _ _ => ra_063b_floor2.2 k⟩,
    ⟨ra_063b_floor5.1, fun k _ _ => ra_063b_floor5.2 k⟩⟩


end RootAtlas.Necklace
