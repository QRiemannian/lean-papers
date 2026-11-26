# V₁ — spec fidelity, unit RA-AxisStabilizer (legs RA-065, RA-080)

edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T15:02:41Z

*Both digests equal the brief's (`SEAT-V1.md`, sha256 `40688bdf9fefa62e…`, checked at the seat's open). Fresh context; the served text read first (l. 722–751, 752–762, 1909–2039, 2040–2127, 2278–2292, 2420–2495, 2680–2760, and the G(q) definition l. 335–338), then the specs; M's scratch folder not opened. No Lean compiled, no git, no web. Verdicts appended 2026-11-23T15:09:08Z.*

## Verdict table

| leg | verdict | parse check (last line) | smallest level | marks |
|---|---|---|---|---|
| RA-065 (Thm 6.8, (6.17)–(6.18)) | **V1-GREEN** | `0 Lean line(s) over 100 code points` | range is the set {2, 5}; both values stated and both checked exactly; p = 2 is the smallest admissible value (Part A–C of my script) | `route: other` · `beyond: false` · no `count_held` — confirmed |
| RA-080 (Prop 7.9 (iv), (7.26)) | **V1-GREEN** | `0 Lean line(s) over 100 code points` | not quantified over a level: G(4) alone (q = 4, λ₄ = 2 cos(π/4) = √2), checked there (Part D) | `route: other` · `beyond: false` · `count_held: RC-06` — confirmed; the spec states the SERVED unbounded text, neither RC-06 form |

No split was made by the statement author; none proposed. No CC: both printed statements are true at the served edition as far as my exact checks reach (RC-03 touches the printed PROOF of Thm 6.8 only, as the brief says).

## RA-065 — Theorem 6.8

**The page.** l. 2045–2053: Stab(A) in Γ0(p)⁺ is infinite dihedral, Stab(A) = ⟨N⟩ ⋊ ⟨σ⟩ ≅ D∞ (6.17); its reflection set — equivalently the set of beads on A — is exactly {εᵏ : k ∈ ℤ} in the coordinate (6.14), for all k; ε = ε₈ at p = 2, φ at p = 5. σ is named in the statement and never defined there (`\sigma` occurs in §6.3 only at l. 2048, 2106, 2107 — `/usr/bin/grep -n '\\sigma' Orchestrator/Papers/B1/draft/B1-PUB.md`, 20 hits in the file, the other 17 elsewhere on other objects: l. 208, 2298–2302, 2529–2582, 3512–3633); the proof's Assembly identifies it with w_p (l. 2104–2105), which is RC-03.

**Conventions confirmed.**
- *PSL reading.* Carriers in `SL(2, ℝ)`; `FrickePlus p` is the full preimage (contains −1 ∈ Γ0(p)). (6.17) is carried modulo ±1 by four clauses: the set equality Stab = {±Nᵏ, ±σNᵏ}; σ² = −1; σNσ⁻¹ = N⁻¹; Nᵏ ≠ ±1 for k ≠ 0. These give Stab/{±1} = ⟨N̄⟩ ∪ σ̄⟨N̄⟩ with σ̄ of order 2, σ̄ ∉ ⟨N̄⟩ (σ = ±Nʲ forces σ² = N²ʲ = −1), N̄ of infinite order, σ̄N̄σ̄⁻¹ = N̄⁻¹: exactly D∞ = ⟨N̄⟩ ⋊ ⟨σ̄⟩, no stronger, no weaker. The set equality with N pinned to the floor matrix also carries Leg 1's primitivity as a consequence, not as a hypothesis.
- *The exact relation.* The PSL relation says σNσ⁻¹ ∈ {N⁻¹, −N⁻¹}; tr(σNσ⁻¹) = tr N = n√p ≠ 0 and tr(−N⁻¹) = −n√p, so only N⁻¹ is possible, and the relation is sign-blind in σ (both lifts satisfy it). The spec's argument holds; recomputed: H N H⁻¹ − N⁻¹ = 0 exactly and H N H⁻¹ + N⁻¹ ≠ 0 at both levels (Part A).
- *The existential σ with "fixes the point u = 1".* Not a strengthening: the printed (6.18) puts ε⁰ = 1 in the reflection set, so some half-turn g ∈ Stab fixes the point u = 1; g = ±σNʲ for the printed σ, and g satisfies the same relation and generates the same set {±Nᵏ, ±gNᵏ}. The spec's conjunction is equivalent to the printed one.
- *Orders.* Half-turn = g·g = −1 (trace 0); elliptic = |tr| < 2 (sign-blind, excludes ±1). Every order is read modulo ±1.
- *Coordinate.* (6.14)'s multiplicative u = (r − (x − e))/y with u = 1 at the top e + ir (computed: u(top) = 1 at both levels); not (6.13)'s arclength (the held leg RA-061); the set {εᵏ} is closed under u ↦ 1/u, so the orientation of u along A is immaterial.
- *(6.18), three sets, both inclusions.* reflSet = bead set; bead set = {z ∈ A : ∃ k, u(z) = εᵏ} (both inclusions); u(bead set) = range(k ↦ εᵏ) (every εᵏ attained — "for all k"). Neither Leg 1's trace gap nor Leg 2's even parity appears as a hypothesis: `BeadLadder` has none and the two theorems take no arguments.
- *Axis and floors.* Recomputed: p = 2, n = 2, N = (1/√2)[[4, −1], [2, 0]], endpoints 1 ± √2/2, e = 1, r = √2/2; p = 5, n = 1, N = (1/√5)[[5, −1], [5, 0]], endpoints 1/2 ± √5/10, e = 1/2, r = √5/10 — the e, r the theorems pass. n per floor as (6.19) prints; t + 2 = pn² gives t = 6 and t = 3.

