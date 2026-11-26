# BUILD-LOG — RootAtlas.Generation (Seat L, PHASE statements)

- 2026-11-23T15:09:22Z — seat began; brief SEAT-L-statements.md sha256 adb2be4a81ea92fc7d03d8d78c4f18cc89b82a5d15fc53378d948ee3191537a7 (prefix matches adb2be4a81ea92fc); probe.lean sha256 afe05ec10bb54f98144e412ef810fcd86ba57788399c9eec0e28cb39423b5043 (prefix matches afe05ec10bb54f98).
- 2026-11-23T15:09:22Z — served edition hashed at this phase: B1-PUB.md 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · root-atlas-modular-neighborhood.pdf e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f — both match the specs.
- Challenge.lean written from probe.lean (eleven definitions, seven statements, byte-identical to the spec blocks) with the module docstring and per-theorem docstrings added. ELAB-ADJUST: none. SPEC-CHANGE-NEEDED: none. The NOT COVERED sentence is wrapped across two docstring lines (100-character limit); its words are verbatim.
- Spec-block substring check (scratch/L-statements/speccheck.py, run before the build): every declaration of every spec's lean block is a byte-substring of Challenge.lean — RESULT PASS. Whole-block: RA-015b, RA-039a, RA-039b block 1 (definitions), RA-039e1, RA-042b True; RA-039b block 2 (three theorems) False as a whole only because a docstring sits between its theorems, each of its 3 declarations True. Lines over 100 code points: 0.
- build 1: waited 2026-11-23T15:10:50Z → 15:11:06Z (waits.log: lean:72760 lake:72726, then clear); `lake build RootAtlas.Generation.Challenge` 15:11:06Z → 15:11:29Z, exit 0, first error: none. Warnings: the seven ``declaration uses `sorry` `` at l. 90, 97, 107, 119, 132, 142, 154; no other warning.
- sorry warnings 7 · theorems 7
- comparator.json and formalization.yaml written; formalization.yaml parses (ruby YAML: scope beyond-agreed, 11 definitions, 5 rows). statement_sha256_draft = Challenge.lean sha256 after the green build: c3413c2e34c05d9685b48c9da2534d106c1e4bc2739cab6295ddc088c829b96c.
- 2026-11-23T15:12:18Z — PHASE statements closed: GREEN.
- 2026-11-23T15:12:30Z — scan line over the four files: Challenge.lean:0 · comparator.json:0 · formalization.yaml:0 · BUILD-LOG.md:0 (grep exit 1, clean).

# PHASE proofs — PART 1 (Seat L)

