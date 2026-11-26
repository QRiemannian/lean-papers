edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 2026-11-23T11:15:27Z
pdf_read: e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T11:15:27Z (match; no page needed — every locus read from the source by `sed -n`)

# V₁ — spec fidelity, unit RootAtlas.LevelLaw (RA-022 · RA-030 · RA-033 · RA-059 · RA-060 · RA-068)

- Seat: V₁, Opus, effort high, fresh context, a leaf; brief `atlas-lean/units/LevelLaw/SEAT-V1.md`, sha256 `2001289460a90cb7ffb5861f1bb64eb6bdb27076bc322299f72186fb836b7582` (prefix `2001289460a90cb7` checked at seat start: match).
- Order: the paper first at every locus (l. 740–860, 860–1120, 1820–1910, 2165–2190), then `_UNIT-RA-LevelLaw.md` and the six specs.
- No git, no web, no Lean compiled. One scratch script, written from the paper and sharing no code with `scratch/M/fu.py`: `scratch/V1/check.py` → `scratch/V1/check.out` (run 2026-11-23T11:19:31Z).
- Report clock: 2026-11-23T11:20:50Z.

## Verdicts

| leg | theorem | verdict | parse |
|---|---|---|---|
| RA-022 | `ra_022_level_law_general` (beyond) | **V1-GREEN** | 0 over 100 |
| RA-022 | `ra_022_level_law` (the print) | **V1-GREEN** | 0 over 100 |
| RA-030 | `ra_030_kernel_minimal` | **V1-DRIFT** (stronger) | 0 over 100 |
| RA-030 | `ra_030_not_only` | **V1-GREEN** | 0 over 100 |
| RA-033 | `ra_033_degree_dichotomy` | **V1-GREEN** | 0 over 100 |
| RA-033 | `ra_033_families` | **V1-GREEN** | 0 over 100 |
| RA-033 | `ra_033_eight` | **V1-GREEN** | 0 over 100 |
| RA-059 | `ra_059_conductor` | **V1-DRIFT** (weaker) | 0 over 100 |
| RA-059 | `ra_059_fundamental_unit` | **V1-GREEN** | 0 over 100 |
| RA-060 | `ra_060_length_reading` | **V1-GREEN** | 0 over 100 |
| RA-060 | `ra_060_companion` | **V1-GREEN** | 0 over 100 |
| RA-068 | `ra_068_vacuous` | **V1-GREEN** | 0 over 100 |
| RA-068 | `ra_068_seventeen` | **V1-GREEN** | 0 over 100 |

13 theorems: 11 GREEN, 2 DRIFT (on two legs: RA-030, RA-059). 0 CC. The parse check was run per spec file (`0 Lean line(s) over 100 code points` on each of the six). The full verdict lines are appended to each spec under `## V₁`.

## The drifts

**RA-030 · `ra_030_kernel_minimal` — STRONGER than the print, under `beyond: false`.**
- Printed (l. 1027–1029): "The squarefree part $p$ of $t+2$ … is the **minimal** admissible level of the trace equation".
- Spec: `∀ Q n, 0 < Q → 0 < n → Q * n ^ 2 = t + 2 → (∃ s : ℕ, Q = p * s ^ 2) ∧ p ≤ Q`.
- Rem 3.10 does not print the first conjunct ("every admissible level is p · square"), and neither do (3.37) nor Prop 3.9. Minimality is `p ≤ Q`, with p admissible by `h₀`. The conjunct is true (check.py: 0 violations over 3 ≤ t ≤ 500), and it is the inventory row's own reading (CLAIM-INVENTORY v0.3 l. 136, "Q = p·square ≥ p"). That is a fact for the level above: M followed the design row. **Back to M:** drop the conjunct from the statement and keep it as the in-unit lemma the proof already plans, or the level above rules the leg beyond.
- The range reading is confirmed, not drift. The head clause is printed unqualified, so the universal statement is the print's claim. "over levels $N \le 60$" reports the check. "the minimality of the kernel level over the stated range" (l. 1034) names what survives the remark and does not narrow the head. That is RC-12's family: understated, not wrong.

