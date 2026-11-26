import Mathlib

/-!
# Unit RootAtlas.AxisStabilizer (`RootAtlas/AxisStabilizer`) — proofs

BEYOND THE AGREED SCOPE.

The Solution module of the unit: it imports `Mathlib` only (not the Challenge module), restates
the Challenge's `open scoped` line, namespace and the twenty definitions `wMat` … `arcFromI`
unchanged, and proves the Challenge's theorems under their names and statement text. Helper
lemmas are `private` and carry the `as_aux_` prefix.

Proof step, PART 1 (of at most six; plan `scratch/L-proofs/PLAN.md`), which closed the whole
step: the Möbius fixed-point algebra and the axis point (copied from
`RootAtlas/Necklace/Solution.lean`), the boundary relation `as_aux_sends` and its calculus, the
endpoint-fixing class with its multiplier and the Euclid lemma (Leg 1 as a Euclid argument), the
point-stabiliser trace law, the half-turn swap, the grading of `Γ0(p)⁺` (after
`RootAtlas/Floors/Solution.lean` `ra_002a_two_cosets`), the circle-image and circle-preservation
lemmas, the setwise stabiliser, the bead ladder at a floor from the floor's data (both floors of
RA-065), the type model of `G(4)` (after `RootAtlas/EvenStages/Solution.lean`), the coordinate `u`
under an endpoint-fixing element, the distance from `i` along the unit semicircle, the point
stabilisers and cone orders of `G(4)`. Proved: `ra_065_floor2`, `ra_065_floor5`,
`ra_080_stabilizer`, `ra_080_cone_points`. None open.
-/

open scoped MatrixGroups UpperHalfPlane

namespace RootAtlas.AxisStabilizer

/-- [Fr] The Fricke involution `w_p = (1/√p) [[0, -1], [p, 0]]` as a real matrix (3.1).
Defining locus: (3.1), `B1-PUB.md` l. 729. Restated from `RootAtlas/Necklace/Challenge.lean`
l. 33. -/
noncomputable def wMat (p : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
  (√(p : ℝ))⁻¹ • !![0, -1; (p : ℝ), 0]

/-- [Fr] `T = [[1, 1], [0, 1]]` as a real matrix (3.5).
Defining locus: (3.5), `B1-PUB.md` l. 756. Restated from Necklace l. 38. -/
def Tmat : Matrix (Fin 2) (Fin 2) ℝ :=
  !![1, 1; 0, 1]

/-- [Fr] The floor element `N = Tⁿ w_p` of Proposition 3.1 (3.5).
Defining locus: (3.5), `B1-PUB.md` l. 752–762; n per floor, (6.19), l. 2060–2066.
Restated from Necklace l. 44. -/
noncomputable def floorN (p n : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
  Tmat ^ n * wMat p

/-- [Fr] `g ∈ SL(2, ℝ)` is the image of an element of `Γ0(p) ⊂ SL(2, ℤ)`.
Defining locus: `B1-PUB.md` l. 725–726. Restated from Necklace l. 49. -/
def IsTypeI (p : ℕ) (g : SL(2, ℝ)) : Prop :=
  ∃ γ : SL(2, ℤ), γ ∈ CongruenceSubgroup.Gamma0 p ∧ (γ : SL(2, ℝ)) = g

/-- [Fr] `Γ0(p)⁺ = ⟨Γ0(p), w_p⟩` as a subgroup of `SL(2, ℝ)` (3.2).
Defining locus: (3.2), `B1-PUB.md` l. 733. Restated from Necklace l. 54. -/
def FrickePlus (p : ℕ) : Subgroup SL(2, ℝ) :=
  Subgroup.closure
    ({g | IsTypeI p g} ∪ {g | (g : Matrix (Fin 2) (Fin 2) ℝ) = wMat p} : Set SL(2, ℝ))

/-- [Bd] Elliptic: `|tr g| < 2`.
Defining locus: `B1-PUB.md` l. 1913; Leg 2, l. 2076–2085. Restated from Necklace l. 60. -/
def IsEll (g : SL(2, ℝ)) : Prop :=
  |(g : Matrix (Fin 2) (Fin 2) ℝ).trace| < 2

/-- [Ax] `x : ℝ` is a fixed point of the Möbius map of `M` on the real line.
Defining locus: `B1-PUB.md` l. 1911. Restated from Necklace l. 65. -/
def IsBdryFix (M : Matrix (Fin 2) (Fin 2) ℝ) (x : ℝ) : Prop :=
  M 1 0 * x + M 1 1 ≠ 0 ∧ (M 0 0 * x + M 0 1) / (M 1 0 * x + M 1 1) = x

/-- [Ax] The axis: the geodesic of `ℍ` between two distinct real fixed points of `M`.
Defining locus: `B1-PUB.md` l. 1911 (Thm 6.8: l. 2045); Prop 7.9 (iii), l. 2462.
Restated from Necklace l. 70. -/
def axis (M : Matrix (Fin 2) (Fin 2) ℝ) : Set ℍ :=
  {z | ∃ x₁ x₂ : ℝ, x₁ ≠ x₂ ∧ IsBdryFix M x₁ ∧ IsBdryFix M x₂ ∧
    (z.re - x₁) * (z.re - x₂) + z.im ^ 2 = 0}

/-- [Ax] `A` is the semicircle of centre `e` and radius `r` (§6.2).
Defining locus: `B1-PUB.md` l. 1922–1923. Restated from Necklace l. 76. -/
def IsSemicircle (A : Set ℍ) (e r : ℝ) : Prop :=
  0 < r ∧ A = {z | (z.re - e) ^ 2 + z.im ^ 2 = r ^ 2}

/-- [Bd] The multiplicative coordinate `u(z) = (r - (x - e)) / y` of (6.14); `u = 1` at the top
of `A`. Defining locus: (6.14), `B1-PUB.md` l. 1926–1928. Restated from Necklace l. 81. -/
noncomputable def uCoord (e r : ℝ) (z : ℍ) : ℝ :=
  (r - (z.re - e)) / z.im

/-- [Bd] A bead: a point of `A` fixed by an elliptic element of `Γ0(p)⁺`.
Defining locus: `B1-PUB.md` l. 1913–1914. Restated from Necklace l. 86. -/
def IsBead (p : ℕ) (A : Set ℍ) (z : ℍ) : Prop :=
  z ∈ A ∧ ∃ g ∈ FrickePlus p, IsEll g ∧ g • z = z

/-- [St] The setwise stabiliser of `A` in `G`: the elements of `G` mapping `A` onto `A`.
Defining locus: Thm 6.8, (6.17), `B1-PUB.md` l. 2046–2048; Prop 7.9 (iv), l. 2472. -/
def StabAxis (G : Subgroup SL(2, ℝ)) (A : Set ℍ) : Set SL(2, ℝ) :=
  {g | g ∈ G ∧ (fun z => g • z) '' A = A}

/-- [St] A half-turn: `g * g = -1` in `SL(2, ℝ)`, i.e. order 2 in `PSL(2, ℝ)` (trace 0).
Defining locus: Thm 6.8, Leg 2, `B1-PUB.md` l. 2076–2078 ("the rotation by π"). -/
def IsHalfTurn (g : SL(2, ℝ)) : Prop :=
  g * g = -1

/-- [St] The reflection set of `A` in `G`: the points of `A` fixed by a half-turn of the
setwise stabiliser. Defining locus: Thm 6.8, (6.18), `B1-PUB.md` l. 2050; l. 2079–2080. -/
def reflSet (G : Subgroup SL(2, ℝ)) (A : Set ℍ) : Set ℍ :=
  {z | z ∈ A ∧ ∃ g ∈ StabAxis G A, IsHalfTurn g ∧ g • z = z}

/-- Theorem 6.8 at the floor `(p, n)`, with `A` the axis of `N = Tⁿ w_p`, of centre `e` and
radius `r`, and `ε` the unit: (6.17) as the set equality `Stab(A) = {±Nᵏ, ±σNᵏ}` with the
clauses that make it `D∞` modulo `±1`, `σ` the half-turn at the top of `A` (`u = 1`); (6.18)
as reflection set = bead set, and bead set = `{u = εᵏ : k ∈ ℤ}` in the coordinate (6.14).
Defining locus: Thm 6.8, (6.17)–(6.18), `B1-PUB.md` l. 2045–2052. -/
def BeadLadder (p n : ℕ) (e r ε : ℝ) : Prop :=
  IsSemicircle (axis (floorN p n)) e r ∧
    ∃ N σ : SL(2, ℝ), (N : Matrix (Fin 2) (Fin 2) ℝ) = floorN p n ∧ N ∈ FrickePlus p ∧
      σ ∈ FrickePlus p ∧ IsHalfTurn σ ∧
      (∃ z ∈ axis (floorN p n), uCoord e r z = 1 ∧ σ • z = z) ∧
      σ * N * σ⁻¹ = N⁻¹ ∧ (∀ k : ℤ, k ≠ 0 → N ^ k ≠ 1 ∧ N ^ k ≠ -1) ∧
      StabAxis (FrickePlus p) (axis (floorN p n)) =
        {g | ∃ k : ℤ, g = N ^ k ∨ g = -(N ^ k) ∨ g = σ * N ^ k ∨ g = -(σ * N ^ k)} ∧
      reflSet (FrickePlus p) (axis (floorN p n)) = {z | IsBead p (axis (floorN p n)) z} ∧
      {z | IsBead p (axis (floorN p n)) z} =
        {z | z ∈ axis (floorN p n) ∧ ∃ k : ℤ, uCoord e r z = ε ^ k} ∧
      uCoord e r '' {z | IsBead p (axis (floorN p n)) z} = Set.range (fun k : ℤ => ε ^ k)


/-- [Hk] `S = [[0, -1], [1, 0]]` in `SL(2, ℝ)`.
Defining locus: (5.2), `B1-PUB.md` l. 1411–1415. Restated from `RootAtlas/Axes/Challenge.lean`
l. 37. -/
noncomputable def heckeS : SL(2, ℝ) :=
  ⟨!![0, -1; 1, 0], by norm_num [Matrix.det_fin_two_of]⟩

/-- [Hk] `T = [[1, λ], [0, 1]]` in `SL(2, ℝ)`.
Defining locus: (5.2), `B1-PUB.md` l. 1411–1415. Restated from Axes l. 41. -/
noncomputable def heckeT (lam : ℝ) : SL(2, ℝ) :=
  ⟨!![1, lam; 0, 1], by norm_num [Matrix.det_fin_two_of]⟩

/-- [Hk] The Hecke group `⟨S, T⟩ ≤ SL(2, ℝ)`; at `λ = λ_q = 2 cos(π/q)` its image in
`PSL(2, ℝ)` is the paper's `G(q)`. Defining locus: (2.1), `B1-PUB.md` l. 335–338; (5.2),
l. 1411–1415. Restated from Axes l. 46. -/
noncomputable def heckeGroup (lam : ℝ) : Subgroup SL(2, ℝ) :=
  Subgroup.closure {heckeS, heckeT lam}

/-- [Hk] `z` is a cone point of order `m` of `G`: the stabiliser of `z` in `G`, modulo `±1`, is
cyclic of order `m` — some element fixing `z` has order exactly `m` modulo `±1`, and every
element fixing `z` has `g ^ m = ±1`. Defining locus: Prop 7.9 (ii), `B1-PUB.md` l. 2459–2460
("that point's cyclic stabilizer of order 4"); (iv), l. 2468–2471. -/
def IsConeOrder (G : Subgroup SL(2, ℝ)) (m : ℕ) (z : ℍ) : Prop :=
  (∃ g ∈ G, g • z = z ∧ (g ^ m = 1 ∨ g ^ m = -1) ∧
      ∀ j : ℕ, 0 < j → j < m → g ^ j ≠ 1 ∧ g ^ j ≠ -1) ∧
    ∀ g ∈ G, g • z = z → g ^ m = 1 ∨ g ^ m = -1

/-- [Hk] The unit-speed coordinate along the axis of `TST` in `G(4)`, unsigned: hyperbolic
distance from `i`, its origin. Defining locus: Prop 7.9 (iv), `B1-PUB.md` l. 2469. -/
noncomputable def arcFromI (z : ℍ) : ℝ :=
  dist UpperHalfPlane.I z

/-! ## Helpers (private, prefix `as_aux_`) -/

open Matrix

/-! ### D1 — the Möbius fixed-point algebra (after `RootAtlas/Necklace/Solution.lean`) -/

/-- The determinant of `g ∈ SL(2, ℝ)` in entries. -/
private lemma as_aux_det (g : SL(2, ℝ)) : g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := by
  have := g.det_coe
  rwa [Matrix.det_fin_two] at this

/-- Entries of a product. -/
private lemma as_aux_mul_apply (g h : SL(2, ℝ)) (i j : Fin 2) :
    (g * h) i j = g i 0 * h 0 j + g i 1 * h 1 j := by
  rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.mul_apply, Fin.sum_univ_two]

/-- Entries of an inverse. -/
private lemma as_aux_inv_apply (g : SL(2, ℝ)) :
    g⁻¹ 0 0 = g 1 1 ∧ g⁻¹ 0 1 = -g 0 1 ∧ g⁻¹ 1 0 = -g 1 0 ∧ g⁻¹ 1 1 = g 0 0 := by
  simp [Matrix.SpecialLinearGroup.coe_inv, Matrix.adjugate_fin_two]

/-- Entries of a negative. -/
private lemma as_aux_neg_apply (g : SL(2, ℝ)) (i j : Fin 2) : (-g) i j = -(g i j) := by
  rw [Matrix.SpecialLinearGroup.coe_neg, Matrix.neg_apply]

/-- The trace in entries. -/
private lemma as_aux_trace (g : SL(2, ℝ)) :
    (g : Matrix (Fin 2) (Fin 2) ℝ).trace = g 0 0 + g 1 1 := by
  rw [Matrix.trace_fin_two]

/-- Copied from `RootAtlas/Necklace/Solution.lean` l. 105 (`nk_aux_denom_ne`). -/
private lemma as_aux_denom_ne (g : SL(2, ℝ)) (z : ℍ) :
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
  have hdet := as_aux_det g
  rw [hc, hd] at hdet
  norm_num at hdet

/-- Copied from `RootAtlas/Necklace/Solution.lean` l. 126 (`nk_aux_smul_eq`). -/
private lemma as_aux_smul_eq {g : SL(2, ℝ)} {z w : ℍ}
    (hre : g 0 0 * z.re + g 0 1 = w.re * (g 1 0 * z.re + g 1 1) - w.im * (g 1 0 * z.im))
    (him : g 0 0 * z.im = w.re * (g 1 0 * z.im) + w.im * (g 1 0 * z.re + g 1 1)) :
    g • z = w := by
  apply UpperHalfPlane.ext
  rw [UpperHalfPlane.coe_specialLinearGroup_apply]
  simp only [Algebra.algebraMap_self, RingHom.id_apply]
  rw [div_eq_iff (as_aux_denom_ne g z)]
  apply Complex.ext
  · simp only [Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      Complex.add_im, Complex.mul_im, UpperHalfPlane.coe_re, UpperHalfPlane.coe_im]
    linarith
  · simp only [Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      Complex.add_im, Complex.mul_im, UpperHalfPlane.coe_re, UpperHalfPlane.coe_im]
    linarith

/-- The two real equations of `g • z = w`; generalises `nk_aux_fix_eqs` of
`RootAtlas/Necklace/Solution.lean` l. 143 from `w = z` to any `w`. -/
private lemma as_aux_smul_eqs {g : SL(2, ℝ)} {z w : ℍ} (h : g • z = w) :
    g 0 0 * z.re + g 0 1 = w.re * (g 1 0 * z.re + g 1 1) - w.im * (g 1 0 * z.im) ∧
    g 0 0 * z.im = w.re * (g 1 0 * z.im) + w.im * (g 1 0 * z.re + g 1 1) := by
  have h' : ((g • z : ℍ) : ℂ) = (w : ℂ) := by rw [h]
  rw [UpperHalfPlane.coe_specialLinearGroup_apply] at h'
  simp only [Algebra.algebraMap_self, RingHom.id_apply] at h'
  rw [div_eq_iff (as_aux_denom_ne g z)] at h'
  have h1 := congrArg Complex.re h'
  have h2 := congrArg Complex.im h'
  simp only [Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
    Complex.add_im, Complex.mul_im, UpperHalfPlane.coe_re, UpperHalfPlane.coe_im] at h1 h2
  constructor <;> linarith

/-- `g = ±1` from its entries; copied from `RootAtlas/Necklace/Solution.lean` l. 532
(`nk_aux_eq_pm_one`). -/
private lemma as_aux_eq_pm_one {g : SL(2, ℝ)} {a : ℝ} (ha : a = 1 ∨ a = -1) (h00 : g 0 0 = a)
    (h01 : g 0 1 = 0) (h10 : g 1 0 = 0) (h11 : g 1 1 = a) : g = 1 ∨ g = -1 := by
  rcases ha with rfl | rfl
  · left
    ext i j
    fin_cases i <;> fin_cases j <;> simp [h00, h01, h10, h11]
  · right
    ext i j
    fin_cases i <;> fin_cases j <;> simp [h00, h01, h10, h11]

/-! ### D1 — the axis point with `u = t` (copied from `RootAtlas/Necklace/Solution.lean`
l. 253–325) -/

private noncomputable def as_aux_pt (e r t : ℝ) (hr : 0 < r) (ht : 0 < t) : ℍ :=
  ⟨⟨e + r * (1 - t ^ 2) / (1 + t ^ 2), 2 * r * t / (1 + t ^ 2)⟩, by
    change 0 < 2 * r * t / (1 + t ^ 2)
    positivity⟩

private lemma as_aux_pt_re (e r t : ℝ) (hr : 0 < r) (ht : 0 < t) :
    (as_aux_pt e r t hr ht).re = e + r * (1 - t ^ 2) / (1 + t ^ 2) := rfl

private lemma as_aux_pt_im (e r t : ℝ) (hr : 0 < r) (ht : 0 < t) :
    (as_aux_pt e r t hr ht).im = 2 * r * t / (1 + t ^ 2) := rfl

private lemma as_aux_pt_congr {e r t₁ t₂ : ℝ} {hr : 0 < r} {h₁ : 0 < t₁} {h₂ : 0 < t₂}
    (h : t₁ = t₂) : as_aux_pt e r t₁ hr h₁ = as_aux_pt e r t₂ hr h₂ := by
  subst h
  rfl

private lemma as_aux_pt_circle (e r t : ℝ) (hr : 0 < r) (ht : 0 < t) :
    ((as_aux_pt e r t hr ht).re - e) ^ 2 + (as_aux_pt e r t hr ht).im ^ 2 = r ^ 2 := by
  rw [as_aux_pt_re, as_aux_pt_im]
  have hd : (1 + t ^ 2) ≠ 0 := by positivity
  field_simp
  ring

private lemma as_aux_pt_u (e r t : ℝ) (hr : 0 < r) (ht : 0 < t) :
    uCoord e r (as_aux_pt e r t hr ht) = t := by
  unfold uCoord
  rw [as_aux_pt_re, as_aux_pt_im]
  have hd : (1 + t ^ 2) ≠ 0 := by positivity
  have hr0 : r ≠ 0 := hr.ne'
  have ht0 : t ≠ 0 := ht.ne'
  field_simp
  ring

private lemma as_aux_pt_unique {e r t : ℝ} (hr : 0 < r) (ht : 0 < t) (z : ℍ)
    (hz : (z.re - e) ^ 2 + z.im ^ 2 = r ^ 2) (hu : uCoord e r z = t) :
    z = as_aux_pt e r t hr ht := by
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
  have hre : z.re = (as_aux_pt e r t hr ht).re := by
    rw [as_aux_pt_re]
    linarith
  have him : z.im = (as_aux_pt e r t hr ht).im := by
    rw [as_aux_pt_im, eq_div_iff hd]
    linear_combination (-(1 + t ^ 2)) * h1 + t * ha
  exact UpperHalfPlane.ext (Complex.ext hre him)

/-- On the semicircle of centre `e`, radius `r`, the coordinate `u` is positive. -/
private lemma as_aux_u_pos {e r : ℝ} (z : ℍ) (hz : (z.re - e) ^ 2 + z.im ^ 2 = r ^ 2)
    (hr : 0 < r) : 0 < uCoord e r z := by
  unfold uCoord
  have hy := z.im_pos
  apply div_pos _ hy
  have : (z.re - e) ^ 2 < r ^ 2 := by nlinarith
  nlinarith [abs_lt.1 (abs_lt_of_sq_lt_sq this hr.le)]

/-- Every point of the semicircle is the point `as_aux_pt` at its own coordinate. -/
private lemma as_aux_eq_pt {e r : ℝ} (hr : 0 < r) (z : ℍ)
    (hz : (z.re - e) ^ 2 + z.im ^ 2 = r ^ 2) :
    z = as_aux_pt e r (uCoord e r z) hr (as_aux_u_pos z hz hr) :=
  as_aux_pt_unique hr _ z hz rfl

/-- Copied from `RootAtlas/Necklace/Solution.lean` l. 312 (`nk_aux_axis`). -/
private lemma as_aux_axis {M : Matrix (Fin 2) (Fin 2) ℝ} {e r : ℝ} (hr : 0 < r)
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

/-! ### D2 — the boundary relation `sends g x y`: `g` carries `x ∈ ℝ` to `y ∈ ℝ` -/

/-- `g = [[a, b], [c, d]]` carries the boundary point `x` to `y`: `a x + b = y (c x + d)`. -/
private def as_aux_sends (g : SL(2, ℝ)) (x y : ℝ) : Prop :=
  g 0 0 * x + g 0 1 = y * (g 1 0 * x + g 1 1)

private lemma as_aux_sends_ne {g : SL(2, ℝ)} {x y : ℝ} (h : as_aux_sends g x y) :
    g 1 0 * x + g 1 1 ≠ 0 := by
  intro h0
  have hd := as_aux_det g
  unfold as_aux_sends at h
  rw [h0, mul_zero] at h
  have : (1 : ℝ) = g 0 0 * (g 1 0 * x + g 1 1) - g 1 0 * (g 0 0 * x + g 0 1) := by
    linear_combination -hd
  rw [h0, h] at this
  norm_num at this

private lemma as_aux_sends_mul {g h : SL(2, ℝ)} {x y w : ℝ} (hh : as_aux_sends h x y)
    (hg : as_aux_sends g y w) : as_aux_sends (g * h) x w := by
  unfold as_aux_sends at *
  simp only [as_aux_mul_apply]
  linear_combination (g 0 0 - w * g 1 0) * hh + (h 1 0 * x + h 1 1) * hg

private lemma as_aux_sends_inv {g : SL(2, ℝ)} {x y : ℝ} (h : as_aux_sends g x y) :
    as_aux_sends g⁻¹ y x := by
  unfold as_aux_sends at *
  obtain ⟨i00, i01, i10, i11⟩ := as_aux_inv_apply g
  rw [i00, i01, i10, i11]
  linear_combination (-1 : ℝ) * h

private lemma as_aux_sends_neg {g : SL(2, ℝ)} {x y : ℝ} :
    as_aux_sends (-g) x y ↔ as_aux_sends g x y := by
  unfold as_aux_sends
  simp only [as_aux_neg_apply]
  constructor <;> intro h <;> linarith

private lemma as_aux_sends_one (x : ℝ) : as_aux_sends 1 x x := by
  unfold as_aux_sends
  simp

