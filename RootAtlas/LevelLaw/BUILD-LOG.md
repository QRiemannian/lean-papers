# BUILD-LOG — RootAtlas.LevelLaw (SEAT L, PHASE statements)

- 2026-11-23T11:32:45Z — seat L (statements) begun; brief `units/LevelLaw/SEAT-L-statements.md`
  sha256 b2ef23b1f4ca4e02cf754b9c269c87b4ac7206f16ba9c090953415936a38626e (prefix checked).
- 2026-11-23T11:33:07Z — served source `Orchestrator/Papers/B1/draft/B1-PUB.md` sha256
  4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 (match); served pdf
  `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf` sha256
  e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f (match).
- 2026-11-23T11:34:36Z — `Challenge.lean` written: five definitions (bodies as `specs/RA-022.md` §3),
  thirteen theorems, each `by sorry`. Statement text = spec text: the M-2 revision section for
  `ra_030_kernel_minimal` and `ra_059_conductor`, §5 for the other eleven. Mechanical check
  `scratch/L-statements/blockcheck.py`: every spec statement (`theorem` … `sorry`) is a
  byte-substring of the file (13/13), the file's theorem set equals the spec set, 0 lines over
  100 code points, 0 `axiom` / `native_decide` / `set_option`. Docstrings: the spec's first
  lines kept, then a locus line (section, equation tags, `B1-PUB.md` range) and the pdf prefix
  added as the brief asks; each definition's docstring gains its defining locus. Docstrings are
  not statement text; no ELAB-ADJUST was made.
- lake build #1: wait 2026-11-23T11:34:39Z (`tools/waitlean.sh`, cleared at once, no waits logged);
  build 11:34:39Z–11:34:58Z, `lake build RootAtlas.LevelLaw.Challenge`, exit 0,
  "Build completed successfully (8706 jobs)". Warnings: 13, of which 13 are `declaration uses 'sorry'`
  (one per theorem, 13); other warnings: 0; errors: 0; first error: none. GREEN.
- 2026-11-23T11:35:09Z — `Challenge.lean` sha256 8fc81d7149f8f5c035b88d63d9c39604e44bb335dee62983d5475a6e409d4617 (after the final green build;
  = `statement_sha256_draft`). No overlap with another seat's Lean process seen at the wait.
- 2026-11-23T11:35:34Z — `comparator.json` (13 names) and `formalization.yaml` (6 rows, all STATED, route
  printed; RA-022 beyond with the general theorem named; no count_held; no statement_sha256, no
  v2_signed) written; the yaml's theorem set equals comparator's. Challenge.lean unchanged since build #1.
- 2026-11-23T11:35:41Z — erratum to the line above: PyYAML is absent on the host, so the set check ran by
  text extraction (`grep` of the yaml's theorem lines vs comparator's names, `diff`): 13 = 13, equal;
  `count_held` / `statement_sha256:` / `v2_signed` lines in the yaml: 0.

# PHASE proofs (SEAT L, proofs)

- 2026-11-23T11:44:50Z — seat L (proofs) begun; brief `units/LevelLaw/SEAT-L-proofs.md` sha256
  dc85dcceb10652bd54cdb555179873141d0e24cbfc2f0cb9587fb3f803b31a16 (prefix checked).
  `shasum -a 256 Challenge.lean`: 8fc81d7149f8f5c035b88d63d9c39604e44bb335dee62983d5475a6e409d4617  Challenge.lean (= V₂-signed statement_sha256).
- 2026-11-23T11:53:12Z–11:53:21Z — scratch probe `scratch/L-proofs/t1.lean` (`lake env lean`, through
  `tools/waitlean.sh`, cleared at once): `decide +kernel` on the D = 57 bounded search (40 × 302 cases)
  and the y = v check; exit 0, 9.1 s real. `decide +kernel` is a kernel reduction (no generated axiom),
  not `native_decide`.
- Development written whole in scratch (`scratch/L-proofs/work.lean` = `head.lean` + the Challenge's
  definitions block, lines 25–56, copied byte-for-byte + `body.lean`), then iterated by `lake env lean`
  through `tools/waitlean.sh` (the theorems were not built one at a time; each scratch run elaborates all
  thirteen and reports every failing declaration):
  - run 1 12:09:42Z–12:09:59Z, exit 1 — first error: l. 94 `ring failed` (floorN trace, a linear_combination
    coefficient); others: `Int.induction_on` alternative names (zero/succ/pred), a ℤ division in
    `linear_combination … / 8` (RA-059), `map_zpow` not matching the Pell group's power, a stray `rfl`
    after a closing `rw` (RA-060 companion).
  - run 2 12:10:35Z–12:10:46Z, exit 1 — first error: l. 94 (coefficient sign); one unsolved goal in the
    unit-negation step (RA-059).
  - run 3 12:11:16Z–12:11:27Z, exit 1 — first error: l. 1159 unsolved goal (`Unitary.toUnits` of a negation;
    closed by `rfl` after `Units.val_neg`).
  - run 4 12:12:07Z–12:12:17Z, exit 0, first error: none; 0 `sorry`.
  Waits (`scratch/L-proofs/waits.log`): 12:11:01Z–12:11:16Z and 12:11:37Z–12:12:07Z on another seat's
  lean/lake; 12:14:12Z–12:14:42Z on lake/lean4export/comparator. Overlap seen: none (each wait cleared
  before our process started).
