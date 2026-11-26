edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T12:18:53Z

# V₁ — spec fidelity, unit RA-Axes (`RootAtlas/Axes`; legs RA-055a, RA-056, RA-079, RA-112a)

*Seat V₁, Opus, effort high, a leaf, fresh context. Brief `atlas-lean/units/Axes/SEAT-V1.md` (sha256
`fed9218a66f2c85f767ffe416ba909a1d3d522d26b74af527dd0dd277377e958`, checked at the start — equal to the prefix
the dispatch gave). Opened 2026-11-23T12:18:53Z; verdicts 2026-11-23T12:24:00Z; this file 2026-11-23T12:24:44Z.
Both digests equal the brief's (source `4467dd95…a1dc5`, pdf `e08954fc…e00f`). The paper was read first
(`sed -n` on l. 1741–1801, 2440–2492, 3630–3665; conventions at l. 276–292, 333–340, 1150–1175, 1395–1420,
2200–2300; Table 1.1 l. 60–72), then the specs. Served pdf pages by `pdftotext -layout`: Prop 5.12 p. 42 ·
Prop 5.13 p. 43 · Prop 7.9 from p. 59 · (11.10) p. 85 — agreeing with M's.*

## Per-leg verdicts

| leg | verdict | line check | one line |
|---|---|---|---|
| RA-055a | **V1-GREEN** | 0 Lean line(s) over 100 code points | (5.36) alone, exact, q ≥ 3; no new definition; nothing of the HELD axis clause |
| RA-055b | — (HELD, RC-04) | — | no spec exists and none should; confirmed absent from `specs/` |
| RA-056 | **V1-GREEN** | 0 Lean line(s) over 100 code points | distance from i to `axis (TST)` at λ₅ — the printed object; Reg via the restated [Fd] pair |
| RA-079 | **V1-GREEN** (+ correction-candidate note on (v), agreed with M) | 0 Lean line(s) over 100 code points | (ii)'s PSL disjunction is the printed equation in the paper's group; (iii) content, not hypothesis |
| RA-112a | **V1-GREEN** | 0 Lean line(s) over 100 code points | same axis, home point by coordinate, truncated decimal; orbit minimum not claimed |
| splits | **V1-SPLIT-OK** (none made by M) | — | each leg's spec covers its whole design row; several theorems in one leg are not splits |

Summary file `_UNIT-RA-Axes.md`: 0 Lean line(s) over 100 code points.

## Leg by leg — what was checked

**RA-055a (grade A).** Printed (l. 1745–1748): *For any Hecke group,* TST = [[λ, λ² − 1], [1, λ]], tr(TST) = 2λ.
Spec: for q ≥ 3, λ = 2cos(π/q), S, T as the real matrices of (5.2), `T * S * T = !![lam, lam ^ 2 - 1; 1, lam] ∧
(T * S * T).trace = 2 * lam`. Domain: G(q) exists for q ≥ 3 (l. 1411; (2.1) l. 338) — the paper's domain, and
(5.36) holds there including q = 3 (RC-04 touches only the axis clause and (5.37)). Convention: exact matrix
identity between the printed representatives — the literal display; not weaker (a ± reading would be), not
stronger in content (`hq` keeps the printed domain). No `def`/`abbrev`/`structure`/`class`/`instance`/`notation`
in its Lean block (count 0, by command). Carries (5.36) only: the axis clause, the home cone points, (5.37),
*systolic*, *cone-free*, the table and the Verification are all in its §6 as not claimed. Symbolic check: TST
and its trace for symbolic λ (sympy) — PASS.

**RA-056 (A-local, route other).** Printed (l. 1772–1774): d(i, the systolic axis of G(5)) = ½ ln φ = ½ Reg ℚ(√5).
- *The object measured.* The spec measures to `axis (heckeT lam * heckeS * heckeT lam)` at λ = 2cos(π/5) under
  [Ax]. The print names that object: Prop 5.12 l. 1754 calls the axis of TST at q = 5 the systolic axis, and the
  proof measures to the semicircle of TST's fixed points (l. 1776–1783). The semicircle |z| = √φ is NOT given by
  fiat — `axis` is built from the Möbius fixed points; the radius √(λ₅² − 1) = √φ is derived (my arithmetic).
  *Systolic* (Theorem 5.5, l. 1552) is neither claimed nor a hypothesis; no import.
- *Distance.* `Metric.infDist` in mathlib's metric on ℍ, whose `cosh_dist` (Metric.lean:67) is
  cosh d = 1 + |z − w|²/(2 Im z Im w) — the paper's hyperbolic distance (read in mathlib at the pin).