- 2026-11-23T15:20:10Z — PART 1 began; brief SEAT-L-proofs.md sha256 1b4a36051b48f41b4c5bf2aa2d736e3dee6a68552e407f7eb7c5fc722eddec31 (prefix matches 1b4a36051b48f41b); `shasum -a 256 Challenge.lean` = c3413c2e34c05d9685b48c9da2534d106c1e4bc2739cab6295ddc088c829b96c (matches the V2-signed statement_sha256).
- 2026-11-23T15:41:02Z — PLAN written: `atlas-lean/units/Generation/scratch/L-proofs/PLAN.md` (Part 1 development D1–D6 then the legs; Part 2 spillover; Part 3 closing, folded into Part 1 if all seven close; Parts 4–6 reserved).
- PRELUDE-RULE RootAtlas.Generation: Solution imports Mathlib only
- Scratch passes (`lake env lean scratch/L-proofs/work.lean`, each after `tools/waitlean.sh`): w1 15:30:34Z exit 1 (gn_conj_coe: vecMul left unfolded) → w2 15:34:57Z exit 1 (8 errors: names `Int.emod_add_ediv`, `Matrix.SpecialLinearGroup.SL2Z_generators`; `ring` falling back to `ring_nf` inside `first`; `Int.emod_lt` reads `natAbs`) → w3–w6 repairs → w7 exit 0, no output. No scratch pass held a `sorry`.
- Solution.lean installed 2026-11-23T15:41:02Z from the scratch assembly (head + Challenge.lean l. 36–82 copied byte-for-byte + development + legs). Statement check (scratch/L-proofs/speccheck2.py): the definitions block and all seven statements are byte-substrings of Solution.lean — ALL True; counts of sorry / admit / native_decide / axiom / set_option / import RootAtlas: 0 each. Lines over 100 code points: 0.
- build 1 (proofs): waited via tools/waitlean.sh (clear at once); `lake build RootAtlas.Generation.Solution` 2026-11-23T15:41:02Z → 15:41:28Z, exit 0, first error: none. `Build completed successfully (8706 jobs)`. Warnings: 8, all the style linter's "flexible tactic" note (`simp` followed by `first | …`) at l. 283 (the restated `gn_sq`, as in Floors' `fl_sq`), l. 605 and l. 611 (`gn_euclid`'s matrix entries); no other warning.
- sorry warnings in the final build log (``/usr/bin/grep -c 'declaration uses `sorry`' scratch/L-proofs/build1.log``): 0 — against the statements phase's 7.
- comparator: `bash tools/comparator.sh RootAtlas/Generation` (after tools/waitlean.sh) 2026-11-23T15:41:56Z → 15:42:54Z, exit 0. Output, its non-linter lines (the full output, with lake's replay of the eight style-linter notes, is `scratch/L-proofs/comparator.out`):
```
comparator.sh @ 2026-11-23T15:41:56Z · unit RootAtlas/Generation · landrun <comparator>/scripts/fake-landrun.sh (the macOS shim: NOT sandboxed)
Building RootAtlas.Generation.Challenge
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec lake build RootAtlas.Generation.Challenge
Build completed successfully (8706 jobs).
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec <comparator>/.lake/packages/lean4export/.lake/build/bin/lean4export RootAtlas.Generation.Challenge -- RootAtlas.Generation.ra_039b_level_one RootAtlas.Generation.ra_039b_level_two RootAtlas.Generation.ra_039b_level_three RootAtlas.Generation.ra_015b_g4_eq RootAtlas.Generation.ra_039a_not_hecke RootAtlas.Gener
Exporting #[RootAtlas.Generation.ra_039b_level_one, RootAtlas.Generation.ra_039b_level_two, RootAtlas.Generation.ra_039b_level_three, RootAtlas.Generation.ra_015b_g4_eq, RootAtlas.Generation.ra_039a_not_hecke, RootAtlas.Generation.ra_039e1_order_five, RootAtlas.Generation.ra_042b_first_rung, propext, Quot.sound, Classical.choice, Nat.add, Nat.sub, Nat.mul, Nat.pow, Nat.gcd, Nat.div, Nat.mod, Nat.b
Building RootAtlas.Generation.Solution
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec lake build RootAtlas.Generation.Solution
Build completed successfully (8706 jobs).
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec <comparator>/.lake/packages/lean4export/.lake/build/bin/lean4export RootAtlas.Generation.Solution -- RootAtlas.Generation.ra_039b_level_one RootAtlas.Generation.ra_039b_level_two RootAtlas.Generation.ra_039b_level_three RootAtlas.Generation.ra_015b_g4_eq RootAtlas.Generation.ra_039a_not_hecke RootAtlas.Genera
Exporting #[RootAtlas.Generation.ra_039b_level_one, RootAtlas.Generation.ra_039b_level_two, RootAtlas.Generation.ra_039b_level_three, RootAtlas.Generation.ra_015b_g4_eq, RootAtlas.Generation.ra_039a_not_hecke, RootAtlas.Generation.ra_039e1_order_five, RootAtlas.Generation.ra_042b_first_rung, propext, Quot.sound, Classical.choice, Nat.add, Nat.sub, Nat.mul, Nat.pow, Nat.gcd, Nat.div, Nat.mod, Nat.b
Running Lean default kernel on solution.
Lean default kernel accepts the solution
Your solution is okay!
```
- axioms: `scratch/L-proofs/axioms.lean` (`import RootAtlas.Generation.Solution` + seven `#print axioms`), `lake env lean` 2026-11-23T15:42:59Z → 15:43:08Z, exit 0:
```
'RootAtlas.Generation.ra_039b_level_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Generation.ra_039b_level_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Generation.ra_039b_level_three' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Generation.ra_015b_g4_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Generation.ra_039a_not_hecke' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Generation.ra_039e1_order_five' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Generation.ra_042b_first_rung' depends on axioms: [propext, Classical.choice, Quot.sound]
```
- Challenge.lean sha256 at the close: c3413c2e34c05d9685b48c9da2534d106c1e4bc2739cab6295ddc088c829b96c (unchanged from the start; = the V2-signed statement_sha256). Solution.lean sha256 412bbd584bba0700b45bf3c28301460189b2525096daed713e6845b20b21be3d, 44131 bytes, 69 helper declarations (66 `gn_` lemmas + the 3 helper definitions gnW, gnL, gnF).
- Routes as proved (formalization.yaml `route:` fields unchanged): RA-039b and RA-015b by generation as M's plan states — the Euclid reduction is run on the conjugated form (every [[a, √p b], [√p c, d]] with a d − p b c = 1 lies in ⟨S, T_{√p}⟩, `gn_euclid`, p = 2, 3) rather than as Γ0(p) = ⟨−1, T, L_p⟩ first and conjugated after, the same argument; p = 1 by mathlib's `SpecialLinearGroup.SL2Z_generators` and `MonoidHom.map_closure`. RA-039a by traces as its note says, with one named step beside the traces: at λ ∈ {1, 2} the integer traces of G(λ) come from G(λ) having integer entries (closure induction, `gn_int_mem`) — added to its `route_note:`. RA-039e1 by Cayley–Hamilton (M⁵ = (t⁴ − 3t² + 1)M − (t³ − 2t)) with the trace lemma; RA-042b by matrix computation. No route materially different from the notes.
- STATEMENT-CHANGE-NEEDED: none. OPEN: none.
- 2026-11-23T15:43:43Z — PHASE proofs closed by PART 1 (the closing part): seven theorems PROVED, none OPEN; formalization.yaml rows set PROVED and the `proofs_phase:` block appended (ruby YAML parses); comparator.json unchanged (it lists the seven).
