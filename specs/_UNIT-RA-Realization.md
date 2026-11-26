# Unit RootAtlas.Realization — seat M summary

- Seat: M (statement author), Opus, effort high, a leaf; brief `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Realization/SEAT-M.md` (sha256 `17195bc2f09bd08e18848fac884e6738a4d9d47da0f08ef2e0000f87a0bc8b3f`, checked at seat start against the dispatcher's prefix `17195bc2f09bd08e`: match).
- Authority: `Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (3,993 lines); served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (99 pages) — both hashed at 2026-11-23T11:19:23Z, before anything else: equal to the brief's. Every locus read by `sed -n` / `awk` line range; pages by `pdftotext -layout` and a form-feed count.
- Mathlib pin `db584cd6d46c92f209a44c0f1c829460d327499d`, Lean `v4.33.0` (`lake-manifest.json`). Every name through `tools/ledger_names.py`.
- No git, no web, no Lean compiled (no `lake`, no `lean`), no probe (the brief's M seat runs none). Every clock from `date -u`.
- Summary clock: 2026-11-23T11:34:17Z

## Legs: 6 specced, 0 split, 0 stopped

| leg | spec | outcome | theorems | marks |
|---|---|---|---|---|
| RA-087a | `RA-087a.md` | SPEC-DRAFT — Thm 8.1's four clauses over the image of SL(2,ℤ) in SL(2,ℝ), traces in ℝ up to sign: realized set = range(ℤ → ℝ); \|t\| < 2 part = {0, 1, −1}; T = [[1, 1], [0, 1]] has trace 2; t > 2 part = {integers ≥ 3} | `ra_087a_trace_set`, `ra_087a_elliptic`, `ra_087a_parabolic`, `ra_087a_hyperbolic` | A · printed · beyond false |
| RA-090 | `RA-090.md` | SPEC-DRAFT — Prop 8.8 (a): continuity on the parts of (8.3); (8.24) as `IsBigO` of the ratio − 1 at δ → 0⁺; surd and angle → 0 and their ratio → 1 at t → 2⁻; the four printed ratios (rounded reading); (b): (8.25) and the five probes (no element); Rem 8.9: no \|trace\| in (2, 3), the length bound 2 arcosh(3/2), trace 3 realized, 1.924847300 ≤ 2 arcosh(3/2) < 1.924847301 | `ra_090_continuous`, `ra_090_seam`, `ra_090_ratio_values`, `ra_090_indicator`, `ra_090_probes`, `ra_090_length_gap` | A · printed · beyond false |
| RA-091a | `RA-091a.md` | SPEC-DRAFT — Thm 8.10 equivalence, \|t\| < 2: realized (±) in some subgroup of SL(2,ℝ) with `DiscreteTopology` ⇔ t = 2 cos(kπ/m), k m : ℤ, **m ≥ 1** | `ra_091a_elliptic_criterion` | A · other · beyond false · **count_held: RC-11** |
| RA-091b | `RA-091b.md` | SPEC-DRAFT — Thm 8.10 *Moreover* with five definitions (λ_q, S, T, G(q) = closure{S, T}, U = TS): U^k ∈ G(m) with tr U^k = 2 cos(kπ/m), 1 ≤ k < m, m ≥ 3; U^m = −1, U^k ≠ ±1; S ∈ G(q), tr S = 2 cos(π/2); every (8.26) value with \|t\| < 2 realized (±) in some G(q), q ≥ 3 | `ra_091b_powers`, `ra_091b_U_order`, `ra_091b_S`, `ra_091b_family` | A-local [Hk] · dev light · other · beyond false |
| RA-092 | `RA-092.md` | SPEC-DRAFT — Cor 8.11: (−2, 2) ∩ {realized in some discrete subgroup} is `Set.Countable`; rational r, \|r\| < 2, r ∉ {0, ±1}, universally unrealized; {x ∈ ℚ : ∃ r ∈ ℚ, 2 cos(rπ) = x} = {0, ±1, ±2} | `ra_092_cocountable`, `ra_092_rational`, `ra_092_niven_values` | A · printed · beyond false |
| RA-093 | `RA-093.md` | SPEC-DRAFT — Thm 8.12: every t > 2 realized (±) in some discrete subgroup of SL(2,ℝ); the printed witness: for any hyperbolic A, 2 arcosh(\|tr A\|/2) > 0 and `Subgroup.zpowers A` is discrete | `ra_093_hyperbolic`, `ra_093_witness` | A · printed · beyond false |

No leg is split (each leg's theorems live in its one spec file). **CC-CANDIDATE: none** — no printed statement of the six legs was found false or vacuous in the served edition. The one repair is RC-11's m ≥ 1 in RA-091a (and carried into RA-091b's head clause, which quantifies over the same (8.26) values), as the brief and the unit's coordinator file direct. **GRADE-QUESTION: none** — the five grade-A legs are stated from mathlib alone; *universally unrealized*, *realized in some discrete subgroup of PSL(2,ℝ)* and Θ up to sign are written inline in every statement that uses them.

## Conventions, per leg
**Sign (every leg).** The paper's traces are up to sign (l. 2618). A value t is realized by a group when some g has `tr g = t ∨ tr g = −t`; every group used contains −1 or is quantified over SL(2,ℝ)-subgroups whose PSL images are the paper's groups, so this is the PSL reading. Exceptions, by design: RA-087a's parabolic clause and RA-091b's `ra_091b_powers` / `ra_091b_S` carry exact traces of the print's own matrices (T of (3.5); U = TS and S of (5.2)) — the print's (8.27) is an equation for those matrices and holds on the nose.
**Object.** PSL(2,ℤ) = `(Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom ℝ)).range` ≤ SL(2,ℝ) (RA-087a, RA-090) — mathlib's own *image of SL(n, ℤ) in SL(n, ℝ)*; G(q) = `Subgroup.closure {heckeS, heckeT q}` ≤ SL(2,ℝ), the full preimage of the paper's G(q) (RA-091b).
**Discreteness (RA-091a, RA-092, RA-093).** *Discrete subgroup of PSL(2,ℝ)* = a `Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℝ)` with `DiscreteTopology` in its subspace topology; the topology on `SL n R` is the subtype topology (Mathlib/Topology/Algebra/Group/Matrix.lean:83–84) over the entrywise topology of `Matrix` (Topology/Instances/Matrix.lean:48) — SL(2,ℝ)'s Lie topology. Through the two-sheeted covering SL(2,ℝ) → PSL(2,ℝ) the existence statements coincide with the paper's (argued in RA-091a §3); neither stronger nor weaker. RA-091b claims no discreteness (RC-14). RA-087a and RA-090 use none.
**Decimals (RA-090 only).** The four ratios 1.017007305, 1.001670007, 1.000016667, 1.000000167 read as **rounded** to nine decimals (|value − printed| ≤ 5·10⁻¹⁰): holds at all four; the truncated reading fails at δ = 10⁻⁶. The gap 1.924847300… read as **truncated** (1.924847300 ≤ 2 arcosh(3/2) < 1.924847301): holds (value 1.92484730023841…; 2 arcosh(3/2) = 4 log φ). Checked at 50 digits in `scratch/M/ra090_numeric.py` (sha256 `a76b8812a0c94084d232f6bdfde6ed95bebc33e9b6437a079c447305794d948e`) → `ra090_numeric.out`. No printed decimal fails under both readings.

## Every definition the Challenge introduces (RA-091b only; each with its defining locus in `B1-PUB.md`)
1. `heckeLambda (q : ℕ) : ℝ := 2 * Real.cos (Real.pi / q)` — λ_q, (1.1) l. 32; (5.2) l. 1415.
2. `heckeS : Matrix.SpecialLinearGroup (Fin 2) ℝ := ⟨!![0, -1; 1, 0], _⟩` — S, (5.2) l. 1413; (7.1) l. 2206; z ↦ −1/z, §1 l. 29.
3. `heckeT (q : ℕ) : Matrix.SpecialLinearGroup (Fin 2) ℝ := ⟨!![1, heckeLambda q; 0, 1], _⟩` — T, (5.2) l. 1414; z ↦ z + λ_q, §1 l. 30.
4. `heckeGroup (q : ℕ) : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℝ) := Subgroup.closure {heckeS, heckeT q}` — G(q), (5.2) l. 1411; §1 l. 29–30.
5. `heckeU (q : ℕ) : Matrix.SpecialLinearGroup (Fin 2) ℝ := heckeT q * heckeS` — the elliptic generator U = R = TS of order q, (5.16) l. 1541; Cor 4.10 l. 1349; Thm 8.10 l. 2905–2906.
Each is the paper's object, not a neighbour (RA-091b §3): the printed matrices entry for entry; `heckeGroup q` is the full SL-preimage of the paper's PSL group; U = TS because (5.16) names R = TS the generator of order q and Cor 4.10 calls it the elliptic generator. The det-1 proofs are `by simp [Matrix.det_fin_two_of]`. The grade-A legs use none of the five.

One FOUND line with its namespace: `Matrix.SpecialLinearGroup.map	FOUND Matrix.SpecialLinearGroup Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:225`.

## Mathlib names not found at the pin
- `Set.Ioi` — NOT FOUND: generated by `@[to_dual …]` on `def Iio` (Mathlib/Order/Interval/Set/Defs.lean:35–37). Used (RA-090).
- `Set.Ici` — NOT FOUND (a namespace `Set.Ici` opens in Mathlib/Order/Interval/Set/Limit.lean): the def is generated by `@[to_dual …]` on `def Iic` (Defs.lean:41–44). Used (RA-090).
- `Int.cast` — NOT FOUND in the Mathlib index: core Lean, `protected def Int.cast` at the toolchain's `src/lean/Init/Data/Int/Basic.lean:458`. Used (RA-087a, RA-091a, RA-091b).
- `Rat.cast` — NOT FOUND in the Mathlib index: Batteries, `protected def Rat.cast` at `.lake/packages/batteries/Batteries/Classes/RatCast.lean:19`. Used (RA-092).
- `Polynomial.Chebyshev` — NOT FOUND as a declaration (a namespace opening in 6 files); `Polynomial.Chebyshev.T` is FOUND (RingTheory/Polynomial/Chebyshev.lean:70). Named as a possible proof aid for RA-091b; not used in a statement.
- `Real.tendsto_sin_div_x` — NOT FOUND (a guess); not used; RA-090's limit goes through `Real.sinc` (FOUND).
- No leg is marked NEEDS-DEVELOPMENT. Development the proofs will need (light, in-unit): RA-091b's trace/power recursion for (TS)^k (Chebyshev, Cayley–Hamilton on 2×2); RA-091a's conjugation of an elliptic element of SL(2,ℝ) to a rotation (then `AddCircle.denseRange_zsmul_iff`); RA-090's certified enclosures of `Real.arccos` at four points and of `Real.arcosh (3/2)` (the costliest numerical obligations of the unit).

## Declarations each leg targets (full verdict lines in each spec §4)
- RA-087a: `Matrix.SpecialLinearGroup`, `Matrix.SpecialLinearGroup.map`, `Int.castRingHom`, `MonoidHom.range`, `Matrix.trace`, `Matrix.trace_fin_two`, `Matrix.det_fin_two`, `Matrix.of`, `Matrix.SpecialLinearGroup.coe_mul`, `Set.range`, `Int.cast`.
- RA-090: `Real.sqrt`, `Real.arccos`, `Real.arcosh`, `ContinuousOn`, `Set.Ici`, `Set.Ioo`, `Set.Ioi`, `Set.Iio`, `Asymptotics.IsBigO`, `nhdsWithin`, `nhds`, `Filter.Tendsto`, `Matrix.SpecialLinearGroup.map`, `Int.castRingHom`, `MonoidHom.range`, `Matrix.trace`; proof aids `Real.continuous_sqrt`, `Real.continuous_arccos`, `Real.continuousOn_arcosh`, `Real.strictMonoOn_arcosh`, `Real.cosh_arcosh`, `Real.arccos_cos`, `Real.sin_arccos`, `Real.sinc`, `Real.continuous_sinc`, `Real.sinc_zero`, `Real.log_two_gt_d9`, `Real.log_two_lt_d9`; LP `rz_06b_systole_at_F2` a neighbour only (restated, not imported).
- RA-091a: `Matrix.SpecialLinearGroup`, `DiscreteTopology`, `Matrix.SpecialLinearGroup.topologicalGroup`, `Matrix.SpecialLinearGroup.isClosedEmbedding_val`, `Matrix.SpecialLinearGroup.discreteSpecialLinearGroupIntRangeSL` (precedent), `Matrix.trace`, `Real.cos`, `Real.pi`, `AddCircle.denseRange_zsmul_iff`, `Subgroup.zpowers`, `IsOfFinOrder`, `orderOf`, `discreteTopology_iff_isOpen_singleton_one`, `Subgroup.isClosed_of_discrete`, `Int.cast`.
- RA-091b: `Matrix.SpecialLinearGroup`, `Subgroup.closure`, `Subgroup.subset_closure`, `Subgroup.closure_le`, `Matrix.of`, `Matrix.det_fin_two_of`, `Matrix.det_fin_two`, `Matrix.trace`, `Matrix.trace_fin_two`, `Matrix.SpecialLinearGroup.coe_mul`, `Matrix.SpecialLinearGroup.coe_pow`, `Matrix.SpecialLinearGroup.coe_mk`, `Real.cos`, `Real.pi`, `Real.cos_pi_div_two`, `Int.cast`.
- RA-092: `Set.Countable`, `Set.Countable.mono`, `Set.countable_iUnion`, `Set.countable_range`, `Set.Ioo`, `niven`, `Real.isIntegral_two_mul_cos_rat_mul_pi`, `DiscreteTopology`, `Matrix.SpecialLinearGroup`, `Matrix.trace`, `Real.cos`, `Real.pi`, `Real.cos_pi_div_three`, `Rat.cast`.
- RA-093: `Matrix.SpecialLinearGroup`, `Subgroup.zpowers`, `DiscreteTopology`, `discreteTopology_iff_isOpen_singleton_one`, `Matrix.SpecialLinearGroup.topologicalGroup`, `Matrix.SpecialLinearGroup.isClosedEmbedding_val`, `Matrix.trace`, `Real.arcosh`, `Real.arcosh_pos`, `Real.cosh_arcosh`.

## The one thing V₁ should look hardest at, per leg
- **RA-087a:** that the four set equalities are each exactly the printed clause under the ± reading — in particular the hyperbolic part, written with positive representatives t > 2 (as the print writes {t ∈ ℤ : t ≥ 3}), and that the lead clause is contentful because traces are taken in ℝ over the SL(2,ℤ)-image, not in ℤ by type.
- **RA-090:** the reading of *both* in "At the seam both vanish at the same rate" as the surd and the angle (the display and the ratio clause name those two); the other reading (angle and length) would add a t → 2⁺ clause, true but not specced. Second: the domain choices in `ra_090_continuous` (surd on [−2, ∞), angle on (−2, 2), length on (2, ∞)).
- **RA-091a:** the discreteness reading — `DiscreteTopology ↥H` for H ≤ SL(2,ℝ) in the subtype topology — and the covering argument that it is neither stronger nor weaker than *discrete subgroup of PSL(2,ℝ)*; with RC-11's m ≥ 1.
- **RA-091b:** whether U = TS is the paper's U (the print names U only as the elliptic generator; (5.16) and Cor 4.10 fix R = TS), and whether `ra_091b_U_order` (U^m = −1, U^k ≠ ±1) belongs in the leg as the identity of U or should go.
- **RA-092:** that the second sentence's cited reason is specced as a set equality (*the only … are* read as both inclusions) rather than only Niven's ⊆.
- **RA-093:** whether `ra_093_witness` (the printed Steps 1–2 for any hyperbolic A) belongs in the leg's count, or only `ra_093_hyperbolic`.

## Scan
The brief's scan command (SEAT-M.md l. 59, `/usr/bin/grep -c -i -E` with the brief's pattern — not repeated here, because the pattern text itself matches) over the seven files, run 2026-11-23T11:35:26Z (exit 1, the clean exit):
```
RA-087a.md:0
RA-090.md:0
RA-091a.md:0
RA-091b.md:0
RA-092.md:0
RA-093.md:0
_UNIT-RA-Realization.md:0
```
Line check (the brief's command) on each spec: `0 Lean line(s) over 100 code points` for all six. Quoted runs: every run in quotation marks in the six specs and this summary was checked against `B1-PUB.md` by a Python line-membership test (one physical line, ≤ 15 words, exactly 1 line) — all pass except one, the RC-11 repair wording in RA-091a §3, which is a quote of `CANDIDATES-root-atlas-2026-11-23.md` (`/usr/bin/grep -c -F` = 1 there) and says so; non-verbatim renderings are in italics.

## Files written
- `lean-papers/specs/RA-087a.md`, `RA-090.md`, `RA-091a.md`, `RA-091b.md`, `RA-092.md`, `RA-093.md`, `_UNIT-RA-Realization.md`.
- Scratch (not specs): `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Realization/scratch/M/` — `EDITION-READ.md` (the two digests and the clock), `ra090_numeric.py` + `ra090_numeric.out` (RA-090's decimals; a later step reads it for the decimal readings), `ra090_length_side.out` (the hyperbolic-side ratio, the other reading of *both*), `ra091b_numeric.py` + `ra091b_numeric.out` (tr (TS)^k, (TS)^m = −1, tr T^nS = n), `root-atlas.txt` (the pdf's `pdftotext -layout` dump used for pages).

*The spec says what the paper says, and only that — we carry the unit together; let's cook.*
