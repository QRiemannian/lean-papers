# BUILD-LOG — RootAtlas.CorrectedRemarks (PHASE statements)

Seat L, statements phase. Brief: `atlas-lean/units/CorrectedRemarks/SEAT-L-statements.md`
(sha256 `aaa2d9d51abf1766efd5e501fbf27c396a305a60f796381b09a4da7efbd73694`, checked 2026-11-24T13:31Z).

## 2026-11-24T13:31:10Z — source digests at this phase
- `Orchestrator/Papers/B1/draft/B1-PUB.md` sha256
  `4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741` — matches the brief.
- `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf` sha256
  `cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a` — matches the brief.

## Phase statements

Specs: `specs/RA-046-rem-ce.md` §3, §5 · `specs/RA-050a-attr-ce.md` §3, §5 ·
`specs/RA-085a-exact-ce.md` §3, §5; unit summary `specs/_UNIT-RA-CorrectedRemarks.md`.
Scratch: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/CorrectedRemarks/scratch/L-statements/`.

- 2026-11-24T13:31:07Z verdict-word count before the first write (/usr/bin/grep -c -E over
  Challenge.lean, formalization.yaml, BUILD-LOG.md): all three "No such file or directory" (none
  existed yet).
- 2026-11-24T13:32Z Challenge.lean written from the specs' §5 Lean text (the M-2 probe
  `scratch/M-2/probe.lean` as the layout start). Each theorem docstring = the spec's §5 docstring
  text, then added lines carrying the leg id, the locus (section, remark, corrected `B1-PUB.md`
  line range) and the pdf prefix `cd949595`, as the brief asks.
- 2026-11-24T13:32:37Z definition byte-identity (`scratch/L-statements/checks.py`, output
  `checks.out`; and `diff` of each neighbour line against the matching line of Challenge.lean):
  `realizedTraceSet` vs `RootAtlas/EvenStages/Challenge.lean` l. 50–52 — diff exit 0, identical;
  `open scoped goldenRatio MatrixGroups UpperHalfPlane` vs `RootAtlas/Golden/Challenge.lean` l. 42,
  `RMat` l. 47, `S` l. 50, `T` l. 53, `R` l. 56, `word` l. 69 — each diff exit 0, identical.
- 2026-11-24T13:32:37Z spec-block substring check (same script): for each of the seven theorems,
  the spec's §5 docstring text (its closing ` -/` removed) is a byte-substring of Challenge.lean —
  True ×7; the statement text from `theorem` through `sorry` is a byte-substring — True ×7. The
  whole §5 block of each spec is not a byte-substring (False ×3) only because each docstring
  carries the brief's added leg/locus/pdf-prefix lines before its ` -/`; no statement byte differs.
- Line check: 0 line(s) over 100 code points. Theorems: 7.
- ELAB-ADJUST: none (every statement and definition elaborated as the specs write them).
- lake build RootAtlas.CorrectedRemarks.Challenge: `pgrep -f 'check[.]sh'` and
  `pgrep -f 'k-run[.]sh'` printed nothing at 13:32:41Z; wait (tools/waitlean.sh) begun
  2026-11-24T13:32:45Z, cleared at once (no wait line, so no `waits.log` written); build
  2026-11-24T13:32:45Z–13:33:12Z (bounded by perl alarm 580 s), exit 0
  ("Build completed successfully (8706 jobs)."), first error: none; seven warnings, each
  `declaration uses `sorry`` at Challenge.lean l. 91, 100, 109, 117, 127, 139, 149, and no other
  warning; output at `scratch/L-statements/build-statements.log`.
- sorry warnings 7 · theorems 7
- Challenge.lean sha256 after the final green build:
  bc9a3c8d42cec16b0d314b0e1c7603d35451a01e30b6debf3c6d122989563f69 (written to
  formalization.yaml statement_sha256_draft).
- 2026-11-24T13:33:37Z comparator.json (seven fully-qualified names; the list equals the
  Challenge's `theorem` lines, diff exit 0) and formalization.yaml (six definitions, three rows
  STATED, route printed, grade A-local, beyond false, no count_held) written; both parse
  (/usr/bin/ruby -ryaml -rjson, rc 0). No statement_sha256 and no v2_signed field written.
- No pdf page dump made in this phase (the served pdf's digest was read; no text extracted).
- 2026-11-24T13:33:56Z source digests read again before the return: `B1-PUB.md`
  4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 · served pdf
  cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a — both unchanged.

# PHASE proofs — 2026-11-24T13:43:08Z

Seat L, proofs phase. Brief: `atlas-lean/units/CorrectedRemarks/SEAT-L-proofs.md`
(sha256 `a3670fcd8ed5287834918f87b14d43585a63d2af680f95a639394966cfcc51f1`, checked 2026-11-24T13:42:59Z).
Scratch: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/CorrectedRemarks/scratch/L-proofs/`.

