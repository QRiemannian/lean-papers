edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T15:02:26Z

# V₁ — spec fidelity, unit RA-Reduction (`RootAtlas/Reduction`; legs RA-105a, RA-105b — Theorem 10.5)

*Seat V₁, fresh context, read from disk only. Opened 2026-11-23T15:02:26Z; this file written 2026-11-23T15:06Z. Both digests equal the brief's (source `4467dd95…1dc5`, pdf `e08954fc…e00f`). The served source was read first (l. 3266–3400, then the cited loci l. 24–30, l. 435–450, l. 725–760, l. 3966–3973), the specs after. No git, no web, no Lean compiled, no subagent.*

## Verdict table

| leg | verdict | parse check (last line) | smallest values |
|---|---|---|---|
| RA-105a | **V1-GREEN** | `0 Lean line(s) over 100 code points` | k = 0, 1 (all s); s = 0, 1, 2 — holds |
| RA-105b | **V1-GREEN** | `0 Lean line(s) over 100 code points` | t = 0, 1, 2; t = 3 for the form clause — holds |

Per theorem / definition inside the legs (no verdict differs inside a leg):

| item | leg | verdict | note |
|---|---|---|---|
| `powTrace` | 105a | GREEN | (10.5) term for term: x₀ = 2, x₁ = s, x_{k+2} = s·x_{k+1} − x_k is the printed line at index k + 2; not mathlib's Chebyshev `C` (the neighbour is named, kept out) |
| `ra_105a_trace_pow` | 105a | GREEN | SL(2, ℤ) lift identity, every k ≥ 0, every integer s — see "Convention confirmed" |
| `classesOfTrace` | 105b | GREEN | PSL(2, ℤ) `ConjClasses`, trace of a determinant-one lift up to sign, t : ℕ (the trace line t ≥ 0, l. 446–448) |
| `primitiveClassesOfTrace` | 105b | GREEN | `y ≠ x` is the page's word *another* — see below |
| `formEval` / `formDisc` | 105b | GREEN | (A, B, C) ↦ Ax² + Bxy + Cy², B² − 4AC; matches (3.3): (C, D − A, −B) has (D − A)² + 4BC = t² − 4 |
| `FormEquiv` | 105b | GREEN | proper (SL(2, ℤ)) equivalence; the finer relation, the one h⁺ (l. 443) and §3.1 (l. 748–749) use |
| `ra_105b_finite` | 105b | GREEN | every t : ℕ, no hypothesis |
| `ra_105b_count_two` | 105b | GREEN | `ncard = 2` (carries finiteness, since ncard of an infinite set is 0) |
| `ra_105b_form_classes_finite` | 105b | GREEN | D = t² − 4, t ≥ 3, every content; finiteness in the conclusion |
| `ra_105b_total_finite` | 105b | GREEN | t ≥ 3 |
| `ra_105b_le_total` | 105b | GREEN | t ≥ 3; non-vacuous together with `ra_105b_total_finite` |

## Convention confirmed (the points the dispatching hand named)

1. **The group.** The page's object is PSL(2, ℤ): l. 27–28 name $X(1) = \mathrm{PSL}(2,\mathbb Z)\backslash\mathbb H$ and "the conjugacy classes of that group, their traces". RA-105b's classes are `ConjClasses (PSL(2, ℤ))`, trace value = trace of a determinant-one lift, read up to sign. Confirmed. The SL(2, ℤ)-with-traces-up-to-sign neighbour is false at t = 2: the classes of −T^(2^j), j ≥ 1, are distinct, and each is primitive in SL(2, ℤ). A square root would have trace s with s² − 2 = −2, so s = 0 and its square is −I. The spec names this and stays out of it.

2. **Primitive.** The page (l. 3338) says "not a proper power of another element" (`grep -c -F` reads 1). The spec's Lean words are `¬ ∃ y : PSL(2, ℤ), y ≠ x ∧ ∃ k : ℕ, 2 ≤ k ∧ y ^ k = x`.
   - **The word *another* is the page's, and `y ≠ x` is its literal reading.** The Parabolic form drops it. I judged by the page, not by that neighbour: the page's object is the `y ≠ x` form.
   - **Where the two forms differ.** Only on torsion: with y = x allowed, every x of finite order m is x^(m+1).
   - **Inside this theorem's range** (and on PSL(2, ℤ), whose element orders are 1, 2, 3, ∞), the difference lands at exactly one place: **S, at t = 0**.
     - Under the page's form, S is primitive, so the count is 1.
     - Under the Parabolic form, S = S³, so the count is 0.
   - **Where the two forms agree.**
     - The identity is non-primitive under both: I = S² with S ≠ I.
     - The order-3 classes at t = 1 are non-primitive under both: ST = ((ST)²)², and (ST)² ≠ ST.
     - Every element of infinite order gets the same answer under both.
   - **Finiteness holds either way.** So the choice does not decide truth; it decides which object is stated. The page's words decide it for `y ≠ x`.
   - **Negative exponents are covered.** A proper power with an exponent ≤ −2 adds nothing on PSL(2, ℤ):
     - Take x = y^(−k) with y ≠ x and k ≥ 2, and put z = y⁻¹.
     - If z ≠ x, then x = z^k is a witness for the ℕ form.
     - If z = x, then x^(k−1) = 1 with x⁻¹ ≠ x. So x has order 3, and x = (x²)² is again a witness.
     - So the spec's `k : ℕ, 2 ≤ k` form is the page's *proper power*, whichever sign of exponent is meant.

