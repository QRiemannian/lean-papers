import Mathlib

/-!
# Unit RA-Reduction (`RootAtlas/Reduction`) — statements

Statements of the legs L:RA-105a and L:RA-105b of the paper *The Root Atlas of the Modular
Neighborhood* (§10.2, Primitivity, and what remains): Theorem 10.5 (finiteness under the
primitivity filter, B1-PUB.md l. 3353–3358) and the power-trace recursion (10.5) of the paragraph
after it (l. 3363–3368). Served source `B1-PUB.md`, sha256 prefix `4467dd95`; served PDF sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (prefix `e08954fc`). The
statement of each theorem is its spec's §5 text (`specs/RA-105a.md`, `specs/RA-105b.md`, each
signed `V1-GREEN`); every proof here is `sorry`. This unit is proved beyond the agreed scope.

Conventions across the unit (the specs' convention, kept exactly):
* PSL(2, ℤ) is mathlib's `Matrix.ProjectiveSpecialLinearGroup (Fin 2) ℤ` (notation
  `PSL(2, ℤ)`), the quotient of SL(2, ℤ) by its centre {±I}; an element's image is written with
  `QuotientGroup.mk`, and the classes of X(1) are mathlib's `ConjClasses` of PSL(2, ℤ).
* A class's trace value is the trace of a determinant-one lift, read up to sign: a class is at
  trace value `t` when some lift `g : SL(2, ℤ)` of one of its elements has trace `t` or `-t`.
  Every `t : ℕ` is quantified (the elliptic values 0, 1 and the parabolic value 2 included);
  hyperbolic means `3 ≤ t`.
* "Primitive" (l. 3338) is the page's word for word: no element `x` of the class equals `y ^ k`
  for another element `y ≠ x` and an exponent `k : ℕ` with `2 ≤ k`.
* The identity (10.5) is stated on SL(2, ℤ) with signs as printed; the PSL reading (trace up to
  sign) follows from it and is not stated. The criterion (10.6) is carried by no leg.
* Integral binary quadratic forms are coefficient triples (A, B, C) of A x² + B x y + C y² with
  discriminant B² − 4AC; equivalence is proper (SL(2, ℤ)) equivalence. The cited finiteness of
  form classes is stated (as `ra_105b_form_classes_finite`) at the discriminant t² − 4 of a
  hyperbolic trace, every content included.
* Every finiteness is a conclusion; no statement assumes a bound, a finite set of
  representatives, or a `Finite`/`Fintype` instance.

Six definitions are introduced, in one block above the theorems: `powTrace` (RA-105a) and
`classesOfTrace`, `primitiveClassesOfTrace`, `formEval`, `formDisc`, `FormEquiv` (RA-105b).
-/

open scoped MatrixGroups

namespace RootAtlas.Reduction

/-- L:RA-105a · (10.5): x₀ = 2, x₁ = s, x_k = s·x_{k−1} − x_{k−2} (k ≥ 2); `powTrace s k` is
p_k(s) = x_k. Locus: B1-PUB.md l. 3363–3366 · pdf `e08954fc` p. 80. -/
def powTrace (s : ℤ) : ℕ → ℤ
  | 0 => 2
  | 1 => s
  | k + 2 => s * powTrace s (k + 1) - powTrace s k

/-- L:RA-105b · The classes of PSL(2, ℤ) at trace value t: some determinant-one lift has trace t
or −t. Loci: B1-PUB.md l. 27–28 (X(1), its classes, their traces), l. 446–448 (t ≥ 0) ·
pdf `e08954fc`. -/
def classesOfTrace (t : ℕ) : Set (ConjClasses PSL(2, ℤ)) :=
  {c | ∃ g : SL(2, ℤ), ConjClasses.mk (QuotientGroup.mk g : PSL(2, ℤ)) = c ∧
    (Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ) = t ∨
      Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ) = -t)}

