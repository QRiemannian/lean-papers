# BUILD-LOG — RootAtlas.QuadInt (SEAT L, PHASE statements)

- 2026-11-23T11:59:15Z — seat L (statements) begun; brief `units/QuadInt/SEAT-L-statements.md`
  sha256 fcadd01c30acc23cd7cc49a368c95f226bd5e5d92f175962d22f7f3742f25f8f (prefix fcadd01c30acc23c checked).
- 2026-11-23T11:59:15Z — served source `Orchestrator/Papers/B1/draft/B1-PUB.md` sha256
  4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 (match); served pdf
  `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf` sha256
  e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f (match); spec `specs/RA-078.md`
  sha256 b98c184435649d79f2a19b591711f94571f73b9cc8f008486432d5ef47c05d2e (match), last line
  `V1: V1-GREEN 2026-11-23T11:56:11Z …`. §5 proposes four theorems and three definitions.
- 2026-11-23T11:59:59Z — `Challenge.lean` written: `import Mathlib` only, namespace `RootAtlas.QuadInt`,
  three definitions (IsReciprocalTrace, IsUnitPair, IsFundUnit) and four theorems (ra_078_a,
  ra_078_b_converse_fails, ra_078_b_fifteen, ra_078_b_fails), each `by sorry`. Mechanical check
  `scratch/L-statements/blockcheck.py`: every spec §5 declaration (def/theorem through `sorry`) is a
  byte-substring of the file (7/7), the theorem set equals the spec's, non-theorem declarations are
  exactly the three defs, 0 lines over 100 code points, 0 `axiom` / `native_decide` / `set_option`.
  Docstrings: the spec's text kept, then a locus line added (leg id, clause, equation tags,
  `B1-PUB.md` range, pdf prefix e08954fc) on each theorem and a defining-locus line on each def; a
  module docstring states the convention. Docstrings are not statement text. SURFACE-CHANGE: none.
- lake build #1: wait 2026-11-23T12:00:12Z (`tools/waitlean.sh`, cleared at once, no waits logged;
  waits.log not created); build 12:00:12Z–12:00:27Z, `lake build RootAtlas.QuadInt.Challenge`, exit 0,
  "Build completed successfully (8706 jobs)". Warnings: 4, of which 4 are `declaration uses 'sorry'`
  (one per theorem); other warnings: 0; errors: 0; first error: none. GREEN. Warning list:
    warning: RootAtlas/QuadInt/Challenge.lean:50:8: declaration uses `sorry`
    warning: RootAtlas/QuadInt/Challenge.lean:60:8: declaration uses `sorry`
    warning: RootAtlas/QuadInt/Challenge.lean:69:8: declaration uses `sorry`
    warning: RootAtlas/QuadInt/Challenge.lean:83:8: declaration uses `sorry`
- 2026-11-23T12:00:31Z — `Challenge.lean` sha256 fbd02bc0a4f43c4e5c5019926934c633903ec1d929260d2dd90ba0cc4e66546f
  (after the final green build; = `statement_sha256_draft`). No overlap with another seat's Lean
  process seen at the wait.
- 2026-11-23T12:00:58Z — `comparator.json` (4 names) and `formalization.yaml` (1 row L:RA-078, STATED, route
  printed, beyond false; three definitions with loci; RA-078b-scan reported up in the note; no
  count_held, no statement_sha256, no v2_signed) written. No `Solution.lean` exists.
- 2026-11-23T12:01:04Z — erratum to the line stamped 11:59:59Z: that clock was not read from a command; `Challenge.lean` mtime
  (`stat`, UTC) is 2026-11-23T11:59:56Z — the write time of record.

# PHASE proofs (SEAT L-proofs)

- 2026-11-23T12:07:50Z — seat L (proofs) begun; brief `units/QuadInt/SEAT-L-proofs.md` sha256
  cfe6284ddb8cf703524665bca6dac3f431cb9f3b86ffeb3346e1558e3ae8f5a7 (prefix cfe6284ddb8cf703 checked).
  Challenge digest at start: `Challenge.lean` sha256 fbd02bc0a4f43c4e5c5019926934c633903ec1d929260d2dd90ba0cc4e66546f
  (= `statement_sha256`, V₂ signed 2026-11-23T12:05:23Z).
