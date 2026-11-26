# BUILD-LOG — unit RA-Parabolic (`RootAtlas/Parabolic`; legs RA-103, RA-104, RA-113)

Seat L (Lean coder), PHASE STATEMENTS, brief
`Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Parabolic/SEAT-L-statements.md`
(sha256 `1c44a2425eb1b93f246d0220f5504b8da2c1e7155c07e46d041128e434d8a6c9`, read 2026-11-23T11:23:47Z,
prefix equal to the dispatch's `1c44a2425eb1b93f`). Clocks from `date -u`. No git, no web.

- seat opened 2026-11-23T11:23:47Z; this file (first artefact) 2026-11-23T11:24Z
- digests read 2026-11-23T11:23:55Z by `shasum -a 256`, both equal to the brief's:
  - source `Orchestrator/Papers/B1/draft/B1-PUB.md`
    `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`
  - pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`
    `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`
- inputs read: the brief; `specs/RA-103.md` (V1-GREEN 11:11:23Z), `specs/RA-104.md`
  (V1-GREEN 11:11:23Z), `specs/RA-113.md` (V1-GREEN 11:21:42Z, after the M-2 repair; §5 as it
  now stands); `RiemannZeta/MatricesMobius/{comparator.json, formalization.yaml}` for the schema.
- theorem count from the specs' §5 Lean blocks: RA-103 8, RA-104 7, RA-113 5 — 20 in all.

## Builds
- **B1** 2026-11-23T11:25:15Z → 11:25:34Z — `lake build RootAtlas.Parabolic.Challenge` (after
  `tools/waitlean.sh`, no wait) · exit **0** · `Build completed successfully (8706 jobs)`,
  Challenge 15 s · first error: none · warnings: 20 × `declaration uses 'sorry'`, nothing else.
- **inspect 1** 2026-11-23T11:25:43Z → 11:25:46Z — scratch file `scratch/L-statements/inspect-1.lean`
  (outside the repo; `import RootAtlas.Parabolic.Challenge`, `#check` with `pp.fullNames`) via
  `lake env lean` · exit 0. `T`/`S` resolve to `ModularGroup.T`/`ModularGroup.S`; the
  SL(2, ℤ) → SL(2, ℝ) coercion of `ra_104_collapse` elaborates to
  `Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ)`; `k` of `ra_104_primitive` is `ℕ`; the
  images in PSL are `QuotientGroup.mk`; each statement reads as its spec.
- docstring reflow (no statement text touched): two docstring lines began with the words `theorem`
  (module docstring) and `class` (`ra_104_primitive`'s docstring), which a line-anchored
  declaration scan reads as declarations; both lines reflowed so no docstring line opens with a
  declaration keyword.
- **B2** 2026-11-23T11:26:16Z → 11:26:32Z — `lake build RootAtlas.Parabolic.Challenge` (after
  `tools/waitlean.sh`, no wait) · exit **0** · `Build completed successfully (8706 jobs)`,
  Challenge 12 s · first error: none · **Final.** Warning list, pasted:
  ```
  ⚠ [8706/8706] Built RootAtlas.Parabolic.Challenge (12s)
  warning: RootAtlas/Parabolic/Challenge.lean:41:8: declaration uses `sorry`
  warning: RootAtlas/Parabolic/Challenge.lean:48:8: declaration uses `sorry`
  warning: RootAtlas/Parabolic/Challenge.lean:54:8: declaration uses `sorry`
  warning: RootAtlas/Parabolic/Challenge.lean:59:8: declaration uses `sorry`
  warning: RootAtlas/Parabolic/Challenge.lean:68:8: declaration uses `sorry`
  warning: RootAtlas/Parabolic/Challenge.lean:79:8: declaration uses `sorry`
  warning: RootAtlas/Parabolic/Challenge.lean:85:8: declaration uses `sorry`
  warning: RootAtlas/Parabolic/Challenge.lean:91:8: declaration uses `sorry`
  warning: RootAtlas/Parabolic/Challenge.lean:101:8: declaration uses `sorry`
  warning: RootAtlas/Parabolic/Challenge.lean:109:8: declaration uses `sorry`
  warning: RootAtlas/Parabolic/Challenge.lean:117:8: declaration uses `sorry`
  warning: RootAtlas/Parabolic/Challenge.lean:124:8: declaration uses `sorry`
  warning: RootAtlas/Parabolic/Challenge.lean:133:8: declaration uses `sorry`
  warning: RootAtlas/Parabolic/Challenge.lean:141:8: declaration uses `sorry`
  warning: RootAtlas/Parabolic/Challenge.lean:148:8: declaration uses `sorry`
  warning: RootAtlas/Parabolic/Challenge.lean:155:8: declaration uses `sorry`
  warning: RootAtlas/Parabolic/Challenge.lean:163:8: declaration uses `sorry`
  warning: RootAtlas/Parabolic/Challenge.lean:170:8: declaration uses `sorry`
  warning: RootAtlas/Parabolic/Challenge.lean:182:8: declaration uses `sorry`
  warning: RootAtlas/Parabolic/Challenge.lean:196:8: declaration uses `sorry`
  Build completed successfully (8706 jobs).
  ```

## Checks (statements phase)
- 2026-11-23T11:26:32Z — `^theorem ` lines in `Challenge.lean`: 20; declaration scan
  (`def|abbrev|structure|class|instance|notation|axiom|set_option` at line start, `native_decide`)
  exit 1 (no hit); lines over 100 code points: none (perl count).
- theorem names equal across the three specs' §5 blocks, `Challenge.lean` and `comparator.json`
  (20 = 20 = 20, `diff` empty; lists in `scratch/L-statements/names-*.txt`).
- statement text: the theorem blocks of the specs' §5 Lean (docstrings dropped) and of
  `Challenge.lean` (docstrings dropped), extracted by `scratch/L-statements/stmt_extract.pl`,
  are byte-equal (`cmp` exit 0; both sha256 `44cad588…bde5`). **No SURFACE-CHANGE; no
  STATEMENT-CHANGE-NEEDED.** The `open` lines are the specs' (`open scoped MatrixGroups`,
  `open ModularGroup`).
- `comparator.json` parsed (python `json`, 20 names); `formalization.yaml` parsed (ruby `YAML`,
  3 rows, 20 theorems, all `STATED`, last key `statement_sha256_draft`).
- waits: `tools/waitlean.sh` ran before each of B1, inspect 1, B2 and cleared at once each time
  (no `waits.log` line written — the script writes only when it waits). No overlap seen.

## Digest (statements phase)
- `Challenge.lean` sha256 `cc802bbd0ab2cfa21cb85b29ec02d4273030d9c2dba22563422dfbaeb661742a`
  (taken 2026-11-23T11:26:42Z, after B2; file mtime 11:26:05Z) → `formalization.yaml`
  `statement_sha256_draft:`. pdf re-read at the same moment: `e08954fc…3e2e00f`, unchanged.
- No `Solution.lean` in this phase.

## Leg table
| leg | status | theorems |
|---|---|---|
| L:RA-103 | STATED | `ra_103_conj_formula`, `ra_103_eq_10_2`, `ra_103_ne_neg`, `ra_103_bijOn`, `ra_103_trace_two_infinite`, `ra_103_isConj_iff`, `ra_103_T_not_isConj_inv`, `ra_103_eq_10_3` |
| L:RA-104 | STATED | `ra_104_psl2r_two_classes`, `ra_104_rescale`, `ra_104_collapse`, `ra_104_eq_10_4`, `ra_104_merge`, `ra_104_primitive`, `ra_104_power` |
| L:RA-113 | STATED | `ra_113_eq_11_11`, `ra_113_traces`, `ra_113_letters`, `ra_113_minimal_hyperbolic`, `ra_113_elliptic_order_three` |

## Proofs phase (SEAT L-proofs, brief sha256 cce3ed91487333db…)
- 2026-11-23T11:34:36Z — phase opened. `Challenge.lean` sha256 at start: `cc802bbd0ab2cfa21cb85b29ec02d4273030d9c2dba22563422dfbaeb661742a` (equals the V₂-signed `statement_sha256`).
- inputs read: the brief; `Challenge.lean` (20 theorems); `formalization.yaml`; `comparator.json`;
  the specs' §4 (`specs/RA-103.md`, `RA-104.md`, `RA-113.md`); the printed proofs at
  `Orchestrator/Papers/B1/draft/B1-PUB.md` l. 3285–3344 and 3663–3679 (for the route notes).

### Exploration rounds (scratch, `lake env lean`, each after `tools/waitlean.sh`)
Scratch folder `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Parabolic/scratch/L-proofs/`.
The proofs were grown in cumulative scratch files (each one = the previous plus the next theorems),
compiled whole each round; clocks are the files' last-write times (`stat`), the run following within
seconds. First error of each failing round named; the round after it is the fix.
- s1 2026-11-23T11:37:58Z — `ra_103_conj_formula`: exit 1, first error `ring failed` (one
  `linear_combination` coefficient for all four entries) → per-entry `first | ring1 | linear_combination hd`: exit 0.
- s2 2026-11-23T11:41:14Z — + PSL lift lemmas, `ra_103_eq_10_2`, `ra_103_ne_neg`, `ra_103_isConj_iff`,
  `ra_103_T_not_isConj_inv`, `ra_104_rescale`, `ra_104_eq_10_4`, `ra_104_merge`, `ra_104_power`:
  first run exit 1, first error `unsolved goals … (diagonal fun x => -1) = -1` (centre lemma), then
  name ambiguities `zpow_neg_one` / `inv_zpow'` under `open Matrix` → `_root_.`: exit 0.
- s3 2026-11-23T11:43:21Z — + Step 3 (kernel-vector conjugation), `ra_103_bijOn`,
  `ra_103_trace_two_infinite`, `ra_103_eq_10_3`: first error `rewrite failed … det` (wrong `det_coe`
  resolved) → full name; then `isConj_one_left` → `isConj_one_right`; then the `mapGL` matrix
  through `SpecialLinearGroup.map_apply_coe`: exit 0.
- s4 2026-11-23T11:47:19Z — + RA-104 over ℝ (`ra_104_psl2r_two_classes`, `ra_104_collapse`) and
  `ra_104_primitive`: first error `No goals to be solved` (a `ring` after `field_simp`), then
  `zpow_mul` ambiguity, then `linarith failed` in the `jk = ±1, k ≥ 2` step → split on the sign of
  `j`: exit 0.
- s5 2026-11-23T11:48:52Z — + RA-113 (all five): first error `rewrite failed … coe 1` → full name
  `SpecialLinearGroup.coe_one`; `Int.ediv_add_emod` → `Int.mul_ediv_add_emod`: exit 0.
- s6 2026-11-23T11:51:02Z — lint tidy (unused simp arguments, long lines); no proof change.

### Builds of the module
`Solution.lean` is assembled from the last scratch file by `scratch/L-proofs/assemble.py`: each
theorem's docstring and statement are copied from `Challenge.lean` (from `/--` to `:= by`), each
proof opens `open Matrix Matrix.SpecialLinearGroup in` at tactic level, and the private `ra_aux_`
helpers sit in `section … open Matrix Matrix.SpecialLinearGroup … end` blocks, so no `open` beyond
the Challenge's two is in scope at any theorem statement.
- **P1** 2026-11-23T11:50:20Z → 11:50:39Z — `lake build RootAtlas.Parabolic.Solution` · exit **0** ·
  `Build completed successfully (8706 jobs)` · first error: none · warnings: style linters only
  (32 lines; no `declaration uses 'sorry'`).
- **P2** 2026-11-23T11:51:02Z → 11:51:21Z — same command after the lint tidy · exit **0** ·
  `Build completed successfully (8706 jobs)` · first error: none · remaining warnings: flexible
  `simp` (3 sites), `(tac1; tac2)` (2), and `h0`/`h1`/`h2` unused in `ra_104_power` — those three
  names are the frozen statement's and stay.

### Checks
- 2026-11-23T11:51Z — statement text: `scratch/L-proofs/stmt_heads.pl` prints each theorem's own
  docstring and statement (`/--` … `:= by`) in name order from both files: 20 = 20, `cmp` exit 0,
  both sha256 `f43d8b21391acdeb95a33245c05333c3876d345f5f22ba649317a8f8ae6f0284`. The Challenge's
  non-theorem lines `open scoped MatrixGroups`, `open ModularGroup`, `namespace RootAtlas.Parabolic`,
  `end RootAtlas.Parabolic` appear in `Solution.lean` byte for byte (lines 27, 28, 30, 970).
- `/usr/bin/grep -n 'sorry\|admit\|native_decide\|^axiom\|set_option' Solution.lean` → exit 1 (no hit).
- **#print axioms** 2026-11-23T11:51:41Z → 11:51:44Z — `scratch/L-proofs/axioms.lean`
  (`import RootAtlas.Parabolic.Solution`, the 20 names of `comparator.json`) by `lake env lean`, exit 0:
  ```
  'RootAtlas.Parabolic.ra_103_conj_formula' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Parabolic.ra_103_eq_10_2' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Parabolic.ra_103_ne_neg' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Parabolic.ra_103_bijOn' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Parabolic.ra_103_trace_two_infinite' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Parabolic.ra_103_isConj_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Parabolic.ra_103_T_not_isConj_inv' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Parabolic.ra_103_eq_10_3' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Parabolic.ra_104_psl2r_two_classes' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Parabolic.ra_104_rescale' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Parabolic.ra_104_collapse' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Parabolic.ra_104_eq_10_4' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Parabolic.ra_104_merge' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Parabolic.ra_104_primitive' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Parabolic.ra_104_power' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Parabolic.ra_113_eq_11_11' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Parabolic.ra_113_traces' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Parabolic.ra_113_letters' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Parabolic.ra_113_minimal_hyperbolic' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Parabolic.ra_113_elliptic_order_three' depends on axioms: [propext, Classical.choice, Quot.sound]
  ```
- **Comparator** 2026-11-23T11:51:47Z → 11:52:15Z — `bash tools/comparator.sh RootAtlas/Parabolic`,
  exit **0**; landrun: the macOS shim, NOT sandboxed (its first line); last lines:
  ```
  Running Lean default kernel on solution.
  Lean default kernel accepts the solution
  Your solution is okay!
  ```
  (full output: `scratch/L-proofs/comparator.out`).
- waits: `tools/waitlean.sh` ran before every `lake`/`lean`/Comparator command; one wait logged,
  2026-11-23T11:48:20Z on `lean:12077 lake:12024` (another unit's run), clear 11:48:35Z
  (`scratch/L-proofs/waits.log`). No other overlap seen.

### Route notes
- ROUTE-NOTE L:RA-103 — Step 3 (`ra_103_bijOn`'s surjectivity) is carried in matrix form: the fixed
  cusp of a trace-2 parabolic is taken as the primitive integer kernel vector (p, q) of g − 1 (a
  nonzero column of g − 1 divided by its gcd) and completed to an SL(2, ℤ) conjugator by Bézout,
  in place of mathlib's OnePoint fixed-point and transitivity lemmas; same argument as printed.
- ROUTE-NOTE L:RA-104 — `ra_104_psl2r_two_classes`: the remark prints the collapse only; the proof
  supplies the reduction of every real parabolic to [[1, s], [0, 1]] (kernel-vector conjugation over
  ℝ, then diag(μ, μ⁻¹)) and the separation of the two classes (conjugacy of [T] to [T⁻¹] in
  PSL(2, ℝ) would need a² = −1 or 2 = −2).
- ROUTE-NOTE L:RA-104 — `ra_104_primitive`: the printed "immediate from rigidity" gives the power
  half; that T and T⁻¹ are no proper power of ANY element of PSL(2, ℤ) is proved by centraliser: a
  root y of ±Tⁿ commutes with T, so its lift is ±Tʲ with jk = n, impossible for n = ±1, k ≥ 2.
- ROUTE-NOTE L:RA-113 — `ra_113_minimal_hyperbolic` (no printed proof): every trace-3 element of
  SL(2, ℤ) is conjugate to T T′ = [[2, 1], [1, 1]] by descent on |c| — conjugation by Tᵏ brings
  |a − d| ≤ |c|, conjugation by S replaces c by −b while |b| < |c|, and at |a − d| ≤ |c| ≤ |b| the
  identity (a − d)² + 4bc = 5 leaves bc = 1, (a − d)² = 1: four matrices, conjugate to T T′ by 1,
  T⁻¹, S and S T⁻¹. Trace −3 enters through −g, the same PSL element.

### Leg table (proofs phase)
| leg | status | theorems |
|---|---|---|
| L:RA-103 | PROVED | all 8 |
| L:RA-104 | PROVED | all 7 |
| L:RA-113 | PROVED | all 5 |

No STATEMENT-CHANGE-NEEDED; no OPEN.

### Digest (proofs phase)
- `Challenge.lean` sha256 at start (11:34:36Z) and at end (2026-11-23T11:53:06Z):
  `cc802bbd0ab2cfa21cb85b29ec02d4273030d9c2dba22563422dfbaeb661742a` — unchanged, equal to `statement_sha256`.
- `Solution.lean` sha256 `ab2795dda85edc3fcedf10d9bd8319fe3375975a1c8203d9f038d6781c8c2b26` (970 lines).
- `formalization.yaml` at 2026-11-23T11:53:19Z: the three rows `status: "PROVED"`; `proofs_phase:` appended with `closed: "2026-11-23T11:52:15Z"` (the Comparator pass clock) and the printed axioms; the lines `statement_sha256_draft:`, `statement_sha256:`, `v2_signed:` byte-unchanged (sha256 of the three lines before and after: `270b3b96…311d` both).