- *= ½ Reg ℚ(√5).* Carried as `IsFundUnit 5 1 1 ∧ (1 + 1·√5)/2 = φ`. §1.5 (l. 286–287): ε_D the fundamental unit
  indexed by field discriminant, Reg its regulator; Reg ℚ(√5) = ln ε₅. `IsFundUnit` is the paper's ε_D (a unit
  > 1 generating all (x + y√D)/2 with x² − Dy² = ±4 up to sign) — a neighbour would be *some unit*; this pins
  it. Byte-identical to `specs/RA-022.md` §3 (by command, below); restated, not imported. My search: every
  (x + y√5)/2 with x² − 5y² = ±4, |x| ≤ 60, |y| ≤ 30, is ±φ^k — PASS.
- (5.40), (5.41): stated link by link as printed — confirmed numerically (50 digits).
- Not claimed, correctly: (5.39) (the printed proof's tool; route O) and the Verification paragraph — (5.42)'s
  decimal 0.24060591252980172…, the orbit-level *misses the order-2 cone orbit by exactly*, the 40,000-point
  scan. A Verification's scan is not claimed, per the lane. (My value: ½ ln φ = 0.24060591252980172374…, so the
  printed truncation is consistent.)
- Trap: no hypothesis. Sign: axis and distance are invariant under M ↦ −M (`IsBdryFix` numerator and
  denominator both flip; `UpperHalfPlane.neg_smul`) — a statement about the PSL element, as printed.

