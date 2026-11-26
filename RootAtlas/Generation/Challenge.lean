import Mathlib

/-!
# Unit RootAtlas.Generation (`RootAtlas/Generation`) — statements

Paper: *The Root Atlas of the Modular Neighborhood*.

- Served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
  `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (prefix `e08954fc`).
- Served source `Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256
  `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (prefix `4467dd95`).

The unit's five legs (`lean-papers/specs/`): RA-015b (Proposition 2.8, first clause, §2.4) ·
RA-039a and RA-039b (Theorem 4.5, §4.2) · RA-039e1 (Theorem 4.5, the torsion clause's element
orders) · RA-042b (Corollary 4.10's clause on the first rung, §4.4).

**This unit is beyond the agreed scope.** Theorem 4.5, where it lands, carries the label
PROVED BEYOND THE AGREED SCOPE.

Eleven definitions (written once in `specs/RA-039b.md` §3), then seven theorems, one per
spec'd statement, each stated as its spec's §5 text and each signed `V1-GREEN`. Every proof
here is `sorry`; the proofs live in `RootAtlas/Generation/Solution.lean`.

NOT COVERED: the area, group-type and torsion-multiplicity clause of Theorem 4.5, its sentence
on Takeuchi's list and the signature of Gamma0(6)+ are NOT COVERED

Conventions (the specs' conventions, kept exactly):
* every group is a subgroup of SL(2, ℝ) containing −1, the full preimage of the paper's group
  in PSL(2, ℝ); element orders are PSL orders, `orderOf (QuotientGroup.mk g : PSL(2, ℝ))`;
* the "=" of (4.8) and of Proposition 2.8 at p = 2, 3 is the page's identification up to
  conjugacy (`B1-PUB.md` l. 1233–1234, l. 1935), exhibited by D_p = diag(p^{1/4}, p^{−1/4});
  at p = 1 it is literal equality, with w₁ = S by (1.2)/(3.1);
* the Hecke group is parametrised by λ, and λ = 2 (q = ∞) is written directly.
-/

open scoped MatrixGroups

namespace RootAtlas.Generation

/-! ## Definitions (spec `specs/RA-039b.md` §3; every locus is a line of `B1-PUB.md`) -/

/-- [Fr] Γ0(p) inside SL(2, ℝ). (1.2) l. 36–41, §3.1 l. 726–727. -/
noncomputable def gamma0R (p : ℕ) : Subgroup SL(2, ℝ) :=
  (CongruenceSubgroup.Gamma0 p).map (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ))

/-- [Fr] The Fricke involution w_p = (1/√p)[[0, −1], [p, 0]]. (1.2) l. 40, (3.1) l. 729. -/
noncomputable def wMat (p : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
  (Real.sqrt p)⁻¹ • !![0, -1; (p : ℝ), 0]

/-- [Fr] Γ0(p)⁺ = ⟨Γ0(p), w_p⟩ in SL(2, ℝ). (1.2) l. 41, (3.2) l. 733. -/
noncomputable def gamma0Plus (p : ℕ) : Subgroup SL(2, ℝ) :=
  Subgroup.closure ((gamma0R p : Set SL(2, ℝ)) ∪ {g | (g : Matrix (Fin 2) (Fin 2) ℝ) = wMat p})

/-- [Fr] The floor element Tⁿ w_p of (3.5), l. 755–756; n = 1 is the first rung. -/
noncomputable def floorN (p n : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
  (Real.sqrt p)⁻¹ • !![(n : ℝ) * p, -1; (p : ℝ), 0]

/-- [Hk] λ_q = 2 cos(π/q), (1.1) l. 32, (5.2) l. 1415; used at q ≥ 3 only. -/
noncomputable def heckeLambda (q : ℕ) : ℝ := 2 * Real.cos (Real.pi / q)

/-- [Hk] S = [[0, −1], [1, 0]], (5.2) l. 1413. -/
noncomputable def heckeS : SL(2, ℝ) :=
  ⟨!![0, -1; 1, 0], by norm_num [Matrix.det_fin_two_of]⟩

/-- [Hk] T_λ = [[1, λ], [0, 1]], (5.2) l. 1414. -/
noncomputable def heckeT (lam : ℝ) : SL(2, ℝ) :=
  ⟨!![1, lam; 0, 1], by norm_num [Matrix.det_fin_two_of]⟩

/-- [Hk] The Hecke group G(λ) = ⟨S, T_λ⟩ in SL(2, ℝ), (5.2) l. 1411–1412. -/
noncomputable def heckeGroup (lam : ℝ) : Subgroup SL(2, ℝ) :=
  Subgroup.closure {heckeS, heckeT lam}

/-- [Hk] R = TS, the elliptic generator, (5.16) l. 1541. -/
noncomputable def heckeR (lam : ℝ) : SL(2, ℝ) := heckeT lam * heckeS

/-- [Hk] λ is a Hecke parameter of the page: λ_q with q ≥ 3 ((1.1)), or 2 (q = ∞, l. 1242). -/
def IsHeckeParam (lam : ℝ) : Prop :=
  (∃ q : ℕ, 3 ≤ q ∧ lam = heckeLambda q) ∨ lam = 2

/-- diag(x, x⁻¹) in SL(2, ℝ); at x = p^{1/4} the conjugacy of l. 1234, l. 1935. -/
noncomputable def diagSL (x : ℝ) (hx : x ≠ 0) : SL(2, ℝ) :=
  ⟨!![x, 0; 0, x⁻¹], by simp [Matrix.det_fin_two_of, hx]⟩

/-! ## RA-039b (spec `specs/RA-039b.md`) — Theorem 4.5, (4.8) -/

/-- RA-039b — (4.8) at p = 1: Γ0(1)⁺ = G(3), literal equality of subgroups of SL(2, ℝ)
(w₁ = S by (1.2)/(3.1); G(3) = PSL(2, ℤ), l. 33–34).
Locus: §4.2, Theorem 4.5, (4.8), `B1-PUB.md` l. 1236–1238 (proof l. 1248–1253);
pdf `e08954fc`. -/
theorem ra_039b_level_one : gamma0Plus 1 = heckeGroup (heckeLambda 3) := by
  sorry

/-- RA-039b — (4.8) at p = 2: the conjugate of Γ0(2)⁺ by D₂ = diag(2^{1/4}, 2^{−1/4}) is
G(4) = ⟨S, T_{λ₄}⟩ (the identification up to conjugacy, l. 1233–1234, l. 1935).
Locus: §4.2, Theorem 4.5, (4.8), `B1-PUB.md` l. 1236–1238 (proof l. 1248–1253);
pdf `e08954fc`. -/
theorem ra_039b_level_two :
    (gamma0Plus 2).map
        (MulAut.conj (diagSL (Real.sqrt (Real.sqrt 2)) (by positivity))).toMonoidHom =
      heckeGroup (heckeLambda 4) := by
  sorry

/-- RA-039b — (4.8) at p = 3: the conjugate of Γ0(3)⁺ by D₃ = diag(3^{1/4}, 3^{−1/4}) is
G(6) = ⟨S, T_{λ₆}⟩ (the identification up to conjugacy, l. 1233–1234, l. 1935).
Locus: §4.2, Theorem 4.5, (4.8), `B1-PUB.md` l. 1236–1238 (proof l. 1248–1253);
pdf `e08954fc`. -/
theorem ra_039b_level_three :
    (gamma0Plus 3).map
        (MulAut.conj (diagSL (Real.sqrt (Real.sqrt 3)) (by positivity))).toMonoidHom =
      heckeGroup (heckeLambda 6) := by
  sorry

/-! ## RA-015b (spec `specs/RA-015b.md`) — Proposition 2.8, first clause -/

/-- RA-015b — Proposition 2.8's first clause "G(4) = Γ0(2)⁺": G(4) = ⟨S, T_{λ₄}⟩ is the
conjugate of Γ0(2)⁺ by D₂ = diag(2^{1/4}, 2^{−1/4}) (the identification up to conjugacy).
Locus: §2.4, Proposition 2.8, `B1-PUB.md` l. 593–594 (the clause at l. 594);
pdf `e08954fc`. -/
theorem ra_015b_g4_eq :
    heckeGroup (heckeLambda 4) =
      (gamma0Plus 2).map
        (MulAut.conj (diagSL (Real.sqrt (Real.sqrt 2)) (by positivity))).toMonoidHom := by
  sorry

/-! ## RA-039a (spec `specs/RA-039a.md`) — Theorem 4.5, the non-Hecke clauses -/

/-- RA-039a — for squarefree p ≥ 5 no conjugate of Γ0(p)⁺ by an element of SL(2, ℝ) is a
Hecke group G(λ), λ = λ_q (q ≥ 3) or λ = 2 (q = ∞): "the first floor with √p > 2 is not",
the "only if" of "precisely when p < 4", and "Γ0(6)⁺ … is not a Hecke group".
Locus: §4.2, Theorem 4.5, `B1-PUB.md` l. 1236–1246 (the clauses at l. 1239, l. 1244 and
l. 1245–1246); pdf `e08954fc`. -/
theorem ra_039a_not_hecke (p : ℕ) (hp : 5 ≤ p) (hsq : Squarefree p) (lam : ℝ)
    (hlam : IsHeckeParam lam) (g : SL(2, ℝ)) :
    (gamma0Plus p).map (MulAut.conj g).toMonoidHom ≠ heckeGroup lam := by
  sorry

/-! ## RA-039e1 (spec `specs/RA-039e1.md`) — Theorem 4.5, the torsion clause's orders -/

/-- RA-039e1 — the element-order part of "in torsion ({2,2,2} against {2,5})": some element
of G(5) has order 5 in PSL(2, ℝ), and no element of Γ0(5)⁺ does.
Locus: §4.2, Theorem 4.5, `B1-PUB.md` l. 1239–1240 (theorem l. 1236–1246); pdf `e08954fc`. -/
theorem ra_039e1_order_five :
    (∃ g ∈ heckeGroup (heckeLambda 5), orderOf (QuotientGroup.mk g : PSL(2, ℝ)) = 5) ∧
      ∀ g ∈ gamma0Plus 5, orderOf (QuotientGroup.mk g : PSL(2, ℝ)) ≠ 5 := by
  sorry

/-! ## RA-042b (spec `specs/RA-042b.md`) — Corollary 4.10, the first rung -/

/-- RA-042b — "the first rung of the floor being the elliptic generator of the Hecke group":
the first rung T·w_p ((3.5), n = 1) lies in Γ0(p)⁺ and goes to R = T_{λ_q}S under the
identification of (4.8) — literally at p = 1 (q = 3), by D_p at p = 2 (q = 4) and p = 3 (q = 6).
Locus: §4.4, Corollary 4.10, (4.14), `B1-PUB.md` l. 1346–1352 (the clause at l. 1349; proof
l. 1354–1355); pdf `e08954fc`. -/
theorem ra_042b_first_rung :
    (∃ g ∈ gamma0Plus 1, (g : Matrix (Fin 2) (Fin 2) ℝ) = floorN 1 1 ∧
        g = heckeR (heckeLambda 3)) ∧
      (∃ g ∈ gamma0Plus 2, (g : Matrix (Fin 2) (Fin 2) ℝ) = floorN 2 1 ∧
        MulAut.conj (diagSL (Real.sqrt (Real.sqrt 2)) (by positivity)) g =
          heckeR (heckeLambda 4)) ∧
      ∃ g ∈ gamma0Plus 3, (g : Matrix (Fin 2) (Fin 2) ℝ) = floorN 3 1 ∧
        MulAut.conj (diagSL (Real.sqrt (Real.sqrt 3)) (by positivity)) g =
          heckeR (heckeLambda 6) := by
  sorry

end RootAtlas.Generation
