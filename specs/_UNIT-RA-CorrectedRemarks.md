# Unit RootAtlas.CorrectedRemarks — M summary (three legs: sentences the corrected edition added to Remark 5.4, Remark 5.7 and §7)

- unit: `RootAtlas/CorrectedRemarks`, namespace `RootAtlas.CorrectedRemarks`, targets `RootAtlas.CorrectedRemarks.Challenge` / `.Solution`
- paper: *The Root Atlas of the Modular Neighborhood*, the corrected edition
- seat brief: `atlas-lean/units/CorrectedRemarks/SEAT-M.md` (sha256 `9ff02e431feb482f…`, checked by the dispatching hand)
- summary_clock: 2026-11-24T13:13:25Z

## Source digests (two readings)

| reading | clock | `B1-PUB.md` (corrected source, live path) | served pdf |
|---|---|---|---|
| first | 2026-11-24T13:01:14Z | `4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741` | `cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a` |
| second (before the return) | 2026-11-24T13:12:24Z | `4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741` | `cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a` |

Both equal the brief's. The comparison edition `atlas-lean/editions/B1-PUB-served-source-4467dd95.md` read `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` at 13:07:51Z.

**Missing frozen copy (note for the dispatching hand, the sitting-104 rule):** `atlas-lean/editions/` holds only `B1-PUB-served-source-4467dd95.md` (listing at 2026-11-24T13:12:24Z). No frozen copy of the corrected edition `4d107d33…` exists; these specs read the live path by digest. A frozen copy `B1-PUB-served-source-4d107d33.md` would let V₁ and V₂ read the same bytes after the live file moves.

**Page dump:** `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/CorrectedRemarks/scratch/M/pdf.txt` is a render of the served pdf (sha256 `cd949595…`), rebuilt by `pdftotext -layout qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf <scratch>/M/pdf.txt`; it stays out of the commit. Physical pages read: 38 (Remark 5.4), 41 (Remark 5.7), 63 (the §7 sentence).

## Legs

| leg | spec | state | theorems | grade · route · beyond |
|---|---|---|---|---|
| RA-046-rem-ce | `specs/RA-046-rem-ce.md` | SPEC-DRAFT 2026-11-24T13:10:33Z · V1-DRIFT 13:22:28Z · SPEC-REPAIRED 13:25:50Z (M-2) | `ra_046_rem_ce_int_side_ge_three` · `ra_046_rem_ce_p2_reals` · `ra_046_rem_ce_parity_margin` · `ra_046_rem_ce_p3_real` | A-local · printed · false |
| RA-050a-attr-ce | `specs/RA-050a-attr-ce.md` | SPEC-DRAFT 2026-11-24T13:11:49Z | `ra_050a_attr_ce_constant_words` · `ra_050a_attr_ce_elliptic_S` | A-local · printed · false |
| RA-085a-exact-ce | `specs/RA-085a-exact-ce.md` | SPEC-DRAFT 2026-11-24T13:07:35Z | `ra_085a_exact_ce_four_phi` | A-local · printed · false |

No split. No CC-CANDIDATE: every added clause is true and none is vacuous (checks below). Seven theorems in all.

## Why each form is the sentence's

