edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T12:00:08Z

# V2 statement fidelity — unit RA-Cyclotomic (`RootAtlas/Cyclotomic`)

Legs RA-003, RA-009, RA-016, RA-018, RA-095a, RA-096, RA-100, RA-101a. Fresh context; the reader never saw a proof.

- Both digests equal the expected ones (source `4467dd95…`, pdf `e08954fc…`). The source was read by `sed -n` at every locus. No pdf page was needed.
- `RootAtlas/Cyclotomic/Solution.lean` was absent at 2026-11-23T12:00:08Z (`ls` of the unit directory: BUILD-LOG.md, Challenge.lean, comparator.json, formalization.yaml). It was not opened.
- `Challenge.lean` sha256 `8024a0823ca870c18a04ed982191561cbbcb27261d26db925dae96a164761ffe` (12:00:08Z, and again at the signature).
- No Lean or lake command was run.
- **Challenge against specs.** The Challenge's statement text equals the specs' §5 text, docstrings and `open` lines stripped. 46 blocks (41 theorems and 5 definitions) were extracted from each side by perl and compared by python: 46 = 46, 0 differences. Scratch: `scratch/V2/challenge_stmts.txt`, `spec_stmts.txt`.
- **Reading order.** For each leg: the served passage first, then the spec, then the theorem.

## Per-definition table

| definition | paper's object | verdict | reason |
|---|---|---|---|
| `fixedGap m := 2 sin(π/m)` | γ(m), (2.2) l. 350–353, §1.5 l. 295–297 | V2-GREEN | This is the printed right-hand form 2 sin(π/m). It agrees with √(4 − λ_m²) wherever λ_m is defined, and it is defined at m = 2, which is inside Prop 2.2's range. Every value in (2.8)–(2.10) remains a conclusion. |
| `halfProd m := ∏_{k ∈ Icc 1 (⌈m/2⌉₊ − 1)} 2 sin(kπ/m)` | H(m), (2.3) l. 355–357 | V2-GREEN | This is (2.3) literally, with the ceiling of the real m/2. The product is empty at m = 2, giving H(2) = 1 = √(2/2). It is not (2.7)'s closed form, so the H-values and the H-degree bound are not definitional. Hand checks: m = 3 → 2 sin(π/3) = √3; m = 4 → √2; m = 5 → √5; m = 6 → 1·√3. |
| `IsFundDisc D` (positive form) | "field discriminant" of a real quadratic field (l. 286, l. 3040–3041); §3's "fundamental discriminant" (l. 787) | V2-GREEN | On D > 1 it is exactly the set of discriminants of real quadratic fields (D ≡ 1 mod 4 squarefree, or 4m with m ≡ 2, 3 mod 4 squarefree). It also admits **D = 1** (1 ≡ 1 mod 4, and 1 is squarefree). That is the standard convention in which 1 is the trivial fundamental discriminant, and no quadratic field has it. **No statement here reaches D = 1**: every use is a numeral conjunct `IsFundDisc 5`, `IsFundDisc 8` or `IsFundDisc 12`, with nothing quantified over D. So nothing in this unit is made easier or vacuous by it. |
| `IsUnitPair D x y := x² − Dy² = ±4` | the units (x + y√D)/2 of 𝓞(ℚ(√D)), the coordinate form of (3.9) l. 789 and of η = ½(a + b√5) l. 3076–3077 | V2-GREEN | At D = 5 (D ≡ 1 mod 4), x² − 5y² = ±4 forces x ≡ y (mod 2), so every pair is an element of 𝓞 of norm ±1, and every unit has this form. At D = 8 and D = 12 it forces x even, and gives ℤ[√2] and ℤ[√3] of norm ±1. So it is the full unit group at each D used. It is the half-integer form: the Pell ±1 form would miss φ. |
| `IsFundUnit D u v` | ε_D, the fundamental unit, > 1 by (2.5) l. 372–375; l. 286–287, l. 3045–3046 | V2-GREEN | It is a unit pair with value > 1 that generates every unit pair up to sign (∃ k : ℤ, η = ±ε^k). Such an ε is unique: two of them are powers of each other, and both exceed 1. So it is ε_D, and not "some unit" or "a unit > 1". The proof's "least unit > 1" (Step 3) is equivalent and left proof-side. |

## Per-theorem table

