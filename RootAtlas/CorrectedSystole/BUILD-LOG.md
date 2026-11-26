# BUILD-LOG — RootAtlas.CorrectedSystole (leg RA-066b-ce)

Phase statements. Spec: specs/RA-066b-ce.md §3, §5; unit summary specs/_UNIT-RA-CorrectedSystole.md.

- 2026-11-24T13:04:31Z phase begun; directory lean-papers/RootAtlas/CorrectedSystole/ created.
- edition_read: 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 2026-11-24T13:04:31Z (Orchestrator/Papers/B1/draft/B1-PUB.md)
- edition_read: cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a 2026-11-24T13:04:31Z (qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf)
- 2026-11-24T13:05:33Z Challenge.lean written: eight definition bodies byte-identical to lean-papers/RootAtlas/Floors/Challenge.lean (script scratch/L-statements/defcheck.py); every code line equal to scratch/M/probe.lean (= specs/RA-066b-ce.md §5) apart from two blank lines; 0 lines over 100 characters.
- lake build RootAtlas.CorrectedSystole.Challenge: wait (tools/waitlean.sh) begun 2026-11-24T13:05:33Z, cleared at once (no wait line); build 2026-11-24T13:05:33Z–13:06:05Z, exit 0, first error: none; one warning, Challenge.lean:98:8 declaration uses `sorry`; output at scratch/L-statements/build-statements.log.
- sorry warnings 1 · theorems 1
- ELAB-ADJUST: none (the statement and every definition elaborated as specs/RA-066b-ce.md §5 writes them).
- Challenge.lean sha256 after the final green build: 5b2d853c64d975b33a0c5400343498af2cf480744617ded614a7d4c0e4f77231 (written to formalization.yaml statement_sha256_draft).
- 2026-11-24T13:06:31Z comparator.json and formalization.yaml written; both parse (python yaml/json); no statement_sha256 and no v2_signed field written.
- 2026-11-24T13:06:42Z erratum to the line above: the python parse did not run (the python at /opt/homebrew/bin has no yaml module; the json check after it was skipped by the same traceback). Both files parsed by /usr/bin/ruby -ryaml -rjson instead, rc 0: formalization.yaml unit RootAtlas.CorrectedSystole, row status STATED, 9 definitions, statement_sha256_draft 5b2d853c…; comparator.json parses.

## Phase proofs

Spec: specs/RA-066b-ce.md §3–§5; unit summary specs/_UNIT-RA-CorrectedSystole.md. Brief: atlas-lean/units/CorrectedSystole/SEAT-L-proofs.md (sha256 652002f0f2e2b0da…).