- 2026-11-23T12:13:38Z–12:21:29Z — exploration in scratch (`scratch/L-proofs/t1.lean`, `t2.lean`, `t3.lean`, then
  `Solution-draft.lean` assembled by `assemble.py` from `Challenge.lean` itself, so every non-theorem line is the
  Challenge's own bytes), each by `lake env lean` after `tools/waitlean.sh`. The four theorems were closed together in the
  draft (last draft run 12:21:29Z: 0 errors), so the Solution's first `lake build` carries all four at once — one build
  stands for the four "after each theorem" builds the brief names.
- 2026-11-23T12:22:24Z — `Solution.lean` written (copy of the draft; 430 lines, 0 over 100 code points). Mechanical check
  `scratch/L-proofs/samecheck.py`: the Challenge text between its four `sorry` lines is a byte-substring of
  `Solution.lean` (header + three definitions + ra_078_a statement split only at the inserted helper block, both halves
  byte-substrings; the other three statement blocks whole); `sorry` / `admit` / `axiom` / `native_decide` /
  `set_option`: 0 / 0 / 0 / 0 / 0; imports: `import Mathlib` only.
- lake build #2 (Solution): wait cleared 2026-11-23T12:22:24Z; build 12:22:24Z–12:22:45Z,
  `lake build RootAtlas.QuadInt.Solution`, exit 0, "Build completed successfully (8706 jobs)". Errors: 0; first error:
  none. Warnings: 3, all the unused-variable linter on the statement's own binders of ra_078_a (`ht`, `hd`, `hε` —
  `hε` idle as the spec says; `hd` idle in this proof too, since the sum-of-two-squares step uses mathlib's
  prime-factor criterion and not squarefreeness; `ht` is used, through nlinarith's context, for d > 0). No `sorry`
  warning. Output kept at `scratch/L-proofs/build1.out`.
  - ra_078_a — PROVED. (1) an odd prime p | d gives u² ≡ −4 (mod p), so −1 = (u·2⁻¹)² in ZMod p and
    `ZMod.exists_sq_eq_neg_one_iff` gives p % 4 ≠ 3; (2) `Nat.Prime.sq_add_sq` (p = 2 is 1² + 1²); (3) d > 0 from
    t² − 4 = f²d, d.natAbs a sum of two squares by `Nat.eq_sq_add_sq_iff` (no prime factor ≡ 3 mod 4), times f²;
    (4) (7.12): from t² − 4 = A² + B² a parity split gives t² − 4 = s² + (2b)² with s ≡ t (mod 2), the symmetric
    !![(t + s)/2, b; b, (t − s)/2] ∈ SL(2, ℤ) is inverted by `ModularGroup.S` ((7.3)), pushed to PSL(2, ℤ) through
    `QuotientGroup.mk`.
  - ra_078_b_converse_fails — PROVED: the converse at t = 15, f = 1, d = 221, (u, v) = (15, 1) would give 225 − 221 = −4.
  - ra_078_b_fifteen — PROVED: arithmetic by norm_num; (7.20) by the symmetric-matrix lemma at (2, 5, 13);
    Squarefree 221 from 13 · 17 (`Nat.squarefree_mul`, coprime primes); `IsFundUnit 221 15 1` by descent (below);
    x² − 221y² = −1 unsolvable by doubling into the (−4)-form; the primes dividing 221 are 13 and 17.
  - ra_078_b_fails — PROVED: symmetric witnesses !![2, 5; 5, 13], !![34, 13; 13, 5], !![26, 21; 21, 17];
    Squarefree from 13 · 17, 37 · 41, 5 · 41; no x² − d y² = −4 by descent.
  - The descent (helpers `ra_aux_no_neg4`, `ra_aux_gen`): μ = (t + f√d)/2 with t² − d f² = 4 (15, 1 · 39, 1 · 43, 3).
    Dividing a pair with x ≥ 0, y > 0 by μ sends (x, y) to ((xt − dyf)/2, (yt − xf)/2) (integral by the parity
    x ≡ y mod 2, d odd), and |y| strictly drops because y(t − 2) < xf < y(t + 2), read off
    (xf)² = y²(t² − 4) ∓ 4f²: for norm −4 this needs f² < t − 2 (1 < 13, 1 < 37, 9 < 41), so no norm −4 pair
    survives to y = 0; for norm +4 it needs f² < t + 2, the descent ends at y = 0, x = ±2, and each step multiplies
    by μ^{±1} in ℝ, giving ±μ^k. Strong induction on |y| — no bounded search is needed.
- 2026-11-23T12:23:22Z — `#print axioms` (`scratch/L-proofs/axioms.lean`, imports `RootAtlas.QuadInt.Solution`,
  `lake env lean`, exit 0):
    'RootAtlas.QuadInt.ra_078_a' depends on axioms: [propext, Classical.choice, Quot.sound]
    'RootAtlas.QuadInt.ra_078_b_converse_fails' depends on axioms: [propext, Classical.choice, Quot.sound]
    'RootAtlas.QuadInt.ra_078_b_fifteen' depends on axioms: [propext, Classical.choice, Quot.sound]
    'RootAtlas.QuadInt.ra_078_b_fails' depends on axioms: [propext, Classical.choice, Quot.sound]
- Comparator by hand: wait cleared 2026-11-23T12:23:35Z; `bash tools/comparator.sh RootAtlas/QuadInt`
  12:23:35Z–12:24:11Z, exit 0 (full output `scratch/L-proofs/comparator.out`, 38 lines). First and last lines:
    comparator.sh @ 2026-11-23T12:23:35Z · unit RootAtlas/QuadInt · landrun <comparator>/scripts/fake-landrun.sh (the macOS shim: NOT sandboxed)
    …
    Running Lean default kernel on solution.
    Lean default kernel accepts the solution
    Your solution is okay!
- 2026-11-23T12:24:18Z — Challenge digest at end: `Challenge.lean` sha256
  fbd02bc0a4f43c4e5c5019926934c633903ec1d929260d2dd90ba0cc4e66546f (= start reading = `statement_sha256`; unchanged).
- Waits: `scratch/L-proofs/waits.log`, 33 lines (sibling units' lean / lake / lean4export / comparator processes,
  12:11:38Z–12:23:22Z); every command of this phase started after a "clear" poll. A poll is not a lock; no overlap
  with my own runs was seen, and none can be ruled out by the poll alone.
- No STATEMENT-CHANGE-NEEDED. No OPEN theorem. No ROUTE-NOTE: (a) follows the printed argument (prime factors 2 or
  ≡ 1 mod 4 ⇒ sums of two squares ⇒ t² − 4 a sum of two squares ⇒ the symmetric representative of §7.1–§7.2),
  with mathlib's prime-factor criterion for sums of two squares in place of a prime-by-prime product.
- 2026-11-23T12:24:49Z — phase closed: leg L:RA-078 PROVED (4/4), Comparator okay; `formalization.yaml` status and `proofs_phase` written.
- 2026-11-23T12:25:00Z — erratum to the Waits line above: `waits.log` holds 32 lines (`wc -l`), not 33.
- 2026-11-23T12:25:11Z — erratum to the line stamped 12:24:49Z: `formalization.yaml` was written after that line, not with it — `proofs_phase` appended 12:25:00Z, `status: "PROVED"` set 2026-11-23T12:25:11Z (the first edit attempt was refused by the tool and redone). Freeze lines (`statement_sha256_draft`, `statement_sha256`, `v2_signed`) byte-identical: sha256 of the three lines 9bbdbf7f… before and after. `Solution.lean` sha256 4aa049ed2ce775c726bc400d33dd670d98f9c6717d5e80b69603885f0505b4b5.