| theorem | printed locus | verdict |
|---|---|---|
| `ra_003_degree` | (1.4) first clause, l. 122–123 | V2-GREEN |
| `ra_003_quadratic_iff` | (1.4) second clause, l. 122–123 | V2-GREEN |
| `ra_009_agree_iff` | Prop 2.2, agreement clause, l. 402–403 | V2-GREEN |
| `ra_009_values` | (2.8), l. 404 | V2-GREEN |
| `ra_009_degrees` | (2.9), l. 405–406 | V2-GREEN |
| `ra_009_halfProd_degree` | "against deg H(m) ≤ 2 throughout", l. 407 | V2-GREEN |
| `ra_009_order_five` | (2.10), l. 408–409 | V2-GREEN |
| `ra_016_trace_field` | (2.18), l. 643 | V2-GREEN |
| `ra_016_degree` | (2.19), l. 645 | V2-GREEN |
| `ra_016_quadratic_iff` | (2.20), l. 647 | V2-GREEN |
| `ra_016_degree_list` | (2.22), l. 678 | V2-GREEN |
| `ra_018_parameters` | Table 2.8, λ_q column | V2-GREEN |
| `ra_018_trace_fields` | Table 2.8, trace field column | V2-GREEN |
| `ra_018_field_discs` | Table 2.8, field disc. column | V2-GREEN |
| `ra_018_traces_disc8` | Table 2.8, G(4) traces | V2-GREEN |
| `ra_018_traces_disc5` | Table 2.8, G(5) traces | V2-GREEN |
| `ra_018_traces_disc12` | Table 2.8, G(6) traces | V2-GREEN |
| `ra_018_fund_units` | Table 2.8, λ_q = ε? column | V2-GREEN |
| `ra_018_norms` | Table 2.8, N(λ_q) entries | V2-GREEN |
| `ra_018_norm_cyclotomic` | (2.23), l. 692–694 | V2-GREEN |
| `ra_095a_lambda5` | (9.2), l. 3010 | V2-GREEN |
| `ra_095a_matrices` | (9.3), l. 3022–3024 | V2-GREEN |
| `ra_095a_one_class` | l. 3026, "one conjugacy class of PSL(2, ℤ)" | V2-GREEN |
| `ra_095a_traces` | l. 3026–3027, "both have trace 3" | V2-GREEN |
| `ra_095a_fixed_points` | (9.4), l. 3029–3030 | V2-GREEN |
| `ra_096_lambda5_fund_unit` | Thm 9.1, (9.5)–(9.6), l. 3037, l. 3045–3047 | V2-GREEN |
| `ra_100_unit_iff` | Prop 9.7, first ⇔, l. 3178–3179 | V2-GREEN |
| `ra_100_phi_iff` | Prop 9.7, second ⇔, l. 3179–3180 | V2-GREEN |
| `ra_100_value_two_prime_pow` | (9.18), first case | V2-GREEN |
| `ra_100_value_other` | (9.18), "otherwise" | V2-GREEN |
| `ra_100_three_groups` | (9.19) and "q = 5 carries the unique unit" | V2-GREEN |
| `ra_100_to_thirty` | the printed lists, l. 3187–3190 | V2-GREEN |
| `ra_101a_quadratic_set` | (9.20), l. 3197 | V2-GREEN |
| `ra_101a_parameters` | table, λ_q row | V2-GREEN |
| `ra_101a_minpolys` | table, minimal polynomial row | V2-GREEN |
| `ra_101a_trace_fields` | table, trace field row | V2-GREEN |
| `ra_101a_field_discs` | table, field discriminant row | V2-GREEN |
| `ra_101a_norms` | table, N(λ_q) = ±Φ_q(−1) row | V2-GREEN |
| `ra_101a_units` | table, "λ_q a unit?" row | V2-GREEN |
| `ra_101a_fund_units` | table, "λ_q = ε?" row | V2-GREEN |
| `ra_101a_squares` | table, "λ_q² ∈ ℚ?" row | V2-GREEN |

41 theorems and 5 definitions, all V2-GREEN.

### Reasons, by leg

**RA-003 (1.4).**
- Domain: q ≥ 3, from (2.1) l. 338 and Thm 2.10 l. 642. (1.4) prints no quantifier of its own.
- The degree is `Module.finrank ℚ ℚ⟮2cos(π/q)⟯` in ℝ.
- ½φ(2q) is stated in ℚ, with φ = `Nat.totient`, the glyph fixed at l. 291–293.
- {4, 5, 6} is exact.
- No hypothesis carries the degree.

