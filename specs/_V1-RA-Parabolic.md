edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T11:06:33Z

# V₁ — spec fidelity, unit RA-Parabolic (legs RA-103, RA-104, RA-113)

- brief: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Parabolic/SEAT-V1.md` (sha256 `ca8d5853a254fbe10387d485d2777f91ea4ff5f6321e87fb6e45d637e10be244`, read 2026-11-23T11:06Z)
- source `Orchestrator/Papers/B1/draft/B1-PUB.md` sha256 `4467dd95…1dc5` and pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf` sha256 `e08954fc…e00f` — **both equal to the brief's digests and to the digests the specs carry**.
- order of reading: the paper first (l. 3260–3350, 3640–3690, 735–775, 440–456, 1150–1160, 1614–1624, 2195–2215, 2614–2666, 276–286), then the specs, then `_UNIT-RA-Parabolic.md`.
- pdf pages by `pdftotext -layout` (scratch `root-atlas-v1.txt`): Prop 10.1 and Steps 1–3 p. 78; (10.3), Rem 10.2, the definition of primitive, Cor 10.3 p. 79; §11.5 "Products of two parabolics" and (11.11) p. 86 — the specs' page numbers stand.
- verdict clock: 2026-11-23T11:11:23Z (the clock on each appended line).

## Per-leg verdicts

