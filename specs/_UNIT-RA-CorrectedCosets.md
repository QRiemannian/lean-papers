# Unit summary — RA-CorrectedCosets (`RootAtlas/CorrectedCosets`; 1 leg) — step M

- unit: `RootAtlas/CorrectedCosets` · namespace `RootAtlas.CorrectedCosets` · directory `lean-papers/RootAtlas/CorrectedCosets/` · build targets `RootAtlas.CorrectedCosets.Challenge` / `.Solution`
- paper: *The Root Atlas of the Modular Neighborhood* — the CORRECTED edition, served since 2026-11-24
- source_sha256: `4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741` — first reading 2026-11-24T12:50:51Z, second reading 2026-11-24T12:55:01Z (`shasum -a 256 Orchestrator/Papers/B1/draft/B1-PUB.md`); both equal to the brief's
- pdf_sha256: `cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a` — readings 2026-11-24T12:50:51Z, 12:53:28Z, 12:55:01Z; equal to the brief's
- brief: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/CorrectedCosets/SEAT-M.md` (sha256 `3831bcca150866787e0b8f04bf4ef0705651b287f5760334a6c08608b475672f`, checked at the start)
- mathlib pin: `db584cd6d46c92f209a44c0f1c829460d327499d` (Lean `v4.33.0`), `lean-papers/lake-manifest.json`
- written 2026-11-24T12:55Z

## Leg

| leg | spec | grade | route | beyond | theorems | status |
|---|---|---|---|---|---|---|
| RA-002b-ce | `RA-002b-ce.md` | A-local | printed | false | 2 | SPEC-DRAFT |

Specced whole — **not split, not stopped.** The corrected sentence (l. 43–44, "For $p > 1$ the group $\Gamma_0(p)^{+}$ is the disjoint union of the two cosets …") is true at every squarefree p > 1; it is the answer to the stopped `specs/RA-002b.md` (RC-20). No `count_held` (the corrected edition prints the hypothesis). CC-CANDIDATE: none. NEEDS-DEVELOPMENT: none.

## Theorems proposed (namespace `RootAtlas.CorrectedCosets`)

- **`ra_002b_ce_disjoint_union (p : ℕ) (hp : Squarefree p) (hp1 : 1 < p)`** — the sentence whole, one conjunction under one hypothesis: (union) `∀ g : SL(2, ℝ), g ∈ gamma0Plus p ↔ g ∈ gamma0R p ∨ ∃ h ∈ gamma0R p, ↑g = wMat p * ↑h` ∧ (disjoint) `∀ h ∈ gamma0R p, ∀ h' ∈ gamma0R p, ↑h ≠ wMat p * ↑h'`. The union half is in `ra_002a_two_cosets`' exact form; it is restated because "disjoint union" is one predicate and the corrected hypothesis governs both halves — without it the theorem would state "the two cosets are disjoint", a weaker sentence. Hypotheses: `hp` ← l. 36 "for squarefree $p$"; `hp1` ← l. 43 "For $p > 1$". No irrationality, membership or non-square hypothesis.
- **`ra_002b_ce_level_one`** — **the p = 1 witness, stated** as a companion: `Squarefree (1 : ℕ)` ∧ the two cosets Γ0(1) and w₁Γ0(1) coincide (iff over g ∈ SL(2, ℝ)) ∧ `¬` the disjointness clause at p = 1. Why stated: it is what makes the corrected hypothesis visibly load-bearing (squarefree alone admits p = 1, where the clause fails), and it answers two printed phrases — l. 43's "For $p > 1$" and l. 1174's "the coset is the whole group" — with no new claim of the paper. The right-coset (Fricke coset, l. 739) form at p = 1 is `Floors`' `ra_035_order_level_one` and is not restated.

## Definitions (restated; bodies byte-identical to `RootAtlas.Floors`)

| definition | defining locus (corrected source `4d107d33`) | Floors body | paper's object? |
|---|---|---|---|
| `gamma0R` | (1.2) l. 36–41; §3.1 l. 730–731 | `Floors/Challenge.lean` l. 46–47 | yes — mathlib's `CongruenceSubgroup.Gamma0 p` cast entrywise into SL(2, ℝ) |
| `wMat` | (1.2) l. 40; (3.1) l. 733 | l. 53–54 | yes — (1/√p)[[0, −1], [p, 0]] letter for letter; S at p = 1 |
| `gamma0Plus` | (1.2) l. 41; (3.2) l. 737 | l. 60–61 | yes — the GENERATED group (`Subgroup.closure`), never the coset union, which is the theorem |

`diff` of each body, `lean-papers/RootAtlas/Floors/Challenge.lean` against `lean-papers/specs/RA-002b-ce.md` §3 (2026-11-24T12:55:01Z):
```
== diff gamma0R body: Floors/Challenge.lean vs specs/RA-002b-ce.md
diff exit 0
== diff wMat body: Floors/Challenge.lean vs specs/RA-002b-ce.md
diff exit 0
== diff gamma0Plus body: Floors/Challenge.lean vs specs/RA-002b-ce.md
diff exit 0
```
(empty diff output each time; the same three bodies in `scratch/M/probe.lean` also read IDENTICAL at 2026-11-24T12:52:22Z). Docstrings differ by design: they name this spec and the corrected source's lines.

## Group, "disjoint", sign convention

The statement lives in `SL(2, ℝ)`: Γ0(p) is mathlib's subgroup of `SL(2, ℤ)` cast in, Γ0(p)⁺ is a subgroup of `SL(2, ℝ)`, the coset w_pΓ0(p) is the set of real matrices w_p·h. The paper's group is PSL(2, ℝ) (classes ±g). Since −I ∈ Γ0(p), every set is closed under g ↦ −g and is the full preimage of the paper's PSL object, so the SL union is the PSL union; "disjoint" is read **as matrices** (no h ∈ Γ0(p) equals w_p·h′ with h′ ∈ Γ0(p)), which is equivalent to disjointness of the PSL classes (±h = w_p h′ gives h = w_p(±h′), ±h′ ∈ Γ0(p)). Neither stronger nor weaker than the page.

## mathlib

Every name of `RA-002b-ce.md` §4 reads FOUND at the pin (20 names; none NOT FOUND, none AMBIGUOUS; `scratch/M/ledger.out`, run 2026-11-24T12:52:29Z–12:52:37Z). One line with its namespace:
```
CongruenceSubgroup.Gamma0	FOUND CongruenceSubgroup Mathlib/NumberTheory/ModularForms/CongruenceSubgroups.lean:79
```
Targets: `CongruenceSubgroup.Gamma0`, `CongruenceSubgroup.Gamma0_mem`, `Matrix.SpecialLinearGroup`, `Matrix.SpecialLinearGroup.map`, `Matrix.SpecialLinearGroup.det_coe`, `Int.castRingHom`, `Subgroup.map`, `Subgroup.mem_map`, `Subgroup.closure`, `Subgroup.closure_induction`, `Subgroup.subset_closure`, `Real.sqrt`, `Real.sq_sqrt`, `Real.sqrt_pos`, `Squarefree`, `squarefree_one`, `Irrational`, `irrational_sqrt_natCast_iff`, `irrational_intCast_mul_iff`, `Matrix.det_fin_two`. The proof may also import `RootAtlas.Floors.Solution` for the union half (`ra_002a_two_cosets`).

## Level

- **smallest level: 2 — holds.** Range of the corrected sentence: squarefree p > 1. Exact check `scratch/M/checks.py` → `checks.out` (sha256 `fdbf84b741453760ed144811e7da22ef61f7b5b74b23fd2d1d2bdebc307805f6`, 2026-11-24T12:52:57Z): w₂ det 1, w₂² = −I, w₂ h w₂⁻¹ = [[d, −c], [−2b, a]] ∈ Γ0(2); w₂ h = [[−√2 c, −√2 d/2], [√2 a, √2 b]] is integral only if a = b = 0, impossible at det 1; enumeration (entries in [−3, 3], 38 elements of Γ0(2)) finds 0 shared elements. Same at p = 3.
- **p = 1 (excluded by the correction):** w₁ = S ∈ Γ0(1) = SL(2, ℤ); S = w₁·I lies in both cosets; the cosets coincide (all 116 sampled elements of Γ0(1) are w₁h′). This is the witness theorem.

## Probe

probe: 0 · none (two `declaration uses 'sorry'` warnings, l. 27 and l. 39, nothing else) · 2026-11-24T12:53:13Z–12:53:48Z · maximum resident set size 5191761920 (peak memory footprint 136666736); 34.72 s real. No wait was logged (`waitlean.sh` cleared at once; no check run in flight by `pgrep` at 12:53:10Z). The spec's two Lean blocks are substrings of `scratch/M/probe.lean` byte for byte (checked by Python `in`, 2026-11-24T12:54Z). Line check: `0 Lean line(s) over 100 code points`.

## Notes for the dispatching hand

- **Missing frozen copy:** no frozen copy of the corrected edition (`4d107d33…`) exists under `atlas-lean/editions/` (only `B1-PUB-served-source-4467dd95.md`, listed 2026-11-24T12:55:01Z); this leg read the live path `Orchestrator/Papers/B1/draft/B1-PUB.md` by digest. A frozen copy `B1-PUB-served-source-4d107d33.md` is the dispatching hand's to place (the sitting-104 rule).
- **Line numbers in the dispatch differ by one from the source:** the coordinator and brief cite (1.2) at l. 39–41; l. 39 is blank, (1.2) is l. 40–41. The brief's Prop 4.1 range l. 1168–1176 is right; its p = 1 sentence is l. 1173–1175 (the phrase "the coset is the whole group" on l. 1174). The spec cites the source's own numbers.
- The page dump `scratch/M/pdf.txt` is a render of the served pdf (sha256 `cd949595…f29a`), rebuilt by `pdftotext -layout qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf <scratch>/M/pdf.txt`; it stays out of the commit.

## The one thing V₁ should look hardest at

Whether the **witness theorem belongs in the unit** in this form — specifically its coincidence clause: it states the LEFT coset w₁Γ0(1) equals Γ0(1) (this sentence's coset), while l. 1174's "the coset is the whole group" speaks of the Fricke coset Γ0(1)w₁ (right coset, l. 739). At p = 1 both equal Γ0(1), so the statement is true and claims nothing the paper does not, but a reader could judge the coincidence clause as answering l. 1174 in a neighbour's form; if so, the minimal witness is the `Squarefree (1 : ℕ)` and `¬ disjoint` clauses alone. Second: the matrix reading of "disjoint" as the PSL statement (§3 of the spec).

## Scan

Self-scan of both files, 2026-11-24T12:55:47Z (the brief's command; exit 1 = clean):
```
<repo>/specs/RA-002b-ce.md:0
<repo>/specs/_UNIT-RA-CorrectedCosets.md:0
grep exit 1
```

## Files written

- `lean-papers/specs/RA-002b-ce.md`
- `lean-papers/specs/_UNIT-RA-CorrectedCosets.md`
- scratch (not for the commit's unit tree): `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/CorrectedCosets/scratch/M/` — `probe.lean`, `probe.out`, `checks.py`, `checks.out`, `ledger.out`, `pdf.txt`

## M-2 repair (RA-002b-ce)

*Seat M-2, brief `units/CorrectedCosets/SEAT-M-2.md` (sha256 `543070c619a65a0c6bf064c3f3e0b8b87e49dabc5ab537ad81d632761286f1e7`). Everything above this heading is unchanged.*

- **First brief, as read:** `shasum -a 256 …/units/CorrectedCosets/SEAT-M.md` → `3831bcca150866787e0b8f04bf4ef0705651b287f5760334a6c08608b475672f` (2026-11-24T13:05:12Z), the digest the repair brief names; read whole.
- **Sources, as read (2026-11-24T13:05:12Z):** corrected `Orchestrator/Papers/B1/draft/B1-PUB.md` → `4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741`; earlier `atlas-lean/editions/B1-PUB-served-source-4467dd95.md` → `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`. Both as named.
- **V₁'s reading holds.** Corrected l. 1423: "For a floor at level $p > 1$ the decomposition"; earlier l. 1418: "For a floor the decomposition"; `diff <earlier> <corrected>` carries the hunk `1418c1423` with exactly that change. `/usr/bin/grep -c -F 'For a floor the decomposition'` reads 1 in the earlier source, 0 in the corrected; `'For a floor at level $p > 1$ the decomposition'` reads 1 in the corrected, 0 in the earlier.
- **The sentence, old → new** (§6, bullet "Echoes"):
  - old: `…\sqcup w_p\,\Gamma_0(p)$ …", already carrying "p > 1" in the edition served before too), and l. 2868…`
  - new: `…\sqcup w_p\,\Gamma_0(p)$ …"; the edition served before printed "For a floor the decomposition" at its l. 1418, diff hunk `1418c1423`, so the corrected edition added the hypothesis here too), and l. 2868…`
