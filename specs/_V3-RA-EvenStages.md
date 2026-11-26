edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T17:51:53Z
challenge_sha256: f34602971ca3079d96d9ce0f5159d46e5934e8a3c6c908d66144e31cbf16b42e — equal to the brief's (V₂'s signature); read 2026-11-23T17:51:53Z

# V₃ row-independent pass — unit RA-EvenStages (`RootAtlas/EvenStages`)

*Seat brief `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/EvenStages/SEAT-V3.md` (sha256 2a33e1b05df3f0b867815d4acda2a474fd1a647cf359fe4208f50eed0ffdef4e, read whole).*

**ORDER: LATE — read:`Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/EvenStages/V3-NOTES.md`.** Declared at the act: the seat opened V3-NOTES.md (sha256 603be795…, equal to the brief's) in the same tool batch as the brief itself, before part 1 was begun — against the brief's order (part 2 material before part 1). It was not opened again before `PART-1-CLOSED`. Part 1 below is still read from the paper and the two Lean files, every finding grounded at a line of the served source; but the notes' content (the route notes, the V₁ observations on ⊔ at p = 1, Cor 8.5(iv), the §1.4/§1.5 locus label) was in this seat's context while part 1 was written, so part 1 is **not** the row-independent reading the pass asks for. The level above decides whether a fresh seat re-runs part 1.

## Part 1 — own reading

### 1.1 The sections read whole (served source `Orchestrator/Papers/B1/draft/B1-PUB.md`)

Loci taken from the docstrings of `Challenge.lean`; each section read whole, every statement, display, remark, verification paragraph and table in it.

- §5 head and §5.1 *Traces, lengths, and the two graded groups* — l. 1379–1441 (incl. (5.1)–(5.4), Rem 5.1, the verification paragraph).
- §5.2 *The systoles of G(4) and G(6)* — l. 1442–1528 (Lemma 5.2, (5.5)–(5.8), Thm 5.3 with (5.9)–(5.13), Rem 5.4 (5.14), the verification paragraph).
- §8 head and §8.1 *Realized traces, and the two ambient objects* — l. 2599–2646 ((8.1)–(8.4)).
- §8.2 *The realized set of X(1)* — l. 2647–2680, read for continuity; no theorem of this unit cites it, so nothing in it is counted below.
- §8.3 *The realized set of G(4), in closed form* — l. 2681–2803 ((8.7)–(8.22), Thm 8.2, Prop 8.3, Rem 8.4, Cor 8.5, Rem 8.6).
- §8.4 *Trace gaps in the ring* — l. 2804–2853 (Cor 8.7 (8.23), the parity paragraph, the unnumbered statement *The realized set of G(6)* and its proof, the verification paragraph).
- §1.2 *The domain, and its edges* — l. 77–114 (RA-N4's l. 102–103); §1.3, the §8 paragraph — l. 211–228 (RA-N4's l. 219–221).
- Conventions where they live: Table 1.1 and its caption l. 60–75 (the four stages); §1.4 l. 248–277 (the decimal convention, l. 253–256); §1.5 l. 278–316 (traces up to sign l. 280–282; ε_D and Reg l. 286–287); §3.1 l. 724–779 (floor, w_p (3.1), squarefree p ≥ 1, Rem 3.2 / (3.7)); (3.20) l. 870–875 (the Fricke-coset element shape); §4 l. 1150–1158 ((4.1)–(4.2), the elliptic/parabolic/hyperbolic split) and Thm 4.5 with its proof l. 1233–1253 (the identifications G(4) = Γ0(2)⁺, G(6) = Γ0(3)⁺ and the sense of "="); §10.2 l. 3336–3351 (*primitive*, Rem 10.4).
- Served pdf: dumped by `pdftotext -layout` (scratch, named in the return); spot passages agree with the source ((5.14), l. 1419's decomposition sentence, Cor 8.5 (ii)).

### 1.2 Definitions, read as part of the statements

- `heckeLambda`, `heckeS`, `heckeT` — (5.2) l. 1413–1415 exactly. `heckeLambda` is total in `q : ℕ` (the page has q ≥ 3, l. 1411); every theorem instantiates it at q ∈ {3, 4, 5, 6}, so nothing rides on the extension. The paper's object.
- `heckeGroup q` = closure of {S, T} in SL(2,ℝ): the full preimage of the paper's G(q) ≤ PSL(2,ℝ) (it holds S² = −1), the standing matrix-group reading of l. 1411–1412. The paper's object, read through the sign convention below.
- `heckeR` — l. 1482 l. "where $R = TS$". The paper's object.
- `realizedTraceSet G` = {t | ∃ g ∈ G, tr g = t ∨ tr g = −t}. l. 1405: "$\Gamma$, taken up to sign." and l. 2618: "the *realized trace set*, understood up to sign throughout (the trace of an element of". The paper's Θ, closed under t ↦ −t by construction.
- `transLength` — (5.1) l. 1399 exactly.
- `IsSystolicTrace G s` = IsLeast {t | 2 < t ∧ t ∈ Θ(G)} s. l. 1401: "which is strictly increasing in $|t|$ [12]. We accordingly call the least $|t| > 2$ realized by a" — t ∈ Θ with t > 2 is |tr g| > 2 for some g, i.e. a hyperbolic element; the page's object. `IsSystole` — l. 1402: "hyperbolic element of a Fuchsian group $\Gamma$ its *systolic trace*, and the corresponding length" — the length at the systolic trace; the page's object. Both are defined for every subgroup (the page says Fuchsian); used only at G(4), G(6) and in RA-043a's ∀ G, where the more general domain costs nothing.
- `frickeW p` — (3.1) l. 729 exactly, as a real matrix (det 1 for p ≥ 1).
- `typeI 2`, `typeII 2` — (8.7) l. 2686–2687 and (8.8) l. 2689–2690 exactly. `typeI 3`, `typeII 3` are not printed shapes; the page reaches G(6)'s cosets only through Thm 4.5's identification, which is "=" up to conjugacy (l. 1234: "one cusp is a triangle group, and its signature determines it up to conjugacy."). Conjugating `typeII 3` by diag(1, √3) gives (1/√3)[[3a, b], [3c, 3d]] with 3ad − bc = 1, which is (3.20) l. 872–873 at p = 3 term for term, and `typeI 3` goes to [[a, b], [3c, d]], ad − 3bc = 1, i.e. Γ0(3) — the same conjugation Prop 8.3 uses at p = 2 (l. 2740). So `typeII 3` is the page's "odd coset" of G(6) under the one conjugation the paper prints for the analogous case; it is used only in `ra_046_attained_R2S`. Not a neighbour that eases the theorem (membership of the explicit word R²S in either shape is a two-line product). Recorded as a reading, not a finding.
- `IsUnitPair`, `IsFundUnit` — ε_D at l. 286: "Fundamental units are indexed by field discriminant, $\varepsilon_D$ denoting the fundamental unit". At D = 8, x² − 8y² = ±4 forces x even, so (x + y√8)/2 ranges over exactly the units of ℤ[√2] = 𝒪_{ℚ(√2)}; `IsFundUnit 8 2 1` is "1 + √2 is ε_8". The paper's object.

### 1.3 The sign convention, clause by clause

Every clause that names a trace value reads it up to sign: through `realizedTraceSet` (RA-043b/c, RA-046 first theorem, RA-086a/b, RA-088 trace set, RA-089b–e, RA-N1, RA-N4), through |tr| (`ra_046_attained_R2S`, `ra_089c_parabolic`, `ra_089c_primitive`), through ± on the matrix (`ra_089c_primitive`: h² = ±g, hⁿ ≠ ±g — the PSL equalities), or through a set closed under negation (2ℤ, √2ℤ, ℚ, ℚ√2, ℤ in `ra_089b_grading_away_from_zero`, `ra_089a_coset_traces`, `ra_089e_parity_law`, `ra_089d_single_trace`). Three clauses state an exact signed trace and are thereby stronger than the page and true: `ra_089b_zero_in_both` (tr = 0, sign-free), `ra_089e_gamma0_three_odd` (traces exactly 1 and 5 in SL(2,ℤ)), `ra_089a_conj_*` (matrix identities, no trace). The PSL → SL translation of torsion in `ra_089c_torsion` (g ≠ ±1; PSL orders 2, 4 ↦ `orderOf` 4, 8) is exact: g² = 1 in SL(2,ℝ) forces g = ±1, and a PSL-finite-order element is SL-finite-order. Clean.

### 1.4 The theorems against the page

- `ra_043a_length_strictMono` — l. 1401 (strictly increasing in |t|) on the hyperbolic range 2 < |s|, per l. 1397 "For a hyperbolic element of trace $t$ the translation length of its axis is". Clean.
- `ra_043a_systole_determines` — l. 1403 "its *systole*; by (5.1) the two determine each other" as the iff at s > 2. Clean.
- `ra_043b_fricke_grading` — (5.3) l. 1421–1422 for squarefree p ≥ 1 (l. 726: "Let $p \ge 1$ be a squarefree integer, $\Gamma_0(p)$ the Hecke congruence subgroup of"; floor at l. 739). Both halves quantify over the whole group (Rem 5.1). The hypotheses are the floor's domain, not a hard step. Clean.
- `ra_043c_even_stage_traces` — (5.4) l. 1426–1427 exactly. Clean.
- `ra_046_systolic_traces` — Thm 5.3 l. 1480–1481, both systolic traces and both identities 2√q = 2λ_q. Clean.
- `ra_046_attained_R2S` — l. 1482: "the minimum is attained on the odd coset, at the class of $R^2S$, where $R = TS$. Equivalently" — read existentially: R²S ∈ G(q), R²S in the odd-coset shape, |tr R²S| = 2√q. (By hand: R²S = [[−λ, 1 − λ²], [−1, −λ]], trace −2λ_q; at λ = √2: a = b = c = d = −1, 2·1 − 1 = 1; at λ = √3: b = −2, 3·1 − 2 = 1.) Clean, with the `typeII 3` reading of §1.2.
- `ra_046_systole_G4` — (5.9) l. 1484. 2 arcosh(√2) = 2 ln(1 + √2); "= 2 Reg ℚ(√2)" carried as IsFundUnit 8 2 1 ∧ (2 + √8)/2 = 1 + √2, from which Reg = ln(1 + √2) is immediate (§1.5 l. 287: Reg is ε_D's regulator). The page's equation is delivered as a conjunction, not as a literal equality with a defined `Reg`; no weakening. Clean.
- `ra_046_rem54_margins` — (5.14) l. 1518 under the §1.4 convention (l. 255: "its correct rounding at the last printed digit, halves rounded up — and the ellipsis asserts only"), and the "smaller margin" of l. 1520 as 0 < 4 − 2√3 < 4 − 2√2. By hand 4 − 2√2 = 1.171572875…: the truncation disjunct is false, the rounding disjunct true — admitted by the convention. Clean.
- `ra_086a_ambient_ring` — (8.2) l. 2622 with "every trace is an algebraic integer" (l. 2620) at the stages of §1, l. 2619: "$\mathrm{PSL}(2,\mathbb R)$ is defined only up to sign). For the stages $G(q)$ of §1, with" — {3, 4, 5, 6} by Table 1.1 l. 65. Clean.
- `ra_086a_ring_values` — l. 2624–2625. Clean.
- `ra_086a_two_ambient_objects` — countable ring (l. 2626) and continuum (l. 2631), the interval taken as the literal union of the three pieces of (8.3) l. 2628–2629. Clean (the claim is weak on any reading; it is the printed one).
- `ra_086b_elliptic_set` — (8.4) l. 2638–2639 at q = 3, 4, 6 only. The page states it "at every stage", l. 2635: "realized set is determined at every stage by the signature alone: the cone orders of" — q = 5 is not carried (see UNCARRIED). For q = 3, 4, 6 the statement is the page's. Clean as far as it goes.
- `ra_086b_evaluations` — l. 2641–2642 at q = 3, 4, 6. Clean as far as it goes (q = 5 uncarried).
- `ra_088_exactly_one_type` — l. 2692: "Every element of $G(4)$ is of exactly one of the two Types, and the Types multiply by". Clean.
- `ra_088_type_products` — (8.9) l. 2694–2695, stated on the shapes (any real matrices of the two forms), plus II·I = II, which (8.9) does not print but "a $\mathbb Z/2$ grading" (l. 2697) entails. More general than printed; the printed three products are delivered by the same theorem. Clean.
- `ra_088_trace_set` — (8.10) l. 2700 with "every value of the right-hand side is realized" (l. 2701), both carried by the set equality. Clean.
- `ra_089a_conj_formula`, `ra_089a_conj_types` — (8.15), (8.16), (8.17) and the determinant of l. 2751, identically in the entries (by hand: correct). Clean.
- `ra_089a_lands_in` — l. 2748 "so Type I lands in $\Gamma_0(2)$" and l. 2752 "Type II lands in the Fricke coset" with w₂ (8.18). Clean. (By hand, Type II ↦ w₂·[[c, d], [−2a, −b]], det 2ad − bc = 1.)
- `ra_089a_coset_traces` — l. 2755–2756 "even-coset traces are rational and odd-coset traces are √2-proportional", on the shapes. Clean.
- `ra_089b_meet` — (8.19) l. 2768. Clean.
- `ra_089b_grading_away_from_zero` — l. 2770 "**away from $t = 0$**: every non-zero trace lies in exactly one progression" as: for g ∈ G(4) with tr g ≠ 0, Type I ↔ tr ∈ 2ℤ and Type II ↔ tr ∈ √2ℤ. The hypothesis tr ≠ 0 is the page's own. Clean.
- `ra_089b_zero_in_both` — l. 2771–2772, both witnesses named, both in G(4). Clean.
- `ra_089c_elliptic` — (8.20) l. 2777. Clean.
- `ra_089c_torsion` — l. 2778: "> *so the torsion has order $2$ or $4$ and nothing else;*" — the ∀ (every non-trivial torsion element has PSL order 2 or 4). The page does not assert in so many words that both orders occur; the Lean does not either. Clean.
- `ra_089c_parabolic` — l. 2780: "> *(ii) the parabolic value $|t| = 2$ occurs in the even coset only, since $\sqrt2\,m = 2$ has no" — the "only" (∀ |tr| = 2 → Type I ∧ ¬Type II) and the "since" (∀ m, √2m ≠ 2) carried exactly. The "occurs" conjunct is ∃ g ∈ G(4), |tr g| = 2, Type I — witnessed by the identity as well as by T. The page speaks of the *value* (the (8.3) label), so this is its reading; it does not, and need not, assert a non-identity parabolic element. Observation, not a finding.
- `ra_089c_margins` — (8.21) l. 2784 and the empty intervals l. 2785, decimals under the §1.4 convention (by hand both printed decimals are roundings: 2 − √2 = 0.5857864376…, 2√2 − 2 = 0.8284271247…). Clean.
- `ra_089c_primitive` — l. 2787: "> *(iv) the minimal hyperbolic element, of trace $2\sqrt 2$ and translation length $\ell$, is" with (8.22) l. 2789 and primitivity per l. 3338: "Call a group element *primitive* when it is not a proper power of another element." The square-root clause quantifies h over all of SL(2,ℝ) (more general than "a square root of it" in G(4); the printed case is the immediate instance h ∈ G(4)); the value is right by hand ((2cosh(ℓ/4))² = 2 + 2√2 when cosh(ℓ/2) = √2; √(2 + 2√2) = 2.19736822693…, a rounding). The primitivity conjunct is over every n ≥ 2 and every h ∈ G(4), i.e. the l. 3338 definition, not only square roots — the page's claim, wider than its printed argument (l. 2788 treats square roots only); the statement is the page's word *primitive*. "therefore is not a trace of G(4)" (l. 2790) is the immediate corollary of `ra_089c_margins` with the bound conjuncts here. Clean.
- `ra_089d_single_trace` — l. 2798–2800: λ₄² = 2 and "the integrality of $\operatorname{tr}\bigl((TST)^2\bigr)$" at q = 4 (by hand tr TST = 2λ, tr (TST)² = 4λ² − 2 = 6). The remark's "is not a consequence of" / "only known route" sentences have no formal object. Clean.
- `ra_089e_gaps` — (8.23) l. 2810–2812 exactly. Clean.
- `ra_089e_parity_law` — l. 2820 "the relation $ad - 2bc = 1$ of (8.7), which forces every even-coset trace to be", on the Type I shape. Clean.
- `ra_089e_gamma0_three_odd` — l. 2825 "$\Gamma_0(3)$ realizing odd traces such as $1$ and $5$" (signed, stronger than up to sign, true). Clean.
- `ra_n1_trace_set`, `ra_n1_gaps` — the unnumbered statement l. 2831–2835 exactly; "non-zero rational integers divisible by $3$" (l. 2835) as {n ≠ 0, 3 ∣ n}. Clean.
- `ra_n4_no_mixed_traces` — l. 102–103 "(The absence of mixed traces at the two even stages is not among them: it is" / "proved, at $G(4)$ by Theorem 8.2 and at $G(6)$ by the coset grading (5.4).)", *mixed* read as in (8.23) (ab ≠ 0). Clean.
- `ra_n4_g6_realized_set` — l. 220, the same set as RA-N1. Clean.

**The trap.** No theorem carries a hypothesis that is its own hard step: the hypotheses in the file are the floor domain (1 ≤ p, squarefree p), the stage lists, the hyperbolic range (2 < |s|, 2 < s), tr ≠ 0 (the page's "away from t = 0"), and IsOfFinOrder ∧ g ≠ ±1 (what "torsion" means). Clean.

**The sanctioned deviation** (Thm 8.10, m ≥ 1) does not touch this unit.

### 1.5 Findings

V3-CLEAN — every definition and every theorem of `Challenge.lean` (14 definitions, 36 theorems) says what the page prints, under the page's sign convention. Readings recorded above, none a finding: `typeI 3` / `typeII 3` as the conjugated cosets of Γ0(3)⁺ (§1.2); Reg ℚ(√2) delivered through `IsFundUnit 8 2 1`; the "occurs" conjunct of `ra_089c_parabolic` witnessed also by the identity (a value-label reading).

### 1.6 Uncarried (report only; scope is the wall's)

- V3-UNCARRIED §5.1 l. 1407–1409 — l. 1408: "infimum of closed-curve lengths over all of $\Gamma$ is $0$ and unattained whenever $\Gamma$ has" (with l. 1409, "a cusp"): a statement about curves on the quotient surface; the unit has no object for it.
- V3-UNCARRIED §5.1 l. 1418–1419 — l. 1419: "$\Gamma_0(p)^{+} = \Gamma_0(p) \sqcup w_p\,\Gamma_0(p)$ grades the trace set by the coset [7]," — the decomposition itself (that Γ0(p)⁺ is the union of the two cosets, disjointly) is not a theorem of the unit; only its consequence (5.3) is. Reading it at the page's own domain (l. 726, p ≥ 1): at p = 1, `frickeW 1` = S ∈ Γ0(1), the two cosets coincide, and the "⊔" is not disjoint (the page's own l. 1250 says "$w_1 = \mathrm{id}$", which is S only in PSL(2,ℤ)/Γ0(1), not as a matrix). (5.3) itself holds at p = 1 and does not use disjointness. A correction-track matter, not this unit's statement.
- V3-UNCARRIED §5.2 Lemma 5.2 (a), (b) — l. 1449–1453 with (5.5)–(5.8): no theorem of this unit carries it (Thm 5.3's proof leans on it; the unit's route does not). Rem 5.4's two restatements (l. 1516 "realizes no odd trace whatever", l. 1519 the exclusion of trace 3 by (5.11)) ride with it.
- V3-UNCARRIED §5.2 (5.12) — l. 1505: "$$2\sqrt2 \;=\; 2.828427125\ldots, \qquad 2\sqrt3 \;=\; 3.464101615\ldots \tag{5.12}$$" — two printed decimals inside the proof (by hand: a rounding and a truncation, both admitted by §1.4). Proof-internal; (5.10) and (5.13) likewise proof-internal and delivered by `ra_046_systolic_traces`.
- V3-UNCARRIED §8.1 (8.4) at q = 5, and its ground — l. 2635: "realized set is determined at every stage by the signature alone: the cone orders of" — and the q = 5 evaluation, l. 2642: "$\{0,\pm\varphi,\pm\varphi^{-1}\}$ at $q = 5$ and to $\{0,\pm 1,\pm\sqrt 3\}$ at $q = 6$. On the" — the unit carries q = 3, 4, 6 only.
- V3-UNCARRIED §8.3 Prop 8.3, *Consequently* — l. 2754: "> *[7]. Consequently the $\mathbb Z/2$ grading (8.9) is the coset grading of" — the unit carries the map into the cosets (`ra_089a_lands_in`) and the trace consequence (`ra_089a_coset_traces`); that the conjugated G(4) fills Γ0(2)⁺ (so the grading *is* the coset grading, both ways) is Thm 4.5's identification and is not carried.
- Observation outside the unit's sections (cited only for the stage list): Table 1.1 l. 74–75 prints the minimal hyperbolic traces 2√2, 2√3 (carried here) and the systoles 2 arccosh √2 = 1.76275…, 2 arccosh √3 = 2.29243… (not carried; by hand both are roundings).

### 1.7 Solution.lean

- Imports, pasted: `1:import Mathlib` — the only import line (`/usr/bin/grep -n -E '^\s*import '`).
- No `notation`, `instance`, `attribute`, `set_option`, `axiom`, `opaque`, `macro`, `syntax`, `elab`, `variable`, `abbrev` or `class` anywhere in the file (one `/usr/bin/grep -n -E` over the directive words: 0 lines); no `sorry`, `native_decide`, `admit`, `ofReduceBool` (0 lines).
- The fourteen restated definitions, extracted from both files by one script (`scratch/V3/extract_defs.py`) and compared: `diff ch_defs.txt sol_defs.txt` — empty output, exit 0; both extracts sha256 756b9d57e01c04662de5a25ffb52c2911486634e90468574b441fe52a1be00be. Byte-identical.
- The thirty-six theorem statements, extracted by name from both (`scratch/V3/extract_thms.py`, signature up to `:=`): `diff ch_thms.txt sol_thms.txt` — empty output, exit 0 (36 and 36).
- Three further definitions in `Solution.lean` are helpers with new names, not redefinitions of a paper object: `esTpow` (l. 299, T^m as [[1, mλ_q], [0, 1]]), `esFU` (l. 427, the value set of unit pairs), `esCheb` (l. 1560, the Chebyshev coefficients). None enters a theorem statement.
- V3-CLEAN for Solution.lean.

PART-1-CLOSED 2026-11-23T17:57:29Z

## Part 2 — the marks and the notes

PART-2-OPENED 2026-11-23T17:58:12Z

`V3-NOTES.md` sha256 603be795d9ac7fb35ecf2b858b11726d97f9f64aeb2e92f338f8e1b9428e343e — equal to the brief's. (Its first opening was before part 1; see the ORDER line at the head.) `formalization.yaml` sha256 6839c77dac048bb34e5ef999075db58c87a60052c346d01d52d971fcba212560 — equal to the notes'. The served source's digest is the brief's, so no record quote needs the moved-print check.

**Part-1 quote errata, caught by a quote check run after `PART-1-CLOSED`** (every `l. N: "…"` / `l. N "…"` in part 1 tested as a substring of line N; 30 quotes, 2 misses; part 1 left as written): in the `ra_089a_lands_in` line, "so Type I lands in $\Gamma_0(2)$" is split across lines — l. 2748 reads "> Type I lands in $\Gamma_0(2)$; and*" (the "so" ends l. 2747); and "Type II lands in the Fricke coset" is at l. 2751, not l. 2752. The reading is unchanged.

### 2.1 The marks (§(a) against the printed proofs and the shape of `Solution.lean`)

- V3-MARK RA-043a — route: printed · beyond: false — agrees with the manifest.
- V3-MARK RA-043b — route: printed · beyond: false — agrees with the manifest (the print cites [7]; the proof is the two-line trace computation tr(w_pγ) = √p(b − c), the same computation (3.20) carries).
- V3-MARK RA-043c — route: other · beyond: false — differs: the manifest's `route: "printed"` sits against its own `route_note` and the spec header (`specs/RA-043c.md` l. 12: route other). The print reaches (5.4) only through G(q) = Γ0(p)⁺ (l. 1417–1418, Thm 4.5); `Solution.lean` proves `ra_043c_even_stage_traces` by rewriting with `es_G4_set` / `es_G6_set` — the closed-form realized sets, themselves proved by Type containment and explicit words. I agree with the spec header (and V₁'s ACCURATE), not with the manifest's mark nor the design block's P.
- V3-MARK RA-046 — route: other · beyond: false — agrees with the manifest (Type containment plus the words T^mS, T^aST^bS, never Lemma 5.2 nor the identification).
- V3-MARK RA-086a — route: printed · beyond: false — agrees (entries of every element lie in ℤ[λ_q] by closure, `es_entries`; integrality from λ_q's monic quadratic — the page's own grounds, l. 2619–2622).
- V3-MARK RA-086b — route: other · beyond: false — differs: as at RA-043c, the manifest marks printed against its own `route_note` and the spec header (`specs/RA-086b.md` l. 12: route other). The print's only argument is the signature (l. 2635–2636); `Solution.lean` goes by `es_ell3` / `es_ell4` / `es_ell6` (the closed forms) and the powers of R. I agree with the spec header; the design block's P is the table's.
- V3-MARK RA-088 — route: other · beyond: false — agrees.
- V3-MARK RA-089a — route: printed · beyond: false — agrees (the single computation (8.15) on the two shapes).
- V3-MARK RA-089b — route: other · beyond: false — differs (bookkeeping): the manifest keeps printed with a note; the Type I zero-witness's membership in G(4) is proved by the word (T⁻¹S)² (`esTpow 4 (−1) * heckeS` squared, `Solution.lean` l. 1393–1410), where the print's only ground is Thm 8.2's Step 3 (the converse of the matrix model). That is the same departure that makes RA-088 *other*; I agree with V₁'s remark that *other* is the consistent label. The statements are unaffected.
- V3-MARK RA-089c — route: printed · beyond: false — agrees with the manifest and its `route_note`: (i)–(iii) are read off (8.10) as the print does; the torsion orders and the primitivity for every n ≥ 2 extend the print's own mechanism (a root's trace would fall in the empty interval (2, 2√2)) beyond its square-root case. Not beyond: the claim *primitive* is the page's (l. 3338).
- V3-MARK RA-089d — route: printed · beyond: false — agrees.
- V3-MARK RA-089e — route: printed · beyond: false — agrees ((8.23) from (8.10), the parity from (8.7), the two Γ0(3) witnesses).
- V3-MARK RA-N1 — route: other · beyond: false — agrees.
- V3-MARK RA-N4 — route: printed · beyond: false — agrees, with one note: at G(4) the proof cites Thm 8.2 (`es_G4_set`) as the page does; at G(6) it cites the §8.4 closed form (`es_G6_set`) rather than the page's (5.4) — both are the paper's own statements, so it stays printed in the citation sense.
- No leg in §(a) is HELD.

### 2.2 The notes, §(b)

- `_UNIT` l. 75 (the route summary) — settled, with the three label differences of 2.1 (RA-043c, RA-086b: the spec headers' *other* against the manifest's *printed*; RA-089b: *other* proposed). Whose call: the level above (manifest bookkeeping).
- `_UNIT` l. 87 (RA-043a: literal *systole*; the iff; l. 1407–1409 not claimed) — settled; part 1 reads the same (1.2, 1.4, and the l. 1407–1409 UNCARRIED line).
- `_UNIT` l. 88 (RA-043b: p ≥ 1; the ⊔ not disjoint at p = 1) — the domain settled; the ⊔ still open, for the correction track (RC-21). On the page's own definition (l. 726, l. 739) p = 1 is a floor, so I read RC-21 as CONFIRMED rather than PLAUSIBLE; the call is the wall's.
- `_UNIT` l. 90 (RA-046: existential reading; `IsFundUnit 8 2 1`; Rem 5.4 as a disjunction; RC-08) — settled; RC-08 itself open for the correction track.
- `_UNIT` l. 96 (RA-089c: *primitive* per l. 3338; SL(2,ℝ) square roots; the torsion translation) — settled; part 1 agrees on all three. The printed argument gap (l. 2788) open for the correction track (LP-02).
- `_UNIT` l. 99 (RA-N1: the gap clause; RC-01) — settled; RC-01 open for the correction track.
- `_V1` l. 58–60 (the ⊔ at p = 1; Cor 8.5 (iv)'s argument) — both open, correction track (RC-21; LP-02). Neither touches a statement of the unit.
- `_V1` l. 63 (RA-043 split a · b · c) — settled.
- `_V1` l. 103 (the "§1.5 l. 253–256" locus label → §1.4) — settled in `Challenge.lean` (the three docstrings read "§1.4 (l. 253–256)"; the remaining "§1.5" mentions there cite l. 280 and l. 286–287, which are in §1.5). Still open in the records: `specs/RA-046.md` l. 41, 95 and `specs/RA-089c.md` l. 40, 90 still read "§1.5 l. 253–256" (`/usr/bin/grep -n "§1\.5"`). For the unit's spec author / the level above; non-blocking, no statement affected.
- `_V1` l. 107 (Rem 5.1's prose unclaimed; RC-13) — settled; RC-13 is a revision matter.
- `_V1` l. 108 (Rem 5.4 margins only; its restated facts are RA-045's) — settled; this resolves part 1's Lemma 5.2 UNCARRIED line: Lemma 5.2 is another unit's (`ra_045_level_two`, `ra_045_odd_prime`), nothing dropped.
- `_V1` l. 111 (RC-01 / RC-08 / RC-13 confirmations; no `count_held`) — settled.
- `_V1` l. 117–122 (the route table) — agreed row by row; my RA-089b mark takes the *other* option the row offers.
- `_V1` l. 124 (no statement leans on Thm 4.5) — agreed; part 1's `typeII 3` reading is the same point (a shape, not an identification).
- `_V2` l. 64 (RA-089d) — settled.
- `_V2` l. 73 (domains and populations; the decimals as rounding) — settled; part 1's hand checks agree for (5.14), (8.21), (8.22).
- `BUILD-LOG.md` l. 14 (the STATED-phase marks) — agrees with §(a).
- `BUILD-LOG.md` l. 86 (the route lines) — agrees; one addition: `ra_043c_even_stage_traces` is proved from the closed forms `es_G4_set` / `es_G6_set`, which is why its *other* is the true label.
- `BUILD-LOG.md` l. 89 (PROVED; RA-089c's route_note) — agrees.

### 2.3 The errata and candidates lines, §(c)

- RC-01 (§1.5's "no unnumbered displays" against §8.4) — open; correction track / the wall. The unit cites by line, as it must.
- RC-08 (Rem 5.4's "neither of them an absence of obstruction" at p = 2) — open; correction track. The unit claims the margins only.
- RC-13 (the identification avoidable) — a note; a revision's business (addendum-3 l. 21). The unit's route is its in-Lean instance.
- ERRATA l. 12 (RA-086a "every q" in the design row) — settled: the unit carries q ∈ {3, 4, 5, 6}, per l. 2619 "For the stages $G(q)$ of §1".
- ERRATA l. 14 (the splits; RA-043 into three, RA-089 into five, all built) — settled for this unit; the ledger row-flip is the level above's.
- RC-21 (§5.1 l. 1418–1419, *For a floor* at p = 1) — open, correction track; see 2.2 (I read it CONFIRMED on l. 739's definition).
- RC-23 ("non-identity" in the classification sentences) — open, correction track; this unit has no classification definition, and `ra_089c_parabolic` reads |t| = 2 as a value label, which is addendum-3 l. 23's own disposition.
- addendum-2 l. 29 and LP-02 (Cor 8.5 (iv)'s argument; *primitive* used before l. 3338) — open, correction track; the Lean statement is the page's claim and is proved for every n.
- addendum-2 l. 36 (no unit repairs a statement) — agreed for this unit.
- addendum-3 l. 21, l. 23 — as above.

### 2.4 What part 2 changes in part 1's reading

Nothing in part 1's V3-CLEAN changes. One UNCARRIED line is resolved (Lemma 5.2 belongs to RA-045). Three route labels differ from the manifest (RA-043c, RA-086b, RA-089b — all toward *other*); no `beyond` differs.

## Scan

- Unit scan over `lean-papers/RootAtlas/EvenStages/` (recursive, the lane's pattern): no output; exit 1.
- Self-scan of this file (count form): `0`; exit 1.
- The same count over the six scratch files this seat wrote (`extract_defs.py`, `extract_thms.py`, `ch_defs.txt`, `sol_defs.txt`, `ch_thms.txt`, `sol_thms.txt`): `0` each; exit 1.

*Shared scope is a shared blind spot; we read the section, not the list.*
