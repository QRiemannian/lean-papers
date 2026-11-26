# V₁ — spec fidelity, unit RA-QuadInt (`RootAtlas/QuadInt`; leg RA-078)

edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T11:36:19Z

Both digests equal the brief's and the spec's. Paper read first (`B1-PUB.md` l. 2195–2445 by `sed -n`, then l. 2412–2442 and l. 278–288 numbered by `awk`, then the served pdf physical pp. 58–59 by `pdftotext -layout`), the spec after. Seat: V₁ fresh context, brief `units/QuadInt/SEAT-V1.md` (sha256 `90d67a3d…a8607c377`, checked at start). Clocks from `date -u`.

## Per-leg verdict table

| leg | verdict | clock | one line |
|---|---|---|---|
| RA-078 | **V1-DRIFT** (locus citations only) | 2026-11-23T11:41:29Z | The four theorems and three definitions say what Prop 7.8 prints — same domain, same convention, no hypothesis carrying the hard step, nothing stronger or weaker; but the spec's line citations inside l. 2419–2441 run one line off in many places, and one quote's single grep hit is an unrelated line (l. 2035). Mechanical; no Lean text changes. |
| RA-078 split | **V1-SPLIT-WRONG** (track, do not count) | 2026-11-23T11:41:29Z | The Lean is right to leave the scan sentence unstated, but the paper itself leans on that sentence as a complete list — l. 204–205 cites "the two first coming apart at $t = 15$ (Proposition 7.8)" — so it wants a tracked computed sub-leg `RA-078b-scan` (OPEN, grade C, uncounted), the shape RA-075/RA-076 already have. |

