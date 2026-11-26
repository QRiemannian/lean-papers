import Mathlib

/-!
# Unit RA-Parabolic (`RootAtlas/Parabolic`) — statements

Statements of the legs L:RA-103, L:RA-104 and L:RA-113 of the paper *The Root Atlas of the
Modular Neighborhood* (§10.1–§10.2 and §11.5): Proposition 10.1 with (10.1)–(10.3), Remark 10.2
with (10.4), the definition of primitive and Corollary 10.3, and the paragraph *Products of two
parabolics* with (11.11). Served source `B1-PUB.md`, sha256 prefix `4467dd95`; served PDF sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (prefix `e08954fc`). The
statement of each theorem is its spec's §5 text (`specs/RA-<id>.md`, signed `V1-GREEN`); every
proof here is `sorry`. The proofs live in `RootAtlas/Parabolic/Solution.lean`.

Conventions across the unit (the specs' sign convention, kept exactly):
* `T` and `S` are mathlib's `ModularGroup.T` = [[1, 1], [0, 1]] (the paper's (3.5)) and
  `ModularGroup.S` = [[0, -1], [1, 0]] (the paper's (7.1)), elements of SL(2, ℤ); `T ^ n` is the
  group power for `n : ℤ`.
* PSL(2, ℤ) and PSL(2, ℝ) are mathlib's `Matrix.ProjectiveSpecialLinearGroup (Fin 2) R`, the
  quotient of SL(2, R) by its centre {±I}; an element's image is written with `QuotientGroup.mk`,
  conjugacy with `IsConj` and conjugacy classes with `ConjClasses`. The class-level clauses
  (bijection, class count, conjugacy, primitivity, PSL order) live there, as the paper states
  them; the step-level displays (10.1), (10.2), the −Tᵐ branch, (10.3), (10.4) and (11.11) are
  exact identities in SL(2, ℤ) (or of integer and real matrices), signs as printed.
* "Parabolic", "hyperbolic", "elliptic" are mathlib's `Matrix.IsParabolic` (not scalar, discr 0),
  `Matrix.IsHyperbolic` (0 < discr), `Matrix.IsElliptic` (discr < 0), read on a determinant-one
  lift; `IsParabolic` excludes ±I, the paper's operative class.
* The cusp action is mathlib's action of `GL (Fin 2) ℚ` on `OnePoint ℚ` through
  `Matrix.SpecialLinearGroup.mapGL ℚ`; ∞ is written `OnePoint.infty`.
* "Primitive" (l. 3338) is written inline: no `y` and no `k : ℕ` with `2 ≤ k` and `y ^ k = x`.

No definitions are introduced.
-/

open scoped MatrixGroups
open ModularGroup

namespace RootAtlas.Parabolic

/-- L:RA-103 · Prop 10.1, Step 1, (10.1): the conjugation formula, a = g₀₀, c = g₁₀.
Locus: B1-PUB.md l. 3288–3292 · pdf `e08954fc` p. 78. -/
theorem ra_103_conj_formula (g : SL(2, ℤ)) (n : ℤ) :
    (↑(g * T ^ n * g⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) =
      !![1 - g 0 0 * g 1 0 * n, g 0 0 ^ 2 * n; -(g 1 0 ^ 2 * n), 1 + g 0 0 * g 1 0 * n] := by
  sorry

/-- L:RA-103 · Prop 10.1, Step 2, (10.2): c = 0, a² = 1 and m = a²n = n.
Locus: B1-PUB.md l. 3294–3298 · pdf `e08954fc` p. 78. -/
theorem ra_103_eq_10_2 (g : SL(2, ℤ)) {n m : ℤ} (hn : n ≠ 0)
    (h : g * T ^ n * g⁻¹ = T ^ m) : g 1 0 = 0 ∧ g 0 0 ^ 2 = 1 ∧ m = n := by
  sorry

/-- L:RA-103 · Prop 10.1, Step 2 (the sign branch after (10.2)): conjugacy to −Tᵐ is
impossible in SL(2,ℤ). Locus: B1-PUB.md l. 3300–3302 · pdf `e08954fc` p. 78. -/
theorem ra_103_ne_neg (g : SL(2, ℤ)) (n m : ℤ) : g * T ^ n * g⁻¹ ≠ -(T ^ m) := by
  sorry

/-- L:RA-103 · Prop 10.1: the parabolic classes of PSL(2,ℤ) are the [Tⁿ], n ≠ 0, bijectively.
Locus: B1-PUB.md l. 3280–3283 (proof l. 3285–3324) · pdf `e08954fc` pp. 78–79. -/
theorem ra_103_bijOn :
    Set.BijOn (fun n : ℤ ↦ ConjClasses.mk (QuotientGroup.mk (T ^ n) : PSL(2, ℤ)))
      {n | n ≠ 0}
      {c | ∃ g : SL(2, ℤ), (g : Matrix (Fin 2) (Fin 2) ℤ).IsParabolic ∧
        ConjClasses.mk (QuotientGroup.mk g : PSL(2, ℤ)) = c} := by
  sorry

/-- L:RA-103 · Prop 10.1: the single trace value t = 2 (up to sign) carries infinitely many
classes. Locus: B1-PUB.md l. 3281–3282 · pdf `e08954fc` p. 78. -/
theorem ra_103_trace_two_infinite :
    (∀ g : SL(2, ℤ), (g : Matrix (Fin 2) (Fin 2) ℤ).IsParabolic →
        Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ) = 2 ∨
          Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ) = -2) ∧
      {c : ConjClasses PSL(2, ℤ) | ∃ g : SL(2, ℤ),
        (g : Matrix (Fin 2) (Fin 2) ℤ).IsParabolic ∧
          ConjClasses.mk (QuotientGroup.mk g : PSL(2, ℤ)) = c}.Infinite := by
  sorry