- **Every other sentence about the earlier edition, read the same way, stands:** the italic head ("printed the sentence without a hypothesis" — earlier l. 43 reads "The group $\Gamma_0(p)^{+}$ is the disjoint union …"); §1's no-frozen-copy note (`atlas-lean/editions/` still holds `B1-PUB-served-source-4467dd95.md` alone); §2's "l. 1–80 differ in l. 43 alone" (`diff` of the two editions' l. 1–80 prints the one hunk `43c43`); §6's grep note (`sqcup w_` under the two roots still reads 8, the earlier source among them at its l. 1419 and l. 2837).
- **§1–§5 unchanged — evidence** (preserved copy `scratch/M-2/RA-002b-ce.pre-M2.md` against the repaired spec):
  ```
  $ diff <(sed -n '/^## 2/,/^## 6/p' PRE | sed '$d') <(sed -n '/^## 2/,/^## 6/p' NEW | sed '$d')
  exit 0
  $ diff <(sed '/^## 6/,$d' PRE) <(sed '/^## 6/,$d' NEW)
  16c16
  < - spec_clock: 2026-11-24T12:54:00Z
  ---
  > - spec_clock: 2026-11-24T12:54:00Z · M-2 repair 2026-11-24T13:04:46Z
  exit 1
  ```
  §2–§5 read empty; §1 differs only in the `spec_clock:` line the repair brief directs. The full `diff` shows three changes and no more: l. 16 (spec_clock), l. 136 (the repaired sentence), and the appended `M-2 REPAIR` and `SPEC-DRAFT-2` lines after l. 142; the V₁ line (l. 142) is unchanged byte for byte.
- **100-code-point line check (rerun on the repaired spec):**
  ```
  0 Lean line(s) over 100 code points
  ```
- **Repaired spec:** `lean-papers/specs/RA-002b-ce.md`, sha256 `70d82b5dd603de034a2fe5a81748b1500f117fcfe31f2292506778080968ca59` (2026-11-24T13:05:12Z), status `SPEC-DRAFT-2 2026-11-24T13:05:01Z`.
- **The one thing V₁ should look at:** the new sentence's last clause, "the corrected edition added the hypothesis here too" — "the hypothesis" is the earlier sentence's referent ("For $p > 1$" at l. 43); at §5.1 the corrected edition's words are "at level $p > 1$", a different phrasing of the same restriction. Whether "added the hypothesis" reads true to the page there is the check.
