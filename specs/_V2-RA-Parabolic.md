edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T11:28:38Z

# V₂ — statement fidelity, unit RA-Parabolic (`RootAtlas/Parabolic`; legs RA-103, RA-104, RA-113)

Seat: V₂, fresh context, a leaf (no subagents, no git, no web; `Solution.lean` absent and unopened — the unit folder lists `BUILD-LOG.md`, `Challenge.lean`, `comparator.json`, `formalization.yaml`). Started 2026-11-23T11:28:38Z; verdict 2026-11-23T11:31:18Z.

- Both edition digests equal the brief's: source `4467dd95…1dc5`, pdf `e08954fc…e00f` (read at 11:28:38Z and again at 11:31:18Z).
- Served pdf pages by `pdftotext -layout`: Prop 10.1 on p. 78; Rem 10.2, (10.3), (10.4) and Cor 10.3 on p. 79; §11.5 *Products of two parabolics* and (11.11) on p. 86. The pdf text of Prop 10.1, Rem 10.2, the definition of primitive and Cor 10.3 matches the source wording.
- `Challenge.lean` sha256 `cc802bbd0ab2cfa21cb85b29ec02d4273030d9c2dba22563422dfbaeb661742a` at 11:28:38Z and at 11:31:18Z. It equals `statement_sha256_draft:`.
- Theorems: 20, counted by `/usr/bin/grep -c -E '^theorem '`. The rows in `formalization.yaml` name the same 20 (8 + 7 + 5).

## Grade A — the definitions inside the statements
- No definitions are introduced. `/usr/bin/grep -n -E '^\s*(noncomputable\s+)?(def|abbrev|structure|class|instance|notation|axiom|set_option|macro|syntax|local|scoped|opaque|import)\b'` on `Challenge.lean` hits one line only, `1:import Mathlib`. No cross-unit import.
- Mathlib objects that stand for paper objects, read at the pin from source and elaborated in scratch (`scratch/V2/V2Inspect.lean`: the Challenge copied byte-for-byte with `#check` and `#eval` appended; `lake env lean` exit 0 at 11:30:51Z; output in `scratch/V2/inspect.out`):
  - **`Matrix.IsParabolic`** = `m ∉ Set.range (scalar _) ∧ m.discr = 0`, with `discr_fin_two : discr = trace² − 4·det`. On a determinant-one matrix this means |trace| = 2 and not ±I. That is the paper's operative class: Prop 10.1 indexes by n ≠ 0, and Step 3 says "A parabolic P fixes a unique point", which ±I does not. It is not a neighbour chosen to make the theorems easier. It is lift-independent (`isParabolic_neg_iff`).
  - **`Matrix.IsHyperbolic`** = `0 < discr`, and **`Matrix.IsElliptic`** = `discr < 0`. At determinant 1 these are |t| > 2 and |t| < 2, the trichotomy at l. 1154–1155.
  - **`PSL(2, R)`** is the scoped notation for `Matrix.ProjectiveSpecialLinearGroup (Fin 2) R` = `SL(2, R) ⧸ Subgroup.center`. The centre is {±I}. Images are taken by `QuotientGroup.mk`, which is the printed group.
  - **The SL(2, ℤ) → SL(2, ℝ) coercion** in `ra_104_collapse` elaborates to `Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ)` (see `inspect.out`). That is entrywise cast.
  - **The cusp action** is `instGLAction` through `mapGL ℚ`. `smul_some_eq_ite` gives `(g₀₀k + g₀₁)/(g₁₀k + g₁₁)` and `smul_infty_eq_ite` gives ∞ ↦ g₀₀/g₁₀: the Möbius action, with no transpose and no inverse.
  - **`ModularGroup.S` = !![0, -1; 1, 0]** is the paper's (7.1), l. 2206, and the matrix printed in (10.3). **`ModularGroup.T` = !![1, 1; 0, 1]** is (3.5), l. 756.
  - **"Primitive"** is written inline as ¬∃ y, ∃ k : ℕ, 2 ≤ k ∧ yᵏ = x, with `k : ℕ`. The paper's definition is at l. 3338, and Rem 10.4 says that in §10 "primitive" means element-primitive.
- `#eval` matches the printed matrices:
  - S T S⁻¹ = !![1, 0; -1, 1] (10.3)
  - T T′ = !![2, 1; 1, 1]
  - T T′⁻¹ = !![0, 1; -1, 1]
  - T′ = !![1, 0; 1, 1]
  - (T T′⁻¹)³ = !![-1, 0; 0, -1]

## Per-theorem table