3. **Every trace value is every one.** `ra_105b_finite` quantifies `t : ℕ` with no restriction: t = 0, 1 (elliptic) and t = 2 with the identity class are inside it. Every t ≥ 0 is realised (S, ST, T, and [[t, −1], [1, 0]] for t ≥ 3), so no value is vacuous. **No range restriction; no drift.**

4. **The trap.** Every hypothesis in the five theorems is `t : ℕ` or `3 ≤ t`. None of the six definitions carries a bound, a finite set, a `Finite`/`Fintype`/`DecidableEq` argument, or an enumeration. Every finiteness is a conclusion: `.Finite`, `ncard = 2`, `∃ F : Finset …`. Checked by reading the §5 block line by line.

5. **The cited clause.** The page asserts "the number of classes of binary quadratic forms of a given discriminant being" finite (l. 3356; `grep -c -F` 1), "is classical [5, 6] and is not derived here" (l. 3357; 1).
   - **The spec states it at D = t² − 4, t ≥ 3, every content, proper equivalence.** That is the page's use. The given discriminant is that of the hyperbolic trace in hand: §3.1 gives (3.3) "of discriminant $t^2-4$, the fixed-point form of $M$; conjugacy classes" (l. 748; 1).
   - **Every content is the needed reading.** The clause is offered as the reason the *total* count is finite, and the total row counts all contents. That is the table's middle row; Remark 10.4 separates it from h⁺.
   - **Proper equivalence is the page's.** h⁺ at l. 443 is the narrow (SL(2, ℤ)) class number, and the class correspondence at l. 748–749 is SL(2, ℤ)-conjugacy.
   - **No CC, and I agree with M.** The context-free reading over every integer D is false at D = 0, where the forms λx² are pairwise inequivalent. The page does not print that reading: its "given discriminant" is the hyperbolic one. The classical statement [5, 6] is for D ≠ 0. All D = t² − 4 with t ≥ 3 are positive non-squares, since (t − 1)² < t² − 4 < t².
   - **Neither stronger nor weaker than the page's clause in its place.**

6. **The printed clauses of the italic statement** (l. 3353–3358) are carried, together exactly:
   - finitely many primitive classes at every trace value (l. 3353–3354, paraphrased) → `ra_105b_finite`. The hyperbolic finiteness ("At every hyperbolic trace the primitive count is finite because the total class", l. 3355; `grep -c -F` 1) is its t ≥ 3 instance.
   - the parabolic value t = 2 included, with count 2 (l. 3354–3355, paraphrased) → `ra_105b_count_two`.
   - the total class count finite at every hyperbolic trace (l. 3355–3356, paraphrased) → `ra_105b_total_finite`.
   - the classical form clause → `ra_105b_form_classes_finite`.
   - the primitive count bounded above by the total (l. 3357–3358, paraphrased) → `ra_105b_le_total`.

   The causal *because* is the proof route, not a clause, and is named in RA-105b §6. Nothing beyond the paragraph is stated: the counts 1 at t = 0 and 0 at t = 1 are tested, not stated. **The second italic paragraph** (l. 3360–3361) is a report of a computation at t = 3…12 plus a scope disclaimer. The spec names it uncarried (the computed leg RA-105c / no formal content). Agreed.

7. **RA-105a and (10.5).**
   - **`powTrace` is the printed recursion.** The page has x₀ = 2, x₁ = s, x_k = s x_{k−1} − x_{k−2} (k ≥ 2), "with $p_k(s) = x_k$." (l. 3366; 1). The indices match, the starting values match, and k = 0 is admitted because the page defines x₀.
   - **The SL(2, ℤ) statement is the page's sentence.** The page names the trace of the k-th power of an element of trace s (l. 3363–3364, paraphrased) as a signed integer p_k(s) of a signed integer s. On PSL(2, ℤ) a trace is defined only up to sign, so an exact signed value is a statement about a determinant-one lift.
     - The lift form is that content.
     - The PSL reading (|tr xᵏ| = |p_k(s)|) follows by p_k(−s) = (−1)ᵏ p_k(s). The spec tests this, does not state it, and names it unstated in §6. Correct: the page does not print it.
     - The domain is every integer s. The page's sentence carries no range, and (10.6) uses s ≥ 3 only for its own criterion.
   - **(10.6) is not claimed.** RA-105a §6 names it uncarried, and no theorem of either leg states it.

