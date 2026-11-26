# BUILD-LOG — RootAtlas.EvenStages

## PHASE statements (SEAT L)

- 2026-11-23T12:59:45Z SEAT L begun (PHASE statements); brief SEAT-L-statements.md sha256 63d397683a94f470878f1888548c2f52b3d3b0e88361a5261d689d17c76db030 (digest checked).
- 2026-11-23T12:59:45Z served hashes: B1-PUB.md 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 ; pdf e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f
- 2026-11-23T13:03:01Z Challenge.lean assembled from the fourteen specs' ```lean blocks (RA-043a §3 definitions; each spec's §5 theorems), all 36 theorems V1-GREEN in their specs' §8 and in `specs/_V1-RA-EvenStages.md`; started from the probe `scratch/M/probe.lean`, checked against the specs.
- DOC-LABEL §1.5 → §1.4 (decimal convention) — V₁ note. Applied in the docstrings of `ra_046_rem54_margins` and `ra_089c_margins` (spec text "§1.5 l. 253–256" → "§1.4 (l. 253–256)"), and named as "§1.4 (l. 253–256)" in the added locus line of `ra_089c_primitive`. No statement text touched.
- Docstrings: every theorem docstring = the spec's docstring + one added "Locus: §…, (tags), `B1-PUB.md` l. a–b; pdf `e08954fc`" line; every definition docstring names "(`B1-PUB.md`)" before its defining locus. Statement and definition code unchanged.
- 2026-11-23T13:03:01Z spec-block substring check (`scratch/L-statements/substr_check.py` → `substr_check.out`): 50 declarations (14 defs, 36 theorems) parsed from the specs; the CODE of each (from `def`/`theorem` to the end of the declaration) is a byte-substring of Challenge.lean: 50 OK, 0 FAIL; docstrings 50 augmented (as above), 0 identical; names and order equal to the specs'; 36 `sorry`; lines over 100 code points: none; `axiom` 0, `native_decide` 0, `set_option` 0.
- 2026-11-23T13:03:04Z `bash tools/waitlean.sh <scratch>/waits.log` — no wait (clear at once; no overlap seen); `lake build RootAtlas.EvenStages.Challenge` 13:03:04Z → 13:03:20Z: **exit 0**, first error: none. Warnings: 36 × `declaration uses `sorry`` (one per theorem), no other warning, no linter warning. "Build completed successfully (8706 jobs)." Output `scratch/L-statements/build-1.out`.
- ELAB-ADJUST: none — every statement elaborated as its spec writes it.
- SPEC-CHANGE-NEEDED: none.
- 2026-11-23T13:04:19Z `comparator.json` written (36 fully-qualified names taken from Challenge.lean in file order; permitted axioms propext, Quot.sound, Classical.choice; enable_nanoda false). `formalization.yaml` written (14 definitions; 14 rows, 36 theorems, status STATED, beyond false; route other at RA-046, RA-088, RA-N1, printed elsewhere; route_note at RA-043c, RA-086b, RA-089b; no count_held; no statement_sha256, no v2_signed).
- 2026-11-23T13:04:19Z statement_sha256_draft = shasum -a 256 Challenge.lean after the final green build = f34602971ca3079d96d9ce0f5159d46e5934e8a3c6c908d66144e31cbf16b42e (the file built at 13:03:04Z, unchanged since).
- 2026-11-23T13:04:26Z self-scan (the brief's command) on Challenge.lean, comparator.json, formalization.yaml, BUILD-LOG.md: each file 0, exit 1 (clean). PHASE statements closed: 36 STATED, 0 SPEC-CHANGE-NEEDED.

## PHASE proofs (SEAT L)

- 2026-11-23T13:12:34Z SEAT L begun (PHASE proofs); brief SEAT-L-proofs.md sha256 adad81e01ca7656960a25bf1e1cf359ee14bb58f5c944ba6a7cc8a1a4561a656 (digest checked). `shasum -a 256 Challenge.lean` at open: f34602971ca3079d96d9ce0f5159d46e5934e8a3c6c908d66144e31cbf16b42e  Challenge.lean (equal to the V2-signed statement_sha256).
- 2026-11-23T13:23:52Z scratch `lake env lean scratch/L-proofs/work.lean` (through `waitlean.sh`, no wait): helper layer (λ_q values; irrationality uniqueness; Type products at √n, adjugates, the Type-containment induction over `Subgroup.closure_induction`; Type-I parity at √2 and the mod-3 law at √3; Type exclusivity at √2; words T^m, T^mS, T^aST^bS in G(q)) and the realized sets of G(4) and G(6), then RA-043a, RA-043b, RA-043c, RA-046 (four theorems): exit 0, first error none (after three fixing runs at 13:19:32Z, 13:19:48Z, 13:22:01Z: a `ring`-inside-`first` that left goals, a non-linear `omega`, an unexpanded `coe_mul`, a sign in the RA-043b linear combination).
- 2026-11-23T13:31:22Z scratch runs (13:26:34Z → 13:29:41Z, five runs, `waitlean.sh` clear each time): RA-086a (ℤ[x] = {a + bx} for a quadratic x by `Algebra.adjoin_induction`; entries of G(q) in any subalgebra holding λ_q, by closure induction; integrality through `integralClosure`), RA-086b (the m = 2 term is 0; the ten cosine values; elliptic sets of G(3), G(4), G(6)), RA-088, RA-089a, RA-089b, RA-089d, RA-089e, RA-N1, RA-N4: exit 0, first error none (fixes on the way: the `Gamma0_mem` rewrite against an anonymous SL constructor, replaced by `Gamma0_mem.mpr` + `show`; `first` alternatives laid out in block form; two arithmetic closers).
- 2026-11-23T13:33:02Z scratch run: RA-089c (five theorems: the elliptic set; the torsion classification via the trace classes — |t| > 2 by trace growth, |t| = 2 by the trace-2 power formula, |t| < 2 by the Chebyshev coefficients at t ∈ {0, ±√2}; parabolic; margins; the square-root trace, the decimal and primitivity through the cos/growth dichotomy) — exit 0; all 36 theorems proved in scratch. 13:33:47Z and 13:34:06Z: lint tidy (push_neg → push Not, unused simp arguments, unused `first` alternatives, `haveI` → `have`, lines over 100 wrapped) — exit 0. Statement check (`scratch/L-proofs/stmt_check.py`): definitions block a byte-substring of the scratch file; 36 of 36 theorem statements (text from `theorem` to `:=`) found exactly once; no `sorry`, `admit`, `axiom`, `native_decide`, `set_option`.
- 2026-11-23T13:34:15Z Solution.lean written (1963 lines: header, the definitions block copied byte-identically from Challenge.lean, helpers with prefix `es`/`esFU`/`esCheb`, 36 theorems). `bash tools/waitlean.sh` clear at once (no overlap seen); `lake build RootAtlas.EvenStages.Solution` 13:34:15Z → 13:34:32Z: **exit 0**, first error: none. "Build completed successfully (8706 jobs)." Warnings: style linters only (flexible `simp`, `<;>` sequencing, `show`; the unused binder `hsq` of RA-043b is the statement's own and stays). Output `scratch/L-proofs/build-1.out`. Statement check rerun on Solution.lean: defs block byte-substring True; 36/36 statements exactly once.
- Helper techniques read from neighbours and restated (never imported): the `IsFundUnit` finite certificate chain from `RootAtlas/LevelLaw/Solution.lean` l. 170–442 (renamed `esFU`), used for `IsFundUnit 8 2 1`; the power/trace machinery (`rlzCheb`, `rlz_sq`, `rlz_pow`, `rlz_trace_pow`, `rlz_pow_rec`, `rlz_hyp_growth`) from `RootAtlas/Realization/Solution.lean` (renamed `esCheb`, `es_*`).
- 2026-11-23T13:34:49Z → 13:35:25Z `bash tools/waitlean.sh` clear at once; `bash tools/comparator.sh RootAtlas/EvenStages`: **exit 0, `Your solution is okay!`** — on this Mac the landrun shim, NOT sandboxed (the tool says so in its first line). The output lines (the lake builds' style-linter warnings omitted here; each line cut at 400 code points; the full output at `scratch/L-proofs/comparator-1.out`):

```
comparator.sh @ 2026-11-23T13:34:49Z · unit RootAtlas/EvenStages · landrun <comparator>/scripts/fake-landrun.sh (the macOS shim: NOT sandboxed)
Building RootAtlas.EvenStages.Challenge
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec lake build RootAtlas.EvenStages.Challenge
Build completed successfully (8706 jobs).
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec <comparator>/.lake/packages/lean4export/.lake/build/bin/lean4export RootAtlas.EvenStages.Challenge -- RootAtlas.EvenStages.ra_043a_length_strictMono RootAtlas.EvenStages.ra_043a_systole_determines RootAtlas.EvenStages.ra_043b_fricke_grading RootAtlas.EvenStages.ra_043c_even_stage_traces RootAtlas.EvenStages.r
Exporting #[RootAtlas.EvenStages.ra_043a_length_strictMono, RootAtlas.EvenStages.ra_043a_systole_determines, RootAtlas.EvenStages.ra_043b_fricke_grading, RootAtlas.EvenStages.ra_043c_even_stage_traces, RootAtlas.EvenStages.ra_046_systolic_traces, RootAtlas.EvenStages.ra_046_attained_R2S, RootAtlas.EvenStages.ra_046_systole_G4, RootAtlas.EvenStages.ra_046_rem54_margins, RootAtlas.EvenStages.ra_086a
Building RootAtlas.EvenStages.Solution
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec lake build RootAtlas.EvenStages.Solution
Build completed successfully (8706 jobs).
WARNING: THIS IS NOT REAL LANDRUN! UNSAFELY RUNNING exec <comparator>/.lake/packages/lean4export/.lake/build/bin/lean4export RootAtlas.EvenStages.Solution -- RootAtlas.EvenStages.ra_043a_length_strictMono RootAtlas.EvenStages.ra_043a_systole_determines RootAtlas.EvenStages.ra_043b_fricke_grading RootAtlas.EvenStages.ra_043c_even_stage_traces RootAtlas.EvenStages.ra
Exporting #[RootAtlas.EvenStages.ra_043a_length_strictMono, RootAtlas.EvenStages.ra_043a_systole_determines, RootAtlas.EvenStages.ra_043b_fricke_grading, RootAtlas.EvenStages.ra_043c_even_stage_traces, RootAtlas.EvenStages.ra_046_systolic_traces, RootAtlas.EvenStages.ra_046_attained_R2S, RootAtlas.EvenStages.ra_046_systole_G4, RootAtlas.EvenStages.ra_046_rem54_margins, RootAtlas.EvenStages.ra_086a
Running Lean default kernel on solution.
Lean default kernel accepts the solution
Your solution is okay!
```

- 2026-11-23T13:35:30Z → 13:35:34Z `#print axioms` for the 36 theorems (`scratch/L-proofs/axioms.lean` = `import RootAtlas.EvenStages.Solution` + one `#print axioms RootAtlas.EvenStages.<thm>` per theorem, run by `lake env lean` after `waitlean.sh`): exit 0; 36 of 36 read `[propext, Classical.choice, Quot.sound]`; no `sorryAx`, no `Lean.ofReduceBool`. Output (`scratch/L-proofs/axioms.out`):

```
'RootAtlas.EvenStages.ra_043a_length_strictMono' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_043a_systole_determines' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_043b_fricke_grading' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_043c_even_stage_traces' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_046_systolic_traces' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_046_attained_R2S' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_046_systole_G4' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_046_rem54_margins' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_086a_ambient_ring' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_086a_ring_values' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_086a_two_ambient_objects' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_086b_elliptic_set' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_086b_evaluations' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_088_exactly_one_type' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_088_type_products' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_088_trace_set' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_089a_conj_formula' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_089a_conj_types' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_089a_lands_in' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_089a_coset_traces' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_089b_meet' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_089b_grading_away_from_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_089b_zero_in_both' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_089c_elliptic' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_089c_torsion' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_089c_parabolic' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_089c_margins' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_089c_primitive' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_089d_single_trace' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_089e_gaps' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_089e_parity_law' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_089e_gamma0_three_odd' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_n1_trace_set' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_n1_gaps' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_n4_no_mixed_traces' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.EvenStages.ra_n4_g6_realized_set' depends on axioms: [propext, Classical.choice, Quot.sound]
```

- Route: RA-046, RA-088, RA-N1 (route other) go by the containment of G(4), G(6) in the Type models at √2, √3 (closure induction over the generators S, T and the four Type products, inverses by the adjugate) plus the explicit words T^mS (trace m·λ_q) and T^aST^bS (trace ab·λ_q² − 2) — never through Thm 4.5's identification. RA-043c, RA-086b, RA-089b: as their route_notes say. One further departure, noted on its row: **RA-089c** — the torsion clause excludes |t| ≥ 2 by trace growth (|t| > 2) and the trace-2 power formula M^(N+1) = (N+1)M − N (|t| = 2), then reads the orders 4 and 8 off the Chebyshev coefficients at t ∈ {0, ±√2}; the primitivity clause (all n ≥ 2, the paper's definition at l. 3338) goes by the dichotomy |tr hⁿ| = |2cos(nθ)| ≤ 2 when |tr h| ≤ 2 and |tr hⁿ| > |tr h| ≥ 2√2 when |tr h| > 2 (the realized set has no trace in (2, 2√2)), where the printed argument treats square roots only. `route_note:` added to the RA-089c row.
- STATEMENT-CHANGE-NEEDED: none. OPEN: none. 36 of 36 PROVED.
- waitlean record (`scratch/L-proofs/waits.log`): one wait, 13:28:49Z → 13:29:19Z, on a sibling seat's lean/lake pair (pids 46839/46817, then 46954/46932); every other run cleared at once; no overlap seen at any launch.
- 2026-11-23T13:36:14Z formalization.yaml: the 14 rows `status: "PROVED"`; `route_note:` added to RA-089c; `proofs_phase:` appended (closed 2026-11-23T13:36:14Z, prelude rule, the comparator verdict line). comparator.json unchanged (no OPEN theorem).
- 2026-11-23T13:36:21Z → 13:36:24Z final `lake build RootAtlas.EvenStages.Solution` (after `waitlean.sh`, clear): **exit 0**, first error none, "Build completed successfully (8706 jobs)" (`scratch/L-proofs/build-2.out`).
- 2026-11-23T13:36:24Z `shasum -a 256 Challenge.lean` = f34602971ca3079d96d9ce0f5159d46e5934e8a3c6c908d66144e31cbf16b42e (equal to the V2-signed statement_sha256; untouched). Solution.lean sha256 83ff74f0eb202f296477d46b2089476d89b9426ba7cfa61e7ec13f99c766d4ad.
- PHASE proofs closed: 36 PROVED, 0 OPEN, 0 STATEMENT-CHANGE-NEEDED.