**Definitions signed against the page.**

| def | locus read | signed? |
|---|---|---|
| `wMat p` | (3.1), l. 729 | Signed — (1/√p)[[0, −1], [p, 0]], det 1. |
| `Tmat` | (3.5), l. 756 | Signed — Prop 3.1's T = [[1, 1], [0, 1]], not the Hecke T. |
| `floorN p n` | (3.5), l. 755; (6.19), l. 2062–2064 | Signed — Tⁿ w_p; T²w₂ = (1/√2)[[4, −1], [2, 0]] and T w₅ = (1/√5)[[5, −1], [5, 0]] equal (3.5)'s (1/√p)[[np, −1], [p, 0]]. |
| `IsTypeI p g` | l. 726 | Signed — image of Γ0(p) ⊂ SL(2, ℤ). |
| `FrickePlus p` | (3.2), l. 733 | Signed — ⟨Γ0(p), w_p⟩ in `SL(2, ℝ)`, the full preimage of the PSL group. |
| `IsEll g` | l. 1913 ("elliptic fixed point") | Signed — \|tr\| < 2. |
| `IsBdryFix M x`, `axis M` | l. 1911, 2046 | Signed — the geodesic between N's two real fixed points; nonempty (pinned by `IsSemicircle`, r > 0). |
| `IsSemicircle A e r` | l. 1922–1923 | Signed. |
| `uCoord e r z` | (6.14), l. 1926–1928 | Signed — the printed formula; it carries no w_p normalisation. |
| `IsBead p A z` | l. 1913–1914 | Signed — a point of A fixed by an elliptic element of Γ0(p)⁺; names no εᵏ. |
| `StabAxis G A` | (6.17), l. 2046–2047 | Signed — setwise, g(A) = A by the Möbius action; contains ±1 and the RHS accounts for them, so the equality is not true by a definitional accident. |
| `IsHalfTurn g` | Leg 2, l. 2077 ("the rotation by π") | Signed — g² = −1; excludes ±1. |
| `reflSet G A` | (6.18), l. 2050 | Signed — fixed points on A of the half-turns of Stab(A), the reflection set of the D∞; names no bead and no εᵏ. |
| `BeadLadder p n e r ε` | Thm 6.8, l. 2045–2053 | Signed — the statement at one floor, no hypothesis inside. |

The neighbour restatements (Necklace l. 33–86) were not taken as evidence; each was read against the page as above.

**RC-03, recomputed (exact, sympy).** Script `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/AxisStabilizer/scratch/V1/v1_check.py` (sha256 `f523879fa2b77181…`), output `…/scratch/V1/v1_check.out` (sha256 `44f4e3f3b3d5a8a5…`).
- p = 2: top e + ir = 1 + i√2/2. w₂ fixes i/√2; |i/√2 − 1|² = 3/2 ≠ 1/2 = r² — **not on A**; w₂ maps the endpoints 1 ± √2/2 to (−2 ∓ √2)/2, so w₂ ∉ Stab(A). The half-turn at the top is unique up to sign: H = (1/√2)[[2, −3], [2, −2]] = the brief's F₀ exactly; H w₂⁻¹ = [[3, 1], [2, 1]] ∈ Γ0(2), so H is in the Fricke coset (H ∉ Γ0(2)); H N H⁻¹ = N⁻¹ exactly.
- p = 5: top 1/2 + i√5/10. w₅ fixes i/√5; |i/√5 − 1/2|² = 9/20 ≠ 1/20 = r² — **not on A**; endpoints 1/2 ± √5/10 go to (−5 ∓ √5)/10. H = (1/√5)[[5, −3], [10, −5]] = the brief's F₀ exactly; H w₅⁻¹ = [[3, 1], [5, 2]] ∈ Γ0(5); H N H⁻¹ = N⁻¹ exactly.
- The ladder (control): H Nᵏ has trace 0, fixed point on A, and u = εᵏ exactly for k = −4, …, 4 at both levels; u(N·top) = ε⁻².
- Box control (Part C; |a|, |c| ≤ 60 over both cosets): on-axis elliptic fixed points at k = −5…5 (p = 2, 11 consecutive) and k = −8…9 (p = 5, 18 consecutive), every u a power of ε, no order-3 element anywhere in the box; k = 0 meets only the Fricke coset (invisible), odd k meets Γ0(p) (visible), as Theorem 6.5 says. A control, not evidence.
- The spec encodes neither σ = w_p nor the "(= w_p)" normalisation of l. 1932–1933 (σ is existential, fixing u = 1; `uCoord` is the bare formula). No drift.