- **RA-046-rem-ce — four theorems, each one kind.** The remark's own point is that one comparison is settled by size and the other by an obstruction, so the statements keep size (reals) and trace sets apart:
  - trace sets (Θ(Γ0(2)), the integer side at p = 2, up to sign): `ra_046_rem_ce_int_side_ge_three` — "every integer trace above 2 is at least 3" (l. 1521), true by integrality alone, no parity; `ra_046_rem_ce_parity_margin` — every trace of Γ0(2) above 2 is at least 4 (`∀ t ∈ Θ(Γ0(2)), 2 < t → 4 ≤ t`), the bound the parity certifies: the trace-set content of "only widens the rung's margin … to 4 − 2√2" (l. 1522–1524), the margin read as certified at both ends of the sentence; that 4 is realized is Step 1's (5.10), l. 1494, and is not stated (repaired at M-2 from `IsLeast … 4`, V₁ 13:22:28Z).
  - reals: `ra_046_rem_ce_p2_reals` — 2√2 < 3, 0 < 3 − 2√2, 3 − 2√2 < 4 − 2√2 ("3 > 2√2", the size margin, the widening); `ra_046_rem_ce_p3_real` — 3 < 2√3 (l. 1525).
  - "the integer side" is Γ0(2) (mathlib `CongruenceSubgroup.Gamma0 2`, mapped into SL(2,ℝ) as the signed `ra_043b_fricke_grading` maps it), the integer coset of G(4) = Γ0(2)⁺ (Step 1, l. 1493); "the rung" is the value 2√2, the second rung of the Fricke coset ((4.1) l. 1155–1157, (5.12) l. 1508–1510). Clauses unchanged from the served edition — the parity itself (Lemma 5.2(b)) and "the trace 3 is excluded by (5.11)" — are RA-045's and are named, not re-specced.
- **RA-050a-attr-ce — two theorems, one per attribution.** `ra_050a_attr_ce_constant_words`: the set of traces of `word (List.replicate k a)`, a ∈ {1, 4}, 1 ≤ k ≤ 12, equals {2, −2} — the sign-distinguished "±2" exactly (⊆: each is ±2; ⊇: both signs occur) — and each such word is parabolic (|tr| = 2, ≠ ±1, the trichotomy l. 1159–1160). `ra_050a_attr_ce_elliptic_S`: |tr S| < 2, S ≠ ±1 — the added word "elliptic" of "0, the trace of the elliptic S" (l. 1645); the value tr S = 0 is the neighbour's and is not restated. k is read at the census depth (l. 1643, "at that depth" l. 1647).
- **RA-085a-exact-ce — one theorem.** `ra_085a_exact_ce_four_phi`: 4φ has a representation x + yφ (x, y ∈ ℤ) and every such representation has x + yψ = 2 − 2√5. The existence conjunct keeps the clause from holding vacuously; the decimal, |t^σ| > 2 and "L totally real" stay `ra_085a_four_phi`'s.

## RA-046-rem-ce: which clauses are about reals, which about trace sets

