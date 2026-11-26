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

/-- RA-078 (a) — Prop 7.8(a): N(ε) = −1 for the fundamental unit of ℚ(√(t²−4)) forces the
prime factors of the squarefree part to be 2 or ≡ 1 mod 4, sums of two squares, t² − 4 a sum
of two squares, and trace t reciprocal.
L:RA-078 · Proposition 7.8 (a) · `B1-PUB.md` l. 2419–2424 · pdf sha256 `e08954fc`. -/
theorem ra_078_a (t : ℤ) (ht : 3 ≤ t) (f d u v : ℤ) (hfd : t ^ 2 - 4 = f ^ 2 * d)
    (hd : Squarefree d) (hε : IsFundUnit d u v) (hN : u ^ 2 - d * v ^ 2 = -4) :
    (∀ p : ℕ, p.Prime → (p : ℤ) ∣ d → p = 2 ∨ p % 4 = 1) ∧
      (∀ p : ℕ, p.Prime → (p : ℤ) ∣ d → ∃ a b : ℕ, p = a ^ 2 + b ^ 2) ∧
      (∃ a b : ℤ, t ^ 2 - 4 = a ^ 2 + b ^ 2) ∧ IsReciprocalTrace t := by
  sorry

/-- RA-078 (b) — Prop 7.8(b), "The converse fails": reciprocity of trace t does not force
N(ε) = −1 for the fundamental unit ε of ℚ(√(t²−4)).
L:RA-078 · Proposition 7.8 (b) · `B1-PUB.md` l. 2419–2420, l. 2426 · pdf sha256 `e08954fc`. -/
theorem ra_078_b_converse_fails :
    ¬ ∀ t : ℤ, 3 ≤ t → IsReciprocalTrace t → ∀ f d u v : ℤ, t ^ 2 - 4 = f ^ 2 * d →
      Squarefree d → IsFundUnit d u v → u ^ 2 - d * v ^ 2 = -4 := by
  sorry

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
  sorry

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
  sorry

end RootAtlas.QuadInt
