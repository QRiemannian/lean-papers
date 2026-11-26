# BUILD-LOG — RootAtlas/CorrectedMinimizers (leg RA-048a-min-ce)

## Phase statements (seat L)

- 2026-11-24T13:06:06Z phase opened.
- edition_read: source Orchestrator/Papers/B1/draft/B1-PUB.md sha256 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 (4068 lines) at 2026-11-24T13:06:06Z
- edition_read: pdf qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf sha256 cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a at 2026-11-24T13:06:06Z
- Spec read: `specs/RA-048a-min-ce.md` §5, read down to the line above its `V1:` line (`awk '/^V1:/{exit} {print}'`); §5 proposes 4 theorems (`/usr/bin/grep -c '^theorem '` on the extracted §5 block = 4): `ra_048a_min_ce_one`, `ra_048a_min_ce_two`, `ra_048a_min_ce_ge3`, `ra_048a_min_ce_inverse`.
- Definitions read: `specs/_UNIT-RA-CorrectedMinimizers.md` §"Definitions" (one lean block, 8 declarations: `RMat` abbrev; `S`, `T`, `R`, `G5R`, `IsWord`, `word`, `IsMinimizer` defs); open line `open scoped goldenRatio`.
- probe-vs-spec diff: `import Mathlib` + `open scoped goldenRatio` + namespace + the summary's block + a blank line + the spec's §5 block + a blank line + `end`, assembled by awk from the two spec files (`scratch/L-statements/assembled.lean`), against `scratch/M/probe.lean`: `diff` exit 0 — byte-identical. The probe was then used only as the cross-check; the Challenge's code is taken from the two spec files.
- Challenge.lean written: the module docstring (edition digests, the sign convention, the range), `open scoped goldenRatio`, the namespace, the summary's block, the spec's §5 theorems, `end`. Docstrings only: each of the 8 definition docstrings gained two lines (corrected-edition prefix `4d107d33`, pdf prefix `cd949595`, the summary's path) and each of the 4 theorem docstrings gained two lines (`L:RA-048a-min-ce`, the prefixes, `specs/RA-048a-min-ce.md` §5). Code with docstrings stripped vs the assembled spec text: 32 code lines each, equal (`scratch/L-statements/code-diff.out`). No SURFACE-CHANGE: every statement and every definition elaborates as written.
- Lines over 100 code points in Challenge.lean: 0 (python `len` on each line).
- 2026-11-24T13:06:50Z waitlean (no wait: no `waits.log` line written) then `lake build RootAtlas.CorrectedMinimizers.Challenge` — end 2026-11-24T13:07:33Z, exit 0, first error: none; 4 `sorry` warnings, nothing else (first draft, before the docstring lines were added).
- 2026-11-24T13:08:18Z waitlean (no wait) then `lake build RootAtlas.CorrectedMinimizers.Challenge` — end 2026-11-24T13:08:52Z, exit 0, first error: none. Final build's warning list:

```
warning: RootAtlas/CorrectedMinimizers/Challenge.lean:91:8: declaration uses `sorry`
warning: RootAtlas/CorrectedMinimizers/Challenge.lean:98:8: declaration uses `sorry`
warning: RootAtlas/CorrectedMinimizers/Challenge.lean:105:8: declaration uses `sorry`
warning: RootAtlas/CorrectedMinimizers/Challenge.lean:115:8: declaration uses `sorry`
```

- sorry warnings 4 · theorems 4 (`/usr/bin/grep -c 'declaration uses `sorry`'` on the build log; `/usr/bin/grep -c '^theorem '` on Challenge.lean).
- Challenge.lean sha256 29c10d50207c0cde4da2e794955a79082d3865b95ad79f087b50d6160a5b7f49 (recorded as `statement_sha256_draft` in formalization.yaml).
- Root names: nothing declared outside `RootAtlas.CorrectedMinimizers`; no `ZPhi`, `G5`, `instDecidableEqZPhi` at the root. No `axiom`, no `native_decide`, no `set_option`. Imports: `import Mathlib` only.
- comparator.json and formalization.yaml written; no Solution.lean in this phase.
- 2026-11-24T13:09:09Z phase statements closed: leg L:RA-048a-min-ce STATED (4 theorems).

## Phase proofs (seat L)

- 2026-11-24T13:16:11Z phase opened. Verdict-word count before the first write (`/usr/bin/grep -c -E` over Challenge.lean, formalization.yaml, BUILD-LOG.md): 0 · 0 · 0.
- edition_read: source Orchestrator/Papers/B1/draft/B1-PUB.md sha256 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 at 2026-11-24T13:16:18Z
- edition_read: pdf qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf sha256 cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a at 2026-11-24T13:16:18Z
- Challenge.lean sha256 (first reading, 2026-11-24T13:16:11Z): 29c10d50207c0cde4da2e794955a79082d3865b95ad79f087b50d6160a5b7f49 — equal to `statement_sha256` in formalization.yaml.
- PRELUDE-RULE RA-CorrectedMinimizers: Solution imports Mathlib, RootAtlas.Golden.Solution, G5.Ring.Solution, G5.Ladder.Solution (no Challenge module).
- Scratch elaboration 2026-11-24T13:21:27Z–13:21:38Z: `lake env lean scratch/L-proofs/probe.lean` (the four proofs together), exit 0, no error; two warnings, the unused range hypotheses `hk`, `hk'` of `ra_048a_min_ce_inverse` (the identity holds at every k).
- Solution.lean assembled by `scratch/L-proofs/assemble.py`: the Challenge's block from `open scoped goldenRatio` to the line above the first theorem docstring copied as a contiguous slice (byte-identical, checked by substring); each theorem's docstring and statement text copied, only the `sorry` line replaced.
- 2026-11-24T13:22:07Z waitlean (waited on lean:32502 lake:32480, clear 13:22:22Z) then `lake build RootAtlas.CorrectedMinimizers.Solution` — 2026-11-24T13:22:22Z–13:22:40Z, exit 0, first error: none (the four theorems in one build; the probe had elaborated them together). Warnings in `Solution.lean`: two, `Solution.lean:335:40` `hk` and `:335:53` `hk'` not referenced (the range hypotheses of `ra_048a_min_ce_inverse`; the identity holds at every k); every other warning in the log is a replay of the imported `G5/WordLevel` and `G5/Group` Solutions. Full log `scratch/L-proofs/build1.log`.
- sorry warnings in the final build: 0 (`/usr/bin/grep -c 'declaration uses `sorry`'` on `scratch/L-proofs/build1.log`) — beside the statements phase's 4. `Solution.lean` carries no `sorry`, `admit`, `native_decide`, `axiom`, `set_option` (`/usr/bin/grep -c -E` = 0).
- Solution.lean sha256 a68d34e781af67386a5d44b26f79ed5897e924364661e977d39bb1f0b609f3c3 (354 lines; 21 helper declarations `ra_aux_…`, all `private`).
- 2026-11-24T13:22:46Z waitlean (waited on lean:32788 lake:32763, clear 13:23:01Z) then `lake env lean scratch/L-proofs/axioms.lean` — 13:23:01Z–13:23:04Z, exit 0:

```
'RootAtlas.CorrectedMinimizers.ra_048a_min_ce_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.CorrectedMinimizers.ra_048a_min_ce_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.CorrectedMinimizers.ra_048a_min_ce_ge3' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.CorrectedMinimizers.ra_048a_min_ce_inverse' depends on axioms: [propext, Classical.choice, Quot.sound]
```

- 2026-11-24T13:23:08Z waitlean (no wait) then `bash tools/comparator.sh RootAtlas/CorrectedMinimizers` — 13:23:08Z–13:23:39Z, exit 0, last line `Your solution is okay!` (landrun: the macOS shim, not sandboxed). Output (`scratch/L-proofs/comparator.out`, 97 lines):

```
comparator.sh @ 2026-11-24T13:23:08Z · unit RootAtlas/CorrectedMinimizers · landrun <comparator>/scripts/fake-landrun.sh (the macOS shim: NOT sandboxed)
Building RootAtlas.CorrectedMinimizers.Challenge
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec lake build RootAtlas.CorrectedMinimizers.Challenge
⚠ [8706/8706] Replayed RootAtlas.CorrectedMinimizers.Challenge
warning: RootAtlas/CorrectedMinimizers/Challenge.lean:91:8: declaration uses `sorry`
warning: RootAtlas/CorrectedMinimizers/Challenge.lean:98:8: declaration uses `sorry`
warning: RootAtlas/CorrectedMinimizers/Challenge.lean:105:8: declaration uses `sorry`
warning: RootAtlas/CorrectedMinimizers/Challenge.lean:115:8: declaration uses `sorry`
Build completed successfully (8706 jobs).
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec <comparator>/.lake/packages/lean4export/.lake/build/bin/lean4export RootAtlas.CorrectedMinimizers.Challenge -- RootAtlas.CorrectedMinimizers.ra_048a_min_ce_one RootAtlas.CorrectedMinimizers.ra_048a_min_ce_two RootAtlas.CorrectedMinimizers.ra_048a_min_ce_ge3 RootAtlas.CorrectedMinimizers.ra_048a_min_ce_inverse propext Quot.sound Classical.choice Nat.add Nat.sub Nat.mul Nat.pow Nat.gcd Nat.div Nat.mod Nat.beq Nat.ble Nat.land Nat.lor Nat.xor Nat.shiftLeft Nat.shiftRight String.ofList Char.ofNat List eagerReduce
Exporting #[RootAtlas.CorrectedMinimizers.ra_048a_min_ce_one, RootAtlas.CorrectedMinimizers.ra_048a_min_ce_two, RootAtlas.CorrectedMinimizers.ra_048a_min_ce_ge3, RootAtlas.CorrectedMinimizers.ra_048a_min_ce_inverse, propext, Quot.sound, Classical.choice, Nat.add, Nat.sub, Nat.mul, Nat.pow, Nat.gcd, Nat.div, Nat.mod, Nat.beq, Nat.ble, Nat.land, Nat.lor, Nat.xor, Nat.shiftLeft, Nat.shiftRight, String.ofList, Char.ofNat, List, eagerReduce] from RootAtlas.CorrectedMinimizers.Challenge
Building RootAtlas.CorrectedMinimizers.Solution
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec lake build RootAtlas.CorrectedMinimizers.Solution
⚠ [8709/8717] Replayed G5.WordLevel.Solution
warning: G5/WordLevel/Solution.lean:327:36: Variable name `hw` is not explicitly referenced.

Hint: The binding can be removed (if unused) or named `_` (if used implicitly). Alternatively, prefix the name with `_` to silence this warning:
  [apply] _hw

Note: This linter can be disabled with `set_option linter.unusedVariables false`
warning: G5/WordLevel/Solution.lean:347:35: Variable name `hw` is not explicitly referenced.

Hint: The binding can be removed (if unused) or named `_` (if used implicitly). Alternatively, prefix the name with `_` to silence this warning:
  [apply] _hw

Note: This linter can be disabled with `set_option linter.unusedVariables false`
⚠ [8710/8717] Replayed G5.Group.Solution
warning: G5/Group/Solution.lean:549:53: Used `tac1 <;> tac2` where `(tac1; tac2)` would suffice

Note: This linter can be disabled with `set_option linter.unnecessarySeqFocus false`
warning: G5/Group/Solution.lean:553:86: Used `tac1 <;> tac2` where `(tac1; tac2)` would suffice

Note: This linter can be disabled with `set_option linter.unnecessarySeqFocus false`
warning: G5/Group/Solution.lean:553:36: `simp [P, phi, Matrix.mul_apply, Fin.sum_univ_two]` is a flexible tactic modifying `⊢`. Try `simp?` and use the suggested `simp only [...]`. Alternatively, use `suffices` to explicitly state the simplified form.

Note: This linter can be disabled with `set_option linter.flexible false`
info: G5/Group/Solution.lean:553:36: Try this:
  [apply] simp only [Fin.zero_eta, Fin.isValue, Fin.mk_one, Nat.cast_add, Nat.cast_one, Matrix.of_apply,
    Matrix.cons_val', Matrix.cons_val_one, Matrix.cons_val_fin_one, Matrix.cons_val_zero]
info: G5/Group/Solution.lean:554:6: `ext`
modifies the current goal, which was modified by the flexible tactic `simp` on line 553!
warning: G5/Group/Solution.lean:562:53: Used `tac1 <;> tac2` where `(tac1; tac2)` would suffice

Note: This linter can be disabled with `set_option linter.unnecessarySeqFocus false`
warning: G5/Group/Solution.lean:566:86: Used `tac1 <;> tac2` where `(tac1; tac2)` would suffice

Note: This linter can be disabled with `set_option linter.unnecessarySeqFocus false`
warning: G5/Group/Solution.lean:567:19: Used `tac1 <;> tac2` where `(tac1; tac2)` would suffice

Note: This linter can be disabled with `set_option linter.unnecessarySeqFocus false`
warning: G5/Group/Solution.lean:566:36: `simp [P, phi, Matrix.mul_apply, Fin.sum_univ_two]` is a flexible tactic modifying `⊢`. Try `simp?` and use the suggested `simp only [...]`. Alternatively, use `suffices` to explicitly state the simplified form.

Note: This linter can be disabled with `set_option linter.flexible false`
info: G5/Group/Solution.lean:566:36: Try this:
  [apply] simp only [Fin.mk_one, Fin.isValue, Fin.zero_eta, Nat.cast_add, Nat.cast_one, Matrix.of_apply,
    Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_fin_one, Matrix.cons_val_one]
info: G5/Group/Solution.lean:567:6: `ext`
modifies the current goal, which was modified by the flexible tactic `simp` on line 566!
warning: G5/Group/Solution.lean:575:15: Used `tac1 <;> tac2` where `(tac1; tac2)` would suffice

Note: This linter can be disabled with `set_option linter.unnecessarySeqFocus false`
warning: G5/Group/Solution.lean:574:2: `simp [blockProd, P, phi, Matrix.mul_apply, Fin.sum_univ_two]` is a flexible tactic modifying `⊢`. Try `simp?` and use the suggested `simp only [...]`. Alternatively, use `suffices` to explicitly state the simplified form.

Note: This linter can be disabled with `set_option linter.flexible false`
info: G5/Group/Solution.lean:574:2: Try this:
  [apply] simp only [Fin.isValue, Matrix.cons_mul, Nat.succ_eq_add_one, Nat.reduceAdd, Matrix.empty_mul,
    Equiv.symm_apply_apply, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_fin_one, Matrix.cons_val_zero,
    Matrix.cons_val_one]
info: G5/Group/Solution.lean:575:2: `ext`
modifies the current goal, which was modified by the flexible tactic `simp` on line 574!
warning: G5/Group/Solution.lean:583:15: Used `tac1 <;> tac2` where `(tac1; tac2)` would suffice

Note: This linter can be disabled with `set_option linter.unnecessarySeqFocus false`
warning: G5/Group/Solution.lean:582:2: `simp [P, phi, Matrix.mul_apply, Fin.sum_univ_two]` is a flexible tactic modifying `⊢`. Try `simp?` and use the suggested `simp only [...]`. Alternatively, use `suffices` to explicitly state the simplified form.

Note: This linter can be disabled with `set_option linter.flexible false`
info: G5/Group/Solution.lean:583:2: `ext`
modifies the current goal, which was modified by the flexible tactic `simp` on line 582!
⚠ [8717/8717] Replayed RootAtlas.CorrectedMinimizers.Solution
warning: RootAtlas/CorrectedMinimizers/Solution.lean:335:40: Variable name `hk` is not explicitly referenced.

Hint: The binding can be removed (if unused) or named `_` (if used implicitly). Alternatively, prefix the name with `_` to silence this warning:
  [apply] _hk

Note: This linter can be disabled with `set_option linter.unusedVariables false`
warning: RootAtlas/CorrectedMinimizers/Solution.lean:335:53: Variable name `hk'` is not explicitly referenced.

Hint: The binding can be removed (if unused) or named `_` (if used implicitly). Alternatively, prefix the name with `_` to silence this warning:
  [apply] _hk'

Note: This linter can be disabled with `set_option linter.unusedVariables false`
Build completed successfully (8717 jobs).
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec <comparator>/.lake/packages/lean4export/.lake/build/bin/lean4export RootAtlas.CorrectedMinimizers.Solution -- RootAtlas.CorrectedMinimizers.ra_048a_min_ce_one RootAtlas.CorrectedMinimizers.ra_048a_min_ce_two RootAtlas.CorrectedMinimizers.ra_048a_min_ce_ge3 RootAtlas.CorrectedMinimizers.ra_048a_min_ce_inverse propext Quot.sound Classical.choice Nat.add Nat.sub Nat.mul Nat.pow Nat.gcd Nat.div Nat.mod Nat.beq Nat.ble Nat.land Nat.lor Nat.xor Nat.shiftLeft Nat.shiftRight String.ofList Char.ofNat List eagerReduce
Exporting #[RootAtlas.CorrectedMinimizers.ra_048a_min_ce_one, RootAtlas.CorrectedMinimizers.ra_048a_min_ce_two, RootAtlas.CorrectedMinimizers.ra_048a_min_ce_ge3, RootAtlas.CorrectedMinimizers.ra_048a_min_ce_inverse, propext, Quot.sound, Classical.choice, Nat.add, Nat.sub, Nat.mul, Nat.pow, Nat.gcd, Nat.div, Nat.mod, Nat.beq, Nat.ble, Nat.land, Nat.lor, Nat.xor, Nat.shiftLeft, Nat.shiftRight, String.ofList, Char.ofNat, List, eagerReduce] from RootAtlas.CorrectedMinimizers.Solution
Running Lean default kernel on solution.
Lean default kernel accepts the solution
Your solution is okay!
```

- ROUTE-NOTE RA-048a-min-ce — not the printed route (the print's minimizer clause rests on the exhaustive search of App. A over 5,592,404 words, and Theorem 5.5's proof covers k = 1 only): the least hyperbolic |tr| at k from the neighbour's proved `RootAtlas.Golden.ra_048a_ladder` (k ≠ 2) / `ra_048a_ladder_two` (k = 2); along the restated ring map ι : ℤ[φ] → ℝ, |tr (word w)| = |ι(ntr w)| (`G5.g5_u1_trace`), constant words have ι(ntr) = 2 and non-constant words ι(ntr) ≥ lb k > 0 (`RootAtlas.Golden.ra_aux_ntr_const` / `ra_aux_ntr_lb`), ι injective, so a minimizer is a non-constant word whose normalized trace is the ladder value, and Claude Paper No. 1's proved `G5.g5_u5_lad_b_one` / `_two` / `_ge3` (attainment exactly at the named words, up to rotation, at every k) name the classes; the converse by rotation invariance of membership and length (`List.IsRotated.perm`). The inverse class: `S (word w)⁻¹ S⁻¹ = word (w.reverse.map (5 − ·))` by list induction from R⁵ = −1 (`G5.g5_u1_r5` along ι) and S² = −1, the inverse by `Matrix.inv_eq_left_inv`; g = S (the unit ⟨S, −S⟩, in `G5R` by `Subgroup.subset_closure`), sign +, at every k.
- 2026-11-24T13:24:32Z formalization.yaml: row L:RA-048a-min-ce status STATED → PROVED; route printed → other, route_note carried from the ROUTE-NOTE line above; proofs_phase block appended below the signature block (closed, prelude_rule, comparator, solution_sha256, axioms, proved 4, theorems_stated_open 0, rows_open 0); the signature lines untouched. comparator.json unchanged (all four theorems proved). Parses (/usr/bin/ruby -ryaml).
- Challenge.lean sha256 (last reading, 2026-11-24T13:24:32Z): 29c10d50207c0cde4da2e794955a79082d3865b95ad79f087b50d6160a5b7f49 — equal to the first reading and to `statement_sha256`.
- 2026-11-24T13:24:32Z phase proofs closed: leg L:RA-048a-min-ce PROVED (4 of 4 theorems); held at K per the 2026-11-23T11:57Z notice.