private lemma as_aux_sends_unique {g : SL(2, ℝ)} {x y y' : ℝ} (h : as_aux_sends g x y)
    (h' : as_aux_sends g x y') : y = y' := by
  have hne := as_aux_sends_ne h
  unfold as_aux_sends at h h'
  have : (y - y') * (g 1 0 * x + g 1 1) = 0 := by linear_combination h' - h
  rcases mul_eq_zero.1 this with h0 | h0
  · linarith
  · exact absurd h0 hne

private lemma as_aux_sends_inj {g : SL(2, ℝ)} {x x' y : ℝ} (h : as_aux_sends g x y)
    (h' : as_aux_sends g x' y) : x = x' :=
  as_aux_sends_unique (as_aux_sends_inv h) (as_aux_sends_inv h')

/-! ### D3 — the endpoint-fixing class and its multiplier -/

/-- The elements fixing both boundary points `x₁`, `x₂`. -/
private def as_aux_FixG (x₁ x₂ : ℝ) : Subgroup SL(2, ℝ) where
  carrier := {g | as_aux_sends g x₁ x₁ ∧ as_aux_sends g x₂ x₂}
  mul_mem' ha hb := ⟨as_aux_sends_mul hb.1 ha.1, as_aux_sends_mul hb.2 ha.2⟩
  one_mem' := ⟨as_aux_sends_one x₁, as_aux_sends_one x₂⟩
  inv_mem' ha := ⟨as_aux_sends_inv ha.1, as_aux_sends_inv ha.2⟩

private lemma as_aux_mem_FixG {x₁ x₂ : ℝ} {g : SL(2, ℝ)} :
    g ∈ as_aux_FixG x₁ x₂ ↔ as_aux_sends g x₁ x₁ ∧ as_aux_sends g x₂ x₂ := Iff.rfl

private lemma as_aux_neg_mem_FixG {x₁ x₂ : ℝ} {g : SL(2, ℝ)} (h : g ∈ as_aux_FixG x₁ x₂) :
    -g ∈ as_aux_FixG x₁ x₂ :=
  ⟨as_aux_sends_neg.2 h.1, as_aux_sends_neg.2 h.2⟩

/-- The multiplier of `g` at the fixed boundary point `x₂`: `g (x₂, 1) = μ (x₂, 1)`. -/
private def as_aux_mu (x₂ : ℝ) (g : SL(2, ℝ)) : ℝ :=
  g 1 0 * x₂ + g 1 1

private lemma as_aux_mu_mul {x₂ : ℝ} (g : SL(2, ℝ)) {h : SL(2, ℝ)} (hh : as_aux_sends h x₂ x₂) :
    as_aux_mu x₂ (g * h) = as_aux_mu x₂ g * as_aux_mu x₂ h := by
  unfold as_aux_mu
  unfold as_aux_sends at hh
  simp only [as_aux_mul_apply]
  linear_combination g 1 0 * hh

private lemma as_aux_mu_one (x₂ : ℝ) : as_aux_mu x₂ 1 = 1 := by
  unfold as_aux_mu
  simp

private lemma as_aux_mu_neg (x₂ : ℝ) (g : SL(2, ℝ)) : as_aux_mu x₂ (-g) = -as_aux_mu x₂ g := by
  unfold as_aux_mu
  simp only [as_aux_neg_apply]
  ring

private lemma as_aux_mu_inv {x₂ : ℝ} {g : SL(2, ℝ)} (hg : as_aux_sends g x₂ x₂) :
    as_aux_mu x₂ g⁻¹ = (as_aux_mu x₂ g)⁻¹ := by
  have h := as_aux_mu_mul g⁻¹ hg
  rw [inv_mul_cancel, as_aux_mu_one] at h
  have hne : as_aux_mu x₂ g ≠ 0 := as_aux_sends_ne hg
  field_simp
  linarith

/-- The entries of an endpoint-fixing element: `a = c (x₁ + x₂) + d`, `b = -c x₁ x₂`. -/
private lemma as_aux_fix_entries {x₁ x₂ : ℝ} (hx : x₁ ≠ x₂) {g : SL(2, ℝ)}
    (hg : g ∈ as_aux_FixG x₁ x₂) :
    g 0 0 = g 1 0 * (x₁ + x₂) + g 1 1 ∧ g 0 1 = -(g 1 0 * x₁ * x₂) := by
  obtain ⟨h1, h2⟩ := hg
  unfold as_aux_sends at h1 h2
  have hx' : x₁ - x₂ ≠ 0 := sub_ne_zero.2 hx
  have ha : g 0 0 = g 1 0 * (x₁ + x₂) + g 1 1 := by
    have : (x₁ - x₂) * (g 0 0 - (g 1 0 * (x₁ + x₂) + g 1 1)) = 0 := by
      linear_combination h1 - h2
    rcases mul_eq_zero.1 this with h | h
    · exact absurd h hx'
    · linarith
  refine ⟨ha, ?_⟩
  rw [ha] at h1
  linear_combination h1

/-- The product of the two multipliers is `det = 1`. -/
private lemma as_aux_fix_mu_mul {x₁ x₂ : ℝ} (hx : x₁ ≠ x₂) {g : SL(2, ℝ)}
    (hg : g ∈ as_aux_FixG x₁ x₂) :
    (g 1 0 * x₁ + g 1 1) * as_aux_mu x₂ g = 1 := by
  obtain ⟨ha, hb⟩ := as_aux_fix_entries hx hg
  have hd := as_aux_det g
  unfold as_aux_mu
  rw [ha, hb] at hd
  linear_combination hd

/-- The trace of an endpoint-fixing element is `μ + μ⁻¹`. -/
private lemma as_aux_fix_trace {x₁ x₂ : ℝ} (hx : x₁ ≠ x₂) {g : SL(2, ℝ)}
    (hg : g ∈ as_aux_FixG x₁ x₂) :
    (g : Matrix (Fin 2) (Fin 2) ℝ).trace = as_aux_mu x₂ g + (as_aux_mu x₂ g)⁻¹ := by
  have hm := as_aux_fix_mu_mul hx hg
  have hne : as_aux_mu x₂ g ≠ 0 := by
    intro h0
    rw [h0, mul_zero] at hm
    exact zero_ne_one hm
  have hinv : (as_aux_mu x₂ g)⁻¹ = g 1 0 * x₁ + g 1 1 := by
    exact inv_eq_of_mul_eq_one_right (by rw [mul_comm]; exact hm)
  rw [hinv, as_aux_trace, (as_aux_fix_entries hx hg).1]
  unfold as_aux_mu
  ring

/-- An endpoint-fixing element with multiplier `1` is the identity. -/
private lemma as_aux_fix_eq_one {x₁ x₂ : ℝ} (hx : x₁ ≠ x₂) {g : SL(2, ℝ)}
    (hg : g ∈ as_aux_FixG x₁ x₂) (h1 : as_aux_mu x₂ g = 1) : g = 1 := by
  have hm := as_aux_fix_mu_mul hx hg
  obtain ⟨ha, hb⟩ := as_aux_fix_entries hx hg
  rw [h1, mul_one] at hm
  unfold as_aux_mu at h1
  have hx' : x₁ - x₂ ≠ 0 := sub_ne_zero.2 hx
  have hc : g 1 0 = 0 := by
    have : g 1 0 * (x₁ - x₂) = 0 := by linear_combination hm - h1
    rcases mul_eq_zero.1 this with h | h
    · exact h
    · exact absurd h hx'
  have hd : g 1 1 = 1 := by rw [hc] at h1; linarith
  rcases as_aux_eq_pm_one (a := 1) (Or.inl rfl) (by rw [ha, hc, hd]; ring)
    (by rw [hb, hc]; ring) hc hd with h | h
  · exact h
  · exfalso
    have := congrArg (fun m : SL(2, ℝ) => m 1 1) h
    simp only [as_aux_neg_apply] at this
    rw [hd] at this
    norm_num at this

/-- The multiplier of an integer power. -/
private lemma as_aux_mu_zpow {x₁ x₂ : ℝ} {N : SL(2, ℝ)} (hN : N ∈ as_aux_FixG x₁ x₂) (k : ℤ) :
    as_aux_mu x₂ (N ^ k) = as_aux_mu x₂ N ^ k := by
  induction k using Int.induction_on with
  | zero => simp [as_aux_mu_one]
  | succ i ih =>
    rw [_root_.zpow_add_one, as_aux_mu_mul _ hN.2, ih,
      zpow_add_one₀ (show as_aux_mu x₂ N ≠ 0 from as_aux_sends_ne hN.2)]
  | pred i ih =>
    rw [_root_.zpow_sub_one, as_aux_mu_mul _ (as_aux_sends_inv hN.2), ih, as_aux_mu_inv hN.2,
      zpow_sub_one₀ (show as_aux_mu x₂ N ≠ 0 from as_aux_sends_ne hN.2)]

/-! ### D4 — the Euclid lemma (Leg 1 of Theorem 6.8 as a Euclid argument) -/

/-- `t + t⁻¹ ≥ 2` for `t > 0`, with equality only at `t = 1`. -/
private lemma as_aux_add_inv_eq_two {t : ℝ} (ht : 0 < t) (h : t + t⁻¹ = 2) : t = 1 := by
  have ht0 : t ≠ 0 := ht.ne'
  have : (t - 1) ^ 2 = 0 := by
    field_simp at h
    linear_combination h
  have := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 this
  linarith

private lemma as_aux_two_le_add_inv {t : ℝ} (ht : 0 < t) : 2 ≤ t + t⁻¹ := by
  have ht0 : t ≠ 0 := ht.ne'
  rw [← sub_nonneg]
  have : t + t⁻¹ - 2 = (t - 1) ^ 2 / t := by
    field_simp
    ring
  rw [this]
  positivity

private lemma as_aux_add_inv_lt {m ε : ℝ} (hm : 1 ≤ m) (hmε : m < ε) :
    m + m⁻¹ < ε + ε⁻¹ := by
  have hm0 : 0 < m := by linarith
  have hε0 : 0 < ε := by linarith
  have key : ε + ε⁻¹ - (m + m⁻¹) = (ε - m) * (ε * m - 1) / (ε * m) := by
    field_simp
    ring
  have : 0 < (ε - m) * (ε * m - 1) / (ε * m) := by
    apply div_pos _ (by positivity)
    apply mul_pos (by linarith)
    nlinarith
  linarith

/-- **The Euclid lemma.** In a subgroup `G ∋ -1` with the trace gap "no trace in
`[2, ε + ε⁻¹)` other than `2`", an element `N ∈ G` fixing both endpoints with multiplier `ε > 1`
gives every endpoint-fixing element of `G` as `±Nᵏ`. -/
private lemma as_aux_euclid {x₁ x₂ : ℝ} (hx : x₁ ≠ x₂) (G : Subgroup SL(2, ℝ))
    (hneg : (-1 : SL(2, ℝ)) ∈ G) {N : SL(2, ℝ)} (hN : N ∈ G) (hNF : N ∈ as_aux_FixG x₁ x₂)
    {ε : ℝ} (hε : 1 < ε) (hμ : as_aux_mu x₂ N = ε)
    (hgap : ∀ g ∈ G, 2 ≤ (g : Matrix (Fin 2) (Fin 2) ℝ).trace →
      (g : Matrix (Fin 2) (Fin 2) ℝ).trace < ε + ε⁻¹ →
        (g : Matrix (Fin 2) (Fin 2) ℝ).trace = 2)
    {g : SL(2, ℝ)} (hg : g ∈ G) (hgF : g ∈ as_aux_FixG x₁ x₂) :
    ∃ k : ℤ, g = N ^ k ∨ g = -(N ^ k) := by
  have hμ0 : as_aux_mu x₂ g ≠ 0 := as_aux_sends_ne hgF.2
  have hε0 : 0 < ε := by linarith
  obtain ⟨k, hk1, hk2⟩ := exists_mem_Ico_zpow (abs_pos.2 hμ0) hε
  have hek : 0 < ε ^ k := zpow_pos hε0 k
  set g₁ := g * N ^ (-k) with hg₁
  have hg₁G : g₁ ∈ G := G.mul_mem hg (G.zpow_mem hN _)
  have hg₁F : g₁ ∈ as_aux_FixG x₁ x₂ :=
    (as_aux_FixG x₁ x₂).mul_mem hgF ((as_aux_FixG x₁ x₂).zpow_mem hNF _)
  have hμ₁ : as_aux_mu x₂ g₁ = as_aux_mu x₂ g / ε ^ k := by
    rw [hg₁, as_aux_mu_mul _ ((as_aux_FixG x₁ x₂).zpow_mem hNF _).2, as_aux_mu_zpow hNF, hμ,
      _root_.zpow_neg, div_eq_mul_inv]
  have hback : g = g₁ * N ^ k := by
    rw [hg₁, mul_assoc, ← _root_.zpow_add, neg_add_cancel, zpow_zero, mul_one]
  -- the normalised element, with positive multiplier `m = |μ| / εᵏ`
  have hm1 : 1 ≤ |as_aux_mu x₂ g| / ε ^ k := by rw [le_div_iff₀ hek]; linarith
  have hm2 : |as_aux_mu x₂ g| / ε ^ k < ε := by
    rw [div_lt_iff₀ hek, mul_comm, ← zpow_add_one₀ hε0.ne']
    exact hk2
  have key : ∀ g₂ : SL(2, ℝ), g₂ ∈ G → g₂ ∈ as_aux_FixG x₁ x₂ →
      as_aux_mu x₂ g₂ = |as_aux_mu x₂ g| / ε ^ k → g₂ = 1 := by
    intro g₂ hG hF hmu
    have hm0 : 0 < |as_aux_mu x₂ g| / ε ^ k := by linarith
    have htr := as_aux_fix_trace hx hF
    rw [hmu] at htr
    have h2 := hgap g₂ hG (by rw [htr]; exact as_aux_two_le_add_inv hm0)
      (by rw [htr]; exact as_aux_add_inv_lt hm1 hm2)
    rw [htr] at h2
    exact as_aux_fix_eq_one hx hF (by rw [hmu]; exact as_aux_add_inv_eq_two hm0 h2)
  refine ⟨k, ?_⟩
  rcases le_or_gt 0 (as_aux_mu x₂ g) with hpos | hneg'
  · left
    have : g₁ = 1 := key g₁ hg₁G hg₁F (by rw [hμ₁, abs_of_nonneg hpos])
    rw [hback, this, one_mul]
  · right
    have : -g₁ = 1 := key (-g₁) (by simpa using G.mul_mem hneg hg₁G)
      (as_aux_neg_mem_FixG hg₁F) (by rw [as_aux_mu_neg, hμ₁, abs_of_neg hneg', neg_div])
    rw [hback, ← neg_neg g₁, this, neg_mul, one_mul]

/-! ### D5 — point stabilisers, half-turns, Cayley–Hamilton -/

/-- An element fixing `z ∈ ℍ`: `a = 2 c x + d` and `b = -c (x² + y²)`. -/
private lemma as_aux_fixpt_entries {g : SL(2, ℝ)} {z : ℍ} (h : g • z = z) :
    g 0 0 = 2 * g 1 0 * z.re + g 1 1 ∧ g 0 1 = -(g 1 0 * (z.re ^ 2 + z.im ^ 2)) := by
  obtain ⟨E1, E2⟩ := as_aux_smul_eqs h
  have hy := z.im_pos
  have ha : g 0 0 = 2 * g 1 0 * z.re + g 1 1 := by
    have : z.im * (g 0 0 - (2 * g 1 0 * z.re + g 1 1)) = 0 := by linear_combination E2
    rcases mul_eq_zero.1 this with h0 | h0
    · exact absurd h0 hy.ne'
    · linarith
  refine ⟨ha, ?_⟩
  rw [ha] at E1
  linear_combination E1

/-- **The point-stabiliser trace law**: `g • z = z` gives `tr² = 4 - 4 c² y²`. -/
private lemma as_aux_fixpt_trace_sq {g : SL(2, ℝ)} {z : ℍ} (h : g • z = z) :
    (g 0 0 + g 1 1) ^ 2 = 4 - 4 * g 1 0 ^ 2 * z.im ^ 2 := by
  obtain ⟨ha, hb⟩ := as_aux_fixpt_entries h
  have hd := as_aux_det g
  rw [ha, hb] at hd
  rw [ha]
  linear_combination 4 * hd

/-- An element of `SL(2, ℝ)` fixing a point of `ℍ` is elliptic or `±1`. -/
private lemma as_aux_fixpt_cases {g : SL(2, ℝ)} {z : ℍ} (h : g • z = z) :
    |(g : Matrix (Fin 2) (Fin 2) ℝ).trace| < 2 ∨ g = 1 ∨ g = -1 := by
  have hsq := as_aux_fixpt_trace_sq h
  obtain ⟨ha, hb⟩ := as_aux_fixpt_entries h
  have hy := z.im_pos
  rw [as_aux_trace]
  by_cases hc : g 1 0 = 0
  · right
    have hd := as_aux_det g
    rw [ha, hb, hc] at hd
    have hdd : g 1 1 * g 1 1 = 1 := by linear_combination hd
    have h11 : g 1 1 = 1 ∨ g 1 1 = -1 := mul_self_eq_one_iff.1 hdd
    exact as_aux_eq_pm_one h11 (by rw [ha, hc]; ring) (by rw [hb, hc]; ring) hc rfl
  · left
    have hc2 : 0 < g 1 0 ^ 2 * z.im ^ 2 := by positivity
    have hlt : (g 0 0 + g 1 1) ^ 2 < 2 ^ 2 := by nlinarith
    exact abs_lt_of_sq_lt_sq hlt (by norm_num)

/-- A trace-zero element fixing a point `z` of the semicircle of centre `e`, radius `r` swaps
the endpoints `e - r`, `e + r` (it is the half-turn at `z`). -/
private lemma as_aux_halfturn_swap {g : SL(2, ℝ)} {z : ℍ} {e r : ℝ} (h : g • z = z)
    (ht : g 0 0 + g 1 1 = 0) (hz : (z.re - e) ^ 2 + z.im ^ 2 = r ^ 2) :
    as_aux_sends g (e - r) (e + r) ∧ as_aux_sends g (e + r) (e - r) := by
  obtain ⟨ha, hb⟩ := as_aux_fixpt_entries h
  have hd : g 1 1 = -(g 1 0 * z.re) := by linear_combination (ht - ha) / 2
  have ha' : g 0 0 = g 1 0 * z.re := by rw [ha, hd]; ring
  unfold as_aux_sends
  rw [ha', hb, hd]
  constructor <;> linear_combination (-(g 1 0)) * hz

/-- Cayley–Hamilton at trace `0`: `g * g = -1`. -/
private lemma as_aux_sq_of_trace_zero {g : SL(2, ℝ)} (ht : g 0 0 + g 1 1 = 0) : g * g = -1 := by
  have hd := as_aux_det g
  ext i j
  rw [as_aux_mul_apply]
  fin_cases i <;> fin_cases j <;>
    simp only [Fin.zero_eta, Fin.mk_one, Matrix.SpecialLinearGroup.coe_neg,
      Matrix.SpecialLinearGroup.coe_one, Matrix.neg_apply, Matrix.one_apply_eq,
      Matrix.one_apply_ne (show (0 : Fin 2) ≠ 1 by decide),
      Matrix.one_apply_ne (show (1 : Fin 2) ≠ 0 by decide), neg_zero] <;>
    first
    | linear_combination (-1 : ℝ) * hd + g 0 0 * ht
    | linear_combination g 0 1 * ht
    | linear_combination g 1 0 * ht
    | linear_combination g 1 1 * ht - hd

/-- The trace of a square. -/
private lemma as_aux_trace_mul_self (g : SL(2, ℝ)) :
    (g * g) 0 0 + (g * g) 1 1 = (g 0 0 + g 1 1) ^ 2 - 2 := by
  have hd := as_aux_det g
  simp only [as_aux_mul_apply]
  linear_combination (-2 : ℝ) * hd

/-- A half-turn has trace `0`. -/
private lemma as_aux_trace_of_halfTurn {g : SL(2, ℝ)} (h : IsHalfTurn g) : g 0 0 + g 1 1 = 0 := by
  unfold IsHalfTurn at h
  have e01 := congrArg (fun m : SL(2, ℝ) => m 0 1) h
  have e10 := congrArg (fun m : SL(2, ℝ) => m 1 0) h
  have e00 := congrArg (fun m : SL(2, ℝ) => m 0 0) h
  simp only [as_aux_mul_apply, as_aux_neg_apply, Matrix.SpecialLinearGroup.coe_one,
    Matrix.one_apply_eq, Matrix.one_apply_ne (show (0 : Fin 2) ≠ 1 by decide),
    Matrix.one_apply_ne (show (1 : Fin 2) ≠ 0 by decide), neg_zero] at e01 e10 e00
  by_contra hne
  have hb : g 0 1 = 0 := by
    have : g 0 1 * (g 0 0 + g 1 1) = 0 := by linear_combination e01
    rcases mul_eq_zero.1 this with h0 | h0
    · exact h0
    · exact absurd h0 hne
  have hc : g 1 0 = 0 := by
    have : g 1 0 * (g 0 0 + g 1 1) = 0 := by linear_combination e10
    rcases mul_eq_zero.1 this with h0 | h0
    · exact h0
    · exact absurd h0 hne
  rw [hb, hc] at e00
  nlinarith [sq_nonneg (g 0 0)]

/-! ### D6 — `Γ0(p)` in `SL(2, ℝ)`, the Fricke involution, the grading of `Γ0(p)⁺`
(after `RootAtlas/Necklace/Solution.lean` l. 157–246, 439–485, 515–530 and
`RootAtlas/Floors/Solution.lean` l. 227–300) -/

/-- `Γ0(p)` read in `SL(2, ℝ)` as a subgroup; copied from Necklace l. 157 (`nk_aux_G0R`). -/
private def as_aux_G0R (p : ℕ) : Subgroup SL(2, ℝ) :=
  (CongruenceSubgroup.Gamma0 p).map (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ))

private lemma as_aux_isTypeI_iff (p : ℕ) (g : SL(2, ℝ)) : IsTypeI p g ↔ g ∈ as_aux_G0R p := by
  simp only [IsTypeI, as_aux_G0R, Subgroup.mem_map]

private lemma as_aux_typeI_mem (p : ℕ) {g : SL(2, ℝ)} (h : IsTypeI p g) : g ∈ FrickePlus p :=
  Subgroup.subset_closure (Or.inl h)

/-- Conjugation by the Fricke involution normalises `Γ0(p)` (both ways); copied from Necklace
l. 202 (`nk_aux_W_conj`). -/
private lemma as_aux_W_conj (p : ℕ) (hp : 0 < p) (W : SL(2, ℝ))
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

private lemma as_aux_sqrt_sq (p : ℕ) : (√(p : ℝ)) ^ 2 = p := Real.sq_sqrt (by positivity)

/-- `w_p` as an element of `SL(2, ℝ)`; copied from Necklace l. 442 (`nk_aux_W`). -/
private noncomputable def as_aux_W (p : ℕ) (hp : 0 < p) : SL(2, ℝ) :=
  ⟨wMat p, by
    have hs := as_aux_sqrt_sq p
    have hs0 : √(p : ℝ) ≠ 0 := by positivity
    rw [Matrix.det_fin_two]
    simp [wMat]
    field_simp
    linarith⟩

private lemma as_aux_W_coe (p : ℕ) (hp : 0 < p) :
    ((as_aux_W p hp : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) = wMat p := rfl

private lemma as_aux_W_mem (p : ℕ) (hp : 0 < p) : as_aux_W p hp ∈ FrickePlus p :=
  Subgroup.subset_closure (Or.inr rfl)

private lemma as_aux_W_apply (p : ℕ) (hp : 0 < p) :
    as_aux_W p hp 0 0 = 0 ∧ as_aux_W p hp 0 1 = -(√(p : ℝ))⁻¹ ∧
      as_aux_W p hp 1 0 = (√(p : ℝ))⁻¹ * p ∧ as_aux_W p hp 1 1 = 0 := by
  simp [as_aux_W_coe, wMat]

/-- `T` as an element of `SL(2, ℝ)` and of `SL(2, ℤ)`; copied from Necklace l. 455–468. -/
private def as_aux_T : SL(2, ℝ) :=
  ⟨Tmat, by simp [Tmat, Matrix.det_fin_two]⟩

private def as_aux_Tz : SL(2, ℤ) :=
  ⟨!![1, 1; 0, 1], by simp [Matrix.det_fin_two]⟩

private lemma as_aux_T_typeI (p : ℕ) : IsTypeI p as_aux_T := by
  refine ⟨as_aux_Tz, ?_, ?_⟩
  · rw [CongruenceSubgroup.Gamma0_mem]
    simp [as_aux_Tz]
  · ext i j
    rw [Matrix.SpecialLinearGroup.coe_matrix_coe]
    fin_cases i <;> fin_cases j <;> simp [as_aux_Tz, as_aux_T, Tmat]

/-- The floor element `N = Tⁿ w_p` in `SL(2, ℝ)`; copied from Necklace l. 471–485. -/
private noncomputable def as_aux_N (p n : ℕ) (hp : 0 < p) : SL(2, ℝ) :=
  as_aux_T ^ n * as_aux_W p hp

private lemma as_aux_N_coe (p n : ℕ) (hp : 0 < p) :
    ((as_aux_N p n hp : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) = floorN p n := by
  simp only [as_aux_N, Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_pow,
    as_aux_W_coe, floorN]
  rfl

private lemma as_aux_N_mem (p n : ℕ) (hp : 0 < p) : as_aux_N p n hp ∈ FrickePlus p :=
  (FrickePlus p).mul_mem ((FrickePlus p).pow_mem (as_aux_typeI_mem p (as_aux_T_typeI p)) n)
    (as_aux_W_mem p hp)

/-- Integer entries of an element of `Γ0(p)` read in `SL(2, ℝ)`; copied from Necklace l. 515. -/
private lemma as_aux_typeI_entries {p : ℕ} {g : SL(2, ℝ)} (h : IsTypeI p g) :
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

/-- `-1 ∈ Γ0(p)`. -/
private lemma as_aux_neg_one_typeI (p : ℕ) : IsTypeI p (-1) := by
  refine ⟨-1, ?_, ?_⟩
  · rw [CongruenceSubgroup.Gamma0_mem]
    simp
  · ext i j
    fin_cases i <;> fin_cases j <;> simp

private lemma as_aux_neg_one_mem (p : ℕ) : (-1 : SL(2, ℝ)) ∈ FrickePlus p :=
  as_aux_typeI_mem p (as_aux_neg_one_typeI p)

/-- `w_p² = -1`; after `RootAtlas/Floors/Solution.lean` l. 227 (`fl_wMat_sq`). -/
private lemma as_aux_W_sq (p : ℕ) (hp : 0 < p) : as_aux_W p hp * as_aux_W p hp = -1 := by
  have hs : 0 < √(p : ℝ) := Real.sqrt_pos.2 (by exact_mod_cast hp)
  have hsq := as_aux_sqrt_sq p
  apply Subtype.ext
  rw [Matrix.SpecialLinearGroup.coe_mul, as_aux_W_coe, Matrix.SpecialLinearGroup.coe_neg,
    Matrix.SpecialLinearGroup.coe_one]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [wMat, Matrix.mul_apply, Fin.sum_univ_two] <;>
    field_simp <;> linear_combination (-1 : ℝ) * hsq

/-- **The grading of `Γ0(p)⁺`**: every element is in `Γ0(p)` or in `w_p Γ0(p)`; after
`RootAtlas/Floors/Solution.lean` l. 252 (`ra_002a_two_cosets`), closure induction. -/
private lemma as_aux_grading (p : ℕ) (hp : 0 < p) (g : SL(2, ℝ)) (hg : g ∈ FrickePlus p) :
    g ∈ as_aux_G0R p ∨ ∃ h ∈ as_aux_G0R p, g = as_aux_W p hp * h := by
  have hWW : as_aux_W p hp * as_aux_W p hp ∈ as_aux_G0R p := by
    rw [as_aux_W_sq]
    exact (as_aux_isTypeI_iff p _).1 (as_aux_neg_one_typeI p)
  have hconj : ∀ h ∈ as_aux_G0R p, (as_aux_W p hp)⁻¹ * h * as_aux_W p hp ∈ as_aux_G0R p :=
    fun h hh => (as_aux_isTypeI_iff p _).1
      (as_aux_W_conj p hp (as_aux_W p hp) rfl h ((as_aux_isTypeI_iff p _).2 hh)).2
  unfold FrickePlus at hg
  induction hg using Subgroup.closure_induction with
  | mem x hx =>
    rcases hx with hx | hx
    · exact Or.inl ((as_aux_isTypeI_iff p x).1 hx)
    · right
      refine ⟨1, one_mem _, ?_⟩
      rw [mul_one]
      exact Subtype.ext hx
  | one => exact Or.inl (one_mem _)
  | mul x y _ _ hx hy =>
    rcases hx with hx | ⟨h1, hh1, rfl⟩ <;> rcases hy with hy | ⟨h2, hh2, rfl⟩
    · exact Or.inl (mul_mem hx hy)
    · right
      exact ⟨(as_aux_W p hp)⁻¹ * x * as_aux_W p hp * h2, mul_mem (hconj x hx) hh2, by group⟩
    · right
      exact ⟨h1 * y, mul_mem hh1 hy, by rw [mul_assoc]⟩
    · left
      have : as_aux_W p hp * h1 * (as_aux_W p hp * h2) =
          as_aux_W p hp * as_aux_W p hp * ((as_aux_W p hp)⁻¹ * h1 * as_aux_W p hp) * h2 := by
        group
      rw [this]
      exact mul_mem (mul_mem hWW (hconj h1 hh1)) hh2
  | inv x _ hx =>
    rcases hx with hx | ⟨h, hh, rfl⟩
    · exact Or.inl (inv_mem hx)
    · right
      exact ⟨((as_aux_W p hp)⁻¹ * h⁻¹ * as_aux_W p hp) * (as_aux_W p hp * as_aux_W p hp)⁻¹,
        mul_mem (hconj _ (inv_mem hh)) (inv_mem hWW), by group⟩

/-- **The trace grading of `Γ0(p)⁺`**: an integer trace `a + d` of an element
`[[a, b], [c, d]]` of `Γ0(p)`, or a trace in `√p ℤ`. -/
private lemma as_aux_trace_cases (p : ℕ) (hp : 0 < p) {g : SL(2, ℝ)} (hg : g ∈ FrickePlus p) :
    (∃ a b c d : ℤ, g 0 0 + g 1 1 = ((a + d : ℤ) : ℝ) ∧ a * d - b * c = 1 ∧ (p : ℤ) ∣ c) ∨
      ∃ k : ℤ, g 0 0 + g 1 1 = k * √(p : ℝ) := by
  rcases as_aux_grading p hp g hg with h | ⟨h, hh, rfl⟩
  · left
    obtain ⟨a, b, c, d, ha, -, -, hd, hpc, hdet⟩ :=
      as_aux_typeI_entries ((as_aux_isTypeI_iff p g).2 h)
    exact ⟨a, b, c, d, by rw [ha, hd]; push_cast; ring, hdet, hpc⟩
  · right
    obtain ⟨a, b, c, d, -, hb, hc, -, hpc, -⟩ :=
      as_aux_typeI_entries ((as_aux_isTypeI_iff p h).2 hh)
    obtain ⟨c', rfl⟩ := hpc
    refine ⟨b - c', ?_⟩
    have hs : 0 < √(p : ℝ) := Real.sqrt_pos.2 (by exact_mod_cast hp)
    have hsq := as_aux_sqrt_sq p
    obtain ⟨w00, w01, w10, w11⟩ := as_aux_W_apply p hp
    simp only [as_aux_mul_apply, w00, w01, w10, w11, hb, hc]
    push_cast
    field_simp
    linear_combination (-(b : ℝ) + c') * hsq

/-- No element of `Γ0(2)` or `Γ0(5)` has trace `±1` (parity at `2`; `-3` is not a square
mod `5`). -/
private lemma as_aux_no_trace_one (p : ℕ) (hp : p = 2 ∨ p = 5) (a b c d : ℤ)
    (hdet : a * d - b * c = 1) (hpc : (p : ℤ) ∣ c) (ht : a + d = 1 ∨ a + d = -1) : False := by
  obtain ⟨c', rfl⟩ := hpc
  rcases hp with rfl | rfl <;> rcases ht with ht | ht
  · have hd : d = 1 - a := by omega
    subst hd
    have h2 := congrArg (Int.cast : ℤ → ZMod 2) hdet
    push_cast at h2
    generalize (a : ZMod 2) = x at h2
    generalize (b : ZMod 2) = y at h2
    generalize (c' : ZMod 2) = w at h2
    revert x y w
    decide
  · have hd : d = -1 - a := by omega
    subst hd
    have h2 := congrArg (Int.cast : ℤ → ZMod 2) hdet
    push_cast at h2
    generalize (a : ZMod 2) = x at h2
    generalize (b : ZMod 2) = y at h2
    generalize (c' : ZMod 2) = w at h2
    revert x y w
    decide
  · have hd : d = 1 - a := by omega
    subst hd
    have h2 := congrArg (Int.cast : ℤ → ZMod 5) hdet
    push_cast at h2
    simp only [show (5 : ZMod 5) = 0 by decide, zero_mul, mul_zero, sub_zero] at h2
    generalize (a : ZMod 5) = x at h2
    revert x
    decide
  · have hd : d = -1 - a := by omega
    subst hd
    have h2 := congrArg (Int.cast : ℤ → ZMod 5) hdet
    push_cast at h2
    simp only [show (5 : ZMod 5) = 0 by decide, zero_mul, mul_zero, sub_zero] at h2
    generalize (a : ZMod 5) = x at h2
    revert x
    decide

private lemma as_aux_s2 : (√2 : ℝ) ^ 2 = 2 := Real.sq_sqrt (by norm_num)

private lemma as_aux_s5 : (√5 : ℝ) ^ 2 = 5 := Real.sq_sqrt (by norm_num)

/-- `(1 + √2)⁻¹ = √2 - 1`. -/
private lemma as_aux_inv_eps2 : (1 + √2 : ℝ)⁻¹ = √2 - 1 := by
  have hs := as_aux_s2
  exact inv_eq_of_mul_eq_one_right (by linear_combination hs)

/-- **The trace gap of `Γ0(2)⁺`**: no trace in `[2, ε + ε⁻¹) = [2, 2√2)` but `2`. -/
private lemma as_aux_gap2 (g : SL(2, ℝ)) (hg : g ∈ FrickePlus 2)
    (h1 : 2 ≤ (g : Matrix (Fin 2) (Fin 2) ℝ).trace)
    (h2 : (g : Matrix (Fin 2) (Fin 2) ℝ).trace < (1 + √2) + (1 + √2)⁻¹) :
    (g : Matrix (Fin 2) (Fin 2) ℝ).trace = 2 := by
  have hs := as_aux_s2
  have hs0 : 0 < (√2 : ℝ) := by positivity
  have hsl : (√2 : ℝ) < 3 / 2 := by nlinarith
  have hsg : (1 : ℝ) < √2 := by nlinarith
  rw [as_aux_inv_eps2] at h2
  rw [as_aux_trace] at h1 h2 ⊢
  rcases as_aux_trace_cases 2 two_pos hg with ⟨a, b, c, d, ht, -, -⟩ | ⟨k, ht⟩
  · rw [ht] at h1 h2 ⊢
    have hlo : (2 : ℤ) ≤ a + d := by exact_mod_cast h1
    have hhi : a + d < (3 : ℤ) := by
      have : ((a + d : ℤ) : ℝ) < 3 := by linarith
      exact_mod_cast this
    have : a + d = 2 := by omega
    rw [this]
    norm_num
  · rw [ht] at h1 h2
    push_cast at h1 h2
    have hk2 : (k : ℝ) < 2 := by nlinarith
    have hk1 : (1 : ℝ) < k := by nlinarith
    have hk2' : k < 2 := by exact_mod_cast hk2
    have hk1' : 1 < k := by exact_mod_cast hk1
    omega

/-- `φ⁻¹ = φ - 1` and `φ + φ⁻¹ = √5`. -/
private lemma as_aux_phi_add_inv : Real.goldenRatio + Real.goldenRatio⁻¹ = √5 := by
  rw [Real.inv_goldenRatio]
  unfold Real.goldenRatio Real.goldenConj
  ring

/-- **The trace gap of `Γ0(5)⁺`**: no trace in `[2, φ + φ⁻¹) = [2, √5)` but `2`. -/
private lemma as_aux_gap5 (g : SL(2, ℝ)) (hg : g ∈ FrickePlus 5)
    (h1 : 2 ≤ (g : Matrix (Fin 2) (Fin 2) ℝ).trace)
    (h2 : (g : Matrix (Fin 2) (Fin 2) ℝ).trace < Real.goldenRatio + Real.goldenRatio⁻¹) :
    (g : Matrix (Fin 2) (Fin 2) ℝ).trace = 2 := by
  have hs := as_aux_s5
  have hs0 : 0 < (√5 : ℝ) := by positivity
  have hsl : (√5 : ℝ) < 3 := by nlinarith
  rw [as_aux_phi_add_inv] at h2
  rw [as_aux_trace] at h1 h2 ⊢
  rcases as_aux_trace_cases 5 (by norm_num) hg with ⟨a, b, c, d, ht, -, -⟩ | ⟨k, ht⟩
  · rw [ht] at h1 h2 ⊢
    have hlo : (2 : ℤ) ≤ a + d := by exact_mod_cast h1
    have hhi : a + d < (3 : ℤ) := by
      have : ((a + d : ℤ) : ℝ) < 3 := by linarith
      exact_mod_cast this
    have : a + d = 2 := by omega
    rw [this]
    norm_num
  · rw [ht] at h1 h2
    push_cast at h1 h2
    have hk1 : (k : ℝ) < 1 := by nlinarith
    have hk0 : (0 : ℝ) < k := by nlinarith
    have hk1' : k < 1 := by exact_mod_cast hk1
    have hk0' : 0 < k := by exact_mod_cast hk0
    omega

/-- **Elliptic traces of `Γ0(2)⁺`**: `0` or `±√2`. -/
private lemma as_aux_ell2 (g : SL(2, ℝ)) (hg : g ∈ FrickePlus 2)
    (h : |g 0 0 + g 1 1| < 2) :
    g 0 0 + g 1 1 = 0 ∨ g 0 0 + g 1 1 = √2 ∨ g 0 0 + g 1 1 = -√2 := by
  have hs := as_aux_s2
  have hs0 : 0 < (√2 : ℝ) := by positivity
  rcases as_aux_trace_cases 2 two_pos hg with ⟨a, b, c, d, ht, hdet, hpc⟩ | ⟨k, ht⟩
  · rw [ht] at h ⊢
    have h' : |a + d| < 2 := by exact_mod_cast h
    rw [abs_lt] at h'
    have : a + d = 0 ∨ a + d = 1 ∨ a + d = -1 := by omega
    rcases this with h0 | h0 | h0
    · left
      rw [h0]
      norm_num
    · exact (as_aux_no_trace_one 2 (Or.inl rfl) a b c d hdet hpc (Or.inl h0)).elim
    · exact (as_aux_no_trace_one 2 (Or.inl rfl) a b c d hdet hpc (Or.inr h0)).elim
  · rw [ht] at h ⊢
    push_cast at h ⊢
    rw [abs_lt] at h
    have hk1 : (k : ℝ) < 2 := by nlinarith
    have hk2 : (-2 : ℝ) < k := by nlinarith
    have hk1' : k < 2 := by exact_mod_cast hk1
    have hk2' : -2 < k := by exact_mod_cast hk2
    have : k = 0 ∨ k = 1 ∨ k = -1 := by omega
    rcases this with rfl | rfl | rfl
    · left; simp
    · right; left; simp
    · right; right; simp

/-- **Elliptic traces of `Γ0(5)⁺`**: `0` only. -/
private lemma as_aux_ell5 (g : SL(2, ℝ)) (hg : g ∈ FrickePlus 5)
    (h : |g 0 0 + g 1 1| < 2) : g 0 0 + g 1 1 = 0 := by
  have hs := as_aux_s5
  have hs0 : 0 < (√5 : ℝ) := by positivity
  rcases as_aux_trace_cases 5 (by norm_num) hg with ⟨a, b, c, d, ht, hdet, hpc⟩ | ⟨k, ht⟩
  · rw [ht] at h ⊢
    have h' : |a + d| < 2 := by exact_mod_cast h
    rw [abs_lt] at h'
    have : a + d = 0 ∨ a + d = 1 ∨ a + d = -1 := by omega
    rcases this with h0 | h0 | h0
    · rw [h0]
      norm_num
    · exact (as_aux_no_trace_one 5 (Or.inr rfl) a b c d hdet hpc (Or.inl h0)).elim
    · exact (as_aux_no_trace_one 5 (Or.inr rfl) a b c d hdet hpc (Or.inr h0)).elim
  · rw [ht] at h ⊢
    push_cast at h ⊢
    rw [abs_lt] at h
    have hk1 : (k : ℝ) < 1 := by nlinarith
    have hk2 : (-1 : ℝ) < k := by nlinarith
    have hk1' : k < 1 := by exact_mod_cast hk1
    have hk2' : -1 < k := by exact_mod_cast hk2
    have : k = 0 := by omega
    rw [this]
    simp

/-! ### D7 — the circle-image lemma: an element carrying a semicircle into itself fixes or
swaps its endpoints -/

/-- The quadratic identity behind the circle image: `g • z` on the circle `(X - e)² + Y² = r²`
gives `α (x² + y²) + β x + γ = 0` for the coefficients of the form `Q ∘ g`,
`Q = X² - 2 e X Y + (e² - r²) Y²`. -/
private lemma as_aux_circle_eq {g : SL(2, ℝ)} {z : ℍ} {e r : ℝ}
    (hw : ((g • z).re - e) ^ 2 + (g • z).im ^ 2 = r ^ 2) :
    (g 0 0 ^ 2 - 2 * e * g 0 0 * g 1 0 + (e ^ 2 - r ^ 2) * g 1 0 ^ 2) * (z.re ^ 2 + z.im ^ 2)
      + (2 * g 0 0 * g 0 1 - 2 * e * (g 0 0 * g 1 1 + g 0 1 * g 1 0)
          + 2 * (e ^ 2 - r ^ 2) * g 1 0 * g 1 1) * z.re
      + (g 0 1 ^ 2 - 2 * e * g 0 1 * g 1 1 + (e ^ 2 - r ^ 2) * g 1 1 ^ 2) = 0 := by
  obtain ⟨E1, E2⟩ := as_aux_smul_eqs (g := g) (z := z) (w := g • z) rfl
  linear_combination ((g 1 0 * z.re + g 1 1) ^ 2 + (g 1 0 * z.im) ^ 2) * hw
    + (g 0 0 * z.re + g 0 1 + ((g • z).re * (g 1 0 * z.re + g 1 1) - (g • z).im * (g 1 0 * z.im))
        - 2 * e * (g 1 0 * z.re + g 1 1)) * E1
    + (g 0 0 * z.im + ((g • z).re * (g 1 0 * z.im) + (g • z).im * (g 1 0 * z.re + g 1 1))
        - 2 * e * (g 1 0 * z.im)) * E2

/-- **The circle-image lemma.** An element of `SL(2, ℝ)` carrying the semicircle of centre `e`,
radius `r` into itself fixes both endpoints `e ∓ r` or swaps them. -/
private lemma as_aux_circle_image {g : SL(2, ℝ)} {e r : ℝ} (hr : 0 < r)
    (hA : ∀ z : ℍ, (z.re - e) ^ 2 + z.im ^ 2 = r ^ 2 →
      ((g • z).re - e) ^ 2 + (g • z).im ^ 2 = r ^ 2) :
    (as_aux_sends g (e - r) (e - r) ∧ as_aux_sends g (e + r) (e + r)) ∨
      (as_aux_sends g (e - r) (e + r) ∧ as_aux_sends g (e + r) (e - r)) := by
  have h1 := as_aux_circle_eq (hA _ (as_aux_pt_circle e r 1 hr one_pos))
  have h2 := as_aux_circle_eq (hA _ (as_aux_pt_circle e r (1 / 2) hr (by norm_num)))
  have r1 : (as_aux_pt e r 1 hr one_pos).re = e := by rw [as_aux_pt_re]; ring
  have i1 : (as_aux_pt e r 1 hr one_pos).im = r := by rw [as_aux_pt_im]; ring
  have r2 : (as_aux_pt e r (1 / 2) hr (by norm_num)).re = e + 3 * r / 5 := by
    rw [as_aux_pt_re]; ring
  have i2 : (as_aux_pt e r (1 / 2) hr (by norm_num)).im = 4 * r / 5 := by
    rw [as_aux_pt_im]; ring
  rw [r1, i1] at h1
  rw [r2, i2] at h2
  obtain ⟨α, hα⟩ : ∃ α : ℝ, α = g 0 0 ^ 2 - 2 * e * g 0 0 * g 1 0 + (e ^ 2 - r ^ 2) * g 1 0 ^ 2 :=
    ⟨_, rfl⟩
  obtain ⟨β, hβ⟩ : ∃ β : ℝ, β = 2 * g 0 0 * g 0 1 - 2 * e * (g 0 0 * g 1 1 + g 0 1 * g 1 0)
      + 2 * (e ^ 2 - r ^ 2) * g 1 0 * g 1 1 := ⟨_, rfl⟩
  obtain ⟨γ, hγ⟩ : ∃ γ : ℝ, γ = g 0 1 ^ 2 - 2 * e * g 0 1 * g 1 1 + (e ^ 2 - r ^ 2) * g 1 1 ^ 2 :=
    ⟨_, rfl⟩
  rw [← hα, ← hβ, ← hγ] at h1 h2
  have hβ' : β = -2 * e * α := by
    have : (3 * r / 5) * (β + 2 * e * α) = 0 := by linear_combination h2 - h1
    rcases mul_eq_zero.1 this with h0 | h0
    · exact absurd h0 (by positivity)
    · linarith
  have hγ' : γ = α * (e ^ 2 - r ^ 2) := by
    rw [hβ'] at h1
    linear_combination h1
  have key : ∀ x₀ : ℝ, (x₀ - (e - r)) * (x₀ - (e + r)) = 0 →
      (g 0 0 * x₀ + g 0 1 - (e - r) * (g 1 0 * x₀ + g 1 1)) *
        (g 0 0 * x₀ + g 0 1 - (e + r) * (g 1 0 * x₀ + g 1 1)) = 0 := by
    intro x₀ hx₀
    linear_combination (-x₀ ^ 2) * hα + (-x₀) * hβ + (-1 : ℝ) * hγ + x₀ * hβ' + hγ' + α * hx₀
  have k1 := key (e - r) (by ring)
  have k2 := key (e + r) (by ring)
  have hne : e - r ≠ e + r := by linarith
  have s : ∀ x y : ℝ, g 0 0 * x + g 0 1 - y * (g 1 0 * x + g 1 1) = 0 → as_aux_sends g x y :=
    fun x y h => by unfold as_aux_sends; linarith
  rcases mul_eq_zero.1 k1 with a1 | a1 <;> rcases mul_eq_zero.1 k2 with a2 | a2
  · exact absurd (as_aux_sends_inj (s _ _ a1) (s _ _ a2)) hne
  · exact Or.inl ⟨s _ _ a1, s _ _ a2⟩
  · exact Or.inr ⟨s _ _ a1, s _ _ a2⟩
  · exact absurd (as_aux_sends_inj (s _ _ a1) (s _ _ a2)) hne

open scoped Pointwise

/-! ### D8 — the half-turn at the top, conjugation by a swap, the setwise stabiliser -/

/-- The multiplier `c x + d` of `g` at a boundary point `x`. -/
private def as_aux_mult (g : SL(2, ℝ)) (x : ℝ) : ℝ :=
  g 1 0 * x + g 1 1

private lemma as_aux_mult_mul (g : SL(2, ℝ)) {h : SL(2, ℝ)} {x y : ℝ} (hh : as_aux_sends h x y) :
    as_aux_mult (g * h) x = as_aux_mult g y * as_aux_mult h x := by
  unfold as_aux_mult
  unfold as_aux_sends at hh
  simp only [as_aux_mul_apply]
  linear_combination g 1 0 * hh

/-- Conjugating an endpoint-fixing `N` by an endpoint swap `σ` inverts it. -/
private lemma as_aux_conj_swap {x₁ x₂ : ℝ} (hx : x₁ ≠ x₂) {N σ : SL(2, ℝ)}
    (hN : N ∈ as_aux_FixG x₁ x₂) (hσ1 : as_aux_sends σ x₁ x₂) (hσ2 : as_aux_sends σ x₂ x₁) :
    σ * N * σ⁻¹ = N⁻¹ := by
  have hi : as_aux_sends σ⁻¹ x₂ x₁ := as_aux_sends_inv hσ1
  have hc : σ * N * σ⁻¹ ∈ as_aux_FixG x₁ x₂ :=
    ⟨as_aux_sends_mul (as_aux_sends_inv hσ2) (as_aux_sends_mul hN.2 hσ2),
      as_aux_sends_mul hi (as_aux_sends_mul hN.1 hσ1)⟩
  have hm : as_aux_mult (σ * N * σ⁻¹) x₂ = as_aux_mult N x₁ := by
    rw [as_aux_mult_mul _ hi, as_aux_mult_mul _ hN.1]
    have h1 : as_aux_mult (σ * σ⁻¹) x₂ = as_aux_mult σ x₁ * as_aux_mult σ⁻¹ x₂ :=
      as_aux_mult_mul _ hi
    rw [mul_inv_cancel] at h1
    have h1' : as_aux_mult (1 : SL(2, ℝ)) x₂ = 1 := by unfold as_aux_mult; simp
    rw [h1'] at h1
    linear_combination (-as_aux_mult N x₁) * h1
  have hprod : σ * N * σ⁻¹ * N ∈ as_aux_FixG x₁ x₂ := (as_aux_FixG x₁ x₂).mul_mem hc hN
  have h1 : σ * N * σ⁻¹ * N = 1 := by
    apply as_aux_fix_eq_one hx hprod
    rw [as_aux_mu_mul _ hN.2]
    have := as_aux_fix_mu_mul hx hN
    unfold as_aux_mu
    unfold as_aux_mult at hm
    rw [hm]
    unfold as_aux_mu at this
    linarith
  exact eq_inv_of_mul_eq_one_left h1

/-- The half-turn at the top `e + i r` of the semicircle of centre `e`, radius `r` reflects the
semicircle: `x + i y ↦ (2 e - x) + i y`. -/
private lemma as_aux_top_act {g : SL(2, ℝ)} {e r : ℝ} (hr : 0 < r)
    (hg : g • as_aux_pt e r 1 hr one_pos = as_aux_pt e r 1 hr one_pos)
    (ht : g 0 0 + g 1 1 = 0) (z w : ℍ) (hz : (z.re - e) ^ 2 + z.im ^ 2 = r ^ 2)
    (hwre : w.re = 2 * e - z.re) (hwim : w.im = z.im) : g • z = w := by
  obtain ⟨ha, hb⟩ := as_aux_fixpt_entries hg
  have r1 : (as_aux_pt e r 1 hr one_pos).re = e := by rw [as_aux_pt_re]; ring
  have i1 : (as_aux_pt e r 1 hr one_pos).im = r := by rw [as_aux_pt_im]; ring
  rw [r1] at ha
  rw [r1, i1] at hb
  have hd : g 1 1 = -(g 1 0 * e) := by linear_combination (ht - ha) / 2
  have ha' : g 0 0 = g 1 0 * e := by rw [ha, hd]; ring
  apply as_aux_smul_eq
  · rw [ha', hb, hd, hwre, hwim]
    linear_combination (g 1 0) * hz
  · rw [ha', hd, hwre, hwim]
    ring

/-- The half-turn at the top carries the point `u = t` to the point `u = 1/t`. -/
private lemma as_aux_top_pt {g : SL(2, ℝ)} {e r : ℝ} (hr : 0 < r)
    (hg : g • as_aux_pt e r 1 hr one_pos = as_aux_pt e r 1 hr one_pos)
    (ht : g 0 0 + g 1 1 = 0) (t : ℝ) (htp : 0 < t) :
    g • as_aux_pt e r t hr htp = as_aux_pt e r t⁻¹ hr (inv_pos.2 htp) := by
  have hd : 1 + t ^ 2 ≠ 0 := by positivity
  have ht0 : t ≠ 0 := htp.ne'
  apply as_aux_top_act hr hg ht _ _ (as_aux_pt_circle e r t hr htp)
  · rw [as_aux_pt_re, as_aux_pt_re]
    field_simp
    ring
  · rw [as_aux_pt_im, as_aux_pt_im]
    field_simp
    ring

/-- `-1` acts trivially on `ℍ`. -/
private lemma as_aux_neg_smul (g : SL(2, ℝ)) (z : ℍ) : (-g) • z = g • z := by
  obtain ⟨E1, E2⟩ := as_aux_smul_eqs (g := g) (z := z) (w := g • z) rfl
  apply as_aux_smul_eq
  · simp only [as_aux_neg_apply]
    linear_combination (-1 : ℝ) * E1
  · simp only [as_aux_neg_apply]
    linear_combination (-1 : ℝ) * E2

private lemma as_aux_neg_one_smul (z : ℍ) : (-1 : SL(2, ℝ)) • z = z := by
  rw [as_aux_neg_smul, one_smul]

/-- The setwise stabiliser of `A` as `MulAction.stabilizer`. -/
private lemma as_aux_mem_stab {g : SL(2, ℝ)} {A : Set ℍ} :
    g ∈ MulAction.stabilizer SL(2, ℝ) A ↔ (fun z => g • z) '' A = A := by
  rw [MulAction.mem_stabilizer_iff, Set.image_smul]

private lemma as_aux_stab_of {g : SL(2, ℝ)} {A : Set ℍ} (h1 : ∀ z ∈ A, g • z ∈ A)
    (h2 : ∀ z ∈ A, g⁻¹ • z ∈ A) : (fun z => g • z) '' A = A := by
  ext w
  constructor
  · rintro ⟨z, hz, rfl⟩
    exact h1 z hz
  · intro hw
    exact ⟨g⁻¹ • w, h2 w hw, smul_inv_smul g w⟩

private lemma as_aux_StabAxis_iff {G : Subgroup SL(2, ℝ)} {A : Set ℍ} {g : SL(2, ℝ)} :
    g ∈ StabAxis G A ↔ g ∈ G ∧ g ∈ MulAction.stabilizer SL(2, ℝ) A := by
  rw [as_aux_mem_stab]
  rfl

/-! ### D9 — the bead ladder at a floor, from the floor's data -/

/-- **Theorem 6.8 at a floor, from its data**: the circle of the axis (`hfix`), the floor
element's step `u ↦ u/ε²` (`hstep`) and multiplier `ε` at `e + r` (`hμ`), a half-turn `σ` of
`Γ0(p)⁺` at the top, the trace gap (`hgap`) and the elliptic traces (`hell`) of `Γ0(p)⁺`. -/
private lemma as_aux_beadladder (p n : ℕ) (hp : 0 < p) (e r ε : ℝ) (hr : 0 < r) (hε : 1 < ε)
    (hfix : ∀ x, IsBdryFix (floorN p n) x ↔ x = e - r ∨ x = e + r)
    (hstep : ∀ (t : ℝ) (ht : 0 < t) (ht' : 0 < t / ε ^ 2),
      as_aux_N p n hp • as_aux_pt e r t hr ht = as_aux_pt e r (t / ε ^ 2) hr ht')
    (hμ : as_aux_mu (e + r) (as_aux_N p n hp) = ε)
    (σ : SL(2, ℝ)) (hσF : σ ∈ FrickePlus p) (hσt : σ 0 0 + σ 1 1 = 0)
    (hσz : σ • as_aux_pt e r 1 hr one_pos = as_aux_pt e r 1 hr one_pos)
    (hgap : ∀ g ∈ FrickePlus p, 2 ≤ (g : Matrix (Fin 2) (Fin 2) ℝ).trace →
      (g : Matrix (Fin 2) (Fin 2) ℝ).trace < ε + ε⁻¹ →
        (g : Matrix (Fin 2) (Fin 2) ℝ).trace = 2)
    (hell : ∀ g ∈ FrickePlus p, |g 0 0 + g 1 1| < 2 →
      g 0 0 + g 1 1 = 0 ∨ (g 0 0 + g 1 1) ^ 2 = 2) :
    BeadLadder p n e r ε := by
  set N := as_aux_N p n hp with hNdef
  set A := axis (floorN p n) with hAdef
  set P : ℝ → ℍ := fun t => if ht : 0 < t then as_aux_pt e r t hr ht else UpperHalfPlane.I
    with hPdef
  have hε0 : 0 < ε := by linarith
  have hPt : ∀ (t : ℝ) (ht : 0 < t), P t = as_aux_pt e r t hr ht := fun t ht => by
    simp only [hPdef, dif_pos ht]
  have hax : ∀ z : ℍ, z ∈ A ↔ (z.re - e) ^ 2 + z.im ^ 2 = r ^ 2 := as_aux_axis hr hfix
  have hPA : ∀ t, 0 < t → P t ∈ A := fun t ht => by
    rw [hPt t ht, hax]; exact as_aux_pt_circle e r t hr ht
  have hPu : ∀ t, 0 < t → uCoord e r (P t) = t := fun t ht => by
    rw [hPt t ht]; exact as_aux_pt_u e r t hr ht
  have hzP : ∀ z ∈ A, z = P (uCoord e r z) ∧ 0 < uCoord e r z := fun z hz => by
    have hc := (hax z).1 hz
    have hu := as_aux_u_pos z hc hr
    exact ⟨by rw [hPt _ hu]; exact as_aux_eq_pt hr z hc, hu⟩
  have hx : e - r ≠ e + r := by linarith
  -- the floor element fixes both endpoints
  have hNF : N ∈ as_aux_FixG (e - r) (e + r) := by
    have hs : ∀ x, IsBdryFix (floorN p n) x → as_aux_sends N x x := by
      intro x ⟨hne, heq⟩
      unfold as_aux_sends
      rw [← as_aux_N_coe p n hp] at hne heq
      rw [div_eq_iff hne] at heq
      exact heq
    exact ⟨hs _ ((hfix _).2 (Or.inl rfl)), hs _ ((hfix _).2 (Or.inr rfl))⟩
  have hNmem : N ∈ FrickePlus p := as_aux_N_mem p n hp
  -- σ swaps the endpoints, is a half-turn, and inverts `N`
  have hσsw := as_aux_halfturn_swap hσz hσt (as_aux_pt_circle e r 1 hr one_pos)
  have hσσ : σ * σ = -1 := as_aux_sq_of_trace_zero hσt
  have hσN : σ * N * σ⁻¹ = N⁻¹ := as_aux_conj_swap hx hNF hσsw.1 hσsw.2
  have hσP : ∀ t (ht : 0 < t), σ • P t = P t⁻¹ := fun t ht => by
    rw [hPt t ht, hPt _ (inv_pos.2 ht)]; exact as_aux_top_pt hr hσz hσt t ht
  -- `Nᵏ` moves `u` by `ε^(-2k)`
  have hNP : ∀ (k : ℤ) (t : ℝ), 0 < t → N ^ k • P t = P (t * (ε ^ k)⁻¹ ^ 2) := by
    intro k
    induction k using Int.induction_on with
    | zero => intro t ht; simp
    | succ i ih =>
      intro t ht
      have h1 : 0 < t / ε ^ 2 := by positivity
      rw [_root_.zpow_add_one, mul_smul, hPt t ht, hstep t ht h1, ← hPt _ h1, ih _ h1]
      congr 1
      rw [zpow_add_one₀ hε0.ne']
      field_simp
    | pred i ih =>
      intro t ht
      have h1 : 0 < t * ε ^ 2 := by positivity
      have hback : N • P (t * ε ^ 2) = P t := by
        rw [hPt _ h1, hstep _ h1 (by positivity), hPt t ht]
        exact as_aux_pt_congr (by field_simp)
      rw [_root_.zpow_sub_one, mul_smul, ← hback, inv_smul_smul, ih _ h1]
      congr 1
      rw [zpow_sub_one₀ hε0.ne']
      field_simp
  -- the stabiliser subgroup contains `-1`, `N`, `σ`
  have hNP' : ∀ (k : ℤ) (z : ℍ), z ∈ A → N ^ k • z ∈ A := by
    intro k z hz
    obtain ⟨hzp, hu⟩ := hzP z hz
    rw [hzp, hNP k _ hu]
    exact hPA _ (by positivity)
  have hstabN : N ∈ MulAction.stabilizer SL(2, ℝ) A := by
    rw [as_aux_mem_stab]
    apply as_aux_stab_of
    · intro z hz; simpa using hNP' 1 z hz
    · intro z hz; simpa using hNP' (-1) z hz
  have hσA : ∀ z ∈ A, σ • z ∈ A := by
    intro z hz
    obtain ⟨hzp, hu⟩ := hzP z hz
    rw [hzp, hσP _ hu]
    exact hPA _ (inv_pos.2 hu)
  have hσinv : ∀ z : ℍ, σ⁻¹ • z = σ • z := by
    intro z
    rw [inv_smul_eq_iff, smul_smul, hσσ, as_aux_neg_one_smul]
  have hstabσ : σ ∈ MulAction.stabilizer SL(2, ℝ) A := by
    rw [as_aux_mem_stab]
    apply as_aux_stab_of hσA
    intro z hz; rw [hσinv]; exact hσA z hz
  have hstabneg : (-1 : SL(2, ℝ)) ∈ MulAction.stabilizer SL(2, ℝ) A := by
    rw [as_aux_mem_stab]
    apply as_aux_stab_of
    · intro z hz; rwa [as_aux_neg_one_smul]
    · intro z hz; rwa [inv_neg, inv_one, as_aux_neg_one_smul]
  have hnegG : (-1 : SL(2, ℝ)) ∈ FrickePlus p := as_aux_neg_one_mem p
  -- the four families lie in the setwise stabiliser
  have hfam : ∀ k : ℤ, N ^ k ∈ StabAxis (FrickePlus p) A ∧ -(N ^ k) ∈ StabAxis (FrickePlus p) A ∧
      σ * N ^ k ∈ StabAxis (FrickePlus p) A ∧ -(σ * N ^ k) ∈ StabAxis (FrickePlus p) A := by
    intro k
    have h1 : N ^ k ∈ FrickePlus p := (FrickePlus p).zpow_mem hNmem k
    have h2 : N ^ k ∈ MulAction.stabilizer SL(2, ℝ) A := Subgroup.zpow_mem _ hstabN k
    simp only [as_aux_StabAxis_iff]
    refine ⟨⟨h1, h2⟩, ?_, ⟨(FrickePlus p).mul_mem hσF h1, Subgroup.mul_mem _ hstabσ h2⟩, ?_⟩
    · rw [← neg_one_mul]
      exact ⟨(FrickePlus p).mul_mem hnegG h1, Subgroup.mul_mem _ hstabneg h2⟩
    · rw [← neg_one_mul]
      exact ⟨(FrickePlus p).mul_mem hnegG ((FrickePlus p).mul_mem hσF h1),
        Subgroup.mul_mem _ hstabneg (Subgroup.mul_mem _ hstabσ h2)⟩
  -- the half-turns `σ Nᵏ` and their fixed points
  have hσNk_sq : ∀ k : ℤ, IsHalfTurn (σ * N ^ k) := by
    intro k
    unfold IsHalfTurn
    have hc : σ * N ^ k * σ⁻¹ = N ^ (-k) := by
      rw [← conj_zpow, hσN, _root_.inv_zpow']
    calc σ * N ^ k * (σ * N ^ k) = (σ * N ^ k * σ⁻¹) * (σ * σ) * N ^ k := by group
      _ = N ^ (-k) * (-1) * N ^ k := by rw [hc, hσσ]
      _ = -1 := by rw [mul_neg_one, neg_mul, ← _root_.zpow_add, neg_add_cancel, zpow_zero]
  have hσNk_fix : ∀ k : ℤ, (σ * N ^ k) • P (ε ^ k) = P (ε ^ k) := by
    intro k
    have hk : 0 < ε ^ k := zpow_pos hε0 k
    rw [mul_smul, hNP k _ hk, hσP _ (by positivity)]
    congr 1
    field_simp
  -- endpoint-fixing elements of the stabiliser are `±Nᵏ`
  have heuclid : ∀ g ∈ FrickePlus p, g ∈ as_aux_FixG (e - r) (e + r) →
      ∃ k : ℤ, g = N ^ k ∨ g = -(N ^ k) := fun g hg hgF =>
    as_aux_euclid hx (FrickePlus p) hnegG hNmem hNF hε hμ hgap hg hgF
  -- swap elements are `±σ Nᵏ`
  have hswap : ∀ g ∈ FrickePlus p, as_aux_sends g (e - r) (e + r) →
      as_aux_sends g (e + r) (e - r) → ∃ k : ℤ, g = σ * N ^ k ∨ g = -(σ * N ^ k) := by
    intro g hg h1 h2
    have hF : σ⁻¹ * g ∈ as_aux_FixG (e - r) (e + r) :=
      ⟨as_aux_sends_mul h1 (as_aux_sends_inv hσsw.1),
        as_aux_sends_mul h2 (as_aux_sends_inv hσsw.2)⟩
    obtain ⟨k, hk | hk⟩ := heuclid _ ((FrickePlus p).mul_mem ((FrickePlus p).inv_mem hσF) hg) hF
    · exact ⟨k, Or.inl (by rw [← hk, mul_inv_cancel_left])⟩
    · exact ⟨k, Or.inr (by rw [← mul_neg, ← hk, mul_inv_cancel_left])⟩
  -- the set equality
  have hStab : StabAxis (FrickePlus p) A =
      {g | ∃ k : ℤ, g = N ^ k ∨ g = -(N ^ k) ∨ g = σ * N ^ k ∨ g = -(σ * N ^ k)} := by
    ext g
    constructor
    · intro hg
      obtain ⟨hgG, hgS⟩ := hg
      have hinto : ∀ z : ℍ, (z.re - e) ^ 2 + z.im ^ 2 = r ^ 2 →
          ((g • z).re - e) ^ 2 + (g • z).im ^ 2 = r ^ 2 := by
        intro z hz
        rw [← hax] at hz ⊢
        rw [← hgS]
        exact ⟨z, hz, rfl⟩
      rcases as_aux_circle_image hr hinto with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · obtain ⟨k, hk | hk⟩ := heuclid g hgG ⟨h1, h2⟩
        · exact ⟨k, Or.inl hk⟩
        · exact ⟨k, Or.inr (Or.inl hk)⟩
      · obtain ⟨k, hk | hk⟩ := hswap g hgG h1 h2
        · exact ⟨k, Or.inr (Or.inr (Or.inl hk))⟩
        · exact ⟨k, Or.inr (Or.inr (Or.inr hk))⟩
    · rintro ⟨k, rfl | rfl | rfl | rfl⟩
      · exact (hfam k).1
      · exact (hfam k).2.1
      · exact (hfam k).2.2.1
      · exact (hfam k).2.2.2
  -- `Nᵏ ≠ ±1`
  have hmuNk : ∀ k : ℤ, as_aux_mu (e + r) (N ^ k) = ε ^ k := fun k => by
    rw [as_aux_mu_zpow hNF, hμ]
  have hNk : ∀ k : ℤ, k ≠ 0 → N ^ k ≠ 1 ∧ N ^ k ≠ -1 := by
    intro k hk
    constructor
    · intro h
      have := hmuNk k
      rw [h, as_aux_mu_one] at this
      exact hk ((zpow_eq_one_iff_right₀ hε0.le hε.ne').1 this.symm)
    · intro h
      have := hmuNk k
      rw [h, as_aux_mu_neg, as_aux_mu_one] at this
      have := zpow_pos hε0 k
      linarith
  -- beads lie on the ladder
  have hbead_ladder : ∀ z, IsBead p A z → z ∈ A ∧ ∃ k : ℤ, uCoord e r z = ε ^ k := by
    rintro z ⟨hzA, g, hg, hE, hgz⟩
    unfold IsEll at hE
    rw [as_aux_trace] at hE
    -- a half-turn of `Γ0(p)⁺` fixing `z`
    obtain ⟨h, hhG, hht, hhz⟩ : ∃ h ∈ FrickePlus p, h 0 0 + h 1 1 = 0 ∧ h • z = z := by
      rcases hell g hg hE with h0 | h2
      · exact ⟨g, hg, h0, hgz⟩
      · refine ⟨g * g, (FrickePlus p).mul_mem hg hg, ?_, by rw [mul_smul, hgz, hgz]⟩
        rw [as_aux_trace_mul_self, h2]
        ring
    have hzc := (hax z).1 hzA
    obtain ⟨hs1, hs2⟩ := as_aux_halfturn_swap hhz hht hzc
    obtain ⟨k, hk | hk⟩ := hswap h hhG hs1 hs2 <;>
    · have hfx : (σ * N ^ k) • z = z := by
        rw [hk] at hhz
        first | exact hhz | (rw [as_aux_neg_smul] at hhz; exact hhz)
      refine ⟨hzA, k, ?_⟩
      obtain ⟨hzp, hu⟩ := hzP z hzA
      have hfx' := hfx
      rw [hzp, mul_smul, hNP k _ hu, hσP _ (by positivity)] at hfx'
      have hu2 := congrArg (uCoord e r) hfx'
      rw [hPu _ (by positivity), hPu _ hu] at hu2
      have hek : 0 < ε ^ k := zpow_pos hε0 k
      have hsq : uCoord e r z ^ 2 = (ε ^ k) ^ 2 := by
        field_simp at hu2
        linear_combination -hu2
      exact (sq_eq_sq₀ hu.le hek.le).1 hsq
  -- the ladder lies in the reflection set
  have hladder_refl : ∀ z, (z ∈ A ∧ ∃ k : ℤ, uCoord e r z = ε ^ k) →
      z ∈ reflSet (FrickePlus p) A := by
    rintro z ⟨hzA, k, hk⟩
    refine ⟨hzA, σ * N ^ k, (hfam k).2.2.1, hσNk_sq k, ?_⟩
    obtain ⟨hzp, -⟩ := hzP z hzA
    rw [hzp, hk]
    exact hσNk_fix k
  -- the reflection set lies in the bead set
  have hrefl_bead : ∀ z, z ∈ reflSet (FrickePlus p) A → IsBead p A z := by
    rintro z ⟨hzA, g, ⟨hgG, -⟩, hgh, hgz⟩
    refine ⟨hzA, g, hgG, ?_, hgz⟩
    unfold IsEll
    rw [as_aux_trace, as_aux_trace_of_halfTurn hgh]
    norm_num
  have hB : {z | IsBead p A z} = {z | z ∈ A ∧ ∃ k : ℤ, uCoord e r z = ε ^ k} := by
    ext z
    exact ⟨hbead_ladder z, fun h => hrefl_bead z (hladder_refl z h)⟩
  refine ⟨⟨hr, Set.ext hax⟩, N, σ, as_aux_N_coe p n hp, hNmem, hσF, hσσ,
    ⟨P 1, hPA 1 one_pos, hPu 1 one_pos, ?_⟩, hσN, hNk, hStab, ?_, hB, ?_⟩
  · rw [hσP 1 one_pos, inv_one]
  · ext z
    exact ⟨hrefl_bead z, fun h => hladder_refl z (hbead_ladder z h)⟩
  · rw [hB]
    ext s
    constructor
    · rintro ⟨z, ⟨-, k, hk⟩, rfl⟩
      exact ⟨k, hk.symm⟩
    · rintro ⟨k, rfl⟩
      have hk : 0 < ε ^ k := zpow_pos hε0 k
      exact ⟨P (ε ^ k), ⟨hPA _ hk, k, hPu _ hk⟩, hPu _ hk⟩

/-! ### D10 — the floor `p = 2` (`n = 2`, `ε = 1 + √2`): data copied from
`RootAtlas/Necklace/Solution.lean` l. 545–677 -/

private lemma as_aux_floorN22 :
    floorN 2 2 = !![4 * (√2)⁻¹, -(√2)⁻¹; 2 * (√2)⁻¹, 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [floorN, Tmat, wMat, sq, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

private lemma as_aux_fix2 (x : ℝ) :
    IsBdryFix (floorN 2 2) x ↔ x = 1 - √2 / 2 ∨ x = 1 + √2 / 2 := by
  have hs := as_aux_s2
  have hs0 : (√2 : ℝ) ≠ 0 := by positivity
  have hu : (√2 : ℝ) * (√2)⁻¹ = 1 := mul_inv_cancel₀ hs0
  simp only [IsBdryFix, as_aux_floorN22, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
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

private lemma as_aux_hr2 : (0 : ℝ) < √2 / 2 := by positivity

private lemma as_aux_step2 (t : ℝ) (ht : 0 < t) (ht' : 0 < t / (1 + √2) ^ 2) :
    as_aux_N 2 2 two_pos • as_aux_pt 1 (√2 / 2) t as_aux_hr2 ht =
      as_aux_pt 1 (√2 / 2) (t / (1 + √2) ^ 2) as_aux_hr2 ht' := by
  have hs := as_aux_s2
  have hs0 : (√2 : ℝ) ≠ 0 := by positivity
  have hc : t / (1 + √2) ^ 2 = (3 - 2 * √2) * t := by
    rw [div_eq_iff (by positivity)]
    linear_combination (t * (1 + 2 * √2)) * hs
  have hpos : 0 < (3 - 2 * √2) * t := by rw [← hc]; exact ht'
  rw [as_aux_pt_congr (h₂ := hpos) hc]
  have hd1 : (1 + t ^ 2) ≠ 0 := by positivity
  have hd2 : (1 + ((3 - 2 * √2) * t) ^ 2) ≠ 0 := by positivity
  apply as_aux_smul_eq
  · simp only [as_aux_N_coe, as_aux_floorN22, Matrix.of_apply, Matrix.cons_val',
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
      as_aux_pt_re, as_aux_pt_im]
    field_simp
    linear_combination (-4 * √2 ^ 2 * t ^ 4 + 4 * √2 ^ 2 * t ^ 2 + 12 * √2 * t ^ 4 - 4 * √2 * t ^ 2
      - 9 * t ^ 4 - 10 * t ^ 2 - 1) * hs
  · simp only [as_aux_N_coe, as_aux_floorN22, Matrix.of_apply, Matrix.cons_val',
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
      as_aux_pt_re, as_aux_pt_im]
    field_simp
    linear_combination (2 * (2 * √2 * t ^ 2 - 3 * t ^ 2 + 1)) * hs

private lemma as_aux_pt2_one_re : (as_aux_pt 1 (√2 / 2) 1 as_aux_hr2 one_pos).re = 1 := by
  rw [as_aux_pt_re]
  norm_num

private lemma as_aux_pt2_one_im :
    (as_aux_pt 1 (√2 / 2) 1 as_aux_hr2 one_pos).im = √2 / 2 := by
  rw [as_aux_pt_im]
  norm_num

/-- `γ₀ = [[3, 1], [2, 1]] ∈ Γ0(2)`; copied from Necklace l. 638. -/
private def as_aux_g02 : SL(2, ℤ) :=
  ⟨!![3, 1; 2, 1], by simp [Matrix.det_fin_two]⟩

/-- `σ = F₀ = γ₀ w₂`, the Fricke-coset involution at the top of the axis (RC-03); copied from
Necklace l. 642. -/
private noncomputable def as_aux_F02 : SL(2, ℝ) :=
  (as_aux_g02 : SL(2, ℝ)) * as_aux_W 2 two_pos

private lemma as_aux_F02_coe : ((as_aux_F02 : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) =
    !![2 * (√2)⁻¹, -3 * (√2)⁻¹; 2 * (√2)⁻¹, -2 * (√2)⁻¹] := by
  rw [as_aux_F02, Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_matrix_coe,
    as_aux_W_coe]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [as_aux_g02, wMat, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

private lemma as_aux_g02_typeI : IsTypeI 2 (as_aux_g02 : SL(2, ℝ)) := by
  refine ⟨as_aux_g02, ?_, rfl⟩
  rw [CongruenceSubgroup.Gamma0_mem]
  decide

private lemma as_aux_F02_mem : as_aux_F02 ∈ FrickePlus 2 :=
  (FrickePlus 2).mul_mem (as_aux_typeI_mem 2 as_aux_g02_typeI) (as_aux_W_mem 2 two_pos)

private lemma as_aux_F02_trace : as_aux_F02 0 0 + as_aux_F02 1 1 = 0 := by
  rw [as_aux_F02_coe]
  simp

/-- `F₀` fixes the top `u = 1`; after Necklace l. 658 (`nk_aux_bead2_top`). -/
private lemma as_aux_F02_fix : as_aux_F02 • as_aux_pt 1 (√2 / 2) 1 as_aux_hr2 one_pos =
    as_aux_pt 1 (√2 / 2) 1 as_aux_hr2 one_pos := by
  have hs := as_aux_s2
  have hs0 : (√2 : ℝ) ≠ 0 := by positivity
  apply as_aux_smul_eq
  · simp only [as_aux_F02_coe, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
      as_aux_pt2_one_re, as_aux_pt2_one_im]
    field_simp
    linear_combination hs
  · simp only [as_aux_F02_coe, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
      as_aux_pt2_one_re, as_aux_pt2_one_im]
    field_simp
    linear_combination (0 : ℝ) * hs

/-- The multiplier of `N` at `e + r = 1 + √2/2` is `ε = 1 + √2`. -/
private lemma as_aux_mu2 : as_aux_mu (1 + √2 / 2) (as_aux_N 2 2 two_pos) = 1 + √2 := by
  have hs := as_aux_s2
  have h2 : (2 : ℝ) * (√2)⁻¹ = √2 := by rw [← div_eq_mul_inv, Real.div_sqrt]
  unfold as_aux_mu
  simp only [as_aux_N_coe, as_aux_floorN22, Matrix.of_apply, Matrix.cons_val',
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one]
  rw [h2]
  linear_combination (1 / 2 : ℝ) * hs

/-- The elliptic traces of `Γ0(2)⁺` in the form the bead ladder reads. -/
private lemma as_aux_ell2' (g : SL(2, ℝ)) (hg : g ∈ FrickePlus 2) (h : |g 0 0 + g 1 1| < 2) :
    g 0 0 + g 1 1 = 0 ∨ (g 0 0 + g 1 1) ^ 2 = 2 := by
  rcases as_aux_ell2 g hg h with h0 | h0 | h0
  · exact Or.inl h0
  · right; rw [h0]; exact as_aux_s2
  · right; rw [h0, neg_sq]; exact as_aux_s2

/-! ### D11 — the floor `p = 5` (`n = 1`, `ε = φ`): data copied from
`RootAtlas/Necklace/Solution.lean` l. 766–901 -/

private lemma as_aux_floorN51 :
    floorN 5 1 = !![5 * (√5)⁻¹, -(√5)⁻¹; 5 * (√5)⁻¹, 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [floorN, Tmat, wMat, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

private lemma as_aux_fix5 (x : ℝ) :
    IsBdryFix (floorN 5 1) x ↔ x = 1 / 2 - √5 / 10 ∨ x = 1 / 2 + √5 / 10 := by
  have hs := as_aux_s5
  have hs0 : (√5 : ℝ) ≠ 0 := by positivity
  have hu : (√5 : ℝ) * (√5)⁻¹ = 1 := mul_inv_cancel₀ hs0
  simp only [IsBdryFix, as_aux_floorN51, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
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

private lemma as_aux_hr5 : (0 : ℝ) < √5 / 10 := by positivity

private lemma as_aux_hp5 : (0 : ℕ) < 5 := by norm_num

private lemma as_aux_phi : Real.goldenRatio = (1 + √5) / 2 := rfl

private lemma as_aux_step5 (t : ℝ) (ht : 0 < t) (ht' : 0 < t / Real.goldenRatio ^ 2) :
    as_aux_N 5 1 as_aux_hp5 • as_aux_pt (1 / 2) (√5 / 10) t as_aux_hr5 ht =
      as_aux_pt (1 / 2) (√5 / 10) (t / Real.goldenRatio ^ 2) as_aux_hr5 ht' := by
  have hs := as_aux_s5
  have hs0 : (√5 : ℝ) ≠ 0 := by positivity
  have hc : t / Real.goldenRatio ^ 2 = ((3 - √5) / 2) * t := by
    rw [div_eq_iff (by positivity), as_aux_phi]
    linear_combination (t * (√5 - 1) / 8) * hs
  have hpos : 0 < ((3 - √5) / 2) * t := by rw [← hc]; exact ht'
  rw [as_aux_pt_congr (h₂ := hpos) hc]
  have hd1 : (1 + t ^ 2) ≠ 0 := by positivity
  have hd2 : (1 + ((3 - √5) / 2 * t) ^ 2) ≠ 0 := by positivity
  apply as_aux_smul_eq
  · simp only [as_aux_N_coe, as_aux_floorN51, Matrix.of_apply, Matrix.cons_val',
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
      as_aux_pt_re, as_aux_pt_im]
    field_simp
    linear_combination (-20 * (√5 ^ 2 * t ^ 4 - √5 ^ 2 * t ^ 2 - 6 * √5 * t ^ 4 + 4 * √5 * t ^ 2
      + 9 * t ^ 4 + 13 * t ^ 2 + 4)) * hs
  · simp only [as_aux_N_coe, as_aux_floorN51, Matrix.of_apply, Matrix.cons_val',
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
      as_aux_pt_re, as_aux_pt_im]
    field_simp
    linear_combination (10 * (√5 * t ^ 2 - 3 * t ^ 2 + 2)) * hs

private lemma as_aux_pt5_one_re :
    (as_aux_pt (1 / 2) (√5 / 10) 1 as_aux_hr5 one_pos).re = 1 / 2 := by
  rw [as_aux_pt_re]
  norm_num

private lemma as_aux_pt5_one_im :
    (as_aux_pt (1 / 2) (√5 / 10) 1 as_aux_hr5 one_pos).im = √5 / 10 := by
  rw [as_aux_pt_im]
  norm_num

/-- `γ₀ = [[3, 1], [5, 2]] ∈ Γ0(5)`; copied from Necklace l. 861. -/
private def as_aux_g05 : SL(2, ℤ) :=
  ⟨!![3, 1; 5, 2], by simp [Matrix.det_fin_two]⟩

/-- `σ = F₀ = γ₀ w₅` (RC-03); copied from Necklace l. 865. -/
private noncomputable def as_aux_F05 : SL(2, ℝ) :=
  (as_aux_g05 : SL(2, ℝ)) * as_aux_W 5 as_aux_hp5

private lemma as_aux_F05_coe : ((as_aux_F05 : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) =
    !![5 * (√5)⁻¹, -3 * (√5)⁻¹; 10 * (√5)⁻¹, -5 * (√5)⁻¹] := by
  rw [as_aux_F05, Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_matrix_coe,
    as_aux_W_coe]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [as_aux_g05, wMat, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

private lemma as_aux_g05_typeI : IsTypeI 5 (as_aux_g05 : SL(2, ℝ)) := by
  refine ⟨as_aux_g05, ?_, rfl⟩
  rw [CongruenceSubgroup.Gamma0_mem]
  decide

private lemma as_aux_F05_mem : as_aux_F05 ∈ FrickePlus 5 :=
  (FrickePlus 5).mul_mem (as_aux_typeI_mem 5 as_aux_g05_typeI) (as_aux_W_mem 5 as_aux_hp5)

private lemma as_aux_F05_trace : as_aux_F05 0 0 + as_aux_F05 1 1 = 0 := by
  rw [as_aux_F05_coe]
  simp

/-- `F₀` fixes the top `u = 1`; after Necklace l. 881 (`nk_aux_bead5_top`). -/
private lemma as_aux_F05_fix : as_aux_F05 • as_aux_pt (1 / 2) (√5 / 10) 1 as_aux_hr5 one_pos =
    as_aux_pt (1 / 2) (√5 / 10) 1 as_aux_hr5 one_pos := by
  have hs := as_aux_s5
  have hs0 : (√5 : ℝ) ≠ 0 := by positivity
  apply as_aux_smul_eq
  · simp only [as_aux_F05_coe, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
      as_aux_pt5_one_re, as_aux_pt5_one_im]
    field_simp
    linear_combination 4 * hs
  · simp only [as_aux_F05_coe, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
      as_aux_pt5_one_re, as_aux_pt5_one_im]
    field_simp
    linear_combination (0 : ℝ) * hs

/-- The multiplier of `N` at `e + r = 1/2 + √5/10` is `ε = φ`. -/
private lemma as_aux_mu5 :
    as_aux_mu (1 / 2 + √5 / 10) (as_aux_N 5 1 as_aux_hp5) = Real.goldenRatio := by
  have hs := as_aux_s5
  have h5 : (5 : ℝ) * (√5)⁻¹ = √5 := by rw [← div_eq_mul_inv, Real.div_sqrt]
  unfold as_aux_mu
  simp only [as_aux_N_coe, as_aux_floorN51, Matrix.of_apply, Matrix.cons_val',
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one]
  rw [h5, as_aux_phi]
  linear_combination (1 / 10 : ℝ) * hs

/-! ## The theorems -/

/-- RA-065, floor `p = 2` (`n = 2`, `ε = ε₈ = 1 + √2`): Theorem 6.8.
Leg `L:RA-065`; §6.3, Theorem 6.8, (6.17)–(6.18), `B1-PUB.md` l. 2045–2052; pdf `e08954fc`
p. 50. -/
theorem ra_065_floor2 : BeadLadder 2 2 1 (√2 / 2) (1 + √2) := by
  have hε : (1 : ℝ) < 1 + √2 := by
    have : (0 : ℝ) < √2 := by positivity
    linarith
  exact as_aux_beadladder 2 2 two_pos 1 (√2 / 2) (1 + √2) as_aux_hr2 hε as_aux_fix2
    as_aux_step2 as_aux_mu2 as_aux_F02 as_aux_F02_mem as_aux_F02_trace as_aux_F02_fix
    as_aux_gap2 as_aux_ell2'

/-- RA-065, floor `p = 5` (`n = 1`, `ε = φ`): Theorem 6.8.
Leg `L:RA-065`; §6.3, Theorem 6.8, (6.17)–(6.18), `B1-PUB.md` l. 2045–2052; pdf `e08954fc`
p. 50. -/
theorem ra_065_floor5 : BeadLadder 5 1 (1 / 2) (√5 / 10) Real.goldenRatio :=
  as_aux_beadladder 5 1 as_aux_hp5 (1 / 2) (√5 / 10) Real.goldenRatio as_aux_hr5
    Real.one_lt_goldenRatio as_aux_fix5 as_aux_step5 as_aux_mu5 as_aux_F05 as_aux_F05_mem
    as_aux_F05_trace as_aux_F05_fix as_aux_gap5
    (fun g hg h => Or.inl (as_aux_ell5 g hg h))

/-! ### D12 — the circle-preservation lemma (converse of D7) -/

/-- The quadratic identity of D7 without its hypothesis: the form `Q ∘ g` evaluated at `z`
equals `|c z + d|²` times the circle defect of `g • z`. -/
private lemma as_aux_circle_id (g : SL(2, ℝ)) (z : ℍ) (e r : ℝ) :
    (g 0 0 ^ 2 - 2 * e * g 0 0 * g 1 0 + (e ^ 2 - r ^ 2) * g 1 0 ^ 2) * (z.re ^ 2 + z.im ^ 2)
      + (2 * g 0 0 * g 0 1 - 2 * e * (g 0 0 * g 1 1 + g 0 1 * g 1 0)
          + 2 * (e ^ 2 - r ^ 2) * g 1 0 * g 1 1) * z.re
      + (g 0 1 ^ 2 - 2 * e * g 0 1 * g 1 1 + (e ^ 2 - r ^ 2) * g 1 1 ^ 2) =
    ((g 1 0 * z.re + g 1 1) ^ 2 + (g 1 0 * z.im) ^ 2) *
      (((g • z).re - e) ^ 2 + (g • z).im ^ 2 - r ^ 2) := by
  obtain ⟨E1, E2⟩ := as_aux_smul_eqs (g := g) (z := z) (w := g • z) rfl
  linear_combination
    (g 0 0 * z.re + g 0 1 + ((g • z).re * (g 1 0 * z.re + g 1 1) - (g • z).im * (g 1 0 * z.im))
        - 2 * e * (g 1 0 * z.re + g 1 1)) * E1
    + (g 0 0 * z.im + ((g • z).re * (g 1 0 * z.im) + (g • z).im * (g 1 0 * z.re + g 1 1))
        - 2 * e * (g 1 0 * z.im)) * E2

/-- **Circle preservation.** An element fixing or swapping the endpoints `e ∓ r` carries the
semicircle of centre `e`, radius `r` into itself. -/
private lemma as_aux_circle_preserve {g : SL(2, ℝ)} {e r : ℝ} (hr : 0 < r)
    (h : (as_aux_sends g (e - r) (e - r) ∧ as_aux_sends g (e + r) (e + r)) ∨
      (as_aux_sends g (e - r) (e + r) ∧ as_aux_sends g (e + r) (e - r)))
    (z : ℍ) (hz : (z.re - e) ^ 2 + z.im ^ 2 = r ^ 2) :
    ((g • z).re - e) ^ 2 + (g • z).im ^ 2 = r ^ 2 := by
  -- both endpoints go to roots of `Q = (X - (e - r) Y)(X - (e + r) Y)`
  have root : ∀ x₀ y₀ : ℝ, as_aux_sends g x₀ y₀ → (y₀ = e - r ∨ y₀ = e + r) →
      g 0 0 ^ 2 * x₀ ^ 2 + 2 * g 0 0 * g 0 1 * x₀ + g 0 1 ^ 2
        - 2 * e * ((g 0 0 * x₀ + g 0 1) * (g 1 0 * x₀ + g 1 1))
        + (e ^ 2 - r ^ 2) * (g 1 0 * x₀ + g 1 1) ^ 2 = 0 := by
    intro x₀ y₀ hs hy
    unfold as_aux_sends at hs
    have hq : (y₀ - (e - r)) * (y₀ - (e + r)) = 0 := by rcases hy with rfl | rfl <;> ring
    linear_combination (g 0 0 * x₀ + g 0 1 + y₀ * (g 1 0 * x₀ + g 1 1)
        - 2 * e * (g 1 0 * x₀ + g 1 1)) * hs + (g 1 0 * x₀ + g 1 1) ^ 2 * hq
  obtain ⟨r1, r2⟩ : (g 0 0 ^ 2 * (e - r) ^ 2 + 2 * g 0 0 * g 0 1 * (e - r) + g 0 1 ^ 2
        - 2 * e * ((g 0 0 * (e - r) + g 0 1) * (g 1 0 * (e - r) + g 1 1))
        + (e ^ 2 - r ^ 2) * (g 1 0 * (e - r) + g 1 1) ^ 2 = 0) ∧
      (g 0 0 ^ 2 * (e + r) ^ 2 + 2 * g 0 0 * g 0 1 * (e + r) + g 0 1 ^ 2
        - 2 * e * ((g 0 0 * (e + r) + g 0 1) * (g 1 0 * (e + r) + g 1 1))
        + (e ^ 2 - r ^ 2) * (g 1 0 * (e + r) + g 1 1) ^ 2 = 0) := by
    rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact ⟨root _ _ h1 (Or.inl rfl), root _ _ h2 (Or.inr rfl)⟩
    · exact ⟨root _ _ h1 (Or.inr rfl), root _ _ h2 (Or.inl rfl)⟩
  obtain ⟨α, hα⟩ : ∃ α : ℝ, α = g 0 0 ^ 2 - 2 * e * g 0 0 * g 1 0 + (e ^ 2 - r ^ 2) * g 1 0 ^ 2 :=
    ⟨_, rfl⟩
  obtain ⟨β, hβ⟩ : ∃ β : ℝ, β = 2 * g 0 0 * g 0 1 - 2 * e * (g 0 0 * g 1 1 + g 0 1 * g 1 0)
      + 2 * (e ^ 2 - r ^ 2) * g 1 0 * g 1 1 := ⟨_, rfl⟩
  obtain ⟨γ, hγ⟩ : ∃ γ : ℝ, γ = g 0 1 ^ 2 - 2 * e * g 0 1 * g 1 1 + (e ^ 2 - r ^ 2) * g 1 1 ^ 2 :=
    ⟨_, rfl⟩
  have q1 : α * (e - r) ^ 2 + β * (e - r) + γ = 0 := by
    linear_combination r1 + (e - r) ^ 2 * hα + (e - r) * hβ + hγ
  have q2 : α * (e + r) ^ 2 + β * (e + r) + γ = 0 := by
    linear_combination r2 + (e + r) ^ 2 * hα + (e + r) * hβ + hγ
  have hβ' : β = -2 * e * α := by
    have : (2 * r) * (β + 2 * e * α) = 0 := by linear_combination q2 - q1
    rcases mul_eq_zero.1 this with h0 | h0
    · exact absurd h0 (by positivity)
    · linarith
  have hγ' : γ = α * (e ^ 2 - r ^ 2) := by
    rw [hβ'] at q1
    linear_combination q1
  have hF := as_aux_circle_id g z e r
  rw [← hα, ← hβ, ← hγ, hβ', hγ'] at hF
  have hD : (g 1 0 * z.re + g 1 1) ^ 2 + (g 1 0 * z.im) ^ 2 ≠ 0 := by
    intro h0
    have hy := z.im_pos
    obtain ⟨hA, hB⟩ := (add_eq_zero_iff_of_nonneg (sq_nonneg _) (sq_nonneg _)).1 h0
    have h1 : g 1 0 * z.im = 0 := (pow_eq_zero_iff two_ne_zero).1 hB
    have hc : g 1 0 = 0 := by
      rcases mul_eq_zero.1 h1 with h | h
      · exact h
      · exact absurd h hy.ne'
    have hd : g 1 1 = 0 := by
      have := (pow_eq_zero_iff two_ne_zero).1 hA
      rw [hc] at this
      simpa using this
    have hdet := as_aux_det g
    rw [hc, hd] at hdet
    norm_num at hdet
  have : ((g 1 0 * z.re + g 1 1) ^ 2 + (g 1 0 * z.im) ^ 2) *
      (((g • z).re - e) ^ 2 + (g • z).im ^ 2 - r ^ 2) = 0 := by
    rw [← hF]
    linear_combination α * hz
  rcases mul_eq_zero.1 this with h0 | h0
  · exact absurd h0 hD
  · linarith

/-! ### D13 — the type model of `G(4)` (after `RootAtlas/EvenStages/Solution.lean` l. 69–250,
`typeI 2`, `typeII 2`, `ra_088_exactly_one_type`), read on `SL(2, ℝ)` entries -/

/-- Type I at `√2`: `[[a, b√2], [c√2, d]]`, `a, b, c, d ∈ ℤ`. -/
private def as_aux_TyI (g : SL(2, ℝ)) : Prop :=
  ∃ a b c d : ℤ, g 0 0 = a ∧ g 0 1 = b * √2 ∧ g 1 0 = c * √2 ∧ g 1 1 = d

/-- Type II at `√2`: `[[a√2, b], [c, d√2]]`, `a, b, c, d ∈ ℤ`. -/
private def as_aux_TyII (g : SL(2, ℝ)) : Prop :=
  ∃ a b c d : ℤ, g 0 0 = a * √2 ∧ g 0 1 = b ∧ g 1 0 = c ∧ g 1 1 = d * √2

/-- Products in the type model. -/
private lemma as_aux_ty_mul {g h : SL(2, ℝ)} (hg : as_aux_TyI g ∨ as_aux_TyII g)
    (hh : as_aux_TyI h ∨ as_aux_TyII h) : as_aux_TyI (g * h) ∨ as_aux_TyII (g * h) := by
    have hs := as_aux_s2
    rcases hg with (⟨a, b, c, d, h1, h2, h3, h4⟩ | ⟨a, b, c, d, h1, h2, h3, h4⟩) <;>
    rcases hh with (⟨a', b', c', d', k1, k2, k3, k4⟩ | ⟨a', b', c', d', k1, k2, k3, k4⟩)
    · left
      refine ⟨a * a' + 2 * b * c', a * b' + b * d', c * a' + d * c', 2 * c * b' + d * d',
        ?_, ?_, ?_, ?_⟩ <;>
        simp only [as_aux_mul_apply, h1, h2, h3, h4, k1, k2, k3, k4] <;> push_cast
      · linear_combination (b * c' : ℝ) * hs
      · ring
      · ring
      · linear_combination (c * b' : ℝ) * hs
    · right
      refine ⟨a * a' + b * c', a * b' + 2 * b * d', 2 * c * a' + d * c', c * b' + d * d',
        ?_, ?_, ?_, ?_⟩ <;>
        simp only [as_aux_mul_apply, h1, h2, h3, h4, k1, k2, k3, k4] <;> push_cast
      · ring
      · linear_combination (b * d' : ℝ) * hs
      · linear_combination (c * a' : ℝ) * hs
      · ring
    · right
      refine ⟨a * a' + b * c', 2 * a * b' + b * d', c * a' + 2 * d * c', c * b' + d * d',
        ?_, ?_, ?_, ?_⟩ <;>
        simp only [as_aux_mul_apply, h1, h2, h3, h4, k1, k2, k3, k4] <;> push_cast
      · ring
      · linear_combination (a * b' : ℝ) * hs
      · linear_combination (d * c' : ℝ) * hs
      · ring
    · left
      refine ⟨2 * a * a' + b * c', a * b' + b * d', c * a' + d * c', c * b' + 2 * d * d',
        ?_, ?_, ?_, ?_⟩ <;>
        simp only [as_aux_mul_apply, h1, h2, h3, h4, k1, k2, k3, k4] <;> push_cast
      · linear_combination (a * a' : ℝ) * hs
      · ring
      · ring
      · linear_combination (d * d' : ℝ) * hs
/-- Inverses in the type model. -/
private lemma as_aux_ty_inv {g : SL(2, ℝ)} (hg : as_aux_TyI g ∨ as_aux_TyII g) :
    as_aux_TyI g⁻¹ ∨ as_aux_TyII g⁻¹ := by
    obtain ⟨i00, i01, i10, i11⟩ := as_aux_inv_apply g
    rcases hg with ⟨a, b, c, d, h1, h2, h3, h4⟩ | ⟨a, b, c, d, h1, h2, h3, h4⟩
    · left
      exact ⟨d, -b, -c, a, by rw [i00, h4], by rw [i01, h2]; push_cast; ring,
        by rw [i10, h3]; push_cast; ring, by rw [i11, h1]⟩
    · right
      exact ⟨d, -b, -c, a, by rw [i00, h4], by rw [i01, h2]; push_cast; ring,
        by rw [i10, h3]; push_cast; ring, by rw [i11, h1]⟩

/-- The type model `Type I ∪ Type II` as a subgroup of `SL(2, ℝ)`. -/
private def as_aux_Model : Subgroup SL(2, ℝ) where
  carrier := {g | as_aux_TyI g ∨ as_aux_TyII g}
  mul_mem' hg hh := as_aux_ty_mul hg hh
  one_mem' := Or.inl ⟨1, 0, 0, 1, by simp, by simp, by simp, by simp⟩
  inv_mem' hg := as_aux_ty_inv hg

/-- `λ₄ = 2 cos(π/4) = √2`; copied from `RootAtlas/Axes/Solution.lean` l. 126
(`ra_aux_lam4`). -/
private lemma as_aux_lam4 : 2 * Real.cos (Real.pi / 4) = √2 := by
  rw [Real.cos_pi_div_four]; ring

private lemma as_aux_S_apply :
    heckeS 0 0 = 0 ∧ heckeS 0 1 = -1 ∧ heckeS 1 0 = 1 ∧ heckeS 1 1 = 0 := by
  simp [heckeS]

private lemma as_aux_T_apply (lam : ℝ) :
    heckeT lam 0 0 = 1 ∧ heckeT lam 0 1 = lam ∧ heckeT lam 1 0 = 0 ∧ heckeT lam 1 1 = 1 := by
  simp [heckeT]

/-- `G(4) ⊆ Type I ∪ Type II` (EvenStages `ra_088_exactly_one_type`, the containment half). -/
private lemma as_aux_G4_le_model :
    heckeGroup (2 * Real.cos (Real.pi / 4)) ≤ as_aux_Model := by
  unfold heckeGroup
  rw [Subgroup.closure_le]
  intro g hg
  rcases hg with rfl | rfl
  · obtain ⟨s00, s01, s10, s11⟩ := as_aux_S_apply
    exact Or.inr ⟨0, -1, 1, 0, by rw [s00]; simp, by rw [s01]; simp, by rw [s10]; simp,
      by rw [s11]; simp⟩
  · obtain ⟨t00, t01, t10, t11⟩ := as_aux_T_apply (2 * Real.cos (Real.pi / 4))
    exact Or.inl ⟨1, 1, 0, 1, by rw [t00]; simp, by rw [t01, as_aux_lam4]; simp,
      by rw [t10]; simp, by rw [t11]; simp⟩

/-- The trace grading of the type model: `a + d` with `a d - 2 b c = 1`, or a trace in `√2 ℤ`. -/
private lemma as_aux_model_trace {g : SL(2, ℝ)} (hg : g ∈ as_aux_Model) :
    (∃ a b c d : ℤ, g 0 0 + g 1 1 = ((a + d : ℤ) : ℝ) ∧ a * d - b * (2 * c) = 1) ∨
      ∃ k : ℤ, g 0 0 + g 1 1 = k * √2 := by
  have hs := as_aux_s2
  have hdet := as_aux_det g
  rcases hg with ⟨a, b, c, d, h1, h2, h3, h4⟩ | ⟨a, b, c, d, h1, h2, h3, h4⟩
  · left
    refine ⟨a, b, c, d, by rw [h1, h4]; push_cast; ring, ?_⟩
    rw [h1, h2, h3, h4] at hdet
    have : ((a * d - b * (2 * c) : ℤ) : ℝ) = 1 := by
      push_cast
      linear_combination hdet + (b * c : ℝ) * hs
    exact_mod_cast this
  · right
    exact ⟨a + d, by rw [h1, h4]; push_cast; ring⟩

/-- **The trace gap of `G(4)`**: no trace in `[2, ε + ε⁻¹) = [2, 2√2)` but `2`. -/
private lemma as_aux_gap4 (g : SL(2, ℝ)) (hg : g ∈ heckeGroup (2 * Real.cos (Real.pi / 4)))
    (h1 : 2 ≤ (g : Matrix (Fin 2) (Fin 2) ℝ).trace)
    (h2 : (g : Matrix (Fin 2) (Fin 2) ℝ).trace < (1 + √2) + (1 + √2)⁻¹) :
    (g : Matrix (Fin 2) (Fin 2) ℝ).trace = 2 := by
  have hs := as_aux_s2
  have hs0 : 0 < (√2 : ℝ) := by positivity
  have hsl : (√2 : ℝ) < 3 / 2 := by nlinarith
  rw [as_aux_inv_eps2] at h2
  rw [as_aux_trace] at h1 h2 ⊢
  rcases as_aux_model_trace (as_aux_G4_le_model hg) with ⟨a, b, c, d, ht, -⟩ | ⟨k, ht⟩
  · rw [ht] at h1 h2 ⊢
    have hlo : (2 : ℤ) ≤ a + d := by exact_mod_cast h1
    have hhi : a + d < (3 : ℤ) := by
      have : ((a + d : ℤ) : ℝ) < 3 := by linarith
      exact_mod_cast this
    have : a + d = 2 := by omega
    rw [this]
    norm_num
  · rw [ht] at h1 h2
    have hk2 : (k : ℝ) < 2 := by nlinarith
    have hk1 : (1 : ℝ) < k := by nlinarith
    have hk2' : k < 2 := by exact_mod_cast hk2
    have hk1' : 1 < k := by exact_mod_cast hk1
    omega

/-- **Elliptic traces of `G(4)`**: `0` or `±√2` (no Type I trace `±1`, by parity). -/
private lemma as_aux_ell4 (g : SL(2, ℝ)) (hg : g ∈ heckeGroup (2 * Real.cos (Real.pi / 4)))
    (h : |g 0 0 + g 1 1| < 2) :
    g 0 0 + g 1 1 = 0 ∨ g 0 0 + g 1 1 = √2 ∨ g 0 0 + g 1 1 = -√2 := by
  have hs := as_aux_s2
  have hs0 : 0 < (√2 : ℝ) := by positivity
  rcases as_aux_model_trace (as_aux_G4_le_model hg) with ⟨a, b, c, d, ht, hdet⟩ | ⟨k, ht⟩
  · rw [ht] at h ⊢
    have h' : |a + d| < 2 := by exact_mod_cast h
    rw [abs_lt] at h'
    have : a + d = 0 ∨ a + d = 1 ∨ a + d = -1 := by omega
    rcases this with h0 | h0 | h0
    · left
      rw [h0]
      norm_num
    · exact (as_aux_no_trace_one 2 (Or.inl rfl) a b (2 * c) d hdet (by simp)
        (Or.inl h0)).elim
    · exact (as_aux_no_trace_one 2 (Or.inl rfl) a b (2 * c) d hdet (by simp)
        (Or.inr h0)).elim
  · rw [ht] at h ⊢
    rw [abs_lt] at h
    have hk1 : (k : ℝ) < 2 := by nlinarith
    have hk2 : (-2 : ℝ) < k := by nlinarith
    have hk1' : k < 2 := by exact_mod_cast hk1
    have hk2' : -2 < k := by exact_mod_cast hk2
    have : k = 0 ∨ k = 1 ∨ k = -1 := by omega
    rcases this with rfl | rfl | rfl
    · left; simp
    · right; left; simp
    · right; right; simp

/-! ### D14 — the setwise stabiliser of a semicircle in a subgroup with a trace gap -/

/-- An element fixing or swapping the endpoints lies in the setwise stabiliser. -/
private lemma as_aux_fs_stab {A : Set ℍ} {e r : ℝ} (hr : 0 < r)
    (hax : ∀ z : ℍ, z ∈ A ↔ (z.re - e) ^ 2 + z.im ^ 2 = r ^ 2) {g : SL(2, ℝ)}
    (h : (as_aux_sends g (e - r) (e - r) ∧ as_aux_sends g (e + r) (e + r)) ∨
      (as_aux_sends g (e - r) (e + r) ∧ as_aux_sends g (e + r) (e - r))) :
    g ∈ MulAction.stabilizer SL(2, ℝ) A := by
  have hinv : (as_aux_sends g⁻¹ (e - r) (e - r) ∧ as_aux_sends g⁻¹ (e + r) (e + r)) ∨
      (as_aux_sends g⁻¹ (e - r) (e + r) ∧ as_aux_sends g⁻¹ (e + r) (e - r)) := by
    rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact Or.inl ⟨as_aux_sends_inv h1, as_aux_sends_inv h2⟩
    · exact Or.inr ⟨as_aux_sends_inv h2, as_aux_sends_inv h1⟩
  rw [as_aux_mem_stab]
  apply as_aux_stab_of
  · intro z hz
    rw [hax] at hz ⊢
    exact as_aux_circle_preserve hr h z hz
  · intro z hz
    rw [hax] at hz ⊢
    exact as_aux_circle_preserve hr hinv z hz

/-- **The setwise stabiliser of a semicircle** in a subgroup `G ∋ -1` with the trace gap at
`ε`, from an endpoint-fixing `N ∈ G` of multiplier `ε` and an endpoint swap `σ ∈ G`:
`{±Nᵏ, ±σNᵏ}`. -/
private lemma as_aux_stab_set (G : Subgroup SL(2, ℝ)) (hneg : (-1 : SL(2, ℝ)) ∈ G)
    {e r ε : ℝ} (hr : 0 < r) (hε : 1 < ε) (A : Set ℍ)
    (hax : ∀ z : ℍ, z ∈ A ↔ (z.re - e) ^ 2 + z.im ^ 2 = r ^ 2)
    {N σ : SL(2, ℝ)} (hNG : N ∈ G) (hσG : σ ∈ G) (hNF : N ∈ as_aux_FixG (e - r) (e + r))
    (hμ : as_aux_mu (e + r) N = ε) (hσ1 : as_aux_sends σ (e - r) (e + r))
    (hσ2 : as_aux_sends σ (e + r) (e - r))
    (hgap : ∀ g ∈ G, 2 ≤ (g : Matrix (Fin 2) (Fin 2) ℝ).trace →
      (g : Matrix (Fin 2) (Fin 2) ℝ).trace < ε + ε⁻¹ →
        (g : Matrix (Fin 2) (Fin 2) ℝ).trace = 2) :
    StabAxis G A =
      {g | ∃ k : ℤ, g = N ^ k ∨ g = -(N ^ k) ∨ g = σ * N ^ k ∨ g = -(σ * N ^ k)} := by
  have hx : e - r ≠ e + r := by linarith
  have hstabN := as_aux_fs_stab hr hax (g := N) (Or.inl hNF)
  have hstabσ := as_aux_fs_stab hr hax (g := σ) (Or.inr ⟨hσ1, hσ2⟩)
  have hstabneg := as_aux_fs_stab hr hax (g := -1)
    (Or.inl ⟨as_aux_sends_neg.2 (as_aux_sends_one _), as_aux_sends_neg.2 (as_aux_sends_one _)⟩)
  have heuclid : ∀ g ∈ G, g ∈ as_aux_FixG (e - r) (e + r) →
      ∃ k : ℤ, g = N ^ k ∨ g = -(N ^ k) := fun g hg hgF =>
    as_aux_euclid hx G hneg hNG hNF hε hμ hgap hg hgF
  ext g
  constructor
  · rintro ⟨hgG, hgS⟩
    have hinto : ∀ z : ℍ, (z.re - e) ^ 2 + z.im ^ 2 = r ^ 2 →
        ((g • z).re - e) ^ 2 + (g • z).im ^ 2 = r ^ 2 := by
      intro z hz
      rw [← hax] at hz ⊢
      rw [← hgS]
      exact ⟨z, hz, rfl⟩
    rcases as_aux_circle_image hr hinto with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · obtain ⟨k, hk | hk⟩ := heuclid g hgG ⟨h1, h2⟩
      · exact ⟨k, Or.inl hk⟩
      · exact ⟨k, Or.inr (Or.inl hk)⟩
    · have hF : σ⁻¹ * g ∈ as_aux_FixG (e - r) (e + r) :=
        ⟨as_aux_sends_mul h1 (as_aux_sends_inv hσ1), as_aux_sends_mul h2 (as_aux_sends_inv hσ2)⟩
      obtain ⟨k, hk | hk⟩ := heuclid _ (G.mul_mem (G.inv_mem hσG) hgG) hF
      · exact ⟨k, Or.inr (Or.inr (Or.inl (by rw [← hk, mul_inv_cancel_left])))⟩
      · exact ⟨k, Or.inr (Or.inr (Or.inr (by rw [← mul_neg, ← hk, mul_inv_cancel_left])))⟩
  · rintro ⟨k, hk⟩
    have h1 : N ^ k ∈ G := G.zpow_mem hNG k
    have h2 : N ^ k ∈ MulAction.stabilizer SL(2, ℝ) A := Subgroup.zpow_mem _ hstabN k
    rw [as_aux_StabAxis_iff]
    rcases hk with rfl | rfl | rfl | rfl
    · exact ⟨h1, h2⟩
    · rw [← neg_one_mul]
      exact ⟨G.mul_mem hneg h1, Subgroup.mul_mem _ hstabneg h2⟩
    · exact ⟨G.mul_mem hσG h1, Subgroup.mul_mem _ hstabσ h2⟩
    · rw [← neg_one_mul]
      exact ⟨G.mul_mem hneg (G.mul_mem hσG h1),
        Subgroup.mul_mem _ hstabneg (Subgroup.mul_mem _ hstabσ h2)⟩

/-! ### D15 — `G(4)`: the elements `S`, `R = TS`, `A = TST`, the point `z₀ = e^{iπ/4}` -/

private noncomputable def as_aux_A4 : SL(2, ℝ) :=
  heckeT (2 * Real.cos (Real.pi / 4)) * heckeS * heckeT (2 * Real.cos (Real.pi / 4))

private noncomputable def as_aux_R4 : SL(2, ℝ) :=
  heckeT (2 * Real.cos (Real.pi / 4)) * heckeS

private lemma as_aux_A4_apply :
    as_aux_A4 0 0 = √2 ∧ as_aux_A4 0 1 = 1 ∧ as_aux_A4 1 0 = 1 ∧ as_aux_A4 1 1 = √2 := by
  have hs := as_aux_s2
  obtain ⟨s00, s01, s10, s11⟩ := as_aux_S_apply
  obtain ⟨t00, t01', t10, t11⟩ := as_aux_T_apply (2 * Real.cos (Real.pi / 4))
  have t01 := t01'.trans as_aux_lam4
  unfold as_aux_A4
  simp only [as_aux_mul_apply, s00, s01, s10, s11, t00, t01, t10, t11]
  refine ⟨by ring, by linear_combination hs, by ring, by ring⟩

private lemma as_aux_R4sq_apply :
    (as_aux_R4 ^ 2) 0 0 = 1 ∧ (as_aux_R4 ^ 2) 0 1 = -√2 ∧ (as_aux_R4 ^ 2) 1 0 = √2 ∧
      (as_aux_R4 ^ 2) 1 1 = -1 := by
  have hs := as_aux_s2
  obtain ⟨s00, s01, s10, s11⟩ := as_aux_S_apply
  obtain ⟨t00, t01', t10, t11⟩ := as_aux_T_apply (2 * Real.cos (Real.pi / 4))
  have t01 := t01'.trans as_aux_lam4
  unfold as_aux_R4
  simp only [sq, as_aux_mul_apply, s00, s01, s10, s11, t00, t01, t10, t11]
  refine ⟨by linear_combination hs, by ring, by ring, by ring⟩

/-- `R² = A S`. -/
private lemma as_aux_R4sq_eq : as_aux_R4 ^ 2 = as_aux_A4 * heckeS := by
  obtain ⟨r00, r01, r10, r11⟩ := as_aux_R4sq_apply
  obtain ⟨a00, a01, a10, a11⟩ := as_aux_A4_apply
  obtain ⟨s00, s01, s10, s11⟩ := as_aux_S_apply
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp only [Fin.zero_eta, Fin.mk_one] <;> rw [as_aux_mul_apply] <;>
    simp only [r00, r01, r10, r11, a00, a01, a10, a11, s00, s01, s10, s11] <;> ring

private lemma as_aux_S_mem : heckeS ∈ heckeGroup (2 * Real.cos (Real.pi / 4)) :=
  Subgroup.subset_closure (Set.mem_insert _ _)

private lemma as_aux_T4_mem :
    heckeT (2 * Real.cos (Real.pi / 4)) ∈ heckeGroup (2 * Real.cos (Real.pi / 4)) :=
  Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_singleton _))

private lemma as_aux_A4_mem : as_aux_A4 ∈ heckeGroup (2 * Real.cos (Real.pi / 4)) :=
  Subgroup.mul_mem _ (Subgroup.mul_mem _ as_aux_T4_mem as_aux_S_mem) as_aux_T4_mem

private lemma as_aux_S_trace : heckeS 0 0 + heckeS 1 1 = 0 := by
  obtain ⟨s00, -, -, s11⟩ := as_aux_S_apply
  rw [s00, s11]; ring

private lemma as_aux_S_sq : heckeS * heckeS = -1 := as_aux_sq_of_trace_zero as_aux_S_trace

private lemma as_aux_neg_one_G4 : (-1 : SL(2, ℝ)) ∈ heckeGroup (2 * Real.cos (Real.pi / 4)) := by
  rw [← as_aux_S_sq]
  exact Subgroup.mul_mem _ as_aux_S_mem as_aux_S_mem

/-- The axis of `A` is the unit semicircle: its real fixed points are `±1`. -/
private lemma as_aux_fixA4 (x : ℝ) :
    IsBdryFix (as_aux_A4 : Matrix (Fin 2) (Fin 2) ℝ) x ↔ x = 0 - 1 ∨ x = 0 + 1 := by
  have hs := as_aux_s2
  have hs1 : (1 : ℝ) < √2 := by nlinarith [Real.sqrt_nonneg 2]
  obtain ⟨a00, a01, a10, a11⟩ := as_aux_A4_apply
  unfold IsBdryFix
  rw [a00, a01, a10, a11]
  constructor
  · rintro ⟨hne, heq⟩
    rw [div_eq_iff hne] at heq
    have : (x - (0 - 1)) * (x - (0 + 1)) = 0 := by linear_combination -heq
    rcases mul_eq_zero.1 this with h | h
    · left; linarith
    · right; linarith
  · intro h
    have hne : 1 * x + √2 ≠ 0 := by rcases h with rfl | rfl <;> intro h0 <;> linarith
    refine ⟨hne, ?_⟩
    rw [div_eq_iff hne]
    rcases h with rfl | rfl <;> ring

/-- `A` fixes both endpoints `±1`, with multiplier `1 + √2` at `+1`. -/
private lemma as_aux_A4_fix : as_aux_A4 ∈ as_aux_FixG (0 - 1) (0 + 1) := by
  obtain ⟨a00, a01, a10, a11⟩ := as_aux_A4_apply
  refine ⟨?_, ?_⟩ <;> unfold as_aux_sends <;> rw [a00, a01, a10, a11] <;> ring

private lemma as_aux_A4_mu : as_aux_mu (0 + 1) as_aux_A4 = 1 + √2 := by
  obtain ⟨a00, a01, a10, a11⟩ := as_aux_A4_apply
  unfold as_aux_mu
  rw [a10, a11]
  ring

/-- `S` swaps `±1`. -/
private lemma as_aux_S_swap :
    as_aux_sends heckeS (0 - 1) (0 + 1) ∧ as_aux_sends heckeS (0 + 1) (0 - 1) := by
  obtain ⟨s00, s01, s10, s11⟩ := as_aux_S_apply
  refine ⟨?_, ?_⟩ <;> unfold as_aux_sends <;> rw [s00, s01, s10, s11] <;> ring

/-- The point `z₀ = e^{iπ/4} = (√2/2)(1 + i)`; copied from `RootAtlas/Axes/Solution.lean`
l. 508–523 (`ra_aux_z4`, `ra_aux_z4_exp`). -/
private noncomputable def as_aux_z4 : ℍ :=
  UpperHalfPlane.mk ⟨√2 / 2, √2 / 2⟩ (by simp)

private lemma as_aux_z4_coe : (as_aux_z4 : ℂ) = ⟨√2 / 2, √2 / 2⟩ := rfl

private lemma as_aux_z4_re : as_aux_z4.re = √2 / 2 := rfl

private lemma as_aux_z4_im : as_aux_z4.im = √2 / 2 := rfl

private lemma as_aux_z4_exp :
    (as_aux_z4 : ℂ) = Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * Complex.I) := by
  rw [Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin, Real.cos_pi_div_four,
    Real.sin_pi_div_four, as_aux_z4_coe]
  apply Complex.ext <;> simp

private lemma as_aux_S_fix_I : heckeS • UpperHalfPlane.I = UpperHalfPlane.I := by
  obtain ⟨s00, s01, s10, s11⟩ := as_aux_S_apply
  apply as_aux_smul_eq <;> simp [s00, s01, s10, s11]

private lemma as_aux_R4sq_fix : as_aux_R4 ^ 2 • as_aux_z4 = as_aux_z4 := by
  have hs := as_aux_s2
  obtain ⟨r00, r01, r10, r11⟩ := as_aux_R4sq_apply
  apply as_aux_smul_eq <;> simp only [r00, r01, r10, r11, as_aux_z4_re, as_aux_z4_im]
  · ring
  · linear_combination (-√2 / 2) * hs

private lemma as_aux_R4sq_trace : (as_aux_R4 ^ 2) 0 0 + (as_aux_R4 ^ 2) 1 1 = 0 := by
  obtain ⟨r00, -, -, r11⟩ := as_aux_R4sq_apply
  rw [r00, r11]; ring

/-- The setwise stabiliser of the axis of `A` in `G(4)`: `{±Aᵏ, ±SAᵏ}`. -/
private lemma as_aux_stab4 :
    StabAxis (heckeGroup (2 * Real.cos (Real.pi / 4)))
        (axis (as_aux_A4 : Matrix (Fin 2) (Fin 2) ℝ)) =
      {g | ∃ k : ℤ, g = as_aux_A4 ^ k ∨ g = -(as_aux_A4 ^ k) ∨ g = heckeS * as_aux_A4 ^ k ∨
        g = -(heckeS * as_aux_A4 ^ k)} := by
  have hε : (1 : ℝ) < 1 + √2 := by
    have : (0 : ℝ) < √2 := by positivity
    linarith
  exact as_aux_stab_set _ as_aux_neg_one_G4 one_pos hε _ (as_aux_axis one_pos as_aux_fixA4)
    as_aux_A4_mem as_aux_S_mem as_aux_A4_fix as_aux_A4_mu as_aux_S_swap.1 as_aux_S_swap.2
    as_aux_gap4

/-- RA-080 — Prop 7.9 (iv): the stabiliser of the axis of `A = TST` in `G(4)` is infinite
dihedral modulo `±1`, generated by the half-turns `S` at `i` (`u/d = 0`) and `(TS)²` at
`z₀ = e^{iπ/4}` (`u/d = 1`), with `⟨A⟩` its index-2 translation subgroup.
Leg `L:RA-080`; §7.4, Proposition 7.9 (iv), `B1-PUB.md` l. 2472–2474; pdf `e08954fc` p. 60. -/
theorem ra_080_stabilizer :
    let lam : ℝ := 2 * Real.cos (Real.pi / 4)
    let A : SL(2, ℝ) := heckeT lam * heckeS * heckeT lam
    let R : SL(2, ℝ) := heckeT lam * heckeS
    let ax : Set ℍ := axis (A : Matrix (Fin 2) (Fin 2) ℝ)
    ∃ z₀ : ℍ, (z₀ : ℂ) = Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * Complex.I) ∧
      heckeS • UpperHalfPlane.I = UpperHalfPlane.I ∧ IsHalfTurn heckeS ∧
      R ^ 2 • z₀ = z₀ ∧ IsHalfTurn (R ^ 2) ∧
      StabAxis (heckeGroup lam) ax = (Subgroup.closure {heckeS, R ^ 2} : Set SL(2, ℝ)) ∧
      StabAxis (heckeGroup lam) ax =
        {g | ∃ k : ℤ, g = A ^ k ∨ g = -(A ^ k) ∨ g = heckeS * A ^ k ∨ g = -(heckeS * A ^ k)} ∧
      heckeS * A * heckeS⁻¹ = A⁻¹ ∧ (∀ k : ℤ, k ≠ 0 → A ^ k ≠ 1 ∧ A ^ k ≠ -1) := by
  intro lam A R ax
  have hA : A = as_aux_A4 := rfl
  have hR : R = as_aux_R4 := rfl
  have hax : ax = axis (as_aux_A4 : Matrix (Fin 2) (Fin 2) ℝ) := rfl
  have hlam : heckeGroup lam = heckeGroup (2 * Real.cos (Real.pi / 4)) := rfl
  rw [hA, hR, hax, hlam]
  have hstab := as_aux_stab4
  have hx : (0 : ℝ) - 1 ≠ 0 + 1 := by norm_num
  have hSA : heckeS * as_aux_A4 * heckeS⁻¹ = as_aux_A4⁻¹ :=
    as_aux_conj_swap hx as_aux_A4_fix as_aux_S_swap.1 as_aux_S_swap.2
  have hε0 : (0 : ℝ) < 1 + √2 := by positivity
  have hε1 : (1 + √2 : ℝ) ≠ 1 := by
    have : (0 : ℝ) < √2 := by positivity
    intro h; linarith
  refine ⟨as_aux_z4, as_aux_z4_exp, as_aux_S_fix_I, as_aux_S_sq, as_aux_R4sq_fix,
    as_aux_sq_of_trace_zero as_aux_R4sq_trace, ?_, hstab, hSA, ?_⟩
  · -- the closure of `{S, R²}` is the stabiliser
    rw [hstab]
    apply Set.Subset.antisymm
    · rintro g ⟨k, hk⟩
      have hS : heckeS ∈ Subgroup.closure {heckeS, as_aux_R4 ^ 2} :=
        Subgroup.subset_closure (Set.mem_insert _ _)
      have hR2 : as_aux_R4 ^ 2 ∈ Subgroup.closure {heckeS, as_aux_R4 ^ 2} :=
        Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_singleton _))
      have hAc : as_aux_A4 ∈ Subgroup.closure {heckeS, as_aux_R4 ^ 2} := by
        have : as_aux_A4 = as_aux_R4 ^ 2 * heckeS⁻¹ := by
          rw [as_aux_R4sq_eq, mul_inv_cancel_right]
        rw [this]
        exact Subgroup.mul_mem _ hR2 (Subgroup.inv_mem _ hS)
      have hneg : (-1 : SL(2, ℝ)) ∈ Subgroup.closure {heckeS, as_aux_R4 ^ 2} := by
        rw [← as_aux_S_sq]
        exact Subgroup.mul_mem _ hS hS
      have hAk := Subgroup.zpow_mem _ hAc k
      change g ∈ Subgroup.closure {heckeS, as_aux_R4 ^ 2}
      rcases hk with rfl | rfl | rfl | rfl
      · exact hAk
      · rw [← neg_one_mul]; exact Subgroup.mul_mem _ hneg hAk
      · exact Subgroup.mul_mem _ hS hAk
      · rw [← neg_one_mul]; exact Subgroup.mul_mem _ hneg (Subgroup.mul_mem _ hS hAk)
    · -- the stabiliser is a subgroup containing `S` and `R² = A S`
      have hsub : (Subgroup.closure {heckeS, as_aux_R4 ^ 2} : Set SL(2, ℝ)) ⊆
          (heckeGroup (2 * Real.cos (Real.pi / 4)) ⊓
            MulAction.stabilizer SL(2, ℝ) (axis (as_aux_A4 : Matrix (Fin 2) (Fin 2) ℝ)) :
              Subgroup SL(2, ℝ)) := by
        apply Subgroup.closure_le _ |>.2
        intro g hg
        have hmem : ∀ g, g ∈ StabAxis (heckeGroup (2 * Real.cos (Real.pi / 4)))
            (axis (as_aux_A4 : Matrix (Fin 2) (Fin 2) ℝ)) →
            g ∈ (heckeGroup (2 * Real.cos (Real.pi / 4)) ⊓
              MulAction.stabilizer SL(2, ℝ) (axis (as_aux_A4 : Matrix (Fin 2) (Fin 2) ℝ)) :
                Subgroup SL(2, ℝ)) := fun g hg => by
          rw [as_aux_StabAxis_iff] at hg
          exact Subgroup.mem_inf.2 hg
        rcases hg with rfl | rfl
        · apply hmem
          rw [hstab]
          exact ⟨0, Or.inr (Or.inr (Or.inl (by simp)))⟩
        · apply hmem
          rw [hstab, as_aux_R4sq_eq]
          refine ⟨-1, Or.inr (Or.inr (Or.inl ?_))⟩
          have h4 : heckeS⁻¹ * as_aux_A4 * heckeS = as_aux_A4⁻¹ := by
            have h5 : as_aux_A4 = heckeS⁻¹ * as_aux_A4⁻¹ * heckeS := by rw [← hSA]; group
            calc heckeS⁻¹ * as_aux_A4 * heckeS = (heckeS⁻¹ * as_aux_A4⁻¹ * heckeS)⁻¹ := by
                  group
              _ = as_aux_A4⁻¹ := by rw [← h5]
          calc as_aux_A4 * heckeS = heckeS * (heckeS⁻¹ * as_aux_A4 * heckeS) := by group
            _ = heckeS * as_aux_A4 ^ (-1 : ℤ) := by rw [h4, _root_.zpow_neg_one]
      intro g hg
      have := hsub hg
      rw [← hstab]
      rw [as_aux_StabAxis_iff]
      exact Subgroup.mem_inf.1 this
  · intro k hk
    constructor
    · intro h
      have := as_aux_mu_zpow as_aux_A4_fix k
      rw [h, as_aux_mu_one, as_aux_A4_mu] at this
      exact hk ((zpow_eq_one_iff_right₀ hε0.le hε1).1 this.symm)
    · intro h
      have := as_aux_mu_zpow as_aux_A4_fix k
      rw [h, as_aux_mu_neg, as_aux_mu_one, as_aux_A4_mu] at this
      have := zpow_pos hε0 k
      linarith

/-! ### D16 — the coordinate `u` under an endpoint-fixing element -/

/-- An endpoint-fixing element divides the coordinate `u` by `μ²`. -/
private lemma as_aux_fix_u {e r : ℝ} (hr : 0 < r) {N : SL(2, ℝ)}
    (hN : N ∈ as_aux_FixG (e - r) (e + r)) (z : ℍ) (hz : (z.re - e) ^ 2 + z.im ^ 2 = r ^ 2) :
    uCoord e r (N • z) = uCoord e r z / as_aux_mu (e + r) N ^ 2 := by
  have hx : e - r ≠ e + r := by linarith
  obtain ⟨ha, hb⟩ := as_aux_fix_entries hx hN
  have hm := as_aux_fix_mu_mul hx hN
  have hdet := as_aux_det N
  obtain ⟨E1, E2⟩ := as_aux_smul_eqs (g := N) (z := z) (w := N • z) rfl
  generalize N • z = w at E1 E2 ⊢
  have hy := z.im_pos
  have hwy := w.im_pos
  have hY : w.im * ((N 1 0 * z.re + N 1 1) ^ 2 + (N 1 0 * z.im) ^ 2) = z.im := by
    linear_combination (N 1 0 * z.im) * E1 - (N 1 0 * z.re + N 1 1) * E2 + z.im * hdet
  have hX : w.re * ((N 1 0 * z.re + N 1 1) ^ 2 + (N 1 0 * z.im) ^ 2) =
      (N 0 0 * z.re + N 0 1) * (N 1 0 * z.re + N 1 1) + N 0 0 * z.im * (N 1 0 * z.im) := by
    linear_combination (-(N 1 0 * z.re + N 1 1)) * E1 - (N 1 0 * z.im) * E2
  rw [ha, hb] at hX
  have hD : (N 1 0 * z.re + N 1 1) ^ 2 + (N 1 0 * z.im) ^ 2 ≠ 0 := by
    intro h0; rw [h0, mul_zero] at hY; linarith
  have hμ : as_aux_mu (e + r) N ≠ 0 := by
    intro h0; rw [h0, mul_zero] at hm; norm_num at hm
  unfold uCoord
  rw [div_div, div_eq_div_iff hwy.ne' (mul_ne_zero hy.ne' (pow_ne_zero 2 hμ))]
  apply mul_right_cancel₀ hD
  unfold as_aux_mu at hm ⊢
  linear_combination (-(z.im * (N 1 0 * (e + r) + N 1 1) ^ 2)) * hX
    + (-((e + r) - z.re)) * hY
    + (z.im * ((e + r) - z.re) * ((N 1 0 * (e + r) + N 1 1) * (N 1 0 * (e - r) + N 1 1) + 1)) * hm
    + (-(z.im * N 1 0 * (N 1 0 * (e - r) + N 1 1) * (N 1 0 * (e + r) + N 1 1) ^ 2)) * hz

/-- An endpoint-fixing element carries the point `u = t` to the point `u = t/μ²`. -/
private lemma as_aux_fix_pt {e r : ℝ} (hr : 0 < r) {N : SL(2, ℝ)}
    (hN : N ∈ as_aux_FixG (e - r) (e + r)) (t : ℝ) (ht : 0 < t)
    (ht' : 0 < t / as_aux_mu (e + r) N ^ 2) :
    N • as_aux_pt e r t hr ht = as_aux_pt e r (t / as_aux_mu (e + r) N ^ 2) hr ht' := by
  have hc := as_aux_pt_circle e r t hr ht
  have hc' := as_aux_circle_preserve hr (Or.inl hN) _ hc
  apply as_aux_pt_unique hr ht' _ hc'
  rw [as_aux_fix_u hr hN _ hc, as_aux_pt_u]

/-! ### D17 — the unit semicircle: points, distance from `i` -/

/-- The point of the unit semicircle with `u = t` (`i` off the positive reals). -/
private noncomputable def as_aux_Q (t : ℝ) : ℍ :=
  if ht : 0 < t then as_aux_pt 0 1 t one_pos ht else UpperHalfPlane.I

private lemma as_aux_Q_eq (t : ℝ) (ht : 0 < t) : as_aux_Q t = as_aux_pt 0 1 t one_pos ht := by
  simp only [as_aux_Q, dif_pos ht]

private lemma as_aux_Q_circ (t : ℝ) (ht : 0 < t) :
    ((as_aux_Q t).re - 0) ^ 2 + (as_aux_Q t).im ^ 2 = 1 ^ 2 := by
  rw [as_aux_Q_eq t ht]; exact as_aux_pt_circle 0 1 t one_pos ht

private lemma as_aux_Q_u (t : ℝ) (ht : 0 < t) : uCoord 0 1 (as_aux_Q t) = t := by
  rw [as_aux_Q_eq t ht]; exact as_aux_pt_u 0 1 t one_pos ht

private lemma as_aux_eq_Q (z : ℍ) (hz : (z.re - 0) ^ 2 + z.im ^ 2 = 1 ^ 2) :
    z = as_aux_Q (uCoord 0 1 z) ∧ 0 < uCoord 0 1 z := by
  have hu := as_aux_u_pos z hz one_pos
  exact ⟨by rw [as_aux_Q_eq _ hu]; exact as_aux_eq_pt one_pos z hz, hu⟩

private lemma as_aux_Q_one : as_aux_Q 1 = UpperHalfPlane.I := by
  rw [as_aux_Q_eq 1 one_pos]
  apply UpperHalfPlane.ext
  apply Complex.ext
  · simp [as_aux_pt_re]
  · simp [as_aux_pt_im]
    norm_num

/-- `dist(i, Q t) = |log t|`. -/
private lemma as_aux_dist_Q (t : ℝ) (ht : 0 < t) :
    dist UpperHalfPlane.I (as_aux_Q t) = |Real.log t| := by
  have h1 : Real.cosh (dist UpperHalfPlane.I (as_aux_Q t)) = Real.cosh (Real.log t) := by
    rw [UpperHalfPlane.cosh_dist', Real.cosh_log ht, as_aux_Q_eq t ht, as_aux_pt_re,
      as_aux_pt_im]
    simp only [UpperHalfPlane.I_re, UpperHalfPlane.I_im]
    have hd : (1 + t ^ 2) ≠ 0 := by positivity
    have ht0 : t ≠ 0 := ht.ne'
    field_simp
    ring
  have h2 := Real.cosh_le_cosh.1 h1.le
  have h3 := Real.cosh_le_cosh.1 h1.ge
  rw [abs_of_nonneg dist_nonneg] at h2 h3
  linarith

private lemma as_aux_zpow2 (x : ℝ) (j : ℤ) : x ^ (2 * j) = (x ^ j) ^ 2 := by
  rw [mul_comm, _root_.zpow_mul]
  norm_cast

/-! ### D18 — `G(4)` on its axis: the actions of `A`, `S`, `R`; the points `i`, `z₀` -/

private lemma as_aux_eps4 : (1 : ℝ) < 1 + √2 := by
  have : (0 : ℝ) < √2 := by positivity
  linarith

private lemma as_aux_A4k_pt (k : ℤ) (t : ℝ) (ht : 0 < t) :
    as_aux_A4 ^ k • as_aux_Q t = as_aux_Q (t / ((1 + √2) ^ k) ^ 2) := by
  have hε0 : (0 : ℝ) < 1 + √2 := by linarith [as_aux_eps4]
  have hF : as_aux_A4 ^ k ∈ as_aux_FixG (0 - 1) (0 + 1) := Subgroup.zpow_mem _ as_aux_A4_fix k
  have hmu : as_aux_mu (0 + 1) (as_aux_A4 ^ k) = (1 + √2) ^ k := by
    rw [as_aux_mu_zpow as_aux_A4_fix, as_aux_A4_mu]
  have ht' : 0 < t / as_aux_mu (0 + 1) (as_aux_A4 ^ k) ^ 2 := by
    rw [hmu]; positivity
  rw [as_aux_Q_eq t ht, as_aux_fix_pt one_pos hF t ht ht', as_aux_Q_eq _ (by positivity)]
  exact as_aux_pt_congr (by rw [hmu])

private lemma as_aux_S_Q1 : heckeS • as_aux_pt 0 1 1 one_pos one_pos =
    as_aux_pt 0 1 1 one_pos one_pos := by
  rw [← as_aux_Q_eq 1 one_pos, as_aux_Q_one]
  exact as_aux_S_fix_I

private lemma as_aux_S_pt (t : ℝ) (ht : 0 < t) : heckeS • as_aux_Q t = as_aux_Q t⁻¹ := by
  rw [as_aux_Q_eq t ht, as_aux_Q_eq _ (inv_pos.2 ht)]
  exact as_aux_top_pt one_pos as_aux_S_Q1 as_aux_S_trace t ht

/-- `z₀ = e^{iπ/4}` is the point `u = ε⁻¹` of the unit semicircle. -/
private lemma as_aux_z4_Q : as_aux_z4 = as_aux_Q (1 + √2)⁻¹ := by
  have hs := as_aux_s2
  have hc : (as_aux_z4.re - 0) ^ 2 + as_aux_z4.im ^ 2 = 1 ^ 2 := by
    rw [as_aux_z4_re, as_aux_z4_im]; linear_combination (1 / 2 : ℝ) * hs
  have hu : uCoord 0 1 as_aux_z4 = (1 + √2)⁻¹ := by
    unfold uCoord
    rw [as_aux_z4_re, as_aux_z4_im, as_aux_inv_eps2, div_eq_iff (by positivity)]
    linear_combination (-1 / 2 : ℝ) * hs
  have := (as_aux_eq_Q _ hc).1
  rwa [hu] at this

/-- `d = dist(i, z₀) = log ε`. -/
private lemma as_aux_d4 : dist UpperHalfPlane.I as_aux_z4 = Real.log (1 + √2) := by
  rw [as_aux_z4_Q, as_aux_dist_Q _ (inv_pos.2 (by linarith [as_aux_eps4])), Real.log_inv,
    abs_neg, abs_of_pos (Real.log_pos as_aux_eps4)]

private lemma as_aux_R4_apply :
    as_aux_R4 0 0 = √2 ∧ as_aux_R4 0 1 = -1 ∧ as_aux_R4 1 0 = 1 ∧ as_aux_R4 1 1 = 0 := by
  obtain ⟨s00, s01, s10, s11⟩ := as_aux_S_apply
  obtain ⟨t00, t01', t10, t11⟩ := as_aux_T_apply (2 * Real.cos (Real.pi / 4))
  have t01 := t01'.trans as_aux_lam4
  unfold as_aux_R4
  simp only [as_aux_mul_apply, s00, s01, s10, s11, t00, t01, t10, t11]
  refine ⟨by ring, by ring, by ring, by ring⟩

private lemma as_aux_R4_fix : as_aux_R4 • as_aux_z4 = as_aux_z4 := by
  have hs := as_aux_s2
  obtain ⟨r00, r01, r10, r11⟩ := as_aux_R4_apply
  apply as_aux_smul_eq <;> simp only [r00, r01, r10, r11, as_aux_z4_re, as_aux_z4_im]
  · linear_combination (1 / 2 : ℝ) * hs
  · ring

private lemma as_aux_R4_mem : as_aux_R4 ∈ heckeGroup (2 * Real.cos (Real.pi / 4)) :=
  Subgroup.mul_mem _ as_aux_T4_mem as_aux_S_mem

/-- The trace is a conjugation invariant. -/
private lemma as_aux_trace_conj (h g : SL(2, ℝ)) :
    (h * g * h⁻¹) 0 0 + (h * g * h⁻¹) 1 1 = g 0 0 + g 1 1 := by
  rw [← as_aux_trace, ← as_aux_trace, Matrix.SpecialLinearGroup.coe_mul,
    Matrix.trace_mul_comm, ← Matrix.SpecialLinearGroup.coe_mul, inv_mul_cancel_left]

/-! ### D19 — point stabilisers in `G(4)` and cone orders -/

private lemma as_aux_kind4 {g : SL(2, ℝ)} (hg : g ∈ heckeGroup (2 * Real.cos (Real.pi / 4)))
    {z : ℍ} (hz : g • z = z) :
    (g = 1 ∨ g = -1) ∨ g 0 0 + g 1 1 = 0 ∨ (g 0 0 + g 1 1) ^ 2 = 2 := by
  rcases as_aux_fixpt_cases hz with h | h | h
  · rw [as_aux_trace] at h
    rcases as_aux_ell4 g hg h with h0 | h0 | h0
    · exact Or.inr (Or.inl h0)
    · right; right; rw [h0]; exact as_aux_s2
    · right; right; rw [h0, neg_sq]; exact as_aux_s2
  · exact Or.inl (Or.inl h)
  · exact Or.inl (Or.inr h)

private lemma as_aux_ne_one_of_tr {g : SL(2, ℝ)} (h : g 0 0 + g 1 1 ≠ 2) : g ≠ 1 := by
  rintro rfl; simp at h; norm_num at h

private lemma as_aux_ne_neg_one_of_tr {g : SL(2, ℝ)} (h : g 0 0 + g 1 1 ≠ -2) : g ≠ -1 := by
  rintro rfl
  simp only [as_aux_neg_apply, Matrix.SpecialLinearGroup.coe_one, Matrix.one_apply_eq] at h
  norm_num at h

/-- Trace `0`: `g² = -1`, `g ≠ ±1`. -/
private lemma as_aux_K2 {g : SL(2, ℝ)} (h : g 0 0 + g 1 1 = 0) :
    g ^ 2 = -1 ∧ g ≠ 1 ∧ g ≠ -1 :=
  ⟨by rw [sq]; exact as_aux_sq_of_trace_zero h,
    as_aux_ne_one_of_tr (by rw [h]; norm_num), as_aux_ne_neg_one_of_tr (by rw [h]; norm_num)⟩

/-- Trace `±√2`: `g⁴ = -1`, and `g, g², g³ ≠ ±1`. -/
private lemma as_aux_K4 {g : SL(2, ℝ)} (h : (g 0 0 + g 1 1) ^ 2 = 2) :
    g ^ 4 = -1 ∧ (g ≠ 1 ∧ g ≠ -1) ∧ (g ^ 2 ≠ 1 ∧ g ^ 2 ≠ -1) ∧ (g ^ 3 ≠ 1 ∧ g ^ 3 ≠ -1) := by
  have h2 : (g * g) 0 0 + (g * g) 1 1 = 0 := by rw [as_aux_trace_mul_self, h]; ring
  have hg1 : g ≠ 1 := as_aux_ne_one_of_tr (by intro h'; rw [h'] at h; norm_num at h)
  have hg2 : g ≠ -1 := as_aux_ne_neg_one_of_tr (by intro h'; rw [h'] at h; norm_num at h)
  have h4 : g ^ 4 = -1 := by
    rw [show (4 : ℕ) = 2 * 2 by norm_num, pow_mul, sq, sq]
    exact as_aux_sq_of_trace_zero h2
  refine ⟨h4, ⟨hg1, hg2⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · rw [sq]; exact as_aux_ne_one_of_tr (by rw [h2]; norm_num)
  · rw [sq]; exact as_aux_ne_neg_one_of_tr (by rw [h2]; norm_num)
  · intro h3
    have : g ^ 4 = g := by rw [pow_succ, h3, one_mul]
    rw [h4] at this
    exact hg2 this.symm
  · intro h3
    have : g ^ 4 = -g := by rw [pow_succ, h3, neg_one_mul]
    rw [h4] at this
    exact hg1 (neg_inj.1 this).symm

private lemma as_aux_neg_one_pow_four : (-1 : SL(2, ℝ)) ^ 4 = 1 := by
  rw [show (4 : ℕ) = 2 * 2 by norm_num, pow_mul, neg_one_sq, one_pow]

/-- Cone order `4` at `z` iff some element of `G(4)` of trace `±√2` fixes `z`. -/
private lemma as_aux_cone4_iff (z : ℍ) :
    IsConeOrder (heckeGroup (2 * Real.cos (Real.pi / 4))) 4 z ↔
      ∃ g ∈ heckeGroup (2 * Real.cos (Real.pi / 4)), g • z = z ∧ (g 0 0 + g 1 1) ^ 2 = 2 := by
  constructor
  · rintro ⟨⟨g, hgG, hgz, -, hlt⟩, -⟩
    have h1 := hlt 1 one_pos (by norm_num)
    rw [pow_one] at h1
    rcases as_aux_kind4 hgG hgz with h | h | h
    · rcases h with h | h
      · exact absurd h h1.1
      · exact absurd h h1.2
    · exact absurd (as_aux_K2 h).1 (hlt 2 two_pos (by norm_num)).2
    · exact ⟨g, hgG, hgz, h⟩
  · rintro ⟨g, hgG, hgz, h⟩
    obtain ⟨h4, h1, h2, h3⟩ := as_aux_K4 h
    refine ⟨⟨g, hgG, hgz, Or.inr h4, fun j hj1 hj2 => ?_⟩, fun k hkG hkz => ?_⟩
    · interval_cases j
      · rw [pow_one]; exact h1
      · exact h2
      · exact h3
    · rcases as_aux_kind4 hkG hkz with hk | hk | hk
      · left
        rcases hk with rfl | rfl
        · exact one_pow 4
        · exact as_aux_neg_one_pow_four
      · left
        rw [show (4 : ℕ) = 2 * 2 by norm_num, pow_mul, (as_aux_K2 hk).1, neg_one_sq]
      · exact Or.inr (as_aux_K4 hk).1

/-- Cone order `2` at `z` iff a trace-`0` element of `G(4)` fixes `z` and no trace-`±√2` one
does. -/
private lemma as_aux_cone2_iff (z : ℍ) :
    IsConeOrder (heckeGroup (2 * Real.cos (Real.pi / 4))) 2 z ↔
      (∃ g ∈ heckeGroup (2 * Real.cos (Real.pi / 4)), g • z = z ∧ g 0 0 + g 1 1 = 0) ∧
        ¬ ∃ g ∈ heckeGroup (2 * Real.cos (Real.pi / 4)), g • z = z ∧
          (g 0 0 + g 1 1) ^ 2 = 2 := by
  constructor
  · rintro ⟨⟨g, hgG, hgz, hpow, hlt⟩, hall⟩
    have h1 := hlt 1 one_pos (by norm_num)
    rw [pow_one] at h1
    refine ⟨?_, ?_⟩
    · rcases as_aux_kind4 hgG hgz with h | h | h
      · rcases h with h | h
        · exact absurd h h1.1
        · exact absurd h h1.2
      · exact ⟨g, hgG, hgz, h⟩
      · obtain ⟨-, -, h2, -⟩ := as_aux_K4 h
        rcases hpow with hp | hp
        · exact absurd hp h2.1
        · exact absurd hp h2.2
    · rintro ⟨k, hkG, hkz, hk⟩
      obtain ⟨-, -, h2, -⟩ := as_aux_K4 hk
      rcases hall k hkG hkz with hp | hp
      · exact h2.1 hp
      · exact h2.2 hp
  · rintro ⟨⟨g, hgG, hgz, h⟩, hno⟩
    obtain ⟨h2, h1, hm1⟩ := as_aux_K2 h
    refine ⟨⟨g, hgG, hgz, Or.inr h2, fun j hj1 hj2 => ?_⟩, fun k hkG hkz => ?_⟩
    · interval_cases j
      rw [pow_one]; exact ⟨h1, hm1⟩
    · rcases as_aux_kind4 hkG hkz with hk | hk | hk
      · left
        rcases hk with rfl | rfl
        · exact one_pow 2
        · exact neg_one_sq
      · exact Or.inr (as_aux_K2 hk).1
      · exact absurd ⟨k, hkG, hkz, hk⟩ hno

/-- The only cone orders are `2` and `4`. -/
private lemma as_aux_cone_m (z : ℍ) (m : ℕ) (hm : 2 ≤ m)
    (h : IsConeOrder (heckeGroup (2 * Real.cos (Real.pi / 4))) m z) : m = 2 ∨ m = 4 := by
  obtain ⟨⟨g, hgG, hgz, hpow, hlt⟩, -⟩ := h
  have h1 := hlt 1 one_pos (by omega)
  rw [pow_one] at h1
  rcases as_aux_kind4 hgG hgz with hk | hk | hk
  · rcases hk with hk | hk
    · exact absurd hk h1.1
    · exact absurd hk h1.2
  · left
    by_contra hne
    exact (hlt 2 two_pos (by omega)).2 (as_aux_K2 hk).1
  · obtain ⟨h4, -, h2, h3⟩ := as_aux_K4 hk
    rcases (show m = 2 ∨ m = 3 ∨ m = 4 ∨ 5 ≤ m by omega) with rfl | rfl | rfl | h5
    · rcases hpow with hp | hp
      · exact absurd hp h2.1
      · exact absurd hp h2.2
    · rcases hpow with hp | hp
      · exact absurd hp h3.1
      · exact absurd hp h3.2
    · exact Or.inr rfl
    · exact absurd h4 (hlt 4 (by norm_num) (by omega)).2

/-! ### D20 — where the cone points sit on the axis -/

/-- No element of `G(4)` of trace `±√2` fixes `i` (it would need `2a = ±1`). -/
private lemma as_aux_no_K4_I {g : SL(2, ℝ)} (hg : g ∈ heckeGroup (2 * Real.cos (Real.pi / 4)))
    (hgI : g • UpperHalfPlane.I = UpperHalfPlane.I) (h : (g 0 0 + g 1 1) ^ 2 = 2) : False := by
  have hs := as_aux_s2
  have hs0 : (0 : ℝ) < √2 := by positivity
  obtain ⟨ha, -⟩ := as_aux_fixpt_entries hgI
  simp only [UpperHalfPlane.I_re, mul_zero, zero_add] at ha
  rcases as_aux_G4_le_model hg with ⟨a, b, c, d, h1, -, -, h4⟩ | ⟨a, b, c, d, h1, -, -, h4⟩
  · rw [h1, h4] at h
    have hz : (a + d) ^ 2 = 2 := by exact_mod_cast h
    have hlo : -2 < a + d := by nlinarith
    have hhi : a + d < 2 := by nlinarith
    have : a + d = -1 ∨ a + d = 0 ∨ a + d = 1 := by omega
    rcases this with h0 | h0 | h0 <;> rw [h0] at hz <;> norm_num at hz
  · rw [h1, h4] at ha h
    have had : (a : ℝ) = d := mul_right_cancel₀ hs0.ne' ha
    rw [← had] at h
    have h8 : ((4 * a ^ 2 : ℤ) : ℝ) = 1 := by
      push_cast
      linear_combination (1 / 2 : ℝ) * h + (-2 * (a : ℝ) ^ 2) * hs
    have h8' : 4 * a ^ 2 = 1 := by exact_mod_cast h8
    have hlo : -1 < a := by nlinarith
    have hhi : a < 1 := by nlinarith
    have : a = 0 := by omega
    subst this
    norm_num at h8'

/-- The half-turn `S Aᵏ` fixes the point `u = εᵏ`. -/
private lemma as_aux_SAk_fix (k : ℤ) :
    (heckeS * as_aux_A4 ^ k) • as_aux_Q ((1 + √2) ^ k) = as_aux_Q ((1 + √2) ^ k) := by
  have hε0 : (0 : ℝ) < 1 + √2 := by linarith [as_aux_eps4]
  have hk : 0 < (1 + √2 : ℝ) ^ k := zpow_pos hε0 k
  have hk0 : (1 + √2 : ℝ) ^ k ≠ 0 := hk.ne'
  rw [mul_smul, as_aux_A4k_pt k _ hk, as_aux_S_pt _ (by positivity)]
  congr 1
  field_simp

/-- `S Aᵏ` is a half-turn. -/
private lemma as_aux_SAk_half (k : ℤ) : IsHalfTurn (heckeS * as_aux_A4 ^ k) := by
  have hx : (0 : ℝ) - 1 ≠ 0 + 1 := by norm_num
  have hSA : heckeS * as_aux_A4 * heckeS⁻¹ = as_aux_A4⁻¹ :=
    as_aux_conj_swap hx as_aux_A4_fix as_aux_S_swap.1 as_aux_S_swap.2
  unfold IsHalfTurn
  have hc : heckeS * as_aux_A4 ^ k * heckeS⁻¹ = as_aux_A4 ^ (-k) := by
    rw [← conj_zpow, hSA, _root_.inv_zpow']
  calc heckeS * as_aux_A4 ^ k * (heckeS * as_aux_A4 ^ k)
      = (heckeS * as_aux_A4 ^ k * heckeS⁻¹) * (heckeS * heckeS) * as_aux_A4 ^ k := by group
    _ = as_aux_A4 ^ (-k) * (-1) * as_aux_A4 ^ k := by rw [hc, as_aux_S_sq]
    _ = -1 := by rw [mul_neg_one, neg_mul, ← _root_.zpow_add, neg_add_cancel, zpow_zero]

private lemma as_aux_SAk_mem (k : ℤ) :
    heckeS * as_aux_A4 ^ k ∈ heckeGroup (2 * Real.cos (Real.pi / 4)) :=
  Subgroup.mul_mem _ as_aux_S_mem (Subgroup.zpow_mem _ as_aux_A4_mem k)

/-- An element `≠ ±1` of `G(4)` fixing a point of the axis puts it at `u = εᵏ`. -/
private lemma as_aux_pos4 (z : ℍ) (hz : (z.re - 0) ^ 2 + z.im ^ 2 = 1 ^ 2) {g : SL(2, ℝ)}
    (hg : g ∈ heckeGroup (2 * Real.cos (Real.pi / 4))) (hgz : g • z = z) (h1 : g ≠ 1)
    (hm1 : g ≠ -1) : ∃ k : ℤ, uCoord 0 1 z = (1 + √2) ^ k := by
  have hε0 : (0 : ℝ) < 1 + √2 := by linarith [as_aux_eps4]
  obtain ⟨h, hhG, hht, hhz⟩ : ∃ h ∈ heckeGroup (2 * Real.cos (Real.pi / 4)),
      h 0 0 + h 1 1 = 0 ∧ h • z = z := by
    rcases as_aux_kind4 hg hgz with hk | hk | hk
    · rcases hk with hk | hk
      · exact absurd hk h1
      · exact absurd hk hm1
    · exact ⟨g, hg, hk, hgz⟩
    · refine ⟨g * g, Subgroup.mul_mem _ hg hg, ?_, by rw [mul_smul, hgz, hgz]⟩
      rw [as_aux_trace_mul_self, hk]; ring
  obtain ⟨hs1, hs2⟩ := as_aux_halfturn_swap hhz hht hz
  have hF : heckeS⁻¹ * h ∈ as_aux_FixG (0 - 1) (0 + 1) :=
    ⟨as_aux_sends_mul hs1 (as_aux_sends_inv as_aux_S_swap.1),
      as_aux_sends_mul hs2 (as_aux_sends_inv as_aux_S_swap.2)⟩
  have hx : (0 : ℝ) - 1 ≠ 0 + 1 := by norm_num
  obtain ⟨k, hk | hk⟩ := as_aux_euclid hx _ as_aux_neg_one_G4 as_aux_A4_mem as_aux_A4_fix
    as_aux_eps4 as_aux_A4_mu as_aux_gap4
    (Subgroup.mul_mem _ (Subgroup.inv_mem _ as_aux_S_mem) hhG) hF <;>
  · have hfx : (heckeS * as_aux_A4 ^ k) • z = z := by
      first
      | (rw [← hk, mul_inv_cancel_left]; exact hhz)
      | (rw [← as_aux_neg_smul, ← mul_neg, ← hk, mul_inv_cancel_left]; exact hhz)
    obtain ⟨hzQ, hu⟩ := as_aux_eq_Q z hz
    refine ⟨k, ?_⟩
    have hfx' := hfx
    rw [hzQ, mul_smul, as_aux_A4k_pt k _ hu, as_aux_S_pt _ (by positivity)] at hfx'
    have hu2 := congrArg (uCoord 0 1) hfx'
    rw [as_aux_Q_u _ (by positivity), as_aux_Q_u _ hu] at hu2
    have hek : 0 < (1 + √2 : ℝ) ^ k := zpow_pos hε0 k
    rw [inv_div, div_eq_iff hu.ne'] at hu2
    have hsq : uCoord 0 1 z ^ 2 = ((1 + √2) ^ k) ^ 2 := by
      linear_combination -hu2
    exact (sq_eq_sq₀ hu.le hek.le).1 hsq

/-- At `u = ε^(2j)` no trace-`±√2` element of `G(4)` fixes the point (it is `A^(-j) • i`). -/
private lemma as_aux_even_noK4 (j : ℤ) :
    ¬ ∃ g ∈ heckeGroup (2 * Real.cos (Real.pi / 4)),
      g • as_aux_Q ((1 + √2) ^ (2 * j)) = as_aux_Q ((1 + √2) ^ (2 * j)) ∧
        (g 0 0 + g 1 1) ^ 2 = 2 := by
  rintro ⟨g, hg, hgz, hk⟩
  have hε0 : (0 : ℝ) < 1 + √2 := by linarith [as_aux_eps4]
  have hpt : as_aux_A4 ^ (-j) • UpperHalfPlane.I = as_aux_Q ((1 + √2) ^ (2 * j)) := by
    rw [← as_aux_Q_one, as_aux_A4k_pt _ 1 one_pos]
    congr 1
    have hx : (1 + √2 : ℝ) ^ j ≠ 0 := (zpow_pos hε0 j).ne'
    rw [as_aux_zpow2, _root_.zpow_neg]
    field_simp
  apply as_aux_no_K4_I (g := (as_aux_A4 ^ (-j))⁻¹ * g * as_aux_A4 ^ (-j)) ?_ ?_ ?_
  · exact Subgroup.mul_mem _ (Subgroup.mul_mem _ (Subgroup.inv_mem _
      (Subgroup.zpow_mem _ as_aux_A4_mem _)) hg) (Subgroup.zpow_mem _ as_aux_A4_mem _)
  · rw [mul_smul, mul_smul, hpt, hgz, ← hpt, inv_smul_smul]
  · have := as_aux_trace_conj (as_aux_A4 ^ (-j))⁻¹ g
    rw [inv_inv] at this
    rw [this]; exact hk

/-- At `u = ε^(2j - 1)` the conjugate `A^(-j) R A^j` (trace `√2`) fixes the point. -/
private lemma as_aux_odd_K4 (j : ℤ) :
    ∃ g ∈ heckeGroup (2 * Real.cos (Real.pi / 4)),
      g • as_aux_Q ((1 + √2) ^ (2 * j - 1)) = as_aux_Q ((1 + √2) ^ (2 * j - 1)) ∧
        (g 0 0 + g 1 1) ^ 2 = 2 := by
  have hε0 : (0 : ℝ) < 1 + √2 := by linarith [as_aux_eps4]
  have hpt : as_aux_A4 ^ (-j) • as_aux_z4 = as_aux_Q ((1 + √2) ^ (2 * j - 1)) := by
    rw [as_aux_z4_Q, as_aux_A4k_pt _ _ (inv_pos.2 hε0)]
    congr 1
    have hx : (1 + √2 : ℝ) ^ j ≠ 0 := (zpow_pos hε0 j).ne'
    rw [zpow_sub_one₀ hε0.ne', as_aux_zpow2, _root_.zpow_neg]
    field_simp
  refine ⟨as_aux_A4 ^ (-j) * as_aux_R4 * (as_aux_A4 ^ (-j))⁻¹, ?_, ?_, ?_⟩
  · exact Subgroup.mul_mem _ (Subgroup.mul_mem _ (Subgroup.zpow_mem _ as_aux_A4_mem _)
      as_aux_R4_mem) (Subgroup.inv_mem _ (Subgroup.zpow_mem _ as_aux_A4_mem _))
  · rw [← hpt, mul_smul, mul_smul, inv_smul_smul, as_aux_R4_fix]
  · rw [as_aux_trace_conj]
    obtain ⟨r00, -, -, r11⟩ := as_aux_R4_apply
    rw [r00, r11, add_zero]
    exact as_aux_s2

/-- Cone order `4` on the axis: exactly at the odd rungs. -/
private lemma as_aux_cone4_axis (z : ℍ) (hz : (z.re - 0) ^ 2 + z.im ^ 2 = 1 ^ 2) :
    IsConeOrder (heckeGroup (2 * Real.cos (Real.pi / 4))) 4 z ↔
      ∃ k : ℤ, Odd k ∧ uCoord 0 1 z = (1 + √2) ^ k := by
  rw [as_aux_cone4_iff]
  obtain ⟨hzQ, hu⟩ := as_aux_eq_Q z hz
  constructor
  · rintro ⟨g, hg, hgz, hk⟩
    obtain ⟨-, ⟨h1, hm1⟩, -⟩ := as_aux_K4 hk
    obtain ⟨k, hk'⟩ := as_aux_pos4 z hz hg hgz h1 hm1
    refine ⟨k, ?_, hk'⟩
    rcases Int.even_or_odd' k with ⟨j, rfl | rfl⟩
    · exfalso
      apply as_aux_even_noK4 j
      refine ⟨g, hg, ?_, hk⟩
      rw [← hk', ← hzQ]; exact hgz
    · exact ⟨j, rfl⟩
  · rintro ⟨k, ⟨j, rfl⟩, hk⟩
    obtain ⟨g, hg, hgz, h⟩ := as_aux_odd_K4 (j + 1)
    refine ⟨g, hg, ?_, h⟩
    rw [hzQ, hk]
    have : (2 * (j + 1) - 1 : ℤ) = 2 * j + 1 := by ring
    rw [this] at hgz
    exact hgz

/-- Cone order `2` on the axis: exactly at the even rungs. -/
private lemma as_aux_cone2_axis (z : ℍ) (hz : (z.re - 0) ^ 2 + z.im ^ 2 = 1 ^ 2) :
    IsConeOrder (heckeGroup (2 * Real.cos (Real.pi / 4))) 2 z ↔
      ∃ k : ℤ, Even k ∧ uCoord 0 1 z = (1 + √2) ^ k := by
  rw [as_aux_cone2_iff]
  obtain ⟨hzQ, hu⟩ := as_aux_eq_Q z hz
  constructor
  · rintro ⟨⟨g, hg, hgz, h⟩, hno⟩
    obtain ⟨-, h1, hm1⟩ := as_aux_K2 h
    obtain ⟨k, hk'⟩ := as_aux_pos4 z hz hg hgz h1 hm1
    refine ⟨k, ?_, hk'⟩
    rcases Int.even_or_odd' k with ⟨j, rfl | rfl⟩
    · exact ⟨j, by ring⟩
    · exfalso
      apply hno
      obtain ⟨g', hg', hg'z, h'⟩ := as_aux_odd_K4 (j + 1)
      refine ⟨g', hg', ?_, h'⟩
      have : (2 * (j + 1) - 1 : ℤ) = 2 * j + 1 := by ring
      rw [this, ← hk', ← hzQ] at hg'z
      exact hg'z
  · rintro ⟨k, ⟨j, rfl⟩, hk⟩
    have hk2 : j + j = 2 * j := by ring
    rw [hk2] at hk
    refine ⟨⟨heckeS * as_aux_A4 ^ (2 * j), as_aux_SAk_mem _, ?_,
      as_aux_trace_of_halfTurn (as_aux_SAk_half _)⟩, ?_⟩
    · rw [hzQ, hk]; exact as_aux_SAk_fix _
    · rw [hzQ, hk]; exact as_aux_even_noK4 j

/-- The arclength from `i` at the rungs: `|log u| = n log ε` with `n` of a given parity. -/
private lemma as_aux_arc_iff (z : ℍ) (hz : (z.re - 0) ^ 2 + z.im ^ 2 = 1 ^ 2) (P : ℤ → Prop)
    (hP : ∀ k : ℤ, P k ↔ P (-k)) (hPn : ∀ k : ℤ, P k ↔ P (k.natAbs : ℤ)) :
    (∃ k : ℤ, P k ∧ uCoord 0 1 z = (1 + √2) ^ k) ↔
      ∃ n : ℕ, P n ∧ arcFromI z = n * dist UpperHalfPlane.I as_aux_z4 := by
  obtain ⟨hzQ, hu⟩ := as_aux_eq_Q z hz
  have hε := as_aux_eps4
  have hε0 : (0 : ℝ) < 1 + √2 := by linarith
  have hl : 0 < Real.log (1 + √2) := Real.log_pos hε
  have harc : arcFromI z = |Real.log (uCoord 0 1 z)| := by
    unfold arcFromI
    conv_lhs => rw [hzQ]
    exact as_aux_dist_Q _ hu
  rw [as_aux_d4]
  constructor
  · rintro ⟨k, hPk, hk⟩
    refine ⟨k.natAbs, (hPn k).1 hPk, ?_⟩
    rw [harc, hk, Real.log_zpow, abs_mul, abs_of_pos hl, Nat.cast_natAbs, Int.cast_abs]
  · rintro ⟨n, hPn', hn⟩
    rw [harc] at hn
    have hn0 : (0 : ℝ) ≤ n * Real.log (1 + √2) := by positivity
    rcases (abs_eq hn0).1 hn with h | h
    · refine ⟨n, hPn', ?_⟩
      rw [← Real.exp_log hu, h, ← Real.exp_log (zpow_pos hε0 (n : ℤ)), Real.log_zpow]
      norm_cast
    · refine ⟨-(n : ℤ), (hP _).1 hPn', ?_⟩
      rw [← Real.exp_log hu, h, ← Real.exp_log (zpow_pos hε0 (-(n : ℤ))), Real.log_zpow]
      push_cast
      ring_nf

/-- RA-080 — Prop 7.9 (iv), (7.26): the axis of `A = TST` in `G(4)` carries infinitely many
cone points, of order 4 exactly at `|u|/d` odd and of order 2 exactly at `|u|/d` even, and of no
other order; `d = d(i, z₀)`, `z₀ = e^{iπ/4}`.
Leg `L:RA-080`; §7.4, Proposition 7.9 (iv), (7.26), `B1-PUB.md` l. 2468–2471; pdf `e08954fc`
p. 60. -/
theorem ra_080_cone_points :
    let lam : ℝ := 2 * Real.cos (Real.pi / 4)
    let A : SL(2, ℝ) := heckeT lam * heckeS * heckeT lam
    let ax : Set ℍ := axis (A : Matrix (Fin 2) (Fin 2) ℝ)
    ∃ z₀ : ℍ, (z₀ : ℂ) = Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * Complex.I) ∧
      Set.Infinite {z | z ∈ ax ∧ ∃ m : ℕ, 2 ≤ m ∧ IsConeOrder (heckeGroup lam) m z} ∧
      (∀ z ∈ ax, ∀ m : ℕ, 2 ≤ m → IsConeOrder (heckeGroup lam) m z → m = 2 ∨ m = 4) ∧
      (∀ z ∈ ax, IsConeOrder (heckeGroup lam) 4 z ↔
        ∃ k : ℕ, Odd k ∧ arcFromI z = k * dist UpperHalfPlane.I z₀) ∧
      (∀ z ∈ ax, IsConeOrder (heckeGroup lam) 2 z ↔
        ∃ k : ℕ, Even k ∧ arcFromI z = k * dist UpperHalfPlane.I z₀) := by
  intro lam A ax
  have hax : ∀ z : ℍ, z ∈ ax ↔ (z.re - 0) ^ 2 + z.im ^ 2 = 1 ^ 2 :=
    as_aux_axis one_pos as_aux_fixA4
  have hε0 : (0 : ℝ) < 1 + √2 := by linarith [as_aux_eps4]
  refine ⟨as_aux_z4, as_aux_z4_exp, ?_, ?_, ?_, ?_⟩
  · -- the rungs `u = εᵏ` are infinitely many cone points
    apply Set.infinite_of_injective_forall_mem (f := fun k : ℤ => as_aux_Q ((1 + √2) ^ k))
    · intro k l hkl
      simp only at hkl
      have := congrArg (uCoord 0 1) hkl
      rw [as_aux_Q_u _ (zpow_pos hε0 k), as_aux_Q_u _ (zpow_pos hε0 l)] at this
      exact zpow_right_injective₀ hε0 (ne_of_gt as_aux_eps4) this
    · intro k
      have hc := as_aux_Q_circ _ (zpow_pos hε0 k)
      have hu := as_aux_Q_u _ (zpow_pos hε0 k)
      refine ⟨(hax _).2 hc, ?_⟩
      rcases Int.even_or_odd k with he | ho
      · exact ⟨2, le_rfl, (as_aux_cone2_axis _ hc).2 ⟨k, he, hu⟩⟩
      · exact ⟨4, by norm_num, (as_aux_cone4_axis _ hc).2 ⟨k, ho, hu⟩⟩
  · intro z _ m hm h
    exact as_aux_cone_m z m hm h
  · intro z hz
    rw [as_aux_cone4_axis z ((hax z).1 hz), as_aux_arc_iff z ((hax z).1 hz) Odd
      (fun k => odd_neg.symm) (fun k => Int.natAbs_odd.symm.trans (Int.odd_coe_nat _).symm)]
    simp only [Int.odd_coe_nat]
  · intro z hz
    rw [as_aux_cone2_axis z ((hax z).1 hz), as_aux_arc_iff z ((hax z).1 hz) Even
      (fun k => even_neg.symm) (fun k => Int.natAbs_even.symm.trans (Int.even_coe_nat _).symm)]
    simp only [Int.even_coe_nat]

end RootAtlas.AxisStabilizer
