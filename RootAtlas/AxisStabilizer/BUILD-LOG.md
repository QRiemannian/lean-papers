# BUILD-LOG — RootAtlas/AxisStabilizer (unit RA-AxisStabilizer; legs RA-065, RA-080) — BEYOND THE AGREED SCOPE

## PHASE statements — seat L, 2026-11-23T15:10:58Z
- Seat opened. Brief SEAT-L-statements.md sha256 242ebdebfb274d77… checked.
- Served pdf sha256 e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f (equal to the brief's).
- Source B1-PUB.md sha256 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5.

- Challenge.lean cut 2026-11-23T15:11Z by `scratch/L-statements/cut.py`: `import Mathlib`, the module docstring (`scratch/L-statements/docstring.txt`), then specs/RA-065.md §5's block (after its import line), one blank line, specs/RA-080.md §5's block. The two §5 blocks concatenated are `scratch/M/probe.lean` byte for byte (sha256 1803c6ef0a8e3156…, checked by comparison). Both specs close V1-GREEN 2026-11-23T15:09:08Z. 20 definitions, 4 theorems, no other declaration. Longest line 96 code points.
- No ELAB-FIX: every definition and statement is the spec's text byte for byte; it elaborated as written.
- No STATEMENT-CHANGE-NEEDED.

### lake build RootAtlas.AxisStabilizer.Challenge — 1
- waitlean: waited 2026-11-23T15:11:28Z on lean:73111 lake:73076 (another unit's build); clear 2026-11-23T15:11:43Z.
- clock 2026-11-23T15:11:43Z → 2026-11-23T15:12:07Z; command `perl -e 'alarm shift; exec @ARGV' 1500 lake build RootAtlas.AxisStabilizer.Challenge`; exit 0; first error: none.
- warning lines, as printed:
```
warning: RootAtlas/AxisStabilizer/Challenge.lean:128:8: declaration uses `sorry`
warning: RootAtlas/AxisStabilizer/Challenge.lean:134:8: declaration uses `sorry`
warning: RootAtlas/AxisStabilizer/Challenge.lean:173:8: declaration uses `sorry`
warning: RootAtlas/AxisStabilizer/Challenge.lean:190:8: declaration uses `sorry`
```
- sorry warnings 4 · theorems 4; other warnings 0.
- Challenge.lean sha256 6996290c8a5e07641d41e6d60264fcbe7398e76b68a18081083d4090778666a2 (204 lines).
- comparator.json and formalization.yaml written; formalization.yaml's last line is statement_sha256_draft (the Challenge.lean digest above); parsed clean (ruby YAML/JSON).
- Phase statements closed 2026-11-23T15:13:06Z: RA-065 STATED (ra_065_floor2, ra_065_floor5) · RA-080 STATED (ra_080_cone_points, ra_080_stabilizer). No Solution.lean.

## PHASE proofs — PART 1 — seat L, 2026-11-23T15:22:05Z
- Seat opened. Brief SEAT-L-proofs.md sha256 e750f9412784cdaf2f2690855420da4d95b9b666e7df5f122cbdae10f3d3039f checked.
- Challenge.lean sha256 at start: 6996290c8a5e07641d41e6d60264fcbe7398e76b68a18081083d4090778666a2
- Plan written before any Lean: `scratch/L-proofs/PLAN.md` (2026-11-23T15:27Z).
- Scratch elaborations (`lake env lean`, after waitlean each time): test1 (D1–D5) 15:31Z exit 1 (first error: unknown identifier `inv_eq_of_eq_inv`), then ambiguous `zpow_*` under `open Matrix` and a zpow multiplier rewrite; 15:33Z exit 0. test2 (D1–D7) exit 1 (first error: unknown identifier `inv_eq_of_eq_inv`; `√↑2` casts in the elliptic-trace lemmas), then exit 0.

### lake build RootAtlas.AxisStabilizer.Solution — P1-1 (development D0–D7)
- clock 2026-11-23T15:36:51Z → 2026-11-23T15:37:13Z; command `perl -e 'alarm shift; exec @ARGV' 1200 lake build RootAtlas.AxisStabilizer.Solution`; exit 0; first error: none. One style warning (a line over 100 characters, l. 503), rewrapped for the next build. sorry census 0. Solution.lean 1139 lines.
- Scratch elaborations test3 (D8–D9, the bead ladder at a floor from its data): exit 1 (first error: `as_aux_sends_mul` argument order in `as_aux_conj_swap`; then `UpperHalfPlane.SL_neg_smul` is the SL(2, ℤ) lemma — `as_aux_neg_smul` proved from the two real equations; the pointwise `MulAction SL(2, ℝ) (Set ℍ)` instance needed `open scoped Pointwise`), then exit 0. test4 (D10–D11 floor data, the two RA-065 theorems) exit 0 at the first run.

### lake build RootAtlas.AxisStabilizer.Solution — P1-2 (RA-065 both floors)
- clock 2026-11-23T15:43:34Z → 2026-11-23T15:44:00Z; command `perl -e 'alarm shift; exec @ARGV' 1200 lake build RootAtlas.AxisStabilizer.Solution`; exit 0; first error: none; warnings 0. sorry census 0. Solution.lean 1794 lines.
- `#print axioms` (scratch `axioms.lean`, `lake env lean` after the build):
```
'RootAtlas.AxisStabilizer.ra_065_floor2' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.AxisStabilizer.ra_065_floor5' depends on axioms: [propext, Classical.choice, Quot.sound]
```
- Scratch elaborations test5 (D12 circle preservation, D13 type model of G(4)): exit 1 (first error: `ring failed` in the root step of `as_aux_circle_preserve` — the coefficient now carries `y₀`; then a heartbeat timeout in the type-model subgroup, split into `as_aux_ty_mul` / `as_aux_ty_inv`; an `nlinarith` replaced by `add_eq_zero_iff_of_nonneg`), then exit 0. test6 (D14 stabiliser in a subgroup with a trace gap, D15 G(4) data, `ra_080_stabilizer`): exit 1 (first error: `ring failed` — `rw [as_aux_lam4] at t01` had rewritten λ inside `heckeT`; then a `rw` on an absent entry, an ambiguous `zpow_neg_one`), then exit 0.

### lake build RootAtlas.AxisStabilizer.Solution — P1-3 (RA-080 stabiliser)
- clock 2026-11-23T15:52:04Z → 2026-11-23T15:52:31Z; command `perl -e 'alarm shift; exec @ARGV' 1200 lake build RootAtlas.AxisStabilizer.Solution`; exit 0; first error: none; warnings 0. sorry census 0. Solution.lean 2369 lines.
- `#print axioms`:
```
'RootAtlas.AxisStabilizer.ra_065_floor2' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.AxisStabilizer.ra_065_floor5' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.AxisStabilizer.ra_080_stabilizer' depends on axioms: [propext, Classical.choice, Quot.sound]
```
- Scratch elaboration test7 (D16–D20: the coordinate `u` under an endpoint-fixing element, the unit semicircle and `dist(i, ·)`, `A`/`S`/`R` on the axis, point stabilisers and cone orders of G(4), `ra_080_cone_points`): exit 1 (first error: `unsolved goals ⊢ 2 / (1 + 1) = 1` in `as_aux_Q_one`; then ambiguous `zpow_mul` / `zpow_neg` under `open Matrix`), then exit 0. The `u`-step identity's linear combination was checked symbolically first (sympy, scratch `ustep.py`, `ustep2.py`: remainder 0).
- Definitions and statements checked against Challenge.lean by text: lines 28–123 and 136–166 of Challenge.lean occur verbatim in Solution.lean; each theorem's statement text occurs verbatim.

### lake build RootAtlas.AxisStabilizer.Solution — P1-4 (all four theorems)
- clock 2026-11-23T16:02:06Z → 2026-11-23T16:02:33Z; command `perl -e 'alarm shift; exec @ARGV' 1200 lake build RootAtlas.AxisStabilizer.Solution`; exit 0; first error: none; warnings 0. sorry census (``/usr/bin/grep -c 'declaration uses `sorry`'`` on the build log) 0. Solution.lean 2940 lines, sha256 75549fd008478af598415871ed73712655c8d97f182e06b91e869d9ae5198412. No `sorry`, `admit`, `axiom`, `native_decide` or `set_option` in Solution.lean (grep, 0 lines).
- `#print axioms` (scratch `axioms.lean`, `lake env lean` after the build):
```
'RootAtlas.AxisStabilizer.ra_065_floor2' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.AxisStabilizer.ra_065_floor5' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.AxisStabilizer.ra_080_cone_points' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.AxisStabilizer.ra_080_stabilizer' depends on axioms: [propext, Classical.choice, Quot.sound]
```

### Comparator — closing the phase
- clock 2026-11-23T16:02:52Z → 2026-11-23T16:03:47Z; command `perl -e 'alarm shift; exec @ARGV' 1200 bash tools/comparator.sh RootAtlas/AxisStabilizer`; exit 0. The landrun shim (not sandboxed) printed so. Output tail:
```
Exporting #[RootAtlas.AxisStabilizer.ra_065_floor2, RootAtlas.AxisStabilizer.ra_065_floor5, RootAtlas.AxisStabilizer.ra_080_cone_points, RootAtlas.AxisStabilizer.ra_080_stabilizer, propext, Quot.sound, Classical.choice, Nat.add, Nat.sub, Nat.mul, Nat.pow, Nat.gcd, Nat.div, Nat.mod, Nat.beq, Nat.ble, Nat.land, Nat.lor, Nat.xor, Nat.shiftLeft, Nat.shiftRight, String.ofList, Char.ofNat, List, eagerReduce] from RootAtlas.AxisStabilizer.Solution
Running Lean default kernel on solution.
Lean default kernel accepts the solution
Your solution is okay!
```
- comparator.json unchanged (all four names proved; no OPEN form needed). formalization.yaml: proofs_phase, rows_status appended below the signature lines (ruby YAML parse clean).
- waits.log: two waits on another unit's lean/lake (15:36:36Z–15:36:51Z, 15:41:03Z–15:41:34Z); no overlap seen otherwise.
- Challenge.lean sha256 at end: 6996290c8a5e07641d41e6d60264fcbe7398e76b68a18081083d4090778666a2
- Phase proofs closed by PART 1 at 2026-11-23T16:04:11Z: RA-065 PROVED (ra_065_floor2, ra_065_floor5) · RA-080 PROVED (ra_080_cone_points, ra_080_stabilizer). Step K not seated, V₃ not seated (notice 2026-11-23T11:57Z); tools/check.sh not run.
