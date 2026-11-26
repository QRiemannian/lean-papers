# V₂ — statement fidelity, unit RootAtlas.CorrectedCosets (leg RA-002b-ce)

edition_read: 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 · pdf cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a · 2026-11-24T13:15:31Z

*(opened 2026-11-24T13:15:31Z; brief SEAT-V2.md sha256 d8ee04d46a09a1f706c62818a105e53af5884bfd375c3570af21eca1ac6b1a54, checked at 2026-11-24T13:15:25Z)*

## Reads, in order (clocks from `date -u`)
- 13:15:25Z — brief digest `d8ee04d4…1a54` equal to the dispatch prompt's prefix. Source `4d107d33…6ea741` (4068 lines by `wc -l`) and pdf `cd949595…f29a` (102 pages by `pdfinfo`) equal to the brief's; re-read 13:17:48Z, unchanged.
- 13:15:31Z — `Solution.lean` does not exist (`ls`: BUILD-LOG.md, Challenge.lean, comparator.json, formalization.yaml); nothing opened under that name. Verdict-token count on `Challenge.lean` · `formalization.yaml` · `BUILD-LOG.md`: `0` · `0` · `0`.
- 13:15:3xZ — the served passage first: `sed -n '26,52p'`, `sed -n '1160,1180p'` (Prop 4.1), `sed -n '725,760p'` (§3.1), all on `B1-PUB.md` at `4d107d33`. Then the spec by `awk '/^V1:/{exit} {print}'`, then the unit summary by `awk '/^## M-2 repair/{exit} {print}'` (13:15:46Z), then the Lean. `specs/_V1-RA-CorrectedCosets.md` not opened.
- Served pdf: page 2 prints «For 𝑝 > 1 the group Γ0 (𝑝)+ is the disjoint union of the two cosets …» (render l. 45); page 30 prints the p = 1 sentence of Prop 4.1 («∈ PSL(2, ℤ) by (3.7), the coset is the whole group», render l. 1336). Render: `scratch/V2/pdf.txt`, a render of the served pdf (sha256 `cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a`), rebuilt by `pdftotext -layout https://qriemannian.ai/pdfs/root-atlas-modular-neighborhood.pdf …/units/CorrectedCosets/scratch/V2/pdf.txt`; it stays out of the commit.
- Against the edition served before (`B1-PUB-served-source-4467dd95.md`, sha256 `4467dd95…a1dc5` by `shasum`): `diff` of l. 1–80 is one hunk, `43c43`, "The group …" → "For $p > 1$ the group …" — the spec's account holds.
- Spec quotes at the unchanged digest `4d107d33` (`/usr/bin/grep -n -F`): "For $p > 1$ the group $\Gamma_0(p)^{+}$ is the disjoint union" → l. 43; "the coset is the whole group" → l. 1174; "Let $p \ge 1$ be a squarefree integer" → l. 730; "For a floor at level $p > 1$ the decomposition" → l. 1423. No print moved.
- The spec's "not specced here" echoes (§6) carry their grep: `/usr/bin/grep -rn -F 'sqcup w_'` under the roots `Orchestrator/Papers/B1/` and `atlas-lean/editions/` → 8 hits (B1-FULL.md:1399, section-5.md:40, B1-PUB.md:1424 and :2868, arxiv tree root-atlas.tex:2304 and :4372, the old served source :1419 and :2837) — the spec's count; none is this leg's sentence.

**Verdict text that reached me (recorded per the brief).** (a) ≈13:15:40Z, reading the brief-named neighbour `specs/RA-002b.md` whole by `cat`: its last line is the Floors unit's V₁ line for leg RA-002b (`V1-CC`, 2026-11-23, agreeing that "disjoint" is false at p = 1 under the earlier edition). It is not this unit's spec-fidelity readers' text; it came BEFORE my judgment formed, and it concerns the old sentence, not the corrected one. (b) The Floors `Challenge.lean` module header (l. 14, l. 21) names the Floors legs as "signed `V1-GREEN`" and RA-002b as `V1-CC` — the neighbour's own record, seen before judgment. No text of `_V1-RA-CorrectedCosets.md` and no `V1:` line of `RA-002b-ce.md` reached me.

