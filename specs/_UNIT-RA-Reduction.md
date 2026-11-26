# Unit RA-Reduction (`RootAtlas/Reduction`) — unit summary (seat M)

*Theorem 10.5 of* The Root Atlas of the Modular Neighborhood *(§10.2), legs RA-105a and RA-105b. Beyond the agreed scope: where it lands it carries **PROVED BEYOND THE AGREED SCOPE**; Theorem 10.5 counts only if this unit lands finished. Seat M opened 2026-11-23T14:47:45Z; summary written 2026-11-23T14:59:38Z.*

## Edition
- source_sha256: `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (`Orchestrator/Papers/B1/draft/B1-PUB.md`, 3,993 lines; read 2026-11-23T14:47:45Z) — equal to the brief's.
- pdf_sha256: `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (`qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, 99 pages; read 2026-11-23T14:47:45Z) — equal to the brief's.

## Legs
| leg | spec | status | grade | route | theorems |
|---|---|---|---|---|---|
| RA-105a | `specs/RA-105a.md` | SPEC-DRAFT 2026-11-23T14:55:06Z | A-local (block: A; the recursion (10.5) is a definition the page makes) | printed | `ra_105a_trace_pow` |
| RA-105b | `specs/RA-105b.md` | SPEC-DRAFT 2026-11-23T14:58:38Z | A-local (block: A; classes at a trace value, primitive classes, binary forms [Bf] defined in-unit) | printed | `ra_105b_finite`, `ra_105b_count_two`, `ra_105b_form_classes_finite`, `ra_105b_total_finite`, `ra_105b_le_total` |

- **No split.** Each printed clause of Theorem 10.5's first italic paragraph is its own theorem inside RA-105b.
- **No CC-CANDIDATE, no GRADE-QUESTION.** The full range is stated (every trace value t : ℕ, t = 0, 1, 2 inside), unrestricted; nothing is assumed. Theorem 10.5 is stated whole, so it can count once the unit lands finished. One reading was weighed and recorded, not raised: the form clause read alone over every integer discriminant is false at D = 0 (λx², λ ∈ ℤ). The page applies it at hyperbolic traces, so it is stated at D = t² − 4, t ≥ 3 (RA-105b §3).

## Definitions introduced (namespace `RootAtlas.Reduction`), with the page's defining loci
- `powTrace (s : ℤ) : ℕ → ℤ`: p_k(s) = x_k of (10.5), with x₀ = 2, x₁ = s, x_{k+2} = s·x_{k+1} − x_k. Locus l. 3363–3368 (RA-105a).
- `classesOfTrace (t : ℕ) : Set (ConjClasses PSL(2, ℤ))`: the classes with a determinant-one lift of trace t or −t. Loci l. 27–28 and l. 446–448 (RA-105b).
- `primitiveClassesOfTrace (t : ℕ)`: the members no element x of which is yᵏ with **y ≠ x** and k ≥ 2. Loci l. 3338 and l. 3350–3351 (RA-105b).
- `formEval`, `formDisc`, `FormEquiv`: the integral binary quadratic form (A, B, C) ↦ A x² + B x y + C y², its discriminant B² − 4AC, and proper SL(2, ℤ) equivalence by substitution. Loci l. 743–750 (§3.1, (3.3)), l. 443, l. 3356–3357 (RA-105b).

## Route and the cited clause
Both legs take the **printed** route. **The cited finiteness of form classes is STATED, as its own theorem:** `ra_105b_form_classes_finite`. For each t ≥ 3 there is a finite set of forms such that every form of discriminant t² − 4, of any content, is properly equivalent to one of them. The unit derives it and never assumes it. The proof seats derive `ra_105b_total_finite` from it through the fixed-point form map (3.3), and `ra_105b_finite` / `ra_105b_le_total` from that. RA-105b §4 names the development in a proof's order: form map, conjugation ↔ equivalence with the trace fixed, reduction to |B| ≤ |A| ≤ |C| (indefinite and definite), PSL ↔ SL lifts, the t = 2 classification, assembly.

## Convention (both legs)
- Classes are mathlib's `ConjClasses` of `Matrix.ProjectiveSpecialLinearGroup (Fin 2) ℤ` (`PSL(2, ℤ)`), elements imaged by `QuotientGroup.mk`. This is `RootAtlas/Parabolic`'s convention (`Challenge.lean` l. 14–29).
- A class's trace value is the trace of a determinant-one lift, up to sign.
- RA-105a states the identity on SL(2, ℤ) lifts, with signs as printed.
- ***Primitive* is inline, with one conjunct beyond the Parabolic form:** `¬ ∃ y, y ≠ x ∧ ∃ k : ℕ, 2 ≤ k ∧ y ^ k = x`. The `y ≠ x` is the page's "of another element" (l. 3338).
  - Without it, every torsion element is x^(ord x + 1) and so non-primitive. The elliptic part of *every trace value* would then be carried by empty sets (S = S³).
  - With it, the count at t = 0 is 1 (S) and at t = 1 it is 0.
  - The two forms agree on every element of infinite order and on the identity. So they agree at t = 2 and at every t ≥ 3.
  - The Parabolic-form primitive set is a subset of this one, so `ra_105b_finite` implies the Parabolic-form finiteness.
- SL(2, ℤ) with traces up to sign is not the page's reading: at trace −2 the classes of −T^(2^j) are infinitely many and each is primitive.

## Smallest-value tests (run before stating)
- **RA-105a:** k = 0, 1 by the definition. The values at s = 0, 1, 2 were checked against S, ST and T. The identity tr(Mᵏ) = p_k(tr M) had 0 mismatches over 1,620 cases (SL(2, ℤ), entries |·| ≤ 4, k ≤ 8). Line: `smallest level: t = 0, 1, 2 (and k = 0, 1 for the recursion) — holds`.
- **RA-105b:**
  - t = 0: one class (S); primitive count 1.
  - t = 1: two classes (ST, (ST)⁻¹); primitive count 0.
  - t = 2: the identity plus the Tⁿ, n ≠ 0; primitive count 2, with the identity excluded by I = S².
  - t = 3…12 (control): SL-classes of all forms of discriminant t² − 4 come out as 1, 2, 2, 3, 3, 4, 2, 6, 3, 4. This is the page's all-classes row (l. 3380), entry for entry.
  - Line: `smallest level: t = 0, 1, 2 — holds`.
- Scripts a later step may read: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Reduction/scratch/M/smallest.py` and `…/scratch/M/formclasses.py`.

## Mathlib at the pin (`db584cd6d46c92f209a44c0f1c829460d327499d`, Lean `v4.33.0`)
- One hit with its namespace: `ConjClasses.mk	FOUND ConjClasses Mathlib/Algebra/Group/Conj.lean:145`.
- **Targeted, RA-105a:** `Matrix.trace`, `Matrix.trace_fin_two`, `Matrix.trace_one`, `Matrix.det_fin_two`, `Matrix.SpecialLinearGroup.coe_pow` / `coe_mul` / `coe_one` / `det_coe`, `Matrix.charpoly_fin_two`, `Matrix.aeval_self_charpoly`, `Nat.twoStepInduction`. Related only: `Polynomial.Chebyshev.C` / `C_add_two` / `T` / `C_comp_two_mul_X`.
- **Targeted, RA-105b:** `Matrix.ProjectiveSpecialLinearGroup`, `ConjClasses` (+ `.mk`, `.carrier`, `.mk_eq_mk_iff_isConj`), `IsConj`, `isConj_iff`, `QuotientGroup.mk` / `.eq`, `Matrix.SpecialLinearGroup.mem_center_iff` / `SL2_inv_expl` / `coe_mul` / `det_coe`, `Matrix.trace` / `trace_fin_two` / `det_fin_two`, `Matrix.IsParabolic` / `IsHyperbolic` / `sub_scalar_sq_eq_discr`, `ModularGroup.S` / `T` / `coe_T_zpow` / `exists_eq_T_zpow_of_c_eq_zero` / `exists_smul_mem_fd`, `Set.Finite` (+ `.subset`, `.image`, `.of_finite_image`, `.of_injOn`, `.of_surjOn`, `.preimage`, `.prod`), `Set.finite_Icc`, `Finset.finite_toSet`, `Set.InjOn`, `Set.ncard`, `Set.ncard_le_ncard`, `Set.ncard_eq_two`, `Set.ncard_pair`. All FOUND; the verdict lines are in each spec's item 4.
- **NOT FOUND (probed, replaced or dropped):**
  - `Polynomial.Chebyshev.C_eval_two_mul_cos` → `C_comp_two_mul_X`.
  - `Matrix.SpecialLinearGroup.center_eq_bot_or`, `Matrix.SpecialLinearGroup.center_eq_range_scalar` → `mem_center_iff`.
  - `Set.Finite.ncard_le_ncard` → `Set.ncard_le_ncard`.
  - `ModularGroup.SL2Z_generators` → not needed.
  - `Int.emod_emod_of_dvd`, `Int.natAbs` (core Lean, not mathlib) → not targeted.
  - `Matrix.ProjectiveSpecialLinearGroup.instGroup` → the instance resolves by elaboration.
- **NEEDS-DEVELOPMENT (expected, in-unit):** mathlib has no integral binary quadratic forms and no class-number finiteness (`/usr/bin/grep -rl 'BinaryQuadratic' .lake/packages/mathlib/Mathlib`: 0 files). RA-105b §4 names what must be built.

## Probe
`probe: 0 · none (six 'declaration uses sorry' warnings, one per theorem; no error) · 2026-11-23T14:56:39Z`
- File: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Reduction/scratch/M/probe.lean`.
- First probe: exit 0 at 2026-11-23T14:52:59Z, peak resident 5,543,641,088 bytes (`/usr/bin/time -l`). The second run, after two docstring locus fixes, peaked at 5,610,258,432 bytes.
- No wait at `tools/waitlean.sh`, which wrote no waits.log. No `check.sh --allow-dirty` was running at either launch.
- The specs' §5 blocks are the probe byte for byte, checked mechanically:
  - RA-105a = probe l. 3–19 + `end`.
  - RA-105b = probe header + l. 21–76.

## What V₁ should look at hardest
- **RA-105a:** whether the SL(2, ℤ) lift identity tr(gᵏ) = p_k(tr g) is the page's sentence. The page speaks of an element of trace s on X(1), whose traces are up to sign; p_k(−s) = (−1)ᵏ p_k(s) reconciles the two and is not stated. Also whether `powTrace`'s `k + 2` pattern is the printed recursion term for term.
- **RA-105b:** three things.
  1. The **`y ≠ x` conjunct** in *primitive*: it is the page's "of another element" (l. 3338), and it departs from the Parabolic form only on torsion. Is it the right reading for a statement that runs over the elliptic traces?
  2. The **cited clause as stated:** at D = t² − 4, t ≥ 3, all contents, proper equivalence, with finiteness written as a finite set of representatives in the conclusion.
  3. Whether the five theorems together are Theorem 10.5's first italic paragraph — no stronger, no weaker, with no hypothesis beyond `3 ≤ t`.

## Scan (lane's forbidden word and the retired names)
Run at the close of seat M; each file reads `0` (the output is in the return).

## Files written
- `lean-papers/specs/RA-105a.md`
- `lean-papers/specs/RA-105b.md`
- `lean-papers/specs/_UNIT-RA-Reduction.md`
- Scratch: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Reduction/scratch/M/{probe.lean, probe.out, probe.time, probe2.out, probe2.time, smallest.py, formclasses.py, b1.txt}`