| leg | verdict | one-line reason | line check (last line) |
|---|---|---|---|
| RA-103 | **V1-GREEN** | Prop 10.1 and (10.1)–(10.3) as printed; class clauses in PSL(2,ℤ), step clauses in SL(2,ℤ), as the print places them; "parabolic" = non-scalar, discriminant 0 (the paper's operative meaning) | `0 Lean line(s) over 100 code points` |
| RA-104 | **V1-GREEN** | Rem 10.2 in PSL(2,ℝ) and GL(2,ℤ), Cor 10.3 in PSL(2,ℤ) with "primitive" written inline faithfully on the quantified elements | `0 Lean line(s) over 100 code points` |
| RA-113 | **V1-DRIFT** | weaker at "The minimal hyperbolic element" (the definite article — uniqueness of the least-trace class — is not carried) | `0 Lean line(s) over 100 code points` |

Splits: M made none (`_UNIT-RA-Parabolic.md` §Legs, "Splits: none"); confirmed for all three legs — no `V1-SPLIT-OK` / `V1-SPLIT-WRONG` to give.

## The checks, per leg

**Grade A (no new definition).** Over each spec's one ```` ```lean ```` block, a regex for lines opening with `def`/`abbrev`/`structure`/`class`/`instance`/`notation`/`macro`/`syntax`: RA-103 `0`; RA-104 `1` — the line `class is a proper power in PSL(2,ℤ)). -/`, which is the continuation of the docstring of `ra_104_primitive`, not a declaration (a false positive of the regex); RA-113 `0`. Theorem counts 8 · 7 · 5, equal to `_UNIT-RA-Parabolic.md`. T′ is written `S * T⁻¹ * S⁻¹` in place; "primitive" is written inline (RA-104).

**The trap.** Hypotheses carried by any theorem: `hn : n ≠ 0` and `h : g * T ^ n * g⁻¹ = T ^ m` (ra_103_eq_10_2 — the printed antecedent "If g Tⁿ g⁻¹ = Tᵐ", with n ≠ 0 from the proposition's index); `hn hm : n, m ≠ 0` (ra_103_isConj_iff — the print's index set); `hl : l ≠ 0` (ra_104_rescale — what diag(λ, λ⁻¹) requires); `h : 0 < n * m` (ra_104_collapse — "n > 0 together and n < 0 together"); `h0 h1 h2` (ra_104_power — "every other class"). None is a step of the proof; none is a statement the paper proves. RA-113's theorems carry no hypothesis.

**No cross-unit import.** Each Challenge imports `Mathlib` only; RA-104 and RA-113 restate nothing from RA-103 as a hypothesis (RA-104 §6 and RA-113 §6 say so; read and confirmed in the Lean).

**Names.** Re-run of the classifier on the load-bearing names, 2026-11-23T11:10:36Z, from `<repo>` (raw: scratch `names-v1.out`):
```
Matrix.IsParabolic	FOUND Matrix Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/FinTwo.lean:40
Matrix.IsHyperbolic	FOUND Matrix Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/FinTwo.lean:137
Matrix.IsElliptic	FOUND Matrix Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/FinTwo.lean:140
Matrix.SpecialLinearGroup.mapGL	FOUND Matrix.SpecialLinearGroup Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/Defs.lean:284
OnePoint.instGLAction	FOUND OnePoint Mathlib/Topology/Compactification/OnePoint/ProjectiveLine.lean:128
Matrix.ProjectiveSpecialLinearGroup	FOUND Matrix Mathlib/LinearAlgebra/Matrix/ProjectiveSpecialLinearGroup.lean:33
```
Definitions read at the pin (FinTwo.lean l. 40, 137, 140): `IsParabolic m := m ∉ Set.range (scalar _) ∧ m.discr = 0`; `IsHyperbolic m := 0 < m.discr`; `IsElliptic m := m.discr < 0`. With det = 1, discr = trace² − 4, so these are the paper's |t| = 2 (non-scalar), |t| > 2, |t| < 2 of l. 1154–1155. `ProjectiveSpecialLinearGroup` is `SpecialLinearGroup n R ⧸ Subgroup.center (SpecialLinearGroup n R)` (l. 33–34) — the paper's PSL.

**"Print-only".** `/usr/bin/grep -n -i -E 'print-only|not in the record|print only'` over the three specs and `_UNIT-RA-Parabolic.md`: 0 hits (exit 1). No spec or summary says a printed clause is print-only or not in the record, so no root grep over `Orchestrator/Papers/B1/` is owed for any leg.

**Quotes.** Every blockquote line and every double-quoted run of 12+ characters in the three specs was counted with `/usr/bin/grep -c -F '<run>' Orchestrator/Papers/B1/draft/B1-PUB.md` (script and output: scratch `quotes.py`, `quotes.out`). All 29 blockquote lines read `1`. The double-quoted runs that do not read `1` are findings, none a misquote:
- **line-wrapped in the source** (verbatim once the source's line break, and for blockquotes its `> ` marker, is joined; whitespace-flattened count `1`): "an infinity of repetition rather than of distinct structure" (RA-103 §6); "The minimal hyperbolic element is a product of one letter from each", "the shortest closed geodesic above it" (RA-113 §3, §6); "of the classes of Proposition 10.1" (RA-104 §3, §6 — inside the corollary's blockquote, across `Proposition\n> 10.1`).
- **Unicode transliterations of the LaTeX source** (the printed words, with `$T^{\,n}$` written Tⁿ etc.; each checked by eye against the cited line): RA-103 "The classes at t = 2", "represented bijectively by Tⁿ, n ∈ ℤ∖{0}", "the single trace value t = 2 carries infinitely many classes", "Tⁿ is conjugate to Tᵐ if and only if n = m", "T is not conjugate to T⁻¹", "impossible in SL(2,ℤ)"; RA-104 "In PSL(2,ℝ) there are exactly two parabolic classes", "rescales n by λ² > 0", "collapses all n > 0 together and all n < 0 together", "merges n with −n"; RA-113 "the last two of trace 3 and 1", "an elliptic element of order 3", "a parabolic fixing 0", "lying in the class of T⁻¹", "The two shortest nontrivial products of two parabolics fixing ∞ and 0".
- **paraphrases marked as quotes** (elided, not verbatim): RA-103 "for g ∈ SL(2,ℤ)" (l. 3287–3288 prints "For $g = \left(\begin{smallmatrix} a & b \\ c & d\end{smallmatrix}\right) \in \mathrm{SL}(2,\mathbb Z)$"); RA-103 "c = 0 … a = d = ±1, so a² = 1 … m = a²n = n" (an ellipsis-joined transliteration of l. 3295–3298); RA-104 "merges n with −n … determinant −1". Separately, RA-103 "every trace value of X(1) carries finitely many primitive classes" is a line-wrapped transliteration that reads twice in the flattened source (l. 244 and l. 3272–3273, the latter in the range the spec cites), so it is not unique in the source.
- the remaining zero-count runs are regex artefacts (text between two unrelated quotation marks), not quotes.
None changes a verdict; none sends a leg back.

## The drift (RA-113)

- **Printed words** (B1-PUB.md l. 3666–3667, sha256 `4467dd95…1dc5`; pdf p. 86): "The minimal hyperbolic element is a product of one letter from each", and the same definite claim at l. 3675–3676, "the shortest closed geodesic above it". The paper's own Table 2.2, row t = 3 (l. 455), prints h⁺(5) = 1 and "oriented" 1 — one class at the least hyperbolic trace — which is what the definite article asserts; l. 1617 names 3 "the minimal hyperbolic trace of the modular group".
- **The spec's words** (`ra_113_minimal_hyperbolic` and RA-113 §3 item 4): "T T′ is hyperbolic and has least |trace| among hyperbolic elements" — "every hyperbolic g ∈ SL(2,ℤ) has |trace g| ≥ 3 = trace(T T′)".
- **How they differ.** The spec proves that *a* minimal hyperbolic element is a product of one letter from each class; the print says *the* minimal hyperbolic element is. The missing content is the uniqueness, up to conjugacy in PSL(2,ℤ), of the least-|trace| hyperbolic class (equivalently: every hyperbolic element of least |trace| is such a product, since the two letter classes are conjugation-closed). Weaker than printed.
- **For M (one way among others):** add a clause that every hyperbolic g ∈ SL(2,ℤ) of least |trace| has PSL(2,ℤ) image conjugate to [T T′] — or the ∀-form "is a product of a conjugate of [T] and a conjugate of [T⁻¹] in PSL(2,ℤ)" — or split it off as its own sub-leg. It is true in the served edition (h⁺(5) = 1), so this is not a CC; it is printed, so it is not `beyond`. One thing for the coordinator to weigh beside it: §11.5 gives no proof of the uniqueness — the paper's support is Table 2.2's machine count — so the clause may be the hardest of the leg for L.
- **Accepted as unclaimed** (RA-113 §6): "The two shortest nontrivial products of two parabolics fixing ∞ and 0" — the print's "two" does not match the four letter-length-two products T^±1 T′^±1 (traces 3, 1, 1, 3, falling into three PSL(2,ℤ) classes, since an order-3 element and its inverse are not conjugate there) without an identification the paper does not state; the arithmetic it lands on (traces 3 and 1) is carried for the two printed products. "Shortest closed geodesic" as length rather than trace: the paper's own convention (l. 283–285, trace and length statements "determine each other") makes the trace clause its carrier — only the definite article is missing, as above.

## The CCs

None. M marked none (`_UNIT-RA-Parabolic.md`, "CC-CANDIDATE: none"); I agree for all three legs, with one observation the wall may want to see:

- **Observation, not a CC on any leg — l. 1154–1155's trichotomy.** "An element of $\mathrm{PSL}(2,\mathbb R)$ is elliptic, parabolic or hyperbolic according as $|t| < 2$, $|t| = 2$ or $|t| > 2$" omits the customary non-identity qualifier, and the same reading recurs at l. 1620 ("parabolic elements $|t| = 2$; the three cases are exhaustive"), (8.3) at l. 2628, and §10's opening, l. 3268–3269 ("At $t = 2$, where the elements are parabolic, the conjugacy classes are indexed by a nonzero integer"). Read literally, the identity would be parabolic, Prop 10.1's bijection would miss one class and Rem 10.2's PSL(2,ℝ) count would be three. I judge l. 1154 the standard trichotomy stated without its qualifier and not the operative definition of §10: Prop 10.1's own index excludes n = 0, and its Step 3 opens "A parabolic $P$ fixes a unique point" (l. 3304), which the identity does not. Under that operative meaning — mathlib's `IsParabolic`, which M adopted — RA-103 and RA-104 are true as printed. If the wall reads l. 1154 as governing §10, both legs become CC candidates by the one-line defect M named; a wording erratum at l. 1154 (a non-identity qualifier) would close the question either way.

## Scan

Self-scan, run after the last write (output pasted in the return):
the brief's scan command (SEAT-V1.md §"Scan line", its pattern not copied here because the pattern names the retired words) over RA-103.md, RA-104.md, RA-113.md and this file. A first run hit this file once, at the pattern copied into this section; the section was rewritten and the scan run again.

## Files written

- `lean-papers/specs/RA-103.md`, `RA-104.md`, `RA-113.md` — one `V1:` line appended to each, nothing else changed. Append-only witnessed: the pre-append sha256 of each (`8893baba…9642` · `a8ef51fc…fd0a` · `2abb6e19…be87`, sizes 16339 · 13060 · 12906 bytes, scratch `specs-pre-append.sha256`) equals the sha256 of the same-length prefix of the appended file.
- `lean-papers/specs/_V1-RA-Parabolic.md` (this file).
- scratch, `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Parabolic/scratch/V1/`: `quotes.py`, `quotes.out` (the quote counts), `names-v1.out` (classifier re-run), `root-atlas-v1.txt` (pdf text for pages), `specs-pre-append.sha256`. A later step needs none of them to proceed; `quotes.out` is the evidence for the quote findings above.
- Departure from the brief, recorded: at ≈11:11Z I ran one read-only `git status --short specs/` in `lean-papers/` while checking the specs' tails (the brief says no git); it wrote nothing. My own appended line in RA-113 was corrected once in place (the Table 2.2 line number, 454 → 455); M's bytes are untouched (prefix digest re-read after the correction: `2abb6e19…be87`).

V1 (unit) 2026-11-23T11:11:23Z

## V₁-2 (RA-113, after the M-2 repair)

edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T11:19:46Z

- brief: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Parabolic/SEAT-V1-2.md` (sha256 `2de851942fab6465…a754`), governed by `SEAT-V1.md` (sha256 `ca8d5853…e244`, read whole). Both digests equal to the brief's; the source and pdf digests equal to the brief's and to the spec's header. Spec read: `RA-113.md` sha256 `ae63fc8fdf22b758622e70262968bedfbca461f5c3bb1c6ea04e4885e88f468b` (17928 bytes), equal to the brief's.
- order of reading: the print first (l. 3640–3700, 740–770, 3270–3345, 275–285, 1150–1158, 440–456, 1612–1622, 2200–2222, 466–490, 2445–2450, 2664–2680, 2780–2795), then the spec, then this file's V₁ section (it sits at the spec's foot and here, so it was read; the reasoning below was done from the print).
- pdf: `pdftotext -layout`, 99 pages; §11.5, "Products of two parabolics" and (11.11) on p. 86 — the spec's page stands.

| leg | verdict | one-line reason | line check (last line) |
|---|---|---|---|
| RA-113 | **V1-GREEN** | all five theorems say what l. 3663–3679 prints; the repaired conjunct carries the definite article at the paper's own count (one oriented class at t = 3) | `0 Lean line(s) over 100 code points` |

**The repaired clause.** Printed (l. 3666–3667): "The minimal hyperbolic element is a product of one letter from each"; and l. 3675–3676, "the shortest closed geodesic above it". The spec's words (`ra_113_minimal_hyperbolic`, third conjunct): every hyperbolic g ∈ SL(2,ℤ) with |trace g| ≤ |trace h| for every hyperbolic h has `IsConj [T T′] [g]` in PSL(2,ℤ). Judged:
- *Not weaker:* with the letters clause ([T′] ∈ class of [T⁻¹]) it gives the printed predicate for every minimal hyperbolic element, and it carries the article's uniqueness.
- *Not stronger:* the paper counts exactly one oriented class at t = 3 — Table 2.2, l. 455 ("oriented" 1), and the word census at l. 2671–2673 (t = 3: "$RL$", 1 class, "1 (reciprocal)"); l. 1617 names 3 "the minimal hyperbolic trace of the modular group". The oriented reading (PSL(2,ℤ) conjugacy) is the one the word "element" calls for; the unoriented reading the geodesic phrase calls for follows from it. The paper's other uses of the phrase (l. 2448, l. 2787, at G(4)) name an element of least trace in the same way.
- *Domain and sign:* PSL(2,ℤ) is the paper's group (l. 27); an SL(2,ℤ) conjugacy would be false (−T T′ has trace −3), as the spec says.
- *The trap:* the antecedent states only what "minimal" means (|trace g| ≤ |trace h|, not |trace g| = 3); the uniqueness is the conclusion. No proof of it is printed in §11.5 — it is the leg's hard step for L, and its arithmetic support (h⁺(5) = 1) is named in the spec's §6, not imported.

**The other four theorems, re-judged.** `ra_113_eq_11_11`: mathlib's `S` (`!![0, -1; 1, 0]`, SpecialLinearGroup.lean l. 825) and `T` (`!![1, 1; 0, 1]`, l. 829) are (7.1) l. 2206 and (3.5) l. 756; S T⁻¹ S⁻¹, T T′, T T′⁻¹ computed in integers give the three printed matrices, signs as printed (scratch `arith.out`). `ra_113_traces`: 3 and 1, exact traces of the printed matrices; l. 280's up-to-sign convention is implied. `ra_113_letters`: `IsParabolic` is non-scalar with discriminant 0 (FinTwo.lean l. 40), the paper's |t| = 2 (l. 1154) on a non-identity element; the GL action on `OnePoint` is the Möbius action (`smul_some_eq_ite`, ProjectiveLine.lean l. 151: (a k + b)/(c k + d)), so T′ fixes 0 and T fixes ∞; "lying in the class of T⁻¹" is `IsConj` in PSL(2,ℤ). `ra_113_elliptic_order_three`: discriminant −3 < 0; (T T′⁻¹)² = [[−1, 1], [−1, 0]], (T T′⁻¹)³ = −I, so PSL(2,ℤ) order 3. §6's unclaimed "The two shortest nontrivial products…" stands: the paper leaves the word-length ordering uninvestigated (l. 3677–3678), and formalizing "shortest" would need a definition grade A does not admit.

**The checks.** Grade A: one ```` ```lean ```` block, `import Mathlib` only, 0 definition-opening lines, 5 theorems, 5 `sorry` (scratch `gradeA.out`). Names: classifier re-run 2026-11-23T11:21:00Z on the twelve load-bearing names, all `FOUND` (scratch `names-v1-2.out`). Quotes (scratch `quotes.out`, `quotes-extra.out`): all 13 blockquote lines read `1`; the double-quoted runs read `1` directly, or are line-wrapped in the source ("The minimal hyperbolic element is a product of one letter from each", flattened count `1`), or are Unicode transliterations of the LaTeX ("a parabolic fixing 0", "lying in the class of T⁻¹", "an elliptic element of order 3", "the last two of trace 3 and 1", "parabolics fixing ∞ and 0", "The two shortest nontrivial products of two parabolics fixing ∞ and 0"), each read `1` in its LaTeX form or checked by eye at its line; the remaining zero counts are regex artefacts between unrelated quotation marks. None is a misquote. "Print-only": no such sentence in the spec. No cross-unit import; split none (confirmed). Sanity on a box (not a proof, scratch `arith.out`): all 32 elements of SL(2,ℤ) with |trace| 3 and entries in [−7, 7] are PSL(2,ℤ)-conjugate to T T′ by a conjugator in the same box.

**Observation outside the leg (no verdict rides on it).** Table 2.2 row t = 1 (l. 453) prints "oriented" 1. If that column counts PSL(2,ℤ) conjugacy classes, as the census at l. 2671–2673 does at the hyperbolic rows, t = 1 carries two: an order-3 element and its inverse are not conjugate in PSL(2,ℤ) ≅ ℤ/2 ∗ ℤ/3 — this leg's own T T′⁻¹ = [[0, 1], [−1, 1]] and its inverse are such a pair. For the coordinator to route; RA-113 claims no count at t = 1.

**CCs:** none. **Splits:** none.

**Files written:** `lean-papers/specs/RA-113.md` (one `V1:` line appended) and this section appended here — nothing above either append changed (pre-append digests in scratch `pre-append.sha256`; prefix witness in the return). Scratch, `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Parabolic/scratch/V1-2/`: `pre-append.sha256`, `root-atlas-v1-2.txt`, `quotes.py`, `quotes.out`, `quotes-extra.out`, `names-v1-2.out`, `linecheck.out`, `gradeA.out`, `arith.py`, `arith.out`, `post-append.sha256`. A later step needs none of them to proceed.

V1-2 (RA-113) 2026-11-23T11:21:42Z
