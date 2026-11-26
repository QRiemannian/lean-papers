edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T11:41:13Z

# V₁ spec fidelity — unit RA-Cyclotomic (`RootAtlas/Cyclotomic`)

Seat: V₁, fresh context, a leaf; brief `atlas-lean/units/Cyclotomic/SEAT-V1.md` (sha256 `9b543a59c058fbc0…`, checked at seat start). Both served digests equal the brief's. The paper was read first at every leg's range (`sed -n`), with the definitional loci (2.1) l. 338, (2.2) l. 353, (2.3) l. 357, §1.5 l. 280–297, (3.9) l. 789, (9.1) l. 3005; then the eight specs and M's `_UNIT-RA-Cyclotomic.md`. Sign-offs appended 2026-11-23T11:45:05Z. Summary clock: 2026-11-23T11:45:29Z.

## Per-leg verdicts

| leg | locus | verdict | line-length check (last line) |
|---|---|---|---|
| RA-003 | (1.4) l. 122–129 | V1-GREEN | 0 Lean line(s) over 100 code points |
| RA-009 | Prop 2.2 l. 402–413 | V1-GREEN | 0 Lean line(s) over 100 code points |
| RA-016 | Thm 2.10 l. 636–678 | **V1-DRIFT** (weaker) | 0 Lean line(s) over 100 code points |
| RA-018 | Prop 2.11, Table 2.8, (2.23) l. 680–698 | V1-GREEN | 0 Lean line(s) over 100 code points |
| RA-095a | §9.1 (9.2)–(9.5) l. 3001–3041 | V1-GREEN | 0 Lean line(s) over 100 code points |
| RA-096 | Thm 9.1 l. 3043–3090 | V1-GREEN | 0 Lean line(s) over 100 code points |
| RA-100 | Prop 9.7 l. 3176–3190 | V1-GREEN | 0 Lean line(s) over 100 code points |
| RA-101a | (9.20) + table l. 3192–3221 | V1-GREEN | 0 Lean line(s) over 100 code points |

7 GREEN · 1 DRIFT · 0 CC.

## The drift

**RA-016, `ra_016_trace_field` — weaker than (2.18).**
- Printed (l. 643; `grep -c -F` = 1): "\mathbb Q(\lambda_q) \;=\; \mathbb Q(\zeta_{2q})^{+}, \tag{2.18}" — an equality of fields.
- Spec's Lean: `∀ x : ℚ⟮ζ⟯, x ∈ NumberField.maximalRealSubfield ℚ⟮ζ⟯ ↔ (x : ℂ) ∈ ℚ⟮((2 * Real.cos (π / q) : ℝ) : ℂ)⟯`.
- Spec's own words (§3): "That two-sided membership is the extensional equality of the two subfields of ℂ".
- What the Lean says: x ranges over ℚ(ζ) only, so the theorem is ℚ(ζ)⁺ = ℚ(ζ) ∩ ℚ(λ_q). The inclusion ℚ(λ_q) ⊆ ℚ(ζ₂q) is not asserted; a field strictly larger than ℚ(ζ)⁺ whose intersection with ℚ(ζ) is ℚ(ζ)⁺ would satisfy the same shape. The leg's other three theorems do not recover it — they carry [ℚ(λ_q):ℚ], never [ℚ(ζ)⁺:ℚ].
- Back to M: add the missing half — e.g. a conjunct `((2 * Real.cos (π / q) : ℝ) : ℂ) ∈ ℚ⟮ζ⟯`, which with the field ℚ⟮ζ⟯ gives ℚ(λ_q) ⊆ ℚ(ζ) (`IntermediateField.adjoin_simple_le_iff`, classifier: `FOUND IntermediateField Mathlib/FieldTheory/IntermediateField/Adjoin/Defs.lean:586`, run 2026-11-23T11:44:00Z) — and correct §3's sentence.
- The rest of RA-016 is faithful: (2.19), (2.20) with q ≥ 3 and ½φ(2q) in ℚ; (2.22) over exactly q = 3..12 (see below); (2.21) proof-only and not stated; quantifying over every primitive 2q-th root ζ is harmless (ℚ(ζ) is the same field for each). `NumberField.maximalRealSubfield` read at the pin (TotallyRealComplex.lean:125): the elements fixed by conjugation under every embedding into ℂ, needing only `Field K` — the paper's ℚ(ζ₂q)⁺.