**RA-059 · `ra_059_conductor` — WEAKER by one printed identification.**
- Printed (l. 1875–1876): "The order of discriminant $32$ is $\mathcal O_{32} = \mathbb Z[2\sqrt 2] = \mathbb Z + 2\,\mathbb Z[\sqrt 2]$".
- Spec: O₃₂ is *defined* as `Subring.closure ({⟨0, 2⟩} : Set (ℤ√2))` (= ℤ[2√2]), and only `z ∈ … ↔ Even z.im` (the second equality) is stated. "The order of discriminant 32" is read as a name (spec §3, §6).
- The paper's O₃₂ is introduced by the description "the order of discriminant 32" (the phrase is load-bearing in the paper: l. 181 uses it to carry the no-norm-−1 claim). Defining O₃₂ by its right-hand side turns the first printed equality into a definition, so the paper's object is reached by the description that makes the statement easier.
- **Back to M:** add a clause that carries the discriminant, or the level above rules the name reading (the leg is then GREEN as it stands). One cheap form uses the standard O_Δ = ℤ[(Δ + √Δ)/2]. Here (32 + √32)/2 = 16 + 2√2 = ⟨16, 2⟩, so the clause is `Subring.closure ({⟨16, 2⟩} : Set (ℤ√2)) = Subring.closure ({⟨0, 2⟩} : Set (ℤ√2))`, with that definition then checked like any other.
- Everything else in the theorem is confirmed: (6.8); `IsFundDisc 8` with (f, D₀) = (2, 8) the only factorisation (check.py: `[(2, 8)]`); (6.9)'s second equality; (6.10).

## CCs
None. Every printed statement of the six legs is true in the served source as read:
- Thm 3.3 (3.11)–(3.14) over the 28-member population: 0 failures.
- Prop 3.13's dichotomy: no t ≥ 3 has both t ± 2 square or t² − 4 square.
- Prop 6.2's (6.11)–(6.12) argument is sound.
- Rem 6.3 holds at t = 3: D = 5, (u, v) = (1, 1).
- (6.27) holds at all 28 members, D = 17 at (8, 2).
- M marked none; I add none.

## Splits
**V1-SPLIT-OK.** M made no split, and none was needed: each leg's several theorems are one printed object's clauses (RA-033's three, RA-059's two, RA-060's two, RA-068's two) and sit together in one spec.

## Definitions table (all written once at `RA-022.md` §3)

| definition | paper's defining locus | verdict | why it is the paper's object |
|---|---|---|---|
| `IsFundDisc D` | "fundamental discriminant", l. 787 (and l. 1874) | confirmed | The standard positive fundamental discriminant (D ≡ 1 mod 4 squarefree, or 4m with m ≡ 2, 3 mod 4 squarefree). It admits D = 1, which every user excludes by `1 < D` or by numerals. |
| `IsUnitPair D x y` | (3.9), (3.15), l. 789, 803–805 | confirmed | x² − Dy² = ±4: for fundamental D these are exactly the units (x + y√D)/2 of the maximal order, with parity forced. Not the Pell ±1 form, which would miss φ at D = 5. |
| `IsFundUnit D u v` | "fundamental unit", l. 787–788 | confirmed | A unit > 1 that generates every unit up to sign (zpow, k ∈ ℤ). It is unique, so it is the paper's ε_D and not a neighbour such as "some unit > 1". No hypothesis is hidden in the body. |
| `floorN p n` | (3.5), l. 755–756 | confirmed | It is (1/√p)[[np, −1],[p, 0]] = Tⁿw_p literally. Trace n√p > 0 and det 1. It is independent of Rem 3.2's "w₁ = id". |
| `IsLargerEigenvalue M μ` | "λ_N its larger eigenvalue", Prop 3.13, l. 1094–1095 | confirmed | `HasEigenvalue (toLin' M) μ` together with maximality over the real eigenvalues. This is (3.17)'s root with the + sign, not a bare charpoly root. |

