import Mathlib

/-!
# Unit RootAtlas.AxisStabilizer (`RootAtlas/AxisStabilizer`) — statements

BEYOND THE AGREED SCOPE.

Statements of the legs RA-065 and RA-080 of the paper *The Root Atlas of the Modular
Neighborhood*: Theorem 6.8 (the bead ladder), (6.17)–(6.18), §6.3, `B1-PUB.md` l. 2045–2053
(RA-065), and Proposition 7.9 (iv), (7.26), §7.4, `B1-PUB.md` l. 2468–2474 (RA-080). Served
source `B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`
(prefix `4467dd95`); served PDF sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (prefix `e08954fc`; Theorem
6.8 on p. 50, Proposition 7.9 (iv) on p. 60). The statement of each theorem and the body of each
definition is its spec's §5 text (`specs/RA-065.md`, `specs/RA-080.md`), each signed `V1-GREEN`.
Every proof here is `sorry`; the proofs live in `RootAtlas/AxisStabilizer/Solution.lean`.

Conventions across the unit (the specs' conventions, kept exactly):
* The carriers live in `SL(2, ℝ)` acting on `ℍ` by `UpperHalfPlane.SLAction` (`-1` acts
  trivially); Γ0(p)⁺ = `FrickePlus p` and G(4) = `heckeGroup (2 cos(π/4))` are full preimages.
* D∞ and every element order are read modulo `±1`: the stabiliser is the set `{±Nᵏ, ±σNᵏ}`
  (resp. `{±Aᵏ, ±SAᵏ}`) with `σ * σ = -1`, `σNσ⁻¹ = N⁻¹` and `Nᵏ ≠ ±1` for `k ≠ 0`.
* σ is the half-turn of Γ0(p)⁺ at the top of A (`u = 1`), never w_p (RC-03).
* RA-065 reads (6.14)'s multiplicative coordinate `uCoord`; RA-080 reads the unsigned
  arclength from i, `arcFromI` (hyperbolic distance from `UpperHalfPlane.I`).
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

/-- RA-065, floor `p = 2` (`n = 2`, `ε = ε₈ = 1 + √2`): Theorem 6.8.
Leg `L:RA-065`; §6.3, Theorem 6.8, (6.17)–(6.18), `B1-PUB.md` l. 2045–2052; pdf `e08954fc`
p. 50. -/
theorem ra_065_floor2 : BeadLadder 2 2 1 (√2 / 2) (1 + √2) := by
  sorry

/-- RA-065, floor `p = 5` (`n = 1`, `ε = φ`): Theorem 6.8.
Leg `L:RA-065`; §6.3, Theorem 6.8, (6.17)–(6.18), `B1-PUB.md` l. 2045–2052; pdf `e08954fc`
p. 50. -/
theorem ra_065_floor5 : BeadLadder 5 1 (1 / 2) (√5 / 10) Real.goldenRatio := by
  sorry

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
  sorry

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
  sorry

end RootAtlas.AxisStabilizer
