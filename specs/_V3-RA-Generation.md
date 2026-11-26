edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T17:46:27Z

challenge_digest: shasum -a 256 lean-papers/RootAtlas/Generation/Challenge.lean → c3413c2e34c05d9685b48c9da2534d106c1e4bc2739cab6295ddc088c829b96c — equal to the brief's frozen V2 signature.
solution_digest (as read): 412bbd584bba0700b45bf3c28301460189b2525096daed713e6845b20b21be3d

# V3 — row-independent pass, unit RA-Generation (RootAtlas/Generation)

## Part 1 — own reading

### 1.1 Sections read (served source `B1-PUB.md`, by line range)

The docstrings of `Challenge.lean` place the unit at §2.4 (Proposition 2.8), §4.2 (Theorem 4.5, (4.8)) and §4.4 (Corollary 4.10, (4.14)), with its objects defined at (1.1)/(1.2), (3.1)/(3.2)/(3.5), (5.2) and (5.16). Read whole:
- §2.4 Edges and rhymes — l. 555–635 (Tables 2.6, 2.7; Proposition 2.8 with (2.16), (2.17); R-3 reclassified; Proposition 2.9).
- §4 whole — l. 1135–1376: §4 opening l. 1135–1145; §4.1 l. 1147–1188 (Proposition 4.1, Remark 4.2); §4.2 l. 1190–1269 (Proposition 4.3, (4.6), Theorem 4.4, (4.7), Theorem 4.5 with (4.8) and its proof, Remarks 4.6, 4.7); §4.3 l. 1271–1310 (the eight jobs, Remark 4.8); §4.4 l. 1312–1363 (Niven, Proposition 4.9, Corollary 4.10, Remark 4.11); §4.5 l. 1365–1375 (Remark 4.12).
- Conventions and objects: §1.1 l. 11–76 ((1.1), (1.2), (1.3), Table 1.1); §1.5 l. 278–316 (traces up to sign, PSL(2,ℝ), the paper's own terms *floor* and *rung*); §3.1 l. 724–778 ((3.1), (3.2), the rung at l. 735–737, Proposition 3.1 with (3.5), (3.6), Remark 3.2 with (3.7)); §5.1 l. 1395–1440 ((5.2), (5.3), (5.4)); §5.3 l. 1529–1550 ((5.15), (5.16), (5.17), and l. 1535–1537); l. 1925–1942 (the line l. 1935 the docstrings cite).

### 1.2 Definitions against the page

- `gamma0R` — the image of Mathlib's `CongruenceSubgroup.Gamma0 p` (lower-left ≡ 0 mod p) in SL(2,ℝ): the paper's Γ0(p) (l. 726), as a full preimage (contains −1). The paper's object.
- `wMat` — (√p)⁻¹ • [[0,−1],[p,0]] is (3.1) l. 729 / (1.2) l. 40 letter for letter. The paper's object.
- `gamma0Plus` — closure of Γ0(p) ∪ {w_p}: (3.2) l. 733. Contains −1, so it is the full preimage of the paper's PSL group. The paper's object.
- `floorN` — (√p)⁻¹ • [[np, −1],[p, 0]] is the displayed matrix of (3.5) l. 755. The paper's object.
- `heckeLambda`, `heckeS`, `heckeT`, `heckeGroup` — (1.1) l. 32 and (5.2) l. 1413–1415; `heckeGroup` contains S² = −1, a full preimage. The paper's objects.
- `heckeR` — T_λ·S: (5.16) l. 1541 "R = TS". The paper's object.
- `IsHeckeParam` — λ_q with q ≥ 3, or λ = 2: (1.1) l. 32 together with the q = ∞ entry of Takeuchi's list carried in Theorem 4.5 (l. 1242–1243). The paper's family of "Hecke groups" as Theorem 4.5 uses the word; not a neighbour.
- `diagSL` — diag(x, x⁻¹), the conjugator; not a paper object, a witness for the page's "up to conjugacy" (l. 1234). Checked by hand: D = diag(a, a⁻¹), a² = √p, sends w_p to S and T to T_{√p}, and T·w_p to [[√p, −1],[1, 0]] = R at λ = √p — so the explicit witness is a correct one, not a convenience.

**Page-side observation (not a finding about the Lean).** The page says w₁ is the identity three times — l. 773: "$$\Gamma_0(1)^{+} \;=\; \mathrm{PSL}(2,\mathbb Z), \qquad w_1 \;=\; \mathrm{id}, \tag{3.7}$$"; l. 1169 and l. 1250 repeat "w_1 = \mathrm{id}" — while its own formula (3.1) l. 729 at p = 1 gives [[0,−1],[1,0]] = S, and (3.5) l. 755 at p = n = 1 gives [[1,−1],[1,0]] = TS, which agrees with w₁ = S and not with w₁ = id (T·id = T, trace 2). `Challenge.lean` follows the formula (`wMat 1` = S; its docstring says "w₁ = S by (1.2)/(3.1)"). No theorem's meaning turns on the choice: Γ0(1)⁺ is all of SL(2,ℤ) either way (S ∈ SL(2,ℤ)), and the first rung at p = 1 is an element of trace 1 (rung = "the coset element of trace $k\sqrt Q$", l. 737), which TS is and T is not. The page's internal tension at (3.7) is reported for the wall as an erratum candidate on the paper side; it is not a `V3-FINDING`.

**Docstring citation (minor, not a statement finding).** The docstrings of `ra_039b_level_two` / `_level_three` / `diagSL` cite l. 1935 for "the identification up to conjugacy"; l. 1935 reads "do not assume the isomorphism $\Gamma_0(2)^{+} \cong G(4)$ of §5 — the necklace on the Hecke side" — it says *isomorphism*, not conjugacy. The conjugacy reading is the page's at l. 1234: "one cusp is a triangle group, and its signature determines it up to conjugacy." Conjugacy implies the isomorphism, so the citation is loose, not wrong in effect.

### 1.3 Theorems against the page

- `ra_039b_level_one` — (4.8) l. 1238 "Γ0(1)⁺ = G(3) = X(1)", literal equality of subgroups (both are SL(2,ℤ) in SL(2,ℝ); G(3) = PSL(2,ℤ) at l. 34). Matches; the "= X(1)" is the l. 34 identity, not an extra claim. Clean.
- `ra_039b_level_two`, `ra_039b_level_three` — (4.8) l. 1238 "Γ0(2)⁺ = G(4)", "Γ0(3)⁺ = G(6)". Literal equality in PSL(2,ℝ) is false (T ∈ Γ0(2)⁺ translates by 1; G(4)'s translations at ∞ are multiples of √2), so the only true reading is the page's own "up to conjugacy" (l. 1234). The Lean states equality of the D_p-conjugate with G(λ_q): stronger than "conjugate" by exhibiting the conjugator, and the printed statement (∃ conjugator) is its immediate corollary. Allowed, and said so in the docstrings. Clean.
- `ra_015b_g4_eq` — Proposition 2.8 l. 594 "$G(4) = \Gamma_0(2)^{+}$", read with the same convention; the statement is `ra_039b_level_two` with sides swapped. Clean.
- `ra_039a_not_hecke` — Theorem 4.5 l. 1239 "The first floor with $\sqrt p > 2$ is not", l. 1244 "is a Hecke group precisely when $p < 4$" (the "only if"; squarefree p ≥ 4 is p ≥ 5), l. 1245–1246 "Γ0(6)⁺ … is not a Hecke group" (p = 6 is squarefree, ≥ 5). The hypotheses `5 ≤ p`, `Squarefree p` are the page's ("Let $p \ge 1$ be squarefree", l. 1236). "Is a Hecke group" is read as "some SL(2,ℝ)-conjugate equals G(λ)", the negation of (4.8)'s conjugacy reading; PSL(2,ℝ)-conjugacy is SL(2,ℝ)-conjugacy, and conjugation by an orientation-reversing element (diag(1,−1)) fixes every G(λ) (S ↦ S⁻¹, T_λ ↦ T_λ⁻¹), so no conjugacy class is missed. The λ range includes λ = 2 (q = ∞), the degenerate Takeuchi entry the page counts among Hecke groups (l. 1242–1243) — at worst a strengthening, never a weakening. No hard step assumed as a hypothesis. Clean.
- `ra_039e1_order_five` — Theorem 4.5 l. 1240 "in torsion ($\{2,2,2\}$ against $\{2,5\}$)". The Lean states only the element-order part (an order-5 element in G(5), none in Γ0(5)⁺), PSL orders as the convention requires (R has order 10 in SL, 5 in PSL). Weaker than the printed multiset clause, and the docstring says so ("the element-order part"); the multiplicity part is named NOT COVERED. The order part alone already shows the torsion differs. Clean as a covered fragment; the rest is listed under `V3-UNCARRIED`.
- `ra_042b_first_rung` — Corollary 4.10 l. 1349 "the first rung of the floor being the elliptic generator of the Hecke group". The Lean: T·w_p (n = 1 of (3.5)) lies in Γ0(p)⁺ and is sent to R = T_{λ_q}S — literally at p = 1, by D_p at p = 2, 3. Exact matrix equalities, no sign slack needed; "the elliptic generator" is R of (5.16), the order-q generator, which is the one the first rung (order q by Proposition 4.1) must be. "The first rung" is not unique (any coset element of trace √p, l. 737); the Lean takes the page's floor element of (3.5), which is the page's representative. Clean.

**Sign convention, clause by clause.** Every group in the statements contains −1 (Γ0(p) ∋ −1; S² = −1; conjugation fixes −1), so each subgroup equality or inequality in SL(2,ℝ) is exactly the PSL(2,ℝ) statement. Element orders are PSL orders (`orderOf (QuotientGroup.mk g : PSL(2, ℝ))`). No statement uses a trace, so "trace up to sign" never enters a statement; `ra_042b_first_rung` states exact matrices, which is stronger than up to sign and true. The convention is the page's.

**The trap.** No theorem carries a hypothesis the page does not state; none assumes its own hard step.

### 1.4 Solution.lean

Import lines (pasted): `import Mathlib` (l. 1) — the only import. Other top-level directives: `open scoped MatrixGroups` (l. 24), `namespace RootAtlas.Generation` (l. 26), `end RootAtlas.Generation` (l. 920) — the same as the Challenge's (l. 1, 36, 38, 165). No `notation`, `local`, `instance`, `attribute`, `set_option`, `variable`, `axiom` in the file (/usr/bin/grep over those heads: no hits beyond the four lines named); count of `sorry|admit|axiom|native_decide|implemented_by|extern`: 0.

Restated declarations: the eleven definitions extracted from both files (from `/-! ## Definitions` to the next section head) — `diff scratch/V3/defs-challenge.txt scratch/V3/defs-solution.txt` → no output, exit 0 (44 lines each). The seven theorem statements extracted (`theorem ra_…` to `:=`) — `diff scratch/V3/thms-challenge.txt scratch/V3/thms-solution.txt` → no output, exit 0 (28 lines each). Byte-identical.

Helper definitions in Solution (`gnW`, `gnL`, `gnF`) are new names, never redefinitions of a paper object: `gnW` is wMat packaged in SL (`gn_W_coe` : coe = `wMat p`, by `rfl`), `gnF` is the cast of `ModularGroup.T` times `gnW` (`gn_F_coe` : coe = `floorN p 1`), `gnL` the lower translation as a word S·T(−x)·S³. Helpers copied from `RootAtlas/Floors/Solution.lean` and `RootAtlas/EvenStages/Solution.lean` carry source-line comments, as the build's rules allow; `gn_two_cosets` replaces the source's `Squarefree p` by `0 < p`, a weakening of a helper's hypothesis, which proves more and changes no Challenge statement. Read as the rest: nothing proves a theorem by changing what it means.

### 1.5 Lines

V3-CLEAN — `gamma0R`, `wMat`, `gamma0Plus`, `floorN`, `heckeLambda`, `heckeS`, `heckeT`, `heckeGroup`, `heckeR`, `IsHeckeParam`, `diagSL`; `ra_039b_level_one`, `ra_039b_level_two`, `ra_039b_level_three`, `ra_015b_g4_eq`, `ra_039a_not_hecke`, `ra_039e1_order_five`, `ra_042b_first_rung`; `Solution.lean` (imports, restatements, no meaning-changing device). No `V3-FINDING`.

V3-UNCARRIED §4.2 Theorem 4.5, l. 1239–1240 — the area clause: "$\Gamma_0(5)^{+}$ and $G(5)$ differ in area" ($\pi$ against $3\pi/5$). (Named NOT COVERED by the module docstring.)
V3-UNCARRIED §4.2 Theorem 4.5, l. 1240 — the multiplicity half of the torsion clause, "in torsion ($\{2,2,2\}$ against $\{2,5\}$)": the multisets themselves (three order-2 points against one order-2 and one order-5). (Named NOT COVERED.)
V3-UNCARRIED §4.2 Theorem 4.5, l. 1240–1241 — the abstract group type, ℤ/2 ∗ ℤ/2 ∗ ℤ/2 against ℤ/2 ∗ ℤ/5. (Named NOT COVERED.)
V3-UNCARRIED §4.2 Theorem 4.5, l. 1241–1243 — "The three groups in (4.8) are exactly the three finite entries of Takeuchi's list $q \in \{3,4,6,\infty\}$ of arithmetic Hecke groups [1]". (Named NOT COVERED.)
V3-UNCARRIED §4.2 Theorem 4.5, l. 1245 — "$\Gamma_0(6)^{+}$ has signature $(0;\,2,2;\,2)$". (Named NOT COVERED; its "is not a Hecke group" half is carried by `ra_039a_not_hecke` at p = 6.)
V3-UNCARRIED §4.2 Theorem 4.5, l. 1236–1237 — the hypothesis form "If $\sqrt p < 2$, that is if $p \in \{1,2,3\}$": carried per level by the three `ra_039b_level_*` theorems; the reduction "squarefree p with √p < 2 ⟺ p ∈ {1,2,3}" is not a theorem of the unit (it is Proposition 4.1's first clause, a one-line fact). Report only.
V3-UNCARRIED §2.4 Proposition 2.8, l. 594–607 — the clauses after the first: the Fricke coset of Γ0(2)⁺ has trace set √2·ℤ; its first rung has trace √2 and is elliptic of order 4; its second rung N has trace 2√2, is hyperbolic, with (2.16) tr(N²) = 6, N² ∈ Γ0(2), and (2.17) ℓ(N), ℓ(N²). (Outside this unit's leg RA-015b by its own scope line; whether another unit carries them is a part-2 question.)
V3-UNCARRIED §2.4 Proposition 2.9, l. 619–630 — the trichotomy table: "Γ0(3)⁺ = G(6)" (carried here by `ra_039b_level_three`), "Γ0(5)⁺ is not a Hecke group at all, since √5 > 2" (carried here by `ra_039a_not_hecke` at p = 5), and "G(5) carries no Fricke-coset progression" (not carried). Report only.
V3-UNCARRIED §4.2 Proposition 4.3, l. 1195–1204 — the elliptic orders of Γ0(p)⁺ at p = 2, 3, 5. Report only (not one of this unit's legs).
V3-UNCARRIED §4.2 Theorem 4.4, l. 1214–1221 — the three signatures (0;2,4;1), (0;2,6;1), (0;2,2,2;1). Report only.
V3-UNCARRIED §4.2 Remark 4.6, l. 1255–1262 — (4.9), the even-coset-only signature (0;3,3;1). Report only.
V3-UNCARRIED §4.1 Proposition 4.1, l. 1163–1171, and Remark 4.2, l. 1181–1188 — the threshold and (4.5). Report only (§4.1 is read whole as part of §4; not this unit's locus).
V3-UNCARRIED §4.4 Proposition 4.9, l. 1328–1330 — (4.13), λ_q² ∈ ℚ ⟺ q ∈ {3,4,6} with the three values. Report only.
V3-UNCARRIED §4.4 Corollary 4.10, l. 1346–1352 — (4.14) "p = λ_q²" and the term-by-term correspondence q ∈ {3,4,6} ↔ p ∈ {1,2,3}; only the first-rung clause (l. 1349) is this unit's leg RA-042b. Report only.

V3-Q-COVERED — The Lean states of Theorem 4.5 exactly: (4.8) at p = 1 (`ra_039b_level_one`, literal), p = 2 (`ra_039b_level_two`, by D₂) and p = 3 (`ra_039b_level_three`, by D₃); the non-Hecke clauses — "the first floor with √p > 2 is not", the "only if" of "precisely when p < 4", and "Γ0(6)⁺ … is not a Hecke group" — for every squarefree p ≥ 5 (`ra_039a_not_hecke`); and the element-order half of the torsion clause (`ra_039e1_order_five`). Stated beyond those words only (i) the explicit conjugator D_p in place of "up to conjugacy" (it delivers the printed conjugacy at once) and (ii) λ = 2 (q = ∞) among the excluded Hecke parameters, which the page's own Takeuchi sentence counts as a Hecke group — neither states a clause the docstring lists as NOT COVERED. Nothing of the area, group-type or torsion-multiplicity clause, the Takeuchi sentence, or Γ0(6)⁺'s signature is stated. The docstring's sentence matches the Lean: no more of Theorem 4.5 is stated than the unit says it covers.

PART-1-CLOSED 2026-11-23T17:49:57Z
PART-2-OPENED 2026-11-23T17:50:01Z

## Part 2 — the marks and the notes

V3-NOTES.md checked: `shasum -a 256` → 96216891a18c5165c9c56afc5f2e3ed33825598fad57e3522da5571022b935fa, equal to the brief's. The source digest has not moved (4467dd95… at the edition line), so no quote needs a "print moved" line. `formalization.yaml` carries no `count_held` (/usr/bin/grep exit 1).

### (a) The legs

V3-MARK RA-015b — route: other · beyond: false — differs: the manifest (`formalization.yaml` l. 65 `route: "printed"`) and the design block (UNITS-heavy-four.md l. 17, P) both mark printed; I read other. Proposition 2.8 carries no proof of its own (only the paragraph at l. 609), and every printed argument for the identification — Theorem 4.5's proof l. 1248–1250 and §5's l. 1694–1696, "(5.29) therefore *derives* the identification" — goes through signatures and the classification of genus-0 two-cone-one-cusp groups; `Solution.lean` proves `ra_015b_g4_eq` as `ra_039b_level_two.symm`, i.e. by the Euclid generation `gn_euclid` and the exhibited conjugation, which is the route the same record marks `other` on RA-039b. The same Lean proof cannot follow the print on one leg and not on the other; the record's own route_note (l. 66) says the lane "proves it by generation". beyond false: agrees (the statement is the page's clause under the page's conjugacy reading). Whose call: the wall's (the mark is the record's).
V3-MARK RA-039a — route: other · beyond: false — agrees with the manifest and the design block (print: signature at p = 5 and Takeuchi, l. 1251–1252; Lean: traces in ℤ ∪ √p·ℤ via `gn_trace_mem`, R's trace λ ∈ [1,2] via `gn_lam_range`, and integrality of G(1), G(2) via `gn_int_mem`). Including λ = 2 is the page's q = ∞ entry (l. 1242–1243), not beyond.
V3-MARK RA-039b — route: other · beyond: false — agrees (print: signatures + classification, and "w₁ = id" at p = 1; Lean: `gn_euclid`/`gn_level` at p = 2, 3, `SpecialLinearGroup.SL2Z_generators` at p = 1). The exhibited D_p is the page's conjugacy made explicit, delivering the printed ∃-form; not beyond.
V3-MARK RA-039e1 — route: printed · beyond: false — agrees. The Lean (`ra_039e1_order_five`) reads the order of an element from its trace (Cayley–Hamilton, `gn_pow5`: order 5 forces t⁴ − 3t² + 1 = 0) and rules the trace out of the coset grading ℤ ∪ √5·ℤ (`gn_trace_mem`) — the mechanism of the print's Proposition 4.3 at p = 5 (l. 1201–1204: the Fricke coset's only elliptic trace is 0, Γ0(5)'s elliptic traces give orders 2 or 3) with the order-5 polynomial in place of the residue test; the G(5) half is R of (5.16). Close enough to the printed argument to keep "printed"; weaker than the printed clause, as the docstring declares, so beyond false.
V3-MARK RA-042b — route: printed · beyond: false — agrees (proof l. 1354–1355 reads the clause through the identification with √p = λ_q; `gn_conj_F` is that identification applied to T·w_p, a matrix computation). Exact SL equality, no ±; not beyond in any way that matters — it holds on the nose for the (3.5) representative.

No leg carries `count_held`, so no hold clause applies.

### (b) The notes

- `_UNIT` l. 15 (RA-015b "printed (provable only by another route)") — differs from my mark as above; still open, for the wall (the record's route mark).
- `_UNIT` l. 23–26 (no CC; "=" read as conjugacy; RC-02 proof-only, route other on RA-039b, no hold; no "disjoint cosets") — settled: matches my part-1 reading; `Challenge.lean` has 0 occurrences of "disjoint". My part-1 page-side observation on (3.7) is RC-02 itself, already staged (below, §(c)).
- `_UNIT` l. 27 (beyond false on every leg; count_held none) — settled: agrees, but for the RA-015b route mark.
- `_UNIT` l. 28–33 (the reading written into the specs; −1 in every group; PSL orders) — settled: the Challenge carries it (conventions block l. 27–33) and part 1 checked it clause by clause.
- `_UNIT` l. 53–55 (Type models not introduced; Mathlib only) — settled: no Type model in either file; both import Mathlib only.
- `_UNIT` l. 95 (the NOT COVERED sentence) — settled: identical in `Challenge.lean` l. 24–25 and `formalization.yaml` l. 112.
- `_UNIT` l. 97–101 (beside it: the uncovered pieces and where they live) — settled for the pieces carried elsewhere: Prop 2.8's other clauses are `ra_015a_trace_set`, `ra_015a_first_rung`, `ra_015a_second_rung` (`RootAtlas/Floors/Challenge.lean` l. 166, 173, 186); Cor 4.10's (4.14) and term-by-term are `ra_042a_term_by_term`, `ra_042a_one_enumeration` (`RootAtlas/Surds/Challenge.lean` l. 274, 282). Still open, for the wall: the pieces no unit carries — RA-039c (Takeuchi, CITED), RA-039d (Γ0(6)⁺'s signature, FAR), RA-039e2 (area and group type, FAR) and the torsion multisets — which is what my `V3-UNCARRIED` lines name.
- `_UNIT` l. 113–116 (RA-039b: direction of `MulAut.conj`, D_p T D_p⁻¹ = T_{√p}, D_p w_p D_p⁻¹ = S; `heckeLambda 3` = 1 only through cos(π/3)) — settled: part 1 computed the conjugation by hand; `gn_conj_W`, `gn_conj_T`, `gn_lam3` carry it.
- `_UNIT` l. 117–118 (RA-015b first clause only; the quote at l. 609) — settled: the statement is the first clause; l. 609 is a paragraph heading, not a statement.
- `_UNIT` l. 119–122 (RA-039a: `IsHeckeParam` exactly the page's family; PSL conjugacy, not GL; hypotheses from print) — settled; part 1 adds that conjugation by an orientation-reversing element fixes every G(λ), so GL conjugacy would add no case.
- `_UNIT` l. 123–124 (RA-039e1: PSL order; existence in G(5)) — settled.
- `_UNIT` l. 125–127 (RA-042b: `floorN p 1` as "the first rung"; no ±) — settled: (3.5)'s representative; exact.
- `_V1` l. 31–34 (RC-02 touches proofs only; statements use w₁ = S; no "disjoint") — settled.
- `_V1` l. 43–44 (a third witness, l. 1694–1696) — settled: present at l. 1694–1695 ("its signature" / "determines it up to conjugacy" across the break), consistent with the reading; it is the passage I cite for the RA-015b route.
- `_V1` l. 55–59 (the exhibited form; Type models lose nothing) — settled: agrees with part 1.
- `_V1` l. 86 ("X(1)" read as the group) — settled.
- `_V1` l. 95–96 (non-arithmetic q and q = ∞ included; GL, signatures, areas, Takeuchi not claimed) — settled.
- `_V1` l. 104–107 (the order-2 halves of the torsion sets are element-order content not carried; covered by NOT COVERED's "torsion-multiplicity") — settled as declared: "the … torsion-multiplicity clause" reads as the multiset clause whole; if the wall wants the order-2 content named separately, that is a wording point for the wall, not a statement issue.
- `_V2` l. 68–75 (does exhibiting D state more) — settled: agrees (witness in the conclusion, never a hypothesis).
- `_V2` l. 76–80 (w₁: RC-02's reach is (3.7) and Prop 4.1's parenthesis too) — settled: the RC-02 row in the candidates file already lists l. 773, l. 1169 and l. 1250.
- `_V2` l. 92–97 (nothing uncovered is claimed or assumed) — settled: agrees with part 1's trap check.
- Route lines `_UNIT` l. 86–91 — agree on RA-039a, RA-039b, RA-039e1, RA-042b; differ on RA-015b (other, not printed); open for the wall.
- Route lines `_V1` l. 119–129, 134–137 — agree on RA-039a, RA-039b, RA-039e1, RA-042b; on RA-015b, V₁ judged "printed … accurate in its conclusion"; I differ (other), for the reason above. Its locus note (add l. 1662–1664, l. 1690–1696) — settled: `formalization.yaml` l. 66's route_note now names them.
- `BUILD-LOG.md` l. 50–51 (routes as proved; STATEMENT-CHANGE-NEEDED none; OPEN none) — settled: agrees with my reading of `Solution.lean`; the same note says RA-015b was proved "by generation", which supports `other`.

The notice:
- Item 1 (what the unit is; `scope: beyond-agreed`; the label) — settled: `formalization.yaml` l. 6 and the module docstring l. 17–18.
- Item 2 (templates with addenda) — settled for this unit: process item; its briefs carry their template digests.
- Item 3 (neighbours restated, never imported; copied lemmas named) — settled: Mathlib-only import; helpers from Floors and EvenStages carry source-line comments; the definitions were read against the page in part 1, not against a neighbour.
- Item 4 (sequential proof parts, PLAN.md, at most six) — settled: one part, closing (`formalization.yaml` l. 121–125).
- Item 5 (a build past twenty minutes stops) — settled: not triggered (final build recorded, exit 0).
- Item 6 (proof-only correction → route other, no hold) — settled: RC-02 → RA-039b `route: other`, no `count_held`.
- Item 7 (unchanged rules) — settled for this unit; nothing open.

The second look:
- F-2 (the "=" as conjugacy at p = 2, 3) — taken up: the Challenge's conventions and the three conjugacy statements; settled. Its parenthetical (whether the print should say "conjugate") stays a wording candidate for the wall.
- F-3 (the NOT COVERED sentence names too little) — taken up: the sentence now names the torsion multiplicity, Takeuchi and Γ0(6)⁺'s signature; `ra_039a_not_hecke`'s docstring names the p = 6 clause as carried. Settled.
- F-4 (RA-039a must include G(∞)) — taken up: `IsHeckeParam`'s `lam = 2` arm; `3 ≤ q` keeps `heckeLambda 0` out. Settled.
- F-5 (element orders are PSL facts) — taken up: `orderOf (QuotientGroup.mk g : PSL(2, ℝ))`. Settled.
- F-7 (`count_held` on a proof-only correction) — taken up for Generation: no `count_held`, `route: other` (item 6's rule); the per-clause-theorem remark is moot here (no hold, and the p = 1 clause is its own theorem `ra_039b_level_one` anyway). Settled for this unit; the AxisStabilizer half is not this unit's.
- F-14 (p = 1 needs only `SL2Z_generators`) — taken up: `gn_gamma0R_one`. Settled.
- Found sound l. 262–263 (no staged correction touches Prop 2.8) — agrees; settled.
- Found sound l. 267–270 (traces for RA-039a; generation for RA-039b; area, group type, Takeuchi not built) — agrees; settled.
- Verdict l. 290–294 (the F-2 sentence owed before launch) — settled: it is in the Challenge.
- The second look's part-1 reading of Theorem 4.5 (l. 47–75) — no line where mine differs. (Its l. 72–74 on p = 6 meaning the Fricke-only group of (3.2): agrees; `gamma0Plus 6` is ⟨Γ0(6), w₆⟩, and the area 2π of that group matches the printed (0;2,2;2).)

### (c) Errata and candidates

- `ERRATA-design-v0.3.md:16` (heavy units closed in their first part; Generation 24 min) — settled: a record of the forecast, nothing for the statements.
- `CANDIDATES…:15` RC-02 (w₁ = id at l. 773, l. 1169, l. 1250) — staged, CONFIRMED, proof-only for Theorem 4.5; the Lean uses w₁ = S. Settled for the unit; the application of the correction to the page is open, for the wall. This is the same tension part 1 recorded as a page-side observation.
- `CANDIDATES…:26` RC-13 (§8.4's appeal to Theorem 4.5 avoidable) — not this unit's statements; marked "not an error"; settled here, for the wall at a revision (as `…addendum-3-later-pass.md:21` says).
- `CANDIDATES…:29` (count line: RC-02 touches Theorem 4.5's printed proof) — settled: consistent with `route: other` on RA-039b.
- `…addendum-2-units.md:7` and `:11` RC-20 (the "disjoint union" sentence false at p = 1) — settled for this unit: no statement here reads disjoint cosets (0 occurrences in `Challenge.lean`); the page's sentence is the wall's.
- `…addendum-2-units.md:21` RC-23 (elliptic/parabolic by |t| omits the identity) — settled for this unit: no statement here classifies by trace; orders are read by `orderOf` in PSL. The wording is the wall's.
- `…addendum-3-later-pass.md:21` (RC-13 is new content, for a revision) — for the wall; nothing for this unit.

### The covered clauses, part 2

V3-Q-COVERED-2 — agrees: the unit's sentence (`_UNIT` l. 95, `formalization.yaml` l. 112, the Challenge's docstring l. 24–25) names as NOT COVERED the area, group-type and torsion-multiplicity clause, the Takeuchi sentence and Γ0(6)⁺'s signature; my part-1 line finds the Lean states (4.8) at p = 1, 2, 3, the non-Hecke clauses for squarefree p ≥ 5 (p = 6's "not a Hecke group" included, as `_UNIT` l. 98–99 says), and the order-5 half of the torsion clause — and nothing of the named five.

## Scan line

Unit scan over `lean-papers/RootAtlas/Generation/` — output: (none); exit 1.
Self-scan over this file — output: `0`; exit 1.
