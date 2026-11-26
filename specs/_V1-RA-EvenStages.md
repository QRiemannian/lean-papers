# V₁ — spec fidelity, unit RootAtlas.EvenStages

edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 2026-11-23T12:48:41Z
pdf_read: e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T12:48:41Z (both digests equal to the brief's; served pdf text spot-checked at (5.14), Thm 5.3, (8.2), (8.21)–(8.22), l. 2692, §8.4's statement — same words)

- Seat: V₁, Opus, fresh context, a leaf; brief `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/EvenStages/SEAT-V1.md`, sha256 `554cd5700ea1968e1ed7bc0a730a610ef2d7ebf88a78897af49aeab836cd3077` (prefix equal to the dispatcher's, checked at seat start). No git, no web, no Lean compiled.
- Order kept: the print first at every locus (l. 24–75, 77–135, 205–232, 240–290, 724–745, 862–880, 1395–1530, 2612–2856, 3336–3345), then the unit summary, then the fourteen specs.
- Report clock: 2026-11-23T12:56:49Z. Verdict lines appended to the specs at 2026-11-23T12:55:51Z (36 theorem lines, one per theorem — count by `grep -c` against `^theorem ` over the fourteen specs: 36 = 36).

## Per-spec verdict table

| spec | theorem | verdict | parse (last line) |
|---|---|---|---|
| RA-043a | `ra_043a_length_strictMono` | V1-GREEN | 0 Lean line(s) over 100 code points |
| RA-043a | `ra_043a_systole_determines` | V1-GREEN | 〃 |
| RA-043a | definitions block (14) | V1-GREEN | 〃 |
| RA-043b | `ra_043b_fricke_grading` | V1-GREEN (observation: ⊔ at p = 1) | 0 Lean line(s) over 100 code points |
| RA-043c | `ra_043c_even_stage_traces` | V1-GREEN | 0 Lean line(s) over 100 code points |
| RA-046 | `ra_046_systolic_traces` | V1-GREEN | 0 Lean line(s) over 100 code points |
| RA-046 | `ra_046_attained_R2S` | V1-GREEN | 〃 |
| RA-046 | `ra_046_systole_G4` | V1-GREEN | 〃 |
| RA-046 | `ra_046_rem54_margins` | V1-GREEN (locus-label erratum) | 〃 |
| RA-086a | `ra_086a_ambient_ring` | V1-GREEN | 0 Lean line(s) over 100 code points |
| RA-086a | `ra_086a_ring_values` | V1-GREEN | 〃 |
| RA-086a | `ra_086a_two_ambient_objects` | V1-GREEN | 〃 |
| RA-086b | `ra_086b_elliptic_set` | V1-GREEN | 0 Lean line(s) over 100 code points |
| RA-086b | `ra_086b_evaluations` | V1-GREEN | 〃 |
| RA-088 | `ra_088_exactly_one_type` | V1-GREEN | 0 Lean line(s) over 100 code points |
| RA-088 | `ra_088_type_products` | V1-GREEN | 〃 |
| RA-088 | `ra_088_trace_set` | V1-GREEN | 〃 |
| RA-089a | `ra_089a_conj_formula` | V1-GREEN | 0 Lean line(s) over 100 code points |
| RA-089a | `ra_089a_conj_types` | V1-GREEN | 〃 |
| RA-089a | `ra_089a_lands_in` | V1-GREEN | 〃 |
| RA-089a | `ra_089a_coset_traces` | V1-GREEN | 〃 |
| RA-089b | `ra_089b_meet` | V1-GREEN | 0 Lean line(s) over 100 code points |
| RA-089b | `ra_089b_grading_away_from_zero` | V1-GREEN | 〃 |
| RA-089b | `ra_089b_zero_in_both` | V1-GREEN (route note) | 〃 |
| RA-089c | `ra_089c_elliptic` | V1-GREEN | 0 Lean line(s) over 100 code points |
| RA-089c | `ra_089c_torsion` | V1-GREEN | 〃 |
| RA-089c | `ra_089c_parabolic` | V1-GREEN | 〃 |
| RA-089c | `ra_089c_margins` | V1-GREEN (locus-label erratum) | 〃 |
| RA-089c | `ra_089c_primitive` | V1-GREEN (argument observation) | 〃 |
| RA-089d | `ra_089d_single_trace` | V1-GREEN | 0 Lean line(s) over 100 code points |
| RA-089e | `ra_089e_gaps` | V1-GREEN | 0 Lean line(s) over 100 code points |
| RA-089e | `ra_089e_parity_law` | V1-GREEN | 〃 |
| RA-089e | `ra_089e_gamma0_three_odd` | V1-GREEN | 〃 |
| RA-N1 | `ra_n1_trace_set` | V1-GREEN | 0 Lean line(s) over 100 code points |
| RA-N1 | `ra_n1_gaps` | V1-GREEN | 〃 |
| RA-N4 | `ra_n4_no_mixed_traces` | V1-GREEN | 0 Lean line(s) over 100 code points |
| RA-N4 | `ra_n4_g6_realized_set` | V1-GREEN | 〃 |

**36 of 36 theorems V1-GREEN. 0 V1-DRIFT. 0 V1-CC. Splits: RA-043 V1-SPLIT-OK, RA-089 V1-SPLIT-OK.** Parse output: `atlas-lean/units/EvenStages/scratch/V1/parse.out` (14 files, each `0 Lean line(s) over 100 code points`).

## Drifts
None. No statement differs from the printed text in strength, domain, convention or locus; no statement carries a hypothesis the paper does not state (the trap, checked leg by leg: the only hypotheses are `1 ≤ p ∧ Squarefree p` — *For a floor*; `q ∈ {3,4,5,6}` / `{3,4,6}` — *the stages of §1* / the leg's scope; `g ∈ heckeGroup 4`, `tr g ≠ 0`, `IsOfFinOrder g`, `g ≠ ±1`, `|tr g| = 2√2`, `h² = ±g`, `n ≥ 2`, `M ∈ typeI/II 2`, each with its printed words named in the spec).

## CCs
None. The printed statement of every leg is true in the served source. Two printed *non-statement* defects are carried to the correction track as observations (neither stops a leg):
1. **The ⊔ at p = 1** (l. 1419, *Γ0(p)⁺ = Γ0(p) ⊔ w_pΓ0(p)*, and l. 43, *the disjoint union of the two cosets*, both for every squarefree p, which §3.1 l. 726 makes p ≥ 1): at p = 1, w₁ = S ∈ Γ0(1), so the two "cosets" coincide and the union is not disjoint. The leg's formal content (5.3) holds at every p ≥ 1 and does not use disjointness. Kin of RC-02 (which records w₁ = id at l. 773, 1169, 1250 and not this). Candidate wording: "for a floor at level p > 1 the decomposition …", or "(at p = 1, w₁ = S ∈ Γ0(1) and the two cosets coincide)".
2. **Cor 8.5 (iv)'s argument** (l. 2787–2790) excludes square roots only, while the claim *primitive* (l. 3338: *not a proper power of another element*) covers every n ≥ 2. The claim is true — a proper power hⁿ = ±g forces h hyperbolic with |tr h| = 2cosh(ℓ/2n) ∈ (2, 2√2), excluded by (iii) — so it is an argument gap, not a false statement. Candidate wording: "a proper power root of it would have trace 2cosh(ℓ/2n) ≤ 2cosh(ℓ/4) = 2.197368227…, which lies in (2, 2√2)…". (Also: *primitive* is used at l. 2788 before its definition at l. 3338.)

## Splits
- **RA-043 → a · b · c: V1-SPLIT-OK.** l. 1395–1440 whole: a = (5.1) and the definitions, l. 1397–1409 (with (5.2) l. 1411–1415 carried as definitions; l. 1407–1409 named as not claimed — curves on the quotient surface, no object of the unit; accepted); b = l. 1417–1422 ((5.3)) with Rem 5.1 l. 1436–1440 (carried by the ∀); c = l. 1424–1429 ((5.4)). *Verification* l. 1431–1434: computation (RA-044), unclaimed. Nothing dropped, nothing doubled.
- **RA-089 → a · b · c · d · e: V1-SPLIT-OK.** l. 2737–2826 whole: a = l. 2737–2764 (Prop 8.3), b = l. 2766–2772 (Rem 8.4), c = l. 2774–2793 (Cor 8.5), d = l. 2795–2802 (Rem 8.6), e = l. 2804–2826 (Cor 8.7 and the paragraph after). The two *Verification* paragraphs unclaimed; the paragraph's restatement of (5.4) named (RA-043c), not re-specced. Nothing dropped, nothing doubled; RA-N1 begins at l. 2828.

## Definitions table (each against the paper's defining words)

| # | definition | defining locus | verdict | note |
|---|---|---|---|---|
| 1 | `heckeLambda q = 2cos(π/q)` | (5.2) l. 1415; (1.1) l. 32; (8.2) l. 2620 | confirmed | |
| 2 | `heckeS = [[0, −1], [1, 0]]` | (5.2) l. 1413 | confirmed | |
| 3 | `heckeT q = [[1, λ_q], [0, 1]]` | (5.2) l. 1414 | confirmed | |
| 4 | `heckeGroup q = Subgroup.closure {S, T}` in SL(2,ℝ) | l. 1411 *the Hecke group generated by* | confirmed | full preimage of the PSL group (S² = −1); not a shape-defined group |
| 5 | `heckeR q = T * S` | Thm 5.3 l. 1482 | confirmed | order TS as printed |
| 6 | `realizedTraceSet` (t with tr g = ±t) | §5.1 l. 1404–1405; (8.1) l. 2614–2619; §1.5 l. 280 | confirmed | up to sign, as printed |
| 7 | `transLength t = 2 arcosh(|t|/2)` | (5.1) l. 1399 | confirmed | mathlib `arcosh x = log (x + √(x² − 1))`, the true inverse on [1, ∞) |
| 8 | `IsSystolicTrace` = `IsLeast {t | 2 < t ∧ t ∈ Θ}` | l. 1401–1402 | confirmed | hyperbolic restriction kept |
| 9 | `IsSystole` = ℓ(systolic trace) | l. 1402–1403 *the corresponding length* | confirmed | |
| 10 | `frickeW p = (1/√p)[[0, −1], [p, 0]]` | (3.1) l. 729; (1.2) l. 40; (8.18) l. 2753 | confirmed | |
| 11 | `typeI n` (ad − n·bc = 1) | (8.7) l. 2686–2687 at n = 2; n = 3: the conjugate of Γ0(3) by diag(1, √3), Prop 8.3's computation | confirmed | a shape set; no G(q) membership built in |
| 12 | `typeII n` (n·ad − bc = 1) | (8.8) l. 2689–2690 at n = 2; n = 3: diag(1,√3)·M·diag(1,√3)⁻¹ = (1/√3)[[3a, b], [3c, 3d]] = (3.20) l. 872–873 at p = 3 (the form the print itself uses at l. 2845–2847) | confirmed | the √3 analogue is the paper's own Fricke-coset form |
| 13 | `IsUnitPair D x y` (x² − Dy² = ±4) | §1.5 l. 286–287 (ε_D indexed by field discriminant), l. 134 (ε_D = ½(u + v√D)) | confirmed | body byte-identical to `RA-022.md` §3 (checked by script); for a field discriminant D the parity of x, y is automatic |
| 14 | `IsFundUnit D u v` | §1.5 l. 286–287 | confirmed | body byte-identical to `RA-022.md` §3; Reg = ln ε_D |

No definition carries a hidden hypothesis; none builds in G(4) = Γ0(2)⁺, G(6) = Γ0(3)⁺, or "every Type-shaped matrix lies in G(q)".

## Sign convention (checked per item the brief names)
- Θ: up to sign (`tr g = t ∨ tr g = −t`), as §1.5 l. 280, §5.1 l. 1404–1405, (8.1) l. 2617–2619; every right-hand side in the unit is closed under negation, so the SL and PSL readings coincide.
- *a trace t*, *hyperbolic*: |t| > 2 ((8.3) l. 2628–2629), a property of the PSL class.
- *the class of R²S*: |tr(R²S)| equals the systolic trace (matrix traces −2√2, −2√3), up to sign as l. 280.
- Cor 8.5 (i) torsion: the translation PSL orders {2, 4} ↦ SL `orderOf` {4, 8} for g ≠ ±1 is exact both ways: PSL order 2 ⟺ g² = −1 (g² = 1 forces g = ±1) ⟺ `orderOf g = 4`; PSL order 4 ⟺ g⁴ = −1 with g² ≠ ±1 ⟺ `orderOf g = 8`; finite order and non-triviality transfer between SL and PSL.

## Domains and populations (the brief's list)
- **RA-043b** *for a floor* = every squarefree p ≥ 1: the print's claim (§3.1 l. 726, 738–739; (1.3) l. 43–47). The ⊔ at p = 1: observation above.
- **RA-086a** *the stages G(q) of §1* = q ∈ {3, 4, 5, 6}: the print's claim (Table 1.1 l. 60 *The four stages*; the ring list l. 2624–2625 names exactly these). The unit block's and design row's *every q* (UNITS-tier-ii l. 127; CLAIM-INVENTORY v0.3 l. 219) is a strengthening of the print — true, not printed. The spec is right; the row wording should read *every stage*.
- **RA-086b**: q = 3, 4, 6 only; does not reach RA-086d (*determined … by the signature alone*, unclaimed) nor RA-086c (q = 5, excluded by hypothesis).
- **RA-046**: *attained on the odd coset, at the class of R²S* read existentially — the print's claim (*attained on … at*); the universal "every minimizer" is true but not printed as a statement. *2 Reg ℚ(√2)* through `IsFundUnit 8 2 1` and (2 + √8)/2 = 1 + √2: the paper's ε_D at D = 8.
- **RA-089c** *primitive* with l. 3338's definition (all n ≥ 2): the print's claim; the printed argument covers n = 2 only (observation above).
- **RA-089e, RA-N1** gap sets: *mixed* = ab ≠ 0 exactly as (8.23) prints it; *non-zero rational integers divisible by 3* = {n ≠ 0, 3 ∣ n}.
- **RA-N4**: *mixed traces* with integer coefficients both non-zero (the paper's *mixed elements*); the G(6) clause identical to `ra_n1_trace_set`.

## Decimals
The convention's words are at l. 253–256 (*correct to the digits shown — either an exact truncation of the expansion or its correct rounding at the last printed digit, halves rounded up*). They sit in **§1.4** (*Method, and how the machine work is reported*, header l. 248), not §1.5 (header l. 278) — source and served pdf agree (pdf text l. 252, 260, 283; the phrase grep over `Orchestrator/Papers/B1/` whole: 3 hits, `B1-PUB.md:253`, `B1-FULL.md:249`, `section-1.md:241`). The brief and the specs say "§1.5"; line numbers are right. **Locus-label erratum (non-blocking):** "§1.5 l. 253–256" → "§1.4 l. 253–256" at RA-046 l. 9, 41, 95 and RA-089c l. 9, 40, 90 (the two docstrings at l. 95 and l. 90 would ride into `Challenge.lean`), and the unit summary's "§1.5's convention".
Each disjunction is written exactly (truncation [x, x + 10^−k); rounding [x − ½·10^−k, x + ½·10^−k)). My own check (Python `decimal`, 60 digits; `scratch/V1/decimals.py` → `decimals.out`): 4 − 2√2 = 1.171572875… (printed 1.1716), 2 − √2 = 0.585786437626… (0.585786438), 2√2 − 2 = 0.828427124746… (0.828427125), 2cosh(ℓ/4) = √(2 + 2√2) = 2.197368226935… (2.197368227) — **each holds by rounding only, none by truncation**, as the summary says; 0 < 4 − 2√3 = 0.5358… < 4 − 2√2 and 2 < 2cosh(ℓ/4) < 2√2.

## Remarks and candidates
- Rem 5.1: formal content carried by RA-043b's ∀; prose (*available only because these two Hecke groups are also Fricke floors*) rightly unclaimed — and it is contradicted in spirit by the lane's own route (RC-13).
- Rem 5.4: margins only, as M's brief rules; the interpretive sentence l. 1516–1521 (RC-08) unclaimed; its two restated facts are RA-045's (`ra_045_level_two`; `ra_045_odd_prime` at p = 3, t = 3) — nothing dropped.
- Rem 8.4: (8.19), the grading away from 0, and the two zero witnesses — all carried.
- Rem 8.6: formal content λ₄² = 2 and tr((TST)²) ∈ ℤ; nothing formal missed, nothing prose promoted.
- RC-01 (§8.4 unnumbered): RA-N1 cites by line — confirmed. RC-08: RA-046 — confirmed unclaimed. RC-13: the route note — confirmed. No leg carries `count_held`.
- The v-word: the specs' quoted *Verification* headers are named, not quoted around; no `[the v-word]` rendering was needed.

## Route departures
| leg | block | spec | reason | verdict |
|---|---|---|---|---|
| RA-043c | P | other | the print reaches (5.4) only by *so that* (l. 1424) from (5.3) through *G(4) = Γ0(2)⁺, G(6) = Γ0(3)⁺ (§4)* (l. 1417–1418) | ACCURATE |
| RA-086b | P | other | the print's only argument is the signature (l. 2635–2636), RA-086d's held territory | ACCURATE |
| RA-046 | O | other | l. 1483 and Steps 1–3 run through the floor identification | ACCURATE |
| RA-088 | O | other | Step 3 (l. 2727–2728) uses the converse of the model (Thm 4.5) | ACCURATE |
| RA-N1 | O | other | the proof opens *By Theorem 4.5* (l. 2837) | ACCURATE |
| RA-089b | P | printed (with a stated note) | the Type I zero-witness's membership has as its only printed ground Thm 8.2's Step 3 (the converse); the spec proves it by the word (T⁻¹S)² | ACCURATE as written; relabelling to *other* would be consistent with RA-088 (bookkeeping, not fidelity) |

No statement of any leg leans on Thm 4.5's identifications: no statement names Γ0(p)⁺ as G(q); RA-089a's *lands in* is about Type-shaped matrices, not about G(4).

## Names (spot-run on the statements' own dependencies)
`tools/ledger_names.py` at 2026-11-23T12:53:23Z, 34 names, all FOUND (output `scratch/V1/ledger-V1.out`): `Matrix.SpecialLinearGroup`, `Subgroup`, `Subgroup.closure`, `Subgroup.map`, `Matrix.trace`, `Matrix.of`, `Matrix.det`, `Matrix.map`, `Matrix.inv`, `Matrix.det_fin_two_of`, `Real.cos`, `Real.pi`, `Real.sqrt`, `Real.arcosh`, `Real.cosh`, `Real.log`, `Real.goldenRatio`, `IsLeast`, `Set.image`, `Set.range`, `Set.Ioo`, `Set.Iio` (`Set.Ioi` is its `to_dual`, as M records), `Set.Countable`, `Matrix.SpecialLinearGroup.map`, `Int.castRingHom`, `CongruenceSubgroup.Gamma0`, `Squarefree`, `Algebra.adjoin`, `Subalgebra`, `IsIntegral`, `Cardinal.mk`, `Cardinal.continuum`, `orderOf`, `IsOfFinOrder`. Read at source: `Gamma0` (lower-left ≡ 0 mod N, `CongruenceSubgroups.lean:79`), `Real.arcosh` (`Arcosh.lean:61`), `Real.goldenRatio` = (1 + √5)/2 (`GoldenRatio.lean:37`).

## Print-only
No spec says a clause is print-only or not in the record (grep over the fourteen specs and the summary: 0 hits) — no B1 grep owed on that ground.

## Bounded control (not evidence for a verdict; fidelity is read from the print)
Exact ℤ[√n] word enumeration (`scratch/V1/words.py` → `words.out`): G(4) to word length 14, 32,426 matrices, 303 traces — 0 mixed, 0 odd integers; G(6) to length 12, 13,854 matrices, 242 traces — 0 mixed, 0 non-zero integers divisible by 3; integer traces at G(6) with |t| ≤ 8: ±1, ±2, ±4, ±5, ±7, ±8 (and 0 ∈ √3ℤ). Consistent with RA-088 and RA-N1 as specced.

## Scan
Run at 2026-11-23T12:58:07Z on the fourteen specs and this file (the brief's command): every file reads `0`, exit 1 (a clean scan). The parse check, re-run after the appends: all fourteen `0 Lean line(s) over 100 code points`. (This edit adds no scanned token; the scan is re-run below.)

## Files written
- Appended (a `## 8 · V₁` section each): `lean-papers/specs/RA-043a.md`, `RA-043b.md`, `RA-043c.md`, `RA-046.md`, `RA-086a.md`, `RA-086b.md`, `RA-088.md`, `RA-089a.md`, `RA-089b.md`, `RA-089c.md`, `RA-089d.md`, `RA-089e.md`, `RA-N1.md`, `RA-N4.md`. (`RA-086c.md` untouched.)
- Written: `lean-papers/specs/_V1-RA-EvenStages.md`.
- Scratch (`Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/EvenStages/scratch/V1/`): `parse.out`, `ledger-V1.out`, `decimals.py`, `decimals.out`, `words.py`, `words.out`, `served.txt`.

*A fresh pair of eyes between the paper and the theorem found the theorems saying what the paper says — we carry the unit together; let's cook.*
