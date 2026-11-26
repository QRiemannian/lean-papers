edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T11:49:03Z

# V₂ — statement fidelity, unit RA-Realization (`RootAtlas/Realization`; legs RA-087a, RA-090, RA-091a, RA-091b, RA-092, RA-093)

- **Seat:** V₂, fresh context, a leaf; opened 2026-11-23T11:49:03Z. Read: the served source `B1-PUB.md` (Thm 8.1 l. 2647–2679, Prop 8.8 / Rem 8.9 l. 2854–2892, Thm 8.10 l. 2894–2922, Cor 8.11 l. 2924–2935, Thm 8.12 l. 2937–2963, §8.1 l. 2611–2646, §1 l. 25–60, and the defining loci (3.5) l. 750–760, Cor 4.10 l. 1340–1352, (5.1)–(5.2) l. 1394–1420, (5.16) l. 1530–1545, (7.1) l. 2200–2210); the served pdf by `pdftotext -layout` for the printed tokens of (8.26), the four ratios, the gap, the coinage and Cor 8.11 (all agree with the source); each spec's items 1–7; `Challenge.lean`. Not read: `_V1-RA-Realization.md`, any `V1:` line, `BUILD-LOG.md`, `Solution.lean`.
- **Digests (by `shasum -a 256`, 11:49:03Z):** source `4467dd95…a1dc5` = the brief's; pdf `e08954fc…e2e00f` = the brief's; `Challenge.lean` `8eb87dbb…31592` = `statement_sha256_draft:`. Recomputed at 11:52:01Z before signing: unchanged.
- **Lean, as Lean sees it:** `scratch/V2/ReadStatements.lean` (`import Mathlib`, `set_option pp.coercions true`, the Challenge declarations copied, `#check @` of every declaration under `pp.numericTypes`), run after `tools/waitlean.sh` (no wait logged) by `lake env lean`, 11:51:36Z–11:51:39Z, rc 0; output `scratch/V2/ReadStatements.out`. Every statement elaborates as written in the spec: the binders `∃ g ∈ H, A ∨ B` scope the disjunction inside the existential; `x : ℚ` and `r : ℚ` enter as `↑x`, `↑r` in ℝ; the decimal literals and the probe set are typed ℝ; `k * π / m` is `↑k * Real.pi / ↑m`; the det proofs of `heckeS`, `heckeT` close without `sorry` (the twenty `sorry` warnings are the twenty theorems).
- **Topology at the pin, read in place:** `instance : TopologicalSpace (SL n R) := inferInstanceAs <| TopologicalSpace (Subtype _)` (`Mathlib/Topology/Algebra/Group/Matrix.lean:83–84`) over `instance [TopologicalSpace R] : TopologicalSpace (Matrix m n R) := inferInstanceAs <| TopologicalSpace (m → n → R)` (`Mathlib/Topology/Instances/Matrix.lean:48–49`) — the entrywise topology, SL(2,ℝ)'s usual one; `DiscreteTopology ↥H` is the induced subspace topology on the subgroup.
- **Decimals, recomputed** (`scratch/V2/decimals.py`, mpmath at 50 digits, output `decimals.out`): ratio(10⁻¹) = 1.01700730528004…, diff 2.80·10⁻¹⁰; ratio(10⁻²) = 1.00167000715876…, diff 1.59·10⁻¹⁰; ratio(10⁻⁴) = 1.00001666700000…, diff 7.1·10⁻¹⁵; ratio(10⁻⁶) = 1.00000016666670…, diff −3.33·10⁻¹⁰. All four within 5·10⁻¹⁰ of the print (rounded reading holds); truncation gives 1.000000166 at 10⁻⁶ against the printed …167, so truncation is not the print's reading and rounding is. 2 arcosh(3/2) = 4 log φ = 1.9248473002384137899…; the truncated reading 1.924847300 ≤ · < 1.924847301 holds, as the ellipsis asks. (8.24): surd/(2√δ) − 1 ≈ −δ/8 at all four δ — O(δ), as stated. The five probes 0.5, 1.5, √2, √3, 1.99 are non-integers.