8. **The pdf loci.**
   - RA-105b cites p. 79 (folio 78) for Theorem 10.5. `pdftotext -layout` page 79 contains Theorem 10.5's title, and its folio line reads `78`.
   - RA-105a cites p. 80 for (10.5). Page 80 contains the words power-trace recursion, and its folio reads `79`.
   - Both are correct.

## Drifts
None.

## CCs
None. I agree with M's no-CC on the form clause; the reason is in item 5. I add none: each clause holds at its smallest admissible value (below).

## Splits
None made (the summary says none; confirmed — two legs, the five theorems in one leg). No `V1-SPLIT-*` line is owed.

## Smallest-value tests (own check: `units/Reduction/scratch/V1/v1check.py`, exact integer arithmetic)
- **RA-105a, k = 0, 1:**
  - p₀(s) = 2 for s ∈ [−3, 3], and p₁(s) = s.
  - The identity tr(gᵏ) = p_k(tr g) held on 1,620 cases (g ∈ SL(2, ℤ), entries |·| ≤ 4, k = 0…8) with 0 mismatches.
  - s = 0, 1, 2 fall inside that box (S, ST, T).
  - Line: `k = 0, 1; s = 0, 1, 2 — holds`.
- **RA-105b, t = 0, 1, 2.** Root search over y ∈ SL(2, ℤ), entries |·| ≤ 6, k = 2…7, equality in PSL:
  - **S (t = 0):** 0 roots with y ≠ x, and 2 with y = x allowed (S = S³). Under the page's form S is primitive (the order argument in item 2 closes it beyond the box), so the t = 0 count is 1.
  - **ST and (ST)² (t = 1):** 2 roots each with y ≠ x, for example ST = ((ST)²)², so the count is 0.
  - **I:** 50 roots with y ≠ x, so I is non-primitive.
  - **T, T⁻¹ (t = 2):** 0 roots, so both are primitive.
  - **T²:** a root T (k = 2), so T² is non-primitive.
  - **Count at t = 2:** 2 — the identity is excluded by I = S², and the Tⁿ with |n| ≥ 2 are excluded as powers.
  - Line: `t = 0, 1, 2 — holds`.
- **Form clause, at its smallest t (t = 3, D = 5)** and the control: proper classes of all forms of discriminant t² − 4 were counted by Gauss-reduced cycles. They give 1, 2, 2, 3, 3, 4, 2, 6, 3, 4 at t = 3…12, which is the page's all-classes row (l. 3380) entry for entry. The count is finite at t = 3. Line: `t = 3 — holds`.

## Print-only grep
Neither spec nor the summary says any printed clause is print-only or not in the record. `/usr/bin/grep -n -i -E 'print-only|not in the record'` over the three files returned no hit (exit 1), so no root grep was owed.

## Quotes
Each quoted run above is from one physical line of `B1-PUB.md`, at most 15 words, and reads `1` by `/usr/bin/grep -c -F`. The runs are listed with their counts:
- `not a proper power of another element` → 1
- `is classical [5, 6] and is not derived here` → 1
- `the number of classes of binary quadratic forms of a given discriminant being` → 1
- `At every hyperbolic trace the primitive count is finite because the total class` → 1
- `of discriminant $t^2-4$, the fixed-point form of $M$; conjugacy classes` → 1
- `with $p_k(s) = x_k$.` → 1
- `the conjugacy classes of that group, their traces` → 1
- `given discriminant` → 1
- `another element` (in the RA-105b `V1:` line) → 1

## Scan
Self-scan at close (the brief's pattern, case-insensitive, `/usr/bin/grep -c -i -E`):
- `_V1-RA-Reduction.md` → `0`
- `tail -n 3` of `RA-105a.md` + `RA-105b.md` → `0`
- `scratch/V1/v1check.py` → `0`

## Files written
- `lean-papers/specs/_V1-RA-Reduction.md` (this file)
- `lean-papers/specs/RA-105a.md` — one `V1:` line appended as the last line, under `## 7 · Status`
- `lean-papers/specs/RA-105b.md` — one `V1:` line appended as the last line, under `## 7 · Status`
- Scratch, for a later stage:
  - `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Reduction/scratch/V1/v1check.py` — the smallest-value and control script.
  - `…/scratch/V1/pdf.txt` — the `pdftotext -layout` render of the served pdf.
