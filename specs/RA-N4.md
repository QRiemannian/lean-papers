# RA-N4 — §1.2 and §1.3: no mixed traces at the two even stages G(4), G(6); Θ(G(6)) = {t ∈ ℤ : 3 ∤ t} ∪ √3·ℤ (restatements of RA-088 / RA-043c and RA-N1)

## 1 · Header
- leg: RA-N4
- unit: RootAtlas.EvenStages (namespace `RootAtlas.EvenStages`)
- paper: The Root Atlas of the Modular Neighborhood
- source_sha256: `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (read 2026-11-23T12:21:41Z, `shasum -a 256`; equal to the brief's)
- pdf_sha256: `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (read 2026-11-23T12:21:41Z; equal to the brief's)
- locus: §1.2, the parenthesis at `B1-PUB.md` l. 102–103 (served pdf physical page 3); §1.3, the sentence at l. 219–221 (served pdf physical page 6). Leaned on outside the range: l. 93–94 (*The domain has edges … catalogued in §11*, the referent of *them*); (8.23) l. 2810–2812 and §8.4 l. 2834 (*the mixed elements*); (5.4) l. 1426–1427; Thm 8.2 l. 2699–2701; §8.4 l. 2831–2835.
- grade: A-local [Hk]
- beyond: false
- route: printed (the sentences point to Thm 8.2, (5.4) and §8.4; the statements follow from RA-088's and RA-N1's closed forms, and from RA-043c)
- spec_clock: 2026-11-23T12:42:08Z

## 2 · Printed statement, verbatim
l. 102–103:

> settled (§7.4). (The absence of mixed traces at the two even stages is not among them: it is
> proved, at $G(4)$ by Theorem 8.2 and at $G(6)$ by the coset grading (5.4).)

l. 219–221:

> (Corollary 8.7). At $G(6)$ the realized set is again exact,
> $\Theta(G(6)) = \{t \in \mathbb Z : 3 \nmid t\} \cup \sqrt 3\cdot\mathbb Z$, the parity law of
> $G(4)$ replaced by a congruence modulo $3$ (§8.4). An absent value is absent outright rather than approached: the quantities belonging

(The leg's content at l. 219–221 is the sentence *At G(6) … (§8.4).*; l. 219 opens with the end of the G(4) sentence, *(Corollary 8.7).*, and l. 221 continues into the next sentence, *An absent value is absent outright …*, which is Prop 8.8's restatement, leg RA-090's territory — quoted whole lines, claimed only the leg's sentence.)

## 3 · Formal reading
- **"The absence of mixed traces at the two even stages"**: the even stages are G(4) and G(6) (*the two even stages*; Table 1.1, the even q); a *mixed* trace is a + b√2 (resp. a + b√3) with a, b ∈ ℤ both non-zero — the paper's *mixed elements* of the ambient ring ((8.23) l. 2811, §8.4 l. 2834). Formal content: no realized trace of G(4) is of the form a + b√2 with a ≠ 0 ≠ b, and no realized trace of G(6) is of the form a + b√3 with a ≠ 0 ≠ b. *is not among them: it is proved, at G(4) by Theorem 8.2 and at G(6) by the coset grading (5.4)* — the claim that it is proved is discharged by the theorem being stated and proved; the attributions point to RA-088 and RA-043c.
- **"At G(6) the realized set is again exact, Θ(G(6)) = {t ∈ ℤ : 3 ∤ t} ∪ √3·ℤ"**: the same set equality as RA-N1's `ra_n1_trace_set`, restated here as its own theorem (the leg is a restatement of the §8.4 statement; L may prove it from RA-N1's). *again exact*, *the parity law of G(4) replaced by a congruence modulo 3* — readings (§6).
- **Sign convention, explicitly.** G(4), G(6) = `heckeGroup 4`, `heckeGroup 6` ⊂ SL(2,ℝ), −1 ∈ both; Θ up to sign (`realizedTraceSet`, `RA-043a.md` §3). The mixed elements and the right side of the G(6) equality are closed under negation, so the PSL and SL readings agree.
- **mathlib objects used:** `Matrix.SpecialLinearGroup`, `Subgroup.closure`, `Matrix.trace`, `Real.sqrt`, `Int.cast`, `Dvd` on ℤ.

### Definitions the Challenge introduces for this leg
None new. Uses `heckeLambda`, `heckeS`, `heckeT`, `heckeGroup`, `realizedTraceSet` (`RA-043a.md` §3).

