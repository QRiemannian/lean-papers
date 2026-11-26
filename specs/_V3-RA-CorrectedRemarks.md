edition_read: 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 · cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a 2026-11-24T13:56:47Z
challenge_lean: bc9a3c8d42cec16b0d314b0e1c7603d35451a01e30b6debf3c6d122989563f69  lean-papers/RootAtlas/CorrectedRemarks/Challenge.lean — equal to the brief's V2 signature (2026-11-24T13:56:47Z)

# V3 — unit RA-CorrectedRemarks (`RootAtlas/CorrectedRemarks`), last reader, part 1

Seat: general-purpose leaf, fresh context, scoped from disk. Opened in part 1: the frozen served source
(`atlas-lean/editions/B1-PUB-served-source-4d107d33.md`), the served pdf (text dump in scratch), and the
unit's `Challenge.lean` and `Solution.lean`. Nothing else opened. Both edition digests and the
`Challenge.lean` digest equal the brief's (lines 1–2 above).

## 1. Sections read whole (served source, line ranges)

- §1.5 Notation and conventions, l. 280–319 (traces up to sign, census sign-distinguished: l. 282–283).
- §4.1 The threshold, l. 1152–1170 (the elliptic / parabolic / hyperbolic classification on |t|: l. 1159–1160).
- §5 opening and §5.1, l. 1384–1446 ((5.1)–(5.4), the groups, Θ(Γ) up to sign at l. 1409–1410, Remark 5.1).
- §5.2, l. 1447–1535 (Lemma 5.2, Theorem 5.3 with Steps 1–4 and (5.10)–(5.13), Remark 5.4 l. 1519–1528, its Verification).
- §5.3, l. 1536–1650 ((5.15)–(5.17), Theorem 5.5 and proof, Corollary 5.6, both Verifications, Remark 5.7 l. 1642–1650).
- §5.4, l. 1651–1665.
- §7 opening, l. 2214–2226; §7.4 whole, l. 2469–2629 (Prop 7.9, Prop 7.10, Rem 7.11, the K / σ / L paragraph l. 2557–2563,
  Prop 7.12, Theorem 7.13 and Verification, the converse paragraph l. 2605–2608, Rem 7.14, the closing paragraph).
- Revisions, l. 4012–4031 (the November 2026 revision "corrects remarks and prose in §§1, 3–7").
- Served pdf (pdftotext -layout): Remark 5.4 on p. 38, Remark 5.7 on p. 41, the converse paragraph on p. 63 — each reads as the source lines above.

## 2. Challenge.lean against the page

Definitions.
- `realizedTraceSet` — the paper's Θ, up to sign (l. 282: "Traces are taken up to sign throughout (the census counts reported in §5 and Appendix A are"); the `t ∨ −t` clause is that convention. The paper's object. CLEAN.
- `RMat`, `S`, `T`, `R`, `word` — (5.2) at q = 5 with λ₅ = φ ((5.15) l. 1540), R = TS ((5.16) l. 1548), W = R^{a₁}S⋯R^{a_k}S ((5.17) l. 1552). The paper's own lift to SL(2,ℝ), which is the lift the sign-distinguished census reads. CLEAN.

Theorems.
- `ra_046_rem_ce_int_side_ge_three` — l. 1521: "$p = 2$ no obstruction is needed: every integer trace above $2$ is at least $3 > 2\sqrt2$, and the". The integer side is Γ0(2) (l. 1519 "The integer side does not lose"); Lean quantifies over Θ(Γ0(2)) up to sign with 2 < t. Same claim, same convention. CLEAN.
- `ra_046_rem_ce_p2_reals` — l. 1521 (3 > 2√2) and l. 1523: "rung's margin from $3 - 2\sqrt2$ to" with (5.14) l. 1524. Lean: 2√2 < 3, 0 < 3 − 2√2, 3 − 2√2 < 4 − 2√2 ("widens"). CLEAN.
- `ra_046_rem_ce_p3_real` — l. 1525: "At $p = 3$ an obstruction is needed, since $3 < 2\sqrt3$, and it is a **quadratic non-residue**:". CLEAN.
- `ra_050a_attr_ce_constant_words` — l. 1646: "and $\pm 2$, the traces of the parabolic constant words $(1^k)$ and $(4^k)$: no hyperbolic class". Set of signed traces of `word (List.replicate k a)`, a ∈ {1,4}, 1 ≤ k ≤ 12 (the census depth, l. 1643 "syllable length $\le 12$"), equals {2, −2}; each with |tr| = 2 and ≠ ±1, which is "parabolic" on l. 1159: "A non-identity element of $\mathrm{PSL}(2,\mathbb R)$ is elliptic, parabolic or hyperbolic according as". Sign-distinguished per l. 283 (census exception). Both directions of the attribution delivered by the set equality. CLEAN.
- `ra_085a_exact_ce_four_phi` — l. 2606: "Proposition 7.12: at $t = 4\varphi$ one has $t^\sigma = 2 - 2\sqrt5 = -2.472135955\ldots$, so $|t^\sigma| > 2$ and". σ is K's nontrivial automorphism (l. 2560: "let $\sigma$ be its nontrivial automorphism, and for a hyperbolic class of trace $t \in"), t ∈ ℤ[φ] (l. 2561); Lean reads σ as x + yφ ↦ x + yψ on ℤ-coordinates, with existence and a ∀ over representations (so no uniqueness is assumed). ψ = σ(φ). The printed sign t = +4φ is used, as printed. The paper's object. CLEAN.