**RA-009 Prop 2.2.**
- "Over the range 2 ≤ m ≤ 12 … at no other order" is the ⇔ under `2 ≤ m ≤ 12`.
- (2.8): four equalities of reals.
- (2.9): `List.map` over exactly `[2, …, 12]`. Every printed value is ≥ 1, so `minpoly` cannot be 0, which forces integrality.
- The H clause. The quoted run "against $\deg_{\mathbb Q} H(m) \le 2$ throughout" reads `1`. It is stated over the same m-range as its own sentence (the every-order bound is Prop 2.1, RA-008). The print presupposes that H(m) has a degree, and `IsIntegral ℚ` carries exactly that presupposition — no strengthening.
- (2.10): 1.1755705… is the truncated decimal, so [1.1755705, 1.1755706). γ(5) = 1.17557050458… lies inside.
- The conjunct `fixedGap 5 = 2 sin(π/5)` is definitional, and it is the print's own definitional equality. It hides nothing.

**RA-016 Thm 2.10.**
- (2.18) is one equality of `Subfield ℂ`. The left side is `maximalRealSubfield ℚ⟮ζ⟯` mapped by the inclusion. At the pin (TotallyRealComplex.lean:125) that subfield is {x | ∀ σ : ℚ⟮ζ⟯ →+* ℂ, star(σx) = σx}. For the abelian ℚ(ζ), complex conjugation is central in the Galois group, so this is ℚ(ζ) ∩ ℝ, the paper's "maximal real subfield" (l. 659). The right side is `ℚ⟮(λ_q : ℂ)⟯.toSubfield`.
- The equality holds both inclusions, and the ℚ(λ_q) ⊆ ℚ(ζ) half is a conclusion.
- ζ is any primitive 2q-th root, and all of them generate the same field. The universal is not vacuous (e^{iπ/q}). `hζ` names ζ₂q only.
- (2.19) and (2.20) are as RA-003. (2.22) is over exactly q = 3..12.

**RA-018 Prop 2.11 / Table 2.8 / (2.23).**
- Every column is stated at its own q.
- Field disc. column: `IsFundDisc D ∧ ℚ⟮λ_q⟯ = ℚ⟮√D⟯`. Since D ≠ 1 here, this pins the field discriminant as D.
- Trace column:
  - The traces are taken up to sign (§1.5 l. 280–282), as the positive t ≥ 3. t = 2 is parabolic and is excluded.
  - "Realizing D" is ∃ f, t² − 4 = f²D. For t ≥ 3, t² − 4 is a non-square ≡ 0, 1 (mod 4), so with D fundamental this says exactly that the fundamental discriminant of t² − 4 is D.
  - Each printed (t, f) checks by hand: 32 = 4·8, 1152 = 144·8, 5 = 1·5, 45 = 9·5, 320 = 64·5, 12 = 1·12, 192 = 16·12.
  - Completeness is stated over exactly t ≤ 40, the header's bound. The Pell chains give the next solutions as 198, 47 and 52, all past 40.
  - The SL(2, ℤ)-trace conjunct is "realized on X(1)'s trace line". Every integer is such a trace, so the conjunct is true and is the print's own claim.
- λ_q = ε? column:
  - The coordinates (u, v) are (2, 1) at D = 8, (1, 1) at D = 5 and (4, 1) at D = 12, giving 1 + √2, φ and 2 + √3.
  - "no" means ≠ as reals (√2 against 2.414…, √3 against 3.732…). "yes" means =.
- Norms: the field norm of ℚ(λ_q)/ℚ.
- (2.23): the identity plus the values over exactly q = 3..8. By hand: Φ₃(−1) = 1, Φ₄ = 2, Φ₅ = 1, Φ₆ = 3, Φ₇ = 1, Φ₈ = 2.

**RA-095a §9.1.**
- (9.2): two real equalities, with φ = `Real.goldenRatio` = (1 + √5)/2 (pin GoldenRatio.lean:37).
- (9.3) is stated exactly as printed. T⁻¹ is the ℤ-matrix inverse, and det T = 1 makes it the adjugate (1 −1; 0 1). By hand: (1 −1; 0 1)(2 1; 1 1)(1 1; 0 1) = (1 1; 1 2).
- "Lie in one conjugacy class of PSL(2, ℤ)". The quoted run "lie in one conjugacy class of $\mathrm{PSL}(2,\mathbb Z)$ and both" reads `1`. It is stated as ∃ g ∈ SL(2, ℤ), g⁻¹Ag = B ∨ g⁻¹Ag = −B, which is the brief's convention and exactly conjugacy of the images modulo ±I.
- Traces: +3 for both representatives.
- (9.4): the real root sets of z² − z − 1 and z² + z − 1. These are the Möbius fixed-point equations of the two matrices: (2z+1)/(z+1) = z ⇔ z² − z − 1 = 0, and (z+1)/(z+2) = z ⇔ z² + z − 1 = 0. Since c = 1, ∞ is not fixed. The sets are {φ, −φ⁻¹} and {(−1 ± √5)/2}, as printed.
- The coefficients are written as numerals, not read off a matrix term. This is an equivalent encoding, and the docstring names the matrices.

