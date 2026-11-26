# V₁ — spec fidelity, unit RootAtlas.FixedPoints (leg RA-095a-fp)

edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · pdf e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f · 2026-11-23T18:05:02Z

- seat: V₁, fresh context, leaf; brief `atlas-lean/units/FixedPoints/SEAT-V1.md` (sha256 `b0f6b3ac2f39b8b5c6b3097b6c66f175c7d01f645137ee49d1f14d6652e1f6cc`, prefix equal to the dispatch's `b0f6b3ac2f39b8b5`). Dispatch file `COORDINATOR.md` read at sha256 `97a50a51…` (equal to the brief's). Both digests above equal the brief's; mathlib pin read at `db584cd6d46c92f209a44c0f1c829460d327499d` (`git rev-parse HEAD` in `.lake/packages/mathlib`, equal to `lake-manifest.json`).
- order: the frozen copy first (§1.5 l. 278–315, §9.1 l. 3001–3041), then the signed neighbour (`RootAtlas/Cyclotomic/Challenge.lean` l. 262–305; `_V3-RA-Cyclotomic.md` §1.4, the finding at l. 80), then the spec `RA-095a-fp.md` and the summary `_UNIT-RA-FixedPoints.md`.

## Verdict

**V1-DRIFT — of locus only.** The formal reading and the proposed statement are the page's (every convention below confirmed); the spec's line ranges end one line early. The clause's last word, "respectively", is on l. 3032 (`/usr/bin/grep -c -F 'respectively. So'` → `1`, at l. 3032); l. 3031 is blank. The spec cites the clause as ending at l. 3031 and labels its verbatim block l. 3018–3031, while the block it prints is l. 3018–3032 (byte-equal by `diff` against `sed -n '3018,3032p'`, 15 lines).

- parse check: `0 Lean line(s) over 100 code points`
- level: `not quantified over the level` — the clause names two fixed integer matrices; (9.1)'s q ≥ 3 does not range in (9.4).
- true as printed: yes (exact script, below); no `V1-CC`.
- split: none reported, none found.

## The drift, line by line (printed line vs the spec's words)

The frozen copy: l. 3030 ends display (9.4); l. 3031 is empty; l. 3032 opens "respectively. So" — the word that assigns the first pair to A and the second to T⁻¹AT, which is the clause's content. Every spec citation that ends the clause or its block at 3031 should read 3032:

1. `RA-095a-fp.md` l. 10 (header `locus:`): "source l. 3018–3031 (the clause itself l. 3026–3031; …)" → l. 3018–3032 (the clause l. 3026–3032).
2. l. 19 (§2 heading): "Printed statement, verbatim (source l. 3018–3031)" — the block under it is l. 3018–3032 → (source l. 3018–3032).
3. l. 39 (§2 prose): "respectively (l. 3031)" → (l. 3032).
4. l. 110 (docstring of `ra_095a_fp_A`, part of the Lean block that becomes `Challenge.lean`): "Locus: B1-PUB.md l. 3026–3031" → l. 3026–3032.
5. l. 118 (docstring of `ra_095a_fp_conj`): "Locus: B1-PUB.md l. 3022–3031" → l. 3022–3032.
6. l. 136 (§6): "the passage l. 3031–3034" — the passage "So … one object …" begins on l. 3032 → l. 3032–3034 (the "(l. 3033)" beside it is right).
7. The same range in `_UNIT-RA-FixedPoints.md` l. 14 (the leg row) and l. 17 ("touches l. 3018–3031") — the summary is not the signed surface, but it should be carried with the spec.

The repair is mechanical (the two docstrings change only their trailing numeral, so the probe's elaboration is untouched; the parse count stays 0). Note for the coordinator: the brief's own leg line and `COORDINATOR.md`'s unit block give "3018–3030" and "l. 3026–3030"; both also end before l. 3032, so the author's 3031 was a step toward the right line rather than a copy of the block.

Every other line citation in the spec reads true at the frozen copy: (9.2) l. 3010; φ's second occurrence l. 3012–3013; ∂ℍ l. 3018; "it moves" l. 3018–3020; (9.3) l. 3022–3024 (T l. 3022, A l. 3023, T⁻¹AT l. 3024); "the two matrices of (9.3)" l. 3026 (`grep -c -F` → 1); "their fixed-point pairs are" l. 3027 (→ 1); (9.4) l. 3029–3030; "a conjugacy invariant and a non-invariant" l. 3033; §1.5 l. 280–282 (traces up to sign; the spec's quoted run on l. 281 → 1), l. 287–288 (fixed-point form, discriminant t² − 4), l. 291–292 (φ the golden ratio). pdf p. 72: `pdftotext -layout -f 72 -l 72` holds the §9.1 heading, (9.3), "fixed-point pairs are", (9.4) and "respectively. So" (3 of 3 probe patterns on p. 72, 0 on pp. 71 and 73; piped, no page file written).