- lake build #1: wait/build 2026-11-23T12:12:28Z, `lake build RootAtlas.LevelLaw.Solution`, exit 0,
  end 12:12:44Z, "Build completed successfully (8706 jobs)"; first error: none. Comparator 12:12:51Z–12:13:26Z
  exit 0 "Your solution is okay!"; axioms 12:13:30Z: all thirteen [propext, Classical.choice, Quot.sound].
- 12:14Z — `ra_030_not_only` body changed from a term to `by exact ⟨…⟩` so every statement is followed by
  `:= by` as in the Challenge (mechanical check, Python `in` over the Challenge's thirteen
  `theorem … := by` blocks: 13/13 byte-substrings of Solution.lean; the definitions block, lines 25–56,
  a byte-substring; 1 `import` line, `import Mathlib`; 0 `sorry` / `admit` / `native_decide` /
  `set_option` / `axiom`; longest line 99 code points).
- lake build #2 (final): wait 2026-11-23T12:14:12Z, build 12:14:42Z–12:15:01Z,
  `lake build RootAtlas.LevelLaw.Solution`, exit 0, "Build completed successfully (8706 jobs)";
  errors 0; `declaration uses 'sorry'` 0; warnings 36 (deprecation of `push_neg`, unused hypothesis names
  in the restated statements, two `<;>` style lints); first error: none. GREEN.
- Comparator (final): `bash tools/comparator.sh RootAtlas/LevelLaw` through `tools/waitlean.sh`,
  2026-11-23T12:15:01Z–12:15:48Z, exit 0. Output (build lines and lint warnings elided):
  ```
  comparator.sh @ 2026-11-23T12:15:01Z · unit RootAtlas/LevelLaw · landrun <comparator>/scripts/fake-landrun.sh (the macOS shim: NOT sandboxed)
  WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec …/lean4export RootAtlas.LevelLaw.Challenge -- <the 13 names> propext Quot.sound Classical.choice …
  WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec …/lean4export RootAtlas.LevelLaw.Solution -- <the 13 names> propext Quot.sound Classical.choice …
  Running Lean default kernel on solution.
  Lean default kernel accepts the solution
  Your solution is okay!
  ```
  Full output: `scratch/L-proofs/comparator2.out`. Verdict: PASS (exit 0, "Your solution is okay!"; the macOS
  shim, not sandboxed — the tool says so).
- `#print axioms` (scratch `scratch/L-proofs/axioms.lean` = `import RootAtlas.LevelLaw.Solution` + 13 lines,
  `lake env lean`, 2026-11-23T12:15:48Z–12:15:54Z, exit 0):
  ```
  'RootAtlas.LevelLaw.ra_022_level_law_general' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.LevelLaw.ra_022_level_law' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.LevelLaw.ra_030_kernel_minimal' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.LevelLaw.ra_030_not_only' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.LevelLaw.ra_033_degree_dichotomy' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.LevelLaw.ra_033_families' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.LevelLaw.ra_033_eight' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.LevelLaw.ra_059_conductor' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.LevelLaw.ra_059_fundamental_unit' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.LevelLaw.ra_060_length_reading' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.LevelLaw.ra_060_companion' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.LevelLaw.ra_068_vacuous' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.LevelLaw.ra_068_seventeen' depends on axioms: [propext, Classical.choice, Quot.sound]
  ```
- Route notes: RA-033 — the degree clauses go through the minimal polynomial of μ = (√(t+2) + √(t−2))/2
  (upper bound from X⁴ − tX² + 1, resp. X² − kX + 1 / X² − mX − 1; lower bound from the ℚ-linear independence
  of 1, √(t+2), √(t−2), √(t²−4), proved from the irrationality of the three roots); the print reads the
  dichotomy off (3.47) and leaves the degree-4 count to the computed Verification. The eight IsFundUnit
  certificates (and D = 5, 17, RA-060 / RA-068) are proved by a descent (`ll_fund_of_min`: the least unit > 1
  generates the half-integer units, by `exists_mem_Ico_zpow` and closure of the unit pairs under product and
  inverse, parity from D ≡ 0, 1 (mod 4)) plus a bounded search decided by `decide +kernel`
  (`ll_fund_of_check`). RA-059 — no norm −1 is shown mod 4 (x² − 8y² ≡ x² ≢ 3), the print argues mod 8 ((6.12));
  "its fundamental unit is ε₈²" is proved through Mathlib's Pell generator for x² − 2y² = 1
  (`Pell.IsFundamental.eq_zpow_or_neg_zpow`, fundamental solution (3, 2)), the print's "hence". The other
  legs follow the printed proofs.
- Results: PROVED — ra_022_level_law_general, ra_022_level_law, ra_030_kernel_minimal, ra_030_not_only,
  ra_033_degree_dichotomy, ra_033_families, ra_033_eight, ra_059_conductor, ra_059_fundamental_unit,
  ra_060_length_reading, ra_060_companion, ra_068_vacuous, ra_068_seventeen (13/13). OPEN: none.
  STATEMENT-CHANGE-NEEDED: none. comparator.json unchanged (13 names).
- 2026-11-23T12:16:23Z — `shasum -a 256 Challenge.lean`: 8fc81d7149f8f5c035b88d63d9c39604e44bb335dee62983d5475a6e409d4617 (unchanged, = V₂-signed
  statement_sha256); Solution.lean sha256 9b31d23ed21613d1bfcec6b57e1eb677728d3de0186b55eff0f87b4b174ad3d3.