**RA-096 Thm 9.1.**
- (9.5) is λ₅ = ε₅, stated as IsFundDisc 5 (the print's index, l. 3041) ∧ ∃ u v, IsFundUnit 5 u v ∧ 2cos(π/5) = (u + v√5)/2 ∧ N = −1.
- By the uniqueness above this is the identity, not "λ₅ is some unit".
- (9.6) is the field norm of ℚ(ε₅)/ℚ.
- The theorem has no hypothesis. Minimality and fundamentality are conclusions.

**RA-100 Prop 9.7.**
- Domain: q ≥ 3, from (9.1).
- "λ_q is a unit" is stated as `IsIntegral ℤ λ ∧ IsIntegral ℤ λ⁻¹`. This is a unit of 𝓞(ℚ(λ_q)), since λ⁻¹ ∈ ℚ(λ_q). λ_q ≠ 0 at q ≥ 3.
- Φ_q(−1) is taken over ℤ. "2p^k with p prime, k ≥ 1" is as printed.
- (9.18) has two cases, each carrying only its printed case condition.
- (9.19) is stated at 4, 5, 6.
- The printed lists:
  - The quoted run "Over the same range the even" reads `1`.
  - They are stated over exactly 3 ≤ q ≤ 30. By hand: 2p^k ≤ 30 gives q ∈ {4, 6, 8, 10, 14, 16, 18, 22, 26}, and the remaining even q are {12, 20, 24, 28, 30}.

**RA-101a §9.4.**
- (9.20) is the `Set ℕ` equality over q ≥ 3.
- Rows λ_q, minimal polynomial (mathlib's monic `minpoly`), trace field and field discriminant (Fd, as RA-018).
- N = ±Φ_q(−1): the printed ± is stated as a disjunction. Φ₄(−1) = 2, Φ₅(−1) = 1, Φ₆(−1) = 3, against −2, −1, −3.
- Unit row: as RA-100. λ_q = ε? row: as RA-018.
- λ_q² row: λ₄² = 2 and λ₆² = 3; λ₅² = φ + 1 and is irrational.
- The kΓ, arithmeticity and commensurability rows (l. 3214–3216) are not stated here. They belong to other legs and are named in the spec's §6.

**The trap (no statement assumes its own hard step).** These are the only hypotheses anywhere in the unit:
- the domains `3 ≤ q` and `2 ≤ m ≤ 12`;
- `hζ : IsPrimitiveRoot ζ (2 * q)`, which names ζ₂q;
- (9.18)'s printed case conditions (`hp`, `hk`, `hqpk` / `h`).

None of them carries a degree, a field identification, a norm, a value, or unit-ness.

## Drifts
None.

## Signature
- Recomputed `shasum -a 256 lean-papers/RootAtlas/Cyclotomic/Challenge.lean` at 2026-11-23T12:02:55Z: `8024a0823ca870c18a04ed982191561cbbcb27261d26db925dae96a164761ffe`.
- This equals `statement_sha256_draft:` in `formalization.yaml`.
- Two lines were appended after it:

```
statement_sha256: "8024a0823ca870c18a04ed982191561cbbcb27261d26db925dae96a164761ffe"
v2_signed: "2026-11-23T12:02:55Z"
```

That digest is the freeze.

## Scan
(The scan output is pasted in the return to the coordinator, run after this file's last write.)

## Files written
- `lean-papers/specs/_V2-RA-Cyclotomic.md` (this file)
- `lean-papers/specs/RA-003.md`, `RA-009.md`, `RA-016.md`, `RA-018.md`, `RA-095a.md`, `RA-096.md`, `RA-100.md`, `RA-101a.md` — one `V2: V2-GREEN 2026-11-23T12:02:55Z — …` line appended after the last line of each
- `lean-papers/RootAtlas/Cyclotomic/formalization.yaml` — the two signature lines
- Scratch: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Cyclotomic/scratch/V2/` (`notes.md`, `challenge_stmts.txt`, `spec_sec5.txt`, `spec_stmts.txt`)
