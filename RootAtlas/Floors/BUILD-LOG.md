# BUILD-LOG — RootAtlas/Floors (unit RA-Floors)

## Phase statements — SEAT L (statements), opened 2026-11-23T12:58:55Z

- Brief: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Floors/SEAT-L-statements.md`, sha256 `3082593a46f85e1f254721a133cc0d9a383229aa89f938f42beb4742ce39f375` (read at phase open; matches the brief's prefix `3082593a46f85e1f`).
- Served source `Orchestrator/Papers/B1/draft/B1-PUB.md` sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (read at 2026-11-23T12:58:55Z; matches the brief).
- Served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf` sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (read at 2026-11-23T12:58:55Z; matches the brief).
- Probe `scratch/M/probe.lean` sha256 `227738e6486c09db5c906f75ef7b76750bd072cd2cbcd009070b7a618e1643f8` and `scratch/M/probe-run2.lean` sha256 `bdc9530334f0f9dce0a2685f5bbf42666685049373a2323a8f0102d8a57a96e0` (both read 12:58:55Z; match the brief's prefixes).
- 2026-11-23T13:00:36Z (the file's mtime by `stat`, its last write) — `Challenge.lean` written by
  `scratch/L-statements/assemble.py` (python3 -I) from the specs' own ```` ```lean ```` blocks: fifteen
  definitions (§3 of RA-002a, RA-015a, RA-020, RA-024, RA-035, RA-036; in the probe's dependency
  order), each body byte-identical to its spec, each docstring the spec's with one locus/use line
  added; then 24 theorems (RA-002a 2 · RA-015a 3 · RA-020 2 · RA-024 2 · RA-035 5 · RA-036 1 ·
  RA-037 3 · RA-045 2 · RA-052b 1 · RA-058 2 · RA-066a 1), each `by sorry`, statement text = spec §5
  byte for byte; docstrings carry `L:RA-<id>`, the section, the equation tags, the `B1-PUB.md`
  line range and the pdf prefix `e08954fc`; `ra_035_order_level_one` names `count_held: RC-02` and
  that the clause is stated with w₁ = S. Last `V1:` line of each of the eleven specs read: all
  `V1-GREEN 2026-11-23T12:55:57Z`; RA-002b, RA-066b `V1-CC` (not stated); RA-021 held (no spec).
- Mechanical check `scratch/L-statements/blockcheck.py` (python3 -I; output `blockcheck.out`): every
  spec §5 statement (`theorem` … `sorry`) is a byte-substring of the file (24/24), every spec
  definition likewise (15/15); file theorem set = spec set, 0 duplicates; 0 lines over 100 code
  points; 0 `axiom` / `native_decide` / `set_option` / `admit`; imports `import Mathlib` only;
  `sorry` count 25 = 24 proofs + 1 in the module docstring's prose. RESULT PASS. Against the M
  probe: the file equals `scratch/M/probe.lean` outside docstrings (True); two spec §3 blocks
  (RA-015a, RA-036) are not contiguous runs of the probe only because the probe interleaves
  `floorN` / `n0` between their definitions — each of their definitions is in the probe byte for byte.
- lake build #1: wait 2026-11-23T13:00:59Z (`tools/waitlean.sh`; waited one poll on
  `lean:39648 lake:39627` — another unit's build — cleared 13:01:14Z, both lines in
  `scratch/L-statements/waits.log`); build 13:01:14Z–13:01:30Z, `lake build RootAtlas.Floors.Challenge`,
  exit 0, "Build completed successfully (8706 jobs)". Warnings: 24, of which 24 are
  `declaration uses 'sorry'` (one per theorem); other warnings: 0; linter warnings: 0; errors: 0;
  first error: none. GREEN.
- ELAB-ADJUST: none (every statement elaborated as the spec writes it). SPEC-CHANGE-NEEDED: none.
- `comparator.json` and `formalization.yaml` written 2026-11-23T13:02Z; the 24 names in each equal
  the file's theorems in file order (python3 -I json check; ruby YAML parse: 11 rows, 24 theorems,
  15 definitions, 1 held, 2 correction candidates).
