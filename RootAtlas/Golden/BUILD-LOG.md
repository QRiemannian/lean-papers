# BUILD-LOG — RootAtlas/Golden (unit RA-Golden, 15 legs) — PHASE statements

Seat L (statements), opened 2026-11-23T12:57:48Z. Brief: `atlas-lean/units/Golden/SEAT-L-statements.md` (sha256 `ffc523f3a5dcb4f7…`, read and matched).

## Digests (read at this phase, shasum -a 256)
- served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`: `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (matches the brief)
- served source `Orchestrator/Papers/B1/draft/B1-PUB.md`: `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (matches the brief)

## Inputs, read 2026-11-23T13:00:22Z
- Last `V1:` line of each leg's spec (`/usr/bin/grep -E '^V1:' … | tail -1`): V1-GREEN for RA-004, RA-047, RA-048a, RA-048b (12:55:52Z, third read), RA-049, RA-050a, RA-052a, RA-053, RA-084, RA-085a, RA-086c, RA-106, RA-108a, RA-110, RA-N5 (12:51:23Z, second read); **RA-048a-min V1-CC — no statement**. Definitions: all eighteen V1-GREEN (`_UNIT-RA-Golden.md` §"V1: the definitions block", 12:41:29Z).
- Extraction (`scratch/L-statements/extract.py` → `extracted.json`): one ```lean block per spec, inside §5; theorems counted by `^theorem ra_` per block: 1+6+4+1+3+2+2+5+1+2+1+2+4+5+2 = **41** (equal to M's count).
- **Diff against `scratch/M/all.lean`** (`scratch/L-statements/diffall.py`): the definitions block and all fifteen spec blocks are byte-identical substrings of `all.lean`; the residue after removing them is `end RootAtlas.Golden` only. `all.lean` agrees with the specs as they stand (RA-048b's and RA-N5's repaired §5 included). The Challenge was generated from the specs' blocks (`gen.py`), not from `all.lean`.

## Composition of Challenge.lean
- `import Mathlib`, then a module docstring (the unit's sign convention, the digests), then the summary's definitions block from its `open scoped` line on (unchanged), then the fifteen spec blocks in leg order, then `end RootAtlas.Golden`.
- Docstrings: each theorem docstring is the spec's text with one line appended before `-/`: ``L:RA-<leg> · served `B1-PUB.md` (`4467dd95`) · pdf sha256 `e08954fc`.`` — the served locus (statement, equation tags, line range) is the spec's own docstring text. No statement or definition text touched.
- Round trip (`roundtrip.py`): Challenge minus the module docstring and the 41 appended tag lines == the specs' blocks concatenated == `scratch/M/all.lean`: True, True.
- **SURFACE-CHANGE: none.** **STATEMENT-CHANGE-NEEDED: none.**
- No `instance`, `axiom`, `native_decide` or `set_option`; nothing declared at the roots `ZPhi`, `G5`, `instDecidableEqZPhi` (every `G5` hit is the `[G5]` key inside a docstring); max line width 100 (0 lines over).

## Builds
- **Build 1** — waitlean clear at once (no waits logged); start 2026-11-23T12:58:48Z, `perl -e 'alarm shift; exec @ARGV' 1500 lake build RootAtlas.Golden.Challenge`, end 2026-11-23T12:59:05Z, **exit 0**, first error: none. `Built RootAtlas.Golden.Challenge (14s)`, `Build completed successfully (8706 jobs).` This is the final build (the file was not edited after it).

Final warning list (41 warnings; 41 `sorry` warnings against 41 theorems; the warning lines equal the 41 `theorem` lines, `diff` empty; nothing else):
```
warning: RootAtlas/Golden/Challenge.lean:130:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:139:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:144:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:149:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:156:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:164:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:172:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:183:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:190:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:197:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:203:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:215:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:223:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:230:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:240:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:248:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:255:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:266:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:276:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:283:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:291:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:298:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:307:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:314:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:325:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:336:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:350:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:361:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:375:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:382:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:392:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:402:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:416:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:426:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:437:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:445:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:453:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:461:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:470:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:482:8: declaration uses `sorry`
warning: RootAtlas/Golden/Challenge.lean:489:8: declaration uses `sorry`
```

## Record
- `Challenge.lean` sha256 `47de1cac54597aa661ad46122fe26185aa19afb71e5419b62dc1c594826acfdf` (494 lines) = `statement_sha256_draft` in `formalization.yaml`.
- `comparator.json`: 41 theorem names, fully qualified; `formalization.yaml`: 18 definitions, 16 rows (15 STATED + L:RA-048a-min CC-CANDIDATE), 41 theorems (parsed back with a YAML reader).
- No `Solution.lean` written.
- Observed after the final build, 2026-11-23T13:00:36Z: `pgrep -x lean` / `pgrep -x lake` show live pids (another unit's build, launched after this seat's build ended at 12:59:05Z); no overlap with this seat's build — waitlean read clear at 12:58:48Z.

## PHASE proofs, part 1 of 3 (SEAT L-proofs: skeleton, transfer layer, Thm 5.5 legs RA-047 RA-048a RA-049 RA-050a RA-052a RA-053) — opened 2026-11-23T13:11:33Z
- Brief `SEAT-L-proofs.md` sha256 aed663c378fde0595891a1f5ae28508d788f8898f465fb2e2703ce5739d3fd2c (begins aed663c378fde059, matches).
- Challenge digest at start (2026-11-23T13:11:33Z): 47de1cac54597aa661ad46122fe26185aa19afb71e5419b62dc1c594826acfdf = V2-signed statement_sha256.
- PRELUDE-RULE RA-Golden: Solution imports Mathlib, G5.Ring.Solution, G5.Ladder.Solution, G5.Group.Solution, G5.EveryRung.Solution
- 2026-11-23T13:14:43Z → 13:14:59Z `lake build RootAtlas.Golden.Solution` (the skeleton: imports, definitions byte-identical to Challenge l. 40–494, 41 theorems `by sorry`) exit 0; 41 `sorry` warnings; first error: none.
- 2026-11-23T13:18:12Z → 13:18:27Z `lake build RootAtlas.Golden.Solution` (the transfer layer inserted, proved: `ra_aux_iota` … `ra_aux_min`) exit 0; 41 `sorry` warnings (the 41 theorems still `sorry`), no other warning in this file; first error: none.
  - Erratum to the 13:18:12Z line (written 2026-11-23T13:27Z): that build also carried two linter warnings in this file (l. 212 the `show` tactic; l. 259 a line over 100 characters), not "no other warning"; both fixed (`change`; the docstring wrapped) before the next build. Caught by the build log's grep.
- 2026-11-23T13:25:47Z → 13:25:58Z `lake build RootAtlas.Golden.Solution` (the 22 theorems of this part proved; helper block two, `ra_aux_abs_tr_word23` … `ra_aux_arcosh_phi_digits`) exit 0; 19 `sorry` warnings; one linter warning (l. 902, the `show` tactic in `ra_052a_no_regulator`); first error: none.
- 2026-11-23T13:26:05Z → 13:26:16Z `lake build RootAtlas.Golden.Solution` (l. 902 `show` → `change`) exit 0; **19 `sorry` warnings, nothing else in this file**: ra_004_digits ra_048b_count ra_084_archimedean ra_085a_instrument ra_085a_four_phi ra_086c_elliptic ra_106_no_separation ra_106_words ra_108a_reduction ra_108a_strata ra_108a_integer_trace ra_108a_printed ra_110_square_factors ra_110_kappa ra_110_iota ra_110_normalizes ra_110_reflection ra_n5_equivalence ra_n5_threads_class (each outside part 1); first error: none.
- Statement check (python, 13:26Z): the 84-line definitions block (Challenge l. 42–125) is present byte-identically; all 41 docstring+statement texts of `Challenge.lean` appear byte-identically in `Solution.lean`; no `import` line names a `Challenge` module. `/usr/bin/grep` for `native_decide|admit|^axiom|set_option` in `Solution.lean` → 0 hits.
- `#print axioms` (scratch `scratch/L-proofs/axioms.lean`, `lake env lean`, 2026-11-23T13:26:45Z, exit 0), the 22 theorems of this part, each: `[propext, Classical.choice, Quot.sound]`:
```
'RootAtlas.Golden.ra_047_lambda5' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_047_r_order' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_047_min_trace' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_047_value' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_047_words' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_047_exactly' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_048a_ladder' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_048a_ladder_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_048a_strict' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_048a_printed' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_049_empty_interval' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_049_sqrt5' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_049_unrealized' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_050a_int_traces' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_050a_printed' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_052a_systole' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_052a_no_regulator' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_053_length_trace' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_053_fib_lucas' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_053_values' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_053_no_rung' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_053_printed' depends on axioms: [propext, Classical.choice, Quot.sound]
```
- Legs of part 1: RA-047 (6/6 PROVED), RA-048a (4/4 PROVED), RA-049 (3/3 PROVED), RA-050a (2/2 PROVED), RA-052a (2/2 PROVED), RA-053 (5/5 PROVED) — 22 of 22. No STATEMENT-CHANGE-NEEDED, no OPEN.
- ROUTE-NOTE RA-052a — the systole clause as printed (Theorem 5.5's bound, then `arcosh` monotone); the decimal of (5.30) by a certified bound the print does not carry: `cosh l ≤ φ < cosh u` at `l = 1.06127506175`, `u = 1.06127506225`, from `Real.exp_one_near_10` and the eight-term Taylor bound `Real.exp_bound` at `0.0612750617…` (the rounding disjunct; truncation fails, the value is `2.12255012381…`).
- ROUTE-NOTE RA-053 — `ra_053_no_rung` (and the k = 1, 2 half of `ra_053_printed`) through `G5.g5_u18_rung_c` (the spec's CP pointer); `ra_053_length_trace` directly: `cosh ∘ arcosh`, then `det (M − μ·1) = μ² − tμ + 1 = 0` at `μ = ±φ^k` gives the eigenvector (`Matrix.exists_mulVec_eq_zero_iff`).
- HELPERS FOR LATER PARTS (all in `Solution.lean`, namespace `RootAtlas.Golden`; some `private` — usable in this file):
  - `ra_aux_iota : ZPhi →+* ℝ` (`⟨x, y⟩ ↦ x + y φ`); `ra_aux_iota_mk`, `ra_aux_iota_phi`, `ra_aux_iota_inj` (injective), `ra_aux_iota_le_iff` (CP's order = the real order), `ra_aux_iota_inverse_phi` (`ι (Ring.inverse phi) = φ⁻¹`).
  - `ra_aux_rho := RingHom.mapMatrix ra_aux_iota`; `ra_aux_rho_S/T/R`, `ra_aux_rho_W : ρ (G5.W w) = word w`, `ra_aux_rho_trace : (ρ M).trace = ι M.trace`.
  - `ra_aux_GL := Matrix.GeneralLinearGroup.map ra_aux_iota`; `ra_aux_GL_coe`, `ra_aux_GL_trace`; `ra_aux_G5R_eq : G5R = G5.HeckeGrp.map ra_aux_GL`; **`ra_aux_mem_iff : g ∈ G5R ↔ ∃ g' ∈ G5.HeckeGrp, ra_aux_GL g' = g`** (the door to `g5_u7_int_a` etc. for RA-086c, RA-108a, RA-N5).
  - **`ra_aux_IsNF` / `ra_aux_nf : g ∈ G5R → ∃ h ∈ G5R, ra_aux_IsNF ↑(h * g * h⁻¹)`** — `g5_u7_nf` over ℝ (forms `±1, ±S, ±R^a (1 ≤ a ≤ 4), ±word w (IsWord w)`).
  - `ra_aux_uS`, `ra_aux_uT` (units of `G5R` with matrices `S`, `T`; `_coe`, `_mem`); `ra_aux_R_pow_mem a : ∃ g ∈ G5R, ↑g = R ^ a`; `ra_aux_word_mem w : ∃ g ∈ G5R, ↑g = word w`.
  - `ra_aux_tr_word : (word w).trace = (−1)^k · ι (G5.ntr w)`; `ra_aux_abs_tr_word`; `ra_aux_tr_conj` (trace a class function on GL); `ra_aux_tr_R_pow : |tr R^a| < 2` (1 ≤ a ≤ 4).
  - `ra_aux_hyp` (a hyperbolic element is conjugate to `±word w`, `w` non-constant, `|tr| = ι (ntr w)`), `ra_aux_min` (`|tr| ≥ 2φ` on hyperbolic elements), `ra_aux_lb`, `ra_aux_ntr_lb`, `ra_aux_lb_word`, `ra_aux_ntr_const`.
  - **`ra_aux_arcosh_phi_digits`** — exactly the first conjunct of `ra_004_digits` (part 3: RA-004 needs only the `2 ln φ = 0.9624236501…` half added; the same method applies — `exp` bounds through `Real.exp_bound`, or `Real.log` series); `ra_aux_sqrt5_bounds`, `ra_aux_add_inv_mono`, `ra_aux_lucas_binet`.
- Waits (`scratch/L-proofs/waits.log`, 14 lines): 13:17:57Z–13:18:12Z, 13:22:04Z–13:22:34Z, 13:23:35Z–13:23:50Z, 13:24:27Z–13:25:28Z (a `comparator` pid seen at 13:24:42Z), 13:26:30Z–13:26:45Z — other units' `lean`/`lake`. One command ran without its own poll: at 13:25:28Z a second `lake env lean` on the scratch file (the sorry count) followed the first in the same shell call with no `waitlean.sh` between them; no overlap seen, but none was polled for.
- Challenge digest at end (2026-11-23T13:27:40Z): 47de1cac54597aa661ad46122fe26185aa19afb71e5419b62dc1c594826acfdf (= V2-signed statement_sha256; unchanged).

## PHASE proofs, part 2 of 3 (SEAT L-proofs-2: RA-086c, RA-108a, RA-N5, RA-084, RA-085a) — opened 2026-11-23T13:29:07Z
- Brief `SEAT-L-proofs-2.md` sha256 12a2a763277883019a62e5350a4ce4d87b123203b0bbaf21c67389e861184480 (begins 12a2a76327788301, matches); standing body `SEAT-L-proofs.md` sha256 aed663c378fde0595891a1f5ae28508d788f8898f465fb2e2703ce5739d3fd2c (matches), read whole.
- Challenge digest at start (2026-11-23T13:29:07Z): 47de1cac54597aa661ad46122fe26185aa19afb71e5419b62dc1c594826acfdf = V2-signed statement_sha256.
- Scratch: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Golden/scratch/L-proofs-2/`. Part 1's file preserved there before the first edit as `Solution.part1.lean` (sha256 2cd742d2d306b53e614a408f48e133d9be795a4046142a904f109469ab59201c, 1,180 lines). Method: the helper block (`helpers.lean.txt`) and the ten proof bodies (`proofs.py`) are spliced into that copy; exploration in `a1.lean` (the `PSL(2, 𝔽₄)` strata), `a2.lean` (axis equivariance, the half-turn inequality, root reality) and `dev.lean`, each by `lake env lean`.
- Count: the brief names "11 theorems"; its own list is ten (RA-086c 1, RA-108a 4, RA-N5 2, RA-084 1, RA-085a 2), and part 1's line above lists the same ten among its 19. Ten are carried here.
- No surface fix to part 1: `diff Solution.part1.lean Solution.lean` removes ten lines, each a `sorry` of this part; part 1's proofs and helpers untouched. The helper block "Helpers, part 2" is inserted immediately before the RA-084 docstring.
- 2026-11-23T13:49:05Z → 13:49:26Z `lake build RootAtlas.Golden.Solution` (the ten theorems proved, helper block two) exit 0; 41 warnings in this file: 9 `sorry` (part 3's) and 32 linter warnings (the flexible-`simp` linter, at l. 1095 1140 1162 1301 1355 1418 1422 1523 of that build); first error: none.
- 2026-11-23T13:50:15Z → 13:50:36Z `lake build RootAtlas.Golden.Solution` (each flagged `simp` replaced by the `simp only` set its `simp?` reported, `scratch/L-proofs-2/dev2.out`) exit 0; **9 `sorry` warnings, nothing else in this file**: ra_004_digits ra_048b_count ra_106_no_separation ra_106_words ra_110_square_factors ra_110_kappa ra_110_iota ra_110_normalizes ra_110_reflection (each part 3's); first error: none. This is the final build of this part (the file was not edited after it). `Solution.lean` sha256 ab845acd80bc5473b192ffb029e704e1000ebe25fe9ed0ded4996634a6d950cd, 2,094 lines.
- Statement check (`scratch/L-proofs-2/stmtcheck.py`, after the final build): the 84-line definitions block (Challenge l. 42–125) present byte-identically; all 41 docstring+statement texts of `Challenge.lean` present byte-identically in `Solution.lean`; imports `Mathlib`, `G5.Ring.Solution`, `G5.Ladder.Solution`, `G5.Group.Solution`, `G5.EveryRung.Solution` only. `/usr/bin/grep` for `native_decide|admit|^axiom|set_option` in `Solution.lean` → 0 hits.
- `#print axioms` (scratch `scratch/L-proofs-2/axioms.lean`, `lake env lean`, 2026-11-23T13:51:04Z, exit 0), the ten theorems of this part, each `[propext, Classical.choice, Quot.sound]`:
```
'RootAtlas.Golden.ra_084_archimedean' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_085a_instrument' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_085a_four_phi' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_086c_elliptic' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_108a_reduction' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_108a_strata' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_108a_integer_trace' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_108a_printed' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_n5_equivalence' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_n5_threads_class' depends on axioms: [propext, Classical.choice, Quot.sound]
```
- Legs of part 2: RA-086c (1/1 PROVED), RA-108a (4/4 PROVED), RA-N5 (2/2 PROVED), RA-084 (1/1 PROVED), RA-085a (2/2 PROVED) — 10 of 10. No STATEMENT-CHANGE-NEEDED, no OPEN.
- ROUTE-NOTE RA-084 — the four-step argument of the design (§2.9 F4), not the printed π-rotation proof (7.30): (1) from `J W J⁻¹ = W⁻¹` entrywise, `tr J = 0` and `tr (W J) = 0` (W non-scalar since `|tr W| > 2`; the `−W⁻¹` case forces `tr W = 0`); (2)–(3) through the transfer, `J'² = −1` over `ℤ[φ]` (Cayley–Hamilton), `σ` applied entrywise as the ring map `⟨x, y⟩ ↦ x + yψ`, `σ(W') = −AB` with `A = σ(W'J')`, `B = σ(J')` of trace 0 and determinant 1; (4) `tr(AB)·c·r = −((ar − pc)² + r² + c²)` gives `tr(AB)² ≥ 4`; the equality case is closed by the injectivity of `σ` (`|t^σ| = 2` would force `t = ±2`), not by `A ≠ ±B`.
- ROUTE-NOTE RA-N5 — route `other` (no printed proof at G(5), RC-07): (i) ⇔ (iii) through the axis identity `i ∈ axis N ⇔ N₁₀ = N₀₁` and the equivariance `z ∈ axis M ⇔ g•z ∈ axis (gMg⁻¹)` (det g = 1; the identity `D · axis'(g•z) = (det g)² · axis(z)`, `D = |cz + d|²`); (ii) ⇒ (iii) by the torsion step — an inverter has trace 0, the trace-0 normal forms of `ra_aux_nf` are `±S`, and `S N S⁻¹ = N⁻¹` holds iff `N` is symmetric; (iv) ⇒ (iii) since `±S` fixes only `i`; `ra_n5_threads_class` from the equivariance alone (its `hM`, `hyp` are not used).
- ROUTE-NOTE RA-085a — (7.31) proved for every hyperbolic element of G(5): `σ` is a ring map, so `σ(t² − 4) = (t^σ)² − 4` (by `φ`-coefficient comparison and `ψ² = ψ + 1`); the roots of `X² − sX + 1` in `ℂ` are all real iff `s² ≥ 4`; `|t^σ| ≠ 2` by the injectivity of `σ`. The print records (7.31) as an identity checked across the five registered classes (l. 2584).
- HELPERS FOR LATER PARTS (part 2) (all in `Solution.lean`, namespace `RootAtlas.Golden`, block "Helpers, part 2"; `private` ones usable in this file):
  - `ra_aux_phi_coeff` (`x + yφ = x' + y'φ` over ℤ ⇒ `x = x'`, `y = y'`; for RA-106's `∀ n, tr ≠ n` and any integer-vs-φ comparison); `ra_aux_phi_inv` (`φ⁻¹ = φ − 1`).
  - `ra_aux_iotaS` (private: the second place `⟨x, y⟩ ↦ x + yψ`), `ra_aux_iotaS_mk`, `ra_aux_iotaS_inj`; `ra_aux_map_trace` (`(f.mapMatrix M).trace = f M.trace` for any `f : ZPhi →+* ℝ`); `ra_aux_psi_ne`.
  - **`ra_aux_det_one : g ∈ G5R → det g = 1`** (RA-110: `det J = −1` gives `J ∉ G5R` at once); **`ra_aux_inv_coe`** (`↑g⁻¹ = [[d, −b], [−c, a]]` at det 1; RA-110's `W₀⁻¹`, `T⁻¹`).
  - `ra_aux_axis_conj` (axis equivariance under det-1 conjugation), `ra_aux_threads_conj`, `ra_aux_I_axis` (`i ∈ axis N ⇔ N 1 0 = N 0 1`), `ra_aux_isSymm_iff`, `ra_aux_fix_S` (`±S` fixes only `i`, via `UpperHalfPlane.coe_smul_of_det_pos`), `ra_aux_S_smul_I`, `ra_aux_S_conj_symm`, `ra_aux_symm_of_S_inv`, `ra_aux_uS_sq`. RA-110's `J` has det −1, so its fixed set needs `UpperHalfPlane.coe_J_smul` (mathlib), not these.
  - `ra_aux_inv_tr`, `ra_aux_inv_neg`, `ra_aux_tr_of_sq`, `ra_aux_tr0` (trace 0 ⇒ conjugate to `±S`), `ra_aux_ell` (|tr| < 2 ⇒ tr ∈ {0, ±φ, ±φ⁻¹}), `ra_aux_tr_R1` … `ra_aux_tr_R4`, `ra_aux_tr_R_val`, `ra_aux_two_le_abs_tr_word` (every word has |tr| ≥ 2).
  - `ra_aux_abs_gt_iff` (`2 < |s| ↔ 4 < s²`), `ra_aux_sq_gt`, `ra_aux_roots_real`, `ra_aux_halfturn`.
  - `ra_aux_gf4_two`, `ra_aux_gf4_tri`, `ra_aux_gf4_root`, `ra_aux_gf4_root_ne`, `ra_aux_gf4_ch`, `ra_aux_gf4_center_tr`, `ra_aux_gf4_strata`, `ra_aux_red` (private: `ℤ[φ] → 𝔽₄`).
- Waits (`scratch/L-proofs-2/waits.log`, 10 lines): 13:38:07Z–13:38:22Z, 13:39:20Z–13:39:51Z, 13:40:22Z–13:40:37Z, 13:40:54Z–13:41:24Z (a `comparator` pid seen at 13:40:54Z) — other units' `lean`/`lake`. Every `lake`/`lean` command of this part followed its own `waitlean.sh` poll in the same shell call; no overlap seen.
- Challenge digest at end (2026-11-23T13:52:06Z): 47de1cac54597aa661ad46122fe26185aa19afb71e5419b62dc1c594826acfdf (= V2-signed statement_sha256; unchanged).

## PHASE proofs, part 3 of 3 (SEAT L-proofs-3: RA-004, RA-048b, RA-106, RA-110; then the axioms print, Comparator and the yaml close) — opened 2026-11-23T13:53:39Z
- Brief `SEAT-L-proofs-3.md` sha256 f3a0ab42339789cd752fdbb9a73909286ee86c1c02dccff8883bc36cbbee879a (begins f3a0ab42339789cd, matches); standing body `SEAT-L-proofs.md` sha256 aed663c378fde0595891a1f5ae28508d788f8898f465fb2e2703ce5739d3fd2c (matches), read whole.
- Challenge digest at start (2026-11-23T13:53:39Z): 47de1cac54597aa661ad46122fe26185aa19afb71e5419b62dc1c594826acfdf = V2-signed statement_sha256.
- `Solution.lean` at start: sha256 ab845acd80bc5473b192ffb029e704e1000ebe25fe9ed0ded4996634a6d950cd, 2,094 lines (= part 2's close).
- Method: the proofs were developed in scratch `scratch/L-proofs-3/dev.lean` (importing `RootAtlas.Golden.Solution`, by `lake env lean`), then spliced by `scratch/L-proofs-3/splice.py` (the `x_` names renamed `ra_aux_…`): two helper blocks inserted — "Helpers, part 3 (RA-004, RA-048b)" immediately before the RA-004 docstring, "Helpers, part 3 (RA-106, RA-110)" immediately before the RA-106 docstring — and the nine `by sorry` bodies replaced. Part 2's file preserved first as `scratch/L-proofs-3/Solution.part2.lean`. No surface fix to parts 1–2.
- 2026-11-23T13:59:48Z → 14:00:08Z `lake build RootAtlas.Golden.Solution` (the nine theorems proved, the two helper blocks) exit 0; **0 `sorry` warnings**; two linter warnings in this file (l. 616 a docstring line over 100 characters; l. 2272 a flexible `simp` in `ra_110_reflection`); first error: none.
- 2026-11-23T14:00:33Z → 14:00:50Z `lake build RootAtlas.Golden.Solution` (l. 616 docstring rewrapped; the flagged `simp` replaced by the `simp only` set its `simp?` reported, `scratch/L-proofs-3/t2.lean`) exit 0; **0 `sorry` warnings, 0 warnings of any kind in this file** (`/usr/bin/grep -c 'Golden/Solution.lean'` on the build output → 0); first error: none. `✔ [8716/8716] Built RootAtlas.Golden.Solution (14s)`, `Build completed successfully (8716 jobs).` This is the final build (the file was not edited after it).
- `diff Solution.part2.lean Solution.lean`: 13 lines removed — the nine `sorry` lines of this part, and on four of these theorems (`ra_004_digits`, `ra_048b_count`, `ra_106_words`, `ra_110_kappa`, term-mode bodies) the `:= by` at the statement's end now reads `:=`; the statement text up to `:=` is unchanged. Parts 1–2's proofs and helpers untouched.
- Statement check (`scratch/L-proofs-3/stmtcheck.py`, after the final build; part 2's script widened to match each docstring+statement up to `:=`): the 84-line definitions block (Challenge l. 42–125) present byte-identically; all 41 docstring+statement texts of `Challenge.lean` present byte-identically, each name declared once; the `open scoped`, `namespace` and `end` lines present; imports `Mathlib`, `G5.Ring.Solution`, `G5.Ladder.Solution`, `G5.Group.Solution`, `G5.EveryRung.Solution` only. `/usr/bin/grep -c -E 'native_decide|admit|^axiom|set_option|sorry'` on `Solution.lean` → 0.
- Legs of part 3: RA-004 (1/1 PROVED), RA-048b (1/1 PROVED), RA-106 (2/2 PROVED), RA-110 (5/5 PROVED) — 9 of 9. No STATEMENT-CHANGE-NEEDED, no OPEN.
- ROUTE-NOTE RA-004 — the print carries the decimals without a derivation; proved by certified bounds: the `2 arcosh φ` half is part 1's `ra_aux_arcosh_phi_digits` (rounding disjunct; truncation fails); the `2 ln φ` half (`ra_aux_log_phi_digits`) through `Real.le_log_iff_exp_le` / `Real.log_lt_iff_lt_exp` and the twelve-term Taylor bound `Real.exp_bound` at `0.48121182475` and `0.48121182525` against `1.6180339887 < φ < 1.6180339888` — the rounding disjunct `[0.9624236495, 0.9624236505)` (the truncation interval also holds, `checks.out`, but its lower margin is 6·10⁻¹¹ and the rounding one is proved).
- ROUTE-NOTE RA-110 — `J ∉ G(5)` by the determinant (`det J = −1`, every element of `G5R` has det 1, `ra_aux_det_one`), the algebraic form of the print's "a line reflection and not a half-turn"; "κ normalizes G(5)" by `Subgroup.closure_induction` from the generators (`J S J⁻¹ = −S = S³`, `J T J⁻¹ = T⁻¹`).
- HELPERS (part 3; namespace `RootAtlas.Golden`): block "Helpers, part 3 (RA-004, RA-048b)" — `ra_aux_log_phi_digits`, `ra_aux_word_ncard` (the `k`-lists over `{1, …, 4}` number `4 ^ k`, every `k`); block "Helpers, part 3 (RA-106, RA-110)" — `ra_aux_T_inv`, `ra_aux_T_zpow` (`T ^ m = [[1, mφ], [0, 1]]`, `m : ℤ`), `ra_aux_words_TS` ((11.2)–(11.3); `ra_106_words` is it), `ra_aux_J_inv`, `ra_aux_iota_conjJ`, `ra_aux_TST`, `ra_aux_TST_inv`, `ra_aux_iota_S`, `ra_aux_iota_T`, `ra_aux_iota_TST`, `ra_aux_J_det`, `ra_aux_J_conj_coe`, `ra_aux_J_fix`.

### The close of the proofs phase (the whole unit, 41 theorems)
- Final build: 2026-11-23T14:00:33Z → 14:00:50Z, exit 0, 0 warnings in `Solution.lean` (0 `sorry`).
- `#print axioms`, all 41 theorems (scratch `scratch/L-proofs-3/axioms.lean`, `lake env lean`, 2026-11-23T14:01:07Z, exit 0): 41 lines, 41 of them `[propext, Classical.choice, Quot.sound]` (`/usr/bin/grep -c` → 41; `grep -v` → nothing):
```
'RootAtlas.Golden.ra_004_digits' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_047_lambda5' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_047_r_order' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_047_min_trace' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_047_value' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_047_words' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_047_exactly' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_048a_ladder' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_048a_ladder_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_048a_strict' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_048a_printed' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_048b_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_049_empty_interval' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_049_sqrt5' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_049_unrealized' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_050a_int_traces' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_050a_printed' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_052a_systole' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_052a_no_regulator' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_053_length_trace' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_053_fib_lucas' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_053_values' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_053_no_rung' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_053_printed' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_084_archimedean' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_085a_instrument' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_085a_four_phi' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_086c_elliptic' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_106_no_separation' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_106_words' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_108a_reduction' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_108a_strata' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_108a_integer_trace' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_108a_printed' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_110_square_factors' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_110_kappa' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_110_iota' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_110_normalizes' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_110_reflection' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_n5_equivalence' depends on axioms: [propext, Classical.choice, Quot.sound]
'RootAtlas.Golden.ra_n5_threads_class' depends on axioms: [propext, Classical.choice, Quot.sound]
```
- **Comparator by hand**, `cd <repo> && bash tools/comparator.sh RootAtlas/Golden`, after the wait (poll clear): start 2026-11-23T14:01:17Z, end 2026-11-23T14:02:04Z, **exit 0**. Its first line names the landrun: `comparator.sh @ 2026-11-23T14:01:17Z · unit RootAtlas/Golden · landrun <comparator>/scripts/fake-landrun.sh (the macOS shim: NOT sandboxed)`. Last lines (the export-argument lines shortened here; full output `scratch/L-proofs-3/comparator.out`):
```
Running Lean default kernel on solution.
Lean default kernel accepts the solution
Your solution is okay!
```
  One `info:` line in its build output is the other repository's (`G5/Group/Solution.lean:583:2`, a flexible-`simp` note), not this unit's.
- **`formalization.yaml`** (copy of the prior state at `scratch/L-proofs-3/formalization.before.yaml`): the fifteen rows `status: "STATED"` → `"PROVED"` (every theorem of each leg proved, axioms within the three, Comparator okay); `L:RA-048a-min` stays `"CC-CANDIDATE"`; notes, `route:`, `beyond:`, the definitions list untouched; block appended:
```
proofs_phase:
  closed: "2026-11-23T14:02:16Z"
  axioms: ["propext", "Classical.choice", "Quot.sound"]
  prelude_rule: "Solution imports Mathlib, G5.Ring.Solution, G5.Ladder.Solution, G5.Group.Solution, G5.EveryRung.Solution (claude-papers-lean 2350f9a) — 2026-11-23T14:02:16Z"
```
  (`2350f9a` read from `lake-manifest.json`: `2350f9a745a500de1bba72ca2da5a7fb9910dde6`.) `diff` against the prior copy: 19 added lines (15 status values, 4 the block) and 15 removed (the old status values); parsed back with a YAML reader: 16 rows, the block as written.
- Freeze lines, `/usr/bin/grep -n -E '^(statement_sha256_draft|statement_sha256|v2_signed):'`, BEFORE the edit and AFTER it — identical readings:
```
236:statement_sha256_draft: "47de1cac54597aa661ad46122fe26185aa19afb71e5419b62dc1c594826acfdf"
237:statement_sha256: "47de1cac54597aa661ad46122fe26185aa19afb71e5419b62dc1c594826acfdf"
238:v2_signed: "2026-11-23T13:08:19Z"
```
- The unit's table (41 theorems, all PROVED): RA-004 1/1 · RA-047 6/6 · RA-048a 4/4 · RA-048b 1/1 · RA-049 3/3 · RA-050a 2/2 · RA-052a 2/2 · RA-053 5/5 · RA-084 1/1 · RA-085a 2/2 · RA-086c 1/1 · RA-106 2/2 · RA-108a 4/4 · RA-110 5/5 · RA-N5 2/2; RA-048a-min CC-CANDIDATE (no theorem).
- Waits (`scratch/L-proofs-3/waits.log`): none — every `waitlean.sh` poll of this part read clear at once, so the file was never created. Every `lake`/`lean`/Comparator command of this part followed its own poll in the same shell call; no overlap seen.
- Final `Solution.lean`: sha256 cd25e5a85f69672a84c801c0b15288a2fe3b3d1b07e4143146cf778bb24b62fe, 2,355 lines.
- Challenge digest at end (2026-11-23T14:03:10Z): 47de1cac54597aa661ad46122fe26185aa19afb71e5419b62dc1c594826acfdf (= V2-signed statement_sha256; unchanged).
- Scan (the standing body's scan line, extended to `formalization.yaml`, 2026-11-23T14:03:23Z): `Solution.lean:0`, `BUILD-LOG.md:0`, `formalization.yaml:0`; exit 1 (clean).
