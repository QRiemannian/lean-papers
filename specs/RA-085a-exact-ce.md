# RA-085a-exact-ce — §7, the exact value t^σ = 2 − 2√5 at t = 4φ (a sentence of the corrected edition)

## 1. Header

- `leg:` L:RA-085a-exact-ce
- `unit:` RootAtlas/CorrectedRemarks
- `paper:` *The Root Atlas of the Modular Neighborhood*
- `source_sha256:` 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 (`shasum -a 256` at 2026-11-24T13:01:14Z, again at 13:06:39Z; path `Orchestrator/Papers/B1/draft/B1-PUB.md`, the corrected edition's served source, read live by digest — no frozen copy of this edition exists yet)
- `pdf_sha256:` cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a (same clock; `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, 102 pages)
- `locus:` §7.4, the paragraph after Theorem 7.13's *Verification*; corrected `B1-PUB.md` l. 2604–2607 (l. 2604 is blank; the sentence is l. 2605–2607, the added clause on l. 2606); served pdf physical page 63. Definition loci: K = ℚ(√5) and σ its nontrivial automorphism, l. 2559–2560; t^σ "the trace read at the second real place of K", Theorem 7.13, l. 2586–2587; t ∈ ℤ[φ], l. 2560–2561; φ = λ₅, (5.15) l. 1540.
- `grade:` A-local
- `route:` printed
- `beyond:` false
- `answers:` `specs/RA-085a.md` `ra_085a_four_phi` — the corrected edition's added clause (the exact value `2 − 2√5`, where the served edition printed the decimal alone)
- `spec_clock:` 2026-11-24T13:07:35Z

## 2. Printed statement, verbatim

Corrected `B1-PUB.md` l. 2605–2608 (sha256 `4d107d33…`) — the leg's sentence is l. 2605–2607 (to "while the class is not reciprocal."); the next sentence, l. 2607–2608, is copied with it because it shares l. 2607 and §6 names it:

> The converse of Theorem 7.13 is false, and it is refuted by the same class that refutes half of
> Proposition 7.12: at $t = 4\varphi$ one has $t^\sigma = 2 - 2\sqrt5 = -2.472135955\ldots$, so $|t^\sigma| > 2$ and
> $L$ is totally real, while the class is not reciprocal. Two computations reached this
> counterexample independently of one another.

The served edition (`4467dd95…`, l. 2574–2577) printed, on its l. 2575, "one has $t^\sigma = -2.472135955$" — the decimal alone, without an ellipsis. The corrected l. 2606 adds the exact value `2 − 2√5` and the ellipsis; `diff` of served l. 2570–2580 against corrected l. 2601–2611 shows that one changed line and no other (run 2026-11-24T13:06:39Z).

## 3. Formal reading

- **What the sentence adds.** One clause: the exact equality t^σ = 2 − 2√5 at t = 4φ. The decimal `−2.472135955…`, `|t^σ| > 2` and "L is totally real" are `ra_085a_four_phi`'s, signed, and are not restated. The decimal now carries an ellipsis, so the §1.4 convention applies to it (an exact truncation or the rounding at the last printed digit); the neighbour's bracket [−2.4721359555, −2.4721359545) is that convention's rounding interval, and truncation is excluded by the value (−2.4721359549995…, `checks.out`) — no new decimal clause is owed.
- **t^σ, checked against the page.** The page: "let $t^\sigma$ denote the trace read at the second real place of $K$" (l. 2587; `print_read` below), with K = ℚ(√5) and σ "its nontrivial automorphism" (l. 2559–2560), and t ∈ ℤ[φ] (l. 2560–2561). The two real places of K are the embedding K ⊂ ℝ and its composite with σ; reading t at the second is σ(t). On ℤ[φ] = ℤ + ℤφ the automorphism σ (√5 ↦ −√5) sends φ = (1 + √5)/2 to ψ = (1 − √5)/2 (mathlib's `Real.goldenConj`, scoped notation `ψ`), so σ(x + yφ) = x + yψ for x, y ∈ ℤ. This is the neighbour's reading (`ra_084_archimedean`, `ra_085a_instrument`, `ra_085a_four_phi`), and it is the page's object: t is a real number, σ is defined on K and not on ℝ, so the second-place reading goes through t's coordinates in ℤ[φ], which are unique because φ is irrational. Stated as the neighbour states it — for every representation 4φ = x + yφ with x, y ∈ ℤ — so the uniqueness is the proof's, not a hypothesis.
- **Non-vacuity.** The universally quantified clause alone would hold vacuously if 4φ had no ℤ[φ]-representation; the statement adds the conjunct `∃ x y : ℤ, x + yφ = 4φ` (the representation exists: x = 0, y = 4). This conjunct is not in the neighbour's theorem; it is what "one has $t^\sigma = …$" presupposes (t^σ is defined), and it makes the leg a claim about a value. It is not a duplicate of any signed clause.
- **The trap.** The hypothesis `x + yφ = 4φ` is the definition of reading t = 4φ in coordinates (the printed "at $t = 4\varphi$"), not a hypothesis fixing x and y: that (x, y) = (0, 4) is forced is the irrationality of φ, which the proof supplies. The hard step — that σ(4φ) is 2 − 2√5 — is the conclusion: 4ψ = 2(1 − √5) = 2 − 2√5.
- **Sign convention.** Not a trace-set statement and not read up to sign: t = 4φ is the trace as printed, the class (1,1,2) of Prop 7.12(i) (l. 2570–2571) carried with its sign, and t^σ is σ of that number. In PSL the trace of the class is ±4φ; σ is additive, so σ(−4φ) = −(2 − 2√5), and the sentence's "$|t^\sigma| > 2$" (the neighbour's) does not depend on the sign; the exact clause here is stated at the printed sign t = +4φ, as printed.
- **Hypotheses:** none beyond the coordinate representation above. **Definitions:** none — the statement uses only `Real.goldenRatio` (φ) and `Real.goldenConj` (ψ) through the `open scoped goldenRatio` notation, carried as `Golden` writes its `open scoped` line; no `Golden` definition (`G5R`, `RMat`, …) enters. Asked of the reading x + yψ, "is this the paper's object, or a neighbour that makes the theorem easier?": it is the paper's object (σ on ℤ[φ] ⊂ K, above); mathlib's `NumberField` embeddings of an abstract ℚ(√5) would be the same object at a greater distance from the real number t, and are not used.
- **smallest level:** not quantified over the level.
- **Exact check** (`Orchestrator/…/units/CorrectedRemarks/scratch/M/checks.py`, output `checks.out`, run 2026-11-24T13:05:30Z): in ℤ[φ] pairs, σ(0 + 4φ) = 4 − 4φ, and 2 − 2√5 = 2 − 2(2φ − 1) = 4 − 4φ — equal; decimal 2 − 2√5 = 4ψ = −2.4721359549995793928…
- **print_read:** sha256:4d107d33 at 2026-11-24T13:06:39Z. Quoted runs, each `1` by `/usr/bin/grep -c -F` on the corrected source in that act: "let $t^\sigma$ denote the trace read at the second real place of $K$" (l. 2587); "let $\sigma$ be its nontrivial automorphism" (l. 2560); "Write $K = \mathbb Q(\sqrt5)$" (l. 2559); "one has $t^\sigma = 2 - 2\sqrt5 = -2.472135955\ldots$" (l. 2606).

## 4. Target mathlib declarations

Classifier of record, `tools/ledger_names.py` on `.lake/packages/mathlib` (mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`, Lean `v4.33.0`), run 2026-11-24T13:06:16Z, output `Orchestrator/…/units/CorrectedRemarks/scratch/M/names.out`:

```
Real.goldenRatio	FOUND Real Mathlib/NumberTheory/Real/GoldenRatio.lean:37
Real.goldenConj	FOUND Real Mathlib/NumberTheory/Real/GoldenRatio.lean:40
Real.goldenRatio_irrational	FOUND Real Mathlib/NumberTheory/Real/GoldenRatio.lean:120
Real.sqrt	FOUND Real Mathlib/Analysis/Real/Sqrt.lean:112
```

`Real.goldenRatio_irrational` is the proof's route to the uniqueness of (x, y); the existence conjunct is `⟨0, 4, by push_cast; ring⟩`-shaped.

## 5. Intended Lean statement

**Prose.** The number 4φ has a representation x + yφ with x, y ∈ ℤ, and for every such representation x + yψ = 2 − 2√5: the second-place reading of t = 4φ is exactly 2 − 2√5.

```lean
/-- RA-085a-exact-ce — §7, corrected B1-PUB l. 2606: at `t = 4φ`, `t^σ = 2 − 2√5` exactly, with
`t^σ = x + yψ` for `t = x + yφ`, `x, y ∈ ℤ` (the second real place of `K = ℚ(√5)`, l. 2587). -/
theorem ra_085a_exact_ce_four_phi :
    (∃ x y : ℤ, (x : ℝ) + y * φ = 4 * φ) ∧
      ∀ x y : ℤ, (x : ℝ) + y * φ = 4 * φ → (x : ℝ) + y * ψ = 2 - 2 * Real.sqrt 5 := by
  sorry
```

One theorem: the sentence adds one equality. Line check (the brief's script): `0 Lean line(s) over 100 code points`.

## 6. What the leg does not claim

- Not the decimal `−2.472135955…`, nor `|t^σ| > 2`, nor "L is totally real": `ra_085a_four_phi` (signed, `specs/RA-085a.md`).
- Not "The converse of Theorem 7.13 is false" nor "while the class is not reciprocal": the class (1,1,2) of trace 4φ and its non-reciprocity are Proposition 7.12(i)'s (l. 2570–2577; leg RA-083i, the FreeProduct unit, as `specs/RA-085a.md` §6 names it).
- Not "Two computations reached this counterexample independently of one another" (l. 2607–2608): a record of the computations, carried by nothing formal; the grep below is its standing.
- Not Remark 7.14 and (7.31) (l. 2610–2615): `ra_085a_instrument`.
- Print-only standing of the "Two computations" sentence: `/usr/bin/grep -rn 'Two computations reached this' Orchestrator/Papers/B1/ Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/editions/` — binary `/usr/bin/grep`, hit count in the unit summary §"Print-only greps".

## 7. Status

SPEC-DRAFT 2026-11-24T13:07:35Z

V1: V1-GREEN 2026-11-24T13:22:28Z — `(∃ x y : ℤ, x + yφ = 4φ) ∧ ∀ x y, x + yφ = 4φ → x + yψ = 2 − 2√5` is the exact value printed at l. 2606; t^σ read as x + yψ is the page's trace at the second real place of K (l. 2587, K and σ l. 2559–2560, t ∈ ℤ[φ] l. 2560–2561), ψ = mathlib `Real.goldenConj`; the coordinate premise is universal and the existence conjunct is non-vacuity, no hypothesis the page does not give; printed sign t = +4φ; no definitions restated; the decimal, |t^σ| > 2 and L totally real stay `ra_085a_four_phi`'s; locus l. 2604–2607 right; served-edition sentence (one changed line) holds; not quantified over the level; parse: 0 Lean line(s) over 100 code points. Reasoning: `_V1-RA-CorrectedRemarks.md`.
V2: V2-GREEN 2026-11-24T13:39:08Z — ra_085a_exact_ce_four_phi (no unit definition enters; φ, ψ are mathlib's goldenRatio, goldenConj through the open scoped line) says what the corrected §7 sentence added at l. 2606 (sha256 4d107d33): t^σ = 2 − 2√5 at t = 4φ, no stronger, no weaker; signed with the unit, statement_sha256 bc9a3c8d…3f69, report specs/_V2-RA-CorrectedRemarks.md
