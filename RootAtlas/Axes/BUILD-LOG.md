# BUILD-LOG — RootAtlas.Axes (SEAT L, PHASE statements)

- 2026-11-23T12:28:40Z — seat L (statements) begun; brief `units/Axes/SEAT-L-statements.md` sha256
  b45d1996499abaf2cc1350558f4893c99210c0e20082286e6c29aa8591f302ac (prefix b45d1996499abaf2 checked, match).
- 2026-11-23T12:28:19Z — served source `Orchestrator/Papers/B1/draft/B1-PUB.md` sha256
  4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 (match); served pdf
  `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf` sha256
  e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f (match).
- Legs read: `specs/RA-055a.md`, `RA-056.md`, `RA-079.md`, `RA-112a.md`, each `V1: V1-GREEN 2026-11-23T12:24:00Z`;
  RA-055b HELD (RC-04), no theorem. Theorems proposed by the four §5 blocks: 1 + 2 + 5 + 1 = 9.
- Erratum to the first line: the seat's first command ran 2026-11-23T12:28:05Z (`date -u`); 12:28:40Z is
  the clock at which that line was written.
- 2026-11-23T12:29:38Z (file birth time by `stat`; last modified 2026-11-23T12:29:38Z, the loci of RA-079 refined to per-clause ranges) — `Challenge.lean` written:
  `import Mathlib` only; module docstring with the sign convention per leg; `open scoped MatrixGroups
  UpperHalfPlane`; namespace `RootAtlas.Axes`; seven definitions (`heckeS`, `heckeT`, `heckeGroup`,
  `IsBdryFix`, `axis`, `IsUnitPair`, `IsFundUnit`) as one contiguous block; nine theorems, each `by sorry`.
  Statement text = each spec's §5 text, unchanged. Docstrings: each theorem's spec docstring kept whole, then
  one locus line added (`L:RA-<id>` · section, statement, equation tags · `B1-PUB.md` range · pdf `e08954fc`).
  DOCSTRING-ADD (not a statement change, recorded): `IsUnitPair` and `IsFundUnit` — the spec docstring kept
  whole, one line added naming the defining locus (§1.5, B1-PUB l. 286–287; restated from RA-022 §3), the
  brief asking each definition's docstring to name its locus; the other five definitions' docstrings already
  name theirs and are byte-identical to the spec.
- lake build #1: wait 2026-11-23T12:29:43Z (`tools/waitlean.sh`, cleared at once; no waits logged, so
  `scratch/L-statements/waits.log` was not created); build 12:29:43Z–12:29:51Z,
  `lake build RootAtlas.Axes.Challenge`, exit 0, "Build completed successfully (8706 jobs)". First error:
  none. Warnings: 9, all `declaration uses 'sorry'` (one per theorem); other warnings 0; errors 0. GREEN.
  Warning list (verbatim, `scratch/L-statements/build1.out`):
  ```
  warning: RootAtlas/Axes/Challenge.lean:76:8: declaration uses `sorry`
  warning: RootAtlas/Axes/Challenge.lean:87:8: declaration uses `sorry`
  warning: RootAtlas/Axes/Challenge.lean:100:8: declaration uses `sorry`
  warning: RootAtlas/Axes/Challenge.lean:116:8: declaration uses `sorry`
  warning: RootAtlas/Axes/Challenge.lean:126:8: declaration uses `sorry`
  warning: RootAtlas/Axes/Challenge.lean:137:8: declaration uses `sorry`
  warning: RootAtlas/Axes/Challenge.lean:153:8: declaration uses `sorry`
  warning: RootAtlas/Axes/Challenge.lean:169:8: declaration uses `sorry`
  warning: RootAtlas/Axes/Challenge.lean:184:8: declaration uses `sorry`
  ```
  The definitions' proof fields (`by norm_num [Matrix.det_fin_two_of]` in `heckeS`, `heckeT`) elaborated as
  written — no `sorry` there. No overlap with another seat's Lean process seen at the wait.
- SURFACE-CHANGE: none. Every declaration elaborated as the spec wrote it, the coercion
  `((Real.pi / 4 : ℝ) : ℂ)` and the det proofs included. STATEMENT-CHANGE-NEEDED: none.