**Legs graded A in the unit block that now carry a definition** (a fact for the level above, not a drift):
- **RA-033** carries `IsFundDisc`, `IsUnitPair` (through `IsFundUnit`), `IsFundUnit`, `floorN` and `IsLargerEigenvalue`.
- **RA-059** carries `IsFundDisc` and `IsLargerEigenvalue`.
- **RA-068** carries `IsFundDisc`, `IsUnitPair` and `IsFundUnit`.
- RA-030 carries none (only mathlib's `Squarefree`).
- RA-060 is graded A-local [Len] but also carries the Fd-class definitions (`IsFundDisc`, `IsFundUnit`) plus `floorN` and `IsLargerEigenvalue`, so its key list reads narrower than its definitions.

## Conventions confirmed
- **Sign.** Every leg takes the positive-trace representative of the PSL(2,·) class:
  - N of (3.5), with trace n√p;
  - X(1) at t = 6 and t = 3 by trace +6 and +3;
  - λ is that matrix's larger eigenvalue, > 1, which matters for `Real.log` = log |x| in RA-060.
- **u and v.**
  - u, v > 0 in the printed forms (ε_D > 1 with norm ±1).
  - RA-022's general form puts u, v in ℕ. Over ℤ² the form would be false at u < 0, because ½(u + v√D) is then the smaller eigenvalue.
- **Trace.** Tr = the field trace ε² + ε'² (RA-022). In the +1 family, t = Tr ε_D = u (RA-033's eight): this is the unique reading under which the printed λ_N = √ε_D holds, and it matches the Verification's D = 12, t = 4.

## Ranges and populations
- **Rem 3.10 (RA-030).** "over levels N ≤ 60" reports the check. The spec's universal reading is the print's head clause, not a strengthening (see the drift paragraph). RC-12 applies: understated, not wrong. No `count_held`.
- **Prop 3.13 (RA-033).** The eight discriminants are exactly the print's list, which the statement itself points to (l. 1105 → l. 1109). No completeness is claimed, matching "each of eight". I reproduced independently that they are all the norm +1 fundamental D ≤ 57.
- **Rem 6.11 (RA-068).** The spec reads the population exactly as printed (fundamental, 5 ≤ D ≤ 204, N(ε_D) = −1; l. 828–829), which is no stronger. The count 28 is left to RA-023. I reproduced 28 members, with the D = 17 and D = 73 rows at (8, 2) and (2136, 250).

## The trap
No statement assumes its own hard step:
- The level, rung, uniqueness, integrality and eigenvalue in RA-022 are conclusions.
- `hp`/`h₀`/`htpn` define (p, n) as (3.4) does.
- `1 < D` is the print's "fundamental unit" (real quadratic). With D = 1 the hypotheses are already inconsistent, since ε = ±1 fails `1 < ε`.
- RA-060 proves the floor's eigenvalue inside rather than assuming it.

## Names (spot-run, `tools/ledger_names.py`, 2026-11-23T11:19:11Z, on the names the statements depend on)
```
Squarefree	FOUND _root_ Mathlib/Algebra/Squarefree/Basic.lean:42
Real.sqrt	FOUND Real Mathlib/Analysis/Real/Sqrt.lean:112
Matrix.toLin'	FOUND Matrix Mathlib/LinearAlgebra/Matrix/ToLin.lean:386
Module.End.HasEigenvalue	FOUND Module.End Mathlib/LinearAlgebra/Eigenspace/Basic.lean:425
Nat.ModEq	FOUND Nat Mathlib/Data/Nat/ModEq.lean:36
IntermediateField.adjoin	FOUND IntermediateField Mathlib/FieldTheory/IntermediateField/Adjoin/Defs.lean:34
Module.finrank	FOUND Module Mathlib/LinearAlgebra/Dimension/Finrank.lean:62
IsSquare	FOUND _root_ Mathlib/Algebra/Group/Even.lean:57
Finset	FOUND _root_ Mathlib/Data/Finset/Defs.lean:75
Zsqrtd	FOUND _root_ Mathlib/NumberTheory/Zsqrtd/Basic.lean:33
Zsqrtd.norm	FOUND Zsqrtd Mathlib/NumberTheory/Zsqrtd/Basic.lean:420
Subring.closure	FOUND Subring Mathlib/Algebra/Ring/Subring/Basic.lean:472
Units	FOUND _root_ Mathlib/Algebra/Group/Units/Defs.lean:49
Matrix.map	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Defs.lean:134
Matrix.det	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean:60
Matrix.trace	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Trace.lean:45
Real.log	FOUND Real Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:44
Real.goldenRatio	FOUND Real Mathlib/NumberTheory/Real/GoldenRatio.lean:37
Even	AMBIGUOUS 2 sites
```
- The root `Even` is generated by `@[to_additive]` on `def IsSquare` (Mathlib/Algebra/Group/Even.lean:55–57, read at the pin). The `ℤ√` notation is `prefix:100 "ℤ√" => Zsqrtd` (Zsqrtd/Basic.lean:40).
- `Int.cast` is core Lean, as the spec says, and was not re-run.

