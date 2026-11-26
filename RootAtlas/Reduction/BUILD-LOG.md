# BUILD-LOG — unit RA-Reduction (`RootAtlas/Reduction`; legs RA-105a, RA-105b — Theorem 10.5)

Seat L (Lean coder), PHASE STATEMENTS, brief
`Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Reduction/SEAT-L-statements.md`
(sha256 `38339c7fc506d37165fee83ec5c4f2ce54ff86fb64f1bf8819259859854d91f0`, read 2026-11-23T15:08:19Z,
prefix equal to the dispatch's `38339c7fc506d371`). Clocks from `date -u`. No git, no web.

- seat opened 2026-11-23T15:08:19Z; this file (first artefact) 2026-11-23T15:09Z
- unit scope: **beyond the agreed scope** (`scope: beyond-agreed` in `formalization.yaml`)
- digests read 2026-11-23T15:08:19Z by `shasum -a 256`, both equal to the brief's:
  - source `Orchestrator/Papers/B1/draft/B1-PUB.md`
    `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`
  - pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`
    `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`
- inputs read: the brief; `specs/RA-105a.md` (V1-GREEN 2026-11-23T15:06:39Z) and
  `specs/RA-105b.md` (V1-GREEN 2026-11-23T15:06:39Z), each read above its `V1:` line by `awk`;
  the M seat's probe `units/Reduction/scratch/M/probe.lean`; `RootAtlas/Parabolic/{comparator.json,
  formalization.yaml, Challenge.lean, BUILD-LOG.md}` for the schema.
- counts from the specs' §5 Lean blocks: RA-105a 1 definition + 1 theorem; RA-105b 5 definitions
  + 5 theorems — 6 definitions and 6 theorems in all, equal to the brief's summary.

## Builds
- **arrangement (no statement text touched):** the specs' §5 blocks place `powTrace` and
  `ra_105a_trace_pow` before the five RA-105b definitions; `Challenge.lean` gathers the six
  definitions into one contiguous block above the six theorems (the brief's rule, so the next
  phase restates the non-theorem block byte-identically). Docstrings gained the leg id on the
  definitions and the pdf prefix `e08954fc` (with page where the spec names it) on every
  declaration; no declaration line outside a docstring differs from the specs' §5 text. Mechanical
  check 2026-11-23T15:09Z: the set of non-docstring, non-blank lines of `Challenge.lean` (minus
  `import Mathlib`) equals that of the two specs' §5 Lean blocks — `diff` exit 0 (scratch
  `units/Reduction/scratch/L-statements/{spec-u.txt, mine-u.txt}`).
- **SURFACE-CHANGE:** none. Every definition and theorem is the spec's §5 text as written; no
  ascription, coercion, `open` or binder was changed.
- **STATEMENT-CHANGE-NEEDED:** none.
- line lengths: 0 lines over 100 code points (`perl -CSD` length scan, 2026-11-23T15:09Z).
- **B1** 2026-11-23T15:09:27Z → 15:09:59Z — `lake build RootAtlas.Reduction.Challenge` (after the
  `check.sh` poll, clear, and `tools/waitlean.sh`, no wait) · exit **0** ·
  `Build completed successfully (8706 jobs)`, Challenge 26 s · first error: none · **Final.**
  Warning list, pasted:
  ```
  ⚠ [8706/8706] Built RootAtlas.Reduction.Challenge (26s)
  warning: RootAtlas/Reduction/Challenge.lean:82:8: declaration uses `sorry`
  warning: RootAtlas/Reduction/Challenge.lean:89:8: declaration uses `sorry`
  warning: RootAtlas/Reduction/Challenge.lean:94:8: declaration uses `sorry`
  warning: RootAtlas/Reduction/Challenge.lean:100:8: declaration uses `sorry`
  warning: RootAtlas/Reduction/Challenge.lean:107:8: declaration uses `sorry`
  warning: RootAtlas/Reduction/Challenge.lean:112:8: declaration uses `sorry`
  Build completed successfully (8706 jobs).
  ```
  `sorry warnings 6 · theorems 6` (``/usr/bin/grep -c 'declaration uses `sorry`'`` on the build
  log = 6; `/usr/bin/grep -c '^theorem '` on `Challenge.lean` = 6); `/usr/bin/grep -c 'warning'`
  on the build log = 6 — nothing but the `sorry` warnings.
- **inspect 1** 2026-11-23T15:10:41Z → 15:10:56Z — scratch `scratch/L-statements/inspect-1.lean`
  (outside the repo; `import RootAtlas.Reduction.Challenge`, `#check`/`#print` with
  `pp.fullNames`) via `lake env lean` (after `tools/waitlean.sh`, no wait) · no error.
  `PSL(2, ℤ)` resolves to `Matrix.ProjectiveSpecialLinearGroup (Fin 2) ℤ`; `k` of the primitive
  predicate is `ℕ`; `γ i j` in `FormEquiv` is the SL(2, ℤ) → matrix coercion; `ra_105a_trace_pow`
  reads `(↑(g ^ k)).trace = powTrace (↑g).trace k`; `ra_105b_form_classes_finite` reads as the spec.