| # | Theorem | Paper locus | Group / sign | Verdict | Reason |
|---|---|---|---|---|---|
| 1 | `ra_103_conj_formula` | (10.1), l. 3288–3292 | SL(2,ℤ), exact, as l. 3288 states it ("for g ∈ SL(2,ℤ)") | V2-GREEN | a = g₀₀ and c = g₁₀. Recomputed by hand: g Tⁿ g⁻¹ = [[1−acn, a²n], [−c²n, 1+acn]] for every n. |
| 2 | `ra_103_eq_10_2` | (10.2), l. 3294–3298 | SL(2,ℤ) | V2-GREEN | The hypotheses are the printed "If g Tⁿ g⁻¹ = Tᵐ" and "n ≠ 0". The conclusion is the printed c = 0, a² = 1, m = n. No hard step is assumed. |
| 3 | `ra_103_ne_neg` | l. 3300–3301 | SL(2,ℤ) (`SpecialLinearGroup.instNeg`, read in `inspect.out`) | V2-GREEN | "Conjugacy to −Tᵐ is impossible in SL(2,ℤ)" for all g, n, m. The domain also takes n = 0, which the printed sentence does not exclude, and the printed reason (trace 2 ≠ −2) covers that case word for word. Recorded as an observation, not a drift. |
| 4 | `ra_103_bijOn` | Prop 10.1, l. 3280–3281 | PSL(2,ℤ) classes, by `ConjClasses.mk ∘ QuotientGroup.mk` | V2-GREEN | n ↦ [Tⁿ] is a BijOn from ℤ∖{0} onto the PSL(2,ℤ) classes of parabolic lifts. Surjectivity is Step 3 ("every parabolic is conjugate to some Tⁿ") and is a conclusion, not a hypothesis. |
| 5 | `ra_103_trace_two_infinite` | l. 3281–3282 | trace ±2 in SL(2,ℤ) (up to sign, l. 280); classes in PSL(2,ℤ) | V2-GREEN | "the single trace value t = 2" is every parabolic having trace 2 or −2. "infinitely many classes" is `Set.Infinite` on the parabolic PSL classes. No hypothesis. |
| 6 | `ra_103_isConj_iff` | l. 3282–3283 | PSL(2,ℤ) | V2-GREEN | n, m ≠ 0 is the proposition's domain. The statement is `IsConj [Tⁿ] [Tᵐ] ↔ n = m`, as printed. |
| 7 | `ra_103_T_not_isConj_inv` | l. 3283 | PSL(2,ℤ) | V2-GREEN | ¬ IsConj [T] [T⁻¹], as printed, in the printed group. |
| 8 | `ra_103_eq_10_3` | (10.3) + gloss, l. 3318–3323 | SL(2,ℤ), exact; ±Tᵐ as two inequalities | V2-GREEN | The matrix is exact. It is parabolic. It fixes 0 under the Möbius action (0 ↦ 0/1). "of no form ±Tᵐ" is ≠ Tᵐ ∧ ≠ −Tᵐ for all m. |
| 9 | `ra_104_psl2r_two_classes` | Rem 10.2, l. 3327–3328 | PSL(2,ℝ) | V2-GREEN | "exactly two parabolic classes" is `ncard = 2`. An infinite set has ncard 0, so ncard = 2 forces exactly two classes. The statement is true, and the printed group is PSL, where SL would give 4. |
| 10 | `ra_104_rescale` | Rem 10.2, l. 3328–3329 | real matrices, exact | V2-GREEN | diag(λ, λ⁻¹)·[[1, n], [0, 1]]·diag(λ⁻¹, λ) = [[1, λ²n], [0, 1]], with the inverse written out as an identity. λ ≠ 0 is the condition implicit in printing λ⁻¹, not a hard step. The print's "λ² > 0" is a fact about reals, not a separate conjunct; its content (the sign survives) is carried by #11 and #9. Recorded as an observation. |
| 11 | `ra_104_collapse` | l. 3329 | PSL(2,ℝ), through `map (Int.castRingHom ℝ)` | V2-GREEN | "collapses all n > 0 together and all n < 0 together" is 0 < n·m ⇒ IsConj in PSL(2,ℝ). The hypothesis is exactly "same sign, both nonzero". |
| 12 | `ra_104_eq_10_4` | (10.4), l. 3330–3333 | integer matrices, exact | V2-GREEN | D T D = T⁻¹ as printed: D on both sides, since D is its own inverse, and D·D = 1 is stated. det D = −1 carries "determinant −1 and is not available inside PSL(2,ℤ)". |
| 13 | `ra_104_merge` | l. 3333 | integer matrices, exact | V2-GREEN | "merges n with −n" is D Tⁿ D = T⁻ⁿ for every n. |
| 14 | `ra_104_primitive` | def l. 3338; Cor 10.3, l. 3340–3341 | PSL(2,ℤ), the printed group (Rem 10.4: element-primitive) | V2-GREEN | {n ≠ 0 \| every conjugate of [Tⁿ] is not a proper power} = {1, −1}. Primitivity is read on the class, and because it is conjugation-invariant it is not weakened. "of another element" is dropped; that is equivalent here, since every x quantified has infinite order. A negative proper exponent is a positive one on y⁻¹. No hypothesis. |
| 15 | `ra_104_power` | l. 3341 | PSL(2,ℤ) | V2-GREEN | For n ∉ {0, ±1}: [Tⁿ] = [T]ᵏ or [Tⁿ] = [T⁻¹]ᵏ. "every other class is a power of one of these" is read at the representative of the class, which is at least the class-level claim. The objects are the right ones, and the claim is not vacuous. |
| 16 | `ra_113_eq_11_11` | (11.11), l. 3667–3672 | SL(2,ℤ), exact, signs as printed | V2-GREEN | T′ = S T⁻¹ S⁻¹ = [[1,0],[1,1]], T T′ = [[2,1],[1,1]], T T′⁻¹ = [[0,1],[−1,1]], with S from (7.1). T′ is unchanged under S ↦ −S. |
| 17 | `ra_113_traces` | l. 3674 | ℤ traces of the printed matrices | V2-GREEN | 3 and 1, exact. |
| 18 | `ra_113_letters` | l. 3667–3668, 3674–3675 | Möbius action; class in PSL(2,ℤ) | V2-GREEN | T′ is parabolic and fixes 0 (z ↦ z/(z+1)). T is parabolic and fixes ∞. IsConj [T⁻¹] [T′] in PSL(2,ℤ) is "lying in the class of T⁻¹". |
| 19 | `ra_113_minimal_hyperbolic` | l. 3666–3667, 3675–3676 (measure: l. 1617, "3, the minimal hyperbolic trace") | SL(2,ℤ) traces; conjugacy in PSL(2,ℤ) | V2-GREEN | It has three conjuncts: T T′ is hyperbolic; it has least \|trace\| among hyperbolics; and every hyperbolic g of least \|trace\| is conjugate to it in PSL(2,ℤ). The third carries the definite article "The minimal hyperbolic element". "Least" is written as its definition in the antecedent; the uniqueness is the conclusion, so the trap is avoided. The antecedent is satisfiable (g = T T′), so it is not vacuous. PSL rather than SL is required: in SL, −T T′ is a least-trace hyperbolic that is not conjugate to T T′. The statement is no stronger than the paper's own count (Table 2.2 row t = 3, l. 455: h⁺(5) = 1, oriented 1; the word census l. 2671–2673: one class "RL"). |
| 20 | `ra_113_elliptic_order_three` | l. 3676 | IsElliptic on the matrix; `orderOf` in PSL(2,ℤ) | V2-GREEN | tr = 1 gives discr −3 < 0. The order in PSL is 3; in SL it would be 6, since the cube is −I (`#eval`). The print's "order 3" is the PSL order. |