V3-FINDING ra_046_rem_ce_parity_margin — l. 1523: "rung's margin from $3 - 2\sqrt2$ to" with l. 1524: "$$4 - 2\sqrt2 \;=\; 1.1716\ldots \tag{5.14}$$" (the margin widens TO 4 − 2√2, a value) vs the Lean `∀ t ∈ realizedTraceSet (Γ0(2) ↦ SL(2,ℝ)), 2 < t → 4 ≤ t` (the margin is AT LEAST 4 − 2√2). Weaker than the page: the value needs 4 to be realized, which the page carries at l. 1494: "even, so the least integer trace exceeding $2$ is at least $4$; and $4$ is realized, by" and (5.10). The docstring declares the omission ("A bound only"); a declared weakening is still a weakening. Repair shape (the wall's): a conjunct `4 ∈ realizedTraceSet (…)`, or a named neighbour theorem that delivers it. If the wall reads the remark's subject ("the parity … only widens") as attributing only the bound to parity, this reads CLEAN — the reading is the wall's.

V3-FINDING ra_050a_attr_ce_elliptic_S — l. 1645: "distinct traces — the realized integer traces of $G(5)$ are $0$, the trace of the elliptic $S$," vs the Lean `|S.trace| < 2 ∧ S ≠ 1 ∧ S ≠ -1`. The page attributes the value 0 to S and calls S elliptic; the Lean carries ellipticity only and drops `S.trace = 0` — weaker than the page and weaker than its own docstring ("`S`, of trace `0`, is elliptic"). Repair shape (the wall's): a conjunct `S.trace = 0`, or a named neighbour theorem that states it.

The sign convention, clause by clause: Remark 5.4's trace-set clauses up to sign through `realizedTraceSet` (l. 282) — the page's; Remark 5.7's ±2 sign-distinguished (l. 282–283, the census exception; l. 1635: "sign-distinguished, with the five rotation traces $0, \pm\varphi, \pm\varphi^{-1}$, the convention of") — the page's; §7's t = 4φ at the printed sign — the page's. No mismatch.

The trap: no theorem carries a hypothesis; none assumes its own hard step.

Sanctioned deviation / prior edition: none found in the statements read against the corrected page. (The prior edition was not opened — out of part-1 scope; the Revisions section l. 4022–4028 records that the November revision corrected remarks and prose in §§1, 3–7.)

V3-UNCARRIED (report only; restricted to the unit's three loci — the rest of §§5.2, 5.3, 7.4 is other units' ground per the docstrings, not checked here):
- V3-UNCARRIED Remark 5.4, l. 1524 — the value (5.14) "4 − 2√2 = 1.1716…" (a decimal enclosure).
- V3-UNCARRIED Remark 5.4, l. 1526 — "the trace $3$ is excluded by (5.11) alone": Γ0(3) realizes no trace 3 (stated in the Challenge's docstring as the neighbour leg `RootAtlas.EvenStages.ra_046_rem54_margins`; not opened in part 1).
- V3-UNCARRIED Remark 5.4, l. 1526–1527 — "the rung wins by the smaller margin $4 - 2\sqrt3$": 0 < 4 − 2√3 < 4 − 2√2, and the margin's value (needs 4 realized in Γ0(3)).
- V3-UNCARRIED Remark 5.7, l. 1642 — "Corollary 5.6 excludes $3$" (Corollary 5.6's ground).
- V3-UNCARRIED Remark 5.7, l. 1645 — the census claim that the realized integer traces of G(5) at syllable length ≤ 12 are exactly {0, ±2} (exhaustiveness), and l. 1646–1647 "no hyperbolic class at that depth has an integer trace, and at every depth none has" ([18, Corollary 3.4]).
- V3-UNCARRIED §7.4, l. 2605 — "The converse of Theorem 7.13 is false" (∃ a hyperbolic non-reciprocal class with |t^σ| > 2).
- V3-UNCARRIED §7.4, l. 2606–2607 — the decimal "−2.472135955…", "|t^σ| > 2" (an immediate corollary of the theorem, not stated), "$L$ is totally real", and "the class is not reciprocal" (Proposition 7.12 (i)'s ground, with the link of t = 4φ to the class (1,1,2) at l. 2570–2572).

## 3. Solution.lean

Imports (pasted): `import Mathlib` — the one import line; no neighbour `Solution` module, no sibling-library module.
Restated declarations: the `open scoped` line through `word` extracted from both files (Challenge l. 40–83, Solution l. 16–59, 44 lines each) and diffed — `diff` output empty, exit 0 (scratch `decl-challenge.txt`, `decl-solution.txt`). The seven theorem statements extracted from both files and diffed (the one term-mode `:=` normalised to `:= by`) — `diff` output empty, exit 0; seven theorems in each file.
Neighbour declarations used: none (no import beyond Mathlib). Helpers are the file's own `crm_*` theorems (`crm_gamma0_two_even`, `crm_map_trace`, `crm_gamma0_two_ge_four`, `crm_R`, `crm_RS`, `crm_R4S`, `crm_word_rep`, `crm_powA`, `crm_powB`, `crm_const_word`, `crm_two_sign`): no `def`, `notation`, `local`, `instance`, `axiom`, `opaque`, `set_option` or `attribute` line; no `sorry`, `admit` or `native_decide` (grep). Nothing proves a theorem by changing what it means. CLEAN.

## Scan
- Unit scan over `lean-papers/RootAtlas/CorrectedRemarks/`: no output, exit 1 (clean).
- Self-scan over this file: `0`, exit 1 (clean).

## Part-1 verdict
V3-FINDING ×2 (`ra_046_rem_ce_parity_margin` — bound where the page prints a value; `ra_050a_attr_ce_elliptic_S` — drops tr S = 0); the other five theorems and all six definitions V3-CLEAN; Solution.lean V3-CLEAN; V3-UNCARRIED ×7 items listed above (report only).

PART-1-CLOSED 2026-11-24T14:00:11Z

PART-2-OPENED 2026-11-24T14:00:58Z

# Part 2

Opened in part 2 (in this order): `RootAtlas/CorrectedRemarks/formalization.yaml`, `RootAtlas/CorrectedRemarks/BUILD-LOG.md`, `specs/RA-046-rem-ce.md`, `specs/RA-050a-attr-ce.md`, `specs/RA-085a-exact-ce.md`, `specs/_UNIT-RA-CorrectedRemarks.md`, `specs/_V1-RA-CorrectedRemarks.md`, `specs/_V2-RA-CorrectedRemarks.md`; then, for the uncarried items only, the neighbours' `Challenge.lean` — `EvenStages` (l. 178–192), `Golden` (l. 240–262, 345–358, 425–450), `Floors` (l. 380–398) — and a `/usr/bin/grep` of `RootAtlas/*/Challenge.lean` and `specs/` for the Prop 7.12 (i) carrier. Part 1 is not edited; what changes is written here.

## The marks

V3-MARK RA-046-rem-ce — route: printed · beyond: false — agrees with the record. The page prints the argument for each clause: size alone for "at least 3" (l. 1521, "no obstruction is needed"), the parity of Lemma 5.2(b) for the bound 4 (its proof (5.8)), and arithmetic for the reals. The Lean proof takes the same route: integrality of the mapped trace for ≥ 3 (`crm_map_trace`, then `omega`), the parity re-proved from det = 1 and c even, so a·d is odd, which is (5.8) (`crm_gamma0_two_even`, `crm_gamma0_two_ge_four`), and `Real.sq_sqrt` with `nlinarith` for the reals. The statements are exactly the printed range, so beyond is false.

V3-MARK RA-050a-attr-ce — route: printed · beyond: false — differs on the route: the record says `other` because it reads the sentence's support as the census alone (l. 1643–1645). The page also prints the argument for this attribution, at Theorem 5.5's proof, Step 2, l. 1591: "**Step 2 ($m = 0$).** Then $a_i \in \{1,4\}$ for every $i$. If the cyclic word is constant, $W$ is", continued at l. 1592 ("the parabolic $T^{\pm k}$, of trace $\pm 2$"). The Lean proof follows that argument. For (1^k) it is literally the printed form: R S = −T, so the word is (−T)^k = ±T^k. For (4^k) it is the same up to conjugacy: R⁴S = −[[1,0],[φ,1]], which is S-conjugate to ±T^{−1}, and the proof computes this conjugate form directly instead of conjugating. The trace is 2(−1)^k and the matrix is not ±1. For S, the elliptic clause is read off the entries, as the page's "the elliptic $S$" does. On reading Step 2 as the printed argument the mark is `printed`; the record's `other` holds only if a route must be printed at the sentence itself and not elsewhere in the paper. That reading is the wall's. Beyond is false either way: the statement stops at k ≤ 12, although the proof is uniform in k ≥ 1.

V3-MARK RA-085a-exact-ce — route: printed · beyond: false — agrees with the record. The page prints no argument for "$t^\sigma = 2 - 2\sqrt5$" (l. 2606); it is a direct evaluation of σ, defined at l. 2560, on the printed t. The Lean proof is that evaluation. The irrationality of φ forces the coordinates of 4φ to be (0, 4), which the page's definition of t^σ on ℤ[φ] (l. 2560–2561) presupposes. Then 4ψ = 2 − 2√5 by unfolding `Real.goldenConj`. Neither the existence conjunct nor the ∀ over representations goes beyond the page.

## The open notes in the record

- `_UNIT` and `_V1`, note for the dispatching hand: "No frozen copy of the corrected edition `4d107d33…` exists" — settled. `atlas-lean/editions/B1-PUB-served-source-4d107d33.md` exists; its sha256 at the head of this file equals the live source's, and V₂ found it there at 13:35Z.
- The three spec headers still say "no frozen copy of this edition exists yet" (V₂ names it) — still open as a stale header line, non-blocking, for the orchestrator's tidy.
- `_UNIT` side note: `Papers/B1/draft/section-5.md` and `B1-FULL.md` still carry the served wording of Remark 5.4 — still open, for the orchestrator. It is not this unit's, and I did not open those files.
- `_UNIT` "the one thing V₁ should look hardest at", per leg — settled by V₁ (13:22:28Z; V₁-2 13:29:28Z) and V₂ (13:39:08Z).
- `RA-050a-attr-ce` §3, "V₁ may rule (b) out of the row's scope" — settled: V₁ ruled `ra_050a_attr_ce_elliptic_S` into the row, and V₂ concurred.
- `_V1` ledger question: the corrected Remark 5.7 now prints "at every depth none has" with [18, Corollary 3.4] (l. 1647–1648), while Golden's `ra_050a_int_traces` is keyed `beyond` — still open, the orchestrator's re-key question. I find no ruling in this unit's record.
- `_V1` (V₁-2) non-blocking note: `RA-046-rem-ce` §4 still names `IsLeast` and `Matrix.det_fin_two_of` for (5.10), from the first draft — still open as a record tidy, for the spec author or the orchestrator. No statement carries either name.
- `_V1` non-blocking note: a quoted served-edition run in `RA-046-rem-ce` §2 spans served l. 1516–1517 — informational. That edition is not the source of record; nothing is owed.
- `_V2` note: the print-only grep counts move by one because the frozen copy sits under the editions root — settled as information. Each standing is unchanged: prose, carried by nothing formal.
- `formalization.yaml` `proofs_phase.comparator`: "landrun: the macOS shim, not sandboxed" — still open, for the wall. It is a standing flag on the checker's host and not this unit's.
- `RA-085a-exact-ce` §6 (and `RA-085a.md` l. 109) names the class (1,1,2) and its non-reciprocity as "Prop 7.12(i)'s (RA-083i, FreeProduct unit)". There is no `RootAtlas/FreeProduct/` directory and no `specs/RA-083i.md` (listing and grep, this act), so the pointer names a unit that does not exist — still open, for the orchestrator.

## The part-1 uncarried items

- Remark 5.4, l. 1524, the decimal of (5.14) — carried by `RootAtlas.EvenStages.ra_046_rem54_margins` (EvenStages l. 185), in both the truncation and the rounding forms.
- Remark 5.4, l. 1526, "the trace $3$ is excluded by (5.11) alone" — carried by `RootAtlas.Floors.ra_045_odd_prime` (Floors l. 385) at p = 3, t = 3, an immediate corollary: 3² − 4 = 5 ≡ 2 is not a square mod 3. It is stated over Γ0(3) ⊂ SL(2,ℤ), up to sign.
- Remark 5.4, l. 1526–1527, the smaller margin 4 − 2√3 — carried by `RootAtlas.EvenStages.ra_046_rem54_margins` (0 < 4 − 2√3 < 4 − 2√2). Its certified reading, a bound of 4 on Γ0(3)'s traces above 2, follows from `ra_045_odd_prime` at t = 3 with integrality. Read as a realized margin it would need 4 ∈ Θ(Γ0(3)), which is Theorem 5.3's Step 2 and not this remark's (same reading as l. 1523, below).
- Remark 5.7, l. 1642, "Corollary 5.6 excludes $3$" — carried by `RootAtlas.Golden.ra_049_unrealized` (Golden l. 240): no element of G5R has trace ±3, and 3 < 2φ.
- Remark 5.7, l. 1645–1647, the census set {0, ±2} at depth ≤ 12 and "no hyperbolic class at that depth has an integer trace" — carried by `RootAtlas.Golden.ra_050a_printed` (Golden l. 255). It states integer traces in {0, ±2}, S.trace = 0, and both ±2 realized; the hyperbolic clause follows at once. "At every depth none has" is carried by `RootAtlas.Golden.ra_050a_int_traces` (Golden l. 248), keyed beyond (the open re-key note above).
- §7.4, l. 2605–2607, "The converse of Theorem 7.13 is false", "the class is not reciprocal", and the class (1,1,2) of trace 4φ — carried by none. No theorem of any `RootAtlas/*/Challenge.lean` states the non-reciprocity of (1,1,2) or the converse's failure (grep for `ra_083`, `[1, 1, 2]`, `converse`, `reciprocal`). The record's pointer (RA-083i, FreeProduct) names no existing unit. For the wall: scope.
- §7.4, l. 2606–2607, the decimal −2.472135955…, |t^σ| > 2 and "$L$ is totally real" — carried by `RootAtlas.Golden.ra_085a_four_phi` (Golden l. 350). Its docstring cites the served edition ("no ellipsis; read as rounded"); V₁ found that its bracket still holds with the corrected ellipsis.

## What part 2 changes in my part-1 reading

- `V3-FINDING ra_046_rem_ce_parity_margin` — withdrawn; it reads CLEAN. The record's argument (V₁ 13:22:28Z, RA-046-rem-ce §3) is the page's own words: the sentence's from-end, "rung's margin from $3 - 2\sqrt2$ to" (l. 1523), cannot be a realized margin, because 3 is not a trace of Γ0(2) at all (Lemma 5.2(b)). So "margin" in that sentence is the certified gap, and its to-end, 4 − 2√2, is read the same way. The bound is then the whole trace-set content, and the subject, the parity, certifies exactly that. I missed this in part 1 because I read the to-end alone. The realization of 4 stays printed at l. 1494 and is carried by no statement here — rightly.
- `V3-FINDING ra_050a_attr_ce_elliptic_S` — withdrawn as a statement finding; it reads CLEAN. The value half of "$0$, the trace of the elliptic $S$," (l. 1645) is carried by the signed `RootAtlas.Golden.ra_050a_printed` (`S.trace = 0`, Golden l. 255), on Golden's `S`, whose body equals this unit's `S` byte for byte. This leg's scope is the word the corrected edition added, "elliptic", which the theorem states. What remains is a docstring wording, not a finding: "`S`, of trace `0`, is elliptic" reads as if the statement carried the value. That tidy is the wall's or the author's, and the statement is unchanged.
- All other part-1 readings stand. The unit's verdict after part 2 is V3-CLEAN for all seven theorems, the six definitions and `Solution.lean`. The route mark of RA-050a-attr-ce differs from the record (printed vs other, above). One uncarried clause has no carrier in the library (Prop 7.12 (i) and the converse's failure).

## Scan (part 2)
- Unit scan over `lean-papers/RootAtlas/CorrectedRemarks/`: no output, exit 1 (clean).
- Self-scan over this file, before this section: `0`, exit 1 (clean).

PART-2-CLOSED 2026-11-24T14:03:17Z
