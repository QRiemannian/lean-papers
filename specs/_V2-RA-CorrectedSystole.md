# V₂ — statement fidelity, unit RootAtlas.CorrectedSystole (leg RA-066b-ce)

edition_read: 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 2026-11-24T13:08:07Z (source Orchestrator/Papers/B1/draft/B1-PUB.md, 4068 lines by wc -l)
edition_read: cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a 2026-11-24T13:08:07Z (served pdf qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf)
Note: no frozen copy of 4d107d33 — read live. Both digests equal the brief's.
Challenge.lean at first read: 5b2d853c64d975b33a0c5400343498af2cf480744617ded614a7d4c0e4f77231 2026-11-24T13:08:07Z
Brief: `atlas-lean/units/CorrectedSystole/SEAT-V2.md`, sha256 9a2af04f84ebad2838cce6468b5ae4ce0e4a59225e8b5d307cb2cc4828433d07 (equal to the dispatch prompt's prefix `9a2af04f84ebad28`). Header and body name the same unit and files — no mismatch.
Seat opened 2026-11-24T13:08:01Z (first clock); this record written 2026-11-24T13:11:23Z.

Order of reading: source l. 2160–2195, l. 30–60, l. 725–745, l. 1150–1195, l. 1398–1410, l. 278–290, l. 755–762, l. 3588–3598 of `B1-PUB.md` (`4d107d33`) → the spec, by `awk '/^V1:/{exit} {print}'` only → `Challenge.lean` → `RootAtlas/Floors/Challenge.lean` l. 40–115 for the diff.

## Per-theorem table

| theorem | printed locus | hypotheses ← printed words | domain | conventions | verdict |
|---|---|---|---|---|---|
| `ra_066b_ce_rung_systole` | Prop 6.10, (6.22)–(6.25), l. 2175–2183 (l. 2184–2185 not stated, correctly) | `hp : Squarefree p`, `hp1 : 1 < p` ← "For squarefree $p > 1$" (l. 2175); `n : ℕ` ← "the rung $n$" (l. 2181), rung index ≥ 0 as at (3.4) "n ≥ 1" l. 757, (4.3)/(6.22) "k ≥ 1" | p : ℕ squarefree > 1 (the corrected scope); every n : ℕ | elaborated type (scratch `probe.lean`, `pp.coercions`, 2026-11-24T13:09:53Z): `IsShortestRung p n ↔ n = n0 p ∧ ↑(n0 p) * √↑p < ↑(tMin p)` — the right side is (6.25) word for word, in ℝ with both naturals cast | **V2-GREEN** |

No hypothesis carries the hard step: none mentions a trace set, a minimum, an irrationality, a length or the systole. Nothing is quantified away (n is universally quantified, as "the rung $n$ … if and only if" reads; the rung element is existential inside `IsShortestRung`, which is right because every coset element of trace ±n√p has the same length, and T^n w_p of (3.5) l. 759 is one, so the ∃ never empties). Not trivially true: both sides are content-bearing and the definitions carry no junk the theorem can lean on (below).

## Per-definition table

Own byte diff of definition bodies (def line through the last body line) against the signed neighbour `RootAtlas/Floors/Challenge.lean` (sha256 `4e7c5e5ba8ca54736b529d6283d4132cac12c4126aa6cb70c0de6a2c503662d9`), by `scratch/V2/bodydiff.py` → `scratch/V2/bodydiff.out`, 2026-11-24T13:08:32Z: eight IDENTICAL, `IsShortestRung` absent in `Floors` (as the spec says).

| definition | corrected-edition locus (read) | paper's object or easier neighbour? | verdict |
|---|---|---|---|
| `gamma0R` | (1.2) l. 36–41; §3.1 l. 730 ("$p \ge 1$ squarefree, $\Gamma_0(p)$ the Hecke congruence subgroup") | mathlib's Γ0(p) ⊂ SL(2, ℤ) cast into SL(2, ℝ); contains −I, so its image in PSL is the paper's Γ0(p) and |tr| is the paper's trace up to sign. Paper's object. Body = `Floors` | GREEN |
| `wMat` | (1.2) l. 40; (3.1) l. 733 | (1/√p)[[0, −1], [p, 0]] exactly; det = 1 for p > 0. Junk `wMat 0` (the zero matrix, √0⁻¹ = 0) is unreachable under `hp1`. Body = `Floors` | GREEN |
| `gamma0Plus` | (1.2) l. 41; (3.2) l. 737 | the subgroup *generated* by Γ0(p) and w_p (`Subgroup.closure`), as printed "⟨Γ0(p), w_p⟩"; it holds −I, so it is the full preimage of the paper's PSL group and its |traces| are the paper's Θ. Not a neighbour (not the union of the two cosets assumed, not a normalizer). Body = `Floors` | GREEN |
| `frickeCoset` | §3.1 l. 739 "We call $\Gamma_0(p)\,w_p$ the *Fricke coset*" | {h w_p : h ∈ Γ0(p)}, left factor in Γ0(p) as printed. Body = `Floors` | GREEN |
| `len` | §1.5 l. 285–287; (5.1) l. 1402–1404 | 2 arcosh(|tr|/2), as printed. `Real.arcosh` below 1 is never read by the statement: `IsShortestRung` evaluates `len` only at g and h with 2 < |tr| (scratch `example … 1 < |M.trace| / 2 := by linarith` elaborated). Body = `Floors` | GREEN |
| `IsGamma0Trace` | §1.5 l. 282–284 (up to sign); (6.23) l. 2177 "t is a trace of Γ0(p)" | ∃ g ∈ Γ0(p) with tr g = ±t, in ℤ. Paper's object. Body = `Floors` | GREEN |
| `n0` | (4.3) l. 1164–1166; (6.22) l. 2176 | sInf {k ≥ 1 : k²p > 4}; the set holds k = 3 for every p ≥ 1, so `sInf` is a true minimum under `hp1` (the empty-set junk 0 occurs only at p = 0). Body = `Floors` | GREEN |
| `tMin` | l. 1183–1184 "least integer trace exceeding 2 realised in Γ0(p)"; (6.23) l. 2177 | sInf {t ≥ 3 : t a trace of Γ0(p) up to sign}; nonempty for p ≥ 1 ([[1, 1], [p, p + 1]] ∈ Γ0(p), trace p + 2 ≥ 3), so no empty-set junk. Body = `Floors` | GREEN |
| `IsShortestRung` | (6.25) l. 2181–2183; rung §3.1 l. 740–741 + (4.1) l. 1154–1157; hyperbolic l. 1159–1160; systole §5.1 l. 1406–1408; Remark 4.2 l. 1186–1193 | ∃ g ∈ SL(2, ℝ): g in the Fricke coset (the rung lives in the coset, (4.1) "the $k$-th rung being the coset element of trace $t_k = k\sqrt p$"), |tr g| = n√p (trace up to sign), 2 < |tr g| (hyperbolic — a closed geodesic exists only for a hyperbolic element, l. 1159–1160, l. 1402), and `IsLeast` of len over the hyperbolic h of the *generated* group at len g (the least length over the hyperbolic elements = the systole, l. 1406–1408 with (5.1)'s monotonicity). Membership of len g in the set is earned, not assumed: g ∈ coset ⇒ g ∈ closure. Read at the length, the printed noun ("shortest closed geodesic"), not at the trace — so the trace-to-length step stays in the proof. "The shortest" read as attainment, not class-uniqueness: nothing at l. 2175–2185, Remark 4.2 or §11.2 l. 3591–3593 counts classes at the systolic length (greps below), and at p > 1 no integer trace ties a rung (Remark 4.2 l. 1187–1188). Not an easier neighbour: it neither assumes the systole's value (6.24) nor reads "shortest" over the coset only or over Γ0(p) only — the minimum ranges over all of ⟨Γ0(p), w_p⟩. | GREEN |

## The sign convention
The paper: "Traces are taken up to sign throughout … an element of $\mathrm{PSL}(2,\mathbb R)$ having a well-defined trace only up to sign" (§1.5 l. 280–282), and (1.3) l. 49 "$\Theta$ denotes the set of traces, taken up to sign". The statement lives in SL(2, ℝ) and reads every trace as |tr| (reals) or tr = ±t (Γ0(p)). Because −I lies in Γ0(p) ⊂ `gamma0Plus p`, the SL group is the full preimage of the PSL group and the set {|tr h|} is the paper's Θ above 2; the convention is the paper's own. The rung index in ℕ is the same convention seen from the index side: rung k and rung −k are one set of PSL elements (traces up to sign), so the printed "n = n₀(p)" names the nonnegative index, as (3.4) l. 757 ("n ≥ 1") and (4.3)/(6.22) ("k ≥ 1") index rungs. Not a drift; noted as the reading.

## Smallest-level reading
Corrected range: squarefree p > 1, smallest admissible p = 2. Own check, `scratch/V2/smallest.py` → `smallest.out` (2026-11-24T13:10:24Z; exact integers; Γ0(p) entries in a box |x| ≤ 10, coset traces (b − c)√p read from h w_p = (1/√p)[[bp, −a], [dp, −pc]]):
- **p = 2:** n₀(2) = 2 (k = 1: 2 > 4 false; k = 2: 8 > 4); t_min(2) = 4 (Γ0(2) traces are even — c even forces ad odd — and 4 is realized by [[1, 1], [2, 3]]); least hyperbolic |trace|² in the box = 8 = (2√2)², the rung n = 2. The box's minimum is exact because by (1.3) the hyperbolic traces are integers ≥ 3 (all ≥ 4 here) or k√2 with k ≥ 2. Left side true only at n = 2 (of n = 0…8); right side 2√2 < 4 (8 < 16) true only at n = 2. **The theorem holds at p = 2 and reads the page there faithfully.**
- p = 3, 5, 6, 7: 0 mismatches (n₀ = 2, 1, 1, 1; t_min = 4, 3, 4, 5).
- **p = 1 (excluded):** left side true at n = 3 (the coset is the whole group, trace 3 is both a "rung" and the systole), right side false (3 < 3 fails): the RC-22 failure of the earlier edition, reproduced. It is excluded by `hp1 : 1 < p`, which is the corrected page's printed "$p > 1$" (l. 2175; also Remark 4.2 l. 1186 and §11.2 l. 3591).

## The trap
Every hypothesis traced to printed words: `Squarefree p` and `1 < p` ← l. 2175; `n : ℕ` ← l. 2181 with the index convention above. No hypothesis assumes (6.24), t_min's realization, the irrationality of √p, or the systole. Clean.

## "Not specced, by the record" — greps
Root `Orchestrator/Papers/B1/`, `/usr/bin/grep -rn`, 2026-11-24T13:10Z:
- `unique systol` → 0 hits; `systolic class` → 0 hits. Confirms the spec's "nothing … counts the classes at the systolic length".
- `shortest closed geodesic` → 35 hits across the tree; in `draft/B1-PUB.md` at l. 17, 1191, 1389, 2181, 2541, 3593, 3638, 3732 — none adds a uniqueness or class-count clause to the rung's criterion (l. 1191 is Remark 4.2's same equivalence; l. 3593 restates Prop 6.10 "for squarefree $p > 1$ and a rung $n$").
- `multiplicity` → 43 hits; in `B1-PUB.md` the §3.4 / Prop 3.9 sense (factorisations of one trace, l. 988–1053, l. 3606–3609), not a systole multiplicity.

## Drifts
None.

## V₁ text that reached me
No V₁ verdict text. The spec was read only through the `awk` form. Filenames `SEAT-V1.md`, `SEAT-V1-2.md` and `specs/_V1-RA-CorrectedSystole.md` appeared in directory listings (names only, no contents opened). At 2026-11-24T13:10:34Z, an `od -c` of the last 200 bytes of `specs/RA-066b-ce.md` (run to check the trailing newline before appending) printed the fragment "s) over 100 code points" — the tail of the spec's last line, presumably V₁'s. That was **after** my judgment had formed (the verdict was settled by 13:10:24Z, the smallest-level run). It carries no verdict word I could read and did not move the verdict.

## Verdict
**V2-GREEN** — the theorem and all nine definitions.

## Signature
Challenge.lean recomputed at 2026-11-24T13:10:34Z: `5b2d853c64d975b33a0c5400343498af2cf480744617ded614a7d4c0e4f77231` = `statement_sha256_draft:` in `formalization.yaml`. Re-checked in the signing chain at 2026-11-24T13:11:31Z: equal. Signed: `statement_sha256: "5b2d853c64d975b33a0c5400343498af2cf480744617ded614a7d4c0e4f77231"`, `v2_signed: "2026-11-24T13:11:31Z"`.

## Files written
- `lean-papers/specs/_V2-RA-CorrectedSystole.md` (this file)
- `lean-papers/specs/RA-066b-ce.md` — one appended line `V2: …`
- `lean-papers/RootAtlas/CorrectedSystole/formalization.yaml` — the two-line signature block
- scratch `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/CorrectedSystole/scratch/V2/`: `bodydiff.py`, `bodydiff.out`, `probe.lean`, `probe.out`, `smallest.py`, `smallest.out` (`waits.log` was not created: the Lean slot was clear at 13:09:36Z). No pdf dump was made (`pdf.txt` absent).