## Per-theorem and per-definition table

| # | declaration | printed locus | reading | verdict |
|---|---|---|---|---|
| 1 | `ra_087a_trace_set` | Thm 8.1 lead sentence + (8.5), l. 2649–2651 | {t : ∃ g ∈ image of SL(2,ℤ), tr g = ±t} = ℤ. ⊆ is *every element has integer trace* (t = tr g is in the set), ⊇ is *every integer is realized*; ℤ is symmetric, so the ± reading is exactly Θ up to sign. The SL-image contains −1, so its PSL image is PSL(2,ℤ). | V2-GREEN |
| 2 | `ra_087a_elliptic` | Thm 8.1, *elliptic part {0, ±1}*, l. 2652 | realized values with \|t\| < 2 = {0, 1, −1}; ellipticity is \|t\| < 2 (l. 2661, (8.3)). | V2-GREEN |
| 3 | `ra_087a_parabolic` | Thm 8.1, *±2 realized by T*, l. 2652–2653; T (3.5) l. 756 | the element of SL(2,ℤ) with matrix [[1,1],[0,1]] — the print's own T — has real trace 2, exactly. Names the witness, as the print does. | V2-GREEN |
| 4 | `ra_087a_hyperbolic` | Thm 8.1, *hyperbolic part all of {t ∈ ℤ : t ≥ 3}*, l. 2653 | realized values t > 2 (the positive representative of a hyperbolic ± pair) = integers ≥ 3; the ⊇ half is *the realization is complete*. | V2-GREEN |
| 5 | `ra_090_continuous` | Prop 8.8 (a), first sentence, l. 2861–2863 | the surd on [−2, ∞) (all of (8.3) as printed), the angle on (−2, 2), the length on (2, ∞) — each on the part of (8.3) where the print uses it. No domain quantified away. | V2-GREEN |
| 6 | `ra_090_seam` | Prop 8.8 (a), (8.24) and the ratio clause, l. 2863–2867 | (8.24) as `IsBigO` at δ → 0⁺ of surd/(2√δ) − 1 against δ (exactly *2√δ(1 + O(δ))*); surd → 0, angle → 0, angle/surd → 1 as t → 2⁻. *Both* read as the surd and the angle — see Judgments (J-1). | V2-GREEN |
| 7 | `ra_090_ratio_values` | Prop 8.8 (a), the four ratios, l. 2866–2867 | \|ratio(2 − δ) − printed\| ≤ 5·10⁻¹⁰ at the four δ, ratio = 2 arccos(t/2)/√\|t² − 4\| (the print's angle and surd). Rounded reading; recomputed above, holds at all four; truncated fails at 10⁻⁶. | V2-GREEN |
| 8 | `ra_090_indicator` | Prop 8.8 (b), (8.25), l. 2870–2873 | for \|t\| < 2: ∃ g in the image with tr g = ±t ⇔ t ∈ {0, 1, −1}. The domain \|t\| < 2 is the print's own. | V2-GREEN |
| 9 | `ra_090_probes` | Prop 8.8 (b), the five probes, l. 2874–2875 | at 0.5, 1.5, √2, √3, 1.99 (all ℝ, exact) no g has tr g = ±t — the *no element* clause; the class / cone point / discriminant / trace-formula layer is item 6 with its reason. | V2-GREEN |
| 10 | `ra_090_length_gap` | Rem 8.9, l. 2888–2892; (5.1) l. 1399 | no g with 2 < \|tr g\| < 3; every hyperbolic g has 2 arcosh(\|tr g\|/2) ≥ 2 arcosh(3/2) (the length (5.1) of every closed geodesic); some g has tr g = 3 (the trace-3 class, whose (5.1) length is the bound); 2 arcosh(3/2) ∈ [1.924847300, 1.924847301) (the ellipsis as truncation; recomputed). | V2-GREEN |
| 11 | `ra_091a_elliptic_criterion` | Thm 8.10, the equivalence, (8.26), l. 2901–2903 | for \|t\| < 2: ∃ H ≤ SL(2,ℝ), `DiscreteTopology H`, ∃ g ∈ H, tr g = ±t ⇔ ∃ k m : ℤ, 1 ≤ m, t = 2 cos(kπ/m). Discreteness: a subgroup H of SL(2,ℝ) is discrete iff H ∪ −H is, iff its image in PSL(2,ℝ) is (the covering is two-sheeted and −1 is central); a discrete Γ ≤ PSL(2,ℝ) pulls back to a discrete subgroup containing −1. So the existence statement is the paper's, neither stronger nor weaker. RC-11: m ≥ 1 is the only change to the print; k is any integer, no coprimality, no range on k — nothing more. `count_held: "RC-11"` sits on the L:RA-091a row of `formalization.yaml`; RC-11 is CONFIRMED in `atlas-lean/CANDIDATES-root-atlas-2026-11-23.md` l. 24. Trap: neither the finite order of an elliptic in a discrete group nor the discreteness of a finite cyclic group is a hypothesis; the one hypothesis is \|t\| < 2. | V2-GREEN |
| 12 | `heckeLambda` (def) | (1.1) l. 32; (5.2) l. 1415 | 2 cos(π/q) — the print's λ_q entry for entry. The ℕ domain admits q < 3 as junk values; every theorem using it takes q ≥ 3 (or m ≥ 3). The paper's object. | V2-GREEN |
| 13 | `heckeS` (def) | (5.2) l. 1413; (7.1) l. 2206; §1 l. 29 | [[0, −1], [1, 0]] — the print's S (z ↦ −1/z). The paper's object. | V2-GREEN |
| 14 | `heckeT` (def) | (5.2) l. 1414; §1 l. 30 | [[1, λ_q], [0, 1]] — the print's T (z ↦ z + λ_q). The paper's object. | V2-GREEN |
| 15 | `heckeGroup` (def) | (5.2) l. 1411; §1 l. 29–30 | `Subgroup.closure {S, T}` in SL(2,ℝ): it contains S² = −1, so it is the full preimage of the paper's G(q) ≤ PSL(2,ℝ) — the same group read in matrices, not a neighbour. | V2-GREEN |
| 16 | `heckeU` (def) | (5.16) l. 1541; Cor 4.10 l. 1349; Thm 8.10 l. 2905–2906 | T·S = [[λ_q, −1], [1, 0]] — the print's R = TS of order q, *the elliptic generator*, which Thm 8.10 calls U. Not chosen for convenience: (5.16) names this product. | V2-GREEN |
| 17 | `ra_091b_powers` | Thm 8.10 *Moreover*, l. 2904–2906; (8.27) l. 2918 | m ≥ 3, 1 ≤ k < m: U^k ∈ G(m) and tr U^k = 2 cos(kπ/m) on the nose. The exact-trace claim holds for the print's own matrix (U has eigenvalues e^{±iπ/m}, so tr U^k = 2 cos(kπ/m) exactly); the exact form is (8.27)'s, not a strengthening of a ± reading. | V2-GREEN |
| 18 | `ra_091b_U_order` | *elliptic generator* of order m: Step 2 l. 2916; (5.16) l. 1541 | U^m = −1, U^k ≠ ±1 for 1 ≤ k < m: order m in PSL(2,ℝ). Printed (Step 2's *elliptic element U of order m*; (5.16) *R = TS of order q*); it signs `heckeU` as the paper's generator. | V2-GREEN |
| 19 | `ra_091b_S` | *Moreover*, last clause, l. 2906 | S ∈ G(q) for every q ≥ 3 and tr S = 2 cos(1·π/2) (= 0, exact for the print's S). The set {2 cos(kπ/2) : 1 ≤ k < 2} is {0}, *the one value of m = 2*. | V2-GREEN |
| 20 | `ra_091b_family` | *Moreover*, head clause, l. 2904 | every t, \|t\| < 2, of the form (8.26) is realized up to sign in some G(q), q ≥ 3 (the Hecke family of (1.1)). The m ≥ 1 in its hypothesis is inert in Lean (m = 0 gives `x / 0 = 0`, t = 2, which \|t\| < 2 excludes), so it neither weakens nor strengthens the clause; no count is held on this leg, correctly. | V2-GREEN |
| 21 | `ra_092_cocountable` | Cor 8.11, first sentence, l. 2924–2925; coinage l. 2897–2899 | the points of (−2, 2) that are not universally unrealized (realized up to sign in some discrete H ≤ SL(2,ℝ)) form a countable set — exactly *all but countably many … are universally unrealized*; discreteness as in #11. | V2-GREEN |
| 22 | `ra_092_rational` | Cor 8.11, second sentence, l. 2925–2926 | r ∈ ℚ, \|r\| < 2, r ∉ {0, ±1} ⇒ no discrete H ≤ SL(2,ℝ) has g with tr g = ±r. The print's range, nothing added. | V2-GREEN |
| 23 | `ra_092_niven_values` | Cor 8.11, the cited reason [11], l. 2926–2927 | {x ∈ ℚ : ∃ r ∈ ℚ, 2 cos(rπ) = x} = {0, ±1, ±2}. *The only rational values … are* read as set equality; ⊇ is witnessed by r = 1/2, 1/3, 2/3, 0, 1, so the equality is the print's list, not stronger. | V2-GREEN |
| 24 | `ra_093_hyperbolic` | Thm 8.12, l. 2940–2941 | for t > 2: ∃ discrete H ≤ SL(2,ℝ), ∃ g ∈ H, tr g = ±t. Discreteness as in #11. The one hypothesis is t > 2. | V2-GREEN |
| 25 | `ra_093_witness` | Thm 8.12 proof, Steps 1–2, (8.28)–(8.29), l. 2945–2956 | for any A ∈ SL(2,ℝ) with \|tr A\| > 2 (hyperbolic, the print's *any hyperbolic element*): 2 arcosh(\|tr A\|/2) > 0 (8.28) and `DiscreteTopology (Subgroup.zpowers A)` (Step 2's conclusion). ⟨A⟩ in SL(2,ℝ) is discrete iff its PSL image is, as in #11. Trap: the discreteness of the cyclic hyperbolic group is the conclusion, never a hypothesis. | V2-GREEN |

**Coverage.** Every printed clause of each leg's statement is a theorem above or is named in its spec's item 6 with a reason (RA-087a: four clauses, four theorems; RA-090: (a)'s three claims and (b)'s indicator and probes as theorems, (b)'s framing sentence, the probes' class/cone/discriminant layer, Rem 8.9's interpretive sentences and the alternative reading of *both* in item 6; RA-091a: one clause; RA-091b: three clauses plus the generator's order; RA-092: both sentences and the cited reason; RA-093: the theorem and its printed witness, (8.29)'s axis picture and Step 3 in item 6). The grade-A legs (RA-087a, RA-090, RA-091a, RA-092, RA-093) introduce no definition and use none of the five Hecke definitions. No spec item 6 rests a clause on "not in the record" or "print-only", so no record grep was owed; the one "not specced" reading (RA-090, *both*) is checked below with its grep.

**Signs.** Every "realized" is `tr g = t ∨ tr g = −t` over a subgroup containing −1 (the SL-image of SL(2,ℤ); `heckeGroup q` ∋ S² = −1) or over an arbitrary discrete H, for which the ± reading and the discreteness both pass through H ∪ −H unchanged — the PSL(2,ℝ) reading. The exact-trace claims (`ra_087a_parabolic`, `ra_090_length_gap`'s trace 3, `ra_091b_powers`, `ra_091b_S`) hold for the print's own matrices.

## Judgments

- **J-1 — RA-090, the word *both*.** The print lists three quantities (surd, angle, length) and then says (line 2863, `grep -c -F` = 1) "At the seam both vanish at the same rate,". The spec reads *both* as the surd and the angle. I read it the same way, on the print's own sentence: the display that follows parameterizes by δ = 2 − t with √δ, defined only on the elliptic side, and the clause after it names the ratio of the angle to the surd; nothing in the sentence speaks of the hyperbolic side. Record check, `/usr/bin/grep -rn 'both vanish' Orchestrator/Papers/B1/`: 3 hits (root `Orchestrator/Papers/B1/`) — `draft/B1-PUB.md:2863`, `draft/B1-FULL.md:2797`, `draft/section-8.md:237` — the same sentence in three drafts, no further statement on the length at the seam. The other reading (angle and length) is named in the spec's item 6 with its reason, and the spec records it as true. Not a drift; the ambiguity of the word is a note for the paper's hand, outside this verdict.
- **J-2 — discreteness, SL vs PSL.** For the three existence statements (#11, #21–22, #24) and the witness (#25): H ≤ SL(2,ℝ) discrete ⇒ H ∪ −H discrete (a union of two closed discrete subsets of a Hausdorff group) ⇒ its image in PSL(2,ℝ) discrete (π restricted to a neighbourhood of 1 disjoint from its negative is a homeomorphism); conversely a discrete Γ ≤ PSL(2,ℝ) has a discrete preimage (finite fibres, local homeomorphism). The ± trace condition is invariant under g ↦ −g. Hence each Lean existence statement equals the paper's.
- **J-3 — RC-11.** (8.26) prints (`grep -c -F` = 1) "for some integers } k, m." The statement carries `1 ≤ m` and nothing more (k ∈ ℤ unrestricted; m ∈ ℤ). In Lean the m ≥ 1 is also semantically inert under \|t\| < 2 (m = 0 yields t = 2); it is written for the reader's statement, and the count is held on L:RA-091a exactly.

## Drifts
None.

## CC
None. No printed statement in the six legs is false or vacuous as read (RC-11's m = 0 is the confirmed candidate, carried, not a new finding).

## Verdict
**V2-GREEN** for all twenty theorems and all five definitions. Signed: `Challenge.lean` sha256 recomputed 2026-11-23T11:52:01Z = `8eb87dbbdda0b127018ebfe3991e1e101177ffa3f3577211c6712c5b23a31592` = `statement_sha256_draft:`. Signature block appended to `RootAtlas/Realization/formalization.yaml`:

```
statement_sha256: "8eb87dbbdda0b127018ebfe3991e1e101177ffa3f3577211c6712c5b23a31592"
v2_signed: "2026-11-23T11:52:01Z"
```

## Files written
- `lean-papers/specs/_V2-RA-Realization.md` (this file)
- `lean-papers/RootAtlas/Realization/formalization.yaml` — the two signature lines, appended after `statement_sha256_draft:`
- `lean-papers/specs/RA-087a.md`, `RA-090.md`, `RA-091a.md`, `RA-091b.md`, `RA-092.md`, `RA-093.md` — one `V2:` line each, appended
- scratch, `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Realization/scratch/V2/`: `decimals.py`, `decimals.out`, `ReadStatements.lean`, `ReadStatements.out`, `served.txt`

## Scan
The brief's self-scan, run at 2026-11-23T11:53Z after every write (the six `V2:` lines appended at 11:53:38Z), exit 1 (clean):
```
<repo>/specs/_V2-RA-Realization.md:0
<repo>/RootAtlas/Realization/formalization.yaml:0
<repo>/specs/RA-087a.md:0
<repo>/specs/RA-090.md:0
<repo>/specs/RA-091a.md:0
<repo>/specs/RA-091b.md:0
<repo>/specs/RA-092.md:0
<repo>/specs/RA-093.md:0
```