Lean line check (the brief's command, 11:39:03Z): `0 Lean line(s) over 100 code points`.

## The faithful content (confirmed, clause by clause)

**Definitions (grade A-local — each checked as a statement).**
- `IsReciprocalTrace t` — ∃ M ∈ SL(2,ℤ), tr M = t ∨ tr M = −t, `IsConj` (mk M) (mk M)⁻¹ in `PSL(2, ℤ)`. The paper's object: "A hyperbolic class $[M]$ is called *reciprocal*" (l. 2209) "when $[M] = [M^{-1}]$" (l. 2210), in PSL(2,ℤ), with "Traces are taken up to sign throughout" (l. 280). Conjugacy in the quotient is literally equality of PSL classes; trace ±t is the lift of a trace up to sign; for t ≥ 3 every such element is hyperbolic, so the print's "hyperbolic" costs nothing. The existential reading of "trace $t$ is reciprocal" (l. 2422) is the paper's own usage (Thm 7.4, "Some class of trace", l. 2320) and the only reading (a)'s printed argument supports. Not the neighbours *has a symmetric representative* (Thm 7.1 (iii), l. 2244) or *t² − 4 a sum of two squares* (Thm 7.4) — either would hand (a) the hard step. mathlib check: `PSL(2, ℤ)` is the scoped notation for `Matrix.ProjectiveSpecialLinearGroup (Fin 2) ℤ`, an `abbrev` for `SL(2,ℤ) ⧸ Subgroup.center` (`ProjectiveSpecialLinearGroup.lean` l. 33–37, read 11:39Z), so `QuotientGroup.mk M : PSL(2, ℤ)` is the image in the quotient. Not vacuous for t ≥ 3 (false at non-threading traces, true at threading ones).
- `IsUnitPair d x y` — x² − dy² = ±4. For squarefree d > 1 this is exactly the unit group of the maximal order of ℚ(√d) in the coordinates (x + y√d)/2: d ≡ 1 (mod 4) gives x ≡ y (mod 2) (the ℤ[(1+√d)/2] shape); d ≡ 2, 3 (mod 4) forces x, y even (the ℤ[√d] shape: y odd would make d a square mod 4). In (a) and in the converse, `hfd` + `Squarefree d` with t ≥ 3 force d > 0, f ≠ 0, and d ≠ 1 (t² − 4 lies strictly between (t−1)² and t²), so the encoding is exact on every kernel the hypotheses admit. It is the print's coordinate form, (7.21) l. 2433–2434.
- `IsFundUnit d u v` — a unit pair, (u + v√d)/2 > 1, every unit pair ± a ℤ-power of it. The paper's "fundamental unit of" the field (l. 2420; convention "Fundamental units are indexed by field discriminant, $\varepsilon_D$", l. 286) — the generator > 1 of the units modulo ±1, unique since √d is irrational. Indexing by the squarefree kernel d rather than the field discriminant D names the same field and the same unit group (for d ≡ 2, 3 mod 4, D = 4d and (x + y√D)/2 = (x + 2y√d)/2); at the one printed index, 221 ≡ 1 (mod 4), d = D = 221. Satisfiable for every admitted d (t = 3: `IsFundUnit 5 1 1`; t = 6: `IsFundUnit 2 2 2`).

**The ring N(ε) is read in — the field, and the design key QI is the neighbour.** The print says "the fundamental unit of $\mathbb Q\bigl(\sqrt{t^2-4}\bigr)$" (l. 2420), "the squarefree part of $t^2-4$" (l. 2423), and (7.21) passes from N(ε₂₂₁) = +1 to "so $x^2 - 221\,y^2 = -1$ is not solvable" — the kernel reading. My own exact-integer scan (`scratch/V1/v1scan78.py`, written fresh, run 11:38:54Z) over 3 ≤ t ≤ 60: reciprocal traces (symmetric witness) {3, 6, 7, 11, 15, 18, 27, 34, 38, 39, 43, 47, 51}; failures of *reciprocal ⇔ norm −1* under the field reading **{15, 39, 43}**, as printed; under the QI order ℤ[(t + √(t²−4))/2] and under ℤ[√(t²−4)] the failures are the twelve traces {6, 7, 11, 15, 18, 27, 34, 38, 39, 43, 47, 51}, contradicting the print's list; the (−4)-form and the (−1)-form on the kernel agree at every t in the window (assert); no t has norm −1 without reciprocity (consistent with (a)). The inventory's design key **QI** ("units of the order ℤ[(t + √(t² − 4))/2]", `CLAIM-INVENTORY-root-atlas-v0.3.md` l. 91, carried on the RA-078 row l. 208) is the neighbour; M's field reading is the paper's object. *(For the coordinator: the QI key text itself is the design's to correct; noted here, not edited.)*

**(a) `ra_078_a`.** Hypotheses: `ht` ← "Let $t \ge 3$ and" (l. 2419); `hfd`, `hd` ← the field ℚ(√(t²−4)) = ℚ(√d), d "the squarefree part" (l. 2420, l. 2423); `hε` ← "let $\varepsilon$ be the fundamental unit of" (l. 2420); `hN` ← "If $N(\varepsilon) = -1$" (l. 2422), N = (u² − dv²)/4 as at (7.21). None carries the hard step (the trap): the prime condition, the two-squares facts and reciprocity are all conclusions. The three extra conclusions are the print's own "Indeed …" chain (l. 2422–2424), read with the prime factors as the subject of "hence a sum of two squares" — the natural parse, and no stronger than the print (the squarefree part being a sum of two squares is a proof step between them, rightly not a separate claim). Not vacuous: t = 3 (d = 5, (1 + √5)/2) and t = 6 (d = 2, 1 + √2) satisfy every hypothesis. `hε` idle for the proof — carried because it is what ε is; this makes the statement no weaker than printed.

**(b) `ra_078_b_converse_fails`.** "The converse fails" (l. 2426), the converse written with (a)'s own objects; ∀ over (f, d, u, v) is equivalent to the print's single ε since ε is unique. Cannot be discharged vacuously: refuting the universal needs a real `IsFundUnit` witness (221, 15, 1).

**(b) `ra_078_b_fifteen`.** (7.19): 221 = 13·17 = 5² + 14² = 11² + 10² ✓. "so reciprocity holds and is realised, through the second representation, by" (7.20): (2·2 − 15)² + (2·5)² = 121 + 100 = 221 is (7.12) at a = 2, b = 5 (the second representation 11² + 10²); M = [[2, 5], [5, 13]], det 26 − 25 = 1, trace 15; S M S⁻¹ = M⁻¹ checked in integers (scan) — "realised" read through (7.3) "as an identity of matrices" (l. 2219), with `ModularGroup.S` = `!![0, -1; 1, 0]` = (7.1) (mathlib `SpecialLinearGroup.lean` l. 825–826, read 11:39Z). (7.21): 15² − 4 = 221 squarefree, `IsFundUnit 221 15 1` true (the only unit pair with 0 < y and (x + y√221)/2 ≤ (15 + √221)/2 is (15, 1); scan), 15² − 221 = 4, N = +1 ✓. "so $x^2 - 221\,y^2 = -1$ is not solvable" stated in that exact (−1)-form ✓. "Both prime factors of $221$ are $\equiv 1 \pmod 4$" ✓ (13, 17); with N = +1 beside it, that is "not sufficient".

**(b) `ra_078_b_fails`.** "fails at $t = 15$, $t = 39$ and $t = 43$" (l. 2428): at each, reciprocal ∧ no unit of norm −1 in the maximal order of ℚ(√d). 39² − 4 = 1517 = 37·41, 43² − 4 = 3²·205, 205 = 5·41, all squarefree as stated ✓. The (−4)-form on the negative side is not weaker than the print's negative Pell equation: it implies the (−1)-form by doubling, and for squarefree d the converse holds by the cube (x³ + 3xy²d = 4x(dy² − 1), 3x²y + y³d = 4y(dy² − 3), each ≡ 0 mod 8 when x, y, d are odd — re-derived here). Witnesses exist: !![2,5;5,13], !![34,13;13,5], !![26,21;21,17], det 1 each (scan). Stated at each named t, never as *only there* — the print says no *only*.

**Sign convention — confirmed.** PSL(2,ℤ) with trace ±t in the definition (the print's own words, l. 280 and l. 2209–2210); (7.20) as an SL(2,ℤ) matrix identity (the print's (7.3), "as an identity of matrices"). M's remark that the −M⁻¹ alternative is idle for any g (tr(gMg⁻¹) = tr M, tr(−M⁻¹) = −tr M, tr M ≠ 0) is correct and is not used in any statement.

**No cross-unit imports.** The Challenge imports `Mathlib` only; the three definitions are restated in-unit; Theorems 7.1/7.4 (RA-070/073) and Example 7.7 (RA-077) are not hypotheses.

**Vacuity.** None of the four statements can be discharged for a reason other than the paper's: (a) has satisfiable hypotheses; the converse-negation needs a genuine fundamental unit; the two (b) conjunctions have no hypotheses.

## The drift — locus citations (RA-078 goes back to M with these exact words)

The leg's locus header (l. 2413–2441) and the pdf pages (physical 58–59, folios 57–58; pdf p. 58 line 39 the head, p. 59 line 8 (7.19), line 18 (7.21) — all as the spec says) are right. Inside the range the spec cites lines one off. Read with `awk 'NR>=2412 && NR<=2442 {printf "%d: …"}'` on the digest above (11:39:28Z): the proposition's head "**Proposition 7.8 …** *Let $t \ge 3$ and" is l. **2419**, and its last line "sufficient.*" is l. **2437**.

| spec says | printed words | the line they are on |
|---|---|---|
| §1 "statement block l. 2420–2436"; §2 "l. 2420–2436:" (the verbatim block it heads is byte-identical to l. 2419–2437, `diff` 11:39:28Z) | the proposition | **2419–2437** |
| §5 `ht` — "Let $t \ge 3$ and" (l. 2420) | "Let $t \ge 3$ and" | **2419** |
| §3 / §5 "let $\varepsilon$ be the fundamental unit of" (l. 2420–2421); `hfd`, `hd` "(l. 2421, …)" — l. 2421 is the blank `>` line | the field ℚ(√(t²−4)) | **2420** |
| §3 table, second half of the scan sentence, l. 2427 | "fails at $t = 15$, $t = 39$ and $t = 43$" | **2428** |
| §3 "the negative Pell equation" (l. 2427) | split across the line break: "the negative Pell" / "equation" | **2427–2428** — and the quote's single `grep -c -F` hit is l. **2035**, an unrelated earlier sentence ("the first three solutions of the negative Pell equation of"), not the locus |
| §3 table "(7.21) … 2432–2434"; definitions table "(7.21), l. 2432–2433" | the coordinate form ε₂₂₁ = (15+√221)/2, N = (225−221)/4 (l. 2432 is "*while*") | **2433–2434** |
| §3 table and §3 ring paragraph, "so $x^2 - 221\,y^2 = -1$ is not solvable" (l. 2434) | same | **2435** |
| §3 table "Both prime factors … not sufficient", 2434–2436 | same | **2435–2437** |
| §6 "the classical necessary condition for $N(\varepsilon) = -1$" (l. 2435) | same | **2436** |
| §1 "closing prose l. 2438–2441"; §6 "The honest law …" (l. 2438) | "The honest law is therefore that reciprocity is a sum-of-two-squares condition" | **2439** |
| §6 "strictly weaker" "running onto l. 2439" | "strictly weaker" / "than norm $-1$" | **2439–2440** |
| §6 "is the trace at which the two conditions first" (l. 2439), "ending on l. 2440" | same; "come apart." | **2440**, ending on **2441** |
| §3 sign paragraph and definitions table, "Some class of trace", l. 2321 | "Some class of trace" | **2320** |
| §1 "§7.2 l. 2309–2313 ((7.12))" | (7.12) itself | **2314** (2309–2313 is its lead-in) |
| §1 / §3 the ±M⁻¹ remark, l. 2224–2226 | "In $\mathrm{PSL}(2,\mathbb Z)$ one must also allow …" | **2223–2225** |
| §1 "§7.3's opening prose l. 2415–2418" | three lines of prose (2418 blank) | **2415–2417** |

Cited correctly (checked): l. 280–282, 286–287, 2209–2211, 2210, 2219, 2219–2226, 2244, 2320–2328, 2397–2411, 2413, 2415, 2417, 2422, 2422–2424, 2423, 2426, 2426–2427, 2429, 2430–2431. The fix touches no Lean text and no reading; it is the record's pointers to the frozen digest.

## The split — `RA-078b-scan` (V1-SPLIT-WRONG: track it, do not count it)

M did not split and asked V₁ to sign off (unit summary, "No sub-leg was cut for the scan sentence"). I agree the **Lean** is right to leave the scan sentence unstated: its first half is Theorem 7.4 on a window (RA-073), and the completeness of the failure list needs non-reciprocity at every other trace of the window — the hard direction of Theorems 7.1/7.4 (RA-070/073), which this leg may neither import nor assume, and for which the print offers only "the machine scan", no argument. Adding *exactly* or *only* to the A-local statements would be drift. But the sentence is a printed claim the paper **leans on as complete**: the introduction says "the two first coming apart at $t = 15$ (Proposition 7.8)" (l. 205), and §7.3's closing prose says t = 15 "is the trace at which the two conditions first" come apart (l. 2440–2441). Neither is carried by any leg as the inventory stands (RA-078 row l. 208 is the only row; its "exactly" is the design's paraphrase). So the scan sentence should be a tracked sub-leg in the computed lane — the shape RA-075/RA-076 already have ("threading search", grade C): **`RA-078b-scan`, OPEN, grade C, uncounted in the A-local tally**, carrying (i) Theorem 7.4's criterion over 3 ≤ t ≤ 60 with no failures, (ii) the failure set of *reciprocal ⇔ negative Pell* in the window equal to {15, 39, 43} under the field reading, whence (iii) the "first … at $t = 15$" of l. 205 and l. 2440. Not a CC: my scan reproduces (ii) exactly and the first disagreement at 15 (reciprocity computed through the symmetric-witness criterion, which is reciprocity by Thm 7.1). The four A-local theorems stand unchanged.

## The CCs
None. M marked no CC-CANDIDATE, and I add none: every printed clause the leg states is true in the served edition (the scan above; the cube argument; `IsFundUnit 221 15 1`), and the printed statement is neither false nor vacuous under the paper's definitions.

## Findings outside the verdict (non-blocking, for L)
- **Route note, spec §4 "Routes" and the unit summary's dev note:** "y√d < η + 1 ≤ μ + 1 bounds y (y = 1 only, at t = 15, 39, 43 …)". At t = 43, f = 3, μ = (43 + 3√205)/2 ≈ 42.98, so y√205 < 43.98 admits **y ∈ {1, 2, 3}**, not y = 1 only; the conclusion still holds (205·4 − 4 = 816 and 205·9 − 4 = 1841 are not squares; scan, bound y²d ≤ (t+1)²). At t = 15 and t = 39 the bound does give y = 1. Not part of any statement.
- **Quote check (the brief's command, each run against `B1-PUB.md`, 11:39:21Z):** 29 distinct double-quoted runs in the spec outside its code and verbatim blocks; each reads `1` by `/usr/bin/grep -c -F`. One of them reads 1 at the wrong place — "the negative Pell equation", hit at l. 2035 (named in the drift table). Quote list: `scratch/V1/quotes.txt`.
- **Names (classifier of record, 11:39:15Z):** `IsConj` FOUND `_root_` Conj.lean:32 · `QuotientGroup.mk` FOUND Coset/Defs.lean:161 · `ModularGroup.S` FOUND SpecialLinearGroup.lean:825 · `Squarefree` FOUND Squarefree/Basic.lean:42 · `Matrix.ProjectiveSpecialLinearGroup` FOUND ProjectiveSpecialLinearGroup.lean:33 · `Matrix.trace` FOUND Trace.lean:45 · `Real.sqrt` FOUND Real/Sqrt.lean:112 · `Nat.Prime` FOUND Nat/Prime/Defs.lean:42 — every declaration the statement block names resolves.

## "Print-only" greps (root `Orchestrator/Papers/B1/`, binary `/usr/bin/grep`, 11:39:28Z)
- `/usr/bin/grep -rn 'machine scan' Orchestrator/Papers/B1/` → **3** hits: `draft/section-7.md:235`, `draft/B1-FULL.md:2388`, `draft/B1-PUB.md:2426` — the same printed sentence in three drafts, as M's sentence names.
- `/usr/bin/grep -rn 'le t \\le 60' Orchestrator/Papers/B1/` → **4** hits: the same three plus `draft/section-7.md:456` (a list of windows naming 3 ≤ t ≤ 60 against Prop. 7.8), as M's sentence names.
- `awk 'NR>=3699' …/B1-PUB.md | /usr/bin/grep -c 'Proposition 7\.8'` → **0** (Appendix A, headed at l. 3699, has no row for Prop 7.8), as M says. One further hit M's print-only sentence does not need but the split does: `B1-PUB.md:205` (the introduction's "first coming apart at $t = 15$ (Proposition 7.8)"), found by `/usr/bin/grep -n 'Proposition 7\.8\|7\.8' …/B1-PUB.md` → l. 205, 2286, 2419, 2527, 3570.

## Scratch a later step must read
- `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/QuadInt/scratch/V1/v1scan78.py` (sha256 `c44b25ff37f22488e4e6e40f2a11eeaa60a681597e869beb155b323273ca1477`) — V₁'s own exact-integer scan (three readings of the norm side, the witnesses, (7.19)–(7.21), `IsFundUnit 221 15 1`'s descent, S M S⁻¹ = M⁻¹); `PYTHONDONTWRITEBYTECODE=1 /opt/homebrew/bin/python3 -I -B v1scan78.py`.
- `…/scratch/V1/quotes.py`, `…/scratch/V1/quotes.txt` — the quote extraction and its list.