**"Print-only" / record claims.** RA-065 makes none beyond "the printed statement names σ without defining it" (grep above).

## RA-080 — Proposition 7.9 (iv)

**The page.** l. 2468–2474: the axis carries infinitely many cone points, strictly alternating in order and evenly spaced; with u the unit-speed coordinate along the axis and d = d(i, z₀), u/d odd ↔ order 4, u/d even ↔ order 2 (7.26); the stabiliser of the axis in G(4) is the infinite dihedral group generated by the half-turns at consecutive points, with ⟨A⟩ its index-2 translation subgroup — two passages per period, as in Prop 7.2. G(q) = ⟨z ↦ −1/z, z ↦ z + λ_q⟩, λ_q = 2 cos(π/q) (l. 335–338).

**Conventions confirmed.**
- *Group and PSL reading.* `heckeGroup λ₄` = closure{S, T} in `SL(2, ℝ)`, the full preimage of G(4) (S² = −1 inside). Orders read as g^m = ±1: R = TS has R⁴ = −1, R⁸ = 1 (order 4 in PSL, 8 in SL) — computed; an SL reading would be drift and is not used.
- *Axis.* A = TST = [[√2, 1], [1, √2]], tr 2√2, fixed points ±1, the unit semicircle; i and z₀ = e^{iπ/4} on it; S·i = i, R²·z₀ = z₀, R·z₀ = z₀ (computed).
- *The coordinate.* "u the unit-speed coordinate along the axis" (l. 2469): the page prints no origin. Its own sets fix it: u/d = 0 is an order-2 point, and the pattern is 2d-periodic, so any admissible origin is an order-2 point at an even multiple of d from i and gives the same sets; i is the page's own (d = d(i, z₀), S the half-turn at i in (ii)). Origin at i is signed. The unsigned form `arcFromI = dist I z` equals |u| on the axis (a geodesic), and both printed sets are symmetric under u ↦ −u; the two ↔ clauses quantify over every z on the axis, so both points at each distance kd are covered. mathlib's `dist` on ℍ is 2 arsinh(|z − w|/(2√(Im z Im w))) (`Metric.lean:39–42`, read), i.e. cosh dist = 1 + |z − w|²/(2 Im z Im w), the curvature −1 metric the page's (7.24) uses: cosh d(i, z₀) = √2, d = ln(1 + √2) (residual 0 at 30 digits), cosh d(i, A·i) = 3 = cosh 2d.
- *`IsConeOrder G m z`.* Read against (ii) "that point's cyclic stabilizer of order 4" (l. 2459–2460): an element of exact order m modulo ±1 fixing z, and every fixer has g^m = ±1. For a point of ℍ the stabiliser modulo ±1 is a discrete subgroup of a circle, so this is "cyclic of order m"; m is determined (order-4 points fail the exponent clause at m = 2; non-cone points meet it only at m = 1, which `2 ≤ m` excludes). Signed.
- *Clauses of (iv), each located.* "infinitely many cone points" → `Set.Infinite`; "strictly alternating in order" → orders ∈ {2, 4} plus the parity ↔'s; "evenly spaced" and (7.26) → the two ↔'s (the cone points are exactly the points at |u| ∈ dℕ); "infinite dihedral" → the set equality {±Aᵏ, ±SAᵏ}, SAS⁻¹ = A⁻¹, Aᵏ ≠ ±1; "generated by the half-turns at consecutive points" → `StabAxis = closure{S, R²}` with S at i (u/d = 0) and R² = (TS)² at z₀ (u/d = 1), half-turn facts stated (computed: R²S = −A, AS = R², so the closure is {±Aᵏ, ±SAᵏ}; the reflections at any consecutive pair generate the same group); **"⟨A⟩ its index-2 translation subgroup"** → not a separate conjunct; carried by the two-coset form {±Aᵏ} ∪ {±SAᵏ} of the set equality with S̄ ∉ ⟨Ā⟩ (from S² = −1 and Aᵏ ≠ ±1), and "translation" by (SAᵏ)² = −1 (from SAS⁻¹ = A⁻¹ and S² = −1), so the second coset is all half-turns and ⟨Ā⟩ is exactly the translation part, of index 2 — derivable in two lines from the stated conjuncts, as the spec's §3 says; carried. "two passages per period, as in Prop 7.2" → named in the spec's item 6 as a pointer (Prop 7.2, l. 2283–2288, read: fixed points of the inverting elements fall into exactly two classes modulo the translation); its content at G(4) follows from A(SAᵏ)A⁻¹ = SAᵏ⁻² and is carried. Every printed clause is specced or named.
- *Truth control (Part D).* SAᵏ (k = −4…4): trace 0, fixed point on the unit circle, cosh dist(i, ·) = cosh(kd) exactly. Type-model box (|a|, |c| ≤ 40): elliptic fixed points on the axis at k = dist/d = 0…5, all integral, order 4 met only at odd k, even k only order 2, both sides of i. A control.