## mathlib at the pin (read myself)
`lean-papers/.lake/packages/mathlib` at `db584cd6d46c92f209a44c0f1c829460d327499d` (`git rev-parse HEAD`, equal to `lake-manifest.json`):
- `CongruenceSubgroup.Gamma0` (`CongruenceSubgroups.lean`, `variable (N : ℕ)` l. 27; def l. 79): carrier `{ g | (g 1 0 : ZMod N) = 0 }` in `SL(2, ℤ)` — integer matrices of determinant 1 whose lower-left entry is ≡ 0 mod N: the Hecke congruence subgroup of level N, nothing added, nothing dropped.
- `Matrix.SpecialLinearGroup.map` (`SpecialLinearGroup.lean` l. 225): `⟨f.mapMatrix ↑ₘg, _⟩` — entrywise application of the ring hom; with `Int.castRingHom ℝ` it is the entrywise cast ℤ → ℝ, injective. So `gamma0R p` is exactly the set of real matrices with integer entries, det 1, lower-left ≡ 0 mod p.

## Per-definition table

| definition | body vs `Floors/Challenge.lean` | the paper's object? | reading |
|---|---|---|---|
| `gamma0R` (l. 39–40) | `diff` of l. 39–40 vs Floors l. 46–47: empty, exit 0 (13:15:53Z) | **yes** — "the Hecke congruence subgroup $\Gamma_0(p)$" (l. 36; l. 730–731), cast entrywise into SL(2, ℝ). Contains −I (lower-left 0), so it is the full preimage of the paper's PSL Γ0(p). Says nothing about w_p; hands the theorem neither half. | **V2-GREEN** |
| `wMat` (l. 45–46) | `diff` of l. 45–46 vs Floors l. 53–54: empty, exit 0 | **yes** — `(Real.sqrt p)⁻¹ • !![0, -1; (p : ℝ), 0]` is (1.2) l. 40 / (3.1) l. 733, (1/√p)·[[0, −1], [p, 0]], letter for letter (`!![a, b; c, d]` is rows [[a, b], [c, d]]). det = 1 and w_p² = −I exactly at p = 1, 2, 3 (`v2checks.out`). At p = 1 it is S = [[0, −1], [1, 0]], which the corrected edition itself prints at (3.7) l. 777 and l. 1174. Encodes no coset fact and no irrationality. | **V2-GREEN** |
| `gamma0Plus` (l. 51–52) | `diff` of l. 51–52 vs Floors l. 60–61: empty, exit 0 | **yes** — `Subgroup.closure` of Γ0(p) together with the elements whose matrix is w_p: the GENERATED group ⟨Γ0(p), w_p⟩ of (1.2) l. 41 / (3.2) l. 737, not the coset union (the union is the theorem's first half, so it is not handed over by definition). For p ≥ 1 the set `{g | ↑g = wMat p}` is non-empty (det wMat p = 1), so w_p really enters; closure brings in w_p² = −I and −w_p, so the SL object is the full preimage of the paper's PSL Γ0(p)⁺. | **V2-GREEN** |

Statement text against the spec: the two theorem blocks (`theorem … sorry`, 16 lines) extracted from `Challenge.lean` and from the spec's §5 (read by the `awk` cut) are byte-identical (`diff` exit 0, `scratch/V2/spec-theorems.txt` vs `challenge-theorems.txt`); the three definition blocks likewise (`diff -B` exit 0; the one difference without `-B` is a trailing blank line of my extraction). Docstrings: the theorem docstrings add the leg id, the locus and the pdf prefix after the spec's text — no statement change.

## Per-theorem table

| theorem | printed words | Lean | reading | verdict |
|---|---|---|---|---|
| `ra_002b_ce_disjoint_union (p : ℕ) (hp : Squarefree p) (hp1 : 1 < p)` | l. 36 "for squarefree $p$" (the standing scope of (1.2) and the sentence; l. 730 restates it); l. 43–44 "For $p > 1$ the group $\Gamma_0(p)^{+}$ is the disjoint union of the two cosets $\Gamma_0(p)$ and $w_p\,\Gamma_0(p)$" | (union) `∀ g : SL(2, ℝ), g ∈ gamma0Plus p ↔ g ∈ gamma0R p ∨ ∃ h ∈ gamma0R p, ↑g = wMat p * ↑h` ∧ (disjoint) `∀ h ∈ gamma0R p, ∀ h' ∈ gamma0R p, ↑h ≠ wMat p * ↑h'` | **Hypotheses** = exactly the two printed conditions; no hypothesis on √p, on w_p's membership, on non-squareness, or on the coset structure — the trap is clear: the union step (w_p normalises Γ0(p), w_p² = −I) and the disjointness step (irrationality of √p) both stay inside the proof. **The sentence whole**: "disjoint union of the two cosets" = union (every element of Γ0(p)⁺ in one of the two sets, and each set inside Γ0(p)⁺ — the iff over all of SL(2, ℝ), which loses nothing because every w_p·h has det 1) AND disjointness; one `hp1` governs both halves, as "For $p > 1$" governs the sentence. The coset is the LEFT coset w_p·h, as printed "$w_p\,\Gamma_0(p)$". **Sign convention**: −I ∈ Γ0(p), so every set is closed under g ↦ −g and is the full preimage of the paper's PSL(2, ℝ) object; the SL union is the PSL union, and matrix disjointness ⇔ PSL disjointness (a shared class ±h = w_p h′ gives the matrix equality h = w_p(±h′) with ±h′ ∈ Γ0(p); the converse is immediate). Neither stronger nor weaker than the page. **Wrong-object test**: Γ0(p) is mathlib's Hecke subgroup; w_p is the printed matrix; Γ0(p)⁺ is generated, not secretly the union; disjointness is read on `Matrix (Fin 2) (Fin 2) ℝ` with `gamma0R p` non-empty (it contains 1), so it is not vacuous — at p = 1 the same clause is false, which shows it carries content; no coercion relocates the cosets (h ↦ ↑h is the SL → Matrix coe, injective). Nothing the sentence does not say: the trace grading (1.3) is left to `Floors`, as the spec §6 says. | **V2-GREEN** |
| `ra_002b_ce_level_one` | l. 43 "For $p > 1$" (the exclusion); l. 730 "Let $p \ge 1$ be a squarefree integer" and Prop 4.1 l. 1168 "Let $p \ge 1$ be squarefree" with "the degenerate level $p = 1$" (l. 1173) — 1 counted as squarefree by the page; l. 1174 "$w_1 = \left(\begin{smallmatrix}0&-1\\1&0\end{smallmatrix}\right) \in \mathrm{PSL}(2,\mathbb Z)$ by (3.7), the coset is the whole group"; (3.7) l. 777 "$w_1 = \begin{pmatrix} 0 & -1 \\ 1 & 0\end{pmatrix} \in \mathrm{PSL}(2,\mathbb Z)$" | `Squarefree (1 : ℕ)` ∧ `∀ g : SL(2, ℝ), g ∈ gamma0R 1 ↔ ∃ h ∈ gamma0R 1, ↑g = wMat 1 * ↑h` ∧ `¬ ∀ h ∈ gamma0R 1, ∀ h' ∈ gamma0R 1, ↑h ≠ wMat 1 * ↑h'` | Clause 1 answers the page's own use of 1 as a squarefree level (l. 730, l. 1168, l. 1173). Clause 2 answers l. 1174: the page there says "the coset" of Prop 4.1, the Fricke coset Γ0(p)w_p (l. 739, right coset), while the clause states the LEFT coset w₁Γ0(1) of this sentence; both are Γ0(1) because the page prints w₁ ∈ PSL(2, ℤ) at l. 1174 and (3.7), so the left form is a direct consequence of printed words, claims nothing the page does not, and is the form the corrected sentence's exclusion is about. Clause 3 answers "For $p > 1$": the disjointness of the sentence fails at the one squarefree value the correction excludes (h = S, h′ = I). True for the page's reason (w₁ = S has integer entries), not by a definitional accident. No new claim of the paper, as its docstring says. | **V2-GREEN** |

## Level reading
Exact script `scratch/V2/v2checks.py` (sympy, exact; sha256 `7d0ddf19…cefbf`) → `v2checks.out` (sha256 `5f076bfa5dc9691383e0a4f84b6b3b36ada4e6d2b915f796e0be4567be2477a8`), run 2026-11-24T13:17:17Z–13:17:21Z, `python3 -I`, exit 0.
- **p = 2 (the smallest admissible value under the corrected sentence: squarefree p > 1) — holds.** wMat 2 = [[0, −√2/2], [√2, 0]], det 1, w₂² = −I; −I ∈ Γ0(2). For h = [[a, b], [2c, d]]: w₂hw₂⁻¹ = [[d, −c], [−2b, a]] ∈ Γ0(2) (union closes; closure test on 24×24 products of union elements: 0 outside the union); w₂h = [[−√2c, −√2d/2], [√2a, √2b]], integral only if a = b = 0, which det h = ad − 2bc = 1 forbids — disjoint. Sample of Γ0(2) with entries in [−3, 3]: 38 elements, 0 of them of the form w₂h′ with h′ ∈ Γ0(2). (Same at p = 3: 30 elements, 0; closure 0 outside.)
- **p = 1 (the value the correction excludes) — the sentence's disjointness fails, as the companion states.** wMat 1 = [[0, −1], [1, 0]] = S, det 1, S ∈ Γ0(1); S = w₁·I lies in both sets (h = S, h′ = I); all 116 of 116 sampled elements of Γ0(1) are w₁h′ with h′ ∈ Γ0(1), and w₁h ∈ Γ0(1) for all 116 sampled h — the two cosets coincide. The union clause still holds at p = 1 (closure test: 0 outside), which is `Floors`' `ra_002a_two_cosets`, not restated here.

## Drift
None. No theorem and no definition drifts from the corrected page; no clause is false or vacuous (no `V2-CC`).

## Notes for the dispatching hand
- **Missing frozen copy:** no frozen copy of the corrected edition (`4d107d33…6ea741`) exists under `atlas-lean/editions/` (listing 2026-11-24T13:15:25Z: `B1-PUB-served-source-4467dd95.md` only); this seat read the live path `Orchestrator/Papers/B1/draft/B1-PUB.md` by digest, twice equal. A frozen `B1-PUB-served-source-4d107d33.md` is the dispatching hand's to place.
- The corrected edition also prints w₁ = S at (3.7) l. 777 and l. 1174 (the Floors header's RC-02 concerned the print "w₁ = id"); noted for whoever re-reads `ra_035_order_level_one`'s `count_held: RC-02` against this edition — outside this unit.
- The theorem docstrings name the leg id, not the spec path; the module header and each definition docstring name `specs/RA-002b-ce.md`. No verdict token in any of the unit's files (count 0 · 0 · 0).
- Brief vs header: no mismatch — every unit, module, file and digest the body names is the header's or the dispatch prompt's.

## Signature
V2-GREEN for both theorems (`ra_002b_ce_disjoint_union`, `ra_002b_ce_level_one`) and the three definitions (`gamma0R`, `wMat`, `gamma0Plus`). `shasum -a 256 lean-papers/RootAtlas/CorrectedCosets/Challenge.lean` at 2026-11-24T13:18:46Z → `9b5582298d8a427a2fddd84140026a2beeaff28f8725da0bb23d40645d332b77`, equal to `statement_sha256_draft:`. Signature block appended to `formalization.yaml` after `statement_sha256_draft:`:
```
statement_sha256: "9b5582298d8a427a2fddd84140026a2beeaff28f8725da0bb23d40645d332b77"
v2_signed: "2026-11-24T13:18:46Z"
```

## Scan
The brief's self-scan, 2026-11-24T13:18:51Z (exit 1 = clean):
```
<repo>/specs/_V2-RA-CorrectedCosets.md:0
<repo>/RootAtlas/CorrectedCosets/formalization.yaml:0
<repo>/specs/RA-002b-ce.md:0
grep exit 1
```

## Files written
- `lean-papers/specs/_V2-RA-CorrectedCosets.md` (this file)
- `lean-papers/RootAtlas/CorrectedCosets/formalization.yaml` — two lines appended after `statement_sha256_draft:` (`statement_sha256`, `v2_signed`)
- `lean-papers/specs/RA-002b-ce.md` — the `V2:` line appended as its last line; nothing written above it
- scratch, out of the commit: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/CorrectedCosets/scratch/V2/` — `v2checks.py`, `v2checks.out`, `pdf.txt` (render of the served pdf), `spec-theorems.txt`, `challenge-theorems.txt`, `spec-defs.txt`, `challenge-defs.txt`
- Nothing of the unit `Floors` touched; no git; no web.