## Conventions confirmed (each against the page)

- **The matrices are terms.** A is the printed (2 1; 1 1) of l. 3023 as a term of `SL(2, ℤ)`; T is mathlib's `ModularGroup.T`, read at the pin: `⟨!![1, 1; 0, 1], _⟩` (`SpecialLinearGroup.lean:829`), the T of l. 3022. The second matrix is the term `T⁻¹ * A * T` (group inverse in SL(2, ℤ), whose matrix is (1 −1; 0 1), `ModularGroup.coe_T_inv`), and the theorem `ra_095a_fp_conj` carries as its first conjunct that its matrix is the printed `!![1, 1; 1, 2]` of l. 3024. That is the page's "the two matrices of (9.3)" (l. 3026): the page writes the second as T⁻¹AT and gives its entries in the same display, and the statement holds both, so under any other (9.3) the statement changes — the V₃ reader's test (`_V3-RA-Cyclotomic.md` l. 80), which the signed neighbour failed and this statement passes. The conjunct is printed text ((9.3)'s third display), so it is not stronger than the page; it is within the leg's locus (l. 3022–3024 lies inside 3018–3032).
- **The action is the page's.** "a set on which the group acts" (l. 3018) — the boundary ℝ ∪ {∞}. Read at the pin, `ProjectiveLine.lean:128`: `instGLAction := (equivProjectivization K).mulAction (GL (Fin 2) K)`, where `equivProjectivization` sends t ↦ [t : 1], ∞ ↦ [1 : 0] and [v₀ : v₁] ↦ v₀/v₁ (∞ when v₁ = 0), and GL acts on Fin 2 → K by the matrix–vector product. Its point forms, read at l. 142–154: g • ∞ = g₀₀/g₁₀ (∞ when g₁₀ = 0); g • k = (g₀₀k + g₀₁)/(g₁₀k + g₁₁) (∞ when the denominator is 0). That is z ↦ (az + b)/(cz + d) on ℝ ∪ {∞}, ∞ included — the Möbius action of a matrix on the boundary, a left action. SL(2, ℤ) enters through `Matrix.SpecialLinearGroup.mapGL ℝ = toGL.comp (map (algebraMap ℤ ℝ))` (`GeneralLinearGroup/Defs.lean:284`), the entrywise cast, so the GL element has the printed integer entries. ℝ rather than ℚ: φ is irrational (script), so `OnePoint ℚ` cannot hold the pairs; the boundary of l. 3018 is ℝ ∪ {∞}, so ℝ is also the page's own choice. The `DecidableEq ℝ` the instance takes is classical; any instance gives the same action.
- **The whole fixed set.** `MulAction.fixedBy (OnePoint ℝ) g` is `{x | g • x = x}` over all of `OnePoint ℝ` (`GroupAction/Defs.lean:122`), ∞ included; each theorem equates it with the printed two-element set, coerced by `OnePoint.some` (`Basic.lean:74`, the `CoeTC` at l. 81). So each statement says both that the printed points are fixed and that nothing else is — ∞ in particular. "Pair" read as the printed brace-set, unordered; the page assigns no order within a pair. "respectively" is carried by the two theorems' names and bodies: the first pair with A, the second with T⁻¹AT, as printed.
- **φ and the printed points.** `Real.goldenRatio` is `abbrev (1 + √5) / 2` (`GoldenRatio.lean:37`), the page's φ of (9.2) l. 3010 and §1.5 l. 291–292. `-Real.goldenRatio⁻¹` parses as −(φ⁻¹), the page's −φ⁻¹ (and (−φ)⁻¹ is the same real in any case). `(-1 ± Real.sqrt 5) / 2` is the page's ½(−1 ± √5).
- **The sign convention.** The page: "Traces are taken up to sign throughout" (l. 280); the class sentence names "lie in one conjugacy class of $\mathrm{PSL}(2,\mathbb Z)$" (l. 3026). The statement lives in SL(2, ℤ) mapped to GL(2, ℝ). M and −M give the same Möbius map (script: equal for both matrices), equivalently the scalar −1 fixes every line of ℝ², so the fixed set of an SL lift depends only on its PSL image: the set the statement names is the PSL object of the page. The statement takes the printed lifts and states no sign clause, and none is needed, since the page prints none for (9.4). Confirmed as the spec argues it.
- **The trap.** Hypotheses: none. Neither theorem assumes the fixed-point equation, its quadratic c z² + (d − a) z − b = 0, or that ∞ is not fixed; all three are the proof's work (the spec names `fixpointPolynomial_aeval_eq_zero_iff`, read at the pin l. 176, and `smul_infty_eq_ite` as the route). Nothing the page does not print is assumed.
- **Not weaker, not stronger.** Not weaker: the matrices, the action and the whole boundary fixed set are all terms. Not stronger: each right side is exactly the printed pair; the extra conjunct is printed (9.3); the definition of A adds only det = 1, which membership in PSL(2, ℤ) (l. 3026) presupposes. §6's exclusions (the class and trace clauses, (9.5), the systole sentence of l. 3012–3013, the "it moves" reading, the sign invariance) are correctly left out and correctly assigned.

