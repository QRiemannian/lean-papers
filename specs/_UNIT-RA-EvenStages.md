# Unit RootAtlas.EvenStages — seat M summary

- Seat: M (statement author), Opus, effort high, a leaf; brief `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/EvenStages/SEAT-M.md` (sha256 `94324021f010df85dadd10eb0d7c7dd62498e01745a8e976a345849db98e8702`, prefix `94324021f010df85` equal to the dispatcher's, checked at seat start).
- Authority: `Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (3,993 lines), read 2026-11-23T12:21:41Z; served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`, read 2026-11-23T12:21:41Z — both equal to the brief's. Pages by `pdftotext -layout` (form-feed count), scratch `served.txt`.
- Mathlib pin `db584cd6d46c92f209a44c0f1c829460d327499d`, Lean `v4.33.0`. Every name through `tools/ledger_names.py` (three runs: 12:26:15Z, 12:34:23Z, 12:43:12Z; outputs `…/units/EvenStages/scratch/M/ledger-1.out`, `ledger-2.out`, `ledger-3.out`).
- No git, no web, nothing written under `lean-papers/RootAtlas/`. One scratch probe (below). Every clock from `date -u`.
- Summary clock: 2026-11-23T12:44:58Z

## Legs: 8 legs → 14 spec files; 2 legs split; 0 stopped

| leg | spec | outcome | theorems | grade · route · beyond |
|---|---|---|---|---|
| RA-043 → **RA-043a** | `RA-043a.md` | SPEC-DRAFT — (5.1): ℓ = 2 arcosh(\|t\|/2) strictly increasing on 2 < \|s\| < \|t\|; *the two determine each other*: s > 2 is the systolic trace iff ℓ(s) is the least hyperbolic length. Carries the unit's **definitions block**. | `ra_043a_length_strictMono`, `ra_043a_systole_determines` | A-local [Hk, Len] · printed · false |
| RA-043 → **RA-043b** | `RA-043b.md` | SPEC-DRAFT — (5.3) at every squarefree p ≥ 1 (*for a floor*, §3.1): Θ(Γ0(p)) ⊆ ℤ, Θ(w_pΓ0(p)) ⊆ √p·ℤ; Rem 5.1's formal content (whole-group ∀) | `ra_043b_fricke_grading` | A-local [Hk] · printed · false |
| RA-043 → **RA-043c** | `RA-043c.md` | SPEC-DRAFT — (5.4): Θ(G(4)) ⊆ ℤ ∪ √2ℤ, Θ(G(6)) ⊆ ℤ ∪ √3ℤ | `ra_043c_even_stage_traces` | A-local [Hk] · **other** (departure from the table's P, stated) · false |
| RA-046 | `RA-046.md` | SPEC-DRAFT — Thm 5.3: systolic traces 2√2 = 2λ₄, 2√3 = 2λ₆; R²S ∈ G(q) ∩ Type II realizes them; systole of G(4) = 2 ln(1+√2) with `IsFundUnit 8 2 1`, (2 + √8)/2 = 1 + √2 (Reg ℚ(√2)); Rem 5.4's margins (5.14) and 0 < 4 − 2√3 < 4 − 2√2 | `ra_046_systolic_traces`, `ra_046_attained_R2S`, `ra_046_systole_G4`, `ra_046_rem54_margins` | A-local [Hk, Len] · other · false |
| RA-086a | `RA-086a.md` | SPEC-DRAFT — (8.2) at the four stages q ∈ {3,4,5,6}: Θ(G(q)) ⊆ ℤ[λ_q] (`Algebra.adjoin ℤ {λ_q}`), every trace `IsIntegral ℤ`; ℤ[λ_q] = ℤ, ℤ[√2], ℤ[φ], ℤ[√3]; the ring countable, the interval (8.3) of cardinality 𝔠 | `ra_086a_ambient_ring`, `ra_086a_ring_values`, `ra_086a_two_ambient_objects` | A-local [Hk] · printed · false |
| RA-086b | `RA-086b.md` | SPEC-DRAFT — (8.4) at q = 3, 4, 6: {t ∈ Θ : \|t\| < 2} = {2cos(kπ/m) : m ∈ {2,q}, 1 ≤ k < m} = {0} ∪ {2cos(kπ/q)}; evaluations {0,±1}, {0,±√2}, {0,±1,±√3} | `ra_086b_elliptic_set`, `ra_086b_evaluations` | A-local [Hk] · **other** (departure from P, stated: the print's only argument is the signature, RA-086d's) · false |
| RA-088 | `RA-088.md` | SPEC-DRAFT — every g ∈ G(4) of exactly one Type; Type products I·I, I·II, II·II and the grading's II·I; Thm 8.2 Θ(G(4)) = 2ℤ ∪ √2ℤ | `ra_088_exactly_one_type`, `ra_088_type_products`, `ra_088_trace_set` | A-local [Hk] · other · false |
| RA-089 → **RA-089a** | `RA-089a.md` | SPEC-DRAFT — Prop 8.3: (8.15) for every M; (8.16)–(8.17) identically in a,b,c,d with det of (8.17) = 2ad − bc; Type I lands in Γ0(2), Type II in w₂Γ0(2); Type I traces ∈ ℚ, Type II traces ∈ ℚ·√2 | `ra_089a_conj_formula`, `ra_089a_conj_types`, `ra_089a_lands_in`, `ra_089a_coset_traces` | A-local [Hk] · printed · false |
| RA-089 → **RA-089b** | `RA-089b.md` | SPEC-DRAFT — Rem 8.4: (8.19) 2ℤ ∩ √2ℤ = {0}; tr g ≠ 0 ⟹ (Type I ↔ tr ∈ 2ℤ) ∧ (Type II ↔ tr ∈ √2ℤ); 0 realized by S (Type II) and by an element with matrix [[1, √2], [−√2, −1]] (Type I) | `ra_089b_meet`, `ra_089b_grading_away_from_zero`, `ra_089b_zero_in_both` | A-local [Hk] · printed · false |
| RA-089 → **RA-089c** | `RA-089c.md` | SPEC-DRAFT — Cor 8.5 (i) elliptic {0, ±√2}; torsion SL order 4 or 8 (PSL 2 or 4); (ii) \|t\| = 2 only in Type I, √2m ≠ 2; (iii) no trace in (√2, 2), (2, 2√2), widths (8.21); (iv) square roots ±: \|tr h\| = 2cosh(ℓ/4) = 2.197368227…, in (2, 2√2); primitive (no h ∈ G(4), n ≥ 2, hⁿ = ±g) | `ra_089c_elliptic`, `ra_089c_torsion`, `ra_089c_parabolic`, `ra_089c_margins`, `ra_089c_primitive` | A-local [Hk, Len] · printed · false |
| RA-089 → **RA-089d** | `RA-089d.md` | SPEC-DRAFT — Rem 8.6's formal content: λ₄² = 2 and tr((TST)²) ∈ ℤ at q = 4; the rest of the remark is meta / interpretive (§6 there) | `ra_089d_single_trace` | A-local [Hk] · printed · false |
| RA-089 → **RA-089e** | `RA-089e.md` | SPEC-DRAFT — Cor 8.7 (8.23): ℤ[√2] ∖ Θ(G(4)) = mixed ∪ odd; the paragraph after: the Type I parity law; Γ0(3) realizes traces 1 and 5 | `ra_089e_gaps`, `ra_089e_parity_law`, `ra_089e_gamma0_three_odd` | A-local [Hk] · printed · false |
| RA-N1 | `RA-N1.md` | SPEC-DRAFT — §8.4 (unnumbered, RC-01): Θ(G(6)) = {t ∈ ℤ : 3 ∤ t} ∪ √3ℤ; ℤ[√3] ∖ Θ(G(6)) = mixed ∪ {n ≠ 0, 3 ∣ n} | `ra_n1_trace_set`, `ra_n1_gaps` | A-local [Hk] · other · false |
| RA-N4 | `RA-N4.md` | SPEC-DRAFT — §1.2 l. 102–103: no mixed traces at G(4), G(6); §1.3 l. 219–221: Θ(G(6)) restated | `ra_n4_no_mixed_traces`, `ra_n4_g6_realized_set` | A-local [Hk] · printed · false |

**Splits (for V₁).** RA-043 → a · b · c: three independent statements on its lines — (5.1) with the systole definitions (analysis), (5.3) (integer matrices, every floor), (5.4) (the Hecke groups) — and the split lets (5.4) carry its own route mark (other) while (5.1)/(5.3) stay printed. RA-089 → a · b · c · d · e, one per numbered item (Prop 8.3, Rem 8.4, Cor 8.5, Rem 8.6, Cor 8.7 with the paragraph after it). No existing RA-086 suffix reused. **CC-CANDIDATE: none** — no printed statement of the eight legs was found false or vacuous. 36 theorems in all.

## Every definition the Challenge introduces (one list; Lean text in `RA-043a.md` §3; loci in `B1-PUB.md`)
1. `heckeLambda (q : ℕ) : ℝ := 2 * Real.cos (Real.pi / q)` — λ_q, (5.2) l. 1415; (8.2) l. 2620.
2. `heckeS : Matrix.SpecialLinearGroup (Fin 2) ℝ := ⟨!![0, -1; 1, 0], _⟩` — S, (5.2) l. 1413.
3. `heckeT (q : ℕ) : Matrix.SpecialLinearGroup (Fin 2) ℝ := ⟨!![1, heckeLambda q; 0, 1], _⟩` — T, (5.2) l. 1414.
4. `heckeGroup (q : ℕ) : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℝ) := Subgroup.closure {heckeS, heckeT q}` — G(q), (5.2) l. 1411 (*the Hecke group generated by*).
5. `heckeR (q : ℕ) := heckeT q * heckeS` — R = TS, Thm 5.3 l. 1482.
6. `realizedTraceSet (G) : Set ℝ := {t | ∃ g ∈ G, tr g = t ∨ tr g = −t}` — Θ up to sign, §5.1 l. 1404–1405; (8.1) l. 2614–2619.
7. `transLength (t : ℝ) : ℝ := 2 * Real.arcosh (|t| / 2)` — ℓ, (5.1) l. 1399.
8. `IsSystolicTrace (G) (s : ℝ) : Prop := IsLeast {t | 2 < t ∧ t ∈ realizedTraceSet G} s` — l. 1401–1402.
9. `IsSystole (G) (L : ℝ) : Prop := ∃ s, IsSystolicTrace G s ∧ L = transLength s` — l. 1402–1403 (*the corresponding length*).
10. `frickeW (p : ℕ) : Matrix (Fin 2) (Fin 2) ℝ := (Real.sqrt p)⁻¹ • !![0, -1; (p : ℝ), 0]` — w_p, (3.1) l. 729; w₂ at (8.18) l. 2753.
11. `typeI (n : ℕ) : Set (Matrix (Fin 2) (Fin 2) ℝ)` — [[a, b√n], [c√n, d]], ad − n·bc = 1: (8.7) l. 2686–2687 at n = 2; the √3 analogue at n = 3 (conjugate of Γ0(3) by diag(1, √3), as (8.15)–(8.16)).
12. `typeII (n : ℕ) : Set (Matrix (Fin 2) (Fin 2) ℝ)` — [[a√n, b], [c, d√n]], n·ad − bc = 1: (8.8) l. 2689–2690 at n = 2; at n = 3 the conjugate of (3.20) l. 872–873.
13. `IsUnitPair (D : ℕ) (x y : ℤ) : Prop` — restated byte for byte from `specs/RA-022.md` §3 (no import); ε_D, §1.5 l. 286–287.
14. `IsFundUnit (D : ℕ) (u v : ℤ) : Prop` — restated byte for byte from `specs/RA-022.md` §3; Reg = ln ε_D (used for *2 Reg ℚ(√2)*, (5.9) l. 1484).

None assumes G(4) = Γ0(2)⁺, G(6) = Γ0(3)⁺, or that a Type-shaped matrix lies in G(q): the Types are shapes of real matrices, and every containment between G(q) and a Type is a theorem (RA-088) or a proof step, never a definition. No definition of *trace gap* (the legs write the set difference, as (8.23) does), none of *systolic trace* beyond 8–9, none of g = diag(1, √2) (inline).

One FOUND line with its namespace: `Subgroup.closure	FOUND Subgroup Mathlib/Algebra/Group/Subgroup/Lattice.lean:329`.

## Mathlib names not found at the pin
- `Set.Ioi` — NOT FOUND: generated by `@[to_dual …]` on `def Iio` (`Mathlib/Order/Interval/Set/Defs.lean:36–37`; `Set.Iio` FOUND :37). Used (RA-086a).
- `Int.cast` — NOT FOUND in the Mathlib index: core Lean, `protected def Int.cast` at the toolchain's `src/lean/Init/Data/Int/Basic.lean:458` (`v4.33.0`). Used (RA-043b, RA-043c, RA-086a).
- `Rat.cast` — NOT FOUND in the Mathlib index: Batteries, `protected def Rat.cast` at `.lake/packages/batteries/Batteries/Classes/RatCast.lean:19`. Used through the ℚ → ℝ coercion (RA-089a).
- `abs` — AMBIGUOUS 28 sites (`--sites`): the root `abs` (notation `|a|`) is generated by `@[to_additive]` on `def mabs` at `Mathlib/Algebra/Order/Group/Unbundled/Abs.lean:38–39`. Used throughout.
- `Real.sqrt_two_mul_self` — NOT FOUND (a guess); not used (`Real.mul_self_sqrt`, `Real.sq_sqrt` exist at `Mathlib/Analysis/Real/Sqrt.lean:149, 178`).
- No leg is marked NEEDS-DEVELOPMENT. Development the proofs will need (light, in-unit): the Type-containment induction at √2 and √3 (`Subgroup.closure_induction`, 2×2 products); the words T^aST^bS (trace 2ab − 2 at q = 4, 3ab − 2 at q = 6) and T^mS (m√2, m√3); ℤ[√n] = {a + b√n} (`Algebra.adjoin_singleton_eq_range_aeval`); the power–trace relation for (iv) of Cor 8.5 (Chebyshev or Cayley–Hamilton); the finite-order classification for (i)'s torsion; `IsFundUnit 8 2 1` (the Pell-type minimality at discriminant 8).

## Declarations each leg targets (full verdict lines in each spec §4)
- RA-043a: `Matrix.SpecialLinearGroup`, `Subgroup.closure`, `Matrix.trace`, `Matrix.of`, `Matrix.det_fin_two` / `Matrix.det_fin_two_of` (FOUND :807 / :814), `Real.arcosh`, `Real.strictMonoOn_arcosh` (P35), `Real.arcosh_lt_arcosh`, `Real.cosh_arcosh`, `Real.cos`, `Real.pi`, `Real.sqrt`, `IsLeast`, `Set.image`.
- RA-043b: `CongruenceSubgroup.Gamma0`, `Subgroup.map`, `Matrix.SpecialLinearGroup.map`, `Int.castRingHom`, `Squarefree`, `Matrix.trace`, `Matrix.trace_fin_two`, `Matrix.mul_fin_two`, `Real.sqrt`, `Set.range`, `Int.cast`.
- RA-043c: `Subgroup.closure`, `Subgroup.closure_induction` (Appx P), `Matrix.trace`, `Real.cos_pi_div_four`, `Real.cos_pi_div_six`, `Matrix.SpecialLinearGroup.coe_mul`, `Real.sqrt`, `Set.range`, `Int.cast`.
- RA-046: `Real.arcosh` (P13), `Real.log`, `Real.cosh_arcosh`, `Real.cos_pi_div_four`, `Real.cos_pi_div_six`, `Subgroup.closure_induction`, `Matrix.SpecialLinearGroup.coe_mul`, `Matrix.SpecialLinearGroup.coe_pow`, `IsLeast`; `NumberField.Units.regulator` named as the neighbour, not used.
- RA-086a: `Algebra.adjoin`, `Subalgebra`, `IsIntegral`, `Algebra.adjoin_singleton_eq_range_aeval`, `Real.goldenRatio`, `Real.cos_pi_div_three` / `_four` / `_five` / `_six`, `Set.Countable`, `Cardinal.mk`, `Cardinal.continuum`, `Cardinal.mk_real`, `Subgroup.closure_induction`, `Set.Ioo`, `Set.Ioi`.
- RA-086b: `Real.cos`, `Real.pi`, `Real.cos_pi_div_two` / `_three` / `_four` / `_six`, `Matrix.SpecialLinearGroup.coe_pow`, `Subgroup.closure_induction`.
- RA-088: `Subgroup.closure`, `Subgroup.closure_induction`, `Matrix.mul_fin_two`, `Matrix.trace_fin_two`, `Matrix.det_fin_two`, `Real.cos_pi_div_four`, `Matrix.SpecialLinearGroup.coe_mul`, `irrational_sqrt_two`.
- RA-089a: `Matrix.inv`, `Matrix.inv_def`, `Matrix.det`, `Matrix.det_fin_two`, `Matrix.mul_fin_two`, `Matrix.trace_fin_two`, `Matrix.map`, `CongruenceSubgroup.Gamma0`, `Matrix.diagonal`, `Rat.cast`.
- RA-089b: `irrational_sqrt_two`, `Irrational`, `Matrix.trace_fin_two`, `Subgroup.subset_closure`, `Subgroup.zpow_mem`, `Matrix.SpecialLinearGroup.coe_inv`.
- RA-089c: `orderOf`, `IsOfFinOrder`, `Real.cosh`, `Real.cosh_sq`, `Real.cosh_arcosh`, `Real.arcosh`, `Set.Ioo`, `Matrix.SpecialLinearGroup.coe_pow`, `Polynomial.Chebyshev.T` (proof aid), `irrational_sqrt_two`.
- RA-089d: `Real.cos_pi_div_four`, `Matrix.SpecialLinearGroup.coe_mul`, `Matrix.SpecialLinearGroup.coe_pow`, `Matrix.mul_fin_two`, `Matrix.trace_fin_two`.
- RA-089e: `Algebra.adjoin`, `Algebra.adjoin_singleton_eq_range_aeval`, `Polynomial.aeval`, `CongruenceSubgroup.Gamma0`, `irrational_sqrt_two`, `Int.emod_two_eq_zero_or_one`.
- RA-N1: `Subgroup.closure`, `Subgroup.closure_induction`, `Real.cos_pi_div_six`, `Algebra.adjoin`, `Algebra.adjoin_singleton_eq_range_aeval`, `Matrix.mul_fin_two`, `Matrix.trace_fin_two`.
- RA-N4: `Subgroup.closure`, `Matrix.trace`, `Real.sqrt`, `irrational_sqrt_two`, `Irrational`.

## Routes
printed: RA-043a, RA-043b, RA-086a, RA-089a–e, RA-N4. **other:** RA-046, RA-088, RA-N1 (the brief's three: the printed proofs lean on G(4) = Γ0(2)⁺ / G(6) = Γ0(3)⁺, Thm 4.5; the lane's route is the Type-model containment plus explicit words, F20 / RC-13), and two departures from the table's P, each stated in its header as the brief asks: **RA-043c** ((5.4) — the print reaches it from (5.3) through §4's identification; with G(q) = ⟨S, T⟩ it is provable in-unit only by the Type containment) and **RA-086b** ((8.4) at q = 3, 4, 6 — the print's only argument is the signature, which is RA-086d's HELD territory; in-unit the proof goes through the closed forms and the powers of R = TS).

## The probe (one run; no second needed)
`…/units/EvenStages/scratch/M/probe.lean` = `import Mathlib`, `namespace RootAtlas.EvenStages`, then every ```lean block of the 14 specs in order (the definitions block first), assembled by script from the spec files — the specs' §5 text is the probe's text byte for byte. `bash tools/waitlean.sh` waited 12:42:45Z → 12:43:00Z (one sibling lean/lake pair), then `/usr/bin/time -l lake env lean probe.lean`: **exit 0; first error: none** (the only diagnostics are 36 × `declaration uses 'sorry'`, one per theorem, 36 theorems); **peak memory 5,702,909,952 bytes maximum resident set size** (3.61 s real). Output `probe-1.out`, `probe-1.time`.
Exact-arithmetic sanity checks of the witnesses (sympy, `scratch/M/checks.py` → `checks.out`): R²S = [[−√2, −1], [−1, −√2]] (q = 4) and [[−√3, −2], [−1, −√3]] (q = 6), Type II, traces −2√2, −2√3; λ₄ = √2, λ₆ = √3; tr(T^aST^bS) = 2ab − 2 / 3ab − 2; tr(T^mS) = m√2 / m√3; (TST)² = [[3, 2√2], [2√2, 3]], trace 6; (T⁻¹S)² = [[1, √2], [−√2, −1]]; (8.17) and its determinant 2ad − bc; Γ0(3) ∋ [[2, 1], [−3, −1]] (trace 1), [[1, 1], [3, 4]] (trace 5). Decimals at 40 digits (mpmath): 4 − 2√2 = 1.17157287525…, 2 − √2 = 0.58578643762…, 2√2 − 2 = 0.82842712474…, 2cosh(ℓ/4) = 2.19736822693… — each holds under the rounding disjunct of §1.5's convention, none under truncation.

Decimals file: `scratch/M/numeric.out`.

## Line check (the brief's command, every spec, run after the last edit)
RA-043a · RA-043b · RA-043c · RA-046 · RA-086a · RA-086b · RA-088 · RA-089a · RA-089b · RA-089c · RA-089d · RA-089e · RA-N1 · RA-N4: each `0 Lean line(s) over 100 code points`.

## The one thing V₁ should look hardest at, per leg
- **RA-043a:** the literal definition of *systole* (ℓ of the systolic trace) with *the two determine each other* as the iff with the least hyperbolic length; and the omission of l. 1407–1409 (horocycles on the quotient surface — no object of the unit), named in §6.
- **RA-043b:** the domain *for a floor* = every squarefree p ≥ 1 (§3.1 l. 726, 738–739); and the observation (not a stop) that the *⊔* of l. 1419 is not disjoint at p = 1, w₁ = S ∈ Γ0(1) — kin of RC-02, a candidate for the correction track's attention.
- **RA-043c:** the route departure (other, not P) and that the statement keeps λ_q = 2cos(π/q) rather than writing √2, √3.
- **RA-046:** *attained on the odd coset, at the class of R²S* read existentially as R²S ∈ G(q) ∩ Type II realizing the minimum (Type II at √3 for G(6) — the F20 reading); and *Reg ℚ(√2)* carried as `IsFundUnit 8 2 1` (the lane's reading of Reg). Rem 5.4: the decimal (5.14) as the §1.5 disjunction (rounding holds); the interpretive sentence not claimed (RC-08).
- **RA-086a:** *the stages G(q) of §1* read as q ∈ {3,4,5,6} (Table 1.1, *The four stages*), not every q ≥ 3 as the dispatcher's column says; and the *countable* / *continuum* clauses specced (cardinality of the union (−2, 2) ∪ {|t| = 2} ∪ (2, ∞)).
- **RA-086b:** that claim (i) — the elliptic realized set equals the (8.4) set at q = 3, 4, 6 — is RA-086b's and not RA-086d's (the latter is the *signature determines it, every q* clause, held).
- **RA-088:** the fourth product II·I = II added under *a ℤ/2 grading*; and that *G(4) is presented by its exact matrix model* is specced as containment + exclusivity only (the converse, used by Step 3, is the trap).
- **RA-089a:** g⁻¹ as mathlib's matrix inverse; *lands in* as ∃ γ ∈ Γ0(2) (not onto); *rational* and *√2-proportional* with ℚ coefficients (the print's words), not ℤ.
- **RA-089b:** the reading of *the coset grading … holds away from t = 0* as the two iff's for g ∈ G(4) with tr g ≠ 0; the Type I witness's membership in G(4) is stated (∃ g ∈ G(4) with that matrix), to be proved by the word (T⁻¹S)².
- **RA-089c:** (iv) *primitive* held to the paper's definition (l. 3338, all proper powers, n ≥ 2) though the printed argument treats square roots only; the square-root trace clause quantifies over h ∈ SL(2,ℝ) (the print's *would have trace* is a trace computation); the torsion clause's PSL → SL translation (orders 2, 4 ↦ `orderOf` 4, 8 away from ±1).
- **RA-089d:** that Rem 8.6's formal content is only λ₄² = 2 and tr((TST)²) ∈ ℤ; everything else (non-entailment, *only known route*) is meta and in §6.
- **RA-089e:** ℤ[√2] as `Algebra.adjoin ℤ {√2}` (not the explicit {a + b√2}); the paragraph after the proof contributing two theorems (parity law; Γ0(3) traces 1 and 5).
- **RA-N1:** the gap clause's *non-zero rational integers divisible by 3* as {n ∈ ℤ : n ≠ 0, 3 ∣ n}; the unnumbered statement cited by line (RC-01).
- **RA-N4:** *mixed traces* read with integer coefficients (the paper's *mixed elements*), and the G(6) clause restated as its own theorem identical to `ra_n1_trace_set`.

## Scan
The brief's self-scan command (its § *The scan line*: the lane's forbidden scan word and the four retired names), run on the 14 specs and this summary after the last edit: every file reads `0`, exit 1 (a clean scan). Output pasted in the return.

## Files written
- `lean-papers/specs/RA-043a.md`, `RA-043b.md`, `RA-043c.md`, `RA-046.md`, `RA-086a.md`, `RA-086b.md`, `RA-088.md`, `RA-089a.md`, `RA-089b.md`, `RA-089c.md`, `RA-089d.md`, `RA-089e.md`, `RA-N1.md`, `RA-N4.md`, `_UNIT-RA-EvenStages.md`.
- Scratch (`Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/EvenStages/scratch/M/`): `probe.lean`, `probe-1.out`, `probe-1.time`, `waits.log`, `ledger-1.out`, `ledger-2.out`, `ledger-3.out`, `served.txt`, `checks.py`, `checks.out`, `numeric.out`.

*The spec says what the paper says, and only that — we carry the unit together; let's cook.*
