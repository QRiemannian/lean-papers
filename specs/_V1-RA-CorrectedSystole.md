# V₁ — spec fidelity, unit RootAtlas.CorrectedSystole (leg RA-066b-ce)

edition_read: 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 2026-11-24T12:59:24Z (`Orchestrator/Papers/B1/draft/B1-PUB.md`, 4068 lines by `wc -l`)
edition_read (pdf): cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a 2026-11-24T12:59:24Z (`qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`)
Both digests match the brief. Note: no frozen copy of 4d107d33 — read live.

Brief: `atlas-lean/units/CorrectedSystole/SEAT-V1.md`, sha256 `96ffeefbd41f7fb346c68e57c95377dd94047e61001fbc613c242b31f7b0d4e8` (matches the dispatch's `96ffeefbd41f7fb3`). Header and body name the same unit, leg and files; no mismatch.

## Verdict
`V1: V1-GREEN 2026-11-24T13:01:44Z` — appended as the last line of `specs/RA-066b-ce.md`, under `## 7 · Status`, below M's `SPEC-DRAFT` line. Parse: `0 Lean line(s) over 100 code points` (run 2026-11-24T13:01:21Z).

No drift. No CC (M marked none; I agree — the printed statement holds at the smallest admissible level and over every squarefree 2 ≤ p ≤ 2000 in my own sweep). No split (none made).

## What I read, in order
1. Source l. 2175–2185 (Prop 6.10, (6.22)–(6.25), the effectiveness sentence), and l. 2140–2200 around it.
2. The served pdf at page 53 of 102 (52 form feeds precede the proposition in the render): it prints "For squarefree 𝑝 > 1 put" and (6.22)–(6.25) as the source does.
3. Defining loci: (1.2)–(1.3) l. 30–49; §1.5 l. 280–287; §3.1 l. 728–783 (w_p (3.1), Γ0(p)⁺ (3.2), Fricke coset l. 739, "the coset element of trace k√Q will be called the k-th rung" l. 740–741, T^n w_p (3.5) l. 759); §4.1 l. 1152–1193 ((4.1)–(4.3), Prop 4.1, t_min l. 1183–1184, Remark 4.2 l. 1186–1193); §5.1 l. 1400–1425.
4. The spec `specs/RA-066b-ce.md` (sha256 before my append `6fba40319f44d9f3…`), then `specs/_UNIT-RA-CorrectedSystole.md`.
5. Context: `RootAtlas/Floors/Challenge.lean` (sha256 `4e7c5e5ba8ca5473…`) l. 40–112 and `ra_036_two_progressions` at l. 329; `specs/RA-036.md` (its §3 and its V1/V2 lines).
Every line number the spec cites that I spot-read (l. 280–287, 739–741, 759–760, 1154–1157, 1159–1160, 1183–1184, 1187–1188, 1402–1408) carries the text the spec attributes to it.

## The leg's boundary
The spec states exactly (6.25) under "For squarefree $p > 1$" (l. 2175): `∀ n : ℕ, IsShortestRung p n ↔ n = n0 p ∧ (n0 p : ℝ) * √p < tMin p`, with hypotheses `Squarefree p`, `1 < p`. (6.22) and (6.23) enter as the definitions `n0`, `tMin`; (6.24) is not restated (it is the premise of "consequently", carried by the signed `ra_066a_floor_systole`); the effectiveness sentence l. 2184–2185 is excluded (§6 of the spec). Neither more nor less than the leg.

## The load-bearing predicate — `IsShortestRung p n`
Printed: "the rung $n$ is the shortest closed geodesic of $\Gamma_0(p)^{+}$" (l. 2181). Spec: some g ∈ SL(2, ℝ), g in the Fricke coset, |tr g| = n√p, 2 < |tr g|, and `IsLeast {len h | h ∈ gamma0Plus p, 2 < |tr h|} (len g)`.
- **The rung.** §3.1 l. 740–741: "the coset element of trace $k\sqrt Q$ will be called the *$k$-th rung*"; (4.1) l. 1154–1157: "the $k$-th rung being the coset element of trace $t_k = k\sqrt p$, $k \in \mathbb Z$". The spec's "element of `frickeCoset p` with |tr| = n√p" is that, read up to sign. Paper's object.
- **∃ over the rung element.** The print's definite article over a trace class; the spec reads ∃. Since `len` depends on |tr| only, every coset element of trace ±n√p has the same length, and T^n w_p ((3.5), l. 759) exists for every n ≥ 0 (in the coset parametrisation (1/√p)[[pa, b], [pc, pd]], a = n, b = −1, c = 1, d = 0 gives p·a·d − b·c = 1). So ∃ and ∀ agree; ∃ neither strengthens nor weakens.
- **"Shortest" as attaining the least length.** §5.1 l. 1406–1408: "the least $|t| > 2$ realized by a hyperbolic element of a Fuchsian group $\Gamma$ its *systolic trace*, and the corresponding length its *systole*". `IsLeast` over the lengths of hyperbolic elements of the generated group is the systole, and "the rung is the shortest" is "the rung's length is the systole". No uniqueness of the systolic class is printed at l. 2175–2185 or in Remark 4.2 (l. 1186–1193, "rung n is the floor's shortest closed geodesic exactly when …"); the spec adds none. Paper's reading.
- **Length vs trace.** The printed noun is a length ("closed geodesic"); the spec states the predicate at the length, with `len` = 2 arcosh(|tr|/2) = (5.1). §1.5 l. 285–287 permits either ("trace statements and length statements determine each other"); the length form needs the arcosh monotonicity step, so it is not an easier neighbour than RA-036's trace form `IsLeast (hypTraces p) (n * √p)`. The difference from the signed neighbour is the paper's own noun, not a drift.
- **Hyperbolicity clause.** `2 < |tr g|` is the print's precondition for a closed geodesic (l. 1159–1160: hyperbolic iff |t| > 2; §5.1 l. 1412: the restriction to hyperbolic elements is the paper's convention). It also keeps the junk value of `Real.arcosh` below 1 out of the left side (and `IsLeast` membership would exclude it anyway, a hyperbolic length being positive).
- **The group.** `gamma0Plus` is the subgroup generated by Γ0(p) and w_p — (1.2) l. 41, (3.2) l. 737; the minimum runs over both cosets, as "of Γ0(p)⁺" requires.
- **Domain of n.** n : ℕ, rung 0 included. (4.1) indexes the rungs by k ∈ ℤ, so rung 0 (w_p, trace 0, elliptic) is a rung of the paper; at n = 0 both sides are false (left: |tr| = 0 is not > 2; right: n₀(p) ≥ 1). Negative indices are the same PSL rungs up to sign (−I ∈ Γ0(p), so −(T^k w_p), of trace −k√p, lies in the coset); over ℤ the printed "n = n₀(p)" would fail at n = −n₀(p), so the print's n is the nonnegative index, as (4.3) and (6.22) index rungs by k ≥ 1. RA-036 quantifies over n ≥ 1; the extra n = 0 case here is the paper's rung 0 and is a both-sides-false instance — a difference of no content, not a drift.