## CCs
None. Every printed statement in the eight ranges reads true in the served edition (the values I checked by hand: (2.9), (2.22), (2.23), Table 2.8's trace lists to t ≤ 40 — 6, 34 / 3, 7, 18 / 4, 14, the next being 198, 47, 52 — the table's norms, Φ_q(−1) at q = 3..8, and Prop 9.7's two lists on 3 ≤ q ≤ 30).

## Splits
M reports none; confirmed — each leg's theorems are clauses of one printed object. The a/b pairs (RA-095a/b, RA-101a/b) are the inventory's design, not M's splits. V1-SPLIT-OK for the unit (nothing to split).

## Conventions confirmed (named per the brief)
- **λ_q** = `2 * Real.cos (π / q)`, domain q ≥ 3 ((2.1) l. 338, (9.1) l. 3005), supplied wherever the print quantifies (RA-003, 016, 100, 101a); load-bearing at RA-003 (q = 1 fails).
- **ℚ(λ_q)** = `ℚ⟮λ_q⟯ : IntermediateField ℚ ℝ`; **degree** = `Module.finrank ℚ`; **degree of a number** = `(minpoly ℚ x).natDegree` with `IsIntegral` on the ≤ 2 bound (RA-009).
- **ℚ(ζ₂q)⁺** compared with ℚ(λ_q) inside ℂ — the comparison is where RA-016 drifts.
- **Norm** = field norm `Algebra.norm ℚ (AdjoinSimple.gen ℚ x)` (RA-018, 096, 101a), one meaning across the unit.
- **Unit** = `IsIntegral ℤ x ∧ IsIntegral ℤ x⁻¹` (RA-100, 101a) — a unit of 𝓞(ℚ(x)), since x⁻¹ ∈ ℚ(x).
- **Φ_q(−1)** over ℤ (RA-100) or ℚ (RA-018, 101a); both are the print's.
- **RA-095a**: PSL(2, ℤ) conjugacy (l. 3026, `grep -c -F` = 1: "the two matrices of (9.3) lie in one conjugacy class of $\mathrm{PSL}(2,\mathbb Z)$") = ∃ g ∈ SL(2, ℤ), g⁻¹Ag = ±B; (9.3) carried as the printed exact identity; traces +3 of the printed representatives; "fixed-point pair" = real root set of cz² + (d − a)z − b with c = 1 (∞ not fixed; cz + d ≠ 0 at both roots), equal to the Möbius fixed set and to the printed pairs. Note, not a drift: that theorem binds the matrices only through hand-entered coefficients and its docstring; a Möbius-form statement over the matrix entries would carry the binding in the Lean itself.

## Definitions
- **γH (RA-009).** `fixedGap m = 2 sin(π/m)` is the paper's γ(m): (2.2) l. 353 prints √(4 − λ_m²) = 2 sin(π/m) and §1.5 l. 296 names γ(m) the fixed-point gap 2 sin(π/m); the sin form agrees with the √ form wherever λ_m is defined and is the form defined at m = 2 (in (2.9)'s range). `halfProd` is (2.3) l. 357 literally (Nat.ceil upper limit, empty product at m = 2 giving 1 = √(2/2)); not Prop 2.1's closed form, so no H-value is definitional. Both are the paper's objects.
- **Fd (RA-096; used by RA-018, RA-101a).** `IsUnitPair D x y` (x² − Dy² = ±4) is exactly the units (x + y√D)/2 of the maximal order for fundamental D (for D ≡ 0 mod 4 it forces x even; for D ≡ 1 mod 4 it forces x ≡ y mod 2) — the form of (3.9) l. 789, and it admits φ. `IsFundUnit` (unit, > 1, generating all units up to sign) is the fundamental unit ε_D of l. 286, unique, so `IsFundUnit D u v` with a printed value is the print's "ε_D = …". `IsFundDisc` with ℚ⟮λ_q⟯ = ℚ⟮√D⟯ pins the field discriminant. All three are the paper's objects, not neighbours. One observation outside this unit's reach: `IsFundDisc 1` holds (1 ≡ 1 mod 4, squarefree) though 1 is no quadratic field discriminant; every use here is at a fixed D ∈ {5, 8, 12} beside ℚ(λ_q) = ℚ(√D), so no statement of this unit is affected.
- RA-096 carries `IsFundDisc 5` as a conclusion conjunct, the index fact printed at l. 3041 that makes ε₅ the fundamental unit of ℚ(√5) — read as faithful, no strengthening of substance.

## The two GRADE-QUESTIONs
- **RA-018** (field disc. and λ_q = ε? columns) and **RA-101a** (field discriminant and λ_q = ε? rows): the in-unit Fd definitions are used faithfully — each clause says what the table prints, no stronger, no weaker. The `NumberField.discr` alternative M names would also be faithful but needs per-field instances (a new declaration either way). My reading only; the grade is the level above's.

