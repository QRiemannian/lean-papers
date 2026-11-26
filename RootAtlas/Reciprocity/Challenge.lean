import Mathlib

/-!
# Unit RA-Reciprocity (`RootAtlas/Reciprocity`) — statements

Statements of the legs L:RA-069, L:RA-070, L:RA-072, L:RA-073, L:RA-074 and L:RA-077 of the
paper *The Root Atlas of the Modular Neighborhood* (§7.1–§7.2): (7.1)–(7.5), Theorem 7.1,
Example 7.3 with (7.9)–(7.11), (7.12) and Theorem 7.4 with (7.13)–(7.14), Theorem 7.5 with
(7.15), and Example 7.7 with (7.17)–(7.18). Served source `B1-PUB.md`, sha256
`4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (prefix `4467dd95`); served
PDF sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (prefix
`e08954fc`). The statement of each theorem and the text of each definition is its spec's §5 text
(`specs/RA-<id>.md`, each signed `V1-GREEN`); every proof here is `sorry`. The proofs live in
`RootAtlas/Reciprocity/Solution.lean`.

Conventions across the unit (the specs' sign convention, kept exactly):
* The group is `SL(2, ℤ)` = `Matrix.SpecialLinearGroup (Fin 2) ℤ`; for `M`, the entries
  `a, b, c, d` are `M 0 0`, `M 0 1`, `M 1 0`, `M 1 1`, and `S`, `T` are mathlib's
  `ModularGroup.S` = [[0, -1], [1, 0]] (the paper's (7.1)) and `ModularGroup.T` = [[1, 1], [0, 1]].
* An identity of classes or elements of PSL(2, ℤ) is written up to sign in `SL(2, ℤ)`,
  `X = Y ∨ X = -Y` (`Reciprocal`, `InvertedOnAxis`, `ra_069_psl_reading`, σ₂'s inversion in
  `ra_072_half_turns`); identities printed "as an identity of matrices" are exact in `SL(2, ℤ)`
  ((7.2), (7.3), (7.9)–(7.11), S's inversion of the trace-6 representative).
* RA-072's "= M in PSL(2, ℤ)" is the equality of images under `QuotientGroup.mk` in mathlib's
  `PSL(2, ℤ)`.
* Traces are taken up to sign: "of trace `t`" reads `tr M = t ∨ tr M = -t`; hyperbolic and
  elliptic read through `|tr M|` (`IsHyp`: `2 < |tr M|`).
* Mathlib's Möbius action of `SL(2, ℤ)` on `ℍ` (on which `-1` acts trivially) gives the orbit
  `SL(2, ℤ) • i` = the paper's PSL(2, ℤ)·i; `axis M` is the geodesic on two distinct real fixed
  points of `M`, used only for hyperbolic `M`.
* The seven definitions below (`IsHyp`, `IsBdryFix`, `axis` — RA-069; `Threads`, `Reciprocal`,
  `HasSymmRep`, `InvertedOnAxis` — RA-070) are the unit's only definitions; RA-073 and RA-074's
  threading clause reuse `Threads`, `axis`, `IsBdryFix`; RA-072 and RA-077 use none.
-/

open scoped MatrixGroups UpperHalfPlane

namespace RootAtlas.Reciprocity

/-- [Ax] hyperbolic: `|tr M| > 2` (B1-PUB l. 1154–1155). -/
def IsHyp (M : SL(2, ℤ)) : Prop :=
  2 < |(M : Matrix (Fin 2) (Fin 2) ℤ).trace|

/-- [Ax] `r : ℝ` is a fixed point of the Möbius map `z ↦ (az + b)/(cz + d)` of `M`
on the real boundary line (B1-PUB l. 2225–2228). -/
def IsBdryFix (M : SL(2, ℤ)) (r : ℝ) : Prop :=
  (M 1 0 : ℝ) * r + M 1 1 ≠ 0 ∧ ((M 0 0 : ℝ) * r + M 0 1) / ((M 1 0 : ℝ) * r + M 1 1) = r

/-- [Ax] the axis: the geodesic of `ℍ` between two distinct real fixed points `r₁ ≠ r₂`,
the semicircle on the diameter `[r₁, r₂]` (B1-PUB l. 2209–2211, 2225–2234). -/
def axis (M : SL(2, ℤ)) : Set ℍ :=
  {z | ∃ r₁ r₂ : ℝ, r₁ ≠ r₂ ∧ IsBdryFix M r₁ ∧ IsBdryFix M r₂ ∧
    (z.re - r₁) * (z.re - r₂) + z.im ^ 2 = 0}

/-- [Thr] the axis meets the orbit `SL(2, ℤ) • i` (B1-PUB l. 2210–2211). -/
def Threads (M : SL(2, ℤ)) : Prop :=
  ∃ γ : SL(2, ℤ), γ • UpperHalfPlane.I ∈ axis M

/-- [Thr] reciprocal: `[M] = [M⁻¹]` in `PSL(2, ℤ)` (B1-PUB l. 2209–2210). -/
def Reciprocal (M : SL(2, ℤ)) : Prop :=
  ∃ g : SL(2, ℤ), g * M * g⁻¹ = M⁻¹ ∨ g * M * g⁻¹ = -M⁻¹

/-- [Thr] the class of `M` contains a symmetric matrix (B1-PUB l. 2244). -/
def HasSymmRep (M : SL(2, ℤ)) : Prop :=
  ∃ g : SL(2, ℤ), ((g * M * g⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ).IsSymm

/-- [Thr] some representative `N` of the class is inverted by an involution `J` of the group
(`J² = -1`) whose fixed point lies on the axis of `N` (B1-PUB l. 2246–2247). -/
def InvertedOnAxis (M : SL(2, ℤ)) : Prop :=
  ∃ g J : SL(2, ℤ), J * J = -1 ∧
    (J * (g * M * g⁻¹) * J⁻¹ = (g * M * g⁻¹)⁻¹ ∨ J * (g * M * g⁻¹) * J⁻¹ = -(g * M * g⁻¹)⁻¹) ∧
    ∃ p : ℍ, J • p = p ∧ p ∈ axis (g * M * g⁻¹)

/-- RA-069 — (7.1): `S`, elliptic of order 2 in `PSL(2, ℤ)`, fixing `i`.

L:RA-069 · §7.1, (7.1), `B1-PUB.md` l. 2204–2209 · pdf `e08954fc` p. 54. -/
theorem ra_069_S :
    (ModularGroup.S : Matrix (Fin 2) (Fin 2) ℤ) = !![0, -1; 1, 0] ∧
      |(ModularGroup.S : Matrix (Fin 2) (Fin 2) ℤ).trace| < 2 ∧
      ModularGroup.S * ModularGroup.S = -1 ∧ ModularGroup.S ≠ 1 ∧ ModularGroup.S ≠ -1 ∧
      ModularGroup.S • UpperHalfPlane.I = UpperHalfPlane.I := by
  sorry

/-- RA-069 — (7.2): `S M S⁻¹` and `M⁻¹` entrywise, for `M` of determinant 1.

L:RA-069 · §7.1, (7.2), `B1-PUB.md` l. 2213–2217 · pdf `e08954fc` p. 54. -/
theorem ra_069_conj_inv (M : SL(2, ℤ)) :
    ((ModularGroup.S * M * ModularGroup.S⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) =
        !![M 1 1, -M 1 0; -M 0 1, M 0 0] ∧
      ((M⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) = !![M 1 1, -M 0 1; -M 1 0, M 0 0] := by
  sorry

/-- RA-069 — (7.3): `S M S⁻¹ = M⁻¹` as matrices iff `b = c`.

L:RA-069 · §7.1, (7.3), `B1-PUB.md` l. 2219–2221 · pdf `e08954fc` p. 54. -/
theorem ra_069_symm_iff (M : SL(2, ℤ)) :
    ModularGroup.S * M * ModularGroup.S⁻¹ = M⁻¹ ↔ M 0 1 = M 1 0 := by
  sorry

/-- RA-069 — l. 2223–2225: the second `PSL` reading forces `a = d = 0`, `b = -c`, `M = ±S`,
which is elliptic.

L:RA-069 · §7.1, after (7.3), `B1-PUB.md` l. 2223–2225 · pdf `e08954fc` p. 54. -/
theorem ra_069_neg_reading (M : SL(2, ℤ))
    (h : ModularGroup.S * M * ModularGroup.S⁻¹ = -M⁻¹) :
    M 0 0 = 0 ∧ M 1 1 = 0 ∧ M 0 1 = -M 1 0 ∧ (M = ModularGroup.S ∨ M = -ModularGroup.S) ∧
      |(M : Matrix (Fin 2) (Fin 2) ℤ).trace| < 2 := by
  sorry

/-- RA-069 — l. 2224–2225: for hyperbolic `M` the two readings of (7.3) coincide.

L:RA-069 · §7.1, after (7.3), `B1-PUB.md` l. 2223–2225 · pdf `e08954fc` p. 54. -/
theorem ra_069_psl_reading (M : SL(2, ℤ)) (hM : IsHyp M) :
    (ModularGroup.S * M * ModularGroup.S⁻¹ = M⁻¹ ∨
        ModularGroup.S * M * ModularGroup.S⁻¹ = -M⁻¹) ↔ M 0 1 = M 1 0 := by
  sorry

/-- RA-069 — (7.4): the fixed points of `M` solve `c z² + (d - a) z - b = 0`.

L:RA-069 · §7.1, (7.4), `B1-PUB.md` l. 2225–2227 · pdf `e08954fc` p. 54. -/
theorem ra_069_fixed_points (M : SL(2, ℤ)) (r : ℝ) (hr : IsBdryFix M r) :
    (M 1 0 : ℝ) * r ^ 2 + ((M 1 1 : ℝ) - M 0 0) * r - M 0 1 = 0 := by
  sorry

/-- RA-069 — l. 2229: the root product of (7.4) is `-b/c`.

L:RA-069 · §7.1, after (7.4), `B1-PUB.md` l. 2227–2229 · pdf `e08954fc` p. 54. -/
theorem ra_069_root_product (M : SL(2, ℤ)) (hM : IsHyp M) (r₁ r₂ : ℝ) (h12 : r₁ ≠ r₂)
    (h₁ : IsBdryFix M r₁) (h₂ : IsBdryFix M r₂) :
    (M 1 0 : ℝ) ≠ 0 ∧ r₁ * r₂ = -(M 0 1 : ℝ) / M 1 0 := by
  sorry

/-- RA-069 — (7.5): `b = c` iff `z₊ z₋ = -1`.

L:RA-069 · §7.1, (7.5), `B1-PUB.md` l. 2229–2231 · pdf `e08954fc` p. 54. -/
theorem ra_069_b_eq_c (M : SL(2, ℤ)) (hM : IsHyp M) (r₁ r₂ : ℝ) (h12 : r₁ ≠ r₂)
    (h₁ : IsBdryFix M r₁) (h₂ : IsBdryFix M r₂) :
    M 0 1 = M 1 0 ↔ r₁ * r₂ = -1 := by
  sorry

/-- RA-069 — l. 2232–2234: `z₊ z₋ = -1` iff `z ↦ -1/z` preserves the endpoint pair,
iff the axis passes through `i`.

L:RA-069 · §7.1, after (7.5), `B1-PUB.md` l. 2233–2234 · pdf `e08954fc` p. 54. -/
theorem ra_069_through_i (M : SL(2, ℤ)) (hM : IsHyp M) (r₁ r₂ : ℝ) (h12 : r₁ ≠ r₂)
    (h₁ : IsBdryFix M r₁) (h₂ : IsBdryFix M r₂) :
    (r₁ * r₂ = -1 ↔ ({-1 / r₁, -1 / r₂} : Set ℝ) = {r₁, r₂}) ∧
      (r₁ * r₂ = -1 ↔ UpperHalfPlane.I ∈ axis M) := by
  sorry

/-- RA-069 — (7.3) with (7.5): for hyperbolic `M`, the axis passes through `i` iff `b = c`.

L:RA-069 · §7.1, (7.3) with (7.5), `B1-PUB.md` l. 2219–2234 · pdf `e08954fc` p. 54. -/
theorem ra_069_axis_i (M : SL(2, ℤ)) (hM : IsHyp M) :
    UpperHalfPlane.I ∈ axis M ↔ M 0 1 = M 1 0 := by
  sorry

/-- RA-070 — Thm 7.1 (i)⇔(ii)⇔(iii)⇔(iv), for a hyperbolic representative `M`.

L:RA-070 · §7.1, Theorem 7.1 (i)–(iv), `B1-PUB.md` l. 2236–2247 · pdf `e08954fc` p. 55. -/
theorem ra_070_equivalences (M : SL(2, ℤ)) (hM : IsHyp M) :
    List.TFAE [Threads M, Reciprocal M, HasSymmRep M, InvertedOnAxis M] := by
  sorry

/-- RA-070 — Thm 7.1 (i), "some — hence of every — representative".

L:RA-070 · §7.1, Theorem 7.1 (i), `B1-PUB.md` l. 2239–2240 (with
l. 2210–2211) · pdf `e08954fc` p. 55. -/
theorem ra_070_threads_class (M : SL(2, ℤ)) (hM : IsHyp M) :
    (∀ g : SL(2, ℤ), Threads (g * M * g⁻¹) ↔ Threads M) ∧ (Threads (-M) ↔ Threads M) := by
  sorry

/-- RA-072 — (7.9): the symmetric representative of trace 6 lies in `SL(2, ℤ)`.

L:RA-072 · §7.1, Example 7.3, (7.9), `B1-PUB.md` l. 2295–2296 · pdf `e08954fc` p. 56. -/
theorem ra_072_det : (!![5, 2; 2, 1] : Matrix (Fin 2) (Fin 2) ℤ).det = 1 := by
  sorry

/-- RA-072 — Ex 7.3 (7.9)–(7.11).

L:RA-072 · §7.1, Example 7.3, (7.9)–(7.11), `B1-PUB.md` l. 2295–2305 · pdf `e08954fc` p. 56. -/
theorem ra_072_half_turns (M σ₂ : SL(2, ℤ))
    (hM : (M : Matrix (Fin 2) (Fin 2) ℤ) = !![5, 2; 2, 1])
    (hσ : σ₂ = ModularGroup.T ^ 2 * ModularGroup.S * ModularGroup.T ^ (-2 : ℤ)) :
    (M : Matrix (Fin 2) (Fin 2) ℤ).trace = 6 ∧ (M : Matrix (Fin 2) (Fin 2) ℤ).IsSymm ∧
      ModularGroup.S * ModularGroup.S = -1 ∧ ModularGroup.S • UpperHalfPlane.I = UpperHalfPlane.I ∧
      ModularGroup.S * M * ModularGroup.S⁻¹ = M⁻¹ ∧
      (σ₂ : Matrix (Fin 2) (Fin 2) ℤ) = !![2, -5; 1, -2] ∧
      (σ₂ : Matrix (Fin 2) (Fin 2) ℤ).trace = 0 ∧ σ₂ * σ₂ = -1 ∧
      (∃ z : ℍ, (z : ℂ) = 2 + Complex.I ∧ σ₂ • z = z) ∧
      (σ₂ * M * σ₂⁻¹ = M⁻¹ ∨ σ₂ * M * σ₂⁻¹ = -M⁻¹) ∧
      ((σ₂ * ModularGroup.S : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) = !![-5, -2; -2, -1] ∧
      σ₂ * ModularGroup.S = -M ∧
      (QuotientGroup.mk (σ₂ * ModularGroup.S) : PSL(2, ℤ)) = QuotientGroup.mk M := by
  sorry

/-- RA-073 — §7.2 (7.12): a symmetric `[[a, b], [b, t - a]]` has determinant 1 iff
`a (t - a) - b² = 1` iff `(2a - t)² + (2b)² = t² - 4`.

L:RA-073 · §7.2, (7.12), `B1-PUB.md` l. 2309–2314 · pdf `e08954fc` p. 56. -/
theorem ra_073_symmetric_core (t a b : ℤ) :
    ((!![a, b; b, t - a] : Matrix (Fin 2) (Fin 2) ℤ).det = 1 ↔ a * (t - a) - b ^ 2 = 1) ∧
      (a * (t - a) - b ^ 2 = 1 ↔ (2 * a - t) ^ 2 + (2 * b) ^ 2 = t ^ 2 - 4) := by
  sorry

/-- RA-073 — §7.2: `t² - 4 ≡ 0, 1 (mod 4)`, so every two-square representation of `t² - 4`
has an even leg.

L:RA-073 · §7.2, after (7.12), `B1-PUB.md` l. 2316–2318 · pdf `e08954fc` p. 56. -/
theorem ra_073_even_leg (t : ℤ) :
    ((t ^ 2 - 4) % 4 = 0 ∨ (t ^ 2 - 4) % 4 = 1) ∧
      ∀ x y : ℤ, x ^ 2 + y ^ 2 = t ^ 2 - 4 → Even x ∨ Even y := by
  sorry

/-- RA-073 — Thm 7.4 (7.13): some class of trace `t` threads iff (7.13) is solvable.

L:RA-073 · §7.2, Theorem 7.4, (7.13), `B1-PUB.md` l. 2320–2323 · pdf `e08954fc` p. 56. -/
theorem ra_073_criterion (t : ℕ) (ht : 3 ≤ t) :
    (∃ M : SL(2, ℤ), ((M : Matrix (Fin 2) (Fin 2) ℤ).trace = t ∨
        (M : Matrix (Fin 2) (Fin 2) ℤ).trace = -t) ∧ Threads M) ↔
      ∃ s b : ℤ, (t : ℤ) ^ 2 - 4 = s ^ 2 + (2 * b) ^ 2 ∧ b ≠ 0 := by
  sorry

/-- RA-073 — Thm 7.4 (7.14), `t` odd.

L:RA-073 · §7.2, Theorem 7.4, (7.14), `B1-PUB.md` l. 2323–2325 · pdf `e08954fc` p. 56. -/
theorem ra_073_odd (t : ℕ) (ht : 3 ≤ t) (hodd : Odd t) :
    (∃ s b : ℤ, (t : ℤ) ^ 2 - 4 = s ^ 2 + (2 * b) ^ 2 ∧ b ≠ 0) ↔
      ∃ x y : ℕ, t ^ 2 - 4 = x ^ 2 + y ^ 2 := by
  sorry

/-- RA-073 — Thm 7.4 (7.14), `t` even.

L:RA-073 · §7.2, Theorem 7.4, (7.14), `B1-PUB.md` l. 2323–2325 · pdf `e08954fc` p. 56. -/
theorem ra_073_even (t : ℕ) (ht : 3 ≤ t) (heven : Even t) :
    (∃ s b : ℤ, (t : ℤ) ^ 2 - 4 = s ^ 2 + (2 * b) ^ 2 ∧ b ≠ 0) ↔
      ∃ x y : ℕ, (t ^ 2 - 4) / 4 = x ^ 2 + y ^ 2 := by
  sorry

/-- RA-073 — Thm 7.4, the two-squares form: no prime `≡ 3 (mod 4)` divides the relevant
quantity to an odd power.

L:RA-073 · §7.2, Theorem 7.4, after (7.14), `B1-PUB.md` l. 2326–2327 · pdf `e08954fc` p. 56. -/
theorem ra_073_two_squares (t : ℕ) (ht : 3 ≤ t) :
    (Odd t → ((∃ x y : ℕ, t ^ 2 - 4 = x ^ 2 + y ^ 2) ↔
      ∀ q : ℕ, q.Prime → q % 4 = 3 → Even (padicValNat q (t ^ 2 - 4)))) ∧
    (Even t → ((∃ x y : ℕ, (t ^ 2 - 4) / 4 = x ^ 2 + y ^ 2) ↔
      ∀ q : ℕ, q.Prime → q % 4 = 3 → Even (padicValNat q ((t ^ 2 - 4) / 4)))) := by
  sorry

/-- RA-074 — Thm 7.5 (7.15) and its witness `(s, b) = (u², u) = (t - 2, Tr η)`.

L:RA-074 · §7.2, Theorem 7.5, (7.15), `B1-PUB.md` l. 2345–2350 · pdf `e08954fc` p. 57. -/
theorem ra_074_witness (u t : ℤ) (hu : 1 ≤ u) (ht : t = u ^ 2 + 2) :
    t ^ 2 - 4 = (t - 2) * (t + 2) ∧ (t - 2) * (t + 2) = u ^ 2 * (u ^ 2 + 4) ∧
      u ^ 2 * (u ^ 2 + 4) = (u ^ 2) ^ 2 + (2 * u) ^ 2 ∧
      t ^ 2 - 4 = (u ^ 2) ^ 2 + (2 * u) ^ 2 ∧ u ≠ 0 ∧ u ^ 2 = t - 2 := by
  sorry

/-- RA-074 — Thm 7.5: `t = u² + 2` is the trace of `η²`, `η = ½(u + v√D)` of norm `-1`,
and `Tr η = u`.

L:RA-074 · §7.2, Theorem 7.5, `B1-PUB.md` l. 2345–2347 · pdf `e08954fc` p. 57. -/
theorem ra_074_trace_eta (u v : ℤ) (D : ℕ) (hu : 1 ≤ u) (hN : u ^ 2 - D * v ^ 2 = -4) :
    ((u + v * Real.sqrt D) / 2) * ((u - v * Real.sqrt D) / 2) = -1 ∧
      (u + v * Real.sqrt D) / 2 + (u - v * Real.sqrt D) / 2 = u ∧
      ((u + v * Real.sqrt D) / 2) ^ 2 + ((u - v * Real.sqrt D) / 2) ^ 2 = u ^ 2 + 2 := by
  sorry

/-- RA-074 — Thm 7.5: every trace `u² + 2` threads (GRADE-QUESTION: reuses [Ax, Thr]).

L:RA-074 · §7.2, Theorem 7.5, `B1-PUB.md` l. 2349–2350 · pdf `e08954fc` p. 57. -/
theorem ra_074_threads (u : ℤ) (hu : 1 ≤ u) :
    ∃ M : SL(2, ℤ), ((M : Matrix (Fin 2) (Fin 2) ℤ).trace = u ^ 2 + 2 ∨
      (M : Matrix (Fin 2) (Fin 2) ℤ).trace = -(u ^ 2 + 2)) ∧ Threads M := by
  sorry

/-- RA-077 — Ex 7.7, the table row `t = 15`.

L:RA-077 · §7.2, Example 7.7, table row 15, `B1-PUB.md` l. 2398–2403 · pdf `e08954fc` p. 58. -/
theorem ra_077_fifteen :
    (15 : ℤ) - 2 = 13 ∧ (15 : ℤ) + 2 = 17 ∧ Nat.Prime 13 ∧ 13 % 4 = 1 ∧ Nat.Prime 17 ∧
      17 % 4 = 1 ∧ ¬ IsSquare (13 : ℕ) ∧ ¬ IsSquare (17 : ℕ) ∧
      (13 : ℤ) = 2 ^ 2 + 3 ^ 2 ∧ (17 : ℤ) = 1 ^ 2 + 4 ^ 2 ∧
      (15 : ℤ) ^ 2 - 4 = 221 ∧ (221 : ℤ) = 13 * 17 ∧ (221 : ℤ) = 11 ^ 2 + (2 * 5) ^ 2 := by
  sorry

/-- RA-077 — Ex 7.7, the table row `t = 39`.

L:RA-077 · §7.2, Example 7.7, table row 39, `B1-PUB.md` l. 2398–2404 · pdf `e08954fc` p. 58. -/
theorem ra_077_thirtynine :
    (39 : ℤ) - 2 = 37 ∧ (39 : ℤ) + 2 = 41 ∧ Nat.Prime 37 ∧ 37 % 4 = 1 ∧ Nat.Prime 41 ∧
      41 % 4 = 1 ∧ ¬ IsSquare (37 : ℕ) ∧ ¬ IsSquare (41 : ℕ) ∧
      (37 : ℤ) = 1 ^ 2 + 6 ^ 2 ∧ (41 : ℤ) = 4 ^ 2 + 5 ^ 2 ∧
      (39 : ℤ) ^ 2 - 4 = 1517 ∧ (1517 : ℤ) = 37 * 41 ∧ (1517 : ℤ) = 29 ^ 2 + (2 * 13) ^ 2 := by
  sorry

/-- RA-077 — (7.18) and the forced even coordinate of 221.

L:RA-077 · §7.2, Example 7.7, (7.17)–(7.18), `B1-PUB.md` l. 2406–2411 · pdf `e08954fc` p. 58. -/
theorem ra_077_gaussian :
    (⟨2, 3⟩ : GaussianInt) * ⟨1, -4⟩ = ⟨14, -5⟩ ∧ (14 : ℤ) ^ 2 + 5 ^ 2 = 221 ∧
      Odd (221 : ℤ) ∧ ∀ x y : ℤ, x ^ 2 + y ^ 2 = 221 → (Even x ↔ ¬ Even y) := by
  sorry

end RootAtlas.Reciprocity