**RA-079 (A-local, route printed).** Printed l. 2448–2466, 2476–2480; (iv) l. 2468–2474 is RA-080 (another unit).
- *Preamble.* A ∈ G(4), tr A = 2√2 exactly, `IsHyperbolic` (mathlib: 0 < discr, i.e. tr² − 4 > 0 at det 1 —
  the paper's |t| > 2, l. 1154–1155). *Minimal* is Theorem 5.3 (l. 1480–1481, another unit) — a presupposed
  description, named in its §6, not claimed. *Every clause of §7.1 holds for it* is covered by the enumerated
  clauses: Theorem 7.1's (i) by (iii)'s i ∈ axis A, (ii) by (7.22), (iii) by (v), (iv) by S inverting A with
  S fixing i ∈ axis A.
- *(i), (7.22).* Exact in SL(2,ℝ). Not stronger than the PSL reading: for hyperbolic M the two readings
  coincide — the paper's own l. 2223–2225 (SMS⁻¹ = −M⁻¹ forces a = d = 0, trace 0, elliptic). Exact identity
  confirmed (sympy). S elliptic (`IsElliptic`: discr < 0), S ∈ G(4) (*inner*).
- *(ii), (7.23) — the sign.* My own arithmetic (sympy, exact): (TS)²·S = TST·S² = −TST, and (TS)²·S ≠ +TST as
  matrices; (TS)²·S = [[−√2, −1], [−1, −√2]] = −A. The paper's group is a group of Möbius maps: (2.1),
  l. 335–338 (G(q) generated by z ↦ −1/z and z ↦ z + λ_q, with G(3) = PSL(2,ℤ)); §1.5 l. 280–282 (elements of
  PSL(2,ℝ)). In that group TST = (TS)²·S holds, so the disjunction `A = R ^ 2 * heckeS ∨ A = -(R ^ 2 * heckeS)`
  IS the printed equation in the paper's group — confirmed; not weaker (in PSL equality is exactly ±), and not a
  CC (the matrix reading is not the printed group). The second equation (TS)² = [[1, −√2], [√2, −1]] holds
  exactly and is stated exactly, as displayed. *Half-turn at z* = fixes z ∧ square = −1: in SL(2,ℝ), g² = −1
  forces tr g = 0, i.e. rotation by π — the paper's object, not a neighbour. TS fixes z₀ and
  `R ^ 2 * R ^ 2 = -1` gives order exactly 4 in PSL (R² = ±1 would give R⁴ = +1). That ⟨TS⟩ is the whole
  stabilizer (*cyclic stabilizer of order 4*; signature (2, 4, ∞), Table 1.1 l. 67) is a presupposed fact from
  outside the proposition, named in its §6, not claimed — accepted, as no A-local leg may import it.
- *(iii), (7.24), (7.25).* i ∈ axis A and z₀ ∈ axis A are conclusions (the content of *the axis is forced to
  be the geodesic through the two cone points*), never hypotheses. *Translation length* = the displacement of
  every axis point, `∀ w ∈ axis A, dist w (A • w) = 2 * dist I z₀` — the standard geometric meaning, not (5.1)
  by fiat (which would have made *twice their separation* a trace identity); non-vacuous since i ∈ axis A is
  claimed beside it. My checks: displacement = 2 ln(1 + √2) at five axis points, larger off the axis;
  cosh d(i, z₀) = 1 + (2 − √2)/√2 = √2; 2 ln(1 + √2) = 1.7627471740390860…, inside [1.762747174, 1.762747175).
  The decimal read as the truncated interval — faithful to a printed ellipsis.
- *(v).* *The class contains a symmetric matrix*: ∃ g ∈ G(4), gAg⁻¹ symmetric (sign-blind) — faithful. The
  second part is specced at the matrix level the printed justification states (l. 2477–2479): for every q ≥ 3,
  TST at λ_q symmetric ⇔ λ_q² = 2 ⇔ q = 4 — confirmed exactly for q = 3…40.
- *Correction-candidate note on (v) — AGREED with M's, not a V1-CC.* Read at its own (class) level, *q = 4 is the
  only Hecke order at which the minimal element does* is FALSE at q = 3: X(1)'s minimal hyperbolic trace is 3 and
  [[2, 1], [1, 1]] (det 1, trace 3) is symmetric; at q = 3 TST = [[1, 0], [1, 1]] is parabolic, so *the minimal
  element* is not TST there. The printed justification fixes the matrix reading, so the clause stands as specced
  and the sentence goes to the correction track as wording — the q ≥ 4 domain of RC-04. Context only (bounded,
  not a spec input): by (7.3)/(7.5) the class-level reading at q is equivalent to the axis of TST meeting the
  orbit of i; over balls of word length ≤ 12 the orbit misses the axis at q = 5 (min 0.240605912529 = ½ ln φ)
  and at q = 6 (min 0.346573590279 = ½ ln 2) — `scratch/V1/v1_classlevel_scan.out`. So the class-level reading
  fails at q = 3 and has bounded support only at q = 5, 6.
- Trap: no hypothesis in any of the five theorems. No cross-unit import.

**RA-112a (A-local, route printed).** Printed l. 3652–3658: the closest approach of the same axis to the order-5
orbit is 0.402359478108525093…, attained at the home point e^{iπ/5}, with (11.10).
- *The object.* Same as RA-056 (axis of TST at λ₅ under [Ax]); *systolic* not claimed.
- *The point.* ∃ z₀ : ℍ with ↑z₀ = e^{iπ/5} (coercion injective) — pinned, not a vacuous ∀.
- *(11.10)*: both equalities as printed; my value d = 0.40235947810852509365…, sinh d matching both closed forms
  at 50 digits.
- *The decimal.* Printed as the orbit minimum, *attained at the home point* — so as the distance at the home
  point it is printed content; read as the truncated interval [0.402359478108525093, …094) — confirmed.
- Not claimed, correctly: the minimum over the orbit and the 247,039-element ball (RA-112b, computed), the
  non-identification sentence, (11.9)'s paragraph, TS fixing e^{iπ/5} with order 5 (RA-055b).

## Drifts
None.

## CCs
None (agreeing with M's *CC-CANDIDATE: none*). One correction-candidate note (wording; the leg is not stopped):
RA-079 (v)'s sentence at class level fails at q = 3 — agreed with M's unit-summary note; the evidence above.

## Splits
V1-SPLIT-OK — M made none (unit summary l. 34, confirmed against the five spec files and the unit block of
`atlas-lean/build/UNITS-tier-ii.md` l. 94–102). RA-055b has no spec (`ls lean-papers/specs/` shows none).

## Definitions — signed and not signed
**Signed (all seven):** `heckeS`, `heckeT` (the printed generators of (5.2), det 1), `heckeGroup` (⟨S, T⟩ ≤ SL(2,ℝ),
image mod ±1 = the paper's G(q), (2.1) l. 335–338), `IsBdryFix` (the Möbius fixed-point condition itself,
denominator ≠ 0), `axis` (the semicircle on the diameter between two distinct real fixed points — the geodesic,
not the semicircle of radius √(λ² − 1) by fiat and not (5.39) by fiat), `IsUnitPair`, `IsFundUnit` (ε_D of
§1.5). **Not signed:** none.
Noted for L, not a fidelity defect: `axis` is empty for c = 0 hyperbolics and is all of ℍ for M = ±1 (every
real r is fixed); every use in this unit is at TST, hyperbolic with c = 1 at q = 4, 5 — the specs say so.

## Mechanical checks
- **Shared definitions byte-identical** (`scratch/V1/v1_defs_diff.py` → `v1_defs_diff.out`, sha256 of each
  declaration's text): heckeS 4 copies / 1 text; heckeT 4 / 1; heckeGroup 2 / 1; IsBdryFix 4 / 1; axis 4 / 1;
  IsUnitPair 3 / 1 (incl. `RA-022.md`); IsFundUnit 3 / 1 (incl. `RA-022.md`); every theorem 2 copies / 1 text
  (leg spec = unit summary).
- **Line length:** all four legs and the summary: `0 Lean line(s) over 100 code points`.
- **Quotes** (`scratch/V1/v1_quotes.py` → `v1_quotes.out`): 15 straight-quoted runs across the five M files,
  every one reads `1` by `/usr/bin/grep -c -F` in `B1-PUB.md`. No finding. (My own appended lines: the two
  quoted runs left read `1`; the rest were set in italics.)
- **Print-only:** `/usr/bin/grep -n -i -E 'print-only|not in the record|print only'` over the four specs and the
  summary — exit 1, no hits; no print-only claim to test.
- **Names** (classifier of record, 2026-11-23T12:22:52Z, `scratch/V1/v1_names.out`):
  ```
  Matrix.IsHyperbolic	FOUND Matrix Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/FinTwo.lean:137
  Matrix.IsElliptic	FOUND Matrix Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/FinTwo.lean:140
  Matrix.IsSymm	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Symmetric.lean:35
  UpperHalfPlane.SLAction	FOUND UpperHalfPlane Mathlib/Analysis/Complex/UpperHalfPlane/MoebiusAction.lean:285
  Real.goldenRatio	FOUND Real Mathlib/NumberTheory/Real/GoldenRatio.lean:37
  Metric.infDist	FOUND Metric Mathlib/Topology/MetricSpace/HausdorffDistance.lean:573
  UpperHalfPlane.neg_smul	FOUND UpperHalfPlane Mathlib/Analysis/Complex/UpperHalfPlane/MoebiusAction.lean:233
  Matrix.SpecialLinearGroup.instNeg	FOUND Matrix.SpecialLinearGroup Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:352
  ```
  Semantics read at the pin: `IsHyperbolic` = 0 < discr, `IsElliptic` = discr < 0, `discr_fin_two` = tr² − 4 det;
  `IsSymm` = Aᵀ = A; `SLAction` = the Möbius action (az + b)/(cz + d); `goldenRatio` = (1 + √5)/2.
- **Arithmetic** (`scratch/V1/v1_checks.py` → `v1_checks.out`, sympy exact + mpmath 50 digits, run
  2026-11-23T12:22:12Z): **37 PASS, 0 FAIL**.
- **Append-only:** each spec's bytes before my line equal its sha256 taken before the append
  (`scratch/V1/specs-before-append.sha256`): RA-055a `74552c3d…`, RA-056 `9093741c…`, RA-079 `89f15fcd…`,
  RA-112a `3816cfd3…`.
- **One departure, declared:** while checking append-only I ran one read-only `git show HEAD:specs/<file>` in
  `lean-papers` (the brief says no git); it returned nothing (the specs are untracked) and changed nothing.
  The append-only check above was then made from the pre-append digests instead.

## Scan
The brief's self-scan, run 2026-11-23T12:26:43Z (output only):
```
<repo>/specs/RA-055a.md:0
<repo>/specs/RA-056.md:0
<repo>/specs/RA-079.md:0
<repo>/specs/RA-112a.md:0
<repo>/specs/_V1-RA-Axes.md:0
```
Every scratch file under `scratch/V1/` also reads `0`. Re-run after this paste: see the return.

## Files written
- `lean-papers/specs/RA-055a.md`, `RA-056.md`, `RA-079.md`, `RA-112a.md` — one `V1:` line appended to each.
- `lean-papers/specs/_V1-RA-Axes.md` — this file.
- Scratch `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Axes/scratch/V1/`:
  `v1_checks.py` + `.out`, `v1_defs_diff.py` + `.out`, `v1_quotes.py` + `.out`, `v1_classlevel_scan.py` + `.out`,
  `v1_names.out`, `specs-before-append.sha256`. For a later step: `v1_checks.out` (the independent values) and
  `v1_classlevel_scan.out` (the correction track's context on RA-079 (v)).

*A fresh pair of eyes between the paper and the theorem — we read it together, and it holds.*
