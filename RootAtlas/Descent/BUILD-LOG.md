# BUILD-LOG — RootAtlas.Descent (legs RA-025, RA-026, RA-028)

## PHASE statements — SEAT L

- 2026-11-23T15:08:13Z — seat L begun (brief `SEAT-L-statements.md` sha256 6a479b662ed9fc4b…).
- 2026-11-23T15:08:13Z — hashes at this phase: served source `Orchestrator/Papers/B1/draft/B1-PUB.md`
  sha256 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 (match);
  served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`
  sha256 e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f (match);
  probe `units/Descent/scratch/M/probe.lean` sha256 fc4b8349… (match).
- 2026-11-23T15:09:15Z (file mtime) — `Challenge.lean` written from the specs' §3/§5 blocks (probe as start); scripted check
  (`scratch/L-statements/blockcheck.py`): all 17 Lean blocks of RA-025/026/028 present byte for byte
  (definition bodies and their spec docstring first lines; theorem texts), 0 lines over 100 code points.
  No ELAB-ADJUST; no SPEC-CHANGE-NEEDED.
- wait: `pgrep -f 'check[.]sh --allow-dirty'` printed nothing (15:09:27Z); `tools/waitlean.sh` waited
  15:09:31Z–15:10:01Z on lake:71974, lean:72048 (another seat's build), then clear.
- build 1: `lake build RootAtlas.Descent.Challenge` 15:10:01Z–15:10:27Z — exit 0, no error,
  "Build completed successfully (8706 jobs)"; output saved `scratch/L-statements/build1.out`.
  sorry warnings 10 · theorems 10. No other warning.
- `comparator.json` and `formalization.yaml` written after the green build; Challenge.lean unchanged
  since build 1. statement_sha256_draft = shasum -a 256 Challenge.lean =
  10d4bcf2f27390a4c9a156545069612da12b0358e3d4a29037ec2aec30fd8d95 (taken 2026-11-23T15:11:07Z).
- leg table: RA-025 STATED (4 theorems) · RA-026 STATED (1) · RA-028 STATED (5).
- 2026-11-23T15:11:15Z — scan (the brief's pattern) on the four files: 0 · 0 · 0 · 0, exit 1 (clean). Phase statements closed; Solution.lean not written (proof phase).

## PHASE proofs — SEAT L, part 1

- 2026-11-23T15:20:05Z — seat L (proofs, part 1) begun; brief `SEAT-L-proofs.md` sha256
  2e8b7497f5364347c2e12ffad0966a7ba038b8458cc4ea8733d177c2b3391ef8 (match).
  Challenge.lean sha256 at start 10d4bcf2f27390a4c9a156545069612da12b0358e3d4a29037ec2aec30fd8d95
  (frozen digest 10d4bcf2…8d95 — match).
- 2026-11-23T15:20:08Z — hashes: served source `Orchestrator/Papers/B1/draft/B1-PUB.md`
  sha256 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 (match);
  served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`
  sha256 e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f (match).
- PLAN.md written (first artefact) under `units/Descent/scratch/L-proofs/`; logged at 2026-11-23T15:24:43Z.
- wait: `pgrep -f 'check[.]sh --allow-dirty'` printed nothing (15:24:30Z); waits on `tools/waitlean.sh`
  logged in `scratch/L-proofs/waits.log`. Iteration by `lake env lean` on scratch files t1/t2 (15:26Z–15:29Z).