## Definitions the spec introduces (one line each)

- `RootAtlas.FixedPoints.A : SL(2, ℤ) := ⟨!![2, 1; 1, 1], by rw [Matrix.det_fin_two_of]; norm_num⟩` — defining locus (9.3), l. 3023 (`grep -c -F` on the A display → 1). **The paper's object**: the printed matrix, entry for entry; the only addition is the determinant proof (2·1 − 1·1 = 1, script), which the page's PSL(2, ℤ) requires; it carries nothing about fixed points and makes nothing easier. The inline-subtype alternative the summary offers would be the same statement; no preference on fidelity grounds.
- The action: **no in-unit definition** — mathlib's `OnePoint.instGLAction`, read at the pin (above); the page's action.
- `T`: **no in-unit definition** — mathlib's `ModularGroup.T`, read at the pin; the page's T.

## True as printed

Exact script `scratch/V1/check_94.py` (sympy 1.14.0; output `scratch/V1/check_94.out`): det T = det A = 1; T⁻¹AT = (1 1; 1 2) as printed; both traces 3; the Möbius maps of M and −M coincide for both matrices; A's finite fixed points are ½(1 ± √5) = {φ, −φ⁻¹}, ∞ is not fixed (A·∞ = 2); T⁻¹AT's finite fixed points are ½(−1 ± √5), ∞ is not fixed (∞ ↦ 1); each fixed point was checked in the Möbius equation itself, not only in the quadratic; T⁻¹ (z ↦ z − 1) carries the first pair to the second; φ is not rational. The printed clause is true; no correction candidate. `CANDIDATES-root-atlas-2026-11-23.md` has no citation of l. 3018, 3030, 3031 or 3032 (`/usr/bin/grep -n -E` → no hit).

## Names (classifier re-run, 2026-11-23T18:06:41Z)

`tools/ledger_names.py` at the pin, eleven names, all FOUND: `MulAction.fixedBy` (`GroupAction/Defs.lean:122`), `Matrix.SpecialLinearGroup.mapGL` (`GeneralLinearGroup/Defs.lean:284`), `OnePoint.instGLAction` (`ProjectiveLine.lean:128`), `ModularGroup.T` (`SpecialLinearGroup.lean:829`), `ModularGroup.coe_T` (:839), `ModularGroup.coe_T_inv` (:842), `Real.goldenRatio` (`GoldenRatio.lean:37`), `Real.sqrt` (`Sqrt.lean:112`), `OnePoint` (`Basic.lean:55`), `OnePoint.some` (`Basic.lean:74`), `Matrix.det_fin_two_of` (`Determinant/Basic.lean:814`). The spec's §5 Lean block equals `scratch/M/probe.lean` byte for byte (Python string comparison, `True`). No Lean was compiled by this seat.

## Rules carried