## The sign convention
Printed: §1.5 l. 282–284, "Traces are taken up to sign throughout …, an element of $\mathrm{PSL}(2,\mathbb R)$ having a well-defined trace only up to sign"; (1.3) l. 46–49 "where $\Theta$ denotes the set of traces, taken up to sign". Spec: elements in SL(2, ℝ), trace read as |tr| (in `len`, in `IsShortestRung`), and on Γ0(p) as "tr g = t or tr g = −t" (`IsGamma0Trace`), with t ∈ ℕ, t ≥ 3 in `tMin` (= "least integer trace exceeding 2", l. 1183–1184, = (6.23)). Confirmed.

## Definition checks
Byte identity against `lean-papers/RootAtlas/Floors/Challenge.lean` l. 46–110, by my own script (`scratch/V1/defdiff.py` → `defdiff.out`, run 2026-11-24T12:59:51Z; def line through last indented body line, for both Lean blocks of the spec):

| definition | bytes | vs `Floors` | paper's object at the corrected locus |
|---|---|---|---|
| `gamma0R` | 150 | IDENTICAL | Γ0(p) ⊂ PSL(2, ℤ), cast to ℝ — (1.2) l. 36–41, §3.1 l. 730 |
| `wMat` | 113 | IDENTICAL | w_p = (1/√p)[[0, −1], [p, 0]] — (1.2) l. 40, (3.1) l. 733 |
| `gamma0Plus` | 165 | IDENTICAL | ⟨Γ0(p), w_p⟩ — (1.2) l. 41, (3.2) l. 737 |
| `frickeCoset` | 152 | IDENTICAL | Γ0(p) w_p — l. 739 |
| `len` | 97 | IDENTICAL | 2 arccosh(|t|/2) — §1.5 l. 285–286, (5.1) l. 1404 |
| `IsGamma0Trace` | 183 | IDENTICAL | "t is a trace of Γ0(p)", up to sign — l. 2177, §1.5 |
| `n0` | 84 | IDENTICAL | min{k ≥ 1 : k²p > 4} — (4.3), (6.22) |
| `tMin` | 90 | IDENTICAL | min{t ≥ 3 : t a trace of Γ0(p)} — l. 1183–1184, (6.23) |
| `IsShortestRung` | — | new (no counterpart) | checked above as the statement's load-bearing reading |

The corrected edition's displays at these loci carry the same text as the defining loci the `Floors` docstrings cite at the earlier edition's numbering (the correction moved line numbers and changed l. 2175's scope and Remark 4.2's placement of "squarefree p > 1", not these definitions). No definition is a neighbour that eases the theorem; `n0` and `tMin` sets are nonempty at every p ≥ 1 (k = 3; trace p + 2 from [[1, 1], [p, p + 1]]), so neither `sInf` hits its junk value.

