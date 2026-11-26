# BUILD-LOG — unit RA-Realization (`RootAtlas/Realization`; legs RA-087a, RA-090, RA-091a, RA-091b, RA-092, RA-093)

Seat L (Lean coder), PHASE STATEMENTS, brief
`Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Realization/SEAT-L-statements.md`
(sha256 `65129d59f2a19ab280a8f68330ac12737ffcea90afaaaf1629c4ef30a310a661`, read at seat start,
prefix equal to the dispatch's `65129d59f2a19ab2`). Clocks from `date -u`. No git, no web.

- seat opened 2026-11-23T11:44:15Z; this file (first artefact) 2026-11-23T11:45Z
- digests read 2026-11-23T11:44:15Z by `shasum -a 256`, both equal to the brief's:
  - source `Orchestrator/Papers/B1/draft/B1-PUB.md`
    `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`
  - pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`
    `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (docstring prefix `e08954fc`)
- inputs read: the brief; `specs/RA-087a.md`, `RA-090.md`, `RA-091a.md`, `RA-091b.md`, `RA-092.md`,
  `RA-093.md` (each closing `V1: V1-GREEN 2026-11-23T11:42:49Z`, one line each by `grep -c`);
  `specs/_UNIT-RA-Realization.md`, `specs/_V1-RA-Realization.md`;
  `RiemannZeta/CorrectedReflections/{comparator.json, formalization.yaml}` for the schema.
- pin: mathlib `db584cd6d46c92f209a44c0f1c829460d327499d` (`lake-manifest.json`), toolchain
  `leanprover/lean4:v4.33.0` (`lean-toolchain`).
- theorem count from the specs' §5 Lean blocks: RA-087a 4, RA-090 6, RA-091a 1, RA-091b 4,
  RA-092 3, RA-093 2 — 20 in all; definitions 5 (RA-091b).

## Builds
- **B1** 2026-11-23T11:46:25Z → 11:46:42Z — `lake build RootAtlas.Realization.Challenge` (after
  `tools/waitlean.sh`, no wait) · exit **0** · `Build completed successfully (8706 jobs).` · first
  error: none · warnings: 20 × `declaration uses 'sorry'` (one per theorem), 0 other. The five
  RA-091b definitions elaborate with their `by simp [Matrix.det_fin_two_of]` det-1 terms as
  specced (no `sorry` in any definition).
- **inspect 1** 2026-11-23T11:46:52Z → 11:46:55Z — scratch file `scratch/L-statements/inspect-1.lean`
  (outside the repo; `import RootAtlas.Realization.Challenge`, `#check` with `pp.coercions`) via
  `lake env lean` (after `tools/waitlean.sh`, no wait) · exit 0. The coercions land where the specs
  read them: `ra_092_rational` reads `trace = ↑r ∨ trace = -↑r`; `ra_092_niven_values` reads
  `2 * Real.cos (↑r * Real.pi) = ↑x` with `x : ℚ`; `ra_091a_elliptic_criterion` and
  `ra_091b_family` read `Real.cos (↑k * Real.pi / ↑m)` with `k m : ℤ`; `ra_087a_trace_set` uses
  `Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ)`; `ra_093_witness` reads
  `DiscreteTopology ↥(Subgroup.zpowers A)`. `#print axioms ra_087a_trace_set`: propext, sorryAx,
  Classical.choice, Quot.sound (the sorry stands in for the proof, as it should at this phase).

## Statement text against the specs
- mechanical comparison 2026-11-23T11:46Z (`scratch/L-statements/compare.py`: each declaration of
  the specs' §5 Lean blocks against the same-named declaration in `Challenge.lean`, from its
  header line to the end of its block): 25 of 25 declarations (20 theorems + 5 definitions)
  byte-equal; no extra declaration. **No ELAB-FIX**: every statement elaborated as written.
  **No STATEMENT-CHANGE-NEEDED.**
- docstrings: each spec docstring kept, with a second paragraph added carrying the leg id
  (`L:RA-<id>`), the served locus (section, statement number, equation tags, `B1-PUB.md` line
  range, pdf page) and the served pdf's sha256 prefix `e08954fc`; each definition's docstring
  carries its defining locus. A module docstring heads the file (conventions).
- line check: 0 lines over 100 code points (Python count over the file).

## Records
- `comparator.json`: challenge `RootAtlas.Realization.Challenge`, solution
  `RootAtlas.Realization.Solution`, 20 theorem names (equal, in order, to the file's theorems),
  permitted axioms propext / Quot.sound / Classical.choice, `enable_nanoda` false.
- `formalization.yaml`: six rows STATED; route printed (RA-087a, RA-090, RA-092, RA-093) / other
  (RA-091a, RA-091b); beyond false for all six; `count_held: "RC-11"` on RA-091a only; the five
  definitions with their loci; last line `statement_sha256_draft` =
  `8eb87dbbdda0b127018ebfe3991e1e101177ffa3f3577211c6712c5b23a31592` (`shasum -a 256 Challenge.lean`,
  2026-11-23T11:47:05Z, re-read 11:47:30Z equal).
- no `Solution.lean` written (this phase).

# PHASE PROOFS

Seat L (Lean coder), PHASE PROOFS, brief
`Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Realization/SEAT-L-proofs.md`
(sha256 `f0e883023936a2823ac25539f61c359d7a3994b2c9e7c0ce3283e1dfb9f26eb6`, prefix equal to the dispatch's
`f0e883023936a282`). Clocks from `date -u`. No git, no web.

- seat opened 2026-11-23T11:55:09Z; this block (first artefact) 2026-11-23T11:58:03Z
- `Challenge.lean` sha256 at start (11:55:09Z): `8eb87dbbdda0b127018ebfe3991e1e101177ffa3f3577211c6712c5b23a31592` — equal to the V₂-signed `statement_sha256`
- PRELUDE-RULE RA-Realization: Solution imports Mathlib

## Builds (phase proofs)
Every `lake`/`lean` command below ran after `tools/waitlean.sh` (waits log:
`atlas-lean/units/Realization/scratch/L-proofs/waits.log`). Try-out files live in that scratch folder and
were elaborated with `lake env lean` (t1, t2: the helper development; Sol1: the assembled candidate).
- **P1** 2026-11-23T12:16:00Z → 12:16:09Z — `lake build RootAtlas.Realization.Solution` · exit **0** ·
  `Build completed successfully (8706 jobs).` · first error: none · 3 × `declaration uses 'sorry'`: the
  two numerical enclosures of 2 arcosh(3/2) (helpers `rlz_gap_lower` / `rlz_gap_upper`, used by
  `ra_090_length_gap`) and `ra_090_ratio_values` — the numerical obligations, worked next. The other
  eighteen theorems close without `sorry` at this build (one assembled build covers them: they were
  developed together in the scratch candidate and land in one write).
- numerics try-out 2026-11-23T12:18:14Z → 12:18:51Z — `scratch/L-proofs/num.lean` by `lake env lean` (two runs; the
  first stopped at two `linarith` steps of the ratio lemma, fixed: a missing `0 ≤ ε` hypothesis and a
  `mul_comm` rewrite that hit the wrong product); `#print axioms` on the try-out theorems: propext,
  Classical.choice, Quot.sound.
- **P2** 2026-11-23T12:19:26Z → 12:19:39Z — `lake build RootAtlas.Realization.Solution` · exit **0** ·
  `Build completed successfully (8706 jobs).` · first error: none · 0 × `sorry`: all twenty theorems and the two
  numerical helpers close. Warnings: style linters only (flexible `simp`, `show`, two lines over 100 characters).
- **P3** 2026-11-23T12:20:04Z → 12:20:16Z — `lake build RootAtlas.Realization.Solution` after shortening the two
  long helper lines · exit **0** · `Build completed successfully (8706 jobs).` · first error: none · 0 × `sorry`,
  0 × error, 26 warning lines: style linters (flexible `simp`, `show`) and four unused-variable notes on
  statement binders (`hm`, `hk`, `hkm` of `ra_091b_powers`; `hq` of `ra_091b_S`) — frozen statement text, kept.
- waits: 19 `waiting on` lines in `scratch/L-proofs/waits.log` (other units' `lean`/`lake` processes; each
  command here started after a `clear`; a poll is not a lock).

## Solution module against the Challenge
- `Solution.lean` imports `Mathlib` only (no `Challenge`, no cross-unit import), opens no other namespace than
  `RootAtlas.Realization`; the Challenge carries no `open` / `variable` / `set_option` line, nor does the
  Solution. Mechanical comparison (Python, 2026-11-23T12:19Z): the five-definition block
  (`heckeLambda` … `heckeU`, with their docstrings) byte-equal to the Challenge's; 20 of 20 theorem statements
  (header to `:= by`) byte-equal. No `sorry`, `admit`, `axiom`, `native_decide` or `set_option` in the file.
- helper lemmas: prefix `rlz` (collides with nothing in the Challenge); the Hecke helpers sit after the
  definitions they use.

## Routes
- ROUTE RA-087a: trace set via integrality — the trace of the image of an integer matrix is the cast of an
  integer trace (⊆); every integer n is realized by the companion matrix [[n, −1], [1, 0]] = TⁿS (⊇) — the
  spec's shorter route, not the print's N² of Prop 3.1; the elliptic and hyperbolic clauses are integer
  arithmetic on that set (|n| < 2 gives n ∈ {0, ±1}; n > 2 gives n ≥ 3); the parabolic clause is T itself.
- ROUTE RA-090: (a) continuity by composition (√ ∘ |·|, arccos, mathlib's `continuousOn_arcosh`); (8.24) as an
  explicit bound |√(4 − δ)/2 − 1| ≤ δ on (0, 4); the seam limits by continuity at t = 2; the ratio limit as
  angle/surd = 1/sinc(arccos(t/2)) (the spec's sinc route, with √|t² − 4| = 2 sin(arccos(t/2))); the four printed
  ratios by certified enclosures — arccos(1 − δ/2) bracketed between rationals a < φ < b (gap 10⁻¹⁷…10⁻²²) by the
  alternating cosine partial sums (`Real.hasSum_cos` with `Antitone.alternating_series_le_tendsto` /
  `Antitone.tendsto_le_alternating_series`, 4/3/3/2 term pairs), the surd squared against (p ± 5·10⁻¹⁰)²; (b),
  the probes and Rem 8.9's first three clauses by integrality of PSL(2, ℤ) traces (trace 3 realized by
  [[3, −1], [1, 0]]); the gap 2 arcosh(3/2) = 2 log(3/2 + √(5/4)) enclosed with `Real.exp_bound'` (upper, 16
  terms at 0.96242365) and `Real.sum_le_exp_of_nonneg` (lower, 16 terms at 0.9624236505), √(5/4) bracketed to
  10⁻¹⁵.
- ROUTE RA-091a: necessity WITHOUT the spec's conjugation-to-a-rotation and density argument: Cayley–Hamilton
  gives gⁿ = aₙ g − aₙ₋₁ 1 with aₙ sin θ = sin nθ (2 cos θ = tr g), so the powers of g lie in a compact box;
  a discrete subgroup is closed (`Subgroup.isClosed_of_discrete`), compact ∩ discrete is finite, so g has
  finite order N; gᴺ = 1 with |tr g| < 2 forces a_N = 0 (else g = ±1), i.e. sin Nθ = 0, θ = jπ/N; the
  minus-sign case by cos(π − x) = −cos x. Sufficiency: the companion matrix [[t, −1], [1, 0]] (in place of the
  rotation matrix) has (2m)-th power cos(2kπ)·1 = 1 by the same identity; ⟨M⟩ is finite, hence discrete.
- ROUTE RA-091b: the specified light development — U = TS = [[λ, −1], [1, 0]]; tr Uᵏ = 2 cos(kπ/q) by the
  trace recursion tₖ₊₂ = λ tₖ₊₁ − tₖ; Uᵐ = cos(π)·1 = −1 by the scalar-power lemma (sin(mπ/m) = 0); Uᵏ ≠ ±1 since
  2 cos(kπ/m) ∈ (−2, 2) for 1 ≤ k < m; the family clause with q = 4m and the exponent j = 4k mod 8m, whose
  trace 2 cos(jπ/4m) equals 2 cos(kπ/m) by 2π-periodicity (the plus sign suffices).
- ROUTE RA-092: printed — sentence 1 from RA-091a (⇒) into the range of (k, m) ↦ 2 cos(kπ/m) over ℤ × ℤ;
  sentence 2 from RA-091a (⇒) and mathlib's `niven` at θ = (k/m)π; the Niven values set by `niven` (⊆) and the
  witnesses r = 1/2, 1/3, 2/3, 0, 1 (⊇).
- ROUTE RA-093: witness changed — the companion A = [[t, −1], [1, 0]] instead of diag(λ, λ⁻¹); discreteness of
  ⟨A⟩ for every hyperbolic A WITHOUT conjugating to a diagonal: the trace recursion gives |tr Aⁿ| ≥ |tr A| > 2
  for n ≠ 0 (A⁻¹ has the same trace), so {1} = ⟨A⟩ ∩ {|tr| < |tr A|} is open; the length is positive by
  `Real.arcosh_pos`.

## Axioms (`scratch/L-proofs/axioms.lean`, `import RootAtlas.Realization.Solution`, `lake env lean`, 2026-11-23T12:20:22Z → 12:20:26Z, exit 0)
```
'RootAtlas.Realization.ra_087a_trace_set' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Realization.ra_087a_elliptic' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Realization.ra_087a_parabolic' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Realization.ra_087a_hyperbolic' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Realization.ra_090_continuous' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Realization.ra_090_seam' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Realization.ra_090_ratio_values' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Realization.ra_090_indicator' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Realization.ra_090_probes' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Realization.ra_090_length_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Realization.ra_091a_elliptic_criterion' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Realization.ra_091b_powers' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Realization.ra_091b_U_order' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Realization.ra_091b_S' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Realization.ra_091b_family' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Realization.ra_092_cocountable' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Realization.ra_092_rational' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Realization.ra_092_niven_values' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Realization.ra_093_hyperbolic' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Realization.ra_093_witness' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Comparator (by hand: `bash tools/comparator.sh RootAtlas/Realization`, 2026-11-23T12:20:31Z → 12:21:09Z, exit **0**)
The macOS landrun shim ran (not sandboxed; the output says so). Last lines:
```
Building RootAtlas.Realization.Solution
Build completed successfully (8706 jobs).
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec …/lean4export RootAtlas.Realization.Solution -- RootAtlas.Realization.ra_087a_trace_set … RootAtlas.Realization.ra_093_witness propext Quot.sound Classical.choice Nat.add … eagerReduce
Exporting #[RootAtlas.Realization.ra_087a_trace_set, …, RootAtlas.Realization.ra_093_witness, propext, Quot.sound, Classical.choice, …] from RootAtlas.Realization.Solution
Running Lean default kernel on solution.
Lean default kernel accepts the solution
Your solution is okay!
```
`comparator.json` unchanged (its 20 names are the Solution's).

## Close
- leg table: RA-087a PROVED (4) · RA-090 PROVED (6) · RA-091a PROVED (1) · RA-091b PROVED (4) · RA-092 PROVED (3) ·
  RA-093 PROVED (2) — 20 of 20; no OPEN, no STATEMENT-CHANGE-NEEDED.
- `Solution.lean` sha256 `7de2e8c43e766b1f413e440112aa59345d3b2e51846c4c8aceeadab815ed56d6` (1157 lines)
- `formalization.yaml`: six rows `status: "PROVED"`; `proofs_phase:` block appended.
- `Challenge.lean` sha256 at end (2026-11-23T12:22:07Z): `8eb87dbbdda0b127018ebfe3991e1e101177ffa3f3577211c6712c5b23a31592` — equal to the start and to the V₂-signed `statement_sha256`
