edition_read: 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 · cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a 2026-11-24T13:29:14Z
challenge_sha256: 9b5582298d8a427a2fddd84140026a2beeaff28f8725da0bb23d40645d332b77 (shasum -a 256 lean-papers/RootAtlas/CorrectedCosets/Challenge.lean) — equals V₂'s signature in the brief

# V₃ — row-independent pass, unit RA-CorrectedCosets (`RootAtlas/CorrectedCosets`), leg RA-002b-ce — PART 1

Seat: general-purpose, Opus, fresh context, leaf. Brief `atlas-lean/units/CorrectedCosets/SEAT-V3-part1.md` (sha256 `46da5bd5ed0483ef…`, commit `8dd2dd56`). Part 1 opened 2026-11-24T13:29:09Z. Files opened before this part was on disk: the frozen served source `editions/B1-PUB-served-source-4d107d33.md`, the served pdf (pages 1–3, by `pdftotext -layout`, dump in scratch), `RootAtlas/CorrectedCosets/Challenge.lean`, `RootAtlas/CorrectedCosets/Solution.lean`, and — for the neighbour list of item 3 only — `RootAtlas/Floors/Challenge.lean` and `RootAtlas/Floors/Solution.lean`; also the repository's `lakefile.toml` (read once, to place the import `RootAtlas.Floors.Solution` inside the `RootAtlas` library). No spec, no `formalization.yaml`, no `BUILD-LOG.md`, no other seat's scratch.

## 1. Sections read (served source, corrected edition `4d107d33`)

- §1.1 "The neighborhood, and the question", l. 11–75, WHOLE — including the (1.2) paragraph l. 34–52 (the scope "for squarefree $p$" l. 36, (1.2) l. 40–41, the sentence l. 43–44, (1.3) l. 46–47, the "up to sign" gloss l. 49) and Table 1.1 l. 60–75.
- §1.5 "Notation and conventions", l. 280–318 — traces up to sign (l. 282–284), $\Theta(G)$ (l. 284), the floor term (l. 311).
- §3.1 "Notation, and the construction", l. 728–783, WHOLE — the defining loci (3.1) l. 733, (3.2) l. 737, the Fricke coset l. 739, Proposition 3.1 l. 756–765, Remark 3.2 and (3.7) l. 775–778.
- §4.1 "The threshold", l. 1152–1194, WHOLE — Proposition 4.1 l. 1168–1176 (the $p = 1$ clause l. 1173–1175), Remark 4.2 l. 1186–1193.
- Served pdf: the sentence of l. 43–44 is printed on pdf page 2 (dump line 45), with the corrected wording "For p > 1 … the disjoint union of the two cosets".

## 2. Challenge.lean against the page

### Definitions

- `gamma0R` — mathlib's `CongruenceSubgroup.Gamma0 p` ⊂ SL(2, ℤ), mapped into SL(2, ℝ). The paper's object: l. 36: "for squarefree $p$ the Hecke congruence subgroup $\Gamma_0(p)$ has finite index in"; l. 730: "Let $p \ge 1$ be a squarefree integer, $\Gamma_0(p)$ the Hecke congruence subgroup of". The Lean group is the full SL-preimage of the paper's PSL group (it contains −I, the lower-left 0 being ≡ 0 mod p), so its image in PSL(2, ℝ) is the paper's Γ0(p). The paper's object, not a neighbour. Defined for every p : ℕ; the theorem supplies the paper's restriction. CLEAN.
- `wMat` — `(Real.sqrt p)⁻¹ • !![0, -1; (p : ℝ), 0]`. l. 40: "$$w_p \;=\; \frac{1}{\sqrt p}\begin{pmatrix} 0 & -1 \\ p & 0 \end{pmatrix}," and (3.1) l. 733, the same matrix. Determinant 1 for p ≥ 1. The paper's object. CLEAN.
- `gamma0Plus` — `Subgroup.closure (gamma0R p ∪ {g | ↑g = wMat p})` in SL(2, ℝ). l. 41: "\qquad \Gamma_0(p)^{+} \;=\; \bigl\langle\,\Gamma_0(p),\, w_p\,\bigr\rangle. \tag{1.2}$$" — the generated group, which is what the Lean takes; the coset decomposition is left to the theorem, so the definition does not build in the statement it is used to prove. Since the generating set contains −I, the SL group is the full preimage of the paper's PSL group. The paper's object. CLEAN.

