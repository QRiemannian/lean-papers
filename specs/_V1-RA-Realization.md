edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T11:37:32Z

# V₁ — spec fidelity, unit RA-Realization (legs RA-087a, RA-090, RA-091a, RA-091b, RA-092, RA-093)

*Seat V₁, fresh context, brief `units/Realization/SEAT-V1.md` (sha256 `66fe8af9137973eb…`, matched at 2026-11-23T11:37:32Z). Both served digests equal the brief's. The served source was read first (`sed -n` over l. 2611–2679, 2854–2963, and the defining loci l. 25–36, 752–758, 1344–1352, 1394–1418, 1532–1545, 2202–2208, 2485–2500), then the six specs. Pages confirmed by `pdftotext -layout` + form-feed count (`scratch/V1/ra.txt`, 100 pages): Thm 8.1 p. 64; Prop 8.8 p. 68, (8.25) and Rem 8.9 p. 69; Thm 8.10, (8.26), the *Moreover* and (8.27) p. 69; Cor 8.11, Thm 8.12, (8.28), (8.29) p. 70 — every spec's page agrees. Every number below is recomputed in `scratch/V1/v1_numeric.py` (mpmath 1.3.0, 60 digits) → `scratch/V1/v1_numeric.out`; M's scratch was not relied on. Verdict clock 2026-11-23T11:41:23Z.*

## 1 · Verdict table

