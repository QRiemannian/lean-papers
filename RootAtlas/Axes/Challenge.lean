import Mathlib

/-!
# Unit RootAtlas.Axes (`RootAtlas/Axes`) — statements

Statements of the legs RA-055a, RA-056, RA-079 and RA-112a of the paper *The Root Atlas of the
Modular Neighborhood*: Proposition 5.12, display (5.36) (§5.6); Proposition 5.13, (5.38) with
its proof's (5.40)–(5.41) (§5.6); Proposition 7.9, preamble and clauses (i), (ii), (iii), (v),
(7.22)–(7.25) (§7); and (11.10) at the home point (§11). Served source `B1-PUB.md`, sha256
`4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (prefix `4467dd95`); served
PDF sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (prefix
`e08954fc`). The statement of each theorem is its spec's §5 text (`specs/RA-<id>.md`), each
signed `V1-GREEN`. Every proof here is `sorry`; the proofs live in
`RootAtlas/Axes/Solution.lean`. The leg RA-055b (Proposition 5.12's axis clause and (5.37)) is
HELD (correction candidate RC-04) and has no statement here.

Conventions across the unit (the specs' sign convention, kept exactly):
* RA-055a: `S`, `T` are the real 2×2 matrices printed in (5.2); (5.36) is an exact matrix
  identity between these representatives, with the exact trace `2λ`.
* RA-056, RA-112a: `S`, `T` in `SL(2, ℝ)` acting on `UpperHalfPlane` by Möbius maps; the axis
  and the distance to it depend only on `±TST`, so the statements are about the PSL element.
  The distance from a point to the axis is mathlib's `Metric.infDist` in the metric on `ℍ`.
* RA-079: `SL(2, ℝ)` acting on `UpperHalfPlane`. The preamble's trace `2√2` and (i)
  `S A S⁻¹ = A⁻¹` are exact; (ii) `TST = (TS)²·S` holds in `PSL(2, ℝ)` and is written as the
  disjunction `A = R²S ∨ A = −(R²S)` in `SL(2, ℝ)` (the exact matrix reading fails by the
  central sign), while `(TS)² = [[1, −√2], [√2, −1]]` is exact; a half-turn at `z` fixes `z`
  and squares to `−1`; (v) symmetry is sign-blind.
* `axis M` is the geodesic through two distinct real fixed points of `M`; every use in the unit
  is at `TST`, whose lower-left entry is `1`.
-/

open scoped MatrixGroups UpperHalfPlane

namespace RootAtlas.Axes

/-- [Hk] `S = [[0, -1], [1, 0]]` in `SL(2, ℝ)` (B1-PUB l. 1413, (5.2); l. 2206, (7.1)). -/
noncomputable def heckeS : SL(2, ℝ) :=
  ⟨!![0, -1; 1, 0], by norm_num [Matrix.det_fin_two_of]⟩

/-- [Hk] `T = [[1, λ], [0, 1]]` in `SL(2, ℝ)` (B1-PUB l. 1414, (5.2)). -/
noncomputable def heckeT (lam : ℝ) : SL(2, ℝ) :=
  ⟨!![1, lam; 0, 1], by norm_num [Matrix.det_fin_two_of]⟩

/-- [Hk] the Hecke group `G(λ) = ⟨S, T⟩ ≤ SL(2, ℝ)`; at `λ = λ_q = 2 cos(π/q)` its image in
`PSL(2, ℝ)` is the paper's `G(q)` (B1-PUB l. 1411–1415, (5.2); l. 335–338, (2.1)). -/
noncomputable def heckeGroup (lam : ℝ) : Subgroup SL(2, ℝ) :=
  Subgroup.closure {heckeS, heckeT lam}

/-- [Ax] `r : ℝ` is a fixed point of the Möbius map `z ↦ (az + b)/(cz + d)` of `M` on the
real boundary line (the endpoints of an axis; B1-PUB l. 1749, l. 2225–2227). -/
def IsBdryFix (M : SL(2, ℝ)) (r : ℝ) : Prop :=
  M 1 0 * r + M 1 1 ≠ 0 ∧ (M 0 0 * r + M 0 1) / (M 1 0 * r + M 1 1) = r

/-- [Ax] the axis of `M`: the geodesic of `ℍ` between two distinct real fixed points
`r₁ ≠ r₂`, the semicircle on the diameter `[r₁, r₂]` (B1-PUB l. 283, l. 1749). -/
def axis (M : SL(2, ℝ)) : Set ℍ :=
  {z | ∃ r₁ r₂ : ℝ, r₁ ≠ r₂ ∧ IsBdryFix M r₁ ∧ IsBdryFix M r₂ ∧
    (z.re - r₁) * (z.re - r₂) + z.im ^ 2 = 0}

/-- (x + y√D)/2 has norm ±1: x² − D y² = ±4 (the form of (3.9), (3.15)).
Defining locus: ε_D and Reg, §1.5, B1-PUB l. 286–287; restated from `specs/RA-022.md` §3. -/
def IsUnitPair (D : ℕ) (x y : ℤ) : Prop :=
  x ^ 2 - (D : ℤ) * y ^ 2 = 4 ∨ x ^ 2 - (D : ℤ) * y ^ 2 = -4

/-- ε = (u + v√D)/2 is the fundamental unit: a unit > 1 generating the units up to sign.
Defining locus: ε_D and Reg, §1.5, B1-PUB l. 286–287; restated from `specs/RA-022.md` §3. -/
def IsFundUnit (D : ℕ) (u v : ℤ) : Prop :=
  IsUnitPair D u v ∧ 1 < ((u : ℝ) + v * Real.sqrt D) / 2 ∧
    ∀ x y : ℤ, IsUnitPair D x y → ∃ k : ℤ,
      ((x : ℝ) + y * Real.sqrt D) / 2 = (((u : ℝ) + v * Real.sqrt D) / 2) ^ k ∨
      ((x : ℝ) + y * Real.sqrt D) / 2 = -(((u : ℝ) + v * Real.sqrt D) / 2) ^ k

/-- RA-055a — Prop 5.12, (5.36), at every Hecke order `q ≥ 3`, `λ = λ_q = 2 cos(π/q)`:
`TST = [[λ, λ² − 1], [1, λ]]` and `tr(TST) = 2λ`.
L:RA-055a · §5.6, Proposition 5.12, (5.36) · B1-PUB l. 1745–1748 · pdf `e08954fc`. -/
theorem ra_055a_TST (q : ℕ) (hq : 3 ≤ q) :
    let lam : ℝ := 2 * Real.cos (Real.pi / q)
    let S : Matrix (Fin 2) (Fin 2) ℝ := !![0, -1; 1, 0]
    let T : Matrix (Fin 2) (Fin 2) ℝ := !![1, lam; 0, 1]
    T * S * T = !![lam, lam ^ 2 - 1; 1, lam] ∧ (T * S * T).trace = 2 * lam := by
  sorry

/-- RA-056 — Prop 5.13, (5.38): at `q = 5` (`λ = λ₅ = 2 cos(π/5)`), the distance from `i` to
the axis of `TST` is `½ ln φ`; and `φ = (1 + 1·√5)/2` is the fundamental unit of `ℚ(√5)`,
so `½ ln φ = ½ Reg ℚ(√5)`.
L:RA-056 · §5.6, Proposition 5.13, (5.38) · B1-PUB l. 1772–1774 · pdf `e08954fc`. -/
theorem ra_056_closest_approach :
    let lam : ℝ := 2 * Real.cos (Real.pi / 5)
    Metric.infDist UpperHalfPlane.I (axis (heckeT lam * heckeS * heckeT lam)) =
        Real.log Real.goldenRatio / 2 ∧
      IsFundUnit 5 1 1 ∧
      (((1 : ℤ) : ℝ) + ((1 : ℤ) : ℝ) * Real.sqrt ((5 : ℕ) : ℝ)) / 2 = Real.goldenRatio := by
  sorry

/-- RA-056 — (5.40), (5.41): `cosh d = (1 + φ)/(2√φ) = φ²/(2√φ) = φ^{3/2}/2` with `d` the
distance of (5.38), and `cosh(½ ln φ) = (φ^{1/2} + φ^{-1/2})/2 = φ^{-1/2}(φ + 1)/2
= φ^{-1/2} φ²/2 = φ^{3/2}/2`.
L:RA-056 · §5.6, proof of Proposition 5.13, (5.40)–(5.41) · B1-PUB l. 1776–1792 ·
pdf `e08954fc`. -/
theorem ra_056_cosh_chain :
    let lam : ℝ := 2 * Real.cos (Real.pi / 5)
    let gr : ℝ := Real.goldenRatio
    Real.cosh (Metric.infDist UpperHalfPlane.I (axis (heckeT lam * heckeS * heckeT lam))) =
        (1 + gr) / (2 * Real.sqrt gr) ∧
      (1 + gr) / (2 * Real.sqrt gr) = gr ^ 2 / (2 * Real.sqrt gr) ∧
      gr ^ 2 / (2 * Real.sqrt gr) = gr ^ ((3 : ℝ) / 2) / 2 ∧
      Real.cosh (Real.log gr / 2) = (gr ^ ((1 : ℝ) / 2) + gr ^ (-(1 : ℝ) / 2)) / 2 ∧
      (gr ^ ((1 : ℝ) / 2) + gr ^ (-(1 : ℝ) / 2)) / 2 = gr ^ (-(1 : ℝ) / 2) * ((gr + 1) / 2) ∧
      gr ^ (-(1 : ℝ) / 2) * ((gr + 1) / 2) = gr ^ (-(1 : ℝ) / 2) * (gr ^ 2 / 2) ∧
      gr ^ (-(1 : ℝ) / 2) * (gr ^ 2 / 2) = gr ^ ((3 : ℝ) / 2) / 2 := by
  sorry

/-- RA-079 — Prop 7.9, the preamble: `A = TST` at `λ = λ₄ = 2 cos(π/4)` lies in `G(4)`, has
trace `2√2`, and is hyperbolic.
L:RA-079 · §7, Proposition 7.9, preamble · B1-PUB l. 2448–2450 · pdf `e08954fc`. -/
theorem ra_079_A :
    let lam : ℝ := 2 * Real.cos (Real.pi / 4)
    let A : SL(2, ℝ) := heckeT lam * heckeS * heckeT lam
    A ∈ heckeGroup lam ∧ (A : Matrix (Fin 2) (Fin 2) ℝ).trace = 2 * Real.sqrt 2 ∧
      (A : Matrix (Fin 2) (Fin 2) ℝ).IsHyperbolic := by
  sorry

/-- RA-079 — Prop 7.9 (i), (7.22): inversion is inner, realised by the elliptic `S ∈ G(4)`:
`S A S⁻¹ = A⁻¹`.
L:RA-079 · §7, Proposition 7.9 (i), (7.22) · B1-PUB l. 2452–2453 · pdf `e08954fc`. -/
theorem ra_079_i :
    let lam : ℝ := 2 * Real.cos (Real.pi / 4)
    let A : SL(2, ℝ) := heckeT lam * heckeS * heckeT lam
    heckeS ∈ heckeGroup lam ∧ (heckeS : Matrix (Fin 2) (Fin 2) ℝ).IsElliptic ∧
      heckeS * A * heckeS⁻¹ = A⁻¹ := by
  sorry

/-- RA-079 — Prop 7.9 (ii), (7.23): `TST = (TS)²·S` in `PSL(2, ℝ)` (up to sign in `SL(2, ℝ)`),
`(TS)² = [[1, -√2], [√2, -1]]` in `G(4)`; `S` is the half-turn at `i`; `(TS)²` is the half-turn
at `z₀ = e^{iπ/4}`, the square of `TS`, which fixes `z₀` and has order 4 in `PSL(2, ℝ)`.
L:RA-079 · §7, Proposition 7.9 (ii), (7.23) · B1-PUB l. 2455–2460 · pdf `e08954fc`. -/
theorem ra_079_ii :
    let lam : ℝ := 2 * Real.cos (Real.pi / 4)
    let A : SL(2, ℝ) := heckeT lam * heckeS * heckeT lam
    let R : SL(2, ℝ) := heckeT lam * heckeS
    (A = R ^ 2 * heckeS ∨ A = -(R ^ 2 * heckeS)) ∧
      ((R ^ 2 : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) = !![1, -Real.sqrt 2; Real.sqrt 2, -1] ∧
      R ^ 2 ∈ heckeGroup lam ∧
      heckeS • UpperHalfPlane.I = UpperHalfPlane.I ∧ heckeS * heckeS = -1 ∧
      ∃ z₀ : ℍ, (z₀ : ℂ) = Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * Complex.I) ∧
        R ^ 2 • z₀ = z₀ ∧ R ^ 2 * R ^ 2 = -1 ∧ R • z₀ = z₀ := by
  sorry

/-- RA-079 — Prop 7.9 (iii), (7.24), (7.25): `i` and `z₀ = e^{iπ/4}` lie on the axis of `A`;
`cosh d(i, z₀) = 1 + (2 − √2)/√2 = √2`; `A` moves every point of its axis by `2 d(i, z₀)`
(the translation length), and `2 d(i, z₀) = 2 ln(1 + √2) = 1.762747174…`.
L:RA-079 · §7, Proposition 7.9 (iii), (7.24)–(7.25) · B1-PUB l. 2462–2466 · pdf `e08954fc`. -/
theorem ra_079_iii :
    let lam : ℝ := 2 * Real.cos (Real.pi / 4)
    let A : SL(2, ℝ) := heckeT lam * heckeS * heckeT lam
    ∃ z₀ : ℍ, (z₀ : ℂ) = Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * Complex.I) ∧
      UpperHalfPlane.I ∈ axis A ∧ z₀ ∈ axis A ∧
      Real.cosh (dist UpperHalfPlane.I z₀) = 1 + (2 - Real.sqrt 2) / Real.sqrt 2 ∧
      1 + (2 - Real.sqrt 2) / Real.sqrt 2 = Real.sqrt 2 ∧
      (∀ w ∈ axis A, dist w (A • w) = 2 * dist UpperHalfPlane.I z₀) ∧
      2 * dist UpperHalfPlane.I z₀ = 2 * Real.log (1 + Real.sqrt 2) ∧
      (1.762747174 : ℝ) ≤ 2 * Real.log (1 + Real.sqrt 2) ∧
      2 * Real.log (1 + Real.sqrt 2) < 1.762747175 := by
  sorry

/-- RA-079 — Prop 7.9 (v): the class of `A` in `G(4)` contains a symmetric matrix; and at every
Hecke order `q ≥ 3` the matrix `TST` (at `λ_q`) is symmetric iff `λ_q² = 2`, iff `q = 4`.
L:RA-079 · §7, Proposition 7.9 (v) · B1-PUB l. 2476–2480 · pdf `e08954fc`. -/
theorem ra_079_v :
    let lam : ℝ := 2 * Real.cos (Real.pi / 4)
    let A : SL(2, ℝ) := heckeT lam * heckeS * heckeT lam
    (∃ g ∈ heckeGroup lam, ((g * A * g⁻¹ : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ).IsSymm) ∧
      ∀ q : ℕ, 3 ≤ q → ∀ lq : ℝ, lq = 2 * Real.cos (Real.pi / q) →
        ((((heckeT lq * heckeS * heckeT lq : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ).IsSymm ↔
            lq ^ 2 = 2) ∧
          (lq ^ 2 = 2 ↔ q = 4)) := by
  sorry

/-- RA-112a — (11.10) at the home point `z₀ = e^{iπ/5}`: with `d` the distance from `z₀` to the
axis of `TST` at `q = 5` (`λ = λ₅ = 2 cos(π/5)`), `sinh d = (φ − 1)/(2√φ sin(π/5))
= 1/(2φ^{3/2} sin(π/5))`, and `d = 0.402359478108525093…`.
L:RA-112a · §11, the distance to the order-5 orbit, (11.10) · B1-PUB l. 3652–3661 ·
pdf `e08954fc`. -/
theorem ra_112a_home_point :
    let lam : ℝ := 2 * Real.cos (Real.pi / 5)
    let A : SL(2, ℝ) := heckeT lam * heckeS * heckeT lam
    let gr : ℝ := Real.goldenRatio
    ∃ z₀ : ℍ, (z₀ : ℂ) = Complex.exp (((Real.pi / 5 : ℝ) : ℂ) * Complex.I) ∧
      Real.sinh (Metric.infDist z₀ (axis A)) =
        (gr - 1) / (2 * Real.sqrt gr * Real.sin (Real.pi / 5)) ∧
      (gr - 1) / (2 * Real.sqrt gr * Real.sin (Real.pi / 5)) =
        1 / (2 * gr ^ ((3 : ℝ) / 2) * Real.sin (Real.pi / 5)) ∧
      (0.402359478108525093 : ℝ) ≤ Metric.infDist z₀ (axis A) ∧
      Metric.infDist z₀ (axis A) < 0.402359478108525094 := by
  sorry

end RootAtlas.Axes
