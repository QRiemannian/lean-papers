# BUILD-LOG — RootAtlas/Necklace

## PHASE statements (seat L, brief SEAT-L-statements.md sha256 15d6b3fec74c4ec1…, checked 2026-11-23T12:54:16Z)

- 2026-11-23T12:54:16Z served pdf sha256 e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f — equal to the brief's; docstring prefix e08954fc.
- 2026-11-23T12:54:16Z source B1-PUB.md sha256 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 — equal to the brief's.
- 2026-11-23T12:54:16Z Challenge.lean first draft written (spec §5 text of RA-063b and RA-063a).
- build 1: started 2026-11-23T12:54:20Z, ended 2026-11-23T12:54:39Z, `lake build RootAtlas.Necklace.Challenge` exit 1. First error: `RootAtlas/Necklace/Challenge.lean:33:4: failed to compile definition, consider marking it as 'noncomputable' because it depends on 'Real.instInv', which is 'noncomputable'` (also floorN at 44:4 via wMat, uCoord at 81:4 via Real.instDivInvMonoid); 3 `sorry` warnings, no other warning.
- ELAB-FIX wMat: `def wMat` → `noncomputable def wMat` (code-generation marker only; the body, type and value of the definition are unchanged — Real.sqrt and the real inverse have no executable code)
- ELAB-FIX floorN: `def floorN` → `noncomputable def floorN` (code-generation marker only; body `Tmat ^ n * wMat p` unchanged — it depends on the noncomputable wMat)
- ELAB-FIX uCoord: `def uCoord` → `noncomputable def uCoord` (code-generation marker only; body `(r - (z.re - e)) / z.im` unchanged — real division has no executable code)
- build 2: started 2026-11-23T12:55:04Z, ended 2026-11-23T12:55:19Z, `lake build RootAtlas.Necklace.Challenge` exit 0. No error. Warnings: 3 `declaration uses sorry` (lines 105, 113, 122 — ra_063b_floor2, ra_063b_floor5, ra_063a_accounting_law), 0 other. Line check: 0 lines over 100 code points.
- 2026-11-23T12:55Z code-text check: Challenge.lean with docstrings stripped and the three `noncomputable` markers removed is identical to the spec §5 code of RA-063b and RA-063a (47 lines, `diff` empty; scratch `L-statements/spec-code.txt`, `chal-code.txt`).
- STATED L:RA-063b (ra_063b_floor2, ra_063b_floor5); STATED L:RA-063a (ra_063a_accounting_law). No STATEMENT-CHANGE-NEEDED.
- 2026-11-23T12:56:07Z comparator.json and formalization.yaml written; statement_sha256_draft 624c3e92c51c805f5ce01cb46d929480b19fe588333946db97565e43fa1e64a6 (shasum -a 256 Challenge.lean after build 2).

## PHASE proofs (seat L, brief SEAT-L-proofs.md sha256 f7aec8720d1031b3…, checked 2026-11-23T13:07:04Z)

