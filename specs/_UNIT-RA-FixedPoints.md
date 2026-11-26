# Unit summary — RA-FixedPoints (`RootAtlas/FixedPoints`, namespace `RootAtlas.FixedPoints`) — step M

- unit: `lean-papers/RootAtlas/FixedPoints/`; one leg, RA-095a-fp (grade A, route printed, beyond false); reopens `RootAtlas.Cyclotomic.ra_095a_fixed_points` (`specs/_V3-RA-Cyclotomic.md` l. 80, V3-FINDING 1). `Cyclotomic` and `specs/RA-095a.md` untouched.
- brief: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/FixedPoints/SEAT-M.md` (sha256 `d93bd49b4d3d0fb69ed463f2cedb6eea37d02cc858f2568c2cda8689864690e5`, prefix matches the dispatch's `d93bd49b4d3d0fb6`; read 2026-11-23T17:57Z)
- source: the frozen copy `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/editions/B1-PUB-served-source-4467dd95.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`, read 2026-11-23T17:57:36Z — **equal to the brief's digest**
- pdf: `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`, read 2026-11-23T17:57:36Z — **equal to the brief's digest**; the clause is on p. 72
- mathlib pin: `db584cd6d46c92f209a44c0f1c829460d327499d`, Lean `v4.33.0` (`lean-papers/lake-manifest.json`)
- summary_clock: 2026-11-23T18:01:59Z (`date -u`)

## Leg

| leg | spec | locus (source lines · pdf page) | theorems | split | stopped |
|---|---|---|---|---|---|
| RA-095a-fp | `specs/RA-095a-fp.md` | §9.1 (9.4) with (9.3) and ∂ℍ of l. 3018 · l. 3018–3031 (clause l. 3026–3031) · p. 72 | `ra_095a_fp_A`, `ra_095a_fp_conj` | none | none |

- **Specced.** Not split (the whole clause is formally checkable), not stopped.
- **CC-CANDIDATE:** none. The clause is true as printed (A fixes exactly φ, −φ⁻¹ and sends ∞ to 2; T⁻¹AT = (1 1; 1 2) fixes exactly ½(−1 ± √5) and sends ∞ to 1; the second pair is T⁻¹ applied to the first). No correction candidate in `CANDIDATES-root-atlas-2026-11-23.md` (RC-01…RC-14) or its three addenda touches l. 3018–3031 (read; the nearest is RC-09 at l. 3095–3096).
- **GRADE-QUESTION:** none. Every name is FOUND at the pin; the one definition is a literal of mathlib types (below), not a mathlib gap.

## Definitions the Challenge will introduce

- **`RootAtlas.FixedPoints.A : SL(2, ℤ) := ⟨!![2, 1; 1, 1], by rw [Matrix.det_fin_two_of]; norm_num⟩`** — defining locus (9.3), l. 3023 (A = (2 1; 1 1)). The paper's object: the printed matrix as an element of SL(2, ℤ), the det-1 proof being the only addition, and PSL(2, ℤ) (l. 3026) requires it. It names a literal; it carries nothing about fixed points. (Alternative V₁ may prefer: the same subtype written inline at each use — same statement, no `def`; the unit `Parabolic` used no `def`. The probe ran the `def` form, so the spec carries that form.)
- The action: **none — mathlib's action** (`OnePoint.instGLAction`).

## The action, the group, the sign convention — and why each is the paper's

- **Boundary:** ∂ℍ = ℝ ∪ {∞} (l. 3018) is `OnePoint ℝ`; ∞ is `OnePoint.infty`. ℝ, not ℚ as in `Parabolic`, because φ ∉ ℚ.
- **Action:** mathlib's `OnePoint.instGLAction` of `GL (Fin 2) ℝ` on `OnePoint ℝ` (the action on ℙ¹(ℝ) transported along `OnePoint.equivProjectivization`), which is z ↦ (az + b)/(cz + d) with ∞ handled (`OnePoint.smul_some_eq_ite`, `OnePoint.smul_infty_eq_ite`) — the Möbius action of a matrix on the boundary. SL(2, ℤ) acts through `Matrix.SpecialLinearGroup.mapGL ℝ`, the signed `Parabolic` unit's choice carried from ℚ to ℝ.
- **Group:** the matrices live in SL(2, ℤ): T = `ModularGroup.T` (= (1 1; 0 1), `ModularGroup.coe_T`), A as above, and the second matrix as the product `T⁻¹ * A * T` with its printed entries (1 1; 1 2) stated beside it — the page names the matrix T⁻¹AT and then gives its entries, so both the conjugation and the entries are terms.
- **Sign convention:** the page's PSL(2, ℤ), traces up to sign (§1.5 l. 280–282; l. 3026). M and −M act identically on the boundary (the scalar −1 in GL(2, ℝ) fixes every line of ℝ²), so the fixed set of an SL lift depends only on its PSL image: the SL statement is the PSL object. This invariance is argued in the spec's item 3, not stated as a clause (the page does not print it).
- **Fixed-point set:** `MulAction.fixedBy (OnePoint ℝ) g`, the whole set {x | g • x = x}, equated with the printed two-element set; ∞ is excluded by the equality. φ = `Real.goldenRatio` (abbrev `(1 + √5) / 2`, `GoldenRatio.lean:37`), the paper's φ of (9.2), l. 3010, and §1.5 l. 291–292.

## Mathlib names not found at the pin

None. Every name in the spec reads FOUND by `tools/ledger_names.py` (18 names run; output in the spec's item 4). One FOUND line with its namespace:

```
OnePoint.instGLAction	FOUND OnePoint Mathlib/Topology/Compactification/OnePoint/ProjectiveLine.lean:128
```

Two unnamed objects, read from source: the coercion ℝ → `OnePoint ℝ` (`OnePoint.some`) and the subtype coercion `SL(2, ℤ) → Matrix (Fin 2) (Fin 2) ℤ`. Nothing is `NEEDS-DEVELOPMENT`.

## Declarations the leg targets

In the statement: `MulAction.fixedBy`, `Matrix.SpecialLinearGroup.mapGL`, `OnePoint.instGLAction` (by instance), `OnePoint`, `Matrix.SpecialLinearGroup`, `ModularGroup.T`, `Real.goldenRatio`, `Real.sqrt`; in the definition of A: `Matrix.det_fin_two_of`. Proof route for L (not binding): `OnePoint.smul_infty_eq_ite`, `Matrix.GeneralLinearGroup.fixpointPolynomial_aeval_eq_zero_iff`, `Matrix.GeneralLinearGroup.fixpointPolynomial`, `Matrix.SpecialLinearGroup.mapGL_coe_matrix`, `ModularGroup.coe_T`, `ModularGroup.coe_T_inv`, `Real.inv_goldenRatio`, `Real.goldenConj`; `Solution.lean` may import `RootAtlas.Cyclotomic.Solution` and use the signed `ra_095a_fixed_points` for the finite part (the root sets of the two quadratics), the step from fixed point to quadratic being `fixpointPolynomial_aeval_eq_zero_iff`.

## The level

`not quantified over the level` — the clause names two fixed integer matrices.

## Probe

`probe: 0 · none · 2026-11-23T18:00:16Z` — `lake env lean` on `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/FixedPoints/scratch/M/probe.lean` (after `tools/waitlean.sh`, clear at 17:59:50Z, no wait; no full check run in flight), bounded by `perl -e 'alarm shift; exec @ARGV' 900`; two warnings, both "declaration uses `sorry`" (l. 15, l. 23). Peak memory: maximum resident set size 5613355008 (peak memory footprint 136584792). The spec's §5 Lean block is the probe's text byte for byte (checked by a Python string comparison, `True`). Lean lines over 100 code points: 0.

## The one thing V₁ should look hardest at

Whether the SL(2, ℤ) → GL(2, ℝ) statement is the page's PSL object, and whether writing the second matrix as `T⁻¹ * A * T` (with the printed entries as a conjunct) is "the two matrices of (9.3)" rather than a neighbour. The spec's answer: the boundary action of M and −M coincide, so the SL fixed set is a PSL invariant of the lift; and the page itself introduces the second matrix as the product T⁻¹AT before printing its entries. A second, smaller look: the `def A` (a literal of mathlib types) against the alternative of inlining the subtype.

## Scan

Run 2026-11-23T18:03Z on both files (the brief's self-scan command):

```
<repo>/specs/RA-095a-fp.md:0
<repo>/specs/_UNIT-RA-FixedPoints.md:0
```

(exit 1 = clean). Every quoted run of the source in the spec reads `1` by `/usr/bin/grep -c -F` on the frozen copy.

## Files written

- `lean-papers/specs/RA-095a-fp.md`
- `lean-papers/specs/_UNIT-RA-FixedPoints.md`
- scratch: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/FixedPoints/scratch/M/probe.lean`, `probe.out` (the probe's output), and `render-served-pdf.txt` — a render of the served pdf (sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`), rebuilt by `pdftotext -layout https://qriemannian.ai/pdfs/root-atlas-modular-neighborhood.pdf <scratch>/M/render-served-pdf.txt`; a page dump, kept out of any commit. No `waits.log` was written (no wait occurred).

*The spec says what the paper says, and only that — we carry the unit together.*

## M-2 repair (RA-095a-fp)

- seat: M-2, repair loop 1 for RA-095a-fp; brief `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/FixedPoints/SEAT-M-2.md` (sha256 `4b36ff3c74ea2cc4ade60ca5445f3d32c90de458e68b59c82a77b3e37deb9cf9`, prefix equal to the dispatch's `4b36ff3c74ea2cc4`). **The first M brief, as read by this seat:** `…/units/FixedPoints/SEAT-M.md`, sha256 `d93bd49b4d3d0fb69ed463f2cedb6eea37d02cc858f2568c2cda8689864690e5` — equal to the digest SEAT-M-2.md names; read whole.
- edition read 2026-11-23T18:10:05Z: frozen copy `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/editions/B1-PUB-served-source-4467dd95.md` sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; pdf sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` — both equal to the brief's.
- priors preserved before the repair (digests checked at 18:10Z, equal to the brief's): `…/scratch/M-2/RA-095a-fp.pre-M2.md` (`245e2053…caf1ab9`), `…/scratch/M-2/_UNIT-RA-FixedPoints.pre-M2.md` (`fdfaf2fe…7b76a9c`).
- repair clock: 2026-11-23T18:11:11Z (the spec's `M-2 REPAIR` line, `SPEC-DRAFT-2` and the `spec_clock:` addition carry it).

**The reading.** `awk 'NR>=3018 && NR<=3034'` on the frozen copy: (9.4) closes at l. 3030, l. 3031 is empty, and l. 3032 opens with "respectively. So" (`/usr/bin/grep -c -F` → `1`; `grep -n` → l. 3032). V₁'s reading is right: the clause — whose last word assigns the first pair to A and the second to T⁻¹AT — ends at l. 3032, and every citation that ended it at 3031 is corrected. The spec's §2 verbatim block already printed l. 3018–3032 (`diff` against `sed -n '3018,3032p'` empty), so only its label changed. No correction candidate (the four `CANDIDATES-root-atlas-2026-11-23*.md` files cite no line in 3018–3034: `/usr/bin/grep -n -E` exit 1).

**Every citation changed, old → new** (`RA-095a-fp.md`, line numbers of the repaired file):
1. l. 10 header `locus:` — "source l. 3018–3031 (the clause itself l. 3026–3031; …)" → "source l. 3018–3032 (the clause itself l. 3026–3032; …; "respectively" l. 3032, l. 3031 blank)", and both ranges written: the dispatch's unit block (`COORDINATOR.md`, not edited) gives 3018–3030 with the clause at l. 3026–3030; the spec runs to l. 3032 because "respectively" stands there.
2. l. 15 `spec_clock:` — gains "· M-2 repair 2026-11-23T18:11:11Z" beside the first clock.
3. l. 19 §2 heading — "(source l. 3018–3031)" → "(source l. 3018–3032)".
4. l. 39 §2 prose — "respectively (l. 3031)" → "respectively (l. 3032)".
5. l. 110 docstring of `ra_095a_fp_A` — "Locus: B1-PUB.md l. 3026–3031" → "l. 3026–3032".
6. l. 118 docstring of `ra_095a_fp_conj` — "Locus: B1-PUB.md l. 3022–3031" → "l. 3022–3032".
7. l. 138 (was l. 136) §6 — "the passage l. 3031–3034" → "the passage l. 3032–3034" ("l. 3033" beside it unchanged, right).
8. Added, not a citation: l. 94's "(the probe's text, byte for byte" gains the exception for the two docstring numerals; l. 133 a note under the probe line that the statement text is the probed text. These two added lines shift §6 and §7 down by two: the `V1:` line is now l. 147, byte for byte the prior l. 145 (`diff` of the two lines empty), followed by `M-2 REPAIR` (l. 148) and `SPEC-DRAFT-2` (l. 149).

**This summary's own slipped lines, corrected by naming them** (the text above is left as written): l. 14, the leg row's locus "l. 3018–3031 (clause l. 3026–3031)", reads **l. 3018–3032 (clause l. 3026–3032)**; l. 17, "touches l. 3018–3031", reads **touches l. 3018–3032** (still none does). The probe line (l. 53) "The spec's §5 Lean block is the probe's text byte for byte" now holds outside the two docstring numerals only (evidence below).

**The statement text is unchanged.** The §5 Lean block of the prior spec and of the repaired spec, each with every `/- … -/` (docstrings included) and `--` comment removed, compared by Python and by `diff` (files in `…/scratch/M-2/`):

```
old block == probe.lean: True
stripped new == stripped old: True
stripped new == stripped probe.lean: True
--- diff of the two stripped §5 blocks (pre-M2 vs M-2):
diff exit 0
--- diff probe.lean vs M-2 §5 block:
14c14
< Locus: B1-PUB.md l. 3026–3031 · pdf `e08954fc` p. 72. -/
---
> Locus: B1-PUB.md l. 3026–3032 · pdf `e08954fc` p. 72. -/
22c22
< Locus: B1-PUB.md l. 3022–3031 · pdf `e08954fc` p. 72. -/
---
> Locus: B1-PUB.md l. 3022–3032 · pdf `e08954fc` p. 72. -/
diff exit 1
```

(the stripped text holds both `theorem`s and no `Locus`: `grep -c` → 2 and 0). No Lean was run in this pass (none permitted); the probe of record stays `probe: 0 · none · 2026-11-23T18:00:16Z`.

**Line check** (SEAT-M.md item 5, rerun on the repaired spec): `0 Lean line(s) over 100 code points`.

**The one thing V₁ should look at:** the header `locus:` (l. 10) now carries two ranges — the spec's 3018–3032 and the dispatch block's 3018–3030 — with the reason; confirm that the dispatch block's range is reported rather than adopted, and that nothing else in the spec still ends the clause before l. 3032 (`/usr/bin/grep -n '3031'` on the spec now hits only l. 10, 94, 133, 147, 148, each naming 3031 as the blank line or as the old value).

Scan, run on both files after this section was written: see the seat's return (the summary carries no scan pattern).