**Unclaimed clauses (specs' §6), judged against the print.** The specs leave these out:
- **RA-103:** the 116-matrix check and the ≤ 8 search (bounded illustrations of statements that are stated for all g); and the "returns … only to the same Tⁿ" gloss (its content is #6 with n = 1).
- **RA-104:** Rem 10.2's interpretive framing and its causal "since".
- **RA-113:**
  - "the two shortest nontrivial products": the paper defines no ordering and says at l. 3677–3678 that the word-length ordering "is not investigated here". `/usr/bin/grep -rn -i 'word length'` on `Orchestrator/Papers/B1/draft/B1-PUB.md` gives 10 lines, and none defines an ordering of parabolic-letter products.
  - The passage from least trace to closed-geodesic length.
  - The l. 3677 open question.

None of these leaves a printed mathematical claim unstated in a way that weakens the leg.

**"Not specced, by the record" grep:** no spec in this unit says a clause is unclaimed *because it is print-only*. `/usr/bin/grep -n -i -E 'print-only|not specced|print only'` on `lean-papers/specs/RA-103.md`, `RA-104.md` and `RA-113.md` exits 1 with 0 hits, so the rule had nothing to confirm.

## Drifts
None. All 20 theorems are V2-GREEN.

Observations only (no action): #3 takes n = 0, which the printed reason covers; #10 leaves "λ² > 0" as a fact about reals and not a conjunct.

## Signature
`Challenge.lean` was recomputed at 2026-11-23T11:31:18Z: `cc802bbd0ab2cfa21cb85b29ec02d4273030d9c2dba22563422dfbaeb661742a`. This equals `statement_sha256_draft:`. Signed by appending the two-line block to `lean-papers/RootAtlas/Parabolic/formalization.yaml`:
```
statement_sha256: "cc802bbd0ab2cfa21cb85b29ec02d4273030d9c2dba22563422dfbaeb661742a"
v2_signed: "2026-11-23T11:31:18Z"
```

## Scan output
Self-scan run at 2026-11-23T11:33:08Z on the five files written, with the brief's command. Each file reads 0, and the scan exits 1:
```
<repo>/specs/_V2-RA-Parabolic.md:0
<repo>/specs/RA-103.md:0
<repo>/specs/RA-104.md:0
<repo>/specs/RA-113.md:0
<repo>/RootAtlas/Parabolic/formalization.yaml:0
scan exit 1
```

## Files written
- `lean-papers/specs/_V2-RA-Parabolic.md` (this file)
- `lean-papers/RootAtlas/Parabolic/formalization.yaml`: the two-line signature block, appended
- `lean-papers/specs/RA-103.md`, `RA-104.md`, `RA-113.md`: one `V2:` line each, appended
- scratch: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Parabolic/scratch/V2/` (`V2Inspect.lean`, `inspect.out`, `b1.txt`). No `waits.log`: the one Lean run at 11:30:40Z found the machine clear. No `lean` process remained at 11:33:08Z (`pgrep -x lean` returned empty).
