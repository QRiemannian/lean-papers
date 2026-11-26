import Mathlib

/-!
# Unit RootAtlas.Cyclotomic (`RootAtlas/Cyclotomic`) — statements

Statements of the legs RA-003, RA-009, RA-016, RA-018, RA-095a, RA-096, RA-100 and RA-101a of
the paper *The Root Atlas of the Modular Neighborhood*: (1.4) (§1.3), Proposition 2.2 (§2.1),
Theorem 2.10 (§2.5), Proposition 2.11 and Table 2.8 (§2.5), (9.2)–(9.4) (§9.1), Theorem 9.1
(§9.2), Proposition 9.7 (§9.3) and (9.20) with the table of §9.4. Served source `B1-PUB.md`,
sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (prefix `4467dd95`);
served PDF sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (prefix
`e08954fc`). The statement of each theorem is its spec's §5 text (`specs/RA-<id>.md`), each
signed `V1-GREEN`. Every proof here is `sorry`; the proofs live in
`RootAtlas/Cyclotomic/Solution.lean`.

Conventions across the unit (the specs' conventions, kept exactly):
* λ_q = 2cos(π/q) with q ≥ 3 ((2.1), (9.1)), written `2 * Real.cos (π / q)` with q cast to ℝ.
* ℚ(λ_q) is the intermediate field `ℚ⟮λ_q⟯` of ℝ/ℚ; its degree is `Module.finrank ℚ`; ½φ(2q)
  is stated in ℚ with φ = `Nat.totient`.
* ℚ(ζ₂q) is `ℚ⟮ζ⟯ : IntermediateField ℚ ℂ` for a primitive 2q-th root ζ; ℚ(ζ₂q)⁺ is
  `NumberField.maximalRealSubfield ℚ⟮ζ⟯`, compared with ℚ(λ_q) as one `Subfield ℂ`.
* N(x) is the field norm `Algebra.norm ℚ (AdjoinSimple.gen ℚ x)` of ℚ(x)/ℚ.
* "λ is a unit" reads: λ and λ⁻¹ are both integral over ℤ.
* Φ_q(−1) is `Polynomial.eval (-1) (Polynomial.cyclotomic q R)` with R = ℤ (RA-100) or R = ℚ
  (RA-018, RA-101a, beside the ℚ-valued norm).
* The fundamental unit is ε_D = (u + v√D)/2 > 1 generating the units (x + y√D)/2 with
  x² − Dy² = ±4 up to sign, indexed by the fundamental discriminant D (`IsFundDisc`).
* "One conjugacy class of PSL(2, ℤ)" (RA-095a) reads: some g ∈ SL(2, ℤ) has g⁻¹Ag = ±B.
* Traces of X(1) are taken up to sign, by the positive representative t ≥ 3 (RA-018).
* deg_ℚ x of a real number is `(minpoly ℚ x).natDegree` (RA-009).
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

open IntermediateField Real in
/-- RA-003 — (1.4), first clause: [ℚ(λ_q) : ℚ] = ½ φ(2q) for every q ≥ 3.
L:RA-003. Locus: §1.3, (1.4), `B1-PUB.md` l. 122–129 (display l. 122–123); domain (2.1),
l. 338; Thm 2.10, l. 642–647. PDF prefix `e08954fc`. -/
theorem ra_003_degree (q : ℕ) (hq : 3 ≤ q) :
    (Module.finrank ℚ ℚ⟮(2 * Real.cos (π / q) : ℝ)⟯ : ℚ) = (Nat.totient (2 * q) : ℚ) / 2 := by
  sorry

open IntermediateField Real in
/-- RA-003 — (1.4), second clause: [ℚ(λ_q) : ℚ] = 2 ⇔ q ∈ {4, 5, 6}, for q ≥ 3.
L:RA-003. Locus: §1.3, (1.4), `B1-PUB.md` l. 122–129 (display l. 122–123); domain (2.1),
l. 338; Thm 2.10, l. 642–647. PDF prefix `e08954fc`. -/
theorem ra_003_quadratic_iff (q : ℕ) (hq : 3 ≤ q) :
    Module.finrank ℚ ℚ⟮(2 * Real.cos (π / q) : ℝ)⟯ = 2 ↔ q ∈ ({4, 5, 6} : Finset ℕ) := by
  sorry

/-- RA-009 — Prop 2.2, the agreement clause: on 2 ≤ m ≤ 12, γ(m) = H(m) ⇔ m ∈ {3, 4}.
L:RA-009. Locus: §2.1, Proposition 2.2, `B1-PUB.md` l. 402–413 (statement l. 402–409).
PDF prefix `e08954fc`. -/
theorem ra_009_agree_iff (m : ℕ) (h2 : 2 ≤ m) (h12 : m ≤ 12) :
    fixedGap m = halfProd m ↔ m = 3 ∨ m = 4 := by
  sorry

/-- RA-009 — (2.8): γ(3) = H(3) = √3 and γ(4) = H(4) = √2.
L:RA-009. Locus: §2.1, Proposition 2.2, (2.8), `B1-PUB.md` l. 402–409.
PDF prefix `e08954fc`. -/
theorem ra_009_values :
    fixedGap 3 = Real.sqrt 3 ∧ halfProd 3 = Real.sqrt 3 ∧
      fixedGap 4 = Real.sqrt 2 ∧ halfProd 4 = Real.sqrt 2 := by
  sorry

/-- RA-009 — (2.9): deg_ℚ γ(m) for m = 2, …, 12.
L:RA-009. Locus: §2.1, Proposition 2.2, (2.9), `B1-PUB.md` l. 402–409.
PDF prefix `e08954fc`. -/
theorem ra_009_degrees :
    [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12].map (fun m : ℕ => (minpoly ℚ (fixedGap m)).natDegree) =
      [1, 2, 2, 4, 1, 6, 4, 6, 2, 10, 4] := by
  sorry

/-- RA-009 — "against deg_ℚ H(m) ≤ 2 throughout", on m = 2, …, 12.
L:RA-009. Locus: §2.1, Proposition 2.2, `B1-PUB.md` l. 402–409 (the H clause after (2.9)).
PDF prefix `e08954fc`. -/
theorem ra_009_halfProd_degree (m : ℕ) (h2 : 2 ≤ m) (h12 : m ≤ 12) :
    IsIntegral ℚ (halfProd m) ∧ (minpoly ℚ (halfProd m)).natDegree ≤ 2 := by
  sorry

open Real in
/-- RA-009 — (2.10): γ(5) = 2 sin(π/5) = 1.1755705… of degree 4; H(5) = √5 of degree 2.
L:RA-009. Locus: §2.1, Proposition 2.2, (2.10), `B1-PUB.md` l. 402–409.
PDF prefix `e08954fc`. -/
theorem ra_009_order_five :
    fixedGap 5 = 2 * Real.sin (π / 5) ∧
      (1.1755705 : ℝ) ≤ fixedGap 5 ∧ fixedGap 5 < 1.1755706 ∧
      (minpoly ℚ (fixedGap 5)).natDegree = 4 ∧
      halfProd 5 = Real.sqrt 5 ∧ (minpoly ℚ (halfProd 5)).natDegree = 2 := by
  sorry

open IntermediateField Real in
/-- RA-016 — (2.18): ℚ(λ_q) = ℚ(ζ₂q)⁺ as one subfield of ℂ, for every q ≥ 3.
L:RA-016. Locus: §2.5, Theorem 2.10, (2.18), `B1-PUB.md` l. 636–678 (statement l. 642–655).
PDF prefix `e08954fc`. -/
theorem ra_016_trace_field (q : ℕ) (hq : 3 ≤ q) (ζ : ℂ) (hζ : IsPrimitiveRoot ζ (2 * q)) :
    (NumberField.maximalRealSubfield ℚ⟮ζ⟯).map (algebraMap ℚ⟮ζ⟯ ℂ) =
      (ℚ⟮((2 * Real.cos (π / q) : ℝ) : ℂ)⟯).toSubfield := by
  sorry

open IntermediateField Real in
/-- RA-016 — (2.19): [ℚ(λ_q) : ℚ] = ½ φ(2q), for every q ≥ 3.
L:RA-016. Locus: §2.5, Theorem 2.10, (2.19), `B1-PUB.md` l. 642–655.
PDF prefix `e08954fc`. -/
theorem ra_016_degree (q : ℕ) (hq : 3 ≤ q) :
    (Module.finrank ℚ ℚ⟮(2 * Real.cos (π / q) : ℝ)⟯ : ℚ) = (Nat.totient (2 * q) : ℚ) / 2 := by
  sorry

open IntermediateField Real in
/-- RA-016 — (2.20): [ℚ(λ_q) : ℚ] = 2 ⇔ q ∈ {4, 5, 6}, for every q ≥ 3.
L:RA-016. Locus: §2.5, Theorem 2.10, (2.20), `B1-PUB.md` l. 642–655.
PDF prefix `e08954fc`. -/
theorem ra_016_quadratic_iff (q : ℕ) (hq : 3 ≤ q) :
    Module.finrank ℚ ℚ⟮(2 * Real.cos (π / q) : ℝ)⟯ = 2 ↔ q ∈ ({4, 5, 6} : Finset ℕ) := by
  sorry

open IntermediateField Real in
/-- RA-016 — (2.22): the degrees [ℚ(λ_q) : ℚ] at q = 3, …, 12.
L:RA-016. Locus: §2.5, Theorem 2.10, Verification, (2.22), `B1-PUB.md` l. 674–678.
PDF prefix `e08954fc`. -/
theorem ra_016_degree_list :
    [3, 4, 5, 6, 7, 8, 9, 10, 11, 12].map
        (fun q : ℕ => Module.finrank ℚ ℚ⟮(2 * Real.cos (π / q) : ℝ)⟯) =
      [1, 2, 2, 2, 3, 4, 3, 4, 5, 4] := by
  sorry

open Real in
/-- RA-018 — Table 2.8, λ_q column: λ₄ = √2, λ₅ = φ, λ₆ = √3.
L:RA-018. Locus: §2.5, Proposition 2.11, Table 2.8, `B1-PUB.md` l. 680–695.
PDF prefix `e08954fc`. -/
theorem ra_018_parameters :
    2 * Real.cos (π / 4) = Real.sqrt 2 ∧ 2 * Real.cos (π / 5) = Real.goldenRatio ∧
      2 * Real.cos (π / 6) = Real.sqrt 3 := by
  sorry

open IntermediateField Real in
/-- RA-018 — Table 2.8, trace field column: ℚ(√2), ℚ(√5), ℚ(√3).
L:RA-018. Locus: §2.5, Proposition 2.11, Table 2.8, `B1-PUB.md` l. 680–695.
PDF prefix `e08954fc`. -/
theorem ra_018_trace_fields :
    ℚ⟮(2 * Real.cos (π / 4) : ℝ)⟯ = ℚ⟮Real.sqrt 2⟯ ∧
      ℚ⟮(2 * Real.cos (π / 5) : ℝ)⟯ = ℚ⟮Real.sqrt 5⟯ ∧
      ℚ⟮(2 * Real.cos (π / 6) : ℝ)⟯ = ℚ⟮Real.sqrt 3⟯ := by
  sorry

open IntermediateField Real in
/-- RA-018 — Table 2.8, field disc. column: 8, 5, 12 (D fundamental, ℚ(λ_q) = ℚ(√D)).
L:RA-018. Locus: §2.5, Proposition 2.11, Table 2.8, `B1-PUB.md` l. 680–695; indexing
l. 286–287. PDF prefix `e08954fc`. -/
theorem ra_018_field_discs :
    (IsFundDisc 8 ∧ ℚ⟮(2 * Real.cos (π / 4) : ℝ)⟯ = ℚ⟮Real.sqrt 8⟯) ∧
      (IsFundDisc 5 ∧ ℚ⟮(2 * Real.cos (π / 5) : ℝ)⟯ = ℚ⟮Real.sqrt 5⟯) ∧
      (IsFundDisc 12 ∧ ℚ⟮(2 * Real.cos (π / 6) : ℝ)⟯ = ℚ⟮Real.sqrt 12⟯) := by
  sorry

open scoped MatrixGroups in
/-- RA-018 — Table 2.8, disc 8: X(1) traces t ≤ 40 are 6 (f = 2) and 34 (f = 12).
L:RA-018. Locus: §2.5, Proposition 2.11, Table 2.8, `B1-PUB.md` l. 680–695; (2.4),
l. 363–367. PDF prefix `e08954fc`. -/
theorem ra_018_traces_disc8 :
    (∀ tf ∈ [((6 : ℤ), (2 : ℤ)), (34, 12)],
      (∃ A : SL(2, ℤ), Matrix.trace (A : Matrix (Fin 2) (Fin 2) ℤ) = tf.1) ∧
        tf.1 ^ 2 - 4 = tf.2 ^ 2 * 8) ∧
      ∀ t : ℤ, 3 ≤ t → t ≤ 40 → (∃ f : ℤ, t ^ 2 - 4 = f ^ 2 * 8) → t = 6 ∨ t = 34 := by
  sorry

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
  sorry

open scoped MatrixGroups in
/-- RA-018 — Table 2.8, disc 12: X(1) traces t ≤ 40 are 4 (f = 1) and 14 (f = 4).
L:RA-018. Locus: §2.5, Proposition 2.11, Table 2.8, `B1-PUB.md` l. 680–695; (2.4),
l. 363–367. PDF prefix `e08954fc`. -/
theorem ra_018_traces_disc12 :
    (∀ tf ∈ [((4 : ℤ), (1 : ℤ)), (14, 4)],
      (∃ A : SL(2, ℤ), Matrix.trace (A : Matrix (Fin 2) (Fin 2) ℤ) = tf.1) ∧
        tf.1 ^ 2 - 4 = tf.2 ^ 2 * 12) ∧
      ∀ t : ℤ, 3 ≤ t → t ≤ 40 → (∃ f : ℤ, t ^ 2 - 4 = f ^ 2 * 12) → t = 4 ∨ t = 14 := by
  sorry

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
  sorry

open IntermediateField Real in
/-- RA-018 — Table 2.8: N(λ₄) = −2, N(λ₅) = −1, N(λ₆) = −3 (field norm of ℚ(λ_q)/ℚ).
L:RA-018. Locus: §2.5, Proposition 2.11, Table 2.8, `B1-PUB.md` l. 680–695.
PDF prefix `e08954fc`. -/
theorem ra_018_norms :
    Algebra.norm ℚ (AdjoinSimple.gen ℚ (2 * Real.cos (π / 4))) = -2 ∧
      Algebra.norm ℚ (AdjoinSimple.gen ℚ (2 * Real.cos (π / 5))) = -1 ∧
      Algebra.norm ℚ (AdjoinSimple.gen ℚ (2 * Real.cos (π / 6))) = -3 := by
  sorry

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
  sorry

open Real in
/-- RA-095a — (9.2): λ₅ = 2cos(π/5) = ½(1 + √5) = φ.
L:RA-095a. Locus: §9.1, (9.2), `B1-PUB.md` l. 3010. PDF prefix `e08954fc`. -/
theorem ra_095a_lambda5 :
    2 * Real.cos (π / 5) = (1 + Real.sqrt 5) / 2 ∧ (1 + Real.sqrt 5) / 2 = Real.goldenRatio := by
  sorry

/-- RA-095a — (9.3): det T = det A = 1 and T⁻¹AT = (1 1; 1 2), as printed.
L:RA-095a. Locus: §9.1, (9.3), `B1-PUB.md` l. 3022–3024. PDF prefix `e08954fc`. -/
theorem ra_095a_matrices :
    (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℤ).det = 1 ∧
      (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ).det = 1 ∧
      (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℤ)⁻¹ * !![2, 1; 1, 1] * !![1, 1; 0, 1] =
        !![1, 1; 1, 2] := by
  sorry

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
  sorry

/-- RA-095a — both have trace 3.
L:RA-095a. Locus: §9.1, the class/trace sentence after (9.3), `B1-PUB.md` l. 3026–3027.
PDF prefix `e08954fc`. -/
theorem ra_095a_traces :
    Matrix.trace (!![2, 1; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ) = 3 ∧
      Matrix.trace (!![1, 1; 1, 2] : Matrix (Fin 2) (Fin 2) ℤ) = 3 := by
  sorry

/-- RA-095a — (9.4): fixed points c z² + (d − a) z − b = 0 of A = (2 1; 1 1) and of
T⁻¹AT = (1 1; 1 2), respectively.
L:RA-095a. Locus: §9.1, (9.4), `B1-PUB.md` l. 3029–3030. PDF prefix `e08954fc`. -/
theorem ra_095a_fixed_points :
    {z : ℝ | (1 : ℝ) * z ^ 2 + ((1 : ℝ) - 2) * z - 1 = 0} =
        {Real.goldenRatio, -Real.goldenRatio⁻¹} ∧
      {z : ℝ | (1 : ℝ) * z ^ 2 + ((2 : ℝ) - 1) * z - 1 = 0} =
        {(-1 + Real.sqrt 5) / 2, (-1 - Real.sqrt 5) / 2} := by
  sorry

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
  sorry

open Real in
/-- RA-100 — Prop 9.7, first equivalence: λ_q is a unit ⇔ |Φ_q(−1)| = 1 (q ≥ 3).
L:RA-100. Locus: §9.3, Proposition 9.7, `B1-PUB.md` l. 3176–3190 (statement l. 3178–3184).
PDF prefix `e08954fc`. -/
theorem ra_100_unit_iff (q : ℕ) (hq : 3 ≤ q) :
    (IsIntegral ℤ (2 * Real.cos (π / q)) ∧ IsIntegral ℤ (2 * Real.cos (π / q))⁻¹) ↔
      |Polynomial.eval (-1) (Polynomial.cyclotomic q ℤ)| = 1 := by
  sorry

/-- RA-100 — Prop 9.7, second equivalence: |Φ_q(−1)| = 1 ⇔ q is not 2p^k (q ≥ 3).
L:RA-100. Locus: §9.3, Proposition 9.7, `B1-PUB.md` l. 3178–3184. PDF prefix `e08954fc`. -/
theorem ra_100_phi_iff (q : ℕ) (hq : 3 ≤ q) :
    |Polynomial.eval (-1) (Polynomial.cyclotomic q ℤ)| = 1 ↔
      ¬ ∃ p k : ℕ, p.Prime ∧ 1 ≤ k ∧ q = 2 * p ^ k := by
  sorry

/-- RA-100 — (9.18), first case: |Φ_q(−1)| = p when q = 2p^k, p prime, k ≥ 1.
L:RA-100. Locus: §9.3, Proposition 9.7, (9.18), `B1-PUB.md` l. 3178–3184.
PDF prefix `e08954fc`. -/
theorem ra_100_value_two_prime_pow (q p k : ℕ) (hq : 3 ≤ q) (hp : p.Prime) (hk : 1 ≤ k)
    (hqpk : q = 2 * p ^ k) :
    |Polynomial.eval (-1) (Polynomial.cyclotomic q ℤ)| = p := by
  sorry

/-- RA-100 — (9.18), second case: |Φ_q(−1)| = 1 otherwise.
L:RA-100. Locus: §9.3, Proposition 9.7, (9.18), `B1-PUB.md` l. 3178–3184.
PDF prefix `e08954fc`. -/
theorem ra_100_value_other (q : ℕ) (hq : 3 ≤ q)
    (h : ¬ ∃ p k : ℕ, p.Prime ∧ 1 ≤ k ∧ q = 2 * p ^ k) :
    |Polynomial.eval (-1) (Polynomial.cyclotomic q ℤ)| = 1 := by
  sorry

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
  sorry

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
  sorry

open IntermediateField Real in
/-- RA-101a — (9.20): {q ≥ 3 : deg_ℚ ℚ(λ_q) = 2} = {4, 5, 6}.
L:RA-101a. Locus: §9.4, (9.20), `B1-PUB.md` l. 3197. PDF prefix `e08954fc`. -/
theorem ra_101a_quadratic_set :
    {q : ℕ | 3 ≤ q ∧ Module.finrank ℚ ℚ⟮(2 * Real.cos (π / q) : ℝ)⟯ = 2} = {4, 5, 6} := by
  sorry

open Real in
/-- RA-101a — the λ_q row.
L:RA-101a. Locus: §9.4, the table, `B1-PUB.md` l. 3204–3206. PDF prefix `e08954fc`. -/
theorem ra_101a_parameters :
    2 * Real.cos (π / 4) = Real.sqrt 2 ∧ 2 * Real.cos (π / 5) = Real.goldenRatio ∧
      2 * Real.cos (π / 6) = Real.sqrt 3 := by
  sorry

open Polynomial Real in
/-- RA-101a — the minimal polynomial row: x² − 2, x² − x − 1, x² − 3.
L:RA-101a. Locus: §9.4, the table, `B1-PUB.md` l. 3204–3213. PDF prefix `e08954fc`. -/
theorem ra_101a_minpolys :
    minpoly ℚ (2 * Real.cos (π / 4)) = X ^ 2 - 2 ∧
      minpoly ℚ (2 * Real.cos (π / 5)) = X ^ 2 - X - 1 ∧
      minpoly ℚ (2 * Real.cos (π / 6)) = X ^ 2 - 3 := by
  sorry

open IntermediateField Real in
/-- RA-101a — the trace field row: ℚ(√2), ℚ(√5), ℚ(√3).
L:RA-101a. Locus: §9.4, the table, `B1-PUB.md` l. 3204–3213. PDF prefix `e08954fc`. -/
theorem ra_101a_trace_fields :
    ℚ⟮(2 * Real.cos (π / 4) : ℝ)⟯ = ℚ⟮Real.sqrt 2⟯ ∧
      ℚ⟮(2 * Real.cos (π / 5) : ℝ)⟯ = ℚ⟮Real.sqrt 5⟯ ∧
      ℚ⟮(2 * Real.cos (π / 6) : ℝ)⟯ = ℚ⟮Real.sqrt 3⟯ := by
  sorry

open IntermediateField Real in
/-- RA-101a — the field discriminant row: 8, 5, 12.
L:RA-101a. Locus: §9.4, the table, `B1-PUB.md` l. 3204–3213; indexing l. 286–287.
PDF prefix `e08954fc`. -/
theorem ra_101a_field_discs :
    (IsFundDisc 8 ∧ ℚ⟮(2 * Real.cos (π / 4) : ℝ)⟯ = ℚ⟮Real.sqrt 8⟯) ∧
      (IsFundDisc 5 ∧ ℚ⟮(2 * Real.cos (π / 5) : ℝ)⟯ = ℚ⟮Real.sqrt 5⟯) ∧
      (IsFundDisc 12 ∧ ℚ⟮(2 * Real.cos (π / 6) : ℝ)⟯ = ℚ⟮Real.sqrt 12⟯) := by
  sorry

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
  sorry

open Real in
/-- RA-101a — the unit row: λ₄ no, λ₅ yes, λ₆ no (a unit: λ and λ⁻¹ algebraic integers).
L:RA-101a. Locus: §9.4, the table, `B1-PUB.md` l. 3204–3213. PDF prefix `e08954fc`. -/
theorem ra_101a_units :
    ¬ (IsIntegral ℤ (2 * Real.cos (π / 4)) ∧ IsIntegral ℤ (2 * Real.cos (π / 4))⁻¹) ∧
      (IsIntegral ℤ (2 * Real.cos (π / 5)) ∧ IsIntegral ℤ (2 * Real.cos (π / 5))⁻¹) ∧
      ¬ (IsIntegral ℤ (2 * Real.cos (π / 6)) ∧ IsIntegral ℤ (2 * Real.cos (π / 6))⁻¹) := by
  sorry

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
  sorry

open Real in
/-- RA-101a — the λ_q² ∈ ℚ row: λ₄² = 2 and λ₆² = 3 rational; λ₅² = φ + 1 irrational.
L:RA-101a. Locus: §9.4, the table, `B1-PUB.md` l. 3204–3213. PDF prefix `e08954fc`. -/
theorem ra_101a_squares :
    (2 * Real.cos (π / 4)) ^ 2 = 2 ∧
      ((2 * Real.cos (π / 5)) ^ 2 = Real.goldenRatio + 1 ∧
        Irrational ((2 * Real.cos (π / 5)) ^ 2)) ∧
      (2 * Real.cos (π / 6)) ^ 2 = 3 := by
  sorry

end RootAtlas.Cyclotomic