## 4 · Target mathlib declarations (pin `db584cd6d46c92f209a44c0f1c829460d327499d`, Lean `v4.33.0`)
Classifier of record, `tools/ledger_names.py`, run 2026-11-23T12:26:15Z (`…/scratch/M/ledger-1.out`):
```
Subgroup.closure	FOUND Subgroup Mathlib/Algebra/Group/Subgroup/Lattice.lean:329
Matrix.trace	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Trace.lean:45
Real.sqrt	FOUND Real Mathlib/Analysis/Real/Sqrt.lean:112
irrational_sqrt_two	FOUND _root_ Mathlib/NumberTheory/Real/Irrational.lean:145
Irrational	FOUND _root_ Mathlib/NumberTheory/Real/Irrational.lean:37
```

## 5 · Intended Lean statement
**Prose.** No realized trace of G(4) is a + b√2 with a, b non-zero integers; no realized trace of G(6) is a + b√3 with a, b non-zero integers. Up to sign, the realized traces of G(6) are exactly the integers not divisible by 3 and the integer multiples of √3.

```lean
/-- RA-N4 — §1.2, l. 102–103: the absence of mixed traces at the two even stages. -/
theorem ra_n4_no_mixed_traces :
    (∀ t ∈ realizedTraceSet (heckeGroup 4),
        ¬ ∃ a b : ℤ, a ≠ 0 ∧ b ≠ 0 ∧ t = a + b * Real.sqrt 2) ∧
      ∀ t ∈ realizedTraceSet (heckeGroup 6),
        ¬ ∃ a b : ℤ, a ≠ 0 ∧ b ≠ 0 ∧ t = a + b * Real.sqrt 3 := by
  sorry

/-- RA-N4 — §1.3, l. 219–221: at G(6) the realized set is again exact (restates §8.4, RA-N1). -/
theorem ra_n4_g6_realized_set :
    realizedTraceSet (heckeGroup 6) =
      {t : ℝ | ∃ n : ℤ, ¬ (3 : ℤ) ∣ n ∧ t = n} ∪ {t : ℝ | ∃ k : ℤ, t = Real.sqrt 3 * k} := by
  sorry
```
Hypotheses: none. Line check: `0 Lean line(s) over 100 code points` (pasted in the unit summary).

## 6 · What the leg does not claim
- Not *is not among them* as a statement about the paper's catalogue of open edges (§11; l. 93–101): a claim about the paper's organisation.
- Not the attributions *at G(4) by Theorem 8.2 and at G(6) by the coset grading (5.4)* as statements about proofs; the absences are stated, and L proves them (from RA-088 / RA-043c, or directly).
- Not *again exact* and *the parity law of G(4) replaced by a congruence modulo 3 (§8.4)* — readings of the closed forms (the congruence itself is the condition 3 ∤ t in the statement).
- Not l. 216–219's G(4) sentence ((1.8) and the Corollary 8.7 restatement) — outside the leg's lines (the leg's range opens at l. 219 with *(Corollary 8.7).*); (1.8) is Thm 8.2's restatement in §1.3.
- Not l. 221's *An absent value is absent outright rather than approached* — Prop 8.8's restatement (RA-090, unit Realization).

## 7 · Status
SPEC-DRAFT 2026-11-23T12:42:08Z

## 8 · V₁ (spec fidelity; seat brief `atlas-lean/units/EvenStages/SEAT-V1.md`, sha256 554cd5700ea1968e…; edition_read 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5; report `specs/_V1-RA-EvenStages.md`)
- V1: V1-GREEN 2026-11-23T12:55:51Z — `ra_n4_no_mixed_traces`: l. 102–103, *mixed* with integer coefficients both non-zero — the paper's *mixed elements* ((8.23) l. 2811, l. 2834); the attributions (*by Theorem 8.2*, *by the coset grading (5.4)*) rightly unclaimed as statements.
- V1: V1-GREEN 2026-11-23T12:55:51Z — `ra_n4_g6_realized_set`: l. 219–221, identical to `ra_n1_trace_set` (a restatement leg); l. 216–219's G(4) sentence and l. 221's Prop 8.8 restatement are outside the leg's sentence, as the spec says.
- parse: 0 Lean line(s) over 100 code points
V2: V2-GREEN 2026-11-23T13:08:31Z — ra_n4_no_mixed_traces: no mixed trace at G(4) (a+b√2) nor G(6) (a+b√3), ab ≠ 0
V2: V2-GREEN 2026-11-23T13:08:31Z — ra_n4_g6_realized_set: §1.3's restatement of the §8.4 equality, verbatim the same set