- Mechanical check (`scratch/L-statements/blockcheck.py` → `blockcheck.out`): every spec theorem
  (`theorem` … `sorry`) is a byte-substring of the file (9/9); every spec definition body is a byte-substring
  (7/7); the file's theorem and definition sets equal the specs'; 0 lines over 100 code points; 0 `axiom` /
  `instance` / `notation` / `abbrev` / `set_option` lines; 0 `native_decide`; 9 proof-line `sorry`.
  Docstring+definition byte-identity (`defdoc-check.out`): 5/7 true, the two false ones are the DOCSTRING-ADD
  above; the `open scoped` line is the spec's.
- 2026-11-23T12:30:16Z — `Challenge.lean` sha256
  be625808d12837754475dc4490294e28d0f59bb0aa20826d76fd8d5dc21c1f40 (after build #1, unchanged since;
  = `statement_sha256_draft`; re-read 12:30:37Z, equal).
- 2026-11-23T12:30:37Z — `comparator.json` (9 names; `json.load` parses) and `formalization.yaml` (definitions 7;
  rows L:RA-055a, L:RA-055b HELD count_held RC-04, L:RA-056 route other, L:RA-079, L:RA-112a — all four
  STATED, beyond false) written; the yaml's theorem set equals comparator's (9 = 9, by `grep` + `diff`).
  No `Solution.lean` written.

## PHASE proofs (seat L, brief SEAT-L-proofs.md sha256 b05278c09a53a61f…)
- 2026-11-23T12:43:19Z — phase opened. `Challenge.lean` sha256 at start: be625808d12837754475dc4490294e28d0f59bb0aa20826d76fd8d5dc21c1f40 (= `statement_sha256`, V2 signed 2026-11-23T12:36:47Z).
- Method. Proofs developed in scratch (`scratch/L-proofs/b1.lean` … `b5.lean`, each run as one file = `import Mathlib` + the
  Challenge's definitions block byte for byte + the bodies, by `lake env lean` after `tools/waitlean.sh`; runner `run.sh`),
  then `Solution.lean` assembled by `scratch/L-proofs/assemble.py` from `Challenge.lean` itself (the definitions block and
  every theorem statement carried over by copy, each `  sorry` replaced by its proof, helper lemmas inserted before the
  first theorem, a new module docstring). Scratch runs (start → end, exit, first error):
  - 12:45:10 b1 (RA-055a, RA-079 A/i/v + the axis lemma) — errors (exit line cut by my output filter): `ra_aux_TST_coe`
    unsolved goals (`coe_mul` not fired under `simp only`). 12:46:29–12:46:39 exit 1: `ra_079_i` linarith failed (coe_mul
    order). 12:46:49–12:46:54 exit 0.
  - 12:48:20 b1+b2 (the distance-to-semicircle lemma, RA-056 distance) — errors (cut): rewrite `k ^ 2` not found.
    12:49:32–12:49:43 exit 1: rewrite `?a / ?b * ?c` not found (lemma e1). 12:49:49–12:49:57 exit 0.
  - 12:51:30–12:51:43 b1–b3 (fundamental unit, RA-056 both theorems) exit 1: application type mismatch in the descent step.
    12:52:17–12:52:25 exit 1: ring failed (chain algebra coefficients). 12:52:39–12:52:49 exit 0.
  - 12:54:47 b1,b2,b4 (RA-079 ii/iii) — errors (cut): unsolved `2 + -1 = 1`. 12:56:09–12:56:22 exit 1: ring failed in the
    displacement identity. 12:56:29–12:56:38 exit 0.
  - 12:57:45–12:57:55 b1,b2,b5 (RA-112a) exit 1: unsolved goals in `ra_aux_z5_exp`. 12:58:16–12:58:25 exit 0.
- lake build #1 (all nine proved): 2026-11-23T12:59:13Z–12:59:32Z, `lake build RootAtlas.Axes.Solution`, exit 0, "Build completed
  successfully (8706 jobs)". First error: none. 34 warnings, all linter (long lines, unused simp args, flexible simp).
- lake build #2: 13:00:11Z–13:00:32Z, exit 1. First error: `Solution.lean:953:48: Unknown identifier `hq`` (a lint tidy renamed
  a used binder; reverted).