### Theorems

- `ra_002b_ce_disjoint_union` — the page: l. 43: "For $p > 1$ the group $\Gamma_0(p)^{+}$ is the disjoint union of the two cosets $\Gamma_0(p)$ and", l. 44: "$w_p\,\Gamma_0(p)$, and its traces are graded accordingly:", under the scope of l. 36 ("for squarefree $p$ …").
  - Hypotheses `hp : Squarefree p` (l. 36's scope, repeated at l. 730) and `hp1 : 1 < p` (l. 43's "For $p > 1$"): both are the corrected page's own; nothing else is assumed. The trap: neither hypothesis is a hard step of the statement. CLEAN.
  - Union clause: `g ∈ gamma0Plus p ↔ g ∈ gamma0R p ∨ ∃ h ∈ gamma0R p, ↑g = wMat p * ↑h` — the union of Γ0(p) and the LEFT coset w_pΓ0(p), as l. 44 prints it (§3.1 l. 739 names the right coset Γ0(p)w_p the Fricke coset; the two agree because w_p normalizes Γ0(p), and the unit follows the sentence it states). Both sides are closed under g ↦ −g (−I ∈ `gamma0R p`), so the SL statement is equivalent to the PSL statement. Not weaker, not stronger.
  - Disjointness clause: `∀ h ∈ gamma0R p, ∀ h' ∈ gamma0R p, ↑h ≠ wMat p * ↑h'`. Sign convention, clause by clause: in PSL(2, ℝ) the two cosets meet iff h = ±w_p h' for some h, h' ∈ Γ0(p); the case h = −w_p h' is h = w_p(−h') with −h' ∈ Γ0(p), so the matrix-level clause is exactly the PSL disjointness, neither weaker nor stronger. The statement's header (Challenge l. 26–27) says this and gives the reason. The paper's convention holds.
  - No sanctioned deviation: the statement is built to the CORRECTED wording ("For $p > 1$" with "disjoint"), not to the earlier edition's unrestricted "disjoint" (which the header names as the stopped leg RA-002b). CLEAN.
  - The union half holds for every squarefree p (the Solution delivers it from the neighbour's `RootAtlas.Floors.ra_002a_two_cosets`, which has no p > 1 hypothesis); the printed statement, at p > 1, is itself delivered as the named theorem `ra_002b_ce_disjoint_union`. Allowed.
- `ra_002b_ce_level_one` — `Squarefree 1 ∧ (∀ g, g ∈ gamma0R 1 ↔ ∃ h ∈ gamma0R 1, ↑g = wMat 1 * ↑h) ∧ ¬ (disjointness at p = 1)`. The page has no sentence "the cosets are not disjoint at p = 1"; what it prints is l. 43's restriction "For $p > 1$", (3.7) at l. 777 ("$$\Gamma_0(1)^{+} \;=\; \mathrm{PSL}(2,\mathbb Z), \qquad w_1 \;=\; \begin{pmatrix} 0 & -1 \\ 1 & 0\end{pmatrix} \;\in\; \mathrm{PSL}(2,\mathbb Z), \tag{3.7}$$"), and l. 1174: "$w_1 = \left(\begin{smallmatrix}0&-1\\1&0\end{smallmatrix}\right) \in \mathrm{PSL}(2,\mathbb Z)$ by (3.7), the coset is the whole group, and $1 = 2\cos(\pi/3)$ is the trace of". The Lean's second clause (w₁Γ0(1) = Γ0(1), with Γ0(1) the whole of SL(2, ℤ) in SL(2, ℝ)) is l. 1174's "the coset is the whole group" (stated there for the right coset; equal here since w₁ ∈ Γ0(1)), and the third clause follows from it. Every clause is a consequence of the printed l. 777 / l. 1174, and the w₁ used is the corrected page's w₁ = [[0, −1], [1, 0]], not the earlier "w₁ = id". The theorem says nothing other than the page; it is a witness for why the page restricts to p > 1, and its docstring declares it "No new claim of the paper." CLEAN — with the note in §4.

V3-CLEAN (Challenge.lean: three definitions, two theorems — no V3-FINDING).

### Uncarried (report only; scope is the wall's)

- V3-UNCARRIED §1.1 (1.3), l. 46–47 — l. 46: "$$\Theta\bigl(\Gamma_0(p)\bigr) \;\subseteq\; \mathbb Z, \qquad" / l. 47: "\Theta\bigl(w_p\,\Gamma_0(p)\bigr) \;\subseteq\; \sqrt p\cdot\mathbb Z, \tag{1.3}$$" — the trace grading, printed in the same sentence as the unit's statement ("its traces are graded accordingly", l. 44). This unit carries no theorem for it. (Seen while compiling the neighbour list: `RootAtlas/Floors/Challenge.lean` states it as `ra_002a_trace_grading`, pinned to the earlier edition `4467dd95`; whether that carrier stands for the corrected page is the wall's reading, not this pass's.)
- V3-UNCARRIED §1.1, l. 36–38 — l. 36: "for squarefree $p$ the Hecke congruence subgroup $\Gamma_0(p)$ has finite index in" (with l. 37–38: $X_0(p)$ covers $X(1)$, and adjoining $w_p$ passes to a quotient of that cover). Finite index and the covering/quotient relation are not carried here. Standard context rather than a claim of the paper's own; listed for completeness.
- V3-UNCARRIED §3.1 Remark 3.2, (3.7) — l. 777: "$$\Gamma_0(1)^{+} \;=\; \mathrm{PSL}(2,\mathbb Z), \qquad w_1 \;=\; \begin{pmatrix} 0 & -1 \\ 1 & 0\end{pmatrix} \;\in\; \mathrm{PSL}(2,\mathbb Z), \tag{3.7}$$". `ra_002b_ce_level_one` carries the neighbouring fact w₁Γ0(1) = Γ0(1) but not the equality Γ0(1)⁺ = PSL(2, ℤ) as stated. Outside the unit's sentence (read because the docstrings cite §3.1); the Floors header names this remark's leg (RA-021) as held on the earlier print's "w₁ = id", which the corrected page no longer prints.
- Not listed as uncarried: Table 1.1 (l. 65–75) — its caption (l. 62–63) names the theorems of §5 and §8 that prove its rows, outside this unit's sentence; Proposition 3.1 (l. 756–765), Proposition 4.1 (l. 1168–1176) and Remark 4.2 (l. 1186–1193) — read whole for the cited loci, statements of other legs, not of this unit's sentence.

## 3. Solution.lean

- Imports, pasted: `import Mathlib` · `import RootAtlas.Floors.Solution`. The second is the `Solution` module of a neighbour unit of the same `RootAtlas` library (lakefile: `[[lean_lib]] name = "RootAtlas"`, globs `RootAtlas.*`), as the coordinator file allows. No import from outside Mathlib, this library, or the sibling library. (`RootAtlas/Floors/Solution.lean` itself imports Mathlib only.)
- Restated declarations against the Challenge: Challenge l. 36–52 vs Solution l. 27–43, `diff` exit 0, no output (both extracts sha256 `6d3e3423046f8332b25f5fea9e1b0756eb43596ac906e5f74cbed3190fa45385`). The two theorem statements were also compared: Challenge l. 56–66 vs Solution l. 110–120, `diff` exit 0; Challenge l. 69–80 vs Solution l. 124–135, `diff` exit 0. The three definition bodies are also byte-identical to `RootAtlas.Floors`' in both its Challenge and its Solution (`diff` exit 0 each) — which is what lets `RootAtlas.Floors.ra_002a_two_cosets` (stated over `RootAtlas.Floors.gamma0Plus`/`gamma0R`/`wMat`) close a goal over this unit's constants by unfolding, with no change of meaning.
- No local notation, no `instance`, no `set_option`, no `axiom`, no `opaque`, no `sorry` in this unit's Solution (grep, exit 1). The unit's own helpers (`cc_not_isSquare`, `cc_irrational_sqrt`, `cc_int_mul_sqrt`, `cc_disjoint`, `cc_wMat_one`) are theorems; none redefines a paper object. `cc_disjoint` follows the route the header names (bottom row of w_p·h′ is (√p·a, √p·b); integrality and irrationality of √p force a = b = 0, against det h′ = 1).
- Neighbour declarations used (every `RootAtlas.Floors.*` name in the file, by grep; `gamma0R`/`wMat`/`gamma0Plus` of Floors appear only in docstrings):
  - `RootAtlas.Floors.ra_002a_two_cosets` — a theorem the neighbour's `Challenge.lean` states (l. 147; proved in its Solution l. 252, statement `diff` against the Challenge exit 0).
  - `RootAtlas.Floors.fl_mem_gamma0R` — helper lemma of the neighbour's proof file (Solution l. 127).
  - `RootAtlas.Floors.fl_gamma0_dvd` — helper lemma of the neighbour's proof file (Solution l. 136).
  - `RootAtlas.Floors.fl_coe_map` — helper lemma of the neighbour's proof file (Solution l. 123).
  - `RootAtlas.Floors.fl_map_mul` — helper lemma of the neighbour's proof file (Solution l. 678).
  - `RootAtlas.Floors.fl_gamma0_one` — helper lemma of the neighbour's proof file (Solution l. 686).
  None is an `axiom` or an `opaque` or carries `sorry`: the whole of `RootAtlas/Floors/Solution.lean` has no `sorry`, `axiom`, `opaque`, notation or instance line (grep, exit 1). The neighbour's signature is taken from the coordinator's allowance; this pass did not open its record.

V3-CLEAN (Solution.lean — no V3-FINDING).

## 4. Notes still open

- NOTE (for the wall): `ra_002b_ce_level_one` is a witness theorem whose content the page implies (l. 43's "For $p > 1$", (3.7) l. 777, l. 1174) but does not print as a sentence. Not a finding — it says nothing other than the page — but whether a declared witness counts toward the leg is a scope reading, the wall's.
- NOTE (for the wall): the union half reaches this unit through `RootAtlas.Floors.ra_002a_two_cosets`, a statement pinned to the earlier edition `4467dd95`. Its content (Γ0(p)⁺ = Γ0(p) ∪ w_pΓ0(p) for squarefree p) is true and is unchanged by the correction, so it changes nothing here; recorded only so the dependency on an earlier-edition pin is visible.

## Scan

- Unit scan over `lean-papers/RootAtlas/CorrectedCosets/`: no output, exit 1 (clean).
- Self-scan over this file (before the close line): output `0`, exit 1 (clean).

PART-1-CLOSED 2026-11-24T13:32:36Z

ERRATUM (part 1, 2026-11-24T13:32:53Z, before part 2): the V3-UNCARRIED (3.7) bullet first carried two paraphrased quotes of l. 777 (not copied from the line); replaced in place by the line's own text. Caught by this seat's own quote-against-line check; no finding or item changed. Self-scan after the fix: output `0`, exit 1.

## Part 2

PART-2-OPENED 2026-11-24T13:33:23Z

Record opened after the line above, in this order: `RootAtlas/CorrectedCosets/formalization.yaml`, `specs/RA-002b-ce.md`, `specs/_UNIT-RA-CorrectedCosets.md`, `specs/_V1-RA-CorrectedCosets.md`, `specs/_V2-RA-CorrectedCosets.md`, `RootAtlas/CorrectedCosets/BUILD-LOG.md`; then, for the uncarried items only, `RootAtlas/Generation/Challenge.lean` (by grep and l. 51–95). Further source lines read for the mark: §5.1 l. 1418–1432, §8 l. 2795–2803 and l. 2862–2872, reference [7] at l. 4046. No digest in the record differs from part 1's: source `4d107d33…ea741`, pdf `cd949595…f29a`, `Challenge.lean` `9b558229…2b77` (= `statement_sha256:` and `challenge_sha256_at_end:`). No quote in the record needed the moved-print line: the record's source digest is the one read.

### The mark

V3-MARK RA-002b-ce — route: other · beyond: false — differs (route): the corrected page prints no argument for the sentence. l. 43–44 assert it in the introduction with no proof; the only other print of the decomposition, §5.1 l. 1424: "$\Gamma_0(p)^{+} = \Gamma_0(p) \sqcup w_p\,\Gamma_0(p)$ grades the trace set by the coset [7]," attributes it to [7] (l. 4046, Atkin–Lehner 1970), and l. 2868 uses it for p = 3 by Theorem 4.5. §1.1, §3.1, §4.1 and §5.1 hold no derivation of either half. The printed ingredients nearest to it do not give the disjointness: the grading (1.3) separates the cosets only at nonzero trace, and the page itself says so at p = 2 — l. 2801: "> **away from $t = 0$**: every non-zero trace lies in exactly one progression, while $t = 0$ lies" (trace 0 realized in both cosets); l. 1188's "$k\sqrt p$ being irrational" is the same trace-level fact. The Lean proof's shape: the union half is `RootAtlas.Floors.ra_002a_two_cosets`, a closure induction (w_p normalizes Γ0(p), w_p² = −I ∈ Γ0(p)); the disjointness half (`cc_disjoint`) is an entry-level argument — the bottom row of w_p·h′ is (√p·a, √p·b), integer only if a = b = 0 since √p is irrational for squarefree p > 1, against det h′ = 1; the witness is w₁ = S ∈ SL(2, ℤ). That route is the spec's §4 ("Route (for the proof seat …)"), and the record's `route: printed` (spec §1, the summary's table, `formalization.yaml` twice, BUILD-LOG "Route: printed … the route `specs/RA-002b-ce.md §4` names") reads the spec's route as the page's; against the page it is `other`. beyond: false agrees — both theorems state exactly the page's p > 1 sentence and its p = 1 exclusion (the union for every squarefree p is Floors' theorem, used, not restated here). Whether a cited-classical sentence with no printed proof is marked `printed` by the lane's convention is the wall's reading; on the page alone this pass reads `other`.

### Open notes in the record

- `_UNIT` "Missing frozen copy" (dispatching hand), repeated in `_V1` (twice) and `_V2`, and `formalization.yaml` `source_read_at:` "no frozen copy of this edition under atlas-lean/editions/": settled on disk — `atlas-lean/editions/B1-PUB-served-source-4d107d33.md` exists (BUILD-LOG: mtime 2026-11-24T13:19:57Z), and this pass read it, sha256 equal to the served source. The yaml line is true of its own clock and now behind disk; a dated rider is the orchestrator's if wanted.
- `_UNIT` "line numbers in the dispatch differ by one" ((1.2) at l. 39–41): settled — the spec, `Challenge.lean` and `Solution.lean` cite l. 40–41; nothing carries the dispatch's number.
- `_UNIT` "the one thing V₁ should look hardest at" (the witness's left coset vs l. 1174's Fricke coset; the matrix reading of "disjoint"): settled — V₁, V₁-2 and V₂ each judged both the paper's form; part 1 of this pass reached the same reading independently.
- `_UNIT` M-2 "the one thing V₁ should look at" ("added the hypothesis" at §5.1): settled by V₁-2 (true to both editions); this pass read l. 1423 and agrees the corrected line carries "at level $p > 1$".
- `_V1` / `_V1-2` suggestion: the `ra_002b_ce_level_one` docstring could cite l. 1174's membership words and (3.7) l. 777 beside "the coset is the whole group": still open, docstring-only, for the orchestrator; acting on it changes `Challenge.lean`'s digest and so needs a re-sign — not worth it unless the unit is reopened for another reason.
- `_V2` note: the corrected edition prints w₁ = S at (3.7) l. 777 and l. 1174, against which Floors' `ra_035_order_level_one` `count_held: RC-02` (the earlier print's "w₁ = id") should be re-read: still open, outside this unit, for the orchestrator (and the wall for the count).
- `_V2` / BUILD-LOG: the Comparator ran on the landrun shim, not sandboxed: standing flag, still open, for the wall (not this unit's to settle).
- BUILD-LOG "the brief writes 4,069" lines vs 4068: settled — `wc -l` reads 4068 on the frozen copy too (part 1, this pass).
- BUILD-LOG "No ROUTE-NOTE written": open — see the mark above; for the orchestrator to carry to the wall with the mark.

### Part-1 uncarried items

- (1.3), l. 46–47 → carried by `RootAtlas.Floors.ra_002a_trace_grading` (`RootAtlas/Floors/Challenge.lean` l. 156), for every squarefree p; the spec §6 assigns it there. That theorem is pinned to the earlier edition `4467dd95`; per the spec §2 and both V₁ records the two editions' l. 1–80 differ in l. 43 alone (`diff` hunk `43c43`; not re-run by this pass), so (1.3)'s print is unchanged and the carrier stands for the corrected page.
- l. 36–38 (finite index; X₀(p) covers X(1); the quotient by w_p) → carried by none (no `Subgroup.index` / `FiniteIndex` in any RootAtlas `Challenge.lean`, grep exit 1); the spec §6 places it outside the leg as covering-space prose.
- (3.7), l. 777 (Γ0(1)⁺ = PSL(2, ℤ); w₁ = S ∈ PSL(2, ℤ)) → not carried as printed: Floors holds its leg RA-021 (Floors header l. 18, on the earlier print's "w₁ = id"). Carried in substance by `RootAtlas.Generation.ra_039b_level_one` (`RootAtlas/Generation/Challenge.lean` l. 90: `gamma0Plus 1 = heckeGroup (heckeLambda 3)`, i.e. Γ0(1)⁺ = G(3), Theorem 4.5's (4.8) at p = 1), with G(3) = PSL(2, ℤ) printed at l. 34; and w₁ = S by `cc_wMat_one` (a helper, not a stated theorem) and by Floors' `ra_035_order_level_one`'s first clause (`wMat 1 = !![0, -1; 1, 0]`). Whether RA-021 is released against the corrected (3.7) is the wall's.

### What part 2 changes in the part-1 reading

- Nothing in part 1's V3-CLEAN: the statements and definitions read the same with the record open.
- Added: the route mark differs from the record (above) — a part-2 judgment, not a part-1 finding.
- Part 1 did not read §5.1; l. 1423–1424 is a second print of the same decomposition (with "at level $p > 1$"), which the spec §6 names and leaves unspecced. Not a new uncarried item for this unit's sentence; noted.
- Part 1's (3.7) item now has its carrier-in-substance named (Generation), and its (1.3) item its carrier (Floors).

### Scan (part 2)

- Unit scan over `lean-papers/RootAtlas/CorrectedCosets/` re-run at the close of part 2: see the line below.
- Unit scan output: none, exit 1 (clean). Self-scan over this file: `0`, exit 1 (clean).

PART-2-CLOSED 2026-11-24T13:34:57Z