- `Challenge.lean` sha256 after the final green build (13:01:34Z):
  `4e7c5e5ba8ca54736b529d6283d4132cac12c4126aa6cb70c0de6a2c503662d9` = `statement_sha256_draft`.
- Final build's warning list (verbatim from the build output):
```
warning: RootAtlas/Floors/Challenge.lean:147:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:156:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:166:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:173:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:186:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:210:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:219:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:239:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:249:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:266:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:274:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:284:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:300:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:315:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:329:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:345:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:358:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:373:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:385:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:394:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:404:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:421:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:439:8: declaration uses `sorry`
warning: RootAtlas/Floors/Challenge.lean:465:8: declaration uses `sorry`
```
- Self-scan 2026-11-23T13:02:50Z (the brief's line, on the four files of this directory; this entry
  then appended): `Challenge.lean:0`, `comparator.json:0`, `formalization.yaml:0`, `BUILD-LOG.md:0`,
  grep exit 1 (no hit). `Solution.lean` not written in this phase. Phase statements: STATED 24/24.

## Phase proofs — SEAT L (proofs), opened 2026-11-23T13:13:43Z

- Brief: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Floors/SEAT-L-proofs.md`, sha256 `3c2c002fceb731664b1303e65f7a45843fc382631e07a3d8b6ff88a279ed2514` (matches the brief's prefix `3c2c002fceb73166`).
- `shasum -a 256 Challenge.lean` at phase open (2026-11-23T13:13:43Z): `4e7c5e5ba8ca54736b529d6283d4132cac12c4126aa6cb70c0de6a2c503662d9  Challenge.lean` (= V₂'s signed `statement_sha256`).
- Method: helpers and proofs are written in scratch parts (`scratch/L-proofs/p*.lean`), iterated with `lake env lean` on `scratch/L-proofs/work.lean` (the fifteen definitions copied from `Challenge.lean` l. 38–141 + the parts), each run after `tools/waitlean.sh` (waits in `scratch/L-proofs/waits.log`). `Solution.lean` is written by `scratch/L-proofs/assemble.py` (python3 -I): `import Mathlib`, the module docstring, the Challenge's definition block l. 38–141 copied byte for byte (`open scoped MatrixGroups`, `namespace RootAtlas.Floors`, the fifteen definitions with their docstrings), the parts, then every theorem not yet proved restated from the Challenge with `sorry`; the script asserts that each proved theorem's statement text (`theorem` … `:= by`) is a byte-substring of the Challenge.
- lake build #1: 2026-11-23T13:29:46Z–13:29:57Z, `lake build RootAtlas.Floors.Solution`, exit 0; 15 `sorry` warnings (the theorems not yet proved); first error: none. Proved at this build (9): `ra_002a_two_cosets`, `ra_002a_trace_grading`, `ra_015a_trace_set`, `ra_015a_first_rung`, `ra_035_rungs`, `ra_035_threshold`, `ra_035_order`, `ra_035_order_level_one`, `ra_035_hyperbolic_case`.
- lake build #2: 2026-11-23T13:39:30Z–13:39:48Z, `lake build RootAtlas.Floors.Solution`, exit 0, 0 `sorry`, 0 errors; first error: none. All 24 theorems proved at this build. 6 lines over 100 code points (linter) were then rewrapped in the parts.
- lake build #3 (final): 2026-11-23T13:40:18Z–13:40:37Z, `lake build RootAtlas.Floors.Solution`, exit 0, "Build completed successfully (8706 jobs)"; `sorry` warnings 0; errors 0; first error: none. Remaining warnings 15, all linter (style), none a check: 4 × `show` that changes the goal (style.show), 8 × flexible `simp` before a closing tactic (in `fl_sq` and `fl_floorN_sq`), 3 × unused statement hypotheses — `ht` and `hn` of `ra_020_fricke_square_root`, `hD` of `ra_024_two_floor` (the frozen statements carry them; the proofs do not need them: the conclusions hold without t ≥ 3, n ≥ 1 and without D being a fundamental discriminant).
- Contents of `Solution.lean` (sha256 `52db79e06634fd601713a4a6ae39a5b100d317efe1591845e52bf9a18936a072`, 2018 lines): `import Mathlib` only; the Challenge's definition block l. 38–141 byte-identical (python3 -I check: substring True); the 24 statements byte-identical to the Challenge (24/24, python3 -I); 0 `sorry` / `admit` / `native_decide` / `axiom` / `set_option` (`/usr/bin/grep -c -E` reads 0). Helpers carry the prefix `fl_`; one helper definition `flW` (w_p in SL(2, ℝ)). Copied for technique, restated with the prefix `fl_` and never imported: `RootAtlas/LevelLaw/Solution.lean` l. 47–483 (larger-eigenvalue helpers, `floorN` trace/determinant, the unique squarefree decomposition, the half-integer units and the finite `IsFundUnit` certificate) and l. 710–719 (`ll_sqf`); `push_neg` there rewritten as `push Not` (deprecated at this toolchain).
- The proofs, by leg. RA-002a: w_p normalises Γ0(p) ([[a, b], [pc, d]] ↦ [[d, −c], [−pb, a]]) and w_p² = −1 ∈ Γ0(p), so Γ0(p) ∪ w_pΓ0(p) is closed under products and inverses (`Subgroup.closure_induction`); tr(w_p γ) = √p (b − c). RA-015a / RA-035 / RA-037: orders in PSL(2, ℝ) read from the trace by Cayley–Hamilton (M² = tM − 1): t = 0 → 2, t² = 1 → 3, t² = 2 → 4, t² = 3 → 6, and conversely order 2 → t = 0, order 3 → t² = 1 (a scalar of SL(2, ℝ) is ±1); Γ0(3) has no trace 0 and Γ0(5) no trace ±1 (decided in ZMod 3, ZMod 5 from ad ≡ 1); the p = 1 clause with w₁ = S. RA-045: (a) t² − 4 ≡ (a − d)² mod p, and conversely a ≡ (t + s)/2 solves a² − ta + 1 ≡ 0 (p odd); (b) ad ≡ 1 mod 2 decided in ZMod 2. RA-020: `Nat.sq_mul_squarefree` and the unique decomposition; N = Tⁿw_p, N² = [[n²p − 1, −n], [np, −1]]. RA-024 / RA-058 / RA-052b: `IsFundUnit 40 6 1`, `IsFundUnit 8 2 1`, `IsFundUnit 5 1 1` by the finite certificate (B = 7, 4, 3); the larger eigenvalue ε of N from ε² − τε + 1 = 0, ℓ = 2 log ε by arcosh(cosh(log ε)). RA-036 / RA-066a: the hyperbolic traces are {t ≥ 3 a Γ0(p)-trace} ∪ {k√p : 4 < k²p} (from the two cosets), so min(t_min, n₀√p) is least; √p irrational for squarefree p > 1 separates the two progressions; t_min exists by [[1, 1], [p, p + 1]] (trace p + 2).
- The decimal clauses (RA-015a, RA-052b, RA-058): √2 ∈ [1.41421356237, 1.41421356238] and √5 ∈ [2.23606797749, 2.2360679775] by squaring; log(1 + √2) ∈ [0.881373587, 0.8813735871] and log φ ∈ [0.481211825, 0.4812118251] by `Real.exp_bound'` (14 terms with the remainder bound) above and `Real.sum_le_exp_of_nonneg` (14 terms) below, evaluated by `norm_num`; a deliberately false bracket (0.881373588) was run once and failed, as it must. Each printed decimal then falls in its truncation interval (3 + 2√2 = 5.82842712474… falls in the rounding interval, the disjunct the statement carries).
- route_note (RA-015a, RA-052b, RA-058): the decimal clauses are certified by the series brackets above; the print states the decimals without a derivation. No other leg departs from the printed route.
- Waits: `scratch/L-proofs/waits.log` holds 22 lines (other units' `lean`/`lake` processes; each wait cleared after one or two 15 s polls). No overlap seen at a build or Comparator start.
- Comparator: `bash tools/comparator.sh RootAtlas/Floors` (after `tools/waitlean.sh`), 2026-11-23T13:40:43Z–13:41:22Z, exit 0. Output (first line and the verdict; the full output is `scratch/L-proofs/comparator.out`):
```
comparator.sh @ 2026-11-23T13:40:43Z · unit RootAtlas/Floors · landrun <comparator>/scripts/fake-landrun.sh (the macOS shim: NOT sandboxed)
Exporting #[RootAtlas.Floors.ra_002a_two_cosets, RootAtlas.Floors.ra_002a_trace_grading, RootAtlas.Floors.ra_015a_trace_set, RootAtlas.Floors.ra_015a_first_rung, RootAtlas.Floors.ra_015a_second_rung, RootAtlas.Floors.ra_020_factorisation, RootAtlas.Floors.ra_020_fricke_square_root, RootAtlas.Floors.ra_024_kernel_forty, RootAtlas.Floors.ra_024_two_floor, RootAtlas.Floors.ra_035_rungs, RootAtlas.Floors.ra_035_threshold, RootAtlas.Floors.ra_035_order, RootAtlas.Floors.ra_035_order_level_one, RootAtlas.Floors.ra_035_hyperbolic_case, RootAtlas.Floors.ra_036_two_progressions, RootAtlas.Floors.ra_037_level_two, RootAtlas.Floors.ra_037_level_three, RootAtlas.Floors.ra_037_level_five, RootAtlas.Floors.ra_045_odd_prime, RootAtlas.Floors.ra_045_level_two, RootAtlas.Floors.ra_052b_floor_systole, RootAtlas.Floors.ra_058_setup, RootAtlas.Floors.ra_058_doubling_law, RootAtlas.Floors.ra_066a_floor_systole, propext, Quot.sound, Classical.choice, Nat.add, Nat.sub, Nat.mul, Nat.pow, Nat.gcd, Nat.div, Nat.mod, Nat.beq, Nat.ble, Nat.land, Nat.lor, Nat.xor, Nat.shiftLeft, Nat.shiftRight, String.ofList, Char.ofNat, List, eagerReduce] from RootAtlas.Floors.Solution
Running Lean default kernel on solution.
Lean default kernel accepts the solution
Your solution is okay!
```
- `#print axioms` (scratch `scratch/L-proofs/axioms.lean`: `import RootAtlas.Floors.Solution` + one line per theorem; `lake env lean`, 2026-11-23T13:41:42Z, exit 0):
```
'RootAtlas.Floors.ra_002a_two_cosets' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_002a_trace_grading' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_015a_trace_set' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_015a_first_rung' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_015a_second_rung' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_020_factorisation' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_020_fricke_square_root' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_024_kernel_forty' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_024_two_floor' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_035_rungs' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_035_threshold' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_035_order' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_035_order_level_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_035_hyperbolic_case' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_036_two_progressions' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_037_level_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_037_level_three' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_037_level_five' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_045_odd_prime' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_045_level_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_052b_floor_systole' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_058_setup' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_058_doubling_law' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Floors.ra_066a_floor_systole' depends on axioms: [propext, Classical.choice, Quot.sound]
```
- `shasum -a 256 Challenge.lean` at phase close (2026-11-23T13:42:40Z): `4e7c5e5ba8ca54736b529d6283d4132cac12c4126aa6cb70c0de6a2c503662d9` — unchanged (= V₂'s signed `statement_sha256`).
- STATEMENT-CHANGE-NEEDED: none. OPEN: none. `comparator.json` unchanged (24 names). Phase proofs: PROVED 24/24.
- Self-scan 2026-11-23T13:43:01Z (the brief's line, on the four files of this directory; this entry then appended): `Solution.lean:0`, `BUILD-LOG.md:0`, `formalization.yaml:0`, `comparator.json:0`, grep exit 1 (no hit). `formalization.yaml`: the eleven rows `status: "PROVED"`, `route_note:` on RA-015a, RA-052b, RA-058, and the `proofs_phase:` block appended (closed 2026-11-23T13:42:58Z).