## Printed lists over ranges (the brief's list)
- (2.9) RA-009: stated over exactly m = 2..12, inside the proposition — a printed statement.
- (2.22) RA-016 (l. 676, `grep -c -F` = 1: "The degrees at $q = 3,\dots,12$ are"): inside the Verification paragraph, but a numbered display asserting values — a printed statement, not a search record; the search sentence (l. 674–675, the recomputation of (2.19) over 3 ≤ q ≤ 200) is the record and is correctly not stated. The theorem says only the printed ten values.
- (2.23) RA-018 (l. 693, `grep -c -F` = 1: "$|N(\lambda_q)| = |\Phi_q(-1)|$, which at $q = 3,\dots,8$ gives"): the identity read at exactly q = 3..8 plus the six values — no extension to all q (that is Prop 9.7, RA-100).
- Table 2.8 traces (l. 686, `grep -c -F` = 1: "X(1)$ traces realizing that discriminant (traces $t \leq 40$)"): completeness over exactly 3 ≤ t ≤ 40, the header's own range; lower end 3 excludes the parabolic t = 2.
- Prop 9.7's lists RA-100 (l. 3187, `grep -c -F` = 1: "Over the same range the even"): a declarative sentence asserting the values on 3 ≤ q ≤ 30 — a printed statement; the sentence before it (l. 3186–3187, the exhaustive recomputation) is the record and is not stated. `ra_100_to_thirty` says only what is printed (non-units, each 2p^k; even units).

## Proof-only and posed-not-asserted material
- Thm 9.1's Gaussian period (9.9), (9.7)–(9.8), (9.10)–(9.11): not claimed as statements (RA-096 §6). Thm 2.10's (2.21): not claimed (RA-016 §6).
- (9.5) is posed in §9.1 (l. 3037) and asserted by Thm 9.1 (l. 3045): RA-095a leaves it, RA-096 states it — nothing the statement asserts was dropped.
- The trap: no leg assumes its own hard step. Hypotheses across the unit are only domains (q ≥ 3; 2 ≤ m ≤ 12), the primitive-root naming `hζ`, and (9.18)'s printed case conditions.

## The kΓ row (l. 3214), reading (report, not a verdict)
The row `$k\Gamma = \mathbb Q(\lambda_q^2)$` (l. 3214, `grep -c -F` = 1) asserts the invariant trace field of G(q) — the same identification (9.15) uses in Thm 9.5's proof (l. 3137) and Prop 9.8 asserts at q = 5 (9.21), both on [17]. Its elementary half (λ_q² rational or not) is the λ_q² ∈ ℚ row, which RA-101a states. The paper itself groups it with the FAR rows: "Read down the last four rows" (l. 3218, `grep -c -F` = 1) takes λ_q² ∈ ℚ, kΓ, arithmetic, commensurable together. My reading: the kΓ row belongs with RA-101b (FAR, the same Fuchsian-group machinery, the paper's grouping), with RA-102 (Prop 9.8, CITED) a second candidate for the q = 5 entry; RA-101a is right to leave it unstated. The level above places it, so the row does not fall between legs.

## Print-only greps
M's specs and summary make no "print-only" / "not in the record" claim: `/usr/bin/grep -n -i -E 'print-only|not in the record|print only'` over the eight specs and the summary returned no hit (exit 1, 2026-11-23T11:43:56Z). Nothing to re-grep in `Orchestrator/Papers/B1/`.

## Scan output
Self-scan run 2026-11-23T11:46:19Z on every file written (exit 1 = clean):
```
<repo>/specs/RA-003.md:0
<repo>/specs/RA-009.md:0
<repo>/specs/RA-016.md:0
<repo>/specs/RA-018.md:0
<repo>/specs/RA-095a.md:0
<repo>/specs/RA-096.md:0
<repo>/specs/RA-100.md:0
<repo>/specs/RA-101a.md:0
<repo>/specs/_V1-RA-Cyclotomic.md:0
```