**Definitions signed against the page.**

| def | locus read | signed? |
|---|---|---|
| `heckeS` | (5.2) / (2.1), l. 335–338 | Signed — S = [[0, −1], [1, 0]], z ↦ −1/z. |
| `heckeT lam` | (2.1), l. 336–338 | Signed — z ↦ z + λ; λ = 2 cos(π/4) as printed. |
| `heckeGroup lam` | (2.1), l. 335–338 | Signed — ⟨S, T⟩, full preimage of G(4); not the Type model of (8.7)–(8.8). |
| `IsConeOrder G m z` | (ii), l. 2459–2460; (iv), l. 2468–2471 | Signed — cyclic stabiliser of order m modulo ±1; names neither the axis nor d. |
| `arcFromI z` | (iv), l. 2469; (7.24), l. 2464 | Signed — unsigned unit-speed coordinate from i; equivalent by the symmetry of (7.26). |
| `axis`, `StabAxis`, `IsHalfTurn` (shared) | see RA-065 | Signed there. |

**Marks.** `count_held: RC-06` read against `corrections/STAGED-REPLACEMENTS-root-atlas-2026-11-23.md` l. 327–400: the default form adds a proof pointer (claim unchanged); `alt:b-bounded` bounds the statement to the word-length-12 ball. The spec carries `Set.Infinite` and ∀ z on the axis with no ball and no pointer clause: the SERVED text. Confirmed.

**"Print-only" / record claims.** The spec's route line says the print gives (iv) no proof, only a bounded Verification: read at l. 2447–2488 (no proof block), and `/usr/bin/grep -rn 'Part (iv) is bounded' Orchestrator/Papers/B1/` → root `Orchestrator/Papers/B1/`, **3 hits** (`draft/section-7.md`, `draft/B1-FULL.md`, `draft/B1-PUB.md` l. 2483 — one in the served file).

## Names (classifier of record, spot-check)
`cd <repo> && … tools/ledger_names.py .lake/packages/mathlib …`: `CongruenceSubgroup.Gamma0` FOUND `CongruenceSubgroups.lean:79` · `UpperHalfPlane.SLAction` FOUND `MoebiusAction.lean:285` · `Real.goldenRatio` FOUND `GoldenRatio.lean:37` · `Subgroup.closure` FOUND `Lattice.lean:329` · `UpperHalfPlane.dist_eq` FOUND `Metric.lean:42` · `Set.Infinite` FOUND `Finite/Defs.lean:205` · `UpperHalfPlane.I` FOUND `Basic.lean:41` · `Matrix.det_fin_two_of` FOUND `Determinant/Basic.lean:814` · `Odd` FOUND `Parity.lean:101` · `UpperHalfPlane.coe` NOT FOUND — as the spec says, a structure field (`Basic.lean:27`, `protected coe : ℂ`, `attribute [coe]` at l. 36; read). All agree with the specs' item 4.

## Served pdf pages (`pdftotext -layout`, `scratch/V1/pdf.txt`, 99 pages)
Thm 6.8 statement and proof head p. 50, Assembly p. 51; §6.2 and the normalisation sentence p. 47; Prop 3.1 p. 20; Prop 7.9 head p. 59, (iv) and its Verification p. 60; §8.3 p. 64 — all as the specs cite.

## Drifts · CCs
None. None.

## Scan
Self-scan at 2026-11-23T15:09:16Z (re-run after this paste; the return carries the final output):
```
<repo>/specs/RA-065.md:0
<repo>/specs/RA-080.md:0
<repo>/specs/_V1-RA-AxisStabilizer.md:0
```
(exit 1 — clean.)

## Files written
- `lean-papers/specs/_V1-RA-AxisStabilizer.md` (this file)
- `lean-papers/specs/RA-065.md` — one `V1:` line appended at the end
- `lean-papers/specs/RA-080.md` — one `V1:` line appended at the end
- scratch: `…/units/AxisStabilizer/scratch/V1/v1_check.py`, `v1_check.out`, `pdf.txt`