| leg | verdict | line check (the brief's command, last line) |
|---|---|---|
| RA-087a | **V1-GREEN** | `0 Lean line(s) over 100 code points` |
| RA-090 | **V1-GREEN** | `0 Lean line(s) over 100 code points` |
| RA-091a | **V1-GREEN** (RC-11 carried exactly) | `0 Lean line(s) over 100 code points` |
| RA-091b | **V1-GREEN** (all five definitions the paper's objects) | `0 Lean line(s) over 100 code points` |
| RA-092 | **V1-GREEN** | `0 Lean line(s) over 100 code points` |
| RA-093 | **V1-GREEN** | `0 Lean line(s) over 100 code points` |

**Splits:** `V1-SPLIT-OK` — M made none. Six spec files for the six legs of the unit block (`/usr/bin/grep -l 'RootAtlas/Realization' lean-papers/specs/*.md` → exactly RA-087a, 090, 091a, 091b, 092, 093); the 091a/091b division is the unit block's, and it is clean (the equivalence vs the *Moreover* sentence, each with its own locus lines 2901–2903 / 2904–2906).
**Drifts:** none. **CCs:** none — every printed statement in the six loci is true in the served edition under the readings below (RC-11 is the only defect, and it is carried as directed).
**Grade:** the five grade-A legs introduce no definition (each spec's "Definitions the Challenge introduces" reads None, and no `def` appears in their Lean blocks); RA-091b, A-local, introduces five, checked in §3.

## 2 · Per leg — what was checked

### RA-087a — Thm 8.1 (l. 2647–2679), V1-GREEN
- **Convention.** §8.1 says Θ is "understood up to sign throughout" (l. 2618). The spec reads *realized* as `tr g = t ∨ tr g = −t` over the image of SL(2,ℤ) in SL(2,ℝ); the image contains −1, so this is exactly the PSL reading. ℤ is symmetric, so (8.5) as a set equality is neither stronger nor weaker than either one-sided reading. Confirmed.
- **Clauses.** Lead sentence + (8.5) → `ra_087a_trace_set` (⊆ is *every element has integer trace*, ⊇ is *every integer is realized*); elliptic {0, ±1} → `ra_087a_elliptic` (type read off |t| < 2, the print's own "Ellipticity is $|t| < 2$, so the elliptic traces are", l. 2661); hyperbolic → `ra_087a_hyperbolic` (positive representative; *complete* is the ⊇ half); parabolic → `ra_087a_parabolic`. Proof route, Verification, census table (RA-087b) and the closing reading are in item 6 with reasons. Coverage complete.
- **Exact trace.** `ra_087a_parabolic` claims tr T = 2 on the nose for T = [[1, 1], [0, 1]] — the print's own matrix (3.5) l. 756; its trace is 1 + 1 = 2 exactly. The print says "the parabolic value $\pm 2$ is realized by" T; that T is parabolic (≠ ±1) is visible from the matrix the statement carries, so nothing is dropped.

### RA-090 — Prop 8.8, Rem 8.9 (l. 2854–2892), V1-GREEN
- **Domains.** *t ranges over (8.3)*: (−2, 2) ∪ {|t| = 2} ∪ (2, ∞) = [−2, ∞) as (8.3) prints it (l. 2628–2629). Surd on `Set.Ici (-2)`, angle on (−2, 2), length on (2, ∞): each quantity on the part of (8.3) where the print uses it. Faithful.
- **(8.24).** Read as `IsBigO` of surd/(2√δ) − 1 against δ along δ → 0⁺. Recomputed: (surd/(2√δ) − 1)/δ = −0.12579…, −0.12508…, −0.1250008…, −0.12500001…, −0.125000000078… at δ = 10⁻¹, 10⁻², 10⁻⁴, 10⁻⁶, 10⁻⁸ — bounded, → −1/8, as the closed form √(1 − δ/4) − 1 gives. True and faithful.
- ***Both*** — V₁ decides, as the spec asks: **the surd and the angle**, as specced. Reasons from the print: the display (8.24) uses δ = 2 − t, an elliptic-side parameter (at t > 2 its radicand (2 − t)(2 + t) is negative), and the next clause, "and the ratio of the angle to the surd tends to $1$", is the clause that states the common rate — it names the angle and the surd. The other reading (angle and length) is true (length/surd at t = 2 + δ: 0.98366, 0.99834, 0.9999833, 0.99999983 at δ = 10⁻¹, 10⁻², 10⁻⁴, 10⁻⁶) but adding it would make the spec say more than the print's own next words; the spec rightly leaves it out and names it in item 6.
- **Decimals.** Recomputed ratio 2 arccos(t/2)/√|t² − 4| at t = 2 − δ: 1.0170073052800446…, 1.0016700071587663…, 1.0000166670000071…, 1.0000001666667000…. Rounded to nine decimals each equals the print (differences 2.80·10⁻¹⁰, 1.59·10⁻¹⁰, 7.1·10⁻¹⁵, −3.33·10⁻¹⁰, all ≤ 5·10⁻¹⁰); truncation fails at δ = 10⁻⁶ (…166 vs printed …167). Nine decimals with no ellipsis is the conventional mark of a rounded value, so the rounded reading is both the one under which the print holds and the natural one. Confirmed. The gap: 2 arcosh(3/2) = 4 log φ = 1.92484730023841378999…; the truncated reading 1.924847300 ≤ g < 1.924847301 holds (the print's ellipsis marks truncation), and so would the rounded one. Confirmed.
- **(b) and Rem 8.9.** (8.25) up to sign over the SL-image with the print's own |t| < 2 as the only hypothesis; five probes as *no element* with the class/cone-point/discriminant/trace-formula layer named in item 6 (no formal objects; the print's proof says these follow from the empty set). Rem 8.9: ¬(2 < |tr g| < 3); lengths by (5.1) l. 1399 (ℓ = 2 arccosh(|t|/2)) bounded below by 2 arcosh(3/2); ∃ g, tr g = 3 (exact sign: the SL-image contains −1, so exact ⇔ up to sign; the print's class RL = [[2, 1], [1, 1]] has trace 3 on the nose). "with no closed geodesic shorter than $1.924847300\ldots$, and the" is carried through (5.1), which is the paper's own geodesic ↔ class convention. Coverage complete; interpretive lines in item 6 with reasons.

### RA-091a — Thm 8.10 equivalence (l. 2901–2903), V1-GREEN
- **RC-11, exactly.** The print: "for some integers } k, m." (l. 2903). The spec builds k, m : ℤ with 1 ≤ m and carries `count_held: RC-11`, the repair worded in `CANDIDATES-root-atlas-2026-11-23.md` RC-11 (CONFIRMED). Nothing more: |t| < 2 is the only hypothesis, the right-hand form is otherwise the print's. Excluding m < 0 loses no value (k ↦ −k), and in Lean m = 0 would give t = 2, which |t| < 2 already excludes — so the repair is the reader's, not a change of the Lean set. Confirmed.
- **Discreteness.** `DiscreteTopology ↥H` for H ≤ `Matrix.SpecialLinearGroup (Fin 2) ℝ`. Read at the pin (`lean-papers/.lake/packages/mathlib`, HEAD `db584cd6…`, the spec's pin): `instance : TopologicalSpace (SL n R) := inferInstanceAs <| TopologicalSpace (Subtype _)` (Topology/Algebra/Group/Matrix.lean:83–84) over `instance [TopologicalSpace R] : TopologicalSpace (Matrix m n R) := inferInstanceAs <| TopologicalSpace (m → n → R)` (Topology/Instances/Matrix.lean:48–49) — the entrywise topology over ℝ's standard one, i.e. SL(2,ℝ)'s usual Lie-group topology; the only other instance in that file is `DiscreteTopology (SL n R)` under `[DiscreteTopology R]`, which ℝ does not satisfy. Covering argument, both ways: a discrete Γ ≤ PSL(2,ℝ) has discrete preimage (π a two-sheeted covering, a local homeomorphism); a discrete H ≤ SL(2,ℝ) is closed, so −1 is not a limit point of H, the identity is isolated in H ∪ −H, and π(H) is discrete. So *some discrete subgroup of PSL(2,ℝ) has an element of trace ±t* ⇔ the spec's left side. Neither stronger nor weaker.
- **Trap.** Finite order of an elliptic in a discrete group is not assumed (it is the ⇒ direction's content); finiteness/discreteness of the witness group is not assumed. Clean.

### RA-091b — Thm 8.10 *Moreover* (l. 2904–2906, (8.27) l. 2918), V1-GREEN
Definitions — object or neighbour (§3 below). Statements:
- `ra_091b_powers`: U^k ∈ G(m) and tr U^k = 2 cos(kπ/m), 3 ≤ m, 1 ≤ k < m — the print's "the powers $U^k$ of its" elliptic generator and (8.27). **Exact sign on the nose:** recomputed max |tr (TS)^k − 2 cos(kπ/m)| over 3 ≤ m ≤ 40, 1 ≤ k < m: 2.1·10⁻⁵⁹ at 60 digits (eigenvalues e^{±iπ/m}); the exact equation is the print's (8.27), not a strengthening of a ± reading.
- `ra_091b_U_order`: U^m = −1, U^k ≠ ±1 for 1 ≤ k < m — order m in PSL(2,ℝ), as Step 2's "discrete and contains an elliptic element $U$ of order $m$" and (5.16) "R = TS \text{ of order } q" print. Recomputed: no anomaly for 3 ≤ m ≤ 40.
- `ra_091b_S`: S ∈ G(q) for q ≥ 3 and tr S = 2 cos(1·π/2) — "the one value $0$ of $m = 2$ is the trace of $S$"; 2 cos(π/2) = 0 exactly. S ∈ every G(q) is the print's own definition (§1 l. 29–30; (5.2) l. 1411), not an added clause.
- `ra_091b_family`: *every such value is realized inside the Hecke family itself*, up to sign, with (8.26) as hypothesis in its RC-11 form. Checked true: a value 2 cos(kπ/m) with |·| < 2, reduced to lowest terms k′/m′, has m′ = 2 (value 0, by S) or m′ ≥ 3 and equals ±2 cos(jπ/m′), 1 ≤ j < m′, a trace of U^j ∈ G(m′). Note for the coordinator: the m ≥ 1 in this hypothesis is logically inert (with or without it the Lean hypotheses coincide under |t| < 2), so RA-091b needs no `count_held`; the brief's "RC-11 (RA-091a only)" stands.
- **Discreteness not claimed — confirmed as the print's words.** The *Moreover* sentence says *realized inside the Hecke family*; *realized* is §8.1's trace-set membership, which needs no discreteness. The discreteness of G(m) is printed only as a proof step (Step 2, l. 2915–2916, Hecke), named in item 6 with its reason (RC-14, CONFIRMED). Not a weakening.
- **Trap.** Membership, traces and order are all conclusions; hypotheses are the print's ranges only.

### RA-092 — Cor 8.11 (l. 2924–2935), V1-GREEN
- *Universally unrealized* written inline from l. 2897–2899 with the same discreteness and sign reading as RA-091a (both confirmed there). Sentence 1 → the realized part of (−2, 2) is `Set.Countable` — the print's co-countable form ("many points of $(-2,2)$ are universally unrealized.*"), with "countably many" including finite. Sentence 2 → `ra_092_rational` with the print's range only. The cited reason → `ra_092_niven_values` as a set equality {0, ±1, ±2}; ⊇ (witnesses r = 1/2, 1/3, 2/3, 0, 1) is the natural reading of a list of *the values*, and true. The exactness note (l. 2933–2935) and proof wording in item 6 with reasons. The proof's RC-11 inheritance does not touch the statement. Trap: countability is a conclusion. Clean.

### RA-093 — Thm 8.12 (l. 2937–2963), V1-GREEN
- `ra_093_hyperbolic`: t > 2 only; ∃ discrete H ≤ SL(2,ℝ), g ∈ H, tr g = ±t — equivalent to the print's PSL statement by the covering argument (RA-091a). Faithful.
- `ra_093_witness`: for every A ∈ SL(2,ℝ) with |tr A| > 2, 2 arcosh(|tr A|/2) > 0 and `Subgroup.zpowers A` is discrete. This is Step 1–2's own assertion ("Let $A$ be any hyperbolic element of" PSL(2,ℝ) of trace t, …, hence ⟨A⟩ is discrete), with (8.28) in the (5.1) form at t = |tr A|; zpowers A in SL maps onto the print's ⟨A⟩ and is discrete iff it is. **V₁'s answer to the spec's question:** it belongs in the leg — the unit block names (8.28)–(8.29) in the leg's locus, and the statement is printed (not added) and true (A = ±P diag(λ, λ⁻¹) P⁻¹ with λ > 1; powers leave a neighbourhood of 1). Not stronger.
- **Trap.** Discreteness of the cyclic group is the witness theorem's conclusion, never a hypothesis; the reading is sensitive to A's type (an infinite-order elliptic's zpowers is not discrete in this topology). Clean. (8.29) as an orbit in the axis, "elementary Fuchsian group", Step 3 and the mechanism line are in item 6 with reasons.

## 3 · RA-091b's definitions — object or neighbour

| Lean `def` | spec's object | paper's defining locus | answer |
|---|---|---|---|
| `heckeLambda q = 2 cos(π/q)` | λ_q | (1.1) l. 32; (5.2) l. 1415 | **the paper's object** (entry for entry; the q ≥ 3 range rides on the theorems' hypotheses) |
| `heckeS = [[0, −1], [1, 0]]` | S | (5.2) l. 1413; (7.1) l. 2206; §1 l. 29 (z ↦ −1/z) | **the paper's object** |
| `heckeT q = [[1, λ_q], [0, 1]]` | T of G(q) | (5.2) l. 1414; §1 l. 30 (z ↦ z + λ_q) | **the paper's object** (at q = 3 it is (3.5)'s T) |
| `heckeGroup q = Subgroup.closure {S, T}` in SL(2,ℝ) | G(q) | (5.2) l. 1411; §1 l. 29–30 | **the paper's object**, read in matrices: it contains S² = −1, so it is the full preimage of the paper's G(q) ⊂ PSL(2,ℝ) — no larger and no smaller modulo the sign the paper quotients by. It does not make any clause easier: membership of U^k and S is the same question in either group, and the traces claimed are exact. |
| `heckeU q = T * S` | the elliptic generator U | (5.16) l. 1541 ("R = TS \text{ of order } q"); Thm 8.10 l. 2905–2906; Step 2 l. 2916; Prop 7.10 l. 2494 (U of order 5 at G(5)) | **the paper's object.** The paper never defines U by a formula; "its elliptic generator" is the generator R = TS of the ℤ/q factor of (5.16). The other natural choices (ST = S(TS)S⁻¹, or (TS)⁻¹) have the same characteristic polynomial x² − λ_m x + 1, hence the same traces of all powers — the choice cannot make the theorem easier, and TS is the one the print names. |

## 4 · Rules run
- **Print-only greps:** no spec in this unit says a clause is print-only or not in the record — `/usr/bin/grep -n -i -E 'print-only|not in the record|print only'` over the six specs: 0 hits (exit 1). The rule is not triggered; no absence is agreed with.
- **Quotes:** every quoted run above is from one physical line of `Orchestrator/Papers/B1/draft/B1-PUB.md` and reads `1` by `/usr/bin/grep -c -F` (run 2026-11-23T11:41Z): "understood up to sign throughout" · "for some integers } k, m." · "the powers $U^k$ of its" · "R = TS \text{ of order } q" · "and the ratio of the angle to the surd tends to $1$" · "with no closed geodesic shorter than $1.924847300\ldots$, and the" · "discrete and contains an elliptic element $U$ of order $m$" · "the one value $0$ of $m = 2$ is the trace of $S$" · "Let $A$ be any hyperbolic element of" · "Ellipticity is $|t| < 2$, so the elliptic traces are" · "many points of $(-2,2)$ are universally unrealized.*" · "the parabolic value $\pm 2$ is realized by".
- **Scan line:** run on every file written; output in §5.

## 5 · Scan output
Run 2026-11-23T11:42:56Z, after the six sign-off lines were appended (the line check re-run then too: `0 Lean line(s) over 100 code points` on all six):
```
<repo>/specs/RA-087a.md:0
<repo>/specs/RA-090.md:0
<repo>/specs/RA-091a.md:0
<repo>/specs/RA-091b.md:0
<repo>/specs/RA-092.md:0
<repo>/specs/RA-093.md:0
<repo>/specs/_V1-RA-Realization.md:0
exit=1
```
(the scratch files `v1_numeric.py` and `v1_numeric.out` scanned too: 0 each). This file's own scan was re-run after this paste; see the return.

## 6 · Files written
- `lean-papers/specs/_V1-RA-Realization.md` (this file)
- one appended `V1:` line at the foot of each of `lean-papers/specs/RA-087a.md`, `RA-090.md`, `RA-091a.md`, `RA-091b.md`, `RA-092.md`, `RA-093.md` (nothing above the line changed)
- scratch: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Realization/scratch/V1/v1_numeric.py`, `v1_numeric.out`, `ra.txt`
