edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T15:12:50Z

# V₂ — statement fidelity, unit RA-Reduction (`RootAtlas/Reduction`; legs RA-105a, RA-105b — Theorem 10.5)

- Seat: fresh context, a leaf; brief `units/Reduction/SEAT-V2.md`, sha256 `e0eae5540e3ee5b435ca00b81f26f3f882e48fbef52b77518aad23bb53069a6e` (checked at open).
- Opened 2026-11-23T15:12:50Z. Both served digests equal the brief's (source `4467dd95…1dc5`, pdf `e08954fc…e00f`).
- `Challenge.lean` at open and at signing: `60d9f49500bc9e1f44e06c8993775cc13fe06455e0f7f353e58cd78ebb2e6522` (recomputed 2026-11-23T15:15:46Z) — equal to `statement_sha256_draft:`.
- Read order: the served passage (B1-PUB.md l. 3280–3400, l. 24–30, l. 440–450, l. 740–752; pdf pp. 79–80 by `pdftotext -layout`, text agreeing with the source) → the specs (by `awk '/^V1:/{exit} {print}'`) → `Challenge.lean`.

## V₁ exposure (recorded as the brief asks)
- `Challenge.lean` l. 11–12 (its module docstring, L's text) says the specs are "each signed `V1-GREEN`". Seen 2026-11-23T15:14Z on the first read of the Lean file — after the page and the specs were read, before this table was written. It carries the verdict word only, no reasoning; every row below rests on the page, the specs and the elaborated forms.
- `specs/RA-105b.md` §3 (M's text, above the `V1:` line) mentions *the neighbour unit Parabolic's* V₁ line (why dropping `y ≠ x` was harmless there). That is another unit's record, quoted by M; no V₁ text of this unit reached me.

## Elaboration (scratch, never the unit's tree)
Waits: `pgrep -f 'check[.]sh --allow-dirty'` empty at 15:14:22Z and 15:14:51Z; `tools/waitlean.sh` returned at once both times (no wait lines logged).
- `scratch/V2/probe.lean` (copies of the six definitions) — `lake env lean`, exit 0, 15:14:22Z–15:14:41Z. `#print` shows: `classesOfTrace` = `{c | ∃ g, ConjClasses.mk ↑g = c ∧ ((↑g).trace = ↑t ∨ (↑g).trace = -↑t)}` — the minus is ℤ's negation of the cast `↑t`, not a natural-number operation; `example : PSL(2, ℤ) = Matrix.ProjectiveSpecialLinearGroup (Fin 2) ℤ := rfl` passes; `k` in `primitiveClassesOfTrace` is `ℕ` with `(2 : ℕ) ≤ k`; `FormEquiv` substitutes the matrix entries `↑γ i j` of `γ : SL(2, ℤ)`.
- `#eval`: `powTrace 3` = 2, 3, 7, 18, 47, 123, 322 (tr A² = 7, the page's (10.7)); `powTrace 0` = 2, 0, −2, 0, 2, 0, −2 (S² = −I); `powTrace 1` = 2, 1, −1, −2, −1, 1, 2 ((ST)³ = −I); `powTrace 2` ≡ 2 (Tᵏ); `powTrace (−2)` = 2, −2, 2, −2, 2; `formDisc (1, 3, 1)` = 5 (t = 3), `formDisc (1, 0, 1)` = −4 (t = 0).
- `scratch/V2/challenge-copy.lean` (byte copy of `Challenge.lean`, digest `60d9f495…6522`, plus `#check`s) — exit 0, 15:14:51Z–15:15:01Z, six `sorry` warnings, nothing else. Elaborated signatures:
  - `ra_105a_trace_pow : ∀ (g : SL(2, ℤ)) (k : ℕ), (↑(g ^ k)).trace = powTrace (↑g).trace k`
  - `ra_105b_finite : ∀ (t : ℕ), (primitiveClassesOfTrace t).Finite`
  - `ra_105b_count_two : (primitiveClassesOfTrace 2).ncard = 2`
  - `ra_105b_form_classes_finite : ∀ (t : ℕ), 3 ≤ t → ∃ F, ∀ (f : ℤ × ℤ × ℤ), formDisc f = ↑t ^ 2 - 4 → ∃ f' ∈ F, FormEquiv f f'`
  - `ra_105b_total_finite : ∀ (t : ℕ), 3 ≤ t → (classesOfTrace t).Finite`
  - `ra_105b_le_total : ∀ (t : ℕ), 3 ≤ t → (primitiveClassesOfTrace t).ncard ≤ (classesOfTrace t).ncard`
  
  No instance argument, no finiteness or bound hypothesis anywhere.

## Per-definition table

| Declaration | Page object (locus) | Small cases / test | Verdict |
|---|---|---|---|
| `powTrace` | (10.5): x₀ = 2, x₁ = s, x_k = s·x_{k−1} − x_{k−2} (k ≥ 2), p_k(s) = x_k (l. 3363–3368) | term for term; `#eval` above; index shift `k + 2` is the printed step at k + 2 | V2-GREEN |
| `classesOfTrace` | X(1)'s group PSL(2, ℤ), "the conjugacy classes of that group, their traces" (l. 27–28); trace values t ≥ 0 — "The traces $t = 0, 1$ are elliptic, $t = 2$ is" (l. 447) parabolic, t ≥ 3 hyperbolic | t = 0: [S]; t = 1: [ST], [(ST)²]; t = 2: [1] and [Tⁿ], n ≠ 0. A PSL element's lifts are ±g, conjugation preserves trace, so "some lift has trace ±t" is the trace up to sign and every class lies at exactly one t | V2-GREEN |
| `primitiveClassesOfTrace` | "not a proper power of another element" (l. 3338); "this section *primitive* means element-primitive." (l. 3351) | t = 0: {[S]} (centralizer of S is {1, S}, 1ᵏ ≠ S); t = 1: ∅ (ST = ((ST)²)², (ST)² ≠ ST); t = 2: {[T], [T⁻¹]} — [1] excluded because 1 = S², S ≠ 1 in PSL, never by the range | V2-GREEN |
| `formEval` | integral binary quadratic form A x² + B x y + C y² as the triple of (3.3) (l. 743–750) | (3.3) = (C, D − A, −B) for M = (A B; C D) has b² − 4ac = (D − A)² + 4BC = (A + D)² − 4 = t² − 4, the page's "of discriminant $t^2-4$, the fixed-point form of $M$; conjugacy classes" (l. 748) — the convention fixed by the page | V2-GREEN |
| `formDisc` | B² − 4AC (l. 748, as above) | (1, 3, 1) ↦ 5 = 3² − 4; (1, 0, 1) ↦ −4 = 0² − 4 | V2-GREEN |
| `FormEquiv` | classes of binary quadratic forms (l. 3356), classical sense [5, 6]; the narrow class number h⁺ of the page (l. 443) is the proper-equivalence count | proper (SL(2, ℤ)) substitution; an equivalence relation (γ = 1; γ⁻¹; product); discriminant-preserving, so not true of all pairs ((1, 0, 1) has −4, (1, 3, 1) has 5); (1, 1, 1) ~ (1, −1, 1) by x ↦ x − y. Proper is the finer relation, so its finiteness is the stronger statement — not an easier neighbour | V2-GREEN |

## Per-theorem table

| Theorem | Printed clause | Lean | Verdict |
|---|---|---|---|
| `ra_105a_trace_pow` | "$k$-th power of an element of trace $s$, given by the power-trace recursion" (l. 3364), p_k(s) = x_k | ∀ g ∈ SL(2, ℤ), ∀ k : ℕ, tr(gᵏ) = p_k(tr g). The signed identity lives on determinant-one lifts (a PSL element's trace is defined only up to sign); the PSL reading follows from it and p_k(−s) = (−1)ᵏ p_k(s). Neither stronger nor weaker than the page's sentence; k = 0, 1 are the page's x₀, x₁ | V2-GREEN |
| `ra_105b_finite` | "On $X(1)$, every trace value carries" finitely many primitive classes (l. 3353–3354) | every `t : ℕ`, no restriction; 0, 1, 2 inside | V2-GREEN |
| `ra_105b_count_two` | "the parabolic value $t = 2$ included, where the count is $2$ by" Corollary 10.3 (l. 3354) | `ncard = 2` (an infinite set has ncard 0, so finiteness and the exact count are both carried); the identity class is inside `classesOfTrace 2` and is excluded by primitivity | V2-GREEN |
| `ra_105b_form_classes_finite` | the number of form classes of a given discriminant is finite (l. 3356–3357), cited by the page, derived by this unit | at D = t² − 4, t ≥ 3, forms of every content, proper equivalence, finiteness as a conclusion (a finite set of representatives exists). The page's clause sits inside "At every hyperbolic trace…" and names the trace's discriminant; read over every integer D it would be false at D = 0 (λx², λ ∈ ℤ, pairwise inequivalent), so the restriction is the page's use, not a weakening | V2-GREEN |
| `ra_105b_total_finite` | "At every hyperbolic trace the primitive count is finite because the total class" (l. 3355) count is finite (l. 3356) | t ≥ 3 (hyperbolic per l. 447–448); all classes, primitive or not | V2-GREEN |
| `ra_105b_le_total` | "and the primitive count is bounded" above by the total (l. 3357–3358) | ncard ≤ ncard at t ≥ 3; read with `ra_105b_total_finite` it is the printed bound exactly (alone it is not vacuous: a finite non-empty primitive set under an infinite total would falsify it) | V2-GREEN |

## Answers to the brief's questions
- **The group.** Every class-level statement is in PSL(2, ℤ): `ConjClasses PSL(2, ℤ)`, with `PSL(2, ℤ)` definitionally `Matrix.ProjectiveSpecialLinearGroup (Fin 2) ℤ` (the `rfl` probe). A class's trace value is the trace of a determinant-one lift up to sign: `∃ g : SL(2, ℤ)` with `ConjClasses.mk (QuotientGroup.mk g) = c` and `tr g = ↑t ∨ tr g = −↑t`. The trace −2 failure of an SL(2, ℤ) reading (the classes of −T^(2^j)) does not arise. Only `ra_105a_trace_pow` sits in SL(2, ℤ), and there the signed identity is the right object (above).
- **Primitive.** `¬ ∃ y, y ≠ x ∧ ∃ k : ℕ, 2 ≤ k ∧ y ^ k = x`, for every x of the class, is the page's object word for word: "another element" is `y ≠ x`. It is not an easier neighbour. Dropping `y ≠ x` would make every torsion element x = x^(n+1) non-primitive and empty the primitive set at t = 0, so the elliptic part would be carried by an empty set. With `y ≠ x` the primitive set is a superset, so `ra_105b_finite` is the stronger statement. The two forms agree on every element of infinite order (yᵏ = x with y = x forces x^(k−1) = 1), so `ra_105b_count_two` and the hyperbolic clauses read the same either way. ℕ exponents lose nothing against ℤ exponents: x = y^(−k) gives the witness y⁻¹, and where y⁻¹ = x the element x has order 3 and x = (x²)² also witnesses. "Every element" and "some element" of the class agree, since primitivity is conjugation-invariant.
- **Every trace value.** Unrestricted: `t : ℕ`, with t = 0, 1 (elliptic) and t = 2 (with the identity class inside) all quantified. Only the three hyperbolic clauses carry `3 ≤ t`, which is the page's "At every hyperbolic trace".
- **The trap.** Finiteness is never a hypothesis. The elaborated signatures carry only `t : ℕ` and `3 ≤ t`: no bound, no finite set of reduced representatives, no `Finite`/`Fintype`/`Decidable` instance, no enumeration. The only finite set in sight, `F` in `ra_105b_form_classes_finite`, is existentially quantified in the conclusion.
- **Definitions.** Each is the page's object (definition table): `powTrace` = (10.5); `classesOfTrace` / `primitiveClassesOfTrace` = X(1)'s classes at a trace value up to sign, and the l. 3338 filter; `formEval` / `formDisc` = the (3.3) convention with discriminant t² − 4; `FormEquiv` = proper equivalence, the finer and so harder relation. None is a neighbour that eases the theorem.
- **The printed clauses.** The five RA-105b theorems are exactly the first italic paragraph of Theorem 10.5: every trace finite (`_finite`); count 2 at t = 2 (`_count_two`); the cited form-class finiteness, derived here (`_form_classes_finite`); the hyperbolic total finite (`_total_finite`); primitive ≤ total (`_le_total`). No clause is stronger or weaker than printed. The causal "because" (l. 3355) is the proof's route, not a clause. RA-105a is exactly (10.5)'s trace of the k-th power of an element of trace s. The criterion (10.6) is claimed by no declaration: the Challenge names it only in the docstring "The criterion (10.6) is carried by no leg." (`Challenge.lean` l. 25; `/usr/bin/grep -n -E '10\.6|p_k\(s\)|nonPrimitive|non-primitive' RootAtlas/Reduction/Challenge.lean` → l. 25, 42, 80, docstrings only).

## Not in the record — the greps (root `Orchestrator/Papers/B1/`)
- (10.6), uncarried: `/usr/bin/grep -rn -F '\tag{10.6}' Orchestrator/Papers/B1/` → 3 hits (`draft/B1-PUB.md` l. 3370, `draft/B1-FULL.md`, `draft/section-10.md`). Printed, and carried by no leg. Confirmed.
- The second italic paragraph (computation + scope disclaimer), not stated: `/usr/bin/grep -rn -F 'No primitivity count has been computed' Orchestrator/Papers/B1/` → 3 hits (the same three files). Its first sentence is RA-105c's computed territory; its second, "nothing is claimed about their trace values" (l. 3361), has no formal content. Confirmed.
- "which is classical [5, 6] and is not derived here", the provenance remark, not carried: `/usr/bin/grep -rn -F 'is not derived here' Orchestrator/Papers/B1/` → 3 hits (the same three files; B1-PUB.md l. 3357). The unit derives the clause, so the remark has no formal counterpart. Confirmed.
- The counts at t = 0 (1) and t = 1 (0) are not printed: the theorem prints only "finitely many" there, and the Lean states only finiteness there. Agrees.

## Quotes (each from one physical line of B1-PUB.md; `/usr/bin/grep -c -F` = 1 for each)
"not a proper power of another element" · "On $X(1)$, every trace value carries" · "the parabolic value $t = 2$ included, where the count is $2$ by" · "and the primitive count is bounded" · "finite, which is classical [5, 6] and is not derived here" · "$k$-th power of an element of trace $s$, given by the power-trace recursion" · "this section *primitive* means element-primitive." · "nothing is claimed about their trace values" · "for integers } s \ge 3,\; k \ge 2" · "of discriminant $t^2-4$, the fixed-point form of $M$; conjugacy classes" · "The traces $t = 0, 1$ are elliptic, $t = 2$ is" · "At every hyperbolic trace the primitive count is finite because the total class" · "At every hyperbolic trace" — each `1` (run 2026-11-23T15:15Z; the last two 15:17Z).

## Verdict
**V2-GREEN** — every theorem (6) and every definition (6). No drift, no V2-CC.

## Signature
Recomputed `shasum -a 256 RootAtlas/Reduction/Challenge.lean` = `60d9f49500bc9e1f44e06c8993775cc13fe06455e0f7f353e58cd78ebb2e6522` = `statement_sha256_draft:`. Signed in `RootAtlas/Reduction/formalization.yaml` with the two lines `statement_sha256: "60d9f49500bc9e1f44e06c8993775cc13fe06455e0f7f353e58cd78ebb2e6522"` and `v2_signed: "2026-11-23T15:16:51Z"` — the digest re-read at that clock and compared equal to the draft line in the same command before the append. The same clock heads the `V2:` line appended as the last line of `specs/RA-105a.md` and `specs/RA-105b.md`.

## Files written
- `lean-papers/specs/_V2-RA-Reduction.md` (this file)
- `lean-papers/RootAtlas/Reduction/formalization.yaml` — two lines appended after `statement_sha256_draft:`
- `lean-papers/specs/RA-105a.md`, `lean-papers/specs/RA-105b.md` — one `V2:` line appended to each
- scratch: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Reduction/scratch/V2/` — `probe.lean`, `probe.out`, `challenge-copy.lean`, `challenge-copy.out` (`waits.log` was not created: no wait occurred)

## Scan
Run 2026-11-23T15:17:01Z (the brief's pattern): `_V2-RA-Reduction.md:0` · `formalization.yaml:0` (exit 1); `tail -n 1` of `specs/RA-105a.md` → `0` (exit 1); of `specs/RA-105b.md` → `0` (exit 1). `Challenge.lean` re-read at the same clock: `60d9f495…6522`, unchanged.