- edition_read: 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 2026-11-24T13:42:59Z (frozen copy)
- 2026-11-24T13:42:59Z Challenge.lean sha256 at start:
  bc9a3c8d42cec16b0d314b0e1c7603d35451a01e30b6debf3c6d122989563f69
- 2026-11-24T13:42:59Z verdict-word count before the first write (/usr/bin/grep -c -E over
  Challenge.lean, formalization.yaml, BUILD-LOG.md): Challenge.lean:0 · formalization.yaml:0 ·
  BUILD-LOG.md:0
- PRELUDE-RULE RootAtlas.CorrectedRemarks: Solution imports Mathlib — 2026-11-24T13:43:44Z (no neighbour
  Solution module imported; the proofs are self-contained, so no bridge lemma is needed)
- Neighbour theorems used: none (no neighbour Solution imported). Read for technique only:
  `RootAtlas/Floors/Solution.lean` `ra_045_level_two` (the parity of Γ0(2)'s traces) and
  `RootAtlas/Golden/Solution.lean` (φ's irrationality through `Irrational.ne_rational`). Bridge
  lemmas: none (the six definitions are restated, not imported).
- 2026-11-24T13:45:55Z Solution.lean written (head + the Challenge's l. 40–83 copied by `sed -n` +
  proofs). Wait (tools/waitlean.sh) cleared at once each time (no wait line; no `waits.log`
  written); `pgrep -f 'check[.]sh'` / `pgrep -f 'k-run[.]sh'` printed nothing before each run.
- lake build RootAtlas.CorrectedRemarks.Solution #1 2026-11-24T13:45:55Z–13:46:20Z (perl alarm
  580 s): exit 1; first error l. 159:6 `ring failed` — two entries of `R ^ 4` need
  `φ² = φ + 1` with coefficient −1, not +1 (residual `5/2 − √5²/2 = 0`). Fixed by
  `first | linear_combination Real.goldenRatio_sq | linear_combination -Real.goldenRatio_sq`;
  lint-only tidy (`<;>` → newline, a deprecated set lemma name).
- build #2 2026-11-24T13:46:39Z–13:46:56Z: exit 0. build #3 (lint tidy) 13:47:11Z–13:47:29Z: exit 0.
- build #4 2026-11-24T13:48:45Z–13:49:01Z: exit 0, "Build completed successfully (8706 jobs).",
  first error: none (after `ra_046_rem_ce_int_side_ge_three` was moved from the parity bound to
  the plain integer step, so the clause takes the printed route: an integer above 2 is at least 3).
  sorry count (`/usr/bin/grep -c 'declaration uses `sorry`'` on `scratch/L-proofs/build-4.log`): 0.
  Remaining warnings: 3, each the style linter `linter.flexible` on the `simp` before
  `first | linear_combination …` in `crm_R4S` (l. 158); no other warning.
- Solution.lean: 0 lines over 100 code points; 0 hits for sorry/admit/axiom/native_decide/set_option;
  the definitions block (Solution l. 16–59) against Challenge l. 40–83: diff exit 0.
- Helper lemmas (11): crm_gamma0_two_even, crm_map_trace, crm_gamma0_two_ge_four, crm_R, crm_RS,
  crm_R4S, crm_word_rep, crm_powA, crm_powB, crm_const_word, crm_two_sign.
- ROUTE-NOTE RA-050a-attr-ce — not the printed route (the print attributes ±2 to the constant words
  from the census over cyclically reduced words of syllable length ≤ 12, l. 1642–1646): the Lean
  proof computes the constant words in closed form — R S = [[−1, −φ], [0, −1]] and, by φ² = φ + 1,
  R⁴ S = [[−1, 0], [−φ, −1]], so (R S)^k = (−1)^k [[1, kφ], [0, 1]] and
  (R⁴ S)^k = (−1)^k [[1, 0], [kφ, 1]] by induction on k; the trace is 2(−1)^k ∈ {2, −2} (both
  realized, k = 2 and k = 1) and the off-diagonal entry (−1)^k k φ ≠ 0 for k ≥ 1 rules out ±1;
  S's trace 0 and its (0, 0) entry 0 give the elliptic clause directly.
- RA-046-rem-ce: printed route (integrality for "≥ 3"; Lemma 5.2(b)'s parity — c even forces
  a d odd, so a + d is even — for "≥ 4"; `Real.sq_sqrt` arithmetic for the real clauses). No
  ROUTE-NOTE.
- RA-085a-exact-ce: printed route (x + yφ = 4φ forces y = 4, x = 0 by φ's irrationality,
  `Real.goldenRatio_irrational.ne_rational`; then x + yψ = 4ψ = 2 − 2√5). No ROUTE-NOTE.
- 2026-11-24T13:49:10Z–13:49:41Z `bash tools/comparator.sh RootAtlas/CorrectedRemarks` (final
  Solution, sha256 8ebd9003696e874af19c74eb6c685b43127acda654d3034c592ef58243e6f3c9), exit 0;
  output in `scratch/L-proofs/comparator-final.log`; its verdict lines:
    comparator.sh @ 2026-11-24T13:49:10Z · unit RootAtlas/CorrectedRemarks · landrun <comparator>/scripts/fake-landrun.sh (the macOS shim: NOT sandboxed)
    Running Lean default kernel on solution.
    Lean default kernel accepts the solution
    Your solution is okay!
  (an earlier run at 13:47:39Z–13:48:10Z on the pre-route-change file also read exit 0,
  "Your solution is okay!"; `scratch/L-proofs/comparator.log`.)
- 2026-11-24T13:49:41Z–13:49:46Z `lake env lean scratch/L-proofs/axioms.lean`, exit 0:
    'RootAtlas.CorrectedRemarks.ra_046_rem_ce_int_side_ge_three' depends on axioms: [propext, Classical.choice, Quot.sound]
    'RootAtlas.CorrectedRemarks.ra_046_rem_ce_p2_reals' depends on axioms: [propext, Classical.choice, Quot.sound]
    'RootAtlas.CorrectedRemarks.ra_046_rem_ce_parity_margin' depends on axioms: [propext, Classical.choice, Quot.sound]
    'RootAtlas.CorrectedRemarks.ra_046_rem_ce_p3_real' depends on axioms: [propext, Classical.choice, Quot.sound]
    'RootAtlas.CorrectedRemarks.ra_050a_attr_ce_constant_words' depends on axioms: [propext, Classical.choice, Quot.sound]
    'RootAtlas.CorrectedRemarks.ra_050a_attr_ce_elliptic_S' depends on axioms: [propext, Classical.choice, Quot.sound]
    'RootAtlas.CorrectedRemarks.ra_085a_exact_ce_four_phi' depends on axioms: [propext, Classical.choice, Quot.sound]
- 2026-11-24T13:49:46Z Challenge.lean sha256 at end:
  bc9a3c8d42cec16b0d314b0e1c7603d35451a01e30b6debf3c6d122989563f69 (unchanged).
- Table: ra_046_rem_ce_int_side_ge_three PROVED · ra_046_rem_ce_p2_reals PROVED ·
  ra_046_rem_ce_parity_margin PROVED · ra_046_rem_ce_p3_real PROVED ·
  ra_050a_attr_ce_constant_words PROVED · ra_050a_attr_ce_elliptic_S PROVED ·
  ra_085a_exact_ce_four_phi PROVED. Open: none. STATEMENT-CHANGE-NEEDED: none.
- comparator.json unchanged (all seven theorems proved). No pdf page dump made in this phase.
- 2026-11-24T13:50:13Z formalization.yaml: rows RA-046-rem-ce, RA-085a-exact-ce STATED → PROVED (route printed);
  row RA-050a-attr-ce STATED → PROVED, route printed → other, route_note carried from the
  ROUTE-NOTE line above; proofs_phase block appended; the signature lines untouched.
