edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 2026-11-23T12:51:12Z (Orchestrator/Papers/B1/draft/B1-PUB.md)
edition_read_pdf: e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T12:51:12Z (qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf)

# V₁ — spec fidelity, unit RootAtlas.Floors

- brief: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Floors/SEAT-V1.md`, sha256 `de6fd8a9e676767c5b58c67d658aeb53675eac28014a0580c0501c754f6b27fd` (checked at the start; begins `de6fd8a9e676767c` as dispatched).
- Both authority digests equal the brief's. No pdf page was needed (every locus read from `B1-PUB.md` by line range).
- Seat began 2026-11-23T12:51:12Z; verdicts appended 2026-11-23T12:55:57Z; this file final at 2026-11-23T12:56:53Z (`date -u`, read before the last edit).
- Read in order, per leg: the source lines, the spec, the unit summary `specs/_UNIT-RA-Floors.md`. Unit block: `atlas-lean/build/UNITS-tier-ii.md` §Floors (12 rows, RA-021 held → the block's "11 legs in scope"; with M's two splits, 13 spec files). Candidates file RC-02 at l. 15 (pointer only).
- Independent checks: `atlas-lean/units/Floors/scratch/V1/v1checks.py` → `v1checks.out` (sha256 `01617cd6b97f81fbecc1f978591ff60556c0690bda0f45b5c8eb7f2deba22f6f`, run 2026-11-23T12:54:26Z): the seven decimal bounds under §1.4, the three arcosh identities, the p = 1 facts (w₁ = S; T³S of trace 3; n₀(1) = t_min(1) = 3), the RA-066a range equivalence over every squarefree p ≤ 2000, the RA-037 trace facts at p = 2, 3, 5, t_min(5) and n₀(5), the D = 40 arithmetic, and (3.6) in exact rationals.
- Verbatim §2 of every spec compared line by line against `B1-PUB.md`: every printed line present (the only non-matching lines are M's own bracketed commentary in RA-052b and RA-066a).
- The four Fd definitions (`IsFundDisc`, `IsUnitPair`, `IsFundUnit`, `IsLargerEigenvalue`) and `floorN` read against `lean-papers/RootAtlas/LevelLaw/Challenge.lean` l. 30–54: bodies identical.

## 1 · Per-leg verdicts

| leg | verdict | parse (last line of the brief's command) | the one point checked hardest |
|---|---|---|---|
| RA-002a | **V1-GREEN** | 0 Lean line(s) over 100 code points | `gamma0Plus` = (1.2)'s generated group ⟨Γ0(p), w_p⟩, not the coset union; union stated as an iff; (1.3) signed ≡ up to sign |
| RA-002b | **V1-CC** (agree with M) | 0 Lean line(s) over 100 code points | "disjoint union" at p = 1: w₁ = S ∈ Γ0(1) |
| RA-015a | **V1-GREEN** | 0 Lean line(s) over 100 code points | rung = coset element of that trace (∀ with ∃); order = `orderOf` in PSL(2, ℝ); decimals at the 6th place |
| RA-020 | **V1-GREEN** | 0 Lean line(s) over 100 code points | (3.4) is the printed "write", determined by t (no trap); every printed property a conjunct |
| RA-024 | **V1-GREEN** | 0 Lean line(s) over 100 code points | Rem 3.4 read as D = 40 under the law (conclusions); Cor 3.5's "same closed geodesic" = equal fixed points of the (3.3) forms |
| RA-035 | **V1-GREEN** | 0 Lean line(s) over 100 code points | the p = 1 clause: w₁ = S, otherwise the printed claim; `count_held: RC-02`, `route: other` on that clause only |
| RA-036 | **V1-GREEN** | 0 Lean line(s) over 100 code points | scope p > 1 taken from the remark's own words; p = 1 read |
| RA-037 | **V1-GREEN** | 0 Lean line(s) over 100 code points | {2, 4} containment vs {2, 3, 6} equality, as printed |
| RA-045 | **V1-GREEN** | 0 Lean line(s) over 100 code points | trace up to sign; `IsSquare` in `ZMod p` including 0 |
| RA-052b | **V1-GREEN** | 0 Lean line(s) over 100 code points | IsLeast over traces and over lengths; 2 Reg = 2 log ε₅ with ε₅ = φ; decimal at the 9th place |
| RA-058 | **V1-GREEN** | 0 Lean line(s) over 100 code points | (6.3)'s 5.828427125…: truncation FALSE, rounding TRUE — §1.4's disjunction carries it |
| RA-066a | **V1-GREEN** | 0 Lean line(s) over 100 code points | "only the traces t ∈ {3, …, ⌊n₀√p⌋} need testing" as the finite-range equivalence; holds at p = 1 |
| RA-066b | **V1-CC** (agree with M) | 0 Lean line(s) over 100 code points | (6.25) at p = 1: (1, 3) |

**Count (from this table):** 11 GREEN, 2 CC, 0 DRIFT. Every verdict line is appended to its spec as `V1: <verdict> 2026-11-23T12:55:57Z — <reason>`, with the parse line beside it.

## 2 · Drifts
None. Per leg, the conventions confirmed:
- **Sign convention.** Every spec states its convention against the paper's words: SL(2, ℝ)/SL(2, ℤ) representatives with −I ∈ Γ0(p), so the generated group, the cosets and their unions are the full preimages of the PSL objects; "trace set … up to sign" read signed where the set is symmetric (ℤ, √p·ℤ) and by an explicit `t ∨ −t` where it is not (`IsGamma0Trace`, RA-045); orders as `orderOf` in mathlib's `PSL(2, ℝ)` = SL(2, ℝ) ⧸ center (gᵏ = ±I); elliptic/hyperbolic as l. 1154–1155's |t| < 2 / |t| > 2; lengths by `len` = 2 arcosh(|t|/2) (l. 283–284, (5.1)), sign-blind.
- **Definitions.** `gamma0R` (mathlib's Gamma0, cast), `wMat` ((1.2)/(3.1) literally; S at p = 1), `gamma0Plus` (closure — (1.2)'s ⟨Γ0(p), w_p⟩, so RA-002a's union is a theorem), `frickeCoset` (l. 735's Γ0(p) w_p, right coset), `floorN` ((3.5)), `len` ((5.1)), `n0` ((4.3) = (6.22)), `tMin` (l. 1178–1179 = (6.23)), `IsGamma0Trace` (up to sign), `hypTraces` (|tr| > 2 on the generated group), `realFixedPts` ((3.3)'s form), and the four Fd objects restated from LevelLaw — each is the paper's object at its defining locus; none is a neighbour that makes a theorem easier.
- **p = 1**, read in every "squarefree p" clause: RA-002a, RA-020, RA-035 (stated with w₁ = S), RA-066a hold there; RA-036 carries the print's own "p > 1"; RA-002b and RA-066b fail there (§3); RA-015a, RA-037, RA-045, RA-052b, RA-058 are at fixed levels, RA-024 at D-levels.
- **The trap.** No statement assumes its own hard step: RA-020's (3.4) hypotheses are the printed "write" and are pinned by its own factorisation theorem; RA-024's and RA-058's "under the law" facts are conclusions; RA-024's (p, n) are hypotheses as "in the notation of Proposition 3.1" and the eigenvalue identification is a conclusion.
- **Decimals.** Every decimal is stated as §1.4's disjunction (truncation ∨ rounding at the last printed digit); all seven recomputed (`v1checks.out`): six hold under both readings; (6.3) 3 + 2√2 = 5.82842712474… holds only under rounding, which §1.4 permits.

## 3 · The CCs
- **RA-002b — V1-CC, agreeing with M.** (1.2)'s sentence, l. 43–44, "The group Γ0(p)⁺ is the disjoint union of the two cosets Γ0(p) and w_p Γ0(p)", is printed "for squarefree p" (l. 36) and §3.1 opens "Let p ≥ 1 be a squarefree integer" (l. 726). At p = 1, w₁ = S ∈ SL(2, ℤ) = Γ0(1), so w₁Γ0(1) = Γ0(1) (S = w₁·I lies in both). The paper's own Prop 4.1 says "the coset is the whole group" at p = 1 (l. 1170). Independent of RC-02. True at squarefree p > 1. Minimal repair as M words it ("for squarefree p > 1", or a p = 1 exception).
- **RA-066b — V1-CC, agreeing with M.** Prop 6.10 opens "For squarefree p" (l. 2149) with no p = 1 exclusion. n₀(1) = 3, t_min(1) = 3; rung 3 = T³S = [[3, −1], [1, 0]] has trace 3, the systolic trace of PSL(2, ℤ); so (6.25)'s left side holds at n = 3 while "n₀(1)√1 < t_min(1)" reads 3 < 3. The paper treats rungs at p = 1 as rungs (Prop 4.1's "and 3 at the degenerate level p = 1"). Rem 4.2 prints the same equivalence scoped "for squarefree p > 1"; that scope is the minimal repair.
- **Added by this seat — none as a leg of this unit.** One **echo** for the correction track, outside this unit's legs: §5.1, l. 1418–1419, "For a floor the decomposition Γ0(p)⁺ = Γ0(p) ⊔ w_p Γ0(p) grades the trace set by the coset [7]" repeats RA-002b's disjoint-union claim for "a floor" (floor at level p, §3.1, p ≥ 1). In context it introduces the two floors p = 2, 3, where it is true; read generically it carries RA-002b's p = 1 defect. Owner: the (5.3)–(5.4) row (RA-043 in `CLAIM-INVENTORY-root-atlas-v0.3.md`, EvenStages). PLAUSIBLE (a context reading), offered as a pointer, not counted here.
- **Considered and not raised:** Rem 4.2 (RA-036) at p = 1 — its "no tie" and "exactly when" fail there, but the remark prints its own scope "for squarefree p > 1"; RC-02's "w₁ = id" inside Prop 4.1 — the RA-035 clause is stated with w₁ = S and held (below).

## 4 · The splits
- **RA-002 → RA-002a / RA-002b: V1-SPLIT-OK.** RA-002a carries the coset union (as an iff on the generated group) and (1.3); RA-002b carries the word "disjoint" alone. The union clause is no weaker than printed with "disjoint" removed; the remaining sentences of l. 48–52 are methodological prose (RA-002a §6).
- **RA-066 → RA-066a / RA-066b: V1-SPLIT-OK.** RA-066a carries (6.22)–(6.24) and the effectiveness sentence for every squarefree p (true at p = 1); RA-066b carries (6.25) alone. Rem 6.9's computed population claim is routed to RA-034 / RA-067 (both rows present, `CLAIM-INVENTORY-root-atlas-v0.2.md` l. 222, l. 260); its remaining sentences are scoping prose about Theorem 6.8.

## 5 · The marks confirmed
- **RA-021 is HELD, no spec:** `ls lean-papers/specs | /usr/bin/grep -c 'RA-021'` → `0`. Confirmed.
- **RA-035 `count_held: RC-02`, `route: other`** sit on the p = 1 clause (`ra_035_order_level_one`) only; that clause is stated with `wMat 1 = !![0, -1; 1, 0]` (w₁ = S, by (1.2)/(3.1)) and is otherwise the printed claim — the coset is the whole group (`frickeCoset 1` = the image of SL(2, ℤ)), 1 = 2 cos(π/3), a trace-1 coset element exists and every one is elliptic of PSL-order 3. Only the printed reason "w₁ = id by (3.7)" (l. 1169, RC-02) is replaced. Confirmed.
- **No leg is `beyond`:** every spec header reads `beyond: false`. **Every other leg is `route: printed`** (RA-035's header reads printed for all but the p = 1 clause). Confirmed.
- **M's CC-CANDIDATE marks:** RA-002b agreed; RA-066b agreed (§3).

## 6 · "Print-only" greps
Neither M's thirteen specs nor the unit summary says that any printed clause is print-only or not in the record: `/usr/bin/grep -n -i -E 'print-only|print only|not in the record|nowhere in the record'` over the fourteen M files → no hit (exit 1). No grep over `Orchestrator/Papers/B1/` was owed.

## 7 · Mismatch notes
- The brief's header and body name the same unit, files and digests; no mismatch.
- `lean-papers/specs/RA-052a.md` exists beside this unit's files; it belongs to the Golden unit (RA-052b's §2 says so) and was not read for a verdict.

## 8 · The scan
The brief's self-scan, run 2026-11-23T12:56:50Z from `lean-papers/specs/` on the fourteen files (and on the two scratch files), ended with `;`:
```
RA-002a.md:0
RA-002b.md:0
RA-015a.md:0
RA-020.md:0
RA-024.md:0
RA-035.md:0
RA-036.md:0
RA-037.md:0
RA-045.md:0
RA-052b.md:0
RA-058.md:0
RA-066a.md:0
RA-066b.md:0
_V1-RA-Floors.md:0
exit 1
scratch/V1/v1checks.py:0
scratch/V1/v1checks.out:0
exit 1
```
A rerun after this block was pasted is in the seat's return.

## 9 · Files written
- Appended one `V1:` line to each of `lean-papers/specs/RA-002a.md`, `RA-002b.md`, `RA-015a.md`, `RA-020.md`, `RA-024.md`, `RA-035.md`, `RA-036.md`, `RA-037.md`, `RA-045.md`, `RA-052b.md`, `RA-058.md`, `RA-066a.md`, `RA-066b.md`.
- Wrote `lean-papers/specs/_V1-RA-Floors.md` (this file).
- Scratch: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Floors/scratch/V1/v1checks.py`, `v1checks.out`.
- No Lean written or run; no git; no web; nothing under the lab's non-public research trees; no subagent.

*A fresh pair of eyes between the paper and the theorem — eleven legs carried, two handed to the correction track; we carry the unit together.*