- 2026-11-23T13:07:04Z Challenge.lean sha256 at start: 624c3e92c51c805f5ce01cb46d929480b19fe588333946db97565e43fa1e64a6 — equal to formalization.yaml statement_sha256 (V2-signed 2026-11-23T13:00:22Z).
- PRELUDE-RULE RA-Necklace: Solution imports Mathlib
- ROUTE L:RA-063b: per floor, the axis of N = Tⁿ w_p is the circle of centre e, radius r (real fixed points e ± r); the point of A with u = t is unique and explicit (x = e + r(1 − t²)/(1 + t²), y = 2rt/(1 + t²)); N ∈ Γ0(p)⁺ maps the point u = t to u = t/ε² (exact identity mod √p² = p) and normalises Γ0(p) both ways (w_p [[a, b], [pc', d]] w_p⁻¹ = [[d, −c'], [−pb, a]], T ∈ Γ0(p)), so conjugation by N^{±1} carries "bead" and "visible" across; induction on k in steps of 2 from two base points — u = 1 fixed by F₀ = γ₀ w_p (trace 0), and the fixed-point equations with det = 1 force c = 0 for any integral fixer in Γ0(p) (so only ±1: invisible); u = ε fixed by E₁ ∈ Γ0(p), trace 0, ≠ ±1 (visible). The second equivalence via ε^k ε'^k = (εε')^k = (−1)^k. This is the §8 three-certificate route made mechanical; it does not use the coset table of Theorem 6.8 Leg 3.
- ROUTE L:RA-063a: the immediate corollary of ra_063b_floor2 and ra_063b_floor5, restricting k to −5 ≤ k ≤ 5 and −8 ≤ k ≤ 10.
- 2026-11-23T13:22:02Z Solution.lean written (scratch drafts elaborated with lake env lean under Orchestrator/…/units/Necklace/scratch/L-proofs/, T1–T6; T6 exit 0, no warnings).
- build 1: started 2026-11-23T13:22:08Z, ended 2026-11-23T13:22:24Z, `lake build RootAtlas.Necklace.Solution` exit 0. No error. Warnings: 10 style-linter warnings (5 `linter.flexible` at the `simp at him hre` of the denominator lemma, 4 `linter.flexible` at `simp [..]; decide` in the four Γ0(p)-membership lemmas, 1 `show` linter in the point definition); 0 `sorry`.
- 2026-11-23T13:23Z style pass on helpers only (the denominator lemma by `simpa` + `linear_combination`; `decide` straight after `Gamma0_mem`; `change` for `show`); no definition or statement text touched.
- build 2: started 2026-11-23T13:23:15Z, ended 2026-11-23T13:23:26Z, `lake build RootAtlas.Necklace.Solution` exit 0. No error, no warning.
- 2026-11-23T13:24:06Z axioms (`lake env lean` on scratch L-proofs/axioms.lean importing RootAtlas.Necklace.Solution), exit 0:
```
'RootAtlas.Necklace.ra_063b_floor2' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Necklace.ra_063b_floor5' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Necklace.ra_063a_accounting_law' depends on axioms: [propext, Classical.choice, Quot.sound]
```
- Comparator by hand: started 2026-11-23T13:24:32Z, ended 2026-11-23T13:24:55Z, `bash tools/comparator.sh RootAtlas/Necklace` exit 0 (landrun: the macOS shim, NOT sandboxed). Output:
```
comparator.sh @ 2026-11-23T13:24:32Z · unit RootAtlas/Necklace · landrun <comparator>/scripts/fake-landrun.sh (the macOS shim: NOT sandboxed)
Building RootAtlas.Necklace.Challenge
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec lake build RootAtlas.Necklace.Challenge
⚠ [8706/8706] Replayed RootAtlas.Necklace.Challenge
warning: RootAtlas/Necklace/Challenge.lean:105:8: declaration uses `sorry`
warning: RootAtlas/Necklace/Challenge.lean:113:8: declaration uses `sorry`
warning: RootAtlas/Necklace/Challenge.lean:122:8: declaration uses `sorry`
Build completed successfully (8706 jobs).
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec <comparator>/.lake/packages/lean4export/.lake/build/bin/lean4export RootAtlas.Necklace.Challenge -- RootAtlas.Necklace.ra_063a_accounting_law RootAtlas.Necklace.ra_063b_floor2 RootAtlas.Necklace.ra_063b_floor5 propext Quot.sound Classical.choice Nat.add Nat.sub Nat.mul Nat.pow Nat.gcd Nat.div Nat.mod Nat.beq Nat.ble Nat.land Nat.lor Nat.xor Nat.shiftLeft Nat.shiftRight String.ofList Char.ofNat List eagerReduce
Exporting #[RootAtlas.Necklace.ra_063a_accounting_law, RootAtlas.Necklace.ra_063b_floor2, RootAtlas.Necklace.ra_063b_floor5, propext, Quot.sound, Classical.choice, Nat.add, Nat.sub, Nat.mul, Nat.pow, Nat.gcd, Nat.div, Nat.mod, Nat.beq, Nat.ble, Nat.land, Nat.lor, Nat.xor, Nat.shiftLeft, Nat.shiftRight, String.ofList, Char.ofNat, List, eagerReduce] from RootAtlas.Necklace.Challenge
Building RootAtlas.Necklace.Solution
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec lake build RootAtlas.Necklace.Solution
Build completed successfully (8706 jobs).
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec <comparator>/.lake/packages/lean4export/.lake/build/bin/lean4export RootAtlas.Necklace.Solution -- RootAtlas.Necklace.ra_063a_accounting_law RootAtlas.Necklace.ra_063b_floor2 RootAtlas.Necklace.ra_063b_floor5 propext Quot.sound Classical.choice Nat.add Nat.sub Nat.mul Nat.pow Nat.gcd Nat.div Nat.mod Nat.beq Nat.ble Nat.land Nat.lor Nat.xor Nat.shiftLeft Nat.shiftRight String.ofList Char.ofNat List eagerReduce
Exporting #[RootAtlas.Necklace.ra_063a_accounting_law, RootAtlas.Necklace.ra_063b_floor2, RootAtlas.Necklace.ra_063b_floor5, propext, Quot.sound, Classical.choice, Nat.add, Nat.sub, Nat.mul, Nat.pow, Nat.gcd, Nat.div, Nat.mod, Nat.beq, Nat.ble, Nat.land, Nat.lor, Nat.xor, Nat.shiftLeft, Nat.shiftRight, String.ofList, Char.ofNat, List, eagerReduce] from RootAtlas.Necklace.Solution
Running Lean default kernel on solution.
Lean default kernel accepts the solution
Your solution is okay!
```
- PROVED L:RA-063b (ra_063b_floor2, ra_063b_floor5); PROVED L:RA-063a (ra_063a_accounting_law). No STATEMENT-CHANGE-NEEDED, no OPEN.
- 2026-11-23T13:25:05Z Solution.lean sha256 227ec82a515daa438b4b66cf0f197ebc7c410e6769f49f464a0032df826ff0e6; Challenge.lean sha256 at end 624c3e92c51c805f5ce01cb46d929480b19fe588333946db97565e43fa1e64a6 (equal to statement_sha256).