## Files written
- `lean-papers/specs/RA-003.md`, `RA-009.md`, `RA-016.md`, `RA-018.md`, `RA-095a.md`, `RA-096.md`, `RA-100.md`, `RA-101a.md` — one `V1:` line appended to each after its status line (RA-009's line then corrected in place for two line numbers, 353 and 357).
- `lean-papers/specs/_V1-RA-Cyclotomic.md` (this file).
- Scratch: directory `atlas-lean/units/Cyclotomic/scratch/V1/` created, empty.

*A fresh pair of eyes between the paper and the theorem — one drift back to M, seven legs onward; we carry it together.*

## Pass 2 — RA-016 (2026-11-23T11:52:40Z)

edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T11:51:02Z (both equal the brief's); spec `RA-016.md` at seat start 25186ff5d1332138228413d86be0dcb021ae2faff6d2ab64a1b65b6e47f5c652 (equal to the brief's prefix). Seat: V₁ repeat 2, fresh context, a leaf; brief `atlas-lean/units/Cyclotomic/SEAT-V1-2.md` (sha256 `00ba69f7dd7be653…`, checked), with `SEAT-V1.md` (`9b543a59c058fbc0…`, checked) read whole. Paper read first at l. 636–678, with (2.1) l. 338 and §1.5 l. 291–293; then the whole spec.

| leg | verdict | line length |
|---|---|---|
| RA-016 | **V1-GREEN** 2026-11-23T11:52:18Z | 0 Lean line(s) over 100 code points |

**The repair.** (2.18), l. 643, prints one equality of fields. `ra_016_trace_field` now concludes `(NumberField.maximalRealSubfield ℚ⟮ζ⟯).map (algebraMap ℚ⟮ζ⟯ ℂ) = (ℚ⟮((2 * Real.cos (π / q) : ℝ) : ℂ)⟯).toSubfield` — an equality in `Subfield ℂ`, so by `Subfield.mem_map` both inclusions, and nothing beyond the equality. The first pass's missing half (ℚ(λ_q) ⊆ ℚ(ζ₂q)) is now part of the conclusion. Not stronger: it is the printed equality, read in ℂ.

**Conventions confirmed.**
- ℚ(ζ₂q)⁺: `maximalRealSubfield K` has carrier {x | ∀ φ : K →+* ℂ, star (φ x) = φ x} (`TotallyRealComplex.lean:125`, read at source). For K = ℚ(ζ) ⊂ ℂ, abelian over ℚ, complex conjugation restricts to a central automorphism, so "real under every embedding" equals "real under the inclusion": the object is ℚ(ζ) ∩ ℝ, the paper's "is the maximal real subfield of the cyclotomic field" (l. 659; `grep -c -F` reads 1).
- Every primitive 2q-th root ζ: each primitive root generates the same subfield ℚ(ζ₂q) of ℂ, so the left side is one subfield of ℂ whatever ζ is; the proof's pinned ζ₂q = e^{±iπ/q} (l. 658) is among them, so the quantifier neither strengthens the statement nor makes it vacuous.
- ℚ(λ_q), ℂ side against ℝ side: `ℚ⟮(λ_q : ℂ)⟯` is the image of the degree theorems' `ℚ⟮λ_q⟯ : IntermediateField ℚ ℝ` under the injective `Complex.ofReal`; the minimal polynomial is unchanged (`minpoly.algHom_eq`), so the two have the same degree (`IntermediateField.adjoin.finrank`). The paper writes one symbol for one field; the leg's two Lean homes are that field. λ_q = 2cos(π/q), q ≥ 3, is (2.1) at l. 338.
- Degree: `Module.finrank ℚ`, ½φ(2q) taken in ℚ with `Nat.totient` (φ is the totient, §1.5 l. 291–293).

**The other three theorems** (byte-unchanged since the first pass, re-read whole): `ra_016_degree` is (2.19) at q ≥ 3; `ra_016_quadratic_iff` is (2.20) with the printed set {4, 5, 6}; `ra_016_degree_list` is (2.22) over exactly q = 3..12, the printed values; recomputed here as φ(2q)/2: `[1, 2, 2, 2, 3, 4, 3, 4, 5, 4]`, and the degree-2 set over 3 ≤ q ≤ 200 is `[4, 5, 6]`. (2.22) is a numbered display of values that follow from (2.19); the Verification paragraph's search sentence (l. 674–675) and the proof-only (2.21) stay unstated, as §6 of the spec says.

**The trap.** Hypotheses: `hq : 3 ≤ q` (the paper's domain, l. 642) and `hζ : IsPrimitiveRoot ζ (2 * q)` (what ζ₂q denotes). Neither carries the identification, the degree, or the inclusion ℚ(λ_q) ⊆ ℚ(ζ₂q).

**Mathlib names, classifier re-run** 2026-11-23T11:51:49Z and 11:52:04Z: `NumberField.maximalRealSubfield`, `Subfield.map`, `Subfield.mem_map`, `IntermediateField.toSubfield`, `IntermediateField.algebraMap_apply`, `IntermediateField.adjoin_simple_le_iff`, `Complex.ofReal`, `IsPrimitiveRoot`, `minpoly.algHom_eq`, `IntermediateField.adjoin.finrank`, `Complex.ofRealHom` — each FOUND.

**Files written (pass 2).** `lean-papers/specs/RA-016.md` — one `V1:` line appended after its last status line; this section, appended. Scratch: `atlas-lean/units/Cyclotomic/scratch/V1-2/notes.md` (edition and spec digests).

*A second look at the repair, the leg whole and green — onward together.*