## The level at its smallest admissible value
Standing line: «Read every clause quantified over the level at its smallest admissible value — the smallest value the paper's own range admits (p = 1 where the text says "p ≥ 1" or "squarefree p") — and test the clause there before you state it; a clause that fails or degenerates there is a correction candidate, never a statement.»
Corrected range "squarefree $p > 1$" → smallest admissible **p = 2**. My own exact check (`scratch/V1/smallest.py` → `smallest.out`, run 2026-11-24T13:01:15Z; integers throughout, lengths compared through |trace|², rung trace k√p as p·k²):
- n₀(2) = 2 (k = 1: 2 > 4 false; k = 2: 8 > 4).
- t_min(2) = 4: by the realisation criterion (a(t − a) ≡ 1 mod p solvable; b = (a(t − a) − 1)/p, c = 1 realises it), and by direct enumeration of Γ0(2) with |entries| ≤ 12, where every hyperbolic trace is even and the least is 4.
- Fricke coset of Γ0(2)⁺ in the same box: least hyperbolic rung index 2 (|tr|² = 8). Systole |tr|² = min(16, 8) = 8 → the systole is rung 2, trace 2√2.
- (6.25) at p = 2: right side at n = 2 reads 2√2 < 4 (8 < 16), true; for n = 0, …, 10 the two sides agree, only n = 2 true on both.
**p = 2: holds — (6.25) neither fails nor degenerates there.** For contrast, p = 1 (excluded by the corrected scope): n₀ = t_min = 3, the rung 3 attains the systolic trace 3 while 3 < 3 is false — the RC-22 mismatch the correction removed.
Beside it, a sweep over every squarefree 2 ≤ p ≤ 2000 (1214 levels, n = 0, …, n₀(p) + 6): 0 mismatches; the levels where the rung is the systole are 24, the members of the print's (6.26) list below 2000 (the sweep's left side takes the systolic value from (6.24), so off p = 2 it tests (6.25)'s consistency with (6.24), not (6.24) itself; the p = 2 enumeration is independent of (6.24)).

## The trap
Hypotheses `hp : Squarefree p`, `hp1 : 1 < p`, `n : ℕ` — each traced to "For squarefree $p > 1$" (l. 2175) and "the rung $n$" (l. 2181). No hypothesis carries a trace set, a minimum, an irrationality, a length or the systole. Clear.

## Marks confirmed
grade A-local · `beyond: false` · `route: printed` · no `count_held` (the header carries none; the corrected edition is served, so the leg is stated as printed).

## "Print-only" claims
The spec and the unit summary make no "print-only" / "not in the record" claim (`/usr/bin/grep -c -i -E 'print-only|not in the record'` → `RA-066b-ce.md:0`, `_UNIT-RA-CorrectedSystole.md:0`), so no grep of `Orchestrator/Papers/B1/` was owed for that rule. The scope phrase itself: `/usr/bin/grep -rn 'For squarefree \$p > 1\$' …/B1-PUB.md` → 2 hits, l. 1186 (Remark 4.2) and l. 2175 (Prop 6.10).

## Notes beside the verdict (no action owed by M)
- The unit summary's p = 1 contrast and RA-036's V1 line agree with mine; the M-seat's own sweep reached p ≤ 3000 with 25 levels, mine p ≤ 2000 with 24 — the 25th, 2046, lies above my bound.

## Scan
Run 2026-11-24T13:02:49Z (output also in `scratch/V1/scan.out`, which itself scans 0):
```
lean-papers/specs/RA-066b-ce.md:0
lean-papers/specs/_V1-RA-CorrectedSystole.md:0
…/scratch/V1/defdiff.py:0
…/scratch/V1/defdiff.out:0
…/scratch/V1/smallest.py:0
…/scratch/V1/smallest.out:0
…/scratch/V1/pdf.txt:11
scan exit=0
```
Every file I wrote reads 0. The 11 hits are in `pdf.txt`, the render of the served pdf — the print's own text (its check-paragraph headings), not mine, and not counted; the exit code is 0 only because of them. (This file was rescanned after this section was written.)

## Files written
- `lean-papers/specs/RA-066b-ce.md` — one line appended (the `V1:` line), nothing above `## 7 · Status` touched.
- `lean-papers/specs/_V1-RA-CorrectedSystole.md` — this file.
- scratch `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/CorrectedSystole/scratch/V1/`: `defdiff.py`, `defdiff.out`, `smallest.py`, `smallest.out`, `scan.out`; and `pdf.txt` — a render of the served pdf (sha256 `cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a`), rebuilt by `pdftotext -layout qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf <scratch>/pdf.txt`; it stays out of the commit and is not counted by the scan, being the print's own text.
