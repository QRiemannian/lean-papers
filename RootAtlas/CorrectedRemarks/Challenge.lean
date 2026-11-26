import Mathlib

/-!
# Unit RootAtlas.CorrectedRemarks (`RootAtlas/CorrectedRemarks`) — statements

Paper: *The Root Atlas of the Modular Neighborhood*, in its corrected edition.

- Served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
  `cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a` (prefix `cd949595`).
- Corrected source `Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256
  `4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741` (prefix `4d107d33`).
  Line numbers are lines of that source.

These are sentences the corrected edition added to Remark 5.4 (§5.2), Remark 5.7 (§5.3) and §7
(§7.4, the paragraph after Theorem 7.13). The unit's three legs, each with the neighbour theorem
it extends:

* RA-046-rem-ce (`specs/RA-046-rem-ce.md` §5) — extends `RootAtlas.EvenStages.ra_046_rem54_margins`.
* RA-050a-attr-ce (`specs/RA-050a-attr-ce.md` §5) — extends `RootAtlas.Golden.ra_050a_printed`.
* RA-085a-exact-ce (`specs/RA-085a-exact-ce.md` §5) — extends `RootAtlas.Golden.ra_085a_four_phi`.

Six definitions, restated (not imported), each body byte-identical to its neighbour of origin:
`realizedTraceSet` (`RootAtlas/EvenStages/Challenge.lean`), and `RMat`, `S`, `T`, `R`, `word`
with the `open scoped` line (`RootAtlas/Golden/Challenge.lean`). Then seven theorems, one per
spec'd statement, each stated as its spec's §5 text.

Sign convention, per leg, as the specs state it:
* RA-046-rem-ce: the two trace-set clauses are read up to sign, through `realizedTraceSet`
  ("Traces are taken up to sign throughout", §1.5 l. 282; Remark 5.4 is not a census count);
  "above 2" is `2 < t` on that symmetric set. The real clauses carry no sign.
* RA-050a-attr-ce: the `±2` attribution is sign-distinguished (the census convention, l. 282–283
  and l. 1635–1636), stated as the set `{2, −2}` of signed matrix traces of the named words, both
  signs listed; "parabolic" and "elliptic" are read on `|tr|` and `±1`, sign-free.
* RA-085a-exact-ce: the printed sign `t = +4φ`; `t^σ` is σ of that number. Not a trace-set
  statement and not read up to sign.

Every proof here is `sorry`; the proofs live in `RootAtlas/CorrectedRemarks/Solution.lean`.
-/

open scoped goldenRatio MatrixGroups UpperHalfPlane

namespace RootAtlas.CorrectedRemarks

/-! ## Definitions (restated; bodies byte-identical to the neighbours') -/

/-- Θ(G), the realized trace set, up to sign.
Defining locus (corrected `B1-PUB.md`, `4d107d33`): §1.5 l. 282–284.
Spec `specs/RA-046-rem-ce.md` §3; body byte-identical to `RootAtlas.EvenStages.realizedTraceSet`
(`RootAtlas/EvenStages/Challenge.lean` l. 50–52). -/
def realizedTraceSet (G : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℝ)) : Set ℝ :=
  {t | ∃ g ∈ G, Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = t ∨
    Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -t}

/-- The real `2 × 2` matrices, the ambient of the matrices of (5.2).
Defining locus (corrected `B1-PUB.md`, `4d107d33`): (5.2) l. 1416–1420.
Spec `specs/RA-050a-attr-ce.md` §3; body byte-identical to `RootAtlas.Golden.RMat`
(`RootAtlas/Golden/Challenge.lean` l. 47). -/
abbrev RMat := Matrix (Fin 2) (Fin 2) ℝ

/-- `S = [[0, −1], [1, 0]]`.
Defining locus (corrected `B1-PUB.md`, `4d107d33`): (5.2) l. 1418.
Spec `specs/RA-050a-attr-ce.md` §3; body byte-identical to `RootAtlas.Golden.S`
(`RootAtlas/Golden/Challenge.lean` l. 50). -/
noncomputable def S : RMat := !![0, -1; 1, 0]

/-- `T = [[1, λ₅], [0, 1]]`, `λ₅ = φ`.
Defining locus (corrected `B1-PUB.md`, `4d107d33`): (5.2) l. 1419, with (5.15) l. 1540.
Spec `specs/RA-050a-attr-ce.md` §3; body byte-identical to `RootAtlas.Golden.T`
(`RootAtlas/Golden/Challenge.lean` l. 53). -/
noncomputable def T : RMat := !![1, φ; 0, 1]

/-- `R = T S`.
Defining locus (corrected `B1-PUB.md`, `4d107d33`): (5.16) l. 1548.
Spec `specs/RA-050a-attr-ce.md` §3; body byte-identical to `RootAtlas.Golden.R`
(`RootAtlas/Golden/Challenge.lean` l. 56). -/
noncomputable def R : RMat := T * S

/-- The word `W = R^{a₁} S ⋯ R^{a_k} S`; its class is the cyclic word `(a₁, …, a_k)` of syllable
count `k`.
Defining locus (corrected `B1-PUB.md`, `4d107d33`): (5.17) l. 1552; the cyclic word l. 1554–1555.
Spec `specs/RA-050a-attr-ce.md` §3; body byte-identical to `RootAtlas.Golden.word`
(`RootAtlas/Golden/Challenge.lean` l. 69). -/
noncomputable def word (w : List ℕ) : RMat := (w.map fun a => R ^ a * S).prod

/-! ## RA-046-rem-ce -/

/-- RA-046-rem-ce — Rem 5.4 at `p = 2`, corrected B1-PUB l. 1521 (the trace set of `Γ0(2)`, the
integer side, up to sign): every trace above 2 is at least 3.
Leg RA-046-rem-ce. Locus: §5.2, Remark 5.4, corrected `B1-PUB.md` l. 1519–1528 (this clause
l. 1521). PDF prefix `cd949595`. Spec `specs/RA-046-rem-ce.md` §5. -/
theorem ra_046_rem_ce_int_side_ge_three :
    ∀ t ∈ realizedTraceSet ((CongruenceSubgroup.Gamma0 2).map
        (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ))), 2 < t → 3 ≤ t := by
  sorry

/-- RA-046-rem-ce — Rem 5.4 at `p = 2`, corrected B1-PUB l. 1521–1523 (real numbers): `3 > 2√2`,
the size margin `3 − 2√2` is positive, and `4 − 2√2` is wider.
Leg RA-046-rem-ce. Locus: §5.2, Remark 5.4, corrected `B1-PUB.md` l. 1519–1528 (these clauses
l. 1521–1523). PDF prefix `cd949595`. Spec `specs/RA-046-rem-ce.md` §5. -/
theorem ra_046_rem_ce_p2_reals :
    2 * Real.sqrt 2 < 3 ∧ 0 < 3 - 2 * Real.sqrt 2 ∧ 3 - 2 * Real.sqrt 2 < 4 - 2 * Real.sqrt 2 := by
  sorry

/-- RA-046-rem-ce — Rem 5.4 at `p = 2`, corrected B1-PUB l. 1522–1524 (the trace set of `Γ0(2)`,
up to sign): what the parity certifies — every trace above 2 is at least 4, so the rung's margin
widens to `4 − 2√2`. A bound only: that 4 is realized is Step 1's (5.10), l. 1494, not stated.
Leg RA-046-rem-ce. Locus: §5.2, Remark 5.4, corrected `B1-PUB.md` l. 1519–1528 (this clause
l. 1522–1524). PDF prefix `cd949595`. Spec `specs/RA-046-rem-ce.md` §5. -/
theorem ra_046_rem_ce_parity_margin :
    ∀ t ∈ realizedTraceSet ((CongruenceSubgroup.Gamma0 2).map
        (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ))), 2 < t → 4 ≤ t := by
  sorry

/-- RA-046-rem-ce — Rem 5.4 at `p = 3`, corrected B1-PUB l. 1525 (real numbers): `3 < 2√3`.
Leg RA-046-rem-ce. Locus: §5.2, Remark 5.4, corrected `B1-PUB.md` l. 1519–1528 (this clause
l. 1525). PDF prefix `cd949595`. Spec `specs/RA-046-rem-ce.md` §5. -/
theorem ra_046_rem_ce_p3_real : (3 : ℝ) < 2 * Real.sqrt 3 := by
  sorry

/-! ## RA-050a-attr-ce -/

/-- RA-050a-attr-ce — Rem 5.7, corrected B1-PUB l. 1646: `±2` are the traces of the parabolic
constant words `(1^k)`, `(4^k)` at the census depth `1 ≤ k ≤ 12` — the set of their traces is
`{2, −2}`, sign-distinguished — and each is parabolic (`|tr| = 2`, not `±1`; l. 1159–1160).
Leg RA-050a-attr-ce. Locus: §5.3, Remark 5.7, corrected `B1-PUB.md` l. 1642–1647 (this clause
l. 1646). PDF prefix `cd949595`. Spec `specs/RA-050a-attr-ce.md` §5. -/
theorem ra_050a_attr_ce_constant_words :
    {t : ℝ | ∃ a ∈ ({1, 4} : Finset ℕ), ∃ k ∈ Finset.Icc 1 12,
        (word (List.replicate k a)).trace = t} = {2, -2} ∧
      ∀ a ∈ ({1, 4} : Finset ℕ), ∀ k ∈ Finset.Icc 1 12,
        |(word (List.replicate k a)).trace| = 2 ∧
          word (List.replicate k a) ≠ 1 ∧ word (List.replicate k a) ≠ -1 := by
  sorry

/-- RA-050a-attr-ce — Rem 5.7, corrected B1-PUB l. 1645: `S`, of trace `0`, is elliptic
(`|tr| < 2`, not `±1`; l. 1159–1160).
Leg RA-050a-attr-ce. Locus: §5.3, Remark 5.7, corrected `B1-PUB.md` l. 1642–1647 (this clause
l. 1645). PDF prefix `cd949595`. Spec `specs/RA-050a-attr-ce.md` §5. -/
theorem ra_050a_attr_ce_elliptic_S : |S.trace| < 2 ∧ S ≠ 1 ∧ S ≠ -1 := by
  sorry

/-! ## RA-085a-exact-ce -/

/-- RA-085a-exact-ce — §7, corrected B1-PUB l. 2606: at `t = 4φ`, `t^σ = 2 − 2√5` exactly, with
`t^σ = x + yψ` for `t = x + yφ`, `x, y ∈ ℤ` (the second real place of `K = ℚ(√5)`, l. 2587).
Leg RA-085a-exact-ce. Locus: §7.4, the paragraph after Theorem 7.13's Verification, corrected
`B1-PUB.md` l. 2604–2607 (this clause l. 2606). PDF prefix `cd949595`.
Spec `specs/RA-085a-exact-ce.md` §5. -/
theorem ra_085a_exact_ce_four_phi :
    (∃ x y : ℤ, (x : ℝ) + y * φ = 4 * φ) ∧
      ∀ x y : ℤ, (x : ℝ) + y * φ = 4 * φ → (x : ℝ) + y * ψ = 2 - 2 * Real.sqrt 5 := by
  sorry

end RootAtlas.CorrectedRemarks
