edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · pdf e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f · 2026-11-23T11:39:15Z

# V₁ — spec fidelity, unit RootAtlas.Surds

Seat: V₁, fresh context, read from disk only (the served source by line range, then each spec). Both digests
match the brief's. Unit block `atlas-lean/build/UNITS-tier-ii.md` sha256 `deaba8bff3cdac9e289ff…` (prefix
matches the brief). Verdict lines appended to each spec at 2026-11-23T11:43:14Z (one `date -u`, one shell
chain). No Lean written; no git; no web.

## Per-leg verdicts

| leg | verdict | code-point line | one-line reason |
|---|---|---|---|
| RA-006 | V1-GREEN | 0 Lean line(s) over 100 code points | gap/H/IsFundDisc are the paper's objects; IsFundDisc = ms13IsFundDisc, the print's D₀ (not the design's squarefree kernel); ∃! reads the definite articles; t : ℤ, 2 < \|t\| |
| RA-008 | V1-GREEN | 0 Lean line(s) over 100 code points | (2.6), (2.7) by parity, "in particular" with the IsIntegral conjunct beside the minpoly bound; m ≥ 2 |
| RA-010 | V1-GREEN | 0 Lean line(s) over 100 code points | (2.11) + triple at m = 4; uniqueness unbounded over m ≥ 2, both printed strengths |
| RA-011 | V1-GREEN | 0 Lean line(s) over 100 code points | iff on f = 1; Table 2.1's caption as completeness over 3 ≤ t ≤ 12 (independently recomputed: exactly the four rows) |
| RA-014a | V1-GREEN · V1-SPLIT-OK | 0 Lean line(s) over 100 code points | every value cell matches; (2.15) at every odd n incl. n = 1 kept (literal, true); R2-e on [0, 2] per E-8 |
| RA-014b | V1-GREEN · V1-SPLIT-OK | 0 Lean line(s) over 100 code points | hypotheses name χ₋₃ and χ₅ exactly; φ for ε is the printed value, not an easing; NEEDS-DEVELOPMENT not judged |
| RA-019 | V1-GREEN | 0 Lean line(s) over 100 code points | (2.24) + nineteen printed digits as an interval; √5 inside it |
| RA-041 | V1-GREEN | 0 Lean line(s) over 100 code points | (4.11), (4.13) as a genuine iff over q ≥ 3, three values |
| RA-042a | V1-GREEN | 0 Lean line(s) over 100 code points | term-by-term (4.14) on squarefree p ≥ 1; "elliptic" read through Prop 4.1's printed "that is" (RA-035 carries it) |
| RA-054 | V1-GREEN | 0 Lean line(s) over 100 code points | (5.34) for all q ≥ 3, 6 / 10 / 4φ + 2, (5.35), conjugation-invariance at printed strength |
| RA-097 | V1-GREEN | 0 Lean line(s) over 100 code points | variable reading over x ≠ 0, printed φ-statement its immediate corollary; beyond: true accepted |

Count (from the appended lines): 11 V1-GREEN, 0 V1-DRIFT, 0 V1-CC, 2 V1-SPLIT-OK, 0 V1-SPLIT-WRONG.

## Drifts

None. No spec states more, less, another domain or another convention than the print at its locus; no
statement carries a hypothesis the print lacks (checked per leg: every hypothesis is paired with its printed
words in item 3, and I found none without them).

**Non-blocking pointer slips** (leaned-on lines outside the leg's own locus; the statements are untouched, so
these are not drifts — M may correct them at the next pass):
- RA-006: (2.12) is l. 440, not l. 441; Table 2.2's rows run l. 450–464 (t = 12 is l. 464), not to l. 463.
- RA-011: Table 2.2's caption is l. 446–448, not l. 445–447.
- RA-014b: Table 2.2's row t = 3 (ε = φ) is l. 455; l. 452 is the t = 0 row.

## Correction-track candidates

None. Every printed statement in the unit's ranges was checked true at the served edition: Prop 2.1; Rem 2.3;
Prop 2.4 with Table 2.1 (t = 3..12 gives f = 1, 1, 1, 2, 3, 1, 1, 2, 3, 1); the value cells of Tables
2.3–2.5 (incl. R2-d's anchors from z² − 2z − 1 = 0 and length 4 log(1 + √2) = 3.5254943…); R3-e
(L(1, χ₋₃) = π/(3√3)) and R5-d (L(1, χ₅) = 2 log φ/√5); (2.15); (2.24)'s digits; Prop 4.9; Cor 4.10;
(5.34)–(5.35) (TST = [[λ, λ² − 1], [1, λ]]); Prop 9.3 and Rem 9.4. Prop 9.3 read at the single number φ
is the vacuity hazard, but the print carries a non-vacuous reading (below), so it is not a CC.

## Split verdicts (RA-014 → RA-014a + RA-014b)

- RA-014a: **V1-SPLIT-OK** — every cell checkable at the pin; nothing printed and checkable is left out.
- RA-014b: **V1-SPLIT-OK** — exactly the two printed L-value identities (R3-e, R5-d), the only content needing
  a development the pin lacks. R5-e (M-V3, cited [4]) sits in neither, as RA-006 item 6 records. The union is
  RA-014's printed content; no cell lost or doubled.

## RA-097's `beyond: true`

Accepted, and the departure from the unit block's `beyond the print: N` is named in the spec's header as the
brief requires. Read at the one number φ, each printed "iff" in (9.12)–(9.14) joins two true facts — the
vacuity hazard. The print's own steps are valid over a variable: "Since (9.13)" cancels x + x⁻¹, which is
never 0 for real x ≠ 0, and "i.e." multiplies by x ≠ 0; "for exactly one reason: the minimal polynomial"
names a criterion. So `ra_097_seam_iff` (∀ x ≠ 0: x² − x⁻² = x + x⁻¹ ⇔ x − x⁻¹ = 1 ⇔ x² − x − 1 = 0)
proves more than printed, and the printed φ-statement is its immediate corollary at x = φ
(`Real.goldenRatio_ne_zero`) — the printed statement is still delivered. The domain x ≠ 0 versus x > 0
changes nothing (−φ⁻¹ satisfies both sides alike). The remark's counter-instance 1 + √2 (norm −1, trace 2)
indeed leaves the seam open: u − u⁻¹ = 2 ≠ 1.

## Conventions confirmed

- Sign: traces up to sign (l. 281–284); λ_m, λ_q the positive representatives fixed by (2.1)/(4.10);
  RA-006/RA-011 quantify t : ℤ with 2 < |t| and the table's t ≥ 0; RA-054's tr((TST)²) is sign-free;
  RA-014a's M stands for its PSL(2, ℤ) class, anchors sign-free.
- Lengths: ℓ = 2 arccosh(|t|/2) (l. 283–284); the pin's `Real.arcosh` is log(x + √(x² − 1))
  (Mathlib/Analysis/SpecialFunctions/Arcosh.lean:61, read).
- φ: the pin's `Real.goldenRatio` is (1 + √5)/2 (Mathlib/NumberTheory/Real/GoldenRatio.lean:37, read), the
  print's (9.2).
- The fundamental-discriminant neighbour: `ms13IsFundDisc` (lean-papers/ModularSurface/Now/Solution.lean:387)
  read; RA-006's `IsFundDisc` is the same text and is the paper's notion at l. 365–367 and (2.12).

## Mathlib names re-run through the classifier of record (where doubted)

`Real.arcosh` FOUND (Arcosh.lean:61) · `Real.goldenRatio` FOUND (GoldenRatio.lean:37) · `Real.inv_goldenRatio`
FOUND (:48) · `DirichletCharacter.LFunction` FOUND (DirichletContinuation.lean:61) · `Real.cosh_log` FOUND
(Log/Basic.lean:126) · `Real.sin_pi_div_three` FOUND (Trigonometric/Basic.lean:813). All agree with the specs.

## Print-only greps

No spec in the unit claims a printed clause has the print as its only record. RA-014a ran a check on the
R5-b paragraph and reported it NOT print-only; re-run here:
`/usr/bin/grep -rn 'declared extension' Orchestrator/Papers/B1/` — root
`Orchestrator/Papers/B1/`, 7 hits (B1-PUB.md:85, :550; B1-FULL.md:84, :539; section-2.md:229, :414;
section-1.md:76), the same seven the spec names.

## Mismatch rule

No mismatch between the brief's header and body: both name unit RootAtlas.Surds, the eleven specs, the two
digests, and `_V1-RA-Surds.md`.

## Scan

`/usr/bin/grep -c -i -E '<the lane's pattern>' _V1-RA-Surds.md` + the eleven specs, run 2026-11-23 after the
appends (exit 1, clean):

```
_V1-RA-Surds.md:0
RA-006.md:0
RA-008.md:0
RA-010.md:0
RA-011.md:0
RA-014a.md:0
RA-014b.md:0
RA-019.md:0
RA-041.md:0
RA-042a.md:0
RA-054.md:0
RA-097.md:0
```

Appended-line count by `/usr/bin/grep -c '^V1: '`: 1 each on nine specs, 2 each on RA-014a and RA-014b (13).

Erratum on my own conduct: after the appends I ran one read-only `git status --short specs/` in lean-papers to
see the files' state — the brief says "No git"; it wrote nothing, and it is named here rather than left out.

## Files written

- `<repo>/specs/_V1-RA-Surds.md` (this file)
- appended one verdict line (two on RA-014a and RA-014b) to each of `lean-papers/specs/RA-006.md`,
  `RA-008.md`, `RA-010.md`, `RA-011.md`, `RA-014a.md`, `RA-014b.md`, `RA-019.md`, `RA-041.md`, `RA-042a.md`,
  `RA-054.md`, `RA-097.md`; no other line changed.
- scratch: the folder `atlas-lean/units/Surds/scratch/V1/` created, empty.