- other declarations: `/usr/bin/grep -c -E '^(def|abbrev|structure|class|instance|notation|axiom) '`
  = 6 (the six definitions); no `axiom`, `native_decide` or `set_option` in the file.
- waits: `tools/waitlean.sh` logged none (no `waits.log` lines written); the `check.sh` poll found
  no run before B1 or inspect 1; no overlap seen.
- `Solution.lean`: not written (this phase).
- `Challenge.lean` sha256 `60d9f49500bc9e1f44e06c8993775cc13fe06455e0f7f353e58cd78ebb2e6522` (2026-11-23T15:11:31Z), written as `statement_sha256_draft` in `formalization.yaml`.
- seat closed 2026-11-23T15:11:36Z.

- PRELUDE-RULE RA-Reduction: Solution imports Mathlib only
- proofs phase, part 1 (seat L, brief `units/Reduction/SEAT-L-proofs.md` sha256 `92b5d86251da7ad7a39b6e7d7964a417486615d8aed73d063622f88b7bb2ccc0`) opened 2026-11-23T15:18:58Z; `Challenge.lean` sha256 at start `60d9f49500bc9e1f44e06c8993775cc13fe06455e0f7f353e58cd78ebb2e6522` (2026-11-23T15:18:58Z); plan `scratch/L-proofs/PLAN.md` 2026-11-23T15:20:50Z

## Proofs phase, part 1 — seat L (all six theorems proved; the plan's parts 2–3 not needed)

Waits before every Lean/lake/Comparator command: the `check[.]sh --allow-dirty` poll printed nothing each time; `tools/waitlean.sh` logged three waits on other units' Lean processes (`scratch/L-proofs/waits.log`: 15:26:16Z → clear 15:27:01Z; 15:28:28Z → clear 15:28:43Z; 15:29:12Z → clear 15:29:57Z). No overlap seen inside a run of mine.