/-- L:RA-105b · The primitive classes at trace value t: no element of the class is a proper
power (exponent k ≥ 2) of another element. Locus: B1-PUB.md l. 3338, l. 3351 ·
pdf `e08954fc` p. 79. -/
def primitiveClassesOfTrace (t : ℕ) : Set (ConjClasses PSL(2, ℤ)) :=
  {c | c ∈ classesOfTrace t ∧ ∀ x : PSL(2, ℤ), ConjClasses.mk x = c →
    ¬ ∃ y : PSL(2, ℤ), y ≠ x ∧ ∃ k : ℕ, 2 ≤ k ∧ y ^ k = x}

/-- L:RA-105b · The integral binary quadratic form A x² + B x y + C y², written as the triple
(A, B, C). Loci: B1-PUB.md l. 743–750 (§3.1, the form (3.3) of discriminant t² − 4),
l. 3356–3357 · pdf `e08954fc`. -/
def formEval (f : ℤ × ℤ × ℤ) (x y : ℤ) : ℤ :=
  f.1 * x ^ 2 + f.2.1 * x * y + f.2.2 * y ^ 2

/-- L:RA-105b · The discriminant B² − 4AC of the form (A, B, C). Locus: B1-PUB.md l. 748 ·
pdf `e08954fc`. -/
def formDisc (f : ℤ × ℤ × ℤ) : ℤ :=
  f.2.1 ^ 2 - 4 * f.1 * f.2.2

/-- L:RA-105b · Proper (SL(2, ℤ)) equivalence: f' is f after the substitution (x, y) ↦ γ (x, y).
Locus: B1-PUB.md l. 3356 (classes of binary quadratic forms), l. 748–749 · pdf `e08954fc`. -/
def FormEquiv (f f' : ℤ × ℤ × ℤ) : Prop :=
  ∃ γ : SL(2, ℤ), ∀ x y : ℤ,
    formEval f' x y = formEval f (γ 0 0 * x + γ 0 1 * y) (γ 1 0 * x + γ 1 1 * y)

/-- L:RA-105a · Thm 10.5, (10.5): the trace of the k-th power of an element of trace s is p_k(s).
Locus: B1-PUB.md l. 3363–3366 · pdf `e08954fc` p. 80. -/
theorem ra_105a_trace_pow (g : SL(2, ℤ)) (k : ℕ) :
    Matrix.trace ((g ^ k : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) =
      powTrace (Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℤ)) k := by
  sorry

/-- L:RA-105b · Thm 10.5: every trace value carries finitely many primitive classes.
Locus: B1-PUB.md l. 3353–3354 · pdf `e08954fc` p. 79. -/
theorem ra_105b_finite (t : ℕ) : (primitiveClassesOfTrace t).Finite := by
  sorry

/-- L:RA-105b · Thm 10.5: at the parabolic value t = 2 the primitive count is 2.
Locus: B1-PUB.md l. 3354–3355 · pdf `e08954fc` p. 79. -/
theorem ra_105b_count_two : (primitiveClassesOfTrace 2).ncard = 2 := by
  sorry

/-- L:RA-105b · Thm 10.5: the classes of binary quadratic forms of the discriminant t² − 4 of a
hyperbolic trace are finitely many (the cited clause, built here).
Locus: B1-PUB.md l. 3356–3357 · pdf `e08954fc` p. 79. -/
theorem ra_105b_form_classes_finite (t : ℕ) (ht : 3 ≤ t) :
    ∃ F : Finset (ℤ × ℤ × ℤ), ∀ f : ℤ × ℤ × ℤ, formDisc f = (t : ℤ) ^ 2 - 4 →
      ∃ f' ∈ F, FormEquiv f f' := by
  sorry

/-- L:RA-105b · Thm 10.5: at every hyperbolic trace the total class count is finite.
Locus: B1-PUB.md l. 3355–3356 · pdf `e08954fc` p. 79. -/
theorem ra_105b_total_finite (t : ℕ) (ht : 3 ≤ t) : (classesOfTrace t).Finite := by
  sorry

/-- L:RA-105b · Thm 10.5: at every hyperbolic trace the primitive count is bounded above by the
total class count. Locus: B1-PUB.md l. 3357–3358 · pdf `e08954fc` p. 79. -/
theorem ra_105b_le_total (t : ℕ) (ht : 3 ≤ t) :
    (primitiveClassesOfTrace t).ncard ≤ (classesOfTrace t).ncard := by
  sorry

end RootAtlas.Reduction
