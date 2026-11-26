edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T18:33:49Z
challenge_digest: 4876a19a163732fad02238d03e772c881d7ec6de77b23656008a4520b83c7830  lean-papers/RootAtlas/FixedPoints/Challenge.lean (equal to the brief's V₂ signature digest; read 2026-11-23T18:33:47Z)

# V₃ — row-independent pass, unit RA-FixedPoints (`RootAtlas/FixedPoints`) — part 1

Seat: general-purpose, Opus, a leaf, fresh context. Part 1 opened only the served source (frozen
copy `atlas-lean/editions/B1-PUB-served-source-4467dd95.md`), the served pdf (page 72 dumped to
scratch), `Challenge.lean` and `Solution.lean`. Both edition digests equal the brief's.

## 1. Sections read (whole), with line ranges

- §9 opening paragraph, l. 2988–2999 (context: the section's purpose, the q ∈ {4,5,6} frame).
- **§9.1 "The comparison, and the type it must have", l. 3001–3042, whole** — (9.1) l. 3005,
  (9.2) l. 3010, the type argument l. 3012–3020, (9.3) l. 3022–3024, the conjugacy/trace clause
  l. 3026–3027, (9.4) l. 3029–3030, l. 3032–3035, (9.5) l. 3037, l. 3039–3041. The section ends
  where §9.2 begins, l. 3043.
- Conventions leaned on: §1.5 "Notation and conventions", l. 278–297 (traces up to sign; PSL(2,ℝ)
  elements having trace only up to sign; φ = ½(1+√5) throughout, l. 291–292); §3, l. 744–750
  (the fixed-point form (C, D−A, −B) of a determinant-1 matrix (A B; C D)); §7, l. 2225–2232
  (the fixed points of M = (a b; c d) solve (7.4), c z² + (d−a) z − b = 0, l. 2228) — the paper's
  own statement of the Möbius convention used for boundary fixed points.
- Served pdf, physical page 72 (`pdftotext -layout -f 72 -l 72`): carries §9 opening, §9.1
  through l. 3035 and the start of (9.5); the printed displays (9.3) and (9.4) agree with the source.

## 2. Definitions and theorems of `Challenge.lean` against the page

**`A`** (Challenge l. 42) — `⟨!![2, 1; 1, 1], …⟩ : SL(2, ℤ)`. Paper l. 3023: "A \;=\; \begin{pmatrix} 2 & 1 \\ 1 & 1\end{pmatrix}, \qquad".
The paper's object, entry for entry; det 1, so an SL(2,ℤ) element whose PSL image is the paper's
A. No neighbour.

**`T`** — not defined in the unit; mathlib's `ModularGroup.T` (via `open ModularGroup`), which
the Challenge's convention block names as [[1, 1], [0, 1]]. Paper l. 3022: "$$T \;=\; \begin{pmatrix} 1 & 1 \\ 0 & 1\end{pmatrix}, \qquad".
The second matrix is pinned independently of `T`'s identity by the first conjunct of
`ra_095a_fp_conj` (below): with A as printed, the other common convention T = (1 0; 1 1) would give
T⁻¹AT = (3 1; −1 0), so the conjunct is false unless the product is the printed (1 1; 1 2). See note N2.

**`ra_095a_fp_A`** — `MulAction.fixedBy (OnePoint ℝ) (mapGL ℝ A) = {↑goldenRatio, ↑(-goldenRatio⁻¹)}`.
Paper l. 3027: "have trace $3$, while their fixed-point pairs are"; l. 3029: "$$\Bigl\{\varphi,\; -\varphi^{-1}\Bigr\} \qquad\text{and}\qquad"; l. 3032: "respectively. So "the endpoint is $\varphi$" is a statement about a chosen matrix, not about".
- Object: the paper's "fixed-point pair" of a hyperbolic matrix on ∂ℍ = ℝ ∪ {∞} (l. 3018) is the
  set of its boundary fixed points; the Lean equates the whole fixed set on `OnePoint ℝ` (= ℝ ∪ {∞})
  with the printed pair. That is the page's object, not a strengthening: "pair" asserts exactly
  these two and no others.
- Hand check against (7.4) (l. 2228): for (2 1; 1 1), z² − z − 1 = 0, roots ½(1 ± √5) = φ and
  −φ⁻¹; c = 1 ≠ 0, so ∞ is not fixed. Lean's set agrees.
- `(-Real.goldenRatio⁻¹ : ℝ)`: whichever way the unary minus and `⁻¹` associate, (−φ)⁻¹ = −(φ⁻¹),
  so the term is the printed −φ⁻¹.
- φ = `Real.goldenRatio` = ½(1+√5): the paper's φ (l. 291: "$\varphi$ denotes the golden ratio").
- Sign convention: no trace occurs in the statement. The paper works in PSL(2,ℤ) (l. 3026); the
  Lean states it for an SL(2,ℤ) lift. M and −M induce the same map of ℝ ∪ {∞}, so the fixed set
  of the lift is the fixed set of its PSL image — the statement holds for the paper's element
  whichever lift is meant. Clause by clause, the convention is the page's.
- Trap: no hypotheses. Clean.

**`ra_095a_fp_conj`** — `↑(T⁻¹ * A * T) = !![1, 1; 1, 2] ∧ fixedBy (mapGL ℝ (T⁻¹ * A * T)) = {↑((-1 + √5)/2), ↑((-1 - √5)/2)}`.
Paper l. 3024: "T^{-1}AT \;=\; \begin{pmatrix} 1 & 1 \\ 1 & 2\end{pmatrix}, \tag{9.3}$$"; l. 3030: "\Bigl\{\tfrac12(-1+\sqrt 5),\; \tfrac12(-1-\sqrt 5)\Bigr\} \tag{9.4}$$".
- First conjunct: the printed matrix equation of (9.3), exact in SL(2,ℤ) entries — the paper
  prints the matrix itself, not its class, so an exact equation (not "up to sign") is the page's.
  Hand check: AT = (2 3; 1 2), T⁻¹(AT) = (1 1; 1 2). True.
- Second conjunct: "respectively" assigns the second pair to T⁻¹AT; the Lean does. Hand check
  against (7.4): z² + z − 1 = 0, roots ½(−1 ± √5); c = 1, so ∞ not fixed. Lean's set agrees.
- The matrix whose fixed set is taken is the term `T⁻¹ * A * T` itself, the object the first
  conjunct identifies with the printed matrix — the statement is about the paper's matrix.
- Sign convention and PSL reading: as for `ra_095a_fp_A`. Trap: no hypotheses. Clean.

**Generality / deviation:** no statement is proved more generally than printed; no statement uses
the one sanctioned deviation (Theorem 8.10's m ≥ 1 belongs to another section).

**Statements: V3-CLEAN** — `A`, `ra_095a_fp_A`, `ra_095a_fp_conj` each say what the page prints.

## 2b. Printed formal statements of §9.1 that no theorem of this unit carries (report only)

- `V3-UNCARRIED` l. 3026–3027 — "the two matrices of (9.3) lie in one conjugacy class of $\mathrm{PSL}(2,\mathbb Z)$ and both" / "have trace $3$, while their fixed-point pairs are". The conjugacy is immediate by construction (the second matrix is the term T⁻¹AT); **tr A = tr T⁻¹AT = 3** is stated by no theorem of the unit.
- `V3-UNCARRIED` (9.2) l. 3010 — "$$\lambda_5 \;=\; 2\cos(\pi/5) \;=\; \tfrac12\bigl(1+\sqrt 5\bigr) \;=\; \varphi, \tag{9.2}$$". The unit takes φ = `Real.goldenRatio` by convention and does not state (9.2).
- `V3-UNCARRIED` l. 3012–3013 — φ "as an endpoint of the axis of the" / "trace-$3$ class on $X(1)$ — the class that realizes the systole (Remark 8.9)". In substance this is `ra_095a_fp_A` together with tr A = 3 (the item above); the systole clause rests on Remark 8.9 and is not carried here.
- `V3-UNCARRIED` l. 3019 — "a conjugate $\gamma$ carries the endpoint to $\gamma(\varphi)$" (equivariance of boundary fixed points under conjugation). (9.4) is its instance at γ = T⁻¹ (T⁻¹φ = φ − 1 = φ⁻¹ = ½(−1+√5)); the general clause is not stated.
- `V3-UNCARRIED` (9.5) l. 3037 — "$$\lambda_5 \;=\; \varepsilon_5, \tag{9.5}$$" — posed in §9.1, asserted by Theorem 9.1 in §9.2 (l. 3045); outside this unit's leg by the Challenge's own scope, listed for completeness.
- `V3-UNCARRIED` l. 3041 — "in §3; $\mathbb Q(\sqrt 5)$ has discriminant $5$.)" — a parenthetical fact, not carried.
(9.1) l. 3005 is a definition of notation, not a statement.

## 3. `Solution.lean`

Import lines (Solution l. 1, the only `import`):
```
import Mathlib
```
Mathlib only; no cross-unit import; it does not import the Challenge.

Restated declarations: extracted from each file (imports, `open`s, `namespace`/`end`, and the
docstring-plus-signature of `def A`, `theorem ra_095a_fp_A`, `theorem ra_095a_fp_conj`, through
`:= by` / the closing `⟩`) into scratch `decl-challenge.txt` and `decl-solution.txt`, 22 lines each;
`diff decl-challenge.txt decl-solution.txt` printed nothing, exit 0; both files sha256
`5e66d671c7b0ffcc421bd5b0e56f377147f50eccab22059740cf8df05f0bc38c`. Byte-identical.

Other declarations in `Solution.lean` (keyword census by `/usr/bin/grep -n -E '^(import|open|namespace|end|def|theorem|lemma|instance|notation|local|abbrev|noncomputable|set_option|attribute|variable|macro|scoped)'`):
four `lemma`s — `fp_infty_mem_iff`, `fp_coe_mem_iff`, `fp_A_coe`, `fp_conj_coe` — and nothing else:
no `instance`, no `notation`/`local notation`, no `attribute`, no `set_option`, no new `def`.
- `fp_coe_mem_iff` states the fixedness criterion for a finite point as
  c k² + (d − a) k − b = 0 with (a b; c d) the SL entries — exactly the paper's (7.4), l. 2228:
  "$$c\,z^2 \,+\, (d-a)\,z \,-\, b \;=\; 0, \tag{7.4}$$". If it compiles (via mathlib's
  `fixpointPolynomial_aeval_eq_zero_iff`), the GL action on `OnePoint ℝ` the statements use is the
  paper's Möbius action. It is a lemma about the action, not a redefinition of it.
- `fp_infty_mem_iff`: ∞ fixed iff c = 0 — the paper's reading (a hyperbolic element with c ≠ 0 has
  both fixed points finite).
- `fp_A_coe`, `fp_conj_coe`: entry computations; `fp_conj_coe` is the first conjunct verbatim.
Nothing proves a theorem by changing what it means. **Solution: V3-CLEAN.**

## Notes (open, for whom)

- N1 (for part 2 / the check-run reader): the action instance `OnePoint.instGLAction` and
  `ModularGroup.T` were read from the Challenge's convention block and my knowledge of mathlib,
  not from mathlib source (outside part 1's open set). The statements' truth is robust to the
  action's convention: both matrices are symmetric, so a transpose convention changes nothing, and
  `fixedBy g = fixedBy g⁻¹` in any action, so an inverse convention changes nothing either; and
  `fp_coe_mem_iff` (above) ties the action to (7.4) inside a compiled file.
- N2 (for part 2): `T` is mathlib's; the paper's T (l. 3022) enters only through it. The first
  conjunct of `ra_095a_fp_conj` pins the second matrix to the printed one whatever `T` is, so the
  fixed-set clause is about the paper's matrix in any case.
- N3 (locus, for the record keeper; not a finding): the docstrings' "pdf `e08954fc` p. 72" is the
  physical page; that page's printed folio reads 71.
- N4 (for part 2): the Challenge's module docstring cites `specs/RA-095a-fp.md §5` and
  `RootAtlas.Cyclotomic`'s `ra_095a_fixed_points` as the clause this unit restates; neither was
  opened in part 1, by the brief.

## Scan

Unit scan (`/usr/bin/grep -rn -i -E …` over `lean-papers/RootAtlas/FixedPoints/`): no output; exit 1.
Self-scan of this file (`/usr/bin/grep -c -i -E …`), run 2026-11-23T18:36:11Z: `0`; exit 1.

PART-1-CLOSED 2026-11-23T18:36:11Z

PART-2-OPENED 2026-11-23T18:37:13Z

# Part 2

Brief `units/FixedPoints/SEAT-V3-part2.md` read at sha256 `7b1353ceeeaf68b567652a8f247886d2c724de218e9f3643a11b8b140dbd3f9d` (prefix equal to the dispatch's `7b1353ceeeaf68b5`); `V3-NOTES.md` read at sha256 `1170ac5d2c782e04129c77cb855312f30975bc67bf6b63567e942eaff7f93eaa` (prefix equal). Opened in part 2: `V3-NOTES.md`, `RootAtlas/FixedPoints/formalization.yaml`, `specs/_V1-RA-FixedPoints.md`, `specs/_V2-RA-FixedPoints.md` (l. 45–88), `specs/_V3-RA-Cyclotomic.md` l. 74–86, `RootAtlas/Cyclotomic/Challenge.lean` l. 262–305, and mathlib at the pin (`git rev-parse HEAD` in `.lake/packages/mathlib` → `db584cd6d46c92f209a44c0f1c829460d327499d`, equal to the yaml's `mathlib_rev`). `_UNIT-RA-FixedPoints.md` and `BUILD-LOG.md`: V3-NOTES §(b) lists no line from either; not opened. No moved print: the source digest is the one every record cites.

## Part-1 errata (part 1 not edited; corrected here)

- E1. Part 1 §3 quotes (7.4) as "l. 2228"; the display stands at **l. 2227** (`/usr/bin/grep -n -F 'c\,z^2'` → `2227:`). The quote's text is right; its line number is one late. The range "l. 2225–2232" in part 1 §1 holds it.
- E2. Part 1 §1 gives §3's fixed-point form as "l. 744–750"; the sentence opens at **l. 743** ("To a matrix $M = …$ of"), the display (3.3) is l. 746, "the fixed-point form of $M$" l. 748. Read range 743–750.
Neither changes a judgment.

## The mark

The page prints no argument for (9.4): §9.1 states the two pairs (l. 3027–3032) and draws the type conclusion; no derivation follows. The paper's printed tool for boundary fixed points is §7's (7.4), l. 2225: "readings of (7.3) coincide. The fixed points of $M$ solve" with l. 2227 "$$c\,z^2 \,+\, (d-a)\,z \,-\, b \;=\; 0, \tag{7.4}$$". The Lean proof's shape: ∞ fixed iff c = 0 (`OnePoint.smul_infty_eq_self_iff`), a finite point fixed iff it is a root of c z² + (d − a) z − b (`fixpointPolynomial_aeval_eq_zero_iff`; `fixpointPolynomial` at the pin is `C (g 1 0) * X ^ 2 + C (g 1 1 - g 0 0) * X - C (g 0 1)`, `GeneralLinearGroup/FinTwo.lean:229–230`, which is (7.4) term for term), then each quadratic factored over ℝ into the printed roots. That is the computation (7.4) implies, applied to the two printed matrices.

V3-MARK RA-095a-fp — route: printed · beyond: false — agrees with the record (yaml l. 27–28 and proofs_phase l. 52–53: `route: "printed"`, `beyond: false`); "printed" read as: §9.1 prints the pairs without argument, and the proof takes the paper's own printed fixed-point equation (7.4), l. 2227, to them; nothing beyond the page is stated or used.

## §(b), each note one line

- `_UNIT-RA-FixedPoints.md` — no line listed; nothing open.
- `_V1` l. 10 (V1-DRIFT, locus only, clause end 3031 → 3032) — settled: the M-2 repair moved it; V₁-2 (`_V1` l. 102) reads 3032 at every surface, and part 1 read `Challenge.lean`'s docstrings as l. 3026–3032 and l. 3022–3032 at the signed digest.
- `_V1` l. 17 (the drift's line-by-line heading) — settled with l. 10; same repair.
- `_V1` l. 29 (the coordinator's note: the dispatch's leg line and `COORDINATOR.md`'s unit block give 3018–3030 / 3026–3030) — still open, for the coordinator (Orchestrator A): those dispatch surfaces end before l. 3032; whether they take an erratum line is record-keeping on the dispatch side, outside the unit's signed surface; it touches no statement. (V3-NOTES §(c) restates it; I did not open `COORDINATOR.md`, not named.)
- `_V1` l. 102 (the foot, read after judgment) — settled: confirms the repair; nothing else changed.
- `_V2` l. 53 (`## Drift` → "None.") — settled; nothing open.
- `BUILD-LOG.md` — no line listed; nothing open.
- My part-1 N3 (pdf p. 72 physical vs printed folio 71) — settled: `_V1` V₁-2 records physical pages as the RA lane's convention (RA-090 cites physical pages).
- My part-1 N4 (the reopening) — read `_V3-RA-Cyclotomic.md` l. 80: its V3-FINDING 1 is that `ra_095a_fixed_points` states roots of two hand-typed quadratics with the matrices and the action in no term. This unit answers it: `A` and `T⁻¹ * A * T` are terms, the action is mathlib's Möbius action on `OnePoint ℝ`, ∞ is excluded by the set equality. Settled for this unit; whether the signed neighbour `ra_095a_fixed_points` stays as signed beside it (V3-NOTES calls it "untouched") is open, for the wall.

## §(c), part-1 uncarried items 1–3 against the neighbour `Cyclotomic` (Challenge l. 262–305)

- Item 1 (l. 3026–3027, one PSL(2, ℤ) class and both trace 3) — carried: `ra_095a_one_class` (∃ g : SL(2, ℤ), g⁻¹·(2 1; 1 1)·g = (1 1; 1 2) ∨ = −(1 1; 1 2) — the PSL reading, ± as the page's convention) and `ra_095a_traces` (trace (2 1; 1 1) = 3 ∧ trace (1 1; 1 2) = 3), both on the literal printed matrices; `ra_095a_matrices` carries (9.3) itself. The literals are this unit's objects: `A`'s coercion is `!![2, 1; 1, 1]` by `rfl` (Solution `fp_A_coe`), and `T⁻¹ * A * T`'s is `!![1, 1; 1, 2]` by `ra_095a_fp_conj`'s first conjunct.
- Item 2 ((9.2), l. 3010) — carried: `ra_095a_lambda5` (`2 * Real.cos (π / 5) = (1 + Real.sqrt 5) / 2 ∧ (1 + Real.sqrt 5) / 2 = Real.goldenRatio`).
- Item 3 (l. 3012–3013, φ an endpoint of the axis of the trace-3 class on X(1), the systole class) — by none as a named statement in l. 262–305: in substance `ra_095a_fp_A` (this unit) with `ra_095a_traces`; the systole clause (Remark 8.9) is not carried in the lines read.

## N1 and N2, read at the pin

- N1 — settled: `OnePoint.instGLAction` is `(equivProjectivization K).mulAction (GL (Fin 2) K)` (`Mathlib/Topology/Compactification/OnePoint/ProjectiveLine.lean:128–129`), `equivProjectivization` t ↦ [t : 1], ∞ ↦ [1 : 0] (l. 85–86); its point forms `smul_some_eq_ite` (l. 151–153): g • k = (g₀₀k + g₀₁)/(g₁₀k + g₁₁), ∞ where the denominator vanishes, and `smul_infty_eq_ite` (l. 142–143): g • ∞ = g₀₀/g₁₀, ∞ when g₁₀ = 0 — z ↦ (az + b)/(cz + d), the page's action; no transpose or inverse, so the robustness argument of part 1 is not needed.
- N2 — settled: `ModularGroup.T := ⟨!![1, 1; 0, 1], _⟩` (`Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:829–830`), the T of l. 3022; `coe_T_inv : ↑(T⁻¹) = !![1, -1; 0, 1]` (l. 842).

## What part 2 changes in the part-1 reading

The V3-CLEAN verdicts on `Challenge.lean` and `Solution.lean` stand. Part-1 uncarried items 1 and 2 are uncarried by this unit only; the neighbour carries both. Item 3's systole clause stays uncarried in what I read. Errata E1, E2 above are locus-only.

## Scan (part 2)

Run 2026-11-23T18:38:40Z. Unit scan over `lean-papers/RootAtlas/FixedPoints/`: no output, exit 1. Self-scan of this file: `0`, exit 1.

PART-2-CLOSED 2026-11-23T18:38:43Z
