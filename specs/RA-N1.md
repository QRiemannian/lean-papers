# RA-N1 — §8.4, the realized set of G(6) (unnumbered statement): Θ(G(6)) = {t ∈ ℤ : 3 ∤ t} ∪ √3·ℤ up to sign, every value realized; the trace gaps in ℤ[√3] are the mixed elements and the non-zero integers divisible by 3

## 1 · Header
- leg: RA-N1
- unit: RootAtlas.EvenStages (namespace `RootAtlas.EvenStages`)
- paper: The Root Atlas of the Modular Neighborhood
- source_sha256: `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (read 2026-11-23T12:21:41Z, `shasum -a 256`; equal to the brief's)
- pdf_sha256: `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (read 2026-11-23T12:21:41Z; equal to the brief's)
- locus: §8.4, the unnumbered statement *The realized set of G(6)* and its unnumbered display; `B1-PUB.md` l. 2828–2852 (lead l. 2828–2829; statement l. 2831–2835, display l. 2832; proof l. 2837–2848, display l. 2845; *Verification* l. 2850–2852); served pdf physical page 68. The statement and its two displays carry no number (candidate **RC-01**: §1.5 l. 300–302 says every display is numbered); they are cited by line here, and no statement changes. Leaned on outside the range: (8.2) l. 2622 (ambient trace ring); (5.2) l. 1411–1415; (8.1) l. 2614–2619 (Θ up to sign); (8.3) and the *trace gap* coinage l. 2631–2632.
- grade: A-local [Hk]
- beyond: false
- route: other — the printed proof opens *By Theorem 4.5, G(6) = Γ0(3)⁺ = Γ0(3) ⊔ w₃Γ0(3)* (l. 2837), the identification outside the unit. The lane proves the printed statement by the containment of G(6) in its Type model at √3 — every element of ⟨S, T_{√3}⟩ is [[a, b√3], [c√3, d]] with ad − 3bc = 1 (so a ≡ d ≢ 0 mod 3 and 3 ∤ a + d) or [[a√3, b], [c, d√3]] with 3ad − bc = 1 (trace (a + d)√3) — and the explicit words T^aST^bS (trace 3ab − 2, every integer ≡ 1 mod 3, hence every integer prime to 3 up to sign) and T^mS (trace m√3): design row Part 2 l. 227; second head F20; candidate **RC-13**. No statement or definition assumes G(6) = Γ0(3)⁺ or that every Type-shaped matrix lies in G(6).
- spec_clock: 2026-11-23T12:41:27Z

## 2 · Printed statement, verbatim
l. 2828–2835:

> What takes the place of the parity law at $G(6)$ is a congruence modulo $3$, and with it the
> realized set of $G(6)$ is known exactly.
>
> > **The realized set of $G(6)$.** *Up to sign,*
> > $$\Theta\bigl(G(6)\bigr) \;=\; \{\,t \in \mathbb Z \;:\; 3 \nmid t\,\} \;\cup\; \sqrt 3\cdot\mathbb Z,$$
> > *and every value of the right-hand side is realized. In the ambient trace ring
> > $\mathbb Z[\sqrt 3]$ the trace gaps of $G(6)$ are therefore exactly the mixed elements and the
> > non-zero rational integers divisible by $3$.*

## 3 · Formal reading
- **Sign convention, explicitly.** G(6) = `heckeGroup 6` ⊂ SL(2,ℝ) (`Matrix.SpecialLinearGroup (Fin 2) ℝ`), the full preimage of the paper's PSL group; −1 = S² ∈ G(6). Θ up to sign is `realizedTraceSet` (`RA-043a.md` §3). *Up to sign, Θ(G(6)) = …* is the set equality in ℝ; the right side ({t ∈ ℤ : 3 ∤ t} ∪ √3ℤ) is closed under negation, so the PSL and SL readings agree. *every value of the right-hand side is realized* is the ⊇ half.
- **{t ∈ ℤ : 3 ∤ t}** = {(n : ℝ) : n ∈ ℤ, ¬ 3 ∣ n}; **√3·ℤ** = {√3 k : k ∈ ℤ}.
- **"In the ambient trace ring ℤ[√3] the trace gaps of G(6) are therefore exactly the mixed elements and the non-zero rational integers divisible by 3"**: with ℤ[√3] = `Algebra.adjoin ℤ {√3}` (= ℤ[λ₆], RA-086a) and *trace gap* = an element of the ring not in Θ (l. 2631–2632): ℤ[√3] ∖ Θ(G(6)) = {a + b√3 : a, b ∈ ℤ, a ≠ 0, b ≠ 0} ∪ {(n : ℝ) : n ∈ ℤ, n ≠ 0, 3 ∣ n}. (*the mixed elements* is read as for G(4), (8.23): ab ≠ 0.)
- **The lead sentence** (l. 2828–2829) is a reading (*What takes the place of the parity law … is a congruence modulo 3*); its formal residue — the realized integers are those prime to 3 — is the statement itself.
- **mathlib objects used:** `Matrix.SpecialLinearGroup`, `Subgroup.closure`, `Matrix.trace`, `Real.sqrt`, `Algebra.adjoin`, `Subalgebra`, `Int.cast`, `Dvd` on ℤ.

### Definitions the Challenge introduces for this leg
None new. Uses `heckeLambda`, `heckeS`, `heckeT`, `heckeGroup`, `realizedTraceSet` (`RA-043a.md` §3); the proof may use `typeI 3`, `typeII 3` (same block).

## 4 · Target mathlib declarations (pin `db584cd6d46c92f209a44c0f1c829460d327499d`, Lean `v4.33.0`)
Classifier of record, `tools/ledger_names.py`, runs 2026-11-23T12:26:15Z and 12:34:23Z (`…/scratch/M/ledger-1.out`, `ledger-2.out`):
```
Subgroup.closure	FOUND Subgroup Mathlib/Algebra/Group/Subgroup/Lattice.lean:329
Subgroup.closure_induction	FOUND Subgroup Mathlib/Algebra/Group/Subgroup/Lattice.lean:375
Real.cos_pi_div_six	FOUND Real Mathlib/Analysis/SpecialFunctions/Trigonometric/Basic.lean:788
Algebra.adjoin	FOUND Algebra Mathlib/Algebra/Algebra/Subalgebra/Lattice.lean:32
Algebra.adjoin_singleton_eq_range_aeval	FOUND Algebra Mathlib/RingTheory/Adjoin/Polynomial/Basic.lean:52
Matrix.mul_fin_two	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Notation.lean:479
Matrix.trace_fin_two	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Trace.lean:220
```

## 5 · Intended Lean statement
**Prose.** Up to sign, the realized traces of G(6) are exactly the integers not divisible by 3 and the integer multiples of √3. The elements of ℤ[√3] that are not realized are exactly the a + b√3 with a, b non-zero integers and the non-zero integers divisible by 3.

```lean
/-- RA-N1 — §8.4, l. 2832 (unnumbered; RC-01): up to sign, Θ(G(6)) = {t ∈ ℤ : 3 ∤ t} ∪ √3·ℤ,
every value realized. -/
theorem ra_n1_trace_set :
    realizedTraceSet (heckeGroup 6) =
      {t : ℝ | ∃ n : ℤ, ¬ (3 : ℤ) ∣ n ∧ t = n} ∪ {t : ℝ | ∃ k : ℤ, t = Real.sqrt 3 * k} := by
  sorry

/-- RA-N1 — §8.4, l. 2833–2835: the trace gaps of G(6) in ℤ[√3] are the mixed elements and the
non-zero integers divisible by 3. -/
theorem ra_n1_gaps :
    ((Algebra.adjoin ℤ {Real.sqrt 3} : Subalgebra ℤ ℝ) : Set ℝ) \ realizedTraceSet (heckeGroup 6) =
      {x : ℝ | ∃ a b : ℤ, a ≠ 0 ∧ b ≠ 0 ∧ x = a + b * Real.sqrt 3} ∪
        {x : ℝ | ∃ n : ℤ, n ≠ 0 ∧ (3 : ℤ) ∣ n ∧ x = n} := by
  sorry
```
Hypotheses: none. Line check: `0 Lean line(s) over 100 code points` (pasted in the unit summary).

## 6 · What the leg does not claim
- Not *By Theorem 4.5, G(6) = Γ0(3)⁺ = Γ0(3) ⊔ w₃Γ0(3)* (l. 2837), nor the proof's coset-by-coset reading, Lemma 5.2(a)'s use, the lift (5.7), or the Fricke-coset witness (1/√3)[[0, 1], [−3, 3k]] (l. 2845) — the printed route (§1).
- Not the lead sentence's reading (l. 2828–2829).
- Not the *Verification* paragraph (l. 2850–2852: the syllable-length-7 census, 2,125 values sign-distinguished, 1,931 up to sign).
- Not the numbering: the statement and its displays are unnumbered in the served edition (RC-01); the theorem names cite them by line.

## 7 · Status
SPEC-DRAFT 2026-11-23T12:41:27Z

## 8 · V₁ (spec fidelity; seat brief `atlas-lean/units/EvenStages/SEAT-V1.md`, sha256 554cd5700ea1968e…; edition_read 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5; report `specs/_V1-RA-EvenStages.md`)
- V1: V1-GREEN 2026-11-23T12:55:51Z — `ra_n1_trace_set`: the unnumbered statement l. 2831–2833 (RC-01), Θ(G(6)) = {t ∈ ℤ : 3 ∤ t} ∪ √3ℤ up to sign, every value realized.
- V1: V1-GREEN 2026-11-23T12:55:51Z — `ra_n1_gaps`: l. 2833–2835, *mixed* = ab ≠ 0 (as (8.23)), *non-zero rational integers divisible by 3* = {n ≠ 0, 3 ∣ n}.
- Route *other* (the block's O): reason ACCURATE — the printed proof opens *By Theorem 4.5* (l. 2837). The *Verification* l. 2850–2852 is unclaimed (RA-N2).
- parse: 0 Lean line(s) over 100 code points
V2: V2-GREEN 2026-11-23T13:08:31Z — ra_n1_trace_set: Θ(G(6)) = {t ∈ ℤ : 3 ∤ t} ∪ √3ℤ up to sign, every value realized; no identification assumed
V2: V2-GREEN 2026-11-23T13:08:31Z — ra_n1_gaps: ℤ[√3] gaps = mixed (ab ≠ 0) ∪ non-zero integers divisible by 3