- 2026-11-24T13:13:39Z phase proofs begun. shasum -a 256 Challenge.lean: 5b2d853c64d975b33a0c5400343498af2cf480744617ded614a7d4c0e4f77231  Challenge.lean (equal to statement_sha256).
- edition_read: 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 2026-11-24T13:13:31Z (Orchestrator/Papers/B1/draft/B1-PUB.md)
- verdict-word count before the first write (/usr/bin/grep -c -E over Challenge.lean, formalization.yaml, BUILD-LOG.md, Solution.lean): Challenge.lean:0 · formalization.yaml:0 · BUILD-LOG.md:0 · Solution.lean absent (grep: No such file or directory).
- PRELUDE-RULE RootAtlas.CorrectedSystole: Solution imports Mathlib, RootAtlas.Floors.Solution
- 2026-11-24T13:15:09Z Solution.lean written (first draft, full proof attempted): Challenge.lean l. 24–89 (the open line, the namespace line and the nine definitions with their docstrings) copied byte for byte to Solution.lean l. 18–83 (diff empty). Floors theorems the proof uses: RootAtlas.Floors.ra_036_two_progressions (last conjunct), RootAtlas.Floors.fl_coset_SL, RootAtlas.Floors.fl_coset_rung, RootAtlas.Floors.fl_n0_spec.
- lake build RootAtlas.CorrectedSystole.Solution (first draft): wait (tools/waitlean.sh) begun 2026-11-24T13:15:09Z, cleared at once (no wait line); build 2026-11-24T13:15:09Z–13:15:36Z, exit 0 (bounded by perl alarm 580 s), first error: none; no warning in RootAtlas/CorrectedSystole/Solution.lean (the warnings in the output are RootAtlas.Floors.Solution's, replayed); output at scratch/L-proofs/build-1.log.
- lake build RootAtlas.CorrectedSystole.Solution (final): wait (tools/waitlean.sh) begun 2026-11-24T13:15:46Z, cleared at once (no wait line); build 2026-11-24T13:15:47Z–13:15:49Z, exit 0 ("Build completed successfully (8707 jobs)."), first error: none; output at scratch/L-proofs/build-proofs.log.
- /usr/bin/grep -c 'declaration uses `sorry`' scratch/L-proofs/build-proofs.log → 0: sorry warnings 0 (statements phase, scratch/L-statements/build-statements.log: 1).
- bash tools/comparator.sh RootAtlas/CorrectedSystole: wait (tools/waitlean.sh) cleared at once 2026-11-24T13:15:58Z; run 2026-11-24T13:15:58Z–13:17:30Z, exit 0 (bounded by perl alarm 590 s). Output (126 lines at scratch/L-proofs/comparator.log; the lines below are every line that is not a replayed linter message of RootAtlas.Floors.Solution or RootAtlas.CorrectedSystole.Challenge's own sorry warning):
```
comparator.sh @ 2026-11-24T13:15:58Z · unit RootAtlas/CorrectedSystole · landrun <comparator>/scripts/fake-landrun.sh (the macOS shim: NOT sandboxed)
Building RootAtlas.CorrectedSystole.Challenge
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec lake build RootAtlas.CorrectedSystole.Challenge
⚠ [8706/8706] Replayed RootAtlas.CorrectedSystole.Challenge
Build completed successfully (8706 jobs).
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec <comparator>/.lake/packages/lean4export/.lake/build/bin/lean4export RootAtlas.CorrectedSystole.Challenge -- RootAtlas.CorrectedSystole.ra_066b_ce_rung_systole propext Quot.sound Classical.choice Nat.add Nat.sub Nat.mul Nat.pow Nat.gcd Nat.div Nat.mod Nat.beq Nat.ble Nat.land Nat.lor Nat.xor Nat.shiftLeft Nat.shiftRight String.ofList Char.ofNat List eagerReduce
Exporting #[RootAtlas.CorrectedSystole.ra_066b_ce_rung_systole, propext, Quot.sound, Classical.choice, Nat.add, Nat.sub, Nat.mul, Nat.pow, Nat.gcd, Nat.div, Nat.mod, Nat.beq, Nat.ble, Nat.land, Nat.lor, Nat.xor, Nat.shiftLeft, Nat.shiftRight, String.ofList, Char.ofNat, List, eagerReduce] from RootAtlas.CorrectedSystole.Challenge
Building RootAtlas.CorrectedSystole.Solution
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec lake build RootAtlas.CorrectedSystole.Solution
⚠ [8706/8707] Replayed RootAtlas.Floors.Solution
Build completed successfully (8707 jobs).
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec <comparator>/.lake/packages/lean4export/.lake/build/bin/lean4export RootAtlas.CorrectedSystole.Solution -- RootAtlas.CorrectedSystole.ra_066b_ce_rung_systole propext Quot.sound Classical.choice Nat.add Nat.sub Nat.mul Nat.pow Nat.gcd Nat.div Nat.mod Nat.beq Nat.ble Nat.land Nat.lor Nat.xor Nat.shiftLeft Nat.shiftRight String.ofList Char.ofNat List eagerReduce
Exporting #[RootAtlas.CorrectedSystole.ra_066b_ce_rung_systole, propext, Quot.sound, Classical.choice, Nat.add, Nat.sub, Nat.mul, Nat.pow, Nat.gcd, Nat.div, Nat.mod, Nat.beq, Nat.ble, Nat.land, Nat.lor, Nat.xor, Nat.shiftLeft, Nat.shiftRight, String.ofList, Char.ofNat, List, eagerReduce] from RootAtlas.CorrectedSystole.Solution
Running Lean default kernel on solution.
Lean default kernel accepts the solution
Your solution is okay!
```
- comparator verdict: exit 0, "Your solution is okay!" (landrun: the macOS shim, NOT sandboxed, as the tool's first line says).
- #print axioms (scratch/L-proofs/axioms.lean, `lake env lean`, wait cleared at once 2026-11-24T13:17:35Z, run to 13:17:47Z, exit 0):
```
'RootAtlas.CorrectedSystole.ra_066b_ce_rung_systole' depends on axioms: [propext, Classical.choice, Quot.sound]
```
- route: printed — (6.25) taken "consequently" from the systolic trace (6.24) with the irrationality of k√p, as RootAtlas.Floors.ra_036_two_progressions' last conjunct carries it for n ≥ 1; n = 0 closed on its own (rung 0 has trace 0, not hyperbolic); the length–trace step by Real.arcosh_le_arcosh (the strict monotonicity Real.strictMonoOn_arcosh, read as an iff); the rung element Tⁿ w_p from RootAtlas.Floors.fl_coset_rung, in the generated group; the coset element in the group by RootAtlas.Floors.fl_coset_SL. No ROUTE-NOTE (the route is the printed one, specs/RA-066b-ce.md §4).
- 2026-11-24T13:18:01Z shasum -a 256 Challenge.lean: 5b2d853c64d975b33a0c5400343498af2cf480744617ded614a7d4c0e4f77231 (unchanged); Solution.lean sha256 529d341c3d2e5fb0f021f4db757849f71ca20b3bc85a193bfb0dc14d1b6fa1e2.
- maxHeartbeats: not raised. No sorry, admit, axiom, native_decide or check-weakening set_option in Solution.lean.
- 2026-11-24T13:18:27Z formalization.yaml: row RA-066b-ce status STATED → PROVED; route printed (unchanged; no ROUTE-NOTE line in this log, so no route_note written); proofs_phase block appended (closed 2026-11-24T13:18:14Z, prelude_rule, comparator, solution_sha256, axioms, proved 1). comparator.json unchanged (the one theorem is proved). Both parse (/usr/bin/ruby -ryaml -rjson).
- 2026-11-24T13:18:34Z phase proofs closed: ra_066b_ce_rung_systole PROVED. Verdict-word count before the return: Challenge.lean 0 · formalization.yaml 0 · BUILD-LOG.md 0 · Solution.lean 0. Scan-line self-scan over the four unit files and every scratch/L-proofs file: each 0.