- build P1: `lake build RootAtlas.Descent.Solution` 2026-11-23T15:29:25Z–15:29:49Z — exit 0, no error,
  "Build completed successfully (8706 jobs)"; sorry warnings 0; output `scratch/L-proofs/build1.out`.
  Proved at this build: ra_025_attach, ra_025_transport, ra_025_class_invariant, ra_025_necessity
  (one linter warning: `hn` unused in ra_025_necessity's statement, the statement is kept as signed).
- build P2: `lake build RootAtlas.Descent.Solution` 2026-11-23T15:34:03Z–15:34:27Z — exit 0, no error;
  sorry warnings 0; output `scratch/L-proofs/build2.out`. Adds ra_026_sufficiency (Steps 1–4 as
  ds_local / ds_crt / ds_primitive / ds_step2 / ds_step34). One line found over 100 code points
  after this build (l. 400, inside ds_local); rewrapped for the next build.
- build P3 (the closing build): `lake build RootAtlas.Descent.Solution` 2026-11-23T15:36:30Z–15:36:49Z —
  exit 0, no error, "Build completed successfully (8706 jobs)"; output `scratch/L-proofs/build3.out`.
  Adds ra_028_level, ra_028_lists, ra_028_all_descend, ra_028_some_fails, ra_028_some_descends.
  Solution.lean 34888 bytes; 0 lines over 100 code points; imports Mathlib only; definitions block and
  all ten statement texts present byte-identical to Challenge.lean (scripted, `scratch/L-proofs/stmtcheck.py`).
  Warnings (linter only): unused statement hypotheses `hn` (ra_025_necessity), `ht` (ra_026_sufficiency),
  `ht`/`ht'` (ra_028_level), `ht'` (ra_028_some_descends) — statements kept as signed; one `show` style note.
- sorry warnings 0 · statements phase read 10
- axioms (`lake env lean scratch/L-proofs/axioms.lean`, 2026-11-23T15:37:55Z):
  'RootAtlas.Descent.ra_025_attach' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Descent.ra_025_transport' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Descent.ra_025_class_invariant' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Descent.ra_025_necessity' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Descent.ra_026_sufficiency' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Descent.ra_028_level' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Descent.ra_028_lists' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Descent.ra_028_all_descend' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Descent.ra_028_some_fails' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Descent.ra_028_some_descends' depends on axioms: [propext, Classical.choice, Quot.sound]
  every one within [propext, Classical.choice, Quot.sound].
- comparator.json: all ten proved, so the theorem list stays as the statements phase wrote it (ten names).
- Comparator by hand: `bash tools/comparator.sh RootAtlas/Descent` 2026-11-23T15:38:08Z–15:38:50Z — exit 0
  (landrun shim, not sandboxed); tail of the output (full output `scratch/L-proofs/comparator.out`):
  WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec <comparator>/.lake/packages/lean4export/.lake/build/bin/lean4export RootAtlas.Descent.Solution -- RootAtlas.Descent.ra_025_attach RootAtlas.Descent.ra_025_transport RootAtlas.Descent.ra_025_class_invariant RootAtlas.Descent.ra_025_necessity RootAtlas.Descent.ra_026_sufficiency RootAtlas.Descent.ra_028_level RootAtlas.Descent.ra_028_lists RootAtlas.Descent.ra_028_all_descend RootAtlas.Descent.ra_028_some_fails RootAtlas.Descent.ra_028_some_descends propext Quot.sound Classical.choice Nat.add Nat.sub Nat.mul Nat.pow Nat.gcd Nat.div Nat.mod Nat.beq Nat.ble Nat.land Nat.lor Nat.xor Nat.shiftLeft Nat.shiftRight String.ofList Char.ofNat List eagerReduce
  Exporting #[RootAtlas.Descent.ra_025_attach, RootAtlas.Descent.ra_025_transport, RootAtlas.Descent.ra_025_class_invariant, RootAtlas.Descent.ra_025_necessity, RootAtlas.Descent.ra_026_sufficiency, RootAtlas.Descent.ra_028_level, RootAtlas.Descent.ra_028_lists, RootAtlas.Descent.ra_028_all_descend, RootAtlas.Descent.ra_028_some_fails, RootAtlas.Descent.ra_028_some_descends, propext, Quot.sound, Classical.choice, Nat.add, Nat.sub, Nat.mul, Nat.pow, Nat.gcd, Nat.div, Nat.mod, Nat.beq, Nat.ble, Nat.land, Nat.lor, Nat.xor, Nat.shiftLeft, Nat.shiftRight, String.ofList, Char.ofNat, List, eagerReduce] from RootAtlas.Descent.Solution
  Running Lean default kernel on solution.
  Lean default kernel accepts the solution
  Your solution is okay!
- Challenge.lean sha256 at end (2026-11-23T15:39:15Z): 10d4bcf2f27390a4c9a156545069612da12b0358e3d4a29037ec2aec30fd8d95
  — equal to the frozen digest signed by V₂ (10d4bcf2…8d95).
- Solution.lean sha256 fef2d2ba383f1ab2900b005b6f4388b4d1c4972783e287d71838f0546dc547ea.
- formalization.yaml: `proofs_phase:` appended below the signed lines (prelude rule, per-leg PROVED, route printed,
  axioms line, scope label PROVED BEYOND THE AGREED SCOPE); the lines above untouched.
- row table: RA-025 PROVED (4/4) · RA-026 PROVED (1/1) · RA-028 PROVED (5/5). No STATEMENT-CHANGE-NEEDED; no OPEN.
- `tools/check.sh` not run (step K held by the notice of 2026-11-23T11:57Z).
- 2026-11-23T15:39:37Z — scan (the brief's pattern) on Solution.lean, BUILD-LOG.md, formalization.yaml, PLAN.md: 0 · 0 · 0 · 0, exit 1 (clean); comparator.json not touched. Seat L part 1 closed; wall time 15:20:05Z–2026-11-23T15:39:37Z.
