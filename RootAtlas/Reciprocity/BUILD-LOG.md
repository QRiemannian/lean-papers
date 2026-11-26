# BUILD-LOG — RootAtlas/Reciprocity

## PHASE statements (SEAT L, brief sha256 394da473c8b89b53…)

- 2026-11-23T11:52:20Z seat start. Digests read by shasum -a 256:
  - source `Orchestrator/Papers/B1/draft/B1-PUB.md`: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 (matches brief)
  - pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`: e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f (matches brief)
  - probe `scratch/M-2/probe.lean`: 73315c34091fae2bc692e131f2925f39a0f7d5d8823eacad4c25f258db8890d2 (matches brief)
- inputs read: the brief `units/Reciprocity/SEAT-L-statements.md` (sha256 394da473c8b89b53b2ebc709870966c4b4ca20a0cc31b3af206f4708e42eeee3, prefix equal to the dispatch's); `specs/RA-069.md`, `RA-070.md`, `RA-073.md`, `RA-074.md`, `RA-077.md` (each `V1: V1-GREEN 2026-11-23T11:40:25Z`) and `RA-072.md` (`V1: V1-GREEN 2026-11-23T11:49:45Z` after its first `V1-DRIFT`; §5 as repaired by M-2); `specs/_UNIT-RA-Reciprocity.md`; `RootAtlas/Realization/{comparator.json, formalization.yaml}` and `RiemannZeta/MatricesMobius/{comparator.json, formalization.yaml}` for the schema.
- theorem count from the specs' §5 Lean blocks (`scratch/L-statements/blocks.py`): RA-069 10, RA-070 2, RA-072 2, RA-073 6, RA-074 3, RA-077 3 — 26, equal to M's unit summary; definitions 7 (RA-069 3, RA-070 4).
- `Challenge.lean` assembled by `scratch/L-statements/gen.py`: `import Mathlib`, module docstring (the conventions), `open scoped MatrixGroups UpperHalfPlane`, `namespace RootAtlas.Reciprocity`, the two definitions blocks copied whole (RA-069's then RA-070's; the seven definitions contiguous, each docstring the spec's, naming its defining locus), then the 26 theorems in spec order, `end RootAtlas.Reciprocity`. Each theorem's spec docstring is kept and gains a second paragraph: `L:RA-<id>` · section, statement number / equation tags · `B1-PUB.md` line range · pdf `e08954fc` page (pages from M's `scratch/M/pdf.txt`). No other declaration.

## Builds
- **B1** 2026-11-23T11:54:20Z → 2026-11-23T11:54:37Z — `lake build RootAtlas.Reciprocity.Challenge` (after `pgrep -f 'check[.]sh --allow-dirty'` printed nothing, exit 1, and `tools/waitlean.sh` returned at once — no wait, `waits.log` not created) · exit **0** · `Build completed successfully (8706 jobs).` · first error: none · warnings: 26 × `declaration uses 'sorry'`, 0 other. The full warning list:
```
warning: RootAtlas/Reciprocity/Challenge.lean:77:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:87:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:96:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:104:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:113:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:121:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:128:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:136:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:145:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:154:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:161:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:169:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:176:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:182:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:201:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:210:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:218:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:227:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:235:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:244:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:254:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:264:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:273:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:281:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:291:8: declaration uses `sorry`
warning: RootAtlas/Reciprocity/Challenge.lean:301:8: declaration uses `sorry`
```

## Statement text against the specs
- containment (`scratch/L-statements/contain.py` → `contain.out`, 2026-11-23T11:54:48Z):
```
RA-069 block 1: whole-block CONTAINED
RA-069 block 2: whole-block not contained (docstring paragraphs added)
RA-070 block 1: whole-block CONTAINED
RA-070 block 2: whole-block not contained (docstring paragraphs added)
RA-072 block 1: whole-block not contained (docstring paragraphs added)
RA-073 block 1: whole-block not contained (docstring paragraphs added)
RA-074 block 1: whole-block not contained (docstring paragraphs added)
RA-077 block 1: whole-block not contained (docstring paragraphs added)
whole blocks contained: 2 of 8
declarations byte-identical (text) with spec docstring as prefix: 33 of 33
Challenge declarations: 33 (extra: [])
summary definitions block: first line 'import Mathlib' is Challenge line 1: True ; remainder (open … InvertedOnAxis) contained: True
added paragraphs cut: 26 ; whole blocks contained in the cut text: 8 of 8
```
  Reading: the two definitions blocks are contained whole; each of the 33 declarations (26 theorems + 7 definitions) is byte-identical to its spec text from its header line to `sorry`/its last line, and each spec docstring is the first paragraph of the Challenge docstring; with the 26 added locus paragraphs cut back, all 8 spec blocks are contained whole; the unit summary's definitions block is contained with the module docstring between its `import Mathlib` line and the rest.
- **No SURFACE-CHANGE**: every statement and definition elaborated as written. **No STATEMENT-CHANGE-NEEDED.**
- line check: 0 lines over 100 code points (Python count in `gen.py`).

## Records
- `comparator.json`: challenge `RootAtlas.Reciprocity.Challenge`, solution `RootAtlas.Reciprocity.Solution`, 26 theorem names (equal, in order, to the file's theorems), permitted axioms propext / Quot.sound / Classical.choice, `enable_nanoda` false.
- `formalization.yaml`: six rows STATED; route printed (RA-069, RA-072, RA-073, RA-074, RA-077) / other (RA-070); beyond false for all six; no `count_held`; the seven definitions with their loci; last line `statement_sha256_draft` = `885736c73f2e6d0258b71b141b37dc15af85b0afb3b062194eed44bf2e0bfdb0` (`shasum -a 256 Challenge.lean`, 2026-11-23T11:55:33Z).
- no `Solution.lean` written (this phase); `RootAtlas.lean` not touched.

## PHASE proofs (SEAT L, brief sha256 ce419bb1b33b7c4088c5e6797079d44e2ad382f5066a4a2151d1f3f9bf4c3ea1)

- 2026-11-23T12:06:48Z phase open. Challenge digest at start (`shasum -a 256 RootAtlas/Reciprocity/Challenge.lean`): `885736c73f2e6d0258b71b141b37dc15af85b0afb3b062194eed44bf2e0bfdb0` — equal to the signed `statement_sha256` (`885736c7…0bfdb0`). `pgrep -f 'check[.]sh --allow-dirty'` printed nothing (exit 1). Scratch: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Reciprocity/scratch/L-proofs/`.
- Development in scratch (`scratch/L-proofs/`), each run `lake env lean <file>` behind `tools/waitlean.sh` and the `check[.]sh` poll: `probe1.lean`/`t1.lean` (API probes, 12:06–12:07Z), `t2.lean` RA-069 and the axis helpers (12:11Z one error round, then clean 12:11Z; `#print axioms` of `ra_069_axis_i`/`ra_069_through_i` the three standard axioms, 12:12Z), `t3.lean` the conjugation identity `ra_aux_F_conj` (12:13–12:14Z, clean on the second form), `t4.lean` RA-070 (12:17–12:19Z, two error rounds, then clean; axioms of both RA-070 theorems the three standard axioms), `t5.lean` RA-072, RA-073, RA-074, RA-077 (12:21–12:23Z, three error rounds, then clean). The module was then assembled by `scratch/L-proofs/gen_solution.py` (Challenge statement text and docstrings taken from `Challenge.lean` itself; the definitions block taken from `Challenge.lean` itself) and built once as a whole — the per-leg checks were the scratch runs, not separate module builds.
- **ROUTE-NOTE RA-070** — torsion lemma by route (b), the fundamental domain: `ra_aux_torsion` takes `J` with `J² = -1` (so `tr J = 0`, `c ≠ 0`; for `c < 0` it works with `-J`), its fixed point `(a + i)/c`, moves it into `ModularGroup.fd` by `ModularGroup.exists_smul_mem_fd`, and shows a trace-0 element of square `-1` fixing a point of 𝒟 is `±S` (`ra_aux_fix_fd`: `c x = a`, `c² y² = 1`, `|x| ≤ 1/2`, `x² + y² ≥ 1` force `c² = 1`, `a = 0`). The cycle of Theorem 7.1: (i) ⇔ (iii) through the axis characterisation `z ∈ axis M ↔ c|z|² + (d - a) Re z - b = 0` (`ra_aux_mem_axis`) and its transport `F (γ⁻¹Mγ) z = |cz + d|² · F M (γ • z)` (`ra_aux_F_conj`) with (7.5) at `i`; (iii) ⇒ (iv) with `J = S`, `p = i`; (iv) ⇒ (ii) by `g⁻¹Jg`; (ii) ⇒ (iii) by Step 3 in entries (`g M = M⁻¹ g` gives `c (tr g) = 0`, `c ≠ 0`, so `tr g = 0` and `g² = -1`; the `-M⁻¹` reading is excluded by the trace) and the torsion lemma (`δ g δ⁻¹ = ±S` makes `δ M δ⁻¹` satisfy (7.3), hence symmetric). The fixed point of `J` on the axis is not used. `ra_070_threads_class`: conjugation by `ra_aux_F_conj`, the sign by `IsBdryFix (-M) r ↔ IsBdryFix M r`.
- No ROUTE-NOTE for the printed legs: RA-069 by the printed algebra ((7.4) and Vieta from two distinct fixed points; the two fixed points `((a - d) ± √(tr² - 4))/2c` exhibited for `ra_069_axis_i`'s converse); RA-073 by (7.12) and Theorem 7.1 (i) ⇔ (iii) with the symmetric matrix `[[(t + s)/2, b], [b, (t - s)/2]]`, the two-squares form through `Nat.eq_sq_add_sq_iff` (its `q ∈ n.primeFactors` form turned into the all-primes form); RA-074's threading clause by the matrix `[[u² + 1, u], [u, 1]]`, which is Theorem 7.4's construction at `(s, b) = (u², u)`; RA-072 and RA-077 by computation.
- **B2** 2026-11-23T12:24:25Z → 2026-11-23T12:24:35Z — `lake build RootAtlas.Reciprocity.Solution` (after `tools/waitlean.sh`, which logged a wait 12:23:54Z–12:24:25Z on a sibling's lake/comparator, and the `check[.]sh` poll printing nothing) · exit **0** · `Build completed successfully (8706 jobs).` · first error: none · warnings 30, all linters: 26 style lints (flexible `simp` before a closing tactic, `show` changing the goal) and 2 unused-variable notes on Challenge-statement hypotheses (`ht` of `ra_073_two_squares`, `hu` of `ra_074_trace_eta` — the statements carry them, the proofs need them not); 0 `sorry`. Output: `scratch/L-proofs/build1.out`.
- Solution checks (by command, 2026-11-23T12:26:33Z): `/usr/bin/grep -c -E '\bsorry\b|\badmit\b|native_decide|^axiom|set_option' Solution.lean` → `0`; one `import` line, `import Mathlib`; one `namespace RootAtlas.Reciprocity`, one `end RootAtlas.Reciprocity`.
- **Definitions block** (the `open scoped` line through the last line of `InvertedOnAxis`, 37 lines, extracted from each file by the same awk range): `cmp scratch/L-proofs/defs_challenge.txt scratch/L-proofs/defs_solution.txt` → exit 0, no output; both sha256 `ece3063569b81a8a7c0d3bd9dd071c865d840f95a1dd802401fb07dad6dbc30b`.
- **Statement text**: each of the 26 Challenge blocks (docstring through `:= by`) found verbatim in `Solution.lean` (Python `in` test): 26 of 26; theorem declarations in `Solution.lean`: 26.
- `#print axioms` (`scratch/L-proofs/axioms.lean`: `import RootAtlas.Reciprocity.Solution` + 26 lines; `lake env lean`, 12:25:00Z → 12:25:03Z, exit 0):
```
'RootAtlas.Reciprocity.ra_069_S' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_069_conj_inv' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_069_symm_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_069_neg_reading' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_069_psl_reading' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_069_fixed_points' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_069_root_product' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_069_b_eq_c' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_069_through_i' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_069_axis_i' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_070_equivalences' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_070_threads_class' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_072_det' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_072_half_turns' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_073_symmetric_core' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_073_even_leg' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_073_criterion' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_073_odd' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_073_even' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_073_two_squares' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_074_witness' depends on axioms: [propext, Quot.sound]
'RootAtlas.Reciprocity.ra_074_trace_eta' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_074_threads' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_077_fifteen' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_077_thirtynine' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Reciprocity.ra_077_gaussian' depends on axioms: [propext, Classical.choice, Quot.sound]
```
  25 × `[propext, Classical.choice, Quot.sound]`, 1 × `[propext, Quot.sound]` (`ra_074_witness`, a subset); `sorryAx` 0.

## Comparator (by hand: `bash tools/comparator.sh RootAtlas/Reciprocity`, 2026-11-23T12:25:08Z → 12:25:40Z, exit **0**)
The macOS landrun shim ran (not sandboxed; the output says so). Full output (229 lines; the omitted lines are the Solution build's 30 linter warnings listed under B2): `scratch/L-proofs/comparator.out`. First line and last lines:
```
comparator.sh @ 2026-11-23T12:25:08Z · unit RootAtlas/Reciprocity · landrun <comparator>/scripts/fake-landrun.sh (the macOS shim: NOT sandboxed)
Building RootAtlas.Reciprocity.Challenge
Build completed successfully (8706 jobs).
Building RootAtlas.Reciprocity.Solution
Build completed successfully (8706 jobs).
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec …/lean4export RootAtlas.Reciprocity.Solution -- RootAtlas.Reciprocity.ra_069_S … RootAtlas.Reciprocity.ra_077_gaussian propext Quot.sound Classical.choice Nat.add … eagerReduce
Exporting #[RootAtlas.Reciprocity.ra_069_S, …, RootAtlas.Reciprocity.ra_077_gaussian, propext, Quot.sound, Classical.choice, …] from RootAtlas.Reciprocity.Solution
Running Lean default kernel on solution.
Lean default kernel accepts the solution
Your solution is okay!
```
`comparator.json` unchanged (its 26 names are the Solution's).

## Waits
`scratch/L-proofs/waits.log`: 28 lines, eight waiting stretches between 12:11:17Z and 12:24:25Z (15, 91, 30, 30, 60, 16, 30 and 31 s by the log's clocks) on sibling seats' `lean`/`lake`/`lean4export`/`comparator` processes, each closed by a `clear` line; no overlap observed from this seat's side (every command here started after a clear). The `check[.]sh --allow-dirty` poll printed nothing before every Lean command.

## Records and close
- `formalization.yaml`: the six rows `status: "PROVED"`; block `proofs_phase:` appended (`closed: "2026-11-23T12:27:00Z"`, axioms as printed, the Comparator reading, the RA-070 route pointer); the three freeze lines (`statement_sha256_draft`, `statement_sha256`, `v2_signed`) byte-equal to before (sha256 of the three lines before and after: `c69d223b…38061` both; the prior file kept at `scratch/L-proofs/formalization.before-proofs.yaml`). `route:` and `beyond:` unchanged.
- No `STATEMENT-CHANGE-NEEDED`; no `OPEN`. `Challenge.lean`, `comparator.json`, `lean-papers/RootAtlas.lean` not touched.
- 2026-11-23T12:27:07Z phase close. Challenge digest at end: `885736c73f2e6d0258b71b141b37dc15af85b0afb3b062194eed44bf2e0bfdb0` — equal to the signed `statement_sha256` and to the digest at the start. `Solution.lean` sha256 `9e83e840ff505bd6a7abc6b74ef53b981edc3ed3a5d4768e89c3f3b04ca66f44` (1056 lines).