- scratch elaboration 1 — `lake env lean scratch/L-proofs/x.lean` (the whole Solution draft), 2026-11-23T15:27:01Z → 15:27:15Z, exit 1; first error `x.lean:89:90: unsolved goals` (the Cayley–Hamilton entries: `simp` turned the ℤ-smul into a scalar-matrix product). Five errors in all, fixed: `simp only` with `smul_apply`; `Int.emod_lt` read through `Int.abs_eq_natAbs`; a second `coe_mul` in the trace-of-conjugate rewrite; `Matrix.SpecialLinearGroup.coe_one` named in full (ModularGroup's was picked); one surplus `norm_num`.
- scratch elaboration 2 — same file, ended 2026-11-23T15:27:59Z, exit 1; first error `x.lean:89:90: unsolved goals` (`ring` leaves a `ring_nf` goal inside `first`, so the `linear_combination` arm never ran) — fixed with `ring1`.
- scratch elaboration 3 — same file, ended 2026-11-23T15:28:16Z, exit 0, no error, no warning.
- `Solution.lean` installed from the scratch draft; the restated block (Challenge l. 37–79) sha256 `3f034ffcc246088d343c9b7e718091925322eec53fe756e85ed88660312c1c12` in both files (byte-identical); the six `theorem … := by` statement blocks `diff`-equal between Challenge and Solution.
- **build P1** — `lake build RootAtlas.Reduction.Solution`, 2026-11-23T15:28:43Z → 15:29:02Z, **exit 0**, wall 19 s, `Build completed successfully (8706 jobs).`; no error; `wc -c Solution.lean` = 36595. Warnings: 13 lines, all the `linter.flexible` style linter (Solution l. 94 — this unit's entry lemma; l. 467, 480, 659 — inside lemmas copied from Parabolic, which carries the same lines); none a `sorry`.
- **sorry count** — ``/usr/bin/grep -c 'declaration uses `sorry`' scratch/L-proofs/build1.log`` = **0** (the statements phase's build log read 6 — `sorry warnings 6` above). `/usr/bin/grep -n -E 'sorry|admit|axiom |native_decide|set_option' Solution.lean` — no line.
- **axioms** — `lake env lean scratch/L-proofs/axioms.lean` (`import RootAtlas.Reduction.Solution` + six `#print axioms`), 2026-11-23T15:29:57Z, exit 0:
  ```
  'RootAtlas.Reduction.ra_105a_trace_pow' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Reduction.ra_105b_finite' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Reduction.ra_105b_count_two' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Reduction.ra_105b_form_classes_finite' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Reduction.ra_105b_total_finite' depends on axioms: [propext, Classical.choice, Quot.sound]
  'RootAtlas.Reduction.ra_105b_le_total' depends on axioms: [propext, Classical.choice, Quot.sound]
  ```
- **Comparator** — `bash tools/comparator.sh RootAtlas/Reduction`, 2026-11-23T15:30:04Z → 15:30:30Z, **exit 0**; `comparator.json` lists the six names (unchanged — all six proved). Output tail:
  ```
  Build completed successfully (8706 jobs).
  WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec …/lean4export RootAtlas.Reduction.Solution -- RootAtlas.Reduction.ra_105a_trace_pow RootAtlas.Reduction.ra_105b_finite RootAtlas.Reduction.ra_105b_count_two RootAtlas.Reduction.ra_105b_form_classes_finite RootAtlas.Reduction.ra_105b_total_finite RootAtlas.Reduction.ra_105b_le_total propext Quot.sound Classical.choice …
  Running Lean default kernel on solution.
  Lean default kernel accepts the solution
  Your solution is okay!
  ```
  (landrun is the macOS shim — not sandboxed; full output `scratch/L-proofs/comparator.out`.)
- `formalization.yaml`: both legs `status: "PROVED"`, routes `printed` (RA-105b's class finiteness goes through the fixed-point forms of (3.3) and their reduction, as the page does; the cited form-class finiteness is built, not cited), `proofs_phase:` block appended after `v2_signed:` (part 1, closed 2026-11-23T15:30:49Z, axioms, solution sha256 `580cf26cdf5acfd5d99d294008dd69ca3db628393b9a1e9dbe3265fb89b72c91`); no line from `statement_sha256_draft:` through `v2_signed:` changed.
- `Challenge.lean` sha256 at end `60d9f49500bc9e1f44e06c8993775cc13fe06455e0f7f353e58cd78ebb2e6522` (2026-11-23T15:31:00Z) — equal to the start and to `statement_sha256`.
- seat (proofs phase, part 1) closed 2026-11-23T15:31:27Z
