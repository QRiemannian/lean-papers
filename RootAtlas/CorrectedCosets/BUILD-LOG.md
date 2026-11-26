# BUILD-LOG — RootAtlas.CorrectedCosets (leg RA-002b-ce)

Seat L, phase statements. Brief: `atlas-lean/units/CorrectedCosets/SEAT-L-statements.md`
(sha256 `f6e6b1712c8813479ee00be3c8e3ff12c7589f555ea95953a12e653ae24816cd`, checked 2026-11-24T13:11Z).

- 2026-11-24T13:11:33Z — log begun; unit directory created (did not exist before).
- edition_read: 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 · pdf cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a · 2026-11-24T13:11:33Z
  (live paths `Orchestrator/Papers/B1/draft/B1-PUB.md` and
  `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, read by digest; both match
  the brief. Line count of the source by `wc -l` / `awk NR`: 4068 — the brief writes 4,069; the
  file ends in a newline, so the count is 4068 lines; line numbers cited here are lines of this file.)
- 2026-11-24T13:11:33Z — verdict-word count before the first write (`/usr/bin/grep -c -E` over the
  three unit files): the files did not exist — `No such file or directory` ×3, grep exit 2.
- 2026-11-24T13:12Z — `Challenge.lean` assembled from `specs/RA-002b-ce.md §3` (definitions) and
  `§5` (statements). Python check (`scratch/L-statements/check.py`): the §3 block is a substring of
  `Challenge.lean` byte for byte; each §5 theorem from `theorem` to `sorry` is a substring; each §5
  docstring's text is the head of the written docstring (the leg id `L:RA-002b-ce`, the locus and
  the pdf prefix `cd949595` added after it — not a statement change); 0 lines over 100 code points.
  No SURFACE-CHANGE. No further declaration added.
- Wait: 2026-11-24T13:12:33Z `pgrep -f 'check[.]sh'` and `pgrep -f 'k-run[.]sh'` printed nothing;
  `tools/waitlean.sh` cleared at once (13:12:37Z; no line written to `waits.log`).
- build 1: `lake build RootAtlas.CorrectedCosets.Challenge` 2026-11-24T13:12:37Z–13:13:04Z, exit 0;
  first error: none. Output `scratch/L-statements/build-1.log`: two warnings, both
  ``declaration uses `sorry` `` (l. 60:8 `ra_002b_ce_disjoint_union`, l. 74:8
  `ra_002b_ce_level_one`), nothing else.
- sorry warnings 2 · theorems 2
- Definition bodies against `Floors` (2026-11-24T13:13Z):
  ```
  == diff gamma0R body: Floors l. 46,47 vs CorrectedCosets l. 39-40
  diff exit 0
  == diff wMat body: Floors l. 53,54 vs CorrectedCosets l. 45-46
  diff exit 0
  == diff gamma0Plus body: Floors l. 60,61 vs CorrectedCosets l. 51-52
  diff exit 0
  ```
  (each diff output empty)
- `/usr/bin/grep -n -E 'axiom|native_decide|set_option'` on `Challenge.lean`: no hit (exit 1).
- `Challenge.lean` sha256 after the green build (2026-11-24T13:13:18Z):
  `9b5582298d8a427a2fddd84140026a2beeaff28f8725da0bb23d40645d332b77` = `statement_sha256_draft:`.
- `comparator.json` (json parse ok) and `formalization.yaml` (YAML parse ok, ruby) written
  2026-11-24T13:13Z. No `Solution.lean` in this phase.
- 2026-11-24T13:13:58Z — closing counts: verdict-word count 0 / 0 / 0 on `Challenge.lean`,
  `formalization.yaml`, `BUILD-LOG.md` (grep exit 1); the brief's scan 0 on all four written
  files (grep exit 1). Note: no frozen copy of the corrected edition (`4d107d33…`) exists under
  `atlas-lean/editions/` (listed 13:13:58Z: `B1-PUB-served-source-4467dd95.md` alone).
- Phase statements closed: leg RA-002b-ce STATED (2 theorems).

## Phase proofs (seat L, one part)

Brief: `atlas-lean/units/CorrectedCosets/SEAT-L-proofs.md` (sha256 `0cc5d9658ddc77eb076ab795d07ab8686138df408c90b15b00baaa4a3eae7816`, checked 2026-11-24T13:20:30Z).

- 2026-11-24T13:20:46Z — phase begun. `Challenge.lean` sha256 at start (13:20:30Z):
  `9b5582298d8a427a2fddd84140026a2beeaff28f8725da0bb23d40645d332b77` = `statement_sha256:` (frozen).
- edition_read: 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 · pdf cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a · 2026-11-24T13:20:30Z
- Verdict-word count before the first write (13:20:30Z): `Challenge.lean:0`, `formalization.yaml:0`,
  `BUILD-LOG.md:0`.
- Wait (13:20:30Z): `pgrep -f 'check[.]sh'` printed 31737 and `pgrep -f 'k-run[.]sh'` printed 31708, 31727 —
  the orchestrator's K run on `RootAtlas/CorrectedSystole` (`bash tools/k-run.sh RootAtlas/CorrectedSystole`,
  elapsed 00:22). No lake command until both print nothing; polled once a minute.
- Wait cleared: 2026-11-24T13:21:43Z `pgrep -f 'check[.]sh'` and `pgrep -f 'k-run[.]sh'` printed nothing
  (one poll after the 13:20:30Z reading; the K run on `RootAtlas/CorrectedSystole` had ended).
- PRELUDE-RULE RA-CorrectedCosets: Solution imports Mathlib, RootAtlas.Floors.Solution
- Floors theorems the proofs use (from `RootAtlas/Floors/Solution.lean`, frozen, imported, not edited):
  `RootAtlas.Floors.ra_002a_two_cosets` (the union half, l. 252), `RootAtlas.Floors.fl_mem_gamma0R`
  (l. 127), `RootAtlas.Floors.fl_gamma0_dvd` (l. 136), `RootAtlas.Floors.fl_coe_map` (l. 123),
  `RootAtlas.Floors.fl_map_mul` (l. 678), `RootAtlas.Floors.fl_gamma0_one` (l. 686).
- Scratch probes (`lake env lean`, `scratch/L-proofs/`): probe1 13:22:03Z–13:22:10Z (state read, one
  `sorry` by design); probe2 13:22:41Z–13:22:47Z, first error `unsolved goals` at l. 80 (the step
  (√p)⁻¹·p = √p: `rw [← hsq]` also rewrote p under the root) — replaced by
  `rw [inv_mul_eq_div, div_eq_iff hs.ne', ← sq, hsq]`; rerun 13:22:54Z–13:22:57Z, no message.
- build 1: `lake build RootAtlas.CorrectedCosets.Solution` 2026-11-24T13:23:48Z–13:24:05Z, exit 0;
  first error: none. Both theorems built in this one build (one part, two theorems). Output
  `scratch/L-proofs/build-1.log`; this file's only messages: the flexible-`simp` linter at l. 90.
- build 2 (the l. 90 `simp` replaced by its `simp?` suggestion, `simp only [...]`):
  `lake build RootAtlas.CorrectedCosets.Solution` 2026-11-24T13:24:27Z–13:24:45Z, exit 0; first
  error: none; no message from `RootAtlas/CorrectedCosets/Solution.lean` (the log's warnings are the
  imported `RootAtlas/Floors/Solution.lean`'s own linter notes, replayed). Output
  `scratch/L-proofs/build-2.log`.
- sorry warnings 0 · statements phase read 2
  (``/usr/bin/grep -c 'declaration uses `sorry`' scratch/L-proofs/build-2.log`` → `0`; the statements
  phase's build 1 read 2, above.)
- Checks on `Solution.lean` (Python, 13:25Z): the Challenge's block from `open scoped MatrixGroups`
  through the `gamma0Plus` definition is a substring byte for byte; each theorem from `theorem` to
  `:= by` is a substring; `CorrectedCosets.Challenge` not imported; `sorry`, `admit`, `axiom`,
  `native_decide`, `set_option` each 0; 0 lines over 100 code points.
- Helpers (prefix `cc_`): `cc_not_isSquare`, `cc_irrational_sqrt`, `cc_int_mul_sqrt`, `cc_disjoint`,
  `cc_wMat_one`.
- `#print axioms` (`scratch/L-proofs/axioms.lean` by `lake env lean`, 13:24:56Z–13:25:00Z, exit 0):
  ```
  'RootAtlas.CorrectedCosets.ra_002b_ce_disjoint_union' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.CorrectedCosets.ra_002b_ce_level_one' depends on axioms: [propext, Classical.choice, Quot.sound]
  ```
- Comparator, `bash tools/comparator.sh RootAtlas/CorrectedCosets`, 2026-11-24T13:25:04Z–13:25:37Z,
  exit 0 (landrun shim, not sandboxed — `WARNING: THIS IS NOT REAL LANDRUN!`); last lines:
  ```
  Running Lean default kernel on solution.
  Lean default kernel accepts the solution
  Your solution is okay!
  ```
  Full output `scratch/L-proofs/comparator.out` (127 lines).
- Waits (`scratch/L-proofs/waits.log`): 13:23:03Z waiting on `lean:32959 lake:32938`; 13:23:18Z and
  13:23:33Z on `lake:33006 lean4export:33051 comparator:33027`; 13:23:48Z clear — another seat's
  build and Comparator run, before build 1; no overlap with this seat's own commands seen.
- `Challenge.lean` sha256 at end (13:25:45Z):
  `9b5582298d8a427a2fddd84140026a2beeaff28f8725da0bb23d40645d332b77` — frozen
  `9b5582298d8a427a2fddd84140026a2beeaff28f8725da0bb23d40645d332b77` (`statement_sha256:`); equal.
- Route: printed. The union half is `RootAtlas.Floors.ra_002a_two_cosets` (closure induction, the
  route `specs/RA-002b-ce.md §4` names); the disjointness half is the bottom-row argument of
  `specs/RA-002b-ce.md §4` step for step; the witness is S ∈ SL(2, ℤ). No ROUTE-NOTE written.
- Edition note: a frozen copy `atlas-lean/editions/B1-PUB-served-source-4d107d33.md` now exists
  (mtime 2026-11-24T13:19:57Z; sha256 `4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741`,
  equal to the served source), placed after the statements phase's 13:13:58Z listing.
- Phase proofs closed 2026-11-24T13:25:45Z: leg RA-002b-ce PROVED (2 theorems, 0 open).