- Print-only: the spec and the summary call no clause print-only or not in the record (`/usr/bin/grep -n -i -E 'print-only|not in the record|print only'` on both → no hit, exit 1); no root grep was owed.
- Quotes: every quoted run above is one physical line of the frozen copy and reads `1` by `grep -c -F`: "the two matrices of (9.3)" (l. 3026), "their fixed-point pairs are" (l. 3027), "respectively. So" (l. 3032), "a set on which the group acts" (l. 3018), "lie in one conjugacy class of $\mathrm{PSL}(2,\mathbb Z)$" (l. 3026), "Traces are taken up to sign throughout" (l. 280).
- Moved draft: the spec cites only the frozen copy and the pdf, both at their digests; nothing moved.
- Brief header vs body: the body names no unit, module, file or digest its header does not; no mismatch. (The brief's leg range 3018–3030 is the locus point above, not a header mismatch.)
- Page dump: none written; the pdf was read by `pdftotext -layout -f 72 -l 72 … -` piped to `grep`.

## Scan

Run 2026-11-23T18:08:49Z, the brief's self-scan command, on both files:

```
<repo>/specs/_V1-RA-FixedPoints.md:0
<repo>/specs/RA-095a-fp.md:0
```

(exit 1 = clean). The verdict line appended to `RA-095a-fp.md` at 2026-11-23T18:08:46Z is its last line (l. 145), under `## 7. Status` and the `SPEC-DRAFT` line; nothing above it was edited.

## Working files a later stage should read

- `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/FixedPoints/scratch/V1/check_94.py` and `check_94.out` — the exact check of (9.3)–(9.4) on the boundary.

*The statement is the page's; the numbers that point at the page need one line more — we carry it back together.*

## V₁-2 (RA-095a-fp, after the M-2 repair)

edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · pdf e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f · 2026-11-23T18:15:37Z

- **Briefs and spec as read.** First brief `units/FixedPoints/SEAT-V1.md` sha256 `b0f6b3ac2f39b8b5c6b3097b6c66f175c7d01f645137ee49d1f14d6652e1f6cc` (equal to the digest the repeat brief names); this seat's brief `SEAT-V1-2.md` sha256 `bb0434ee4b4b5b1ee8f13b4a1527976b72e064b010758100d2302128703956c3`; spec `RA-095a-fp.md` read at sha256 `a1deb09a3eba9028a8b3def181f692f97f4163f12a209a55281354e3f61485b9` (equal to the brief's). Both edition digests equal the briefs'.
- **Order of reading.** The print first (frozen copy l. 3001–3041 with numbers, §1.5 l. 278–315), then the spec above its first `V1:` line (`awk '/^V1:/{exit} {print}'`), then the pin. The spec's foot (l. 147–149: the first V₁ line, the M-2 REPAIR line, SPEC-DRAFT-2) was read only after the judgment below was formed — with one disclosure: the `grep -n '^V1:'` I ran to find the cut line printed the first V₁ line's text to my screen before I read the spec body. Every item below was derived afresh from the print and the pin; none rests on that line. Of this file above this section I read nothing but its last four bytes (an `od` check that it ends in a newline).
- **Verdict: V1-GREEN.** Parse check: `0 Lean line(s) over 100 code points`. Level: `not quantified over the level` (two fixed integer matrices; no q, p or level ranges in the clause).
- **Locus.** Each cited line read at the frozen copy: l. 3018 (∂ℍ = ℝ ∪ {∞}), l. 3022–3024 (9.3) with A at l. 3023 and T⁻¹AT at l. 3024, l. 3026 ("the two matrices of (9.3) lie in one conjugacy class", grep -c 1), l. 3027 ("have trace $3$, while their fixed-point pairs are", grep -c 1), l. 3029–3030 (9.4), l. 3031 blank, l. 3032 the clause's last word, respectively; (9.2) at l. 3010; §1.5 l. 280–282, 287–288, 291–292; §6's l. 3012–3013, 3018–3020, 3033, 3032–3034. The spec's §2 block is byte-identical to l. 3018–3032 (`cmp`, scratch `print-3018-3032.txt` vs `spec-block.txt`). Docstrings: A at l. 3023; first pair l. 3026–3032; second pair l. 3022–3032 — all correct. "pdf p. 72" is the physical page (`pdftotext -f 72`; printed folio 71), the RA lane's convention (RA-090 cites physical pages); (9.3), (9.4) and the clause stand on that page.
- **The matrices are terms.** "The two matrices of (9.3)" are A and T⁻¹AT (T, the third, has trace 2; l. 3026–3027 says both have trace 3). A is the definition below; the second is the product `T⁻¹ * A * T` in SL(2, ℤ), with the conjunct that its underlying matrix is `!![1, 1; 1, 2]` — the printed third display, l. 3024, inside the leg's locus. Both the page's name and the page's entries are terms; neither is a neighbour.
- **Definition `RootAtlas.FixedPoints.A : SL(2, ℤ) := ⟨!![2, 1; 1, 1], _⟩`** — the paper's object: the printed matrix of l. 3023 entry for entry; the subtype adds only det = 1, which the page's PSL(2, ℤ) (l. 3026) already requires; it carries no fixed-point information. The name does not collide under `open ModularGroup` (that namespace defines only `S` and `T` at `SpecialLinearGroup.lean` l. 825, 829).
- **Objects taken from mathlib, read at the pin (not introduced):** `ModularGroup.T` = `⟨!![1, 1; 0, 1], _⟩` (`SpecialLinearGroup.lean` l. 829–830) = the T of l. 3022. `Real.goldenRatio` = `(1 + √5) / 2` (`GoldenRatio.lean` l. 37, an abbrev) = φ of (9.2) l. 3010 and §1.5 l. 291–292. `-Real.goldenRatio⁻¹` parses as −(φ⁻¹), the printed −φ⁻¹. `(-1 ± Real.sqrt 5) / 2` is the printed ½(−1 ± √5).
- **The action is the page's.** `OnePoint.instGLAction` (`ProjectiveLine.lean` l. 128–129) is `(equivProjectivization K).mulAction (GL (Fin 2) K)`; `equivProjectivization` (l. 85–89) sends t ↦ [t : 1], ∞ ↦ [1 : 0], and back [v] ↦ v₀/v₁, or ∞ when v₁ = 0; the projective action is g • [v] = [g • v] (`Projectivization/Action.lean` l. 63–65), g • v the matrix–vector product. So it is z ↦ (az + b)/(cz + d) on ℝ ∪ {∞}, ∞ included — `smul_some_eq_ite` (l. 151–153) and `smul_infty_eq_ite` (l. 142–143) read the same. `mapGL ℝ` (`GeneralLinearGroup/Defs.lean` l. 284–285) is `toGL.comp (map (algebraMap ℤ ℝ))`, the entrywise cast.
- **The whole fixed set.** `MulAction.fixedBy` (`GroupAction/Defs.lean` l. 122–123) is `{x | m • x = x}`, the whole fixed set on `OnePoint ℝ`; each theorem equates it with the printed two-element set, so each printed point is fixed, nothing else is, and ∞ is not — for A and for T⁻¹AT respectively, matching the page's order. The page's braces are set braces; a set equality is the faithful reading of "pair".
- **The sign convention.** The page's group is PSL(2, ℤ) (l. 3026) with traces up to sign (§1.5 l. 280–282). The statement uses SL(2, ℤ) lifts mapped into GL(2, ℝ); −1 acts on `Fin 2 → ℝ` by negation and [−v] = [v], so fixedBy of −M equals fixedBy of M: the set stated is a function of the PSL(2, ℤ) image, the page's object. The exact script below agrees for both matrices.
- **The trap.** Neither theorem has a hypothesis. The Möbius fixed-point equation, its quadratic and the exclusion of ∞ are all left to the proof; nothing the page does not state is assumed.
- **True as printed (V1-CC not owed).** `scratch/V1-2/check_fp.py` (sympy, exact): T⁻¹AT = [[1, 1], [1, 2]] as printed; det 1, trace 3 for both; A: ∞ not fixed, finite fixed set {½ ± ½√5} = {φ, −φ⁻¹}; T⁻¹AT: ∞ not fixed, finite fixed set {−½ ± ½√5} = the printed pair; −M gives the same set for each.
- **Strength.** Not stronger: two set equalities with the printed pairs, plus the printed entries of l. 3024. Not weaker: the matrices are terms, the action is the boundary action with ∞, and the whole fixed set is stated, so a different (9.3) would change the statement.
- **Statement text vs the probe.** `diff scratch/M/probe.lean` against the spec's §5 block (extracted to `scratch/V1-2/spec-lean-block.lean`): only the two docstring locus lines differ (3031 → 3032); the statement text is the probed text. No Lean run here (none permitted).
- **Names.** Classifier re-run on the nine statement names (`MulAction.fixedBy`, `Matrix.SpecialLinearGroup.mapGL`, `OnePoint.instGLAction`, `ModularGroup.T`, `Real.goldenRatio`, `Real.sqrt`, `OnePoint`, `Matrix.SpecialLinearGroup`, `Matrix.det_fin_two_of`): all FOUND, at the lines the spec's table gives.
- **Print-only.** The spec calls nothing print-only or not in the record; no grep owed.
- **The foot, read after judgment.** The first V₁'s drift was of locus only; the M-2 repair moved the clause's end to l. 3032 at the header, §2 heading, §2 prose, both docstrings and §6; I find all of them reading 3032, and nothing else of the statement changed.
- **Scratch (`units/FixedPoints/scratch/V1-2/`):** `check_fp.py` (the exact check); `print-3018-3032.txt`, `spec-block.txt` (the cmp pair); `spec-lean-block.lean` (the spec's §5 block); `render-pdf-p72.txt` — a render of the served pdf (sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`), rebuilt by `pdftotext -layout -f 72 -l 72 qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf render-pdf-p72.txt`; keep it out of the commit.