| clause (corrected l.) | kind | group / coset |
|---|---|---|
| every integer trace above 2 is at least 3 (1521) | trace set | Θ(Γ0(2)), up to sign — the integer coset of Γ0(2)⁺ |
| 3 > 2√2 (1521) | real | — (2√2 = the second rung's value at p = 2) |
| the rung's margin from 3 − 2√2 (1523) | real | — |
| only widens … to 4 − 2√2 (1522–1524) | trace set (every trace of Γ0(2) above 2 is at least 4 — a bound; the realization of 4 is Step 1's (5.10), l. 1494) + real (3 − 2√2 < 4 − 2√2) | Θ(Γ0(2)), up to sign |
| an obstruction is needed, since 3 < 2√3 (1525) | real | — (2√3 = the second rung's value at p = 3) |
| Γ0(2) realizes no odd trace whatever (1522) | trace set | Θ(Γ0(2)) — RA-045, named |
| the trace 3 is excluded by (5.11) alone (1526) | trace set | Θ(Γ0(3)) — RA-045, named |
| 1.1716… (5.14); the smaller margin 4 − 2√3 (1524, 1526–1527) | real | — `ra_046_rem54_margins`, signed |

## Restated definitions, defining loci, byte-identity

| definition | neighbour body | defining locus, corrected source | paper's object or a neighbour that makes the theorem easier |
|---|---|---|---|
| `realizedTraceSet` | `RootAtlas/EvenStages/Challenge.lean` l. 50–52 | §1.5 l. 282–284 (traces up to sign; Θ(G) the set of realized traces) | the paper's Θ, up to sign as the page defines it |
| `RMat` | `RootAtlas/Golden/Challenge.lean` l. 47 | (5.2) l. 1416–1420 | the ambient real 2 × 2 matrices; no content |
| `S` | Golden l. 50 | (5.2) l. 1418 | the paper's S |
| `T` | Golden l. 53 | (5.2) l. 1419 with λ₅ = φ, (5.15) l. 1540 | the paper's T at q = 5 |
| `R` | Golden l. 56 | (5.16) l. 1548, "R = TS" | the paper's R |
| `word` | Golden l. 69 | (5.17) l. 1552; cyclic word l. 1554–1555 | the paper's W, unnormalized (the sign of its trace is the product's, as printed) |

The `open scoped goldenRatio MatrixGroups UpperHalfPlane` line is carried as Golden writes it (Golden l. 42). No name collides (`realizedTraceSet` vs `RMat`/`S`/`T`/`R`/`word`); `G5R`, `IsWord`, `heckeGroup`, the Types are not restated (no statement needs them). Γ0(2) is mathlib's `CongruenceSubgroup.Gamma0`.

`diff` of each body in the probe file (`…/units/CorrectedRemarks/scratch/M/probe.lean`, sha256 `8fe51a70…`) against the neighbour's line(s), run 2026-11-24T13:12:11Z — each prints nothing and exits 0:

```
--- realizedTraceSet
exit 0
--- abbrev RMat (Golden l. 47)
exit 0
--- noncomputable def S  (Golden l. 50)
exit 0
--- noncomputable def T  (Golden l. 53)
exit 0
--- noncomputable def R  (Golden l. 56)
exit 0
--- noncomputable def word (Golden l. 69)
exit 0
--- open scoped (Golden l. 42)
exit 0
```

## Sign convention per clause, and why it is the page's

- RA-046-rem-ce, the two trace-set clauses: **up to sign**, through `realizedTraceSet` — "Traces are taken up to sign throughout" (l. 282); Remark 5.4 is not a census count (the one sign-distinguished exception, l. 282–283). "above 2" is `2 < t` on the symmetric set, the neighbour's `IsSystolicTrace` convention. The real clauses carry no sign.
- RA-050a-attr-ce, the ±2 attribution: **sign-distinguished** — Remark 5.7 is the census convention ("sign-distinguished, with the five rotation traces … the convention of" Remark 5.7, l. 1635–1636); stated as the set {2, −2} of signed matrix traces of the named words, both signs listed. "parabolic" / "elliptic": on |tr| and ±1, sign-free.
- RA-085a-exact-ce: **the printed sign** t = +4φ; t^σ is σ of that number (σ additive, so the PSL sign would flip both sides together). Not a trace-set statement.

## Mathlib names not found at the pin

- `List.replicate` — NOT FOUND by the classifier because it is Lean core, not mathlib: `Init/Data/List/Basic.lean:706` of the `v4.33.0` toolchain. Present at the pin; no development needed.

One FOUND line with its namespace: `CongruenceSubgroup.Gamma0	FOUND CongruenceSubgroup Mathlib/NumberTheory/ModularForms/CongruenceSubgroups.lean:79`.

## Declarations each leg targets (classifier run 2026-11-24T13:06:16Z, `…/scratch/M/names.out`)

- RA-046-rem-ce: `CongruenceSubgroup.Gamma0`, `CongruenceSubgroup.Gamma0_mem`, `Matrix.SpecialLinearGroup.map`, `Subgroup.map`, `Subgroup.mem_map`, `Int.castRingHom`, `Matrix.trace`, `Matrix.trace_fin_two`, `Matrix.det_fin_two_of`, `IsLeast`, `Real.sqrt`, `Real.lt_sqrt`, `Real.sqrt_lt'` — all FOUND. (Since the M-2 repair `IsLeast` is no longer used by any statement of this leg; `Matrix.det_fin_two_of` targets (5.10), which no statement of this leg now carries — both kept as the first classifier run's record.)
- RA-050a-attr-ce: `Real.goldenRatio`, `Matrix.trace`, `Matrix.trace_fin_two`, `List.prod_replicate`, `Finset.Icc` — FOUND; `List.replicate` — core (above).
- RA-085a-exact-ce: `Real.goldenRatio`, `Real.goldenConj`, `Real.goldenRatio_irrational`, `Real.sqrt` — all FOUND.

## Standing line on the level, per leg

- RA-046-rem-ce: not quantified over the level (the named primes p = 2 and p = 3).
- RA-050a-attr-ce: **smallest level: k = 1 — holds.** Range read from the page: 1 ≤ k ≤ 12 (syllable count k ≥ 1, (5.17); census depth ≤ 12, l. 1643). Exact check over ℤ[φ] (`…/scratch/M/checks.py`, `checks.out`, 2026-11-24T13:05:30Z): k = 1 — tr word[1] = tr word[4] = −2, both ≠ ±1; k = 2 — both +2, ≠ ±1; every k = 1, …, 24 — tr = 2·(−1)^k for both families, parabolic; the trace set over 1 ≤ k ≤ 12 is {2, −2}.
- RA-085a-exact-ce: not quantified over the level.

## Probe

`probe: 0 · none (seven warnings, each "declaration uses sorry", one per theorem) · 2026-11-24T13:08:55Z–13:09:21Z`; `maximum resident set size` 4940021760 (bytes), `peak memory footprint` 136502824. Run through `tools/waitlean.sh` (no wait logged; `pgrep -f 'check[.]sh'` and `pgrep -f 'k-run[.]sh'` printed nothing at 13:08:30Z and 13:08:55Z), then `/usr/bin/time -l lake env lean …/scratch/M/probe.lean`, 25.83 s real. Each spec's §5 text is the probe's text byte for byte (substring check, 2026-11-24T13:12Z: True for all three). Line checks: each spec `0 Lean line(s) over 100 code points`.

Repair probe (M-2, RA-046-rem-ce only): `…/units/CorrectedRemarks/scratch/M-2/probe.lean` = the first probe with only `ra_046_rem_ce_parity_margin` replaced (`diff` against `scratch/M/probe.lean`: lines 46–50 only). `probe: 0 · none (seven warnings, each "declaration uses sorry", one per theorem) · 2026-11-24T13:24:51Z–13:24:55Z`; `maximum resident set size` 5640355840 (bytes), `peak memory footprint` 136568432; through `tools/waitlean.sh` (`scratch/M-2/waits.log`: 13:24:36Z "waiting on lean:33610 lake:33580", 13:24:51Z "clear"; `pgrep -f 'check[.]sh'` and `pgrep -f 'k-run[.]sh'` printed nothing at 13:24:33Z), 3.53 s real. RA-046-rem-ce's §5 Lean blocks are substrings of the M-2 probe (2026-11-24T13:25:45Z: True, True); line check `0 Lean line(s) over 100 code points`.

## Print-only greps

`/usr/bin/grep -rn -F '<token>' Orchestrator/Papers/B1/ Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/editions/`, run 2026-11-24T13:12:18Z, binary `/usr/bin/grep`:

- "Two computations reached this" (RA-085a-exact-ce §6): 4 hits — the corrected source l. 2607, the served edition l. 2576, `section-7.md` l. 385, `B1-FULL.md` l. 2538 — prose in every copy, carried by nothing formal.
- "neither case generalises to the other for free" (RA-046-rem-ce §6): 5 hits — corrected source l. 1528, served edition l. 1521, `B1-FULL.md` l. 1501, `section-5.md` l. 142, `arxiv/out/root-atlas/tree/root-atlas.tex` l. 2437.
- "a single sentence covering both cases" (RA-046-rem-ce §6): 4 hits — corrected source l. 1520, served edition l. 1515, `B1-FULL.md` l. 1495, `section-5.md` l. 136.
- "One comparison is settled by size" (RA-046-rem-ce §6): 1 hit — the corrected source l. 1527 only; the print is its only record in these roots.
- "states why no census could show it" (RA-050a-attr-ce §6): 2 hits — corrected source l. 1649, `arxiv/out/root-atlas/tree/root-atlas.tex` l. 2597.

(Side note for the dispatching hand: `section-5.md` and `B1-FULL.md` under `Papers/B1/draft/` still carry the served edition's wording of Remark 5.4 — "not the same obstruction at the two primes" — while `B1-PUB.md` and the arxiv tree carry the corrected one. Not this unit's to change.)

## The one thing V₁ should look hardest at, per leg

- **RA-046-rem-ce:** the first draft's `ra_046_rem_ce_parity_margin` read "only widens the rung's margin … to 4 − 2√2" as the actual margin — `IsLeast {t | 2 < t ∧ t ∈ Θ(Γ0(2))} 4`, which includes that 4 is realized ((5.10), Step 1) — rather than the bare bound "every trace of Γ0(2) above 2 is ≥ 4" (the `lowerBounds` half). V₁ ruled for the bound (13:22:28Z: the widening is the parity's, and a parity certifies the bound only; the from-end 3 − 2√2 is itself a certified margin). The M-2 repair states the bound; at the next read, look at whether the docstring and §3 now say what the parity certifies and no more.
- **RA-050a-attr-ce:** the set form `{traces of (1^k), (4^k), 1 ≤ k ≤ 12} = {2, −2}` against two alternatives — the per-k sign tr = 2·(−1)^k (true in Golden's model, recorded, not printed, so not stated) and an exclusivity reading (only the constant words have trace ±2; true, not read in). Also whether `ra_050a_attr_ce_elliptic_S` belongs to the row (it states the same sentence's other added word).
- **RA-085a-exact-ce:** that `x + yψ` over ℤ-coordinates is the page's "trace read at the second real place of K" (l. 2587), and that the added existence conjunct is non-vacuity rather than new content.

## Scan

Self-scan of the four written files (the brief's command, run 2026-11-24T13:13:25Z; a clean scan exits 1):

```
<repo>/specs/RA-046-rem-ce.md:0
<repo>/specs/RA-050a-attr-ce.md:0
<repo>/specs/RA-085a-exact-ce.md:0
<repo>/specs/_UNIT-RA-CorrectedRemarks.md:0
```

## Files written

- `lean-papers/specs/RA-046-rem-ce.md`
- `lean-papers/specs/RA-050a-attr-ce.md`
- `lean-papers/specs/RA-085a-exact-ce.md`
- `lean-papers/specs/_UNIT-RA-CorrectedRemarks.md`
- scratch (outside the commit's spec paths): `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/CorrectedRemarks/scratch/M/` — `checks.py`, `checks.out`, `names.out`, `probe.lean`, `probe.out`, `pdf.txt` (render of the served pdf), `served-vs-corrected.diff`, `body-*.txt` (the neighbour lines diffed above)
- M-2 repair (2026-11-24): `lean-papers/specs/RA-046-rem-ce.md`, `lean-papers/specs/_UNIT-RA-CorrectedRemarks.md`; scratch `…/scratch/M-2/` — `probe.lean`, `probe.out`, `waits.log`

SPEC-DRAFT 2026-11-24T13:13:25Z

REPAIR (M-2) 2026-11-24T13:26:23Z — RA-046-rem-ce: `ra_046_rem_ce_parity_margin` restated from `IsLeast … 4` to the bound `∀ t ∈ Θ(Γ0(2)), 2 < t → 4 ≤ t` (V₁ 13:22:28Z), the realization of 4 named as Step 1's (5.10), l. 1494; probe 0 · none · 13:24:55Z, max RSS 5640355840; source sha256 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 at 13:24:09Z and 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 at 2026-11-24T13:26:23Z; standing body SEAT-M.md sha256 9ff02e431feb482f13bc17c2a347ed52690aa4d13c3701d7b74eb6e083257be5
