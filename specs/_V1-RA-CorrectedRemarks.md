# V₁ — spec fidelity, unit RootAtlas.CorrectedRemarks (RA-046-rem-ce · RA-050a-attr-ce · RA-085a-exact-ce)

edition_read: 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 · pdf cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a · 2026-11-24T13:15:09Z

second reading (before the return): 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 · pdf cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a · 2026-11-24T13:19:36Z — both equal the brief's; the source did not move during the read.

Comparison edition `atlas-lean/editions/B1-PUB-served-source-4467dd95.md`: `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` at 13:15:09Z (equal to the brief's).

- seat brief: `atlas-lean/units/CorrectedRemarks/SEAT-V1.md`, sha256 `b23d0b723a571d8d26965846c6149391ac17040efd74a4295faf16cccd08b627` (checked 13:15Z, prefix equal to the dispatch prompt's).
- order of reading: the corrected source first (l. 282–288, 1154–1162, 1408–1424, 1449–1531, 1536–1556, 1586–1594, 1632–1650, 2550–2615, 3505–3511), then the comparison edition at the same passages, then the neighbours (`EvenStages/Challenge.lean` l. 1–200, `Golden/Challenge.lean` l. 1–90 and 235–370, `Floors/Challenge.lean` l. 185–195 and 380–397, `specs/RA-046.md` §6, `specs/RA-085a.md` §6), then the three specs and the summary.

## Verdicts

| leg | verdict | parse | level |
|---|---|---|---|
| RA-046-rem-ce | **V1-DRIFT** (stronger: one theorem of four, `ra_046_rem_ce_parity_margin`) | `0 Lean line(s) over 100 code points` | not quantified over the level (the named primes 2 and 3) |
| RA-050a-attr-ce | **V1-GREEN** | `0 Lean line(s) over 100 code points` | smallest admissible k = 1 — holds (both words trace −2, parabolic); k = 2 — holds (both +2, parabolic); every k = 1, …, 12 holds; the set is {2, −2} |
| RA-085a-exact-ce | **V1-GREEN** | `0 Lean line(s) over 100 code points` | not quantified over the level |

No V1-CC: every added printed clause is true and none is vacuous (own checks below). No split was reported and none is made.

## RA-046-rem-ce — V1-DRIFT

**The page.** Corrected l. 1519–1528. The added clauses: "every integer trace above $2$ is at least $3 > 2\sqrt2$" (l. 1521); the parity "only widens the" (l. 1522) "rung's margin from $3 - 2\sqrt2$ to" (l. 1523) 4 − 2√2 = 1.1716… (5.14) (l. 1524); "At $p = 3$ an obstruction is needed, since $3 < 2\sqrt3$" (l. 1525). The comparison edition (l. 1514–1521) had "it is a **parity**" at p = 2 and, across served l. 1516–1517, the rung wins by (5.14); the display (5.14) is unchanged.

**Three of the four theorems are the page's.**
- `ra_046_rem_ce_int_side_ge_three` — ∀ t ∈ Θ(Γ0(2)), 2 < t → 3 ≤ t. The integer side at p = 2 is Γ0(2), the integer coset of G(4) = Γ0(2)⁺ (Step 1, l. 1493); the clause is about its traces, and it carries no parity hypothesis — the page's "$p = 2$ no obstruction is needed:" (l. 1521). Faithful.
- `ra_046_rem_ce_p2_reals` — 2√2 < 3 ∧ 0 < 3 − 2√2 ∧ 3 − 2√2 < 4 − 2√2: 3 > 2√2, the size margin (its positivity is the same fact restated, not a new claim), and the widening. Faithful.
- `ra_046_rem_ce_p3_real` — 3 < 2√3, l. 1525. Faithful.

**The drift — `ra_046_rem_ce_parity_margin` is stronger than the sentence.** The spec states `IsLeast {t | 2 < t ∧ t ∈ Θ(Γ0(2))} 4`: the lower bound (every trace of Γ0(2) above 2 is at least 4) AND the membership 4 ∈ Θ(Γ0(2)). The author asked V₁ to rule between this and the bound alone. Ruling: **the bound alone is the sentence; the membership half is not printed by it.**
- The page's words: the **parity** "only widens the" "rung's margin from $3 - 2\sqrt2$ to" 4 − 2√2. The subject that does the widening is the parity of Lemma 5.2(b); a parity can give the bound ≥ 4 and cannot give that 4 is realized.
- The same sentence fixes what the rung's margin means: its from-end, 3 − 2√2, is the margin certified by the size bound 3, and 3 is not a trace of Γ0(2) at all; so margin here is the certified gap (bound minus rung), and its to-end, 4 − 2√2, is the gap certified once the parity raises the bound to 4. Read so, the two ends of the sentence are parallel — `int_side_ge_three` (bound 3) and the bound 4 — which is what the remark's size-vs-obstruction point (l. 1527) is about.
- The realization of 4 is printed elsewhere, at Theorem 5.3's proof, Step 1, (5.10): "is at least $4$; and $4$ is realized, by" (l. 1494). That is Step 1's content (and the neighbour RA-046's proof material per `specs/RA-046.md` §6), not words of the corrected Remark 5.4.
- The counter-reading, recorded fairly: the comparison edition's wording (the rung wins by (5.14), served l. 1516–1518) read (5.14) as the actual winning gap in (5.13), where 4 is Step 1's realized candidate, and the corrected edition keeps the tag (5.14). But the corrected sentence replaced wins-by with widens-from-3 − 2√2-to, attributing the value to the parity alone; and Theorem 5.3's comparison (5.13) needs only the bound. The definite article sits on both ends of the corrected sentence (the rung's margin, from one value to the other) and so does not decide between them. The rule "no stronger — no clause the page does not print" decides it.
- **Spec's words vs the printed words:** spec §5 docstring "the least trace above 2 is 4, so the rung's margin is `4 − 2√2`" and statement `IsLeast … 4` vs printed "**parity** of Lemma 5.2(b) — $\Gamma_0(2)$ realizes no odd trace whatever — only widens the" (l. 1522) "rung's margin from $3 - 2\sqrt2$ to" (l. 1523), then (5.14) (l. 1524). Spec §3 bullet "only widens …" ("so the leg reads it as the actual margin: the least trace of Γ0(2) above 2 IS 4") and the §3 table row "only widens the rung's margin … to 4 − 2√2" carry the same reading.
- **Back to the author, the change asked:** state the bound, `∀ t ∈ realizedTraceSet ((CongruenceSubgroup.Gamma0 2).map (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ))), 2 < t → 4 ≤ t` (the `lowerBounds` half), its docstring saying what the parity certifies; and name the realization of 4 in §6 as Step 1's (5.10), l. 1494, not this sentence's. Nothing else in the leg moves; the three faithful theorems stand as written.

**Reals vs trace sets, which group, which coset — confirmed.** The trace-set clauses are about Θ(Γ0(2)), the integer coset of Γ0(2)⁺, carried into SL(2,ℝ) by `Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ)` exactly as the signed `ra_043b_fricke_grading` carries `Gamma0 p` (`EvenStages/Challenge.lean` l. 126–127, read). The rung is the value 2√2 of the second rung of the Fricke coset ((4.1) l. 1154–1157; (5.12) l. 1506–1510); the clauses use only that real number. 3 < 2√3 and 3 > 2√2 are reals.

**Sign convention — confirmed.** Up to sign through `realizedTraceSet` ("Traces are taken up to sign throughout", l. 282; the census exception, "the census counts reported in §5 and Appendix A are" sign-distinguished, l. 282–283, does not apply to Remark 5.4); above 2 as `2 < t` on the symmetric set, the neighbour's `IsSystolicTrace` convention (`EvenStages` l. 60–61). −1 ∈ Γ0(2), so the two conventions give the same set here.

**Hypotheses (the trap).** None in any of the four statements; integrality, parity and (in the drifting theorem) realization are all in the conclusion, none assumed.

**Locus — confirmed line by line.** Remark 5.4 l. 1519–1528; the added clauses at l. 1521–1523 and l. 1525; Lemma 5.2 l. 1451–1458, its (b) l. 1457–1458; Step 1 l. 1493–1497; Step 3's rungs l. 1507–1510 (the Step opens at l. 1506); (4.1) l. 1154–1157; trichotomy l. 1159–1160; §1.5 l. 282–284; served pdf physical page 38 (my render). No wrong line.

**Sentences about the earlier edition and the neighbours — checked.**
- Served l. 1514–1521 is Remark 5.4; its p = 2 sentence, p = 3 opening and closing sentence differ from the corrected text, and (5.14) is unchanged — holds (`diff`, `scratch/V1/diff-046.txt`). The spec's quoted run "it is a **parity**: … and the rung wins by" spans served l. 1516–1517 (a line break before its last two words); its words are right, its single-line form is not — non-blocking.
- "The corrected text is the filed RC-08 (`specs/RA-046.md` §6)" — holds: RA-046.md §6 names RC-08 with "at p = 2 no obstruction is needed: every integer trace above 2 is ≥ 3 > 2√2".
- `realizedTraceSet` at `EvenStages/Challenge.lean` l. 50–52 — holds. `ra_046_rem54_margins` (l. 185) states (5.14)'s decimal and 0 < 4 − 2√3 < 4 − 2√2, neither restated — holds.
- "no signed theorem states a least trace" of Γ0(2): my grep of `RootAtlas/*/Challenge.lean` for `Gamma0 2` returns `ra_089a_lands_in` (EvenStages l. 294–298), `ra_015a_second_rung` (Floors l. 186–191, the l. 190 hit), `ra_045_level_two` (Floors l. 394–396, parity only) — holds; none states a least trace or a bound ≥ 4.
- `ra_045_level_two` and `ra_045_odd_prime` carry Lemma 5.2(b) and (a) (Floors l. 385–397) — holds.

**Print-only greps** (`/usr/bin/grep -rn -F`, roots `Orchestrator/Papers/B1/` and `atlas-lean/editions/`, 13:18:44Z): "neither case generalises to the other for free" 5 hits (B1-PUB l. 1528, served edition l. 1521, B1-FULL l. 1501, section-5 l. 142, arxiv tree root-atlas.tex l. 2437); "a single sentence covering both cases" 4 hits (B1-PUB l. 1520, served l. 1515, B1-FULL l. 1495, section-5 l. 136); "One comparison is settled by size" 1 hit (B1-PUB l. 1527). Each equals the summary's list; no hit the spec's sentence does not name.

## RA-050a-attr-ce — V1-GREEN

**The page.** Corrected l. 1642–1649 (the leg's lines l. 1642–1647): "Over all cyclically reduced words of syllable length $\le 12$" (l. 1643) … "the realized integer traces of $G(5)$ are $0$, the trace of the elliptic $S$," (l. 1645) "and $\pm 2$, the traces of the parabolic constant words $(1^k)$ and $(4^k)$" (l. 1646). The comparison edition (l. 1633–1637) printed the set {0, ±2} over the same census with no attribution — holds as the spec says.

**The words, in Golden's model — confirmed.** `word (List.replicate k a)`, a ∈ {1, 4}, is the paper's W of (5.17) l. 1552 for the constant cyclic word (a^k) (l. 1554–1555); constant words are rotation-invariant, so no class representative is chosen. Own exact check over ℤ[φ] (`scratch/V1/v1_checks.py`, output `v1_checks.out`, 13:18:09Z): R⁵ = −1; R¹S = −T; R⁴S = −[[1, 0], [φ, 1]] — the spec's two identities hold.

**Range of k — the page's.** The appositive sits inside the census sentence ("Over all cyclically reduced words of syllable length $\le 12$", l. 1643; "at that depth has an integer trace", l. 1647), so 1 ≤ k ≤ 12 is the sentence's range; k ≥ 1 is (5.17)'s. That the families are parabolic at every k is Step 2 (l. 1591–1592) and §11 (l. 3509), not this sentence — correctly not stated.

**Sign — the page's.** The census is sign-distinguished (l. 282–283; "sign-distinguished, with the five rotation traces", l. 1635, and, across l. 1635–1636, the convention of Remark 5.7 by name), so "±2" is both values. The set equality states both: ⊆ (each constant word has trace 2 or −2) and ⊇ (each sign occurs). The per-k sign 2·(−1)^k is not printed and is not stated — right: the page prints "±2" for the two families, and stating the sign at each k would print what the page does not. Exclusivity (no other word has trace ±2) is not stated — right; the appositive names the source of ±2, it does not claim exclusivity.

**Parabolic / elliptic — the page's.** The trichotomy "A non-identity element of $\mathrm{PSL}(2,\mathbb R)$ is elliptic, parabolic or hyperbolic according as" |t| < 2, = 2, > 2 (l. 1159–1160); in the matrix model the identity of PSL is ±1, so `|tr| = 2 ∧ ≠ 1 ∧ ≠ −1` and `|tr| < 2 ∧ ≠ 1 ∧ ≠ −1` are the page's words. Own check: every constant word for k = 1, …, 12 has |tr| = 2 and is neither 1 nor −1; S has tr 0 and is neither.

**The theorem on S — printed content of the corrected sentence.** "the trace of the elliptic $S$," is l. 1645, inside the leg's lines, and is new in this edition (the comparison edition names no S in Remark 5.7). The value tr S = 0 is the neighbour's (`ra_050a_printed`, Golden l. 259, `S.trace = 0`) and is not restated; the added word elliptic is what `ra_050a_attr_ce_elliptic_S` states. It belongs to the leg: the coordinator's row names the ±2 half, the leg's line range carries both attributions, and the sentence is one sentence.

**Nothing stated that the page does not claim.** No membership, trace or parity hypothesis; both theorems are closed.

**Restated definitions — one line each** (bodies `diff`ed by me against `Golden/Challenge.lean`, 13:16:34Z, each prints nothing and exits 0; spec RA-050a-attr-ce l. 48, 50–54 against Golden l. 42, 47, 50, 53, 56, 69):
- `open scoped goldenRatio MatrixGroups UpperHalfPlane` — Golden l. 42, byte-identical; a notation line, no object.
- `RMat` — Golden l. 47, byte-identical; the real 2 × 2 matrices of (5.2) l. 1416–1420 — the ambient, no content; the paper's.
- `S` — Golden l. 50, byte-identical; [[0, −1], [1, 0]], (5.2) l. 1418 — the paper's S entry for entry.
- `T` — Golden l. 53, byte-identical; [[1, φ], [0, 1]], (5.2) l. 1419 with λ₅ = φ, (5.15) l. 1540 — the paper's T at q = 5.
- `R` — Golden l. 56, byte-identical; T * S, R = TS of (5.16) l. 1548 — the paper's R.
- `word` — Golden l. 69, byte-identical; R^{a₁}S ⋯ R^{a_k}S, (5.17) l. 1552, the unnormalized product as printed (not the sign-normalized blocks M_a of Theorem 5.5's proof) — the paper's W; no neighbour that makes the theorem easier.

**Locus — confirmed.** l. 1642–1647 for the leg, the remark l. 1642–1649, the attribution l. 1645–1646; (5.16)–(5.17) l. 1547–1552; cyclic word l. 1554–1555; (5.15) l. 1540; (5.2) l. 1416–1420; trichotomy l. 1159–1160; census convention l. 1634–1636 and l. 282–283; Step 2 l. 1591–1592; l. 3509; served pdf physical page 41 (my render).

**Sentences about the earlier edition and the neighbours — checked.** Served l. 1633–1637 text — holds (`scratch/V1/diff-050a.txt`). `ra_050a_printed` (Golden l. 255–260) states integer traces of words of length ≤ 12 lie in {0, 2, −2}, the R^a clause, S.trace = 0, and some word of trace 2 and some of trace −2, naming no word and saying nothing parabolic or elliptic — holds. `ra_050a_int_traces` (Golden l. 248–249), the whole-group set, beyond — holds.

**Level, at its smallest admissible value** (own script, values beside the verdict): k = 1: tr word[1] = −2, tr word[4] = −2, both parabolic; k = 2: +2, +2, parabolic; k = 3, …, 12 alternate −2, +2, all parabolic; the set over 1 ≤ k ≤ 12 is {−2, 2}. At k = 1 alone only −2 occurs; the "±" is a statement about the families over the range, which the set form reads correctly.

**Print-only grep:** "states why no census could show it" 2 hits (B1-PUB l. 1649, arxiv tree root-atlas.tex l. 2597) — equals the summary.

**Mathlib names:** `List.replicate` reads NOT FOUND by the classifier (13:18:16Z) and is Lean core: `def replicate : (n : Nat) → (a : α) → List α` at `Init/Data/List/Basic.lean:706` of the `v4.33.0` toolchain (read) — present at the pin, as the spec says.

## RA-085a-exact-ce — V1-GREEN

**The page.** Corrected l. 2605–2607 (l. 2604 blank): "one has $t^\sigma = 2 - 2\sqrt5 = -2.472135955\ldots$" (l. 2606). The comparison edition's l. 2575 printed the decimal alone without an ellipsis; `diff` of served l. 2570–2580 against corrected l. 2601–2611 shows exactly one changed line (13:16:49Z) — the spec's sentence holds.

**t^σ — the page's object.** "let $t^\sigma$ denote the trace read at the second real place of $K$" (l. 2587), K = ℚ(√5), σ its nontrivial automorphism (l. 2559–2560), t ∈ ℤ[φ] (l. 2560–2561). The second real place is the embedding composed with σ; σ(√5) = −√5 sends φ to ψ = (1 − √5)/2 (mathlib `Real.goldenConj`, `abbrev goldenConj : ℝ := (1 - √5) / 2`, scoped notation ψ, `GoldenRatio.lean` l. 40, 43; classifier FOUND, 13:18:16Z). So σ(x + yφ) = x + yψ for x, y ∈ ℤ — the spec's reading, and the neighbour's (`ra_084_archimedean` Golden l. 325–328, `ra_085a_instrument` l. 336–344, `ra_085a_four_phi` l. 350–355 — read, holds).

**The statement is the exact value the page prints, under no hypothesis the page does not give.** `(∃ x y : ℤ, x + yφ = 4φ) ∧ ∀ x y : ℤ, x + yφ = 4φ → x + yψ = 2 − 2√5`. The premise `x + yφ = 4φ` is the coordinate reading of the printed t = 4φ (l. 2606) quantified universally, not a fixing hypothesis; the existence conjunct is what the printed assertion of a value presupposes (t ∈ ℤ[φ], l. 2560–2561) and keeps the clause from holding vacuously — no new content. Own exact check: σ(0 + 4φ) = 4 − 4φ; 2 − 2√5 = 4 − 4φ (√5 = 2φ − 1); equal; 2 − 2√5 = −2.47213595499957939…

**Sign — confirmed.** The printed sign t = +4φ; σ is additive, so the PSL sign would flip both sides; the exact clause is stated at the printed sign. Not a trace-set statement.

**Definitions.** None restated (only φ, ψ through the scoped notation); asked of the reading x + yψ: the paper's object (σ on ℤ[φ] ⊂ K), not a neighbour that makes the theorem easier.

**Locus — confirmed.** l. 2604–2607 (sentence l. 2605–2607, added clause l. 2606); K, σ l. 2559–2560; Theorem 7.13's t^σ l. 2586–2587; Prop 7.12(i) l. 2570–2571 (its block to l. 2576); Remark 7.14 l. 2610–2615; served pdf physical page 63 (my render).

**Sentences about the neighbours — checked.** The bracket `[−2.4721359555, −2.4721359545)` of `ra_085a_four_phi` (Golden l. 352) is the rounding interval at the ninth decimal; the true value −2.4721359549995… is not a truncation of −2.472135955 (it lies above it), so the convention's rounding reading carries the new ellipsis with no new decimal clause owed — holds. `specs/RA-085a.md` §6 names Prop 7.12(i) as RA-083i, the FreeProduct unit (RA-085a.md l. 109, inside §6 l. 106–113) — holds.

**Print-only grep:** "Two computations reached this" 4 hits (B1-PUB l. 2607, served edition l. 2576, section-7 l. 385, B1-FULL l. 2538) — equals the summary.

## Quotes run through the corrected source

Every run quoted in this file and in the three specs' `print_read` lines reads `1` by `/usr/bin/grep -c -F` on `B1-PUB.md` (`4d107d33…`), 13:18:37Z — twenty-four runs, lines l. 282 (×2), 1155, 1159, 1493, 1494, 1508, 1521, 1522, 1523, 1525, 1554, 1555, 1592, 1635, 1643, 1645, 1646, 1647, 2559, 2560, 2587, 2606, 3509. Comparison-edition runs read `1` each on `4467dd95…` (l. 1515, 1516, 1519, 1520, 1521, 1634, 1636, 2575). No draft has moved: every spec cites the corrected source at `4d107d33`, which is the digest read now.

## Notes for the dispatching hand

- **Missing frozen copy.** `atlas-lean/editions/` holds only `B1-PUB-served-source-4467dd95.md` (listing 13:19:36Z). No frozen copy of the corrected edition `4d107d33…` exists; this read used the live path by digest, unchanged across the read. A frozen `B1-PUB-served-source-4d107d33.md` would let V₂ and later readers read the same bytes after the live file moves.
- **A ledger question, not a drift of these specs.** The corrected Remark 5.7 now prints the every-depth clause, "at every depth none has" with its citation (l. 1647–1648); the neighbour's whole-group theorem `ra_050a_int_traces` is keyed `beyond`. Whether its key moves to a printed (cited) route is the orchestrator's re-key question; this unit's spec names the clause and does not restate it, which is right.
- **Page dump.** `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/CorrectedRemarks/scratch/V1/pdf.txt` is a render of the served pdf (sha256 `cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a`), rebuilt by `pdftotext -layout qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf <scratch>/V1/pdf.txt`; it stays out of the commit.

## Working files (scratch, outside the commit's spec paths)

`Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/CorrectedRemarks/scratch/V1/`: `v1_checks.py` + `v1_checks.out` (the exact checks above — words, traces, σ(4φ), the reals, Γ0(2)/Γ0(3) traces in (2, 12] by brute force: {4, 6, 8, 10, 12} and {4, 5, 7, 8, 10, 11}); `diff-046.txt`, `diff-050a.txt` (comparison edition vs corrected); `spec-*.txt` / `nb-*.txt` (the definition bodies diffed); `pdf.txt` (render, above).

## Verdict lines appended

Each spec's last line, under its `## 7. Status` heading and below its `SPEC-DRAFT` line, clock 2026-11-24T13:22:28Z: RA-046-rem-ce `V1: V1-DRIFT …`; RA-050a-attr-ce `V1: V1-GREEN …`; RA-085a-exact-ce `V1: V1-GREEN …`. Nothing above those lines was edited. Parse re-run after the append (13:22:34Z): each spec `0 Lean line(s) over 100 code points`.

## Scan

The brief's self-scan, run 2026-11-24T13:22:34Z (a clean scan exits 1):

```
<repo>/specs/_V1-RA-CorrectedRemarks.md:0
<repo>/specs/RA-046-rem-ce.md:0
<repo>/specs/RA-050a-attr-ce.md:0
<repo>/specs/RA-085a-exact-ce.md:0
exit 1
```

V1-CLOSE 2026-11-24T13:22:34Z

## V₁-2 (repeat, RA-046-rem-ce) 2026-11-24T13:27:28Z

standing_body: `SEAT-V1.md` sha256 b23d0b723a571d8d26965846c6149391ac17040efd74a4295faf16cccd08b627 (shasum 2026-11-24T13:27:21Z) — matches the digest this brief names.
edition_read: 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 · pdf cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a · 2026-11-24T13:27:21Z (pdf 13:27:24Z)
second_source_reading: 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 · 2026-11-24T13:28:57Z — unchanged. No frozen copy of the corrected edition under `atlas-lean/editions/` (note for the dispatching hand, carried from the first V₁).
order of reading: the corrected source first (l. 1451–1458, 1490–1528 by `sed -n`), then `RA-046-rem-ce.md` whole, then this file's first-V₁ section and the summary's lines on this leg (`_UNIT-RA-CorrectedRemarks.md` l. 25, 33–34, 99, 113, 129, 155), then the neighbours (`Floors/Challenge.lean` l. 82–98, 184–192, 392–397; `EvenStages/Challenge.lean` l. 50–62, 120–128, 288–298; `specs/RA-046.md` §6).

| leg | verdict | parse | level |
|---|---|---|---|
| RA-046-rem-ce (repeat 2, the leg as it now stands: four theorems and `realizedTraceSet`) | **V1-GREEN** | `0 Lean line(s) over 100 code points` (13:28:52Z) | not quantified over the level — Remark 5.4's clauses sit at the named primes p = 2 and p = 3 |

**The repaired theorem, `ra_046_rem_ce_parity_margin` — faithful.** Now `∀ t ∈ realizedTraceSet ((CongruenceSubgroup.Gamma0 2).map (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ))), 2 < t → 4 ≤ t`, exactly the change the first V₁ asked (13:22:28Z). Against the page, read fresh: the subject of the widening is the "**parity** of Lemma 5.2(b)" (l. 1522), which "only widens the" (l. 1522) "rung's margin from $3 - 2\sqrt2$ to" (l. 1523) 4 − 2√2 (5.14) (l. 1524). A parity certifies the bound ≥ 4 on Θ(Γ0(2)) above 2 and nothing about attainment; the sentence's from-end 3 − 2√2 is a certified margin (3 is not a trace of Γ0(2)), so the to-end is read the same way. The realization of 4 is Step 1's: "is at least $4$; and $4$ is realized, by" (l. 1494, count 1), with (5.10) at l. 1496–1497. No stronger: no membership 4 ∈ Θ is stated. No weaker: the bound is the whole trace-set content of the clause; the real half (3 − 2√2 < 4 − 2√2) is `ra_046_rem_ce_p2_reals`'s third conjunct and (5.14)'s decimal is the signed `ra_046_rem54_margins`. **The trap:** the statement is closed — no parity, membership or realization hypothesis; the parity is the proof's. **True as printed:** my exact check (`scratch/V1-2/checks.py` → `checks.out`, 13:28:47Z) over Γ0(2) in the box |a|, |d|, |c| ≤ 30: |traces| above 2 are {4, 6, 8, …}, min 4, all even, no odd trace anywhere; 8 < 9 (2√2 < 3), 9 < 12 (3 < 2√3). The docstring now says what the parity certifies and no more ("A bound only: that 4 is realized is Step 1's (5.10), l. 1494, not stated").

**The other three theorems and `realizedTraceSet` — byte-identical, re-read and faithful.** Byte comparison (`scratch/V1-2/bytecmp.py` → `bytecmp.out`, 13:27:46Z), each declaration of spec §5 (docstring + statement) and the §3 definition block tested as a substring:
- `ra_046_rem_ce_int_side_ge_three`: in `scratch/M/probe.lean` True · in `scratch/M-2/probe.lean` True
- `ra_046_rem_ce_p2_reals`: True · True
- `ra_046_rem_ce_p3_real`: True · True
- `ra_046_rem_ce_parity_margin`: in M False · in M-2 True (the one repaired declaration)
- `realizedTraceSet` block: in M True · in M-2 True · in `RootAtlas/EvenStages/Challenge.lean` True (l. 50–52)
- the whole §5 block: in M False · in M-2 True. `diff scratch/M/probe.lean scratch/M-2/probe.lean`: lines 46–50 only (the repaired docstring and statement). Probe digests: M `8fe51a70…`, M-2 `edb8395e…`.
Read again against the page: `int_side_ge_three` — "every integer trace above $2$ is at least $3 > 2\sqrt2$" (l. 1521), Θ(Γ0(2)) up to sign, no parity (the page's "no obstruction is needed"); `p2_reals` — 3 > 2√2, 3 − 2√2 > 0, 3 − 2√2 < 4 − 2√2 (l. 1521–1523); `p3_real` — "At $p = 3$ an obstruction is needed, since $3 < 2\sqrt3$" (l. 1525). `realizedTraceSet` is the paper's Θ up to sign ("Traces are taken up to sign throughout", l. 282), not a neighbour.

**Sentences of §3 and §6 the repair rewrote — each checked.**
- §3 table row "only widens …" (1522–1524): line numbers right; "the realization of 4 is Step 1's (5.10), l. 1494" — holds.
- §3 bullet "only widens …": "(l. 1522)" for the parity — holds; "(l. 1494: "is at least $4$; and $4$ is realized, by")" — count 1 at l. 1494, holds; "3 is not a trace of Γ0(2) at all" — true (Lemma 5.2(b), l. 1457–1458; my check); "Ruled by V₁ at 2026-11-24T13:22:28Z …" — holds (the first V₁ line, spec l. 139).
- §3 Hypotheses bullet "(the realization of 4 is in no statement of this leg)" — holds (§5 has no membership).
- §5 overlap paragraph: `ra_045_level_two` at Floors l. 394–396, parity only — holds; my grep of `RootAtlas/*/Challenge.lean` for `Gamma0 2` (13:28:13Z) returns `ra_089a_lands_in` (EvenStages l. 295, 298), `ra_015a_second_rung` (Floors l. 190, N² ∈ Γ0(2), trace 6), `ra_045_level_two` (Floors l. 395–396) — none states a bound on Γ0(2)'s traces above 2; the level-general `tMin` theorems (Floors l. 335–337 RA-036, l. 465–468 RA-066a; CorrectedSystole l. 98–99) are not evaluated at p = 2 — holds. "the `lowerBounds` half of the first draft's `IsLeast … 4`" — holds (`IsLeast s 4` = 4 ∈ s ∧ 4 ∈ lowerBounds s, and the lowerBounds half of {t | 2 < t ∧ t ∈ Θ} is the stated ∀-form).
- §6 bullet "Not that the trace 4 is realized by Γ0(2)": Step 1 at l. 1493–1497 — holds (Step 1 heading l. 1493, (5.10) l. 1496–1497); l. 1494 quote count 1 — holds; "Step 1's content and the neighbour RA-046's proof material" — holds (`specs/RA-046.md` §6 l. 107 names "its least integer trace above 2 is 4 by (5.10)" among the printed proof's Steps 1–2 facts, unclaimed by RA-046).
- §5 prose (iii) and the docstring: say the bound and not the realization — holds.

**Non-blocking note.** §4's proof-routes sentence still reads "`Matrix.det_fin_two_of` for (5.10)", and §4 keeps `IsLeast` in the classifier record; no statement of this leg now carries (5.10) or `IsLeast`. The §5 overlap paragraph and the summary (l. 99) say so; §4 was not rewritten. A record of the first draft, not a drift of the statement.

**Sign convention — confirmed** (unchanged): up to sign via `realizedTraceSet` (l. 282; Remark 5.4 is not a census count), "above 2" as `2 < t` (the neighbour's `IsSystolicTrace`, EvenStages l. 60–61); −1 ∈ Γ0(2), so the two conventions give one set here. **Locus:** l. 1519–1528 right; the added clauses at l. 1521–1523 and l. 1525 match `diff` of served l. 1514–1521 against corrected l. 1519–1528 (13:28:52Z; (5.14) l. 1524 unchanged).

**Verdict appended** as `RA-046-rem-ce.md`'s last line, below its `SPEC-REPAIRED` line, clock 2026-11-24T13:29:28Z.

Files written: `lean-papers/specs/RA-046-rem-ce.md` (one `V1:` line appended), this section; scratch `…/units/CorrectedRemarks/scratch/V1-2/` — `bytecmp.py`, `bytecmp.out`, `checks.py`, `checks.out`.

Parse re-run after the append (13:29:35Z): `RA-046-rem-ce.md` `0 Lean line(s) over 100 code points`.

Scan (the standing body's scan line, 2026-11-24T13:29:35Z, over the two specs-folder files and the scratch files):
```
<repo>/specs/_V1-RA-CorrectedRemarks.md:0
<repo>/specs/RA-046-rem-ce.md:0
…/scratch/V1-2/bytecmp.out:0
…/scratch/V1-2/bytecmp.py:0
…/scratch/V1-2/checks.out:0
…/scratch/V1-2/checks.py:0
exit 1
```

V1-2-CLOSE 2026-11-24T13:29:41Z