- lake build #3: 13:00:41Z–13:01:01Z, exit 0, "Build completed successfully (8706 jobs)". First error: none.
- lake build #4 (final file; module docstring reworded): 13:01:34Z–13:01:49Z, exit 0, "Build completed successfully (8706
  jobs)". First error: none. 21 warnings, all linter (`unusedSimpArgs`, `flexible`, `unnecessarySeqFocus`, one unused
  theorem binder `hq` that belongs to the frozen statement of `ra_055a_TST`); 0 `declaration uses 'sorry'`.
  `Solution.lean` sha256 0c9cb37ef96b9a40abc1629f9965500b56c2bd150463bc17649f7916e976f14e, 1050 lines, 0 lines over 100 code points.
- Byte-identity (`scratch/L-proofs/solcheck.py` → `solcheck.out`, adapted from the statements seat's `blockcheck.py`):
  definitions block (`open scoped` line, `namespace`, seven definitions with docstrings) a byte-substring of the
  Solution: True; statements `theorem … := by` 9/9 byte-substrings; docstring+statement 9/9; theorem name list equal
  (same order); imports `[import Mathlib]` only; `sorry` 0, `admit` 0, `axiom` 0, `native_decide` 0, `set_option` 0.
- `#print axioms` (13:01:49Z–13:01:53Z, `lake env lean scratch/L-proofs/axioms.lean`, exit 0):
  ```
  'RootAtlas.Axes.ra_055a_TST' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Axes.ra_056_closest_approach' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Axes.ra_056_cosh_chain' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Axes.ra_079_A' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Axes.ra_079_i' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Axes.ra_079_ii' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Axes.ra_079_iii' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Axes.ra_079_v' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Axes.ra_112a_home_point' depends on axioms: [propext, Classical.choice, Quot.sound]
  ```
- Comparator by hand, 2026-11-23T13:01:58Z–13:02:41Z, `bash tools/comparator.sh RootAtlas/Axes`, exit 0 (full output
  `scratch/L-proofs/comparator.out`, 155 lines). First line and last lines:
  ```
  comparator.sh @ 2026-11-23T13:01:58Z · unit RootAtlas/Axes · landrun <comparator>/scripts/fake-landrun.sh (the macOS shim: NOT sandboxed)
  …
  Running Lean default kernel on solution.
  Lean default kernel accepts the solution
  Your solution is okay!
  ```
- ROUTE-NOTE RA-056 — the distance is not taken from (5.39) nor by calculus in θ: one lemma (`ra_aux_infDist_circle`)
  gives the distance from any z to the semicircle |w| = R, attained at w₀ = (2R²x/P, R√K/P), with the lower bound from the
  identity R²(P − 2x·u)² − K(R² − u²) = (P·u − 2R²x)²; the fundamental-unit clause `IsFundUnit 5 1 1` by descent (multiply by
  φ^{±1} inside {(x + y√5)/2 : x² − 5y² = ±4}, x ≡ y mod 2; the only such unit in [1, φ) is 1).
- ROUTE-NOTE RA-079 — (iii)'s displacement is computed directly (cosh d(w, A·w) = 3 for every w with |w| = 1, and
  cosh(2 d(i, z₀)) = 2·(√2)² − 1 = 3), not through A = ±(TS)²S as a product of half-turns acting isometrically; (7.25)'s
  ln(1 + √2) by `Real.cosh_log`, not `Real.arcosh`; the decimal by `Real.exp_bound'` / `Real.sum_le_exp_of_nonneg`.
- RA-112a (no material route change; recorded): the distance by the same lemma plus `ra_aux_sinh_of_cosh`
  (sinh d = | |z|² − R² | / (2 R Im z)); the 18-digit decimal through sinh² d = (3√5 − 5)/10 and rational bounds on
  exp at the two endpoints (20 and 24 series terms), √5 to 28 places.
- Waits (`scratch/L-proofs/waits.log`): 12:45:29Z–12:46:29Z behind a sibling's lake:34299 / lean4export / comparator:34320;
  12:58:58Z–12:59:13Z behind a sibling's lean:38893 / lake:38857. Overlap named: my first scratch run started 12:45:10Z and
  the sibling's comparator was seen running at 12:45:29Z, so the two may have overlapped for some seconds (a poll is not a
  lock).
- STATEMENT-CHANGE-NEEDED: none. OPEN: none.
- 2026-11-23T13:03:51Z — `Challenge.lean` sha256 at end: be625808d12837754475dc4490294e28d0f59bb0aa20826d76fd8d5dc21c1f40 (= `statement_sha256`; unchanged).