/-- L:RA-103 · Prop 10.1: Tⁿ is conjugate to Tᵐ in PSL(2,ℤ) iff n = m (n, m ≠ 0).
Locus: B1-PUB.md l. 3282–3283 · pdf `e08954fc` p. 78. -/
theorem ra_103_isConj_iff {n m : ℤ} (hn : n ≠ 0) (hm : m ≠ 0) :
    IsConj (QuotientGroup.mk (T ^ n) : PSL(2, ℤ)) (QuotientGroup.mk (T ^ m)) ↔ n = m := by
  sorry

/-- L:RA-103 · Prop 10.1: T is not conjugate to T⁻¹ in PSL(2,ℤ).
Locus: B1-PUB.md l. 3283 · pdf `e08954fc` p. 78. -/
theorem ra_103_T_not_isConj_inv :
    ¬ IsConj (QuotientGroup.mk T : PSL(2, ℤ)) (QuotientGroup.mk T⁻¹) := by
  sorry

/-- L:RA-103 · Prop 10.1, Verification, (10.3): S T S⁻¹ = [[1,0],[-1,1]], a parabolic fixing 0
and of no form ±Tᵐ. Locus: B1-PUB.md l. 3318–3324 · pdf `e08954fc` p. 79. -/
theorem ra_103_eq_10_3 :
    (↑(S * T * S⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 0; -1, 1] ∧
      (↑(S * T * S⁻¹) : Matrix (Fin 2) (Fin 2) ℤ).IsParabolic ∧
      Matrix.SpecialLinearGroup.mapGL ℚ (S * T * S⁻¹) • ((0 : ℚ) : OnePoint ℚ) =
        ((0 : ℚ) : OnePoint ℚ) ∧
      ∀ m : ℤ, S * T * S⁻¹ ≠ T ^ m ∧ S * T * S⁻¹ ≠ -(T ^ m) := by
  sorry

/-- L:RA-104 · Rem 10.2: in PSL(2,ℝ) there are exactly two parabolic classes.
Locus: B1-PUB.md l. 3327–3328 · pdf `e08954fc` p. 79. -/
theorem ra_104_psl2r_two_classes :
    {c : ConjClasses PSL(2, ℝ) | ∃ g : SL(2, ℝ),
      (g : Matrix (Fin 2) (Fin 2) ℝ).IsParabolic ∧
        ConjClasses.mk (QuotientGroup.mk g : PSL(2, ℝ)) = c}.ncard = 2 := by
  sorry

/-- L:RA-104 · Rem 10.2: conjugation by diag(λ, λ⁻¹) rescales n by λ².
Locus: B1-PUB.md l. 3328–3329 · pdf `e08954fc` p. 79. -/
theorem ra_104_rescale (l : ℝ) (hl : l ≠ 0) (n : ℤ) :
    !![l, 0; 0, l⁻¹] * !![l⁻¹, 0; 0, l] = (1 : Matrix (Fin 2) (Fin 2) ℝ) ∧
      !![l, 0; 0, l⁻¹] * !![1, (n : ℝ); 0, 1] * !![l⁻¹, 0; 0, l] =
        !![1, l ^ 2 * n; 0, 1] := by
  sorry

/-- L:RA-104 · Rem 10.2: in PSL(2,ℝ) all n > 0 collapse together, and all n < 0 together.
Locus: B1-PUB.md l. 3329 · pdf `e08954fc` p. 79. -/
theorem ra_104_collapse {n m : ℤ} (h : 0 < n * m) :
    IsConj (QuotientGroup.mk ((T ^ n : SL(2, ℤ)) : SL(2, ℝ)) : PSL(2, ℝ))
      (QuotientGroup.mk ((T ^ m : SL(2, ℤ)) : SL(2, ℝ))) := by
  sorry

/-- L:RA-104 · Rem 10.2, (10.4): diag(1,−1) T diag(1,−1) = T⁻¹; the conjugator has det −1.
Locus: B1-PUB.md l. 3330–3333 · pdf `e08954fc` p. 79. -/
theorem ra_104_eq_10_4 :
    !![1, 0; 0, -1] * (↑T : Matrix (Fin 2) (Fin 2) ℤ) * !![1, 0; 0, -1] =
        (↑(T⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) ∧
      !![1, 0; 0, -1] * !![1, 0; 0, -1] = (1 : Matrix (Fin 2) (Fin 2) ℤ) ∧
      Matrix.det (!![1, 0; 0, -1] : Matrix (Fin 2) (Fin 2) ℤ) = -1 := by
  sorry

/-- L:RA-104 · Rem 10.2: in GL(2,ℤ) the conjugation by diag(1,−1) merges n with −n.
Locus: B1-PUB.md l. 3333 · pdf `e08954fc` p. 79. -/
theorem ra_104_merge (n : ℤ) :
    !![1, 0; 0, -1] * (↑(T ^ n) : Matrix (Fin 2) (Fin 2) ℤ) * !![1, 0; 0, -1] =
      (↑(T ^ (-n)) : Matrix (Fin 2) (Fin 2) ℤ) := by
  sorry

/-- L:RA-104 · Cor 10.3: exactly the classes n = 1 and n = −1 are primitive (no element of
the class is a proper power in PSL(2,ℤ)); "primitive" as defined at l. 3338.
Locus: B1-PUB.md l. 3338–3341 · pdf `e08954fc` p. 79. -/
theorem ra_104_primitive :
    {n : ℤ | n ≠ 0 ∧ ∀ x : PSL(2, ℤ), IsConj (QuotientGroup.mk (T ^ n) : PSL(2, ℤ)) x →
        ¬ ∃ y : PSL(2, ℤ), ∃ k : ℕ, 2 ≤ k ∧ y ^ k = x} = {1, -1} := by
  sorry

/-- L:RA-104 · Cor 10.3: every other class is a power of one of these.
Locus: B1-PUB.md l. 3341 · pdf `e08954fc` p. 79. -/
theorem ra_104_power {n : ℤ} (h0 : n ≠ 0) (h1 : n ≠ 1) (h2 : n ≠ -1) :
    ∃ k : ℕ, (QuotientGroup.mk (T ^ n) : PSL(2, ℤ)) = (QuotientGroup.mk T) ^ k ∨
      (QuotientGroup.mk (T ^ n) : PSL(2, ℤ)) = (QuotientGroup.mk T⁻¹) ^ k := by
  sorry

/-- L:RA-113 · §11.5, (11.11): T′ = S T⁻¹ S⁻¹, T T′ and T T′⁻¹ as printed.
Locus: B1-PUB.md l. 3667–3672 · pdf `e08954fc` p. 86. -/
theorem ra_113_eq_11_11 :
    (↑(S * T⁻¹ * S⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 0; 1, 1] ∧
      (↑(T * (S * T⁻¹ * S⁻¹)) : Matrix (Fin 2) (Fin 2) ℤ) = !![2, 1; 1, 1] ∧
      (↑(T * (S * T⁻¹ * S⁻¹)⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![0, 1; -1, 1] := by
  sorry

/-- L:RA-113 · §11.5, after (11.11): "the last two of trace 3 and 1".
Locus: B1-PUB.md l. 3674 · pdf `e08954fc` p. 86. -/
theorem ra_113_traces :
    Matrix.trace (↑(T * (S * T⁻¹ * S⁻¹)) : Matrix (Fin 2) (Fin 2) ℤ) = 3 ∧
      Matrix.trace (↑(T * (S * T⁻¹ * S⁻¹)⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = 1 := by
  sorry

/-- L:RA-113 · §11.5: T′ is a parabolic fixing 0 in the class of T⁻¹; T is a parabolic fixing ∞.
Locus: B1-PUB.md l. 3667–3668, 3674–3675 · pdf `e08954fc` p. 86. -/
theorem ra_113_letters :
    (↑(S * T⁻¹ * S⁻¹) : Matrix (Fin 2) (Fin 2) ℤ).IsParabolic ∧
      Matrix.SpecialLinearGroup.mapGL ℚ (S * T⁻¹ * S⁻¹) • ((0 : ℚ) : OnePoint ℚ) =
        ((0 : ℚ) : OnePoint ℚ) ∧
      (↑T : Matrix (Fin 2) (Fin 2) ℤ).IsParabolic ∧
      Matrix.SpecialLinearGroup.mapGL ℚ T • (OnePoint.infty : OnePoint ℚ) = OnePoint.infty ∧
      IsConj (QuotientGroup.mk T⁻¹ : PSL(2, ℤ)) (QuotientGroup.mk (S * T⁻¹ * S⁻¹)) := by
  sorry

/-- L:RA-113 · §11.5: T T′ is the minimal hyperbolic element — hyperbolic, of least |trace| among
hyperbolics, and every hyperbolic of least |trace| is conjugate to it in PSL(2,ℤ).
Locus: B1-PUB.md l. 3666–3667, 3675–3676 · pdf `e08954fc` p. 86. -/
theorem ra_113_minimal_hyperbolic :
    (↑(T * (S * T⁻¹ * S⁻¹)) : Matrix (Fin 2) (Fin 2) ℤ).IsHyperbolic ∧
      (∀ g : SL(2, ℤ), (g : Matrix (Fin 2) (Fin 2) ℤ).IsHyperbolic →
        |Matrix.trace (↑(T * (S * T⁻¹ * S⁻¹)) : Matrix (Fin 2) (Fin 2) ℤ)| ≤
          |Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ)|) ∧
      ∀ g : SL(2, ℤ), (g : Matrix (Fin 2) (Fin 2) ℤ).IsHyperbolic →
        (∀ h : SL(2, ℤ), (h : Matrix (Fin 2) (Fin 2) ℤ).IsHyperbolic →
          |Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ)| ≤
            |Matrix.trace (h : Matrix (Fin 2) (Fin 2) ℤ)|) →
        IsConj (QuotientGroup.mk (T * (S * T⁻¹ * S⁻¹)) : PSL(2, ℤ)) (QuotientGroup.mk g) := by
  sorry

/-- L:RA-113 · §11.5: T T′⁻¹ is an elliptic element of order 3 (in PSL(2,ℤ)).
Locus: B1-PUB.md l. 3676 · pdf `e08954fc` p. 86. -/
theorem ra_113_elliptic_order_three :
    (↑(T * (S * T⁻¹ * S⁻¹)⁻¹) : Matrix (Fin 2) (Fin 2) ℤ).IsElliptic ∧
      orderOf (QuotientGroup.mk (T * (S * T⁻¹ * S⁻¹)⁻¹) : PSL(2, ℤ)) = 3 := by
  sorry

end RootAtlas.Parabolic