## "Print-only" greps
No spec of the six says that a clause is print-only or not in the record. `/usr/bin/grep -n -i -E 'print-only|not in the record|print only'` over the six specs returned 0 hits (exit 1), so no `Papers/B1/` grep was owed.

## Scan
The brief's scan command (`/usr/bin/grep -c -i -E` with the brief's pattern) over the seven files I wrote or appended to:
run 2026-11-23T11:21:40Z, exit 1 (the clean exit):
```
RA-022.md:0
RA-030.md:0
RA-033.md:0
RA-059.md:0
RA-060.md:0
RA-068.md:0
_V1-RA-LevelLaw.md:0
```

## Files written
- Appended a `## V₁` section to each of `lean-papers/specs/RA-022.md`, `RA-030.md`, `RA-033.md`, `RA-059.md`, `RA-060.md` and `RA-068.md`.
- Wrote `lean-papers/specs/_V1-RA-LevelLaw.md` (this file).
- Scratch: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/LevelLaw/scratch/V1/check.py` and `check.out`.

*A fresh pair of eyes between the paper and the theorem — two narrow drifts back to M, the rest carried; we carry the unit together.*

## V₁-2 (repair loop 1)

edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 2026-11-23T11:28:50Z

*Seat V₁-2, brief `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/LevelLaw/SEAT-V1-2.md` (sha256 `6ab1529b19547953eb58fc2cea07e5eb27d1040be0425cb0fe80c80cabe7dbaa`, checked at seat start 2026-11-23T11:28:37Z); first brief `SEAT-V1.md` sha256 `2001289460a90cb7…` match; pdf `root-atlas-modular-neighborhood.pdf` sha256 `e08954fc5b59…` match. Scope: `ra_030_kernel_minimal`, `ra_059_conductor` (the two theorems M-2 revised).*

### Verdicts (appended to each spec after its `SPEC-REVISED` line)
| leg | theorem | verdict | clock | parse |
|---|---|---|---|---|
| RA-030 | `ra_030_kernel_minimal` (revised) | V1-GREEN | 2026-11-23T11:30:35Z | 0 Lean line(s) over 100 code points |
| RA-059 | `ra_059_conductor` (revised) | V1-GREEN | 2026-11-23T11:30:35Z | 0 Lean line(s) over 100 code points |

Out of scope and unchanged: `ra_030_not_only`, `ra_059_fundamental_unit` (V1-GREEN at 11:20:30Z). `diff scratch/M/probe.lean scratch/M-2/probe.lean` touches only the two revised theorems (RA-030: docstring + conclusion; RA-059: docstring + the four added lines 115–118); a verbatim-containment check of every Lean block of both specs in `scratch/M-2/probe.lean` finds both GREEN theorems and both revised theorems verbatim, and neither superseded §5 form. M-2's probe elaborated with `sorry` warnings only, exit 0 (`scratch/M-2/probe.out`, run 11:24:41Z–11:25:06Z); this seat compiled nothing.

### Reasons
- **`ra_030_kernel_minimal` — GREEN.** Printed: "The squarefree part p of t+2 … is the **minimal** admissible level of the trace equation" (l. 1027–1029). Revised: `(0 < p ∧ 0 < n₀ ∧ p * n₀ ^ 2 = t + 2) ∧ ∀ Q n : ℕ, 0 < Q → 0 < n → Q * n ^ 2 = t + 2 → p ≤ Q` — p is an admissible level ((3.37) at (p, n₀)) and no admissible level is smaller. The first V₁'s drift (the unprinted conjunct `∃ s, Q = p * s ^ 2`) is answered: that fact is now only the named proof-plan lemma. No new drift: hypotheses as before ((3.4), l. 753–754; the §3 trace, l. 752); nothing assumes the minimality; the range reading stands as the first V₁ confirmed it. `check2.py`: 3 ≤ t ≤ 2000, 0 violations.
- **`ra_059_conductor` — GREEN.** Printed: "The order of discriminant 32 is O₃₂ = ℤ[2√2] = ℤ + 2ℤ[√2]" (l. 1875–1876). Revised: existence `∃ B C : ℤ, ⟨0,2⟩² + B·⟨0,2⟩ + C = 0 ∧ B² − 4C = 32` and uniqueness `∀ ω : ℤ√2, (∃ B C, ω² + Bω + C = 0 ∧ B² − 4C = 32) → Subring.closure {ω} = Subring.closure {⟨0, 2⟩}`, then the unchanged {im even} clause. The definite article is carried whole, so the first equality of (6.9) is asserted rather than definitional — the first V₁'s drift is answered. The discriminant is the paper's object: B² − 4C of ω's monic (minimal) quadratic is the discriminant of ℤ[ω], matching the paper's D = t² − 4 = f²D₀ ((2.12), l. 437–441) and its conductor as index in the maximal order (l. 3577–3578); l. 181 names the same ring by the same phrase. Both added clauses are true (ω = a + b√2, b ≠ 0 ⇒ B² − 4C = 8b² ⇒ b = ±2; ω ∈ ℤ impossible; `check2.py` |a|, |b| ≤ 80: 322 hits, 0 in ℤ, 0 with |b| ≠ 2; existence (0, −8)). Ambient ℤ√2 is the print's own (6.9); other fields are excluded by the factorisation conjunct through disc = f²D₀, used and not restated, as in the print. Not stronger than the print: uniqueness is what "the" prints.

### Conventions and definitions confirmed
- RA-030: none enters (ℕ only). Admissible level = (3.37) (Q, n > 0, Q not forced squarefree, l. 996). Squarefree part = (3.4), unique.
- RA-059: discriminant of an order = B² − 4C of a monic generator's quadratic (inline, no new definition); `IsFundDisc` unchanged (RA-022 §3, confirmed by the first V₁). No new definition on either leg.

### Names (`tools/ledger_names.py`, 2026-11-23T11:29:59Z)
```
Subring.closure	FOUND Subring Mathlib/Algebra/Ring/Subring/Basic.lean:472
Zsqrtd	FOUND _root_ Mathlib/NumberTheory/Zsqrtd/Basic.lean:33
IntCast	NOT FOUND
Zsqrtd.re_intCast	FOUND Zsqrtd Mathlib/NumberTheory/Zsqrtd/Basic.lean:249
Zsqrtd.im_intCast	FOUND Zsqrtd Mathlib/NumberTheory/Zsqrtd/Basic.lean:252
Zsqrtd.intCast_val	FOUND Zsqrtd Mathlib/NumberTheory/Zsqrtd/Basic.lean:254
Squarefree	FOUND _root_ Mathlib/Algebra/Squarefree/Basic.lean:42
Zsqrtd.instCommRing	NOT FOUND
Zsqrtd.commRing	FOUND Zsqrtd Mathlib/NumberTheory/Zsqrtd/Basic.lean:164
Zsqrtd.ofInt	FOUND Zsqrtd Mathlib/NumberTheory/Zsqrtd/Basic.lean:49
Zsqrtd.addGroupWithOne	FOUND Zsqrtd Mathlib/NumberTheory/Zsqrtd/Basic.lean:159
```
`IntCast` is core Lean (the classifier indexes Mathlib only); the instance the coercion `(B : ℤ√2)` uses is `intCast := ofInt`, Zsqrtd/Basic.lean:162, inside `Zsqrtd.addGroupWithOne`. `Zsqrtd.instCommRing` was my guess; the pin's name is `Zsqrtd.commRing`.

### Greps
`/usr/bin/grep -rn 'order of discriminant' Orchestrator/Papers/B1/` — root `Orchestrator/Papers/B1/`, 6 hits (B1-PUB.md l. 181, l. 1875; B1-FULL.md l. 180, l. 1844; section-1.md l. 172; section-6.md l. 66), all uses of the phrase, none a definition. `/usr/bin/grep -c -i 'discriminant'` on `B1-PUB.md`: 61.

### Scratch
`Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/LevelLaw/scratch/V1-2/check2.py` and `check2.out` (run 11:30:19Z–11:30:20Z).

### Scan
The brief's scan command over the three files appended to, run 2026-11-23T11:31:20Z, exit 1 (the clean exit); the two scratch files read 0 as well:
```
RA-030.md:0
RA-059.md:0
_V1-RA-LevelLaw.md:0
```

### Files appended to
- `lean-papers/specs/RA-030.md` — one `V1:` line after the `SPEC-REVISED` line.
- `lean-papers/specs/RA-059.md` — one `V1:` line after the `SPEC-REVISED` line.
- `lean-papers/specs/_V1-RA-LevelLaw.md` — this section.

*Both repairs land on the print; the unit's two drift legs return GREEN — we carry it on together.*
