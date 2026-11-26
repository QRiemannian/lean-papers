# V1 — spec fidelity, unit RootAtlas.CorrectedCosets, leg RA-002b-ce

edition_read: 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 · pdf cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a · 2026-11-24T12:57:50Z
second reading of the source: 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 · 2026-11-24T13:00:30Z (equal to the first and to the brief's)
earlier edition (comparison only): `atlas-lean/editions/B1-PUB-served-source-4467dd95.md`, sha256 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · 2026-11-24T12:57:46Z (equal to the brief's)

Brief: `atlas-lean/units/CorrectedCosets/SEAT-V1.md`, sha256 `a4ec9bc17fb5a5e47e714419397a1b5e1e3840771156c70f4a0e33daa21aedc2` (equal to the dispatch prompt's prefix). Read order kept: the corrected source l. 20–56, §3.1 l. 725–760 and Prop 4.1 l. 1160–1182 first; then `Floors/Challenge.lean` and `specs/RA-002b.md`; then the spec and the summary.

## Verdict

**RA-002b-ce: `V1-DRIFT`** (appended to the spec as its last line at 2026-11-24T13:02:10Z; the text above that line unchanged, sha256 of the spec up to it `2e4f3270…56c6`, equal to its digest before the append) — one false sentence about the earlier edition, in the spec's §6. Everything else in the spec (the statement, both theorems, the three definitions, the hypotheses, the sign convention, the loci) is faithful to the corrected page, and would read `V1-GREEN` with that sentence repaired.

- Parse: `0 Lean line(s) over 100 code points`
- Level, p = 2 (the smallest value of the corrected range, squarefree p > 1): **holds.** My own exact check (`scratch/V1/v1checks.py` → `v1checks.out`, sha256 `19e6b100…a840`, run 12:59:37Z–13:00:04Z, sympy exact): det w₂ = 1, w₂² = −I; w₂ h w₂⁻¹ = [[d, −c′], [−2b, a]] for h = [[a, b], [2c′, d]], again in Γ0(2) (so the generated group is the two cosets); w₂ h = [[−√2c′, −√2d/2], [√2a, √2b]], integral only when a = b = c′ = d = 0, which det h = 1 forbids (disjoint). Sample of Γ0(2) with entries in [−3, 3]: 38 elements, 0 pairs h = w₂h′ and 0 pairs −h = w₂h′ (the PSL reading). Same at p = 3, 5, 6 (30, 14, 14 elements; 0 and 0 each).
- Level, p = 1 (the value the correction excludes): the sentence would fail there, and the corrected print excludes it. w₁ = [[0, −1], [1, 0]] = S, integral, det 1, so S ∈ Γ0(1); S = w₁·I lies in both cosets; all 116 sampled elements of Γ0(1) equal w₁h′ for a sampled h′ (and −h likewise). The two cosets coincide — the companion theorem's content, and l. 1174's words.

## The drift, exactly

Spec §6, the bullet "Echoes of the same decomposition in other sections", says of §5.1 l. 1423–1424:

- spec's words: «"For a floor at level $p > 1$ the decomposition …", already carrying "p > 1" in the edition served before too»
- the earlier edition's printed words, old l. 1418: "For a floor the decomposition" (`/usr/bin/grep -c -F` on the frozen copy → `1`), with no "at level $p > 1$"
- the corrected edition's words, l. 1423: "For a floor at level $p > 1$ the decomposition" (`/usr/bin/grep -c -F` on the corrected source → `1`; sha256 `4d107d33`)

`diff` of the two editions shows the hunk `1418c1423`: the corrected edition ADDED "at level $p > 1$" to §5.1 in the same correction that added "For $p > 1$" at l. 43. The spec's sentence is false. (§5.1 is also the echo the RA-002b V₁ line sent to the correction track on 2026-11-23, "§5.1 l. 1418–1419 prints the same decomposition".) The repair is a few words in §6, not in the statement: drop "already carrying "p > 1" in the edition served before too", or say that the corrected edition added "at level $p > 1$" there too (old l. 1418 "For a floor the decomposition"). Nothing in §2–§5 changes. The summary carries no sentence about §5.1's earlier text and needs no repair.

The spec's other sentences about the earlier edition hold, checked against the frozen copy: "the served edition before 2026-11-24 printed the sentence without a hypothesis" (old l. 43, "The group $\Gamma_0(p)^{+}$ is the disjoint union" → `1`); "l. 1–80 differ in l. 43 alone" (`diff <(sed -n '1,80p' old) <(sed -n '1,80p' new)` → the single hunk `43c43`); the old line's opening words as quoted; the old source's 2 hits of the token `sqcup w_` (old l. 1419, l. 2837).

## The sentence whole

The corrected sentence (l. 43–44) asserts, for squarefree p > 1, union AND disjointness. `ra_002b_ce_disjoint_union` carries both in one conjunction under `hp : Squarefree p` (l. 36 "for squarefree $p$") and `hp1 : 1 < p` (l. 43 "For $p > 1$"): the iff over g ∈ SL(2, ℝ) is "every element of the group is in one of the two cosets, and every coset element is in the group"; the second conjunct is "no element of Γ0(p) equals w_p·h′ with h′ ∈ Γ0(p)". Nothing the sentence does not say: the clause "and its traces are graded accordingly" with (1.3) is left to `Floors`' signed `ra_002a_trace_grading` (§6), and the remark l. 49–52 is prose. The union half restated for p > 1 is a fair half of "disjoint union", not a second statement of RA-002a.

## The trap

Hypotheses named and sourced: `hp` ← l. 36; `hp1` ← l. 43; `g`, `h`, `h'` are the sentence's bound variables. No hypothesis carries the irrationality of √p, a membership of w_p, a non-square condition, or the coset equality; the iff and the inequality are conclusions. `Squarefree 0` is false in ℕ, so p ≥ 1 comes with `hp`, matching §3.1 l. 730 "Let $p \ge 1$ be a squarefree integer". The theorem is not made easier than the page: the hard step (√p irrational for squarefree p > 1) sits in the proof.

## Sign convention

The paper's group is PSL (l. 26–27, the modular group as $\mathrm{PSL}(2,\mathbb Z)$; l. 36–37, Γ0(p) of finite index in it; l. 1174, w₁ "∈ PSL(2, ℤ)"). The spec states in SL(2, ℝ) with Γ0(p) the SL(2, ℤ) group cast in, and reads "disjoint" as matrices. Confirmed: −I ∈ Γ0(p) for every p, so Γ0(p), w_pΓ0(p) and the closure are each closed under g ↦ −g and are the full preimages of the paper's PSL objects (the closure of Γ0(p) ∪ {w_p} already contains −I, so it is the preimage of the PSL group generated by the classes); the SL union is the PSL union; and a shared PSL class ±h = w_p h′ gives the shared matrix h = w_p(±h′) with ±h′ ∈ Γ0(p), so matrix disjointness is PSL disjointness — my check counts both readings, 0 and 0 at p = 2, 3, 5, 6. The iff quantifies g over SL(2, ℝ) only; every w_p h has det 1 (det w_p = 1 exactly, `v1checks.out`), so no coset element escapes the quantifier. The statement so read is the PSL statement, neither stronger nor weaker.

## Definitions (one line each)

- `gamma0R` — byte-identical to `Floors/Challenge.lean` l. 46–47 (`diff` exit 0 against spec l. 49–50); **the paper's object**: the Hecke congruence subgroup of level p (l. 36, l. 730–731), mathlib's `CongruenceSubgroup.Gamma0 p`, cast entrywise into SL(2, ℝ) and nothing else; it carries no fact about w_p.
- `wMat` — byte-identical to l. 53–54 (`diff` exit 0 against spec l. 55–56); **the paper's object**: (1/√p)[[0, −1], [p, 0]] of (1.2) l. 40 and (3.1) l. 733 letter for letter; at p = 1 it is S, as l. 1174 now prints; it encodes no irrationality.
- `gamma0Plus` — byte-identical to l. 60–61 (`diff` exit 0 against spec l. 61–62); **the paper's object**: the GENERATED group ⟨Γ0(p), w_p⟩ of (1.2) l. 41 and (3.2) l. 737, by `Subgroup.closure`; it is not the coset union, which is the theorem's content.

## The companion at p = 1

`ra_002b_ce_level_one` — three clauses, each answering printed words and none claiming more than the page:
- `Squarefree (1 : ℕ)` — the paper's range admits p = 1 (l. 730 "Let $p \ge 1$ be a squarefree integer"; Prop 4.1 l. 1168 "Let $p \ge 1$ be squarefree", l. 1173 "the degenerate level $p = 1$"); it shows the l. 43 hypothesis is not idle.
- the coincidence Γ0(1) = w₁Γ0(1) (iff over g) — follows at once from l. 1174's printed membership w₁ = [[0, −1], [1, 0]] ∈ PSL(2, ℤ) (the source run `\in \mathrm{PSL}(2,\mathbb Z)$ by (3.7), the coset is the whole group` → `1` on the corrected source, l. 1174), and agrees with "the coset is the whole group" on the same line. The LEFT coset is this sentence's own coset (l. 44), not a neighbour that eases anything; the spec names openly that l. 1174's phrase is about the right (Fricke) coset Γ0(1)w₁ (l. 739) and leaves that form to `Floors`' `ra_035_order_level_one`. At p = 1 both cosets are Γ0(1), so the clause says nothing beyond the page. Form judged the paper's. A suggestion for the author, not a drift: the docstring could name l. 1174's membership words beside "the coset is the whole group", since the left-coset clause rests on them most directly.
- `¬` disjointness at p = 1 — the negation of the main theorem's second conjunct at p = 1, the reason for "For $p > 1$"; witnessed by h = S, h′ = I.

## Locus, line by line (corrected source `4d107d33`)

- l. 36 "for squarefree $p$ the Hecke congruence subgroup" → `1`, l. 36 — right.
- (1.2) l. 40–41 (l. 39 blank) — right; the docstring loci l. 40 (w_p) and l. 41 (Γ0(p)⁺) right.
- the sentence l. 43–44 — right; "For $p > 1$ the group $\Gamma_0(p)^{+}$ is the disjoint union" → `1`, l. 43.
- §3.1 l. 730–737: "Let $p \ge 1$ be a squarefree integer" → `1`, l. 730; (3.1) l. 733; (3.2) l. 737; the Fricke coset l. 739 — right.
- Prop 4.1 p = 1 sentence l. 1173–1175; "the coset is the whole group" → `1`, l. 1174 — right.
- §5.1 l. 1423–1424 and l. 2868 — right as lines (the drift above is the sentence about the earlier edition, not the line numbers).
- l. 26–27 for PSL(2, ℤ) as the modular group — right.
- pdf: page 2 carries the sentence, page 30 carries l. 1174's phrase (render below) — right.

Note on the dispatch's own numbers (not a drift of the spec): the coordinator and SEAT-V1 cite (1.2) "around l. 39–41"; l. 39 is blank and (1.2) is l. 40–41, as the summary already says.

## Print-only claims and grep

The spec makes no print-only claim. Its token count, re-run: `/usr/bin/grep -rn -F 'sqcup w_'` over `Orchestrator/Papers/B1/` and `atlas-lean/editions/` → 8 hits (B1-PUB.md l. 1424, l. 2868; B1-FULL.md l. 1399; section-5.md l. 40; arxiv root-atlas.tex l. 2304, l. 4372; the old served source l. 1419, l. 2837), equal to the spec's 8, every file named by it; none is this leg.

## Mathlib names

The verdict turns on no name. Spot re-run of the classifier at 13:00:26Z: `irrational_sqrt_natCast_iff` FOUND `Mathlib/NumberTheory/Real/Irrational.lean:133`; `squarefree_one` FOUND `Mathlib/Algebra/Squarefree/Basic.lean:52` — equal to the spec's §4.

## CC

None. The corrected printed sentence is true at every squarefree p > 1 and not vacuous.

## Note for the dispatching hand

- **Missing frozen copy:** no frozen copy of the corrected edition exists under `atlas-lean/editions/` (only `B1-PUB-served-source-4467dd95.md`, listed 2026-11-24T12:57:46Z). This V₁ read the live path `Orchestrator/Papers/B1/draft/B1-PUB.md` by digest `4d107d33…ea741`, twice, equal. A frozen `B1-PUB-served-source-4d107d33.md` is the dispatching hand's to place.

## Working files (scratch, out of the commit)

- `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/CorrectedCosets/scratch/V1/v1checks.py` → `v1checks.out` (sha256 `19e6b1009781d91d0f8fc2493b4c7b9ebe1911217920d34b467f8f9e2495a840`) — the exact level check, written independently of M's.
- `…/scratch/V1/pdf.txt` — a render of the served pdf (sha256 `cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a`), rebuilt by `pdftotext -layout https://qriemannian.ai/pdfs/root-atlas-modular-neighborhood.pdf <scratch>/V1/pdf.txt`; render sha256 `548b0115…b384`.

## Scan

Third reading of the source at 2026-11-24T13:02:23Z: 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 (unchanged). Self-scan of both files written, by the brief's command, 2026-11-24T13:02:23Z:
```
<repo>/specs/_V1-RA-CorrectedCosets.md:0
<repo>/specs/RA-002b-ce.md:0
grep exit 1
```

## V₁-2 (re-read after M-2)

*Seat V₁-2, brief `units/CorrectedCosets/SEAT-V1-2.md` (sha256 `7f188281246522e09042bccc4535db22f1f6abe769fb0e69e491a729f33dd596`, equal to the dispatch prompt's prefix `7f188281246522e0`). A fresh seat: the spec read whole, §1–§7, against the corrected page; the first V₁'s reasoning above and the summary's M-2 section read for orientation only. Everything above this heading is unchanged.*

- **First brief, as read:** `shasum -a 256 …/units/CorrectedCosets/SEAT-V1.md` → `a4ec9bc17fb5a5e47e714419397a1b5e1e3840771156c70f4a0e33daa21aedc2` (2026-11-24T13:06:19Z), equal to the digest the repeat brief names; read whole, and it governs this seat except where SEAT-V1-2 says otherwise.
- **edition_read (V₁-2):** corrected source `Orchestrator/Papers/B1/draft/B1-PUB.md` → `4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741` · pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf` → `cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a` (102 pages) · 2026-11-24T13:06:19Z. Earlier edition (comparison only) `atlas-lean/editions/B1-PUB-served-source-4467dd95.md` → `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`, same clock. All three equal to the first brief's.
- **Second reading of the source:** `4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741` · 2026-11-24T13:09:07Z (unchanged).
- **Spec as read:** `lean-papers/specs/RA-002b-ce.md` → `70d82b5dd603de034a2fe5a81748b1500f117fcfe31f2292506778080968ca59` (2026-11-24T13:07:53Z), equal to the digest the M-2 section reports for the repaired spec; status line `SPEC-DRAFT-2 2026-11-24T13:05:01Z`.

### Verdict

**RA-002b-ce: `V1-GREEN`** (appended as the spec's last line, below `SPEC-DRAFT-2`, at 2026-11-24T13:09:07Z; the earlier `V1:` and `M-2 REPAIR` lines untouched).

- Parse: `0 Lean line(s) over 100 code points`
- Level, p = 2 (the smallest value of the corrected range, squarefree p > 1): **holds.** My own exact check, written without reading M's or V₁'s scripts (`scratch/V1-2/levelcheck.py` → `levelcheck.out`, sha256 `9424146e1004e0c5ce2b2f32bc3c9ee986609f4ce67524f9c9a142f4e1a5c98d`, run 2026-11-24T13:07:38Z; sympy symbolic, and an enumeration in exact ℚ(√p) arithmetic): det w₂ = 1, w₂² = −I; w₂ h w₂⁻¹ = [[d, −c], [−2b, a]] for h = [[a, b], [2c, d]], again in Γ0(2), so the generated group is the two cosets; w₂ h = [[−√2c, −√2d/2], [√2a, √2b]], whose bottom row is integral only at a = b = 0, which det h = 1 forbids, so the cosets are disjoint. Sample of Γ0(2) with entries in [−4, 4]: 62 elements, 0 pairs h = w₂h′ and 0 pairs −h = w₂h′ (the PSL reading). Same at p = 3, 5, 6, 7 (50, 18, 18, 18 elements; 0 and 0 each).
- Level, p = 1 (the value the correction excludes): w₁ = [[0, −1], [1, 0]] = S, det 1, integral, and S ∈ Γ0(1); for all 180 sampled elements h of Γ0(1) (entries in [−4, 4]) w₁h is again in the sample. The two cosets coincide and disjointness fails there, as the corrected print's «For $p > 1$» (l. 43) and l. 1174's "the coset is the whole group" say.

### The repaired sentence, checked against both editions

Spec §6, bullet "Echoes", the repaired clause: the edition served before printed "For a floor the decomposition" at its l. 1418, diff hunk `1418c1423`, so the corrected edition added the hypothesis here too.

- Earlier edition: "For a floor the decomposition" → `/usr/bin/grep -c -F` on the frozen copy `1`, at l. 1418; on the corrected source `0`.
- Corrected edition: "For a floor at level $p > 1$ the decomposition" → `1` on the corrected source, at l. 1423; `0` on the frozen copy.
- `diff <earlier> <corrected>` carries the one-line hunk `1418c1423`, and its only change is the inserted "at level $p > 1$".
- "the hypothesis": the spec's italic head and §2 name the corrected sentence's new hypothesis as p > 1 (l. 43, «For $p > 1$»); at §5.1 the corrected words are "at level $p > 1$", the same restriction on the same p, phrased as a level. "added the hypothesis here too" is true to both pages: the earlier §5.1 line carries no restriction on p, the corrected one carries p > 1. The bullet also quotes the corrected words in full, so a reader sees the phrasing.
- The rest of the bullet stands: corrected l. 1423–1424 and l. 2868 right as lines; the token `sqcup w_` under the roots `Orchestrator/Papers/B1/` and `atlas-lean/editions/` → 8 hits (B1-FULL.md l. 1399; section-5.md l. 40; B1-PUB.md l. 1424, l. 2868; arxiv `root-atlas.tex` l. 2304, l. 4372; the earlier served source l. 1419, l. 2837), every file named by the spec; none is this leg.

**What M-2 changed, read from disk, not from its account.** The preserved pre-repair copy `scratch/M-2/RA-002b-ce.pre-M2.md` (sha256 `e14571f1…927a`): its first 140 lines hash to `2e4f3270d55deb3d2091bdfdf7ff83492ef7061dcc473851715d5c00d95856c6`, which is the digest the first V₁ wrote for the spec as it read it, so the copy is that spec. `diff <pre-M2> <spec>` shows three changes and no more: l. 16 (`spec_clock:` gains "· M-2 repair 2026-11-24T13:04:46Z"), l. 136 (the one §6 sentence), and the `M-2 REPAIR` and `SPEC-DRAFT-2` lines appended after the first `V1:` line, which is unchanged. §2–§5 are byte for byte as the first V₁ read them.

**The other sentences about the earlier edition**, each checked against the frozen copy myself: the italic head, "printed the sentence without a hypothesis" (old l. 43 begins "The group $\Gamma_0(p)^{+}$ is the disjoint union", `1` on the frozen copy) — holds; §1's no-frozen-copy note (`atlas-lean/editions/` lists `B1-PUB-served-source-4467dd95.md` alone, 2026-11-24T13:07:01Z) — holds; §2's "l. 1–80 differ in l. 43 alone" (`diff` of the two editions' l. 1–80 prints the one hunk `43c43`; the whole-file diff's first two hunks are `43c43` and `94,97c94,98`) — holds; §6's grep note — holds (above). No false sentence about the earlier edition remains.

### The whole spec, against the corrected page

- **The sentence whole.** l. 43–44 assert union AND disjointness for squarefree p > 1. `ra_002b_ce_disjoint_union` carries both in one conjunction under `hp : Squarefree p` (l. 36, «for squarefree $p$ the Hecke congruence subgroup») and `hp1 : 1 < p` (l. 43): the iff over g ∈ SL(2, ℝ) is (a) + (b) of §3, the inequality over h, h′ ∈ Γ0(p) is (c). The union half is written in `ra_002a_two_cosets`' exact form (`Floors/Challenge.lean` l. 147–151, read). Nothing beyond the sentence: the clause "and its traces are graded accordingly" with (1.3) is left to `ra_002a_trace_grading`, the remark l. 49–52 is prose, l. 36–38's covering prose is outside.
- **The trap.** Hypotheses: `hp` ← l. 36 (restated at l. 730, «Let $p \ge 1$ be a squarefree integer»); `hp1` ← l. 43. Nothing else: no irrationality of √p, no membership of w_p, no non-square condition, no coset equality. `Squarefree 0` is false in ℕ, so p ≥ 1 rides with `hp`. The hard step (√p irrational for squarefree p > 1) stays in the proof.
- **Sign convention.** The page's group is PSL (l. 26–27; l. 1174, w₁ "∈ PSL(2, ℤ)"). The statement lives in SL(2, ℝ); −I ∈ Γ0(p) for every p, so Γ0(p), w_pΓ0(p) and the generated group are closed under g ↦ −g and are the full preimages of the page's PSL objects; the SL union is the PSL union; matrix disjointness is PSL disjointness (a shared class ±h = w_ph′ gives h = w_p(±h′) with ±h′ ∈ Γ0(p)); my check counts both readings, 0 and 0. det w_p = 1 exactly, so every w_ph lies in the quantified SL(2, ℝ). Neither stronger nor weaker than the page.
- **The companion at p = 1** (`ra_002b_ce_level_one`): `Squarefree (1 : ℕ)` answers the page's admitted range (l. 730; Prop 4.1 l. 1168, «Let $p \ge 1$ be squarefree. The first rung of»); the coincidence Γ0(1) = w₁Γ0(1) answers l. 1174's printed membership of w₁ = S and "the coset is the whole group"; ¬ disjointness answers why l. 43 says «For $p > 1$». The left coset is this sentence's own coset, and the spec names openly that l. 1174's coset is the Fricke coset Γ0(1)w₁ (l. 739), left to `Floors`. At p = 1 both cosets are Γ0(1); the companion says nothing beyond the page. Form judged the paper's. A note, not a drift (the first V₁ made the same suggestion): the corrected (3.7) at l. 777 now prints w₁ = S "∈ PSL(2, ℤ)" as a display, which the docstring could cite beside l. 1174.
- **Locus, line by line** (corrected source `4d107d33`): l. 36 → «for squarefree $p$ the Hecke congruence subgroup» `1`; (1.2) l. 40 (w_p) and l. 41 (Γ0(p)⁺), l. 39 blank; the sentence l. 43–44 → «For $p > 1$ the group $\Gamma_0(p)^{+}$ is the disjoint union» `1`, l. 43; (1.3) l. 46–47; remark l. 49–52; §3.1 l. 730 → «Let $p \ge 1$ be a squarefree integer» `1`, (3.1) l. 733, (3.2) l. 737, Fricke coset l. 739; Prop 4.1 l. 1168–1176, "the coset is the whole group" `1`, l. 1174; §5.1 l. 1423 → «For a floor at level $p > 1$ the decomposition» `1`; l. 2868. All right. pdf: page 2 carries «For p > 1 the group … is the disjoint union», page 30 carries "the coset is the whole group" (read through `pdftotext -layout -f 2 -l 2` and `-f 30 -l 30` to stdout; no page dump written by this seat).

### Definitions (one line each)

- `gamma0R` — body byte-identical to `Floors/Challenge.lean` l. 46–47 (`diff` against spec l. 49–50, exit 0); **the paper's object**: the Hecke congruence subgroup of level p (l. 36, l. 730–731), mathlib's `CongruenceSubgroup.Gamma0 p` cast entrywise into SL(2, ℝ) and nothing else; it says nothing about w_p.
- `wMat` — byte-identical to l. 53–54 (`diff` against spec l. 55–56, exit 0); **the paper's object**: (1/√p)[[0, −1], [p, 0]] of (1.2) l. 40 and (3.1) l. 733 letter for letter; at p = 1 it is S, as l. 1174 and (3.7) l. 777 now print; it encodes no irrationality and no coset fact.
- `gamma0Plus` — byte-identical to l. 60–61 (`diff` against spec l. 61–62, exit 0); **the paper's object**: the GENERATED group ⟨Γ0(p), w_p⟩ of (1.2) l. 41 and (3.2) l. 737, by `Subgroup.closure`; not the coset union, which is the theorem's content.

### Drift, CC, names

- **Drift:** none.
- **CC:** none; the corrected printed sentence is true at every squarefree p > 1 and not vacuous.
- **Mathlib names:** the verdict turns on no name; §4 unchanged by M-2 (inside §2–§5, byte for byte).
- **Print-only claims:** the spec makes none; the one grep it carries is re-run above (8).

### Notes for the dispatching hand

- **Missing frozen copy (still):** `atlas-lean/editions/` holds `B1-PUB-served-source-4467dd95.md` alone (2026-11-24T13:07:01Z); this seat read the corrected edition on the live path by digest, twice, equal. A frozen `B1-PUB-served-source-4d107d33.md` is the dispatching hand's to place.
- **The page dump:** this seat wrote none. `pdftotext -layout <pdf> -` piped to `shasum -a 256` reads `548b01158ec5babf876ecac40413b8895072dcfeb3cd35a93bb20d8c76ecb384`, equal to the first V₁'s render `scratch/V1/pdf.txt`.

### Working files (scratch, out of the commit)

- `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/CorrectedCosets/scratch/V1-2/levelcheck.py` (sha256 `55ce50e2163ae61f5e2458c8b73239c182c03b33967537722b154f6cebc4b670`) → `levelcheck.out` (sha256 `9424146e1004e0c5ce2b2f32bc3c9ee986609f4ce67524f9c9a142f4e1a5c98d`) — the exact level check, written independently of M's and V₁'s.
- `…/scratch/V1-2/section.md` — the draft of this section, before its clock was filled.
