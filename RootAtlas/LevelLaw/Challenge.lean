import Mathlib

/-!
# Unit RootAtlas.LevelLaw (`RootAtlas/LevelLaw`) — statements

Statements of the legs RA-022, RA-030, RA-033, RA-059, RA-060 and RA-068 of the paper *The Root
Atlas of the Modular Neighborhood*: Theorem 3.3 (the level law, §3.2), Remark 3.10 (§3.4),
Proposition 3.13 (the degree dichotomy, §3.5), Proposition 6.2 and Remark 6.3 (§6.1) and
Remark 6.11 (§6.4). Served source `B1-PUB.md`, sha256
`4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (prefix `4467dd95`); served
PDF sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (prefix
`e08954fc`). The statement of each theorem is its spec's text (`specs/RA-<id>.md`, §5, or the
`## M-2 revision` section for `ra_030_kernel_minimal` and `ra_059_conductor`), each signed
`V1-GREEN`. Every proof here is `sorry`; the proofs live in `RootAtlas/LevelLaw/Solution.lean`.

Conventions across the unit (the specs' sign convention, kept exactly):
* The floor element N of (3.5) is the real matrix (1/√p)[[np, −1],[p, 0]] itself, the
  positive-trace representative of its PSL(2, ℝ) class; λ_N is its larger eigenvalue (> 1).
* The fundamental unit is ε_D = (u + v√D)/2 > 1, generating the units (x + y√D)/2 with
  x² − Dy² = ±4 up to sign; norm −1 reads u² − Dv² = −4, as the print reads it at (3.15).
* Integer matrices of determinant 1 stand for their PSL(2, ℤ) classes by the representative of
  positive trace.
-/

namespace RootAtlas.LevelLaw

/-- Fundamental discriminant (positive form), restated from `ms13IsFundDisc`
(`lean-papers/ModularSurface/Now/Solution.lean:387`), body byte-identical.
Defining locus: "a fundamental discriminant", Theorem 3.3, `B1-PUB.md` l. 787 (and l. 1874). -/
def IsFundDisc (D : ℕ) : Prop :=
  (D ≡ 1 [MOD 4] ∧ Squarefree D) ∨
  (∃ m : ℕ, D = 4 * m ∧ (m ≡ 2 [MOD 4] ∨ m ≡ 3 [MOD 4]) ∧ Squarefree m)

/-- (x + y√D)/2 has norm ±1: x² − D y² = ±4 (the form of (3.9), (3.15)).
Defining locus: (3.9) and (3.15), `B1-PUB.md` l. 789, l. 803–805. -/
def IsUnitPair (D : ℕ) (x y : ℤ) : Prop :=
  x ^ 2 - (D : ℤ) * y ^ 2 = 4 ∨ x ^ 2 - (D : ℤ) * y ^ 2 = -4

/-- ε = (u + v√D)/2 is the fundamental unit: a unit > 1 generating the units up to sign.
Defining locus: "whose fundamental unit", Theorem 3.3, `B1-PUB.md` l. 787–788. -/
def IsFundUnit (D : ℕ) (u v : ℤ) : Prop :=
  IsUnitPair D u v ∧ 1 < ((u : ℝ) + v * Real.sqrt D) / 2 ∧
    ∀ x y : ℤ, IsUnitPair D x y → ∃ k : ℤ,
      ((x : ℝ) + y * Real.sqrt D) / 2 = (((u : ℝ) + v * Real.sqrt D) / 2) ^ k ∨
      ((x : ℝ) + y * Real.sqrt D) / 2 = -(((u : ℝ) + v * Real.sqrt D) / 2) ^ k

/-- The floor element N = Tⁿ w_p of (3.5), as a real matrix.
Defining locus: Proposition 3.1, (3.5), `B1-PUB.md` l. 755–756. -/
noncomputable def floorN (p n : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
  (Real.sqrt p)⁻¹ • !![(n : ℝ) * p, -1; (p : ℝ), 0]

/-- μ is the larger eigenvalue of M: an eigenvalue, and no eigenvalue of M exceeds it.
Defining locus: "λ_N its larger eigenvalue", Proposition 3.13, `B1-PUB.md` l. 1094–1095. -/
def IsLargerEigenvalue (M : Matrix (Fin 2) (Fin 2) ℝ) (μ : ℝ) : Prop :=
  Module.End.HasEigenvalue (Matrix.toLin' M) μ ∧
    ∀ ν : ℝ, Module.End.HasEigenvalue (Matrix.toLin' M) ν → ν ≤ μ

/-- RA-022 (beyond the print, F17) — Thm 3.3 for every solution (u, v) in ℕ of u² − Dv² = −4.
Locus: §3.2, Theorem 3.3, (3.8)–(3.14), `B1-PUB.md` l. 780–833 (statement l. 787–799); with
Prop 3.1 (3.4)–(3.5), l. 752–764, and Prop 3.13, l. 1094–1095. PDF prefix `e08954fc`. -/
theorem ra_022_level_law_general (D : ℕ) (hD : IsFundDisc D) (hD1 : 1 < D) (u v : ℕ)
    (huv : (u : ℤ) ^ 2 - D * v ^ 2 = -4) :
    let ε : ℝ := (u + v * Real.sqrt D) / 2
    let ε' : ℝ := (u - v * Real.sqrt D) / 2
    ∃ t p n : ℕ, t = u ^ 2 + 2 ∧ ε ^ 2 + ε' ^ 2 = t ∧
      t + 2 = u ^ 2 + 4 ∧ u ^ 2 + 4 = v ^ 2 * D ∧
      Squarefree p ∧ (∃ s : ℕ, D = p * s ^ 2 ∧ n = v * s) ∧ t + 2 = p * n ^ 2 ∧
      (∀ p' n' : ℕ, Squarefree p' → t + 2 = p' * n' ^ 2 → p' = p ∧ n' = n) ∧
      (n : ℝ) = v * Real.sqrt ((D : ℝ) / p) ∧
      IsLargerEigenvalue (floorN p n) ε := by
  sorry

/-- RA-022 — Thm 3.3 as printed: the fundamental unit ε_D of norm −1.
Locus: §3.2, Theorem 3.3, (3.8)–(3.14), `B1-PUB.md` l. 780–833 (statement l. 787–799); with
Prop 3.1 (3.4)–(3.5), l. 752–764, and Prop 3.13, l. 1094–1095. PDF prefix `e08954fc`. -/
theorem ra_022_level_law (D : ℕ) (hD : IsFundDisc D) (hD1 : 1 < D) (u v : ℤ)
    (hε : IsFundUnit D u v) (hN : u ^ 2 - D * v ^ 2 = -4) :
    let ε : ℝ := (u + v * Real.sqrt D) / 2
    let ε' : ℝ := (u - v * Real.sqrt D) / 2
    ∃ t p n : ℕ, (t : ℤ) = u ^ 2 + 2 ∧ ε ^ 2 + ε' ^ 2 = t ∧
      (t : ℤ) + 2 = u ^ 2 + 4 ∧ u ^ 2 + 4 = v ^ 2 * D ∧
      Squarefree p ∧ (∃ s : ℕ, D = p * s ^ 2 ∧ (n : ℤ) = v * s) ∧ t + 2 = p * n ^ 2 ∧
      (∀ p' n' : ℕ, Squarefree p' → t + 2 = p' * n' ^ 2 → p' = p ∧ n' = n) ∧
      (n : ℝ) = v * Real.sqrt ((D : ℝ) / p) ∧
      IsLargerEigenvalue (floorN p n) ε := by
  sorry

/-- RA-030 (a) — Rem 3.10, `B1-PUB.md` l. 1027–1036: the squarefree part p of t + 2 is the
minimal admissible level of the trace equation (3.37) — p is an admissible level, and p ≤ Q
for every admissible level Q.
Locus: §3.4, Remark 3.10, l. 1027–1036; the trace equation (3.37), l. 990–994; (3.4),
l. 753–754. PDF prefix `e08954fc`. -/
theorem ra_030_kernel_minimal (t p n₀ : ℕ) (ht : 3 ≤ t) (hp : Squarefree p)
    (h₀ : t + 2 = p * n₀ ^ 2) :
    (0 < p ∧ 0 < n₀ ∧ p * n₀ ^ 2 = t + 2) ∧
      ∀ Q n : ℕ, 0 < Q → 0 < n → Q * n ^ 2 = t + 2 → p ≤ Q := by
  sorry

/-- RA-030 (b) — Rem 3.10: the kernel level is "not the only" admissible level.
Locus: §3.4, Remark 3.10, `B1-PUB.md` l. 1027–1036; (3.37), l. 990–994; the witness of
Prop 3.9, l. 998–1000. PDF prefix `e08954fc`. -/
theorem ra_030_not_only :
    ∃ t p n₀ Q n : ℕ, 3 ≤ t ∧ Squarefree p ∧ t + 2 = p * n₀ ^ 2 ∧
      0 < Q ∧ 0 < n ∧ Q * n ^ 2 = t + 2 ∧ Q ≠ p := by
  sorry

/-- RA-033 — Prop 3.13 (3.46)–(3.47) and the degree dichotomy, at every trace t ≥ 3.
Locus: §3.5, Proposition 3.13, (3.46)–(3.47), `B1-PUB.md` l. 1089–1111 (statement
l. 1094–1105); N from Prop 3.1 (3.4)–(3.5), l. 752–756. PDF prefix `e08954fc`. -/
theorem ra_033_degree_dichotomy (t p n : ℕ) (ht : 3 ≤ t) (hp : Squarefree p)
    (htpn : t + 2 = p * n ^ 2) :
    ∃ μ : ℝ, IsLargerEigenvalue (floorN p n) μ ∧
      μ + μ⁻¹ = Real.sqrt (t + 2) ∧ μ - μ⁻¹ = Real.sqrt (t - 2) ∧
      IntermediateField.adjoin ℚ ({Real.sqrt (t + 2), Real.sqrt (t - 2)} : Set ℝ) ≤
        IntermediateField.adjoin ℚ ({μ} : Set ℝ) ∧
      (Module.finrank ℚ (IntermediateField.adjoin ℚ ({μ} : Set ℝ)) = 2 ↔
        IsSquare (t + 2) ∨ IsSquare (t - 2)) ∧
      (¬ IsSquare (t + 2) → ¬ IsSquare (t - 2) →
        Module.finrank ℚ (IntermediateField.adjoin ℚ ({μ} : Set ℝ)) = 4) := by
  sorry

/-- RA-033 — Prop 3.13, the two quadratic families: norm −1 (λ_N = ε_D) and p = 1.
Locus: §3.5, Proposition 3.13, `B1-PUB.md` l. 1094–1105; Rem 3.2, l. 771–774; Thm 3.3,
l. 787–799. PDF prefix `e08954fc`. -/
theorem ra_033_families :
    (∀ D : ℕ, IsFundDisc D → 1 < D → ∀ u v : ℤ, IsFundUnit D u v →
      u ^ 2 - D * v ^ 2 = -4 → ∀ t p n : ℕ, (t : ℤ) = u ^ 2 + 2 → Squarefree p →
      t + 2 = p * n ^ 2 → (t : ℤ) - 2 = u ^ 2 ∧
        ∃ μ : ℝ, IsLargerEigenvalue (floorN p n) μ ∧ μ = (u + v * Real.sqrt D) / 2 ∧
          Module.finrank ℚ (IntermediateField.adjoin ℚ ({μ} : Set ℝ)) = 2) ∧
    (∀ t n : ℕ, 3 ≤ t → t + 2 = n ^ 2 →
      ∃ μ : ℝ, IsLargerEigenvalue (floorN 1 n) μ ∧
        Module.finrank ℚ (IntermediateField.adjoin ℚ ({μ} : Set ℝ)) = 2 ∧
        μ ∈ IntermediateField.adjoin ℚ ({Real.sqrt ((t : ℝ) ^ 2 - 4)} : Set ℝ)) := by
  sorry

/-- RA-033 — Prop 3.13, the eight norm +1 discriminants: degree 4 and λ_N = √ε_D at t = Tr ε_D.
Locus: §3.5, Proposition 3.13, `B1-PUB.md` l. 1094–1105, the list at l. 1109–1111 (which the
statement names as its enumeration). PDF prefix `e08954fc`. -/
theorem ra_033_eight :
    ∀ D ∈ ({12, 21, 24, 28, 33, 44, 56, 57} : Finset ℕ), IsFundDisc D ∧
      ∃ u v : ℤ, IsFundUnit D u v ∧ u ^ 2 - D * v ^ 2 = 4 ∧
        ∃ t p n : ℕ, (t : ℤ) = u ∧ 3 ≤ t ∧ Squarefree p ∧ t + 2 = p * n ^ 2 ∧
          ∃ μ : ℝ, IsLargerEigenvalue (floorN p n) μ ∧
            Module.finrank ℚ (IntermediateField.adjoin ℚ ({μ} : Set ℝ)) = 4 ∧
            μ = Real.sqrt (((u : ℝ) + v * Real.sqrt D) / 2) := by
  sorry

/-- RA-059 — Prop 6.2 (6.8)–(6.10): the conductor at t = 6; the order of discriminant 32 is
O₃₂ = ℤ[2√2] = ℤ + 2ℤ[√2] inside ℤ[√2]. An order of ℚ(√2) is ℤ[ω], ω ∈ ℤ[√2] \ ℤ, and its
discriminant is B² − 4C for the monic ω² + Bω + C = 0 (= (ω − ω′)²): 2√2 has discriminant 32,
and every ω of discriminant 32 generates ℤ[2√2].
Locus: §6.1, Proposition 6.2, (6.8)–(6.10), `B1-PUB.md` l. 1870–1897 (statement
l. 1872–1881). PDF prefix `e08954fc`. -/
theorem ra_059_conductor :
    (6 : ℤ) ^ 2 - 4 = 32 ∧ (32 : ℤ) = 2 ^ 2 * 8 ∧ IsFundDisc 8 ∧
    (∀ f D₀ : ℕ, IsFundDisc D₀ → 32 = f ^ 2 * D₀ → f = 2 ∧ D₀ = 8) ∧
    (∃ B C : ℤ, (⟨0, 2⟩ : ℤ√2) ^ 2 + (B : ℤ√2) * ⟨0, 2⟩ + (C : ℤ√2) = 0 ∧
      B ^ 2 - 4 * C = 32) ∧
    (∀ ω : ℤ√2, (∃ B C : ℤ, ω ^ 2 + (B : ℤ√2) * ω + (C : ℤ√2) = 0 ∧ B ^ 2 - 4 * C = 32) →
      Subring.closure {ω} = Subring.closure ({⟨0, 2⟩} : Set (ℤ√2))) ∧
    (∀ z : ℤ√2, z ∈ Subring.closure ({⟨0, 2⟩} : Set (ℤ√2)) ↔ Even z.im) ∧
    (⟨1, 1⟩ : ℤ√2) ∉ Subring.closure ({⟨0, 2⟩} : Set (ℤ√2)) ∧
    (⟨1, 1⟩ : ℤ√2) ^ 2 = ⟨3, 2⟩ ∧
    (⟨3, 2⟩ : ℤ√2) ∈ Subring.closure ({⟨0, 2⟩} : Set (ℤ√2)) := by
  sorry

/-- RA-059 — Prop 6.2: O₃₂ has no unit of norm −1; its fundamental unit is ε₈² = 3 + 2√2, of
norm +1, and that unit is the eigenvalue (6.3) of the trace-6 class.
Locus: §6.1, Proposition 6.2, (6.10)–(6.12), `B1-PUB.md` l. 1870–1897 (statement
l. 1872–1881); (6.3), l. 1839. PDF prefix `e08954fc`. -/
theorem ra_059_fundamental_unit :
    (∀ z ∈ Subring.closure ({⟨0, 2⟩} : Set (ℤ√2)), z.norm ≠ -1) ∧
    (⟨3, 2⟩ : ℤ√2).norm = 1 ∧ (1 : ℝ) < 3 + 2 * Real.sqrt 2 ∧
    (∃ e : (ℤ√2)ˣ, (e : ℤ√2) = ⟨3, 2⟩ ∧
      ∀ z : (ℤ√2)ˣ, (z : ℤ√2) ∈ Subring.closure ({⟨0, 2⟩} : Set (ℤ√2)) →
        ∃ k : ℤ, z = e ^ k ∨ z = -e ^ k) ∧
    ∀ M : Matrix (Fin 2) (Fin 2) ℤ, M.det = 1 → M.trace = 6 →
      IsLargerEigenvalue (M.map (Int.cast : ℤ → ℝ)) (3 + 2 * Real.sqrt 2) := by
  sorry

/-- RA-060 — Rem 6.3, the length reading of Cor 3.5: with ℓ = 2 log λ, the floor N realizes
2 Reg ℚ(√D) and X(1) (the element N²) realizes 4 Reg ℚ(√D), Reg = log ε_D.
Locus: §6.1, Remark 6.3 (ℓ = 2 log λ at l. 1902), `B1-PUB.md` l. 1899–1907; Cor 3.5,
l. 841–846; Prop 3.1 (3.5)–(3.6), l. 752–761. PDF prefix `e08954fc`. -/
theorem ra_060_length_reading (D : ℕ) (hD : IsFundDisc D) (hD1 : 1 < D) (u v : ℤ)
    (hε : IsFundUnit D u v) (hN : u ^ 2 - D * v ^ 2 = -4) (t p n : ℕ)
    (ht : (t : ℤ) = u ^ 2 + 2) (hp : Squarefree p) (htpn : t + 2 = p * n ^ 2) :
    let ε : ℝ := (u + v * Real.sqrt D) / 2
    ∃ μ μ₂ : ℝ, IsLargerEigenvalue (floorN p n) μ ∧
      IsLargerEigenvalue (floorN p n * floorN p n) μ₂ ∧ μ₂ = μ ^ 2 ∧
      2 * Real.log μ = 2 * Real.log ε ∧ 2 * Real.log μ₂ = 4 * Real.log ε ∧
      2 * Real.log μ₂ = 2 * (2 * Real.log μ) := by
  sorry

/-- RA-060 — Rem 6.3, the companion instance t = 3: ℓ_{X(1)} = 4 ln φ = 4 Reg ℚ(√5).
Locus: §6.1, Remark 6.3, `B1-PUB.md` l. 1899–1907 (the t = 3 instance at l. 1906–1907).
PDF prefix `e08954fc`. -/
theorem ra_060_companion :
    IsFundUnit 5 1 1 ∧ ((1 : ℝ) + 1 * Real.sqrt 5) / 2 = Real.goldenRatio ∧
    ∀ M : Matrix (Fin 2) (Fin 2) ℤ, M.det = 1 → M.trace = 3 →
      ∃ μ : ℝ, IsLargerEigenvalue (M.map (Int.cast : ℤ → ℝ)) μ ∧
        2 * Real.log μ = 4 * Real.log Real.goldenRatio := by
  sorry

/-- RA-068 — Rem 6.11 (6.27): n²p − 4 = v²D − 4 = u² over the population (5 ≤ D ≤ 204).
Locus: §6.4, Remark 6.11, (6.27), `B1-PUB.md` l. 2179–2184; the population of Thm 3.3,
l. 828–829. PDF prefix `e08954fc`. -/
theorem ra_068_vacuous (D : ℕ) (hD : IsFundDisc D) (hD5 : 5 ≤ D) (hD204 : D ≤ 204) (u v : ℤ)
    (hε : IsFundUnit D u v) (hN : u ^ 2 - D * v ^ 2 = -4) (t p n : ℕ)
    (ht : (t : ℤ) = u ^ 2 + 2) (hp : Squarefree p) (htpn : t + 2 = p * n ^ 2) :
    (n : ℤ) ^ 2 * p - 4 = v ^ 2 * D - 4 ∧ (v : ℤ) ^ 2 * D - 4 = u ^ 2 ∧
      IsSquare ((n : ℤ) ^ 2 * p - 4) := by
  sorry

/-- RA-068 — Rem 6.11: D = 17 is a member of the population.
Locus: §6.4, Remark 6.11, (6.27), `B1-PUB.md` l. 2179–2184 ("D = 17 included"); the
population of Thm 3.3, l. 828–829. PDF prefix `e08954fc`. -/
theorem ra_068_seventeen :
    IsFundDisc 17 ∧ ∃ u v : ℤ, IsFundUnit 17 u v ∧ u ^ 2 - 17 * v ^ 2 = -4 := by
  sorry

end RootAtlas.LevelLaw
