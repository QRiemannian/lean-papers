# BUILD-LOG — RootAtlas.FixedPoints (leg RA-095a-fp)

Seat L, phase statements. Brief: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/FixedPoints/SEAT-L-statements.md` (sha256 `cc990f73026aece77544e0ca305a27557abc57a06dbac7ea1601c14cb93b31f3`, checked at 2026-11-23T18:17:28Z).

## Paper digests (2026-11-23T18:17:28Z, `shasum -a 256`)
- served source, frozen copy `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/editions/B1-PUB-served-source-4467dd95.md`: `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` — matches.
- served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`: `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` — matches.

## Spec
- `specs/RA-095a-fp.md`, last `V1:` line at l. 150 read at 2026-11-23T18:17:28Z; its verdict word is green.

## Challenge.lean assembled (2026-11-23T18:18Z)
- Built from `specs/RA-095a-fp.md §5` (the block above the first `V1:` line). Statement text — everything outside comments and docstrings — equal to the spec block (Python comparison with comments and docstrings stripped: `True`, script `scratch/L-statements/cmp.py`). The definition `A` is the spec's text byte for byte, its docstring the spec's.
- Docstring-only changes (no statement text touched): a module docstring added after `import Mathlib`; the locus lines of `ra_095a_fp_A` and `ra_095a_fp_conj` read `Locus: §9.1, (9.3)–(9.4), B1-PUB.md l. … ` (section and equation tags added, as the brief asks of each theorem docstring; line ranges as the spec's, 3026–3032 and 3022–3032).
- SURFACE-CHANGE: none.
- Longest line 96 code points; imports: `import Mathlib` only; no `axiom`, `native_decide` or `set_option`.

## Builds
- Wait: `pgrep -f 'check[.]sh --allow-dirty'` printed nothing at 2026-11-23T18:18:14Z; `tools/waitlean.sh` cleared with no wait (no `waits.log` line written).
- build 1: `lake build RootAtlas.FixedPoints.Challenge` start 2026-11-23T18:18:14Z, end 2026-11-23T18:18:40Z, exit 0; first error: none. Output `scratch/L-statements/build1.log`: two warnings, both "declaration uses `sorry`" (l. 47, l. 55); no other warning.
- sorry warnings 2 · theorems 2

## Files
- `comparator.json` and `formalization.yaml` written 2026-11-23T18:19:13Z; `formalization.yaml` parses (Ruby YAML), `comparator.json` parses (Python json).
- `statement_sha256_draft` = `shasum -a 256 Challenge.lean` after build 1: `4876a19a163732fad02238d03e772c881d7ec6de77b23656008a4520b83c7830`.
- No `Solution.lean` in this phase.

# Seat L, phase proofs

Brief: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/FixedPoints/SEAT-L-proofs.md` (sha256 `31780f674eb291e27179ce52b8daf58f5854e2605eefd759d21f863d0b331038`, checked at 2026-11-23T18:26:54Z).

## Digests at start (2026-11-23T18:26:54Z, `shasum -a 256`)
- `Challenge.lean`: `4876a19a163732fad02238d03e772c881d7ec6de77b23656008a4520b83c7830` — equals the frozen `statement_sha256`.
- served source, frozen copy `atlas-lean/editions/B1-PUB-served-source-4467dd95.md`: `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` — matches.
- served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`: `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` — matches.

## Prelude
- PRELUDE-RULE RA-FixedPoints: Solution imports Mathlib only
- No Cyclotomic theorem used (the finite part is closed directly by factoring the two quadratics).

## Scratch iteration (`lake env lean`)
- Wait: `pgrep -f 'check[.]sh --allow-dirty'` printed nothing at 2026-11-23T18:27:42Z; `tools/waitlean.sh` cleared with no wait.
- try1 (`scratch/L-proofs/try1.lean`) 2026-11-23T18:27:42Z → 18:28:02Z: one error (`ring failed` in the factorisation of z² − z − 1: `goldenRatio` is an abbrev for (1 + √5)/2, so the combination needs √5² = 5, not φ + ψ = 1 and φψ = −1); two unused-simp-argument warnings.
- try2 (`scratch/L-proofs/try2.lean`) 2026-11-23T18:28:0xZ → 18:28:17Z: exit 0, no output.
- `Solution.lean` assembled 2026-11-23T18:29Z from `Challenge.lean`'s own text (the `open` lines and `def A` with its docstring, and both theorem docstrings and statements, copied by script; Python string comparison: both statements `True`, the opens-and-definition block `True`); only the module docstring is new; helpers inserted between `A` and the theorems; longest line 97.

## Builds
- build 1: `lake build RootAtlas.FixedPoints.Solution` start 2026-11-23T18:28:44Z, end 2026-11-23T18:29:05Z, exit 0; first error: none. Output `scratch/L-proofs/build1.log` (`✔ [8706/8706] Built RootAtlas.FixedPoints.Solution`, no warning). Both theorems closed in this one build (the two proofs were elaborated together in scratch first, so the per-theorem build and the final build are the same build).
- sorry warnings 0 · statements phase read 2  (`/usr/bin/grep -c 'declaration uses `sorry`' scratch/L-proofs/build1.log` → 0; the statements phase's build 1 read 2)

## Axioms (`scratch/L-proofs/axioms.lean` by `lake env lean`, 2026-11-23T18:29:10Z → 18:29:19Z)
```
'RootAtlas.FixedPoints.ra_095a_fp_A' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.FixedPoints.ra_095a_fp_conj' depends on axioms: [propext, Classical.choice, Quot.sound]
```
No `sorry`, `admit`, `axiom`, `native_decide` or `set_option` in `Solution.lean` (`/usr/bin/grep`, 0 hits).

## Comparator (2026-11-23T18:29:23Z → 18:30:01Z, `bash tools/comparator.sh RootAtlas/FixedPoints`, exit 0; landrun shim, not sandboxed)
Full output `scratch/L-proofs/comparator.out` (17 lines); its last three:
```
Running Lean default kernel on solution.
Lean default kernel accepts the solution
Your solution is okay!
```
The Challenge replay printed its two expected `sorry` warnings (l. 47, l. 55).

## Waits
`scratch/L-proofs/waits.log`: no line written — every `tools/waitlean.sh` call cleared with no wait; no overlap seen.

## Digests at end (2026-11-23T18:30:17Z)
- `Challenge.lean`: `4876a19a163732fad02238d03e772c881d7ec6de77b23656008a4520b83c7830` — frozen `statement_sha256` `4876a19a163732fad02238d03e772c881d7ec6de77b23656008a4520b83c7830`.

## Helper lemmas
`fp_infty_mem_iff`, `fp_coe_mem_iff`, `fp_A_coe`, `fp_conj_coe` (all public, unit prefix `fp_`).

## Route
printed — the page's own step: finite fixed points are the roots of c z² + (d − a) z − b (mathlib's `fixpointPolynomial_aeval_eq_zero_iff`), ∞ is fixed iff c = 0, and the quadratics z² − z − 1, z² + z − 1 factor with the printed roots; nothing beyond the print.