## Scan
Self-scan with the brief's scan line, after this file's final edit and the appended verdict line: pasted verbatim in the return.

## Files written
- `lean-papers/specs/_V1-RA-QuadInt.md` (this file, new)
- `lean-papers/specs/RA-078.md` (one verdict line appended at the end; nothing of M's changed)
- `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/QuadInt/scratch/V1/{v1scan78.py, quotes.py, quotes.txt}`

## Pass 2 — 2026-11-23T11:56:11Z

edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T11:51:25Z

Seat: V₁-2, fresh context, brief `units/QuadInt/SEAT-V1-2.md` (sha256 `275bd0cf02027a29…`, checked at start 11:51:05Z). Both edition digests equal the brief's and the spec's. Inputs checked at start: `specs/RA-078.md` sha256 `18033602c6c01049695481b9dee21795398a6116d683c4028a55fdd62b4f642c`, `specs/_UNIT-RA-QuadInt.md` sha256 `e80988f31bcd63d0b8bfad38645c5e1ed1d44100749ba6a8122fad61bf532f6a`, this file (pass 1) sha256 `146abaf41828c5ed0a9933573808b7d83840d68df396efb5179c8042b7a0bf5a` — all equal to the brief's. Paper read first (`B1-PUB.md` l. 270–295 and l. 2195–2445 by `sed -n`, then every cited line numbered by `awk`, then l. 436–470 for Table 2.2), the served pdf physical pp. 58–59 by `pdftotext -layout`, the spec and the unit summary after. Pass 1 was read as an earlier reader's view; the whole spec was judged afresh against the print.

### Per-leg verdict table

| leg | verdict | clock | one line |
|---|---|---|---|
| RA-078 | **V1-GREEN** | 2026-11-23T11:56:11Z | The four theorems and three definitions say what Prop 7.8 prints (l. 2419–2437): same domain, same convention, no hypothesis carrying the hard step, nothing stronger or weaker; every line pointer and every quoted run of M's text now lands on its printed line with one hit. |
| RA-078 split | **V1-SPLIT-OK** | 2026-11-23T11:56:11Z | One A-local leg with four theorems is right; the scan sentence (l. 2426–2428) is rightly left unstated and reported up as the candidate computed sub-leg `RA-078b-scan` — a grade-C leg is "computed and is not yours" (pipeline brief l. 11), so no spec file in this unit is the correct record; opening the sub-leg is the orchestrator's act and is still outstanding. |

Lean line check (the brief's command, 11:55:40Z): `0 Lean line(s) over 100 code points`.
Lean block byte-identical to the block pass 1 judged: sha256 of the ```` ```lean ```` block of `RA-078.md` and of `scratch/M-2/RA-078.pre-repair.md` both `3c51eb1b5bbe5b3107c83e9030bf44f5ccb7f9192bcbd3890f9809417aaf7d4b` (11:55:40Z). §2's verbatim block `diff`s identical to l. 2419–2437.

### Definitions (grade A-local — each judged as a statement)

- **`IsReciprocalTrace t`** — ∃ M : SL(2,ℤ), tr M = t ∨ tr M = −t, `IsConj` (mk M) (mk M)⁻¹ in `PSL(2, ℤ)`. The print: "A hyperbolic class $[M]$ is called *reciprocal*" (l. 2209) "when $[M] = [M^{-1}]$" (l. 2210), classes of PSL(2,ℤ); "Traces are taken up to sign throughout" (l. 280). At the pin `PSL(2, ℤ)` is `scoped[MatrixGroups] notation` for `Matrix.ProjectiveSpecialLinearGroup (Fin 2) ℤ` (`ProjectiveSpecialLinearGroup.lean` l. 37), an `abbrev` for SL(2,ℤ) ⧸ its centre (l. 33), i.e. SL(2,ℤ)/{±1}; conjugacy in the quotient is literally [M] = [M⁻¹]. The existential reading of "trace $t$ is reciprocal" (l. 2422) is the paper's own usage twice over: Theorem 7.4 "Some class of trace" (l. 2320), and Table 2.2's column "records whether some class of that trace is S-reciprocal in the sense of §7" (l. 444) — a corroboration the spec does not cite (non-blocking). Not vacuous and not trivially true: conjugation keeps the trace, so the −M⁻¹ branch of PSL conjugacy is idle for t ≠ 0 and the predicate is false at t = 4 (Table 2.2, l. 456, "no") and true at t = 15. Not the neighbours "(iii) $[M]$ contains a symmetric matrix" (l. 2244) or the two-squares criterion — either would hand (a) its hard step.
- **`IsUnitPair d x y`** — x² − dy² = ±4. Exact for every kernel the hypotheses admit: with t ≥ 3, `t ^ 2 - 4 = f ^ 2 * d` and `Squarefree d` force f ≠ 0, d > 0, and d ≠ 1 ((t − 1)² < t² − 4 < t²); for squarefree d > 1, d ≡ 1 (mod 4) gives x ≡ y (mod 2) (ℤ[(1 + √d)/2]), d ≡ 2, 3 (mod 4) forces x, y even (ℤ[√d]) — the unit group of the maximal order, in the print's coordinate form (7.21) (l. 2433–2434).
- **`IsFundUnit d u v`** — a unit pair, ε = (u + v√d)/2 > 1, every unit pair equal to ε^k or −ε^k, k ∈ ℤ. The print's "let $\varepsilon$ be the fundamental unit of" ℚ(√(t²−4)) (l. 2420) under "Fundamental units are indexed by field discriminant, $\varepsilon_D$" (l. 286): the generator > 1 of the units modulo ±1, unique (so the converse's ∀ over (f, d, u, v) is the print's single ε). The parse of `-(…) ^ k` was read from the toolchain: `prefix:75 "-"` against `infixr:80 " ^ "` (`Init/Notation.lean` l. 291, 293), so it is −(ε^k), not (−ε)^k — the ± is on the power, as it must be for −1 = −ε⁰ to be covered. Satisfiable on every admitted d (t = 3: d = 5, (1, 1); t = 6: d = 2, (2, 2)).
- **Which ring N(ε) is read in — the field; the design key QI is the neighbour.** The print says the field (l. 2420), its squarefree part (l. 2423), and (7.21) passes from N(ε₂₂₁) = +1 to the (−1)-equation on the kernel (l. 2435). The paper's own Table 2.2 (header l. 450, rows l. 455–464) is a second witness the spec does not cite: at t = 7 it lists the field ℚ(√5) with ε = φ and N(ε) = −1, and at t = 11 the field ℚ(√13) with ε = (3 + √13)/2 and N = −1 — the field's unit, not the order's (the order ℤ[(t + √(t² − 4))/2] has unit (t + √(t² − 4))/2 of norm +1 at both). My own scan (below) gives the field reading's failure set {15, 39, 43}, as printed; QI (CLAIM-INVENTORY v0.3 l. 91) and ℤ[√(t² − 4)] fail at twelve traces. QI is the design's to correct; noted, not edited (as pass 1 noted).

### Statements, clause by clause

- **The sign convention — confirmed.** PSL(2,ℤ), traces ±t, in the definition (l. 280, l. 2209–2210); (7.20) as an SL(2,ℤ) identity S M S⁻¹ = M⁻¹ (the print's (7.3), "as an identity of matrices", l. 2219), with `ModularGroup.S` = ⟨!![0, -1; 1, 0], _⟩ at the pin (`SpecialLinearGroup.lean` l. 825–826) = (7.1) (l. 2206). The remark that −M⁻¹ is idle for any conjugator (tr gMg⁻¹ = tr M, tr(−M⁻¹) = −tr M) is correct and enters no statement.
- **(a) `ra_078_a`.** `ht` ← "Let $t \ge 3$ and" (l. 2419); `hfd`, `hd` ← the field and "the squarefree part of $t^2-4$" (l. 2420, l. 2423); `hε` ← l. 2420; `hN` ← "If $N(\varepsilon) = -1$" (l. 2422), N = (u² − dv²)/4 as at (7.21). The trap: none of the hypotheses is the prime condition, a two-squares fact, a symmetric representative or reciprocity — all are conclusions. Conclusions: primes of d are 2 or ≡ 1 (mod 4) — the print's words exactly (p = 2 is admitted, as at t = 6, d = 2); each such prime a sum of two squares; t² − 4 a sum of two squares; `IsReciprocalTrace t`. "hence a sum of two squares" (l. 2424) admits a second parse with the squarefree part as subject; the spec's parse (the prime factors, parallel to "forces every prime factor … to be") is the closer one, and under either parse the spec is no stronger than the print and leaves out only a proof step (d itself a sum of two squares) — not drift. Not vacuous (t = 3, 6 satisfy every hypothesis).
- **(b) `ra_078_b_converse_fails`.** "The converse fails." (l. 2426), the converse written with (a)'s own objects; refuting the universal needs a genuine `IsFundUnit` of norm +1 at a reciprocal trace — the paper's reason, not a vacuous one.
- **(b) `ra_078_b_fifteen`.** (7.19) l. 2429: 221 = 13·17 = 5² + 14² = 11² + 10² (both 221). "so reciprocity holds and is realised, through the second representation, by" (l. 2430) (7.20): (2·2 − 15)² + (2·5)² = 221 is (7.12) (l. 2314) at a = 2, b = 5; M = !![2, 5; 5, 13], det 1, trace 15, S M S⁻¹ = M⁻¹ (scan). (7.21): 15² − 4 = 1²·221, 221 squarefree, `IsFundUnit 221 15 1` (least y ≥ 1 with 221y² ± 4 a square is y = 1, x² = 225, norm +1), 15² − 221 = 4. "so $x^2 - 221\,y^2 = -1$ is not solvable" (l. 2435) stated in its own (−1)-form on 221. "Both prime factors of $221$ are $\equiv 1 \pmod 4$" (l. 2435): 13, 17 ≡ 1; beside N = +1 that is the printed insufficiency (l. 2436–2437).
- **(b) `ra_078_b_fails`.** "fails at $t = 15$, $t = 39$ and $t = 43$" (l. 2428), stated at each named t, never as *only there*: the print has no *only* inside the proposition. The direction (reciprocal ∧ no norm −1) is the one the print means — with (a), the equivalence can fail only that way, and (b) opens "The converse fails". The negative side is stated as `¬ ∃ x y, x ^ 2 - d * y ^ 2 = -4` on the kernel: equivalent to N(ε_d) ≠ −1 (the proposition's subject) and, for squarefree d, to the printed non-solvability of the negative Pell equation (l. 2427–2428): doubling gives (−1) ⇒ (−4); the cube gives (−4) ⇒ (−1) — re-derived here: with x² = dy² − 4, x³ + 3xy²d = 4x(dy² − 1) and 3x²y + y³d = 4y(dy² − 3), each ≡ 0 (mod 8) when x, y, d are odd (and x, y odd forces d ≡ 5 mod 8). So the (−4)-form is not stronger than the print at any named t, only formally stronger than the bare (−1)-form, and it implies that form in one line. Kernels: 39² − 4 = 1517 = 37·41, 43² − 4 = 1845 = 3²·205, 205 = 5·41, all squarefree as stated. Witnesses !![34, 13; 13, 5] (t = 39) and !![26, 21; 21, 17] (t = 43): det 1, S M S⁻¹ = M⁻¹ (scan).
- **No cross-unit imports.** The Challenge imports `Mathlib` only; `IsUnitPair` / `IsFundUnit` are restated from `specs/RA-022.md` §3 with the parameter retyped ℕ → ℤ and renamed, inside `RootAtlas.QuadInt` — this leg's own definitions, judged above. Theorems 7.1, 7.4 and Example 7.7 are not hypotheses.
- **Vacuity.** None of the four can be discharged for a reason other than the paper's.

### Printed clauses the spec does not state (its item 6) — judged

- Scan sentence, first half ("Over the machine scan $3 \le t \le 60$ the criterion of Theorem 7.4" l. 2426, "holds with $0$ failures" l. 2427): its formal content is Theorem 7.4 on a window, whose non-reciprocal half is the hard direction of Theorems 7.1/7.4 — rightly unstated by an A-local leg of Prop 7.8; it is the computed sub-leg's.
- "first" (l. 2440) and "the two first coming apart at $t = 15$ (Proposition 7.8)" (l. 205): outside the proposition's statement block; they lean on the scan's completeness; rightly unstated here and carried by the reported-up `RA-078b-scan`. My scan reproduces the completeness ({15, 39, 43} in the window; first at 15), so this is not a CC.
- "the classical necessary condition" (l. 2436) as its 221 instance, with its general form being (a)'s first conclusion — right. §7.3's opening and closing prose (l. 2415–2417, l. 2439–2441) — interpretive, right to leave.
- Nothing printed inside l. 2419–2437 that is a formal claim of Prop 7.8 is left out.

### Locus and quotes (the repair, and the whole spec)

- Every line pointer in `RA-078.md` was read against the numbered source (11:51–11:52Z) and lands: header l. 2413–2441, statement l. 2419–2437, opening prose l. 2415–2417, closing l. 2439–2441; l. 204–205, 280–282, 286–287, 2206, 2209–2211, 2213–2217, 2219–2221, 2223–2225, 2244, 2309–2313, 2314, 2320–2327, 2398–2411, 2422, 2422–2424, 2426–2428, 2429, 2430–2431, 2432, 2433–2434, 2435, 2435–2437, 2436, 2440–2441. Where pass 1 and the paper differ, the paper decides: pass 1 passed l. 2219–2226, 2397–2411 and 2320–2328 as correct, but l. 2226, l. 2397 and l. 2328 are blank lines — M-2's tightening to l. 2223–2225, 2398–2411 and 2320–2327 is the right reading.
- Quotes: every double-quoted run of the spec outside its code block, its verbatim block and its status lines, extracted by my own `scratch/V1-2/q2.py` (11:52:59Z): **37 runs, 29 distinct, each with exactly one hit in `B1-PUB.md`, on the line cited** (list in `scratch/V1-2/quotes-RA-078.txt`). The pass-1 drift ("the negative Pell equation", one hit at l. 2035) is gone: now "solvability of the negative Pell" (one hit, l. 2427). The three runs that do not read `1` are inside pass 1's own verdict line at the spec's foot (its record of the old drift, and two Unicode paraphrases) — not M's text, no action. Unit summary: 12 runs, 9 distinct, each one hit on the cited line (`scratch/V1-2/quotes-UNIT.txt`).
- pdf (`pdftotext -layout`, 11:52Z): physical p. 58 carries folio 57 and the proposition's head at its line 39; physical p. 59 carries folio 58, (7.19) at line 8, (7.21) at line 18 — as the spec says.

### Names (classifier of record, 11:53:20Z)
```
Matrix.ProjectiveSpecialLinearGroup	FOUND Matrix Mathlib/LinearAlgebra/Matrix/ProjectiveSpecialLinearGroup.lean:33
ModularGroup.S	FOUND ModularGroup Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:825
IsConj	FOUND _root_ Mathlib/Algebra/Group/Conj.lean:32
QuotientGroup.mk	FOUND QuotientGroup Mathlib/GroupTheory/Coset/Defs.lean:161
Squarefree	FOUND _root_ Mathlib/Algebra/Squarefree/Basic.lean:42
Real.sqrt	FOUND Real Mathlib/Analysis/Real/Sqrt.lean:112
Matrix.trace	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Trace.lean:45
Nat.Prime	FOUND Nat Mathlib/Data/Nat/Prime/Defs.lean:42
MonoidHom.map_isConj	FOUND MonoidHom Mathlib/Algebra/Group/Conj.lean:62
Matrix.SpecialLinearGroup	FOUND Matrix Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:70
```
Every declaration the statement block names resolves; the `PSL(` and `SL(` notations are `scoped[MatrixGroups]` (opened by the block).

### "Print-only" greps (root `Orchestrator/Papers/B1/`, binary `/usr/bin/grep`, 11:55:16Z)
- `/usr/bin/grep -rn 'machine scan' Orchestrator/Papers/B1/` → **3** hits: `draft/section-7.md:235`, `draft/B1-FULL.md:2388`, `draft/B1-PUB.md:2426` — as M's sentence names.
- `/usr/bin/grep -rn 'le t \\le 60' Orchestrator/Papers/B1/` → **4** hits: the same three plus `draft/section-7.md:456` — as M's sentence names.
- `awk 'NR>=3699' …/B1-PUB.md | /usr/bin/grep -c 'Proposition 7\.8'` → **0** (l. 3699 is "# Appendix A."), as M says. No hit M's sentence does not name.

### Arithmetic (my own scan, `scratch/V1-2/v12scan78.py`, integers only, run 11:54:13Z and 11:56:09Z, output `scratch/V1-2/v12scan78.out`)
Over 3 ≤ t ≤ 60: reciprocal traces (symmetric witness) {3, 6, 7, 11, 15, 18, 27, 34, 38, 39, 43, 47, 51}; equivalence failures — field (−4)-form on d: {15, 39, 43}; (−1)-form on d: {15, 39, 43} (the two agree at every t, asserted); QI (−4)-form on t² − 4 and (−1)-form on t² − 4: {6, 7, 11, 15, 18, 27, 34, 38, 39, 43, 47, 51}; no t has norm −1 without reciprocity (consistent with (a)). Search bounds are proved, not guessed: a norm −1 fundamental unit ε lies below μ = (t + f√d)/2, so y√d = ε + 1/ε < t + 1; a (−1)-solution of ℤ[√d] is ε or ε³ < μ² < t², so 2y√d < t² + 1. Route note (§4, not a statement): at t = 43 the bound y²·205 < 43² gives y ∈ {1, 2, 3}, and 201, 816, 1841 are not squares — the repaired route stands.

### The CCs
None. M marked no CC-CANDIDATE and I add none: every printed clause stated is true in the served edition, and the printed statement is neither false nor vacuous under the paper's definitions.

### Findings outside the verdict (non-blocking)
- The spec could cite Table 2.2 (l. 437–464; l. 444 for "some class of that trace") as the paper's own second witness for both of its readings — the field's unit and the existential "trace t is reciprocal". Optional; the readings stand without it.
- `RA-078b-scan` (grade C, computed, uncounted) is reported up and not yet opened; until the orchestrator opens it, the completeness the paper leans on at l. 205 and l. 2440–2441 is carried by no leg.
- The design key QI (CLAIM-INVENTORY v0.3 l. 91) and the RA-078 row's "fails exactly" (l. 208) remain the design's text; they do not enter the statement.

### Scratch a later step must read
- `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/QuadInt/scratch/V1-2/v12scan78.py` (sha256 `c89a5097e6c4c0cc8b7fd76c620d878c6e048c072de870e8b9b3ec9dc82b0c0d`) and its output `v12scan78.out`; run `PYTHONDONTWRITEBYTECODE=1 /opt/homebrew/bin/python3 -I -B v12scan78.py`.
- `…/scratch/V1-2/q2.py` (sha256 `19cc5cdce6166bf463ad5765c89156c038d85ba22f3c4e3b82dc601fab1e58e8`; `q2.py <spec> <B1-PUB.md>`), with `quotes-RA-078.txt` and `quotes-UNIT.txt`.
- `…/scratch/V1-2/_V1-pass1-copy.md`, `RA-078-copy.md` — the two files as found at 11:51Z, for the `cmp` of the append-only checks.

### Scan
Self-scan with the brief's scan line, after this section and the appended verdict line: pasted verbatim in the return.

### Files written (pass 2)
- `lean-papers/specs/_V1-RA-QuadInt.md` (this section appended; pass 1 above it byte-identical, `cmp` against `scratch/V1-2/_V1-pass1-copy.md`)
- `lean-papers/specs/RA-078.md` (one verdict line appended at the end; nothing of M's changed, `cmp` against `scratch/V1-2/RA-078-copy.md`)
- `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/QuadInt/scratch/V1-2/{edition_read.txt, v12scan78.py, v12scan78.out, q2.py, quotes-RA-078.txt, quotes-UNIT.txt, _V1-pass1-copy.md, RA-078-copy.md}`

*Erratum to the quotes paragraph above (2026-11-23T11:58Z, this seat, appended rather than rewritten):* pass 1's verdict line carries seven quoted runs; the three that do not read `1` are "fails at" (3 hits: l. 206, 2199, 2428 — a short run), "so x² − 221y² = −1" and "first … at t = 15" (0 hits each — Unicode paraphrases); its record of the old drift, "the negative Pell equation", reads `1` at the unrelated l. 2035. All seven are pass 1's text, not M's; no action.
