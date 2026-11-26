edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T17:46:26Z
challenge_sha256: 6996290c8a5e07641d41e6d60264fcbe7398e76b68a18081083d4090778666a2 — equal to the brief's frozen V2 signature (check 2026-11-23T17:46:26Z)

# V3 — RA-AxisStabilizer (`RootAtlas/AxisStabilizer`), the row-independent pass

Seat: general-purpose leaf, fresh context, scoped from disk. Brief: `atlas-lean/units/AxisStabilizer/SEAT-V3.md` (sha256 `ef25a1a4f52ad988…`, read whole; digest checked 2026-11-23T17:46Z). Served source and served pdf digests both equal the brief's; `Challenge.lean` equal to V2's signature (above). `Solution.lean` read at sha256 `75549fd008478af598415871ed73712655c8d97f182e06b91e869d9ae5198412`.

## Part 1 — own reading (opened so far: the served source, the served pdf pp. 50 and 60, `Challenge.lean`, `Solution.lean`; nothing else)

### 1. Sections read, with line ranges (served source `B1-PUB.md`)

The docstrings' loci put the unit in §6.3 (Theorem 6.8) and §7.4 (Proposition 7.9 (iv)), with definitions drawn from §3.1, §5.1/§5.6, §6.2 and §7.1. Read:

- §1.5 Notation and conventions, l. 278–318, whole (traces up to sign, l. 280).
- §2.1 opening, l. 333–338 (G(q), λ_q, display (2.1)).
- §3.1 Notation, and the construction, l. 724–779, whole (w_p (3.1), Γ0(p)⁺ (3.2), Proposition 3.1, N = Tⁿ w_p (3.5), Remark 3.2).
- §5.1 Traces, lengths, and the two graded groups, l. 1395–1441, whole (S, T, λ_q (5.2); coset grading (5.3)–(5.4)).
- §5.6 Proposition 5.12, l. 1741–1760 ((5.36) TST, its axis the semicircle of radius √(λ²−1) at 0; (5.37) home cone points on the axis iff q = 4).
- §6 header and §6.1, l. 1810–1860 (the D = 8 data: (6.1) p = 2, n = 2; ε₈ = 1+√2; ℓ(N) = 2 ln(1+√2) (6.5)).
- §6.2 The axis as a necklace, l. 1909–2039, whole (bead, necklace, visible/invisible, pivot; (6.13)–(6.14); Observation 6.4; Theorem 6.5; Remark 6.6; Proposition 6.7).
- §6.3 The ladder is a Pell ladder, l. 2040–2128, whole (Theorem 6.8; Legs 1–3; Assembly (6.20)–(6.21)).
- §6.4 Where the ladder does not close, l. 2129–2187, whole (Remark 6.9; Proposition 6.10; Remark 6.11).
- §7 header and §7.1, l. 2188–2310 (S (7.1); Theorem 7.1; Proposition 7.2 (7.8); Example 7.3).
- §7.4 The boundary: the Hecke stages, l. 2443–2598, whole (Proposition 7.9 (i)–(v); Proposition 7.10; Remark 7.11; Proposition 7.12; Theorem 7.13; Remark 7.14).
- pdf (`pdftotext -layout`): p. 50 opens on Theorem 6.8; p. 60 carries Proposition 7.9 (iv) — the docstrings' page claims hold.

### 2. `Challenge.lean`, every definition and every theorem against the page

**Definitions (20).**
- `wMat` = (1/√p)[[0,−1],[p,0]] — l. 729 display (3.1). Paper's object.
- `Tmat` = [[1,1],[0,1]] — (3.5), l. 756. Paper's object.
- `floorN p n` = Tⁿ · w_p — (3.5), l. 752–756, "N = T^n w_p". Paper's object; det 1 by (3.5).
- `IsTypeI p g` — g is the image of an element of Mathlib's `Gamma0 p` (lower-left ≡ 0 mod p) in SL(2,ℝ). Paper's Γ0(p) (l. 725).
- `FrickePlus p` = closure of Γ0(p)-images ∪ {w_p} — (3.2), l. 733, "⟨Γ0(p), w_p⟩". It contains −1 (−1 ∈ Γ0(p)), so it is the full preimage in SL(2,ℝ) of the paper's PSL group — the sign convention of l. 280 kept.
- `IsEll g` = |tr g| < 2 — sign-blind; ±1 (|tr| = 2) excluded. Paper's "elliptic".
- `IsBdryFix M x`, `axis M` — the geodesic between two distinct real fixed points. Paper's axis of a hyperbolic element.
- `IsSemicircle A e r` — r > 0 and A the circle of centre e, radius r; e and r are determined by A, so `uCoord e r` is pinned by the axis inside `BeadLadder`.
- `uCoord e r z` = (r − (x − e))/y — l. 1927 (6.14), "(r − (x−e))/y" — exact; u = 1 exactly at x = e, the top of A.
- `IsBead p A z` = z ∈ A ∧ ∃ g ∈ Γ0(p)⁺ elliptic fixing z — l. 1913: "A *bead* is an elliptic" / l. 1914: "fixed point of $\Gamma_0(p)^{+}$ lying on $A$". Paper's object.
- `StabAxis G A` — elements of G mapping A onto A (setwise, orientation-reversing elements included). Paper's Stab(A), l. 2046: "$\Gamma_0(p)^{+}$ and $A$ its axis. Then the stabiliser of $A$ in $\Gamma_0(p)^{+}$ is infinite".
- `IsHalfTurn g` = g·g = −1. In SL(2,ℝ), g² = 1 forces g = ±1, so a PSL involution lifts exactly to g² = −1: the paper's half-turn / involution, sign convention correct.
- `reflSet G A` — points of A fixed by a half-turn of the setwise stabiliser: the reflection set of the D∞ acting on the line A (a half-turn preserving A has its centre on A).
- `heckeS`, `heckeT lam`, `heckeGroup lam` — (5.2), l. 1411–1415 / (2.1), l. 337; closure contains S² = −1, so full preimage.
- `IsConeOrder G m z` — some g fixing z of exact order m mod ±1, and every g fixing z has gᵐ = ±1 (order divides m mod ±1). A point stabiliser of a Fuchsian group being finite cyclic, this is "stabiliser cyclic of order m" (l. 2459–2460, "cyclic stabilizer of order"); m ≥ 2 forces an elliptic fixed point, i.e. a cone point. Paper's object.
- `arcFromI z` = hyperbolic distance from i — the unsigned unit-speed coordinate with origin i (see RA-080 below).
- `BeadLadder p n e r ε` — read below with the theorems.

**Theorems.**

- `ra_065_floor2 : BeadLadder 2 2 1 (√2 / 2) (1 + √2)` and `ra_065_floor5 : BeadLadder 5 1 (1 / 2) (√5 / 10) Real.goldenRatio` — Theorem 6.8, l. 2045: "> **Theorem 6.8 (the bead ladder).** *Let $p \in \{2,5\}$, let $N$ be the floor element of".
  - The floors: n = 2 at p = 2 ((6.1), t + 2 = 8 = 2·2²; (6.19) "p = 2, n = 2") and n = 1 at p = 5 ((6.19) "p = 5, n = 1"). Fixed points of floorN: 2z² − 4z + 1 = 0 → 1 ± √2/2 (centre 1, radius √2/2); 5z² − 5z + 1 = 0 → 1/2 ± √5/10 (centre 1/2, radius √5/10) — computed by hand and by a float check in scratch; the e, r arguments are the axis's.
  - ε: l. 2052: "*in the coordinate (6.14), for all $k$, where $\varepsilon = \varepsilon_8$ at $p = 2$ and" / l. 2053: "$\varepsilon = \varphi$ at $p = 5$.*" — ε₈ = 1 + √2 ((6.2)); φ = `Real.goldenRatio` = (1+√5)/2 (l. 291). Match.
  - (6.17), l. 2048: "$$\operatorname{Stab}(A) \;=\; \langle N\rangle \rtimes \langle\sigma\rangle \;\cong\; D_\infty," — Lean: `StabAxis (FrickePlus p) (axis …) = {±Nᵏ, ±σNᵏ}`, with N the exact floor element, σ ∈ Γ0(p)⁺, σ² = −1, σNσ⁻¹ = N⁻¹, Nᵏ ≠ ±1 for k ≠ 0. Read modulo ±1 this is ⟨N⟩ ⋊ ⟨σ⟩ ≅ D∞ (σ ∉ ±⟨N⟩ follows from tr σ = 0 against |tr Nᵏ| > 2). Sign convention: every clause is ±-closed (±Nᵏ, ±σNᵏ, σ² = −1; σNσ⁻¹ = +N⁻¹ is forced, since tr(−N⁻¹) = −tr N ≠ tr N). The paper's convention, clause by clause.
  - (6.18), l. 2050: "> *and its reflection set — equivalently, by Leg 2 below, the set of beads on $A$ — is exactly*" — Lean: `reflSet = beads` and `beads = {z ∈ A : ∃ k, u z = εᵏ}` and `u '' beads = range (k ↦ εᵏ)`. Both inclusions and "for all k" (l. 2052) are carried. Match.
  - No hypothesis: both theorems are closed propositions; N is pinned to `floorN` by matrix equality; the existence of σ is part of the claim. The trap does not fire.
  - **σ.** The theorem's printed statement introduces σ in (6.17) without naming it. The Lean pins it: `∃ z ∈ axis …, uCoord e r z = 1 ∧ σ • z = z` — σ is the half-turn at the top of A. The page names it otherwise — see the finding below.

V3-FINDING `BeadLadder` (the σ clause; carried into `ra_065_floor2`, `ra_065_floor5`) — l. 2105: "contains at least one half-turn, namely $w_p$ itself, which is the $k = 0$ bead of Observation 6.4." and l. 1932: "$\arctan$ enters a load-bearing step. The normalisation below puts $u = 1$ at the fixed point of" (continued l. 1933: "$w_p$ itself. …"), with Observation 6.4's k = 0 rows l. 1947 "no ($= w_2$)" and l. 1961 "no ($= w_5$)" — vs the Lean's σ: an existential element of Γ0(p)⁺ with σ² = −1 fixing the point of A where u = 1 (the top, x = e), never w_p. **Another object, declared** (the module docstring: "σ is the half-turn of Γ0(p)⁺ at the top of A (`u = 1`), never w_p (RC-03)"). The page's object is false on the page's own data: w_p fixes i/√p, which is off A on both floors (circle defect (x−e)² + y² − r² = 1 at p = 2 and 0.4 at p = 5), and w_p carries the endpoints of A (1.707…, 0.292…) to (−0.292…, −1.707…) at p = 2 and (0.723…, 0.276…) to (−0.276…, −0.723…) at p = 5, so w_p ∉ Stab(A) (float check, scratch). The Lean's σ is the object (6.20)'s "s_0 = 0" and (6.14)'s u = 1 require, and the theorem's printed lines 2045–2053 never say w_p; so (6.17) and (6.18) are stated as printed and the departure lives in the proof's Assembly (l. 2105) and the §6.2 normalisation (l. 1932–1933). Not the brief's one sanctioned deviation (RC-11); it rests on candidate RC-03 — the wall's call whether RC-03 carries it. (The Solution's σ, `as_aux_F02 = γ₀ w₂` with γ₀ = [[3,1],[2,1]], is (1/√2)[[2,−3],[2,−2]] = T w₂ T⁻¹ — fixed point 1 + i√2/2, the top — consistent.)

- `ra_080_cone_points` — Proposition 7.9 (iv), l. 2468: "> *(iv) The axis carries infinitely many cone points, strictly alternating in order and evenly" / l. 2469: "> spaced: with $u$ the unit-speed coordinate along the axis and $d = d(i,z_0)$,*" / l. 2470: "> $$\frac{u}{d} \in \{\ldots,-3,-1,1,3,\ldots\} \ \text{(order 4)}, \qquad" / l. 2471: "> \frac{u}{d} \in \{\ldots,-2,0,2,\ldots\} \ \text{(order 2)}, \tag{7.26}$$".
  - λ = 2cos(π/4) = √2 = λ₄; A = T S T = [[λ, λ²−1],[1, λ]] = [[√2, 1],[1, √2]] (5.36), trace 2√2 (l. 2449 "of trace $2\sqrt2$"). Axis: z² = λ² − 1 = 1, the unit semicircle (5.36)–(5.37). z₀ = e^{iπ/4} as printed (l. 2459–2460).
  - Infinitely many cone points: `Set.Infinite` — carried. Orders: only 2 and 4 occur on the axis — "strictly alternating in order" with the two order labels of (7.26); the page's "evenly spaced" makes (7.26) the full list of cone points. Carried.
  - Order 4 ⟺ |u|/d odd; order 2 ⟺ |u|/d even (0 included), via `arcFromI z = k · d(i, z₀)`, k ∈ ℕ. The page's u is signed and its origin is not printed; (7.26) puts 0 in the order-2 set and 1 at the order-4 point z₀ (clause (ii), (iii)), so the origin is an order-2 point, and i (S's fixed point, clause (ii)) is the natural one; both sets in (7.26) are symmetric under u ↦ −u, so the unsigned form over z ∈ A is equivalent to the signed one. Not a finding; a reading the wall may wish to see named.
  - IsConeOrder's "exact order" reading matches "cone point of order m"; sign-blind (gᵐ = ±1).
- `ra_080_stabilizer` — l. 2472: "> *and the stabilizer of the axis in $G(4)$ is the infinite dihedral group generated by the" / l. 2473: "> half-turns at consecutive points, with $\langle A \rangle$ its index-$2$ translation subgroup".
  - S fixes i and S² = −1; R² = (TS)² = [[1, −√2],[√2, −1]] (as (7.23)), fixes z₀, (R²)² = −1 (trace 0). S at u/d = 0 and (TS)² at u/d = 1: consecutive points. `StabAxis = closure {S, (TS)²}` — "generated by the half-turns at consecutive points", full preimage (S² = −1 in it). `StabAxis = {±Aᵏ, ±S Aᵏ}`, S A S⁻¹ = A⁻¹, Aᵏ ≠ ±1 (k ≠ 0): infinite dihedral mod ±1 with ⟨A⟩ (mod ±1) of index 2. Match.
  - l. 2474: "> — two passages per period, as in Proposition 7.2.*" — not a separate clause in the Lean; it follows from `{±Aᵏ, ±SAᵏ}` (the involutions are ±SAᵏ, two classes under conjugation by A, as (7.8)). An immediate corollary of `ra_080_stabilizer`; no finding.
  - `heckeS * A * heckeS⁻¹ = A⁻¹` is also clause (i)'s (7.22), l. 2453, as a matrix identity (TST symmetric, (7.3)).

**Sign convention, clause by clause:** every Lean clause is either ±-closed (StabAxis sets, ±Nᵏ, ±Aᵏ, gᵐ = ±1, |tr| < 2, closure groups containing −1) or forced by trace (σNσ⁻¹ = N⁻¹, SAS⁻¹ = A⁻¹); the action of SL(2,ℝ) on ℍ is the `SLAction` in which −1 acts trivially. No clause reads a sign the paper does not.

**The trap:** no statement of the unit has a hypothesis; none assumes a hard step (primitivity of N, Leg 1; the even-order parity, Leg 2; the Pell reduction, Leg 3; the cone orders of G(4)) — each is part of what the conclusion asserts.

**Stated more generally than printed:** none; `BeadLadder` is a uniform shape, delivered at exactly the two printed floors by `ra_065_floor2` and `ra_065_floor5`.

V3-UNCARRIED §6.2, Theorem 6.5, l. 1975 (6.15), "k odd ⟺ the bead is visible ⟺ N(εᵏ) = −1" — §6.3 calls its Leg 3 "Theorem 6.5's left-hand equivalence, arriving from underneath" (l. 2101: "visibility of its bead — is decided by the parity of the index. This is Theorem 6.5's left-hand"); no theorem of this unit states visibility. (Report only; the restated-from comments point at `RootAtlas/Necklace` as the §6.2 unit — whether it carries Theorem 6.5 is not read in part 1.)
V3-UNCARRIED §7.4, Proposition 7.9 (ii), (7.23), l. 2456 — the factorisation TST = (TS)²·S (in PSL) and that z₀ is the order-4 cone point whose stabiliser contributes (TS)²: the unit carries (TS)²'s matrix only implicitly (as `R ^ 2`), its fixing z₀, and z₀'s order 4 (via `ra_080_cone_points` at k = 1), not the factorisation.
V3-UNCARRIED §7.4, Proposition 7.9 (iii), (7.24)–(7.25), l. 2464–2466 — cosh d(i, z₀) = √2 and ℓ = 2d(i, z₀) = 2 ln(1+√2).
V3-UNCARRIED §7.4, Proposition 7.9 (v), l. 2476 ff. — the class contains a symmetric matrix; TST symmetric iff λ² = 2 iff q = 4.
V3-UNCARRIED §7.4, Proposition 7.10 (l. 2493 ff.), Proposition 7.12 (l. 2534 ff.), Theorem 7.13 (l. 2555 ff., (7.29)), Remark 7.14 (l. 2579 ff., (7.31)) — the G(5) statements of §7.4.
(Clause (i), (7.22), is carried as the last-but-one conjunct of `ra_080_stabilizer`. All of the above are report only: the unit's legs are RA-065 and RA-080, and which unit owns the rest is for part 2 and the wall.)

### 3. `Solution.lean`

- Imports, pasted: `import Mathlib` (l. 1) — the only import line.
- Restated declarations: the 20 public `def`s (`wMat` … `arcFromI`), each with its docstring, extracted from both files by `scratch/V3/extract_decls.py` and compared: 20/20 "identical"; `diff decls-challenge.txt decls-solution.txt` printed nothing, exit 0; both extracts sha256 `231c98994d51aaf1842170d0943d7a6692ed828405f4b9d7b90540dd3885a8ee`. No public def beyond the 20.
- Theorem statements: the four theorems' docstring-plus-signature text, extracted by `scratch/V3/extract_thms.py`: 4/4 identical to the Challenge; no theorem in the Solution under another `ra_` name.
- Meaning-changing constructs: `/usr/bin/grep` over the file for `sorry|admit|axiom|native_decide|implemented_by|csimp|instance|attribute|local notation|notation|macro|elab|set_option|unsafe|opaque|Classical.choice|decide :=` — no hit. Two `open`s inside the namespace: `open Matrix` (l. 157) and `open scoped Pointwise` (l. 1144), both before the theorems (l. 1779, 1790, 2274, 2899); the statements use element-level `•`, `-`, `^` and `Set.image`/`Set.range`, which Pointwise does not reinterpret, and the statement text is byte-identical to the Challenge's.
- Private helpers (`as_aux_` prefix): `as_aux_sends`, `as_aux_FixG`, `as_aux_mu`, `as_aux_G0R` (proved equal to `IsTypeI` by `as_aux_isTypeI_iff`), `as_aux_T`, `as_aux_Tz`, `as_aux_mult`, `as_aux_g02`, `as_aux_F02`, `as_aux_g05`, `as_aux_F05`, `as_aux_TyI`, `as_aux_TyII`, `as_aux_Model` — helpers for the proof; none replaces a paper object in a statement. Lemmas copied from `RootAtlas/Necklace/Solution.lean`, `RootAtlas/Floors/Solution.lean`, `RootAtlas/EvenStages/Solution.lean` and `RootAtlas/Axes/Solution.lean` carry comments naming their source — allowed by the build's rules; read as the rest.

### 4. Part-1 verdict

One `V3-FINDING` (the σ of `BeadLadder`: the Lean's half-turn at the top of A against the page's "namely w_p itself", declared as RC-03; the Lean's object is the true one). Everything else in `Challenge.lean` and `Solution.lean` reads as the page: V3-CLEAN for `ra_080_cone_points`, `ra_080_stabilizer`, every definition other than the σ clause of `BeadLadder`, and the Solution.

PART-1-CLOSED 2026-11-23T17:51:37Z

PART-2-OPENED 2026-11-23T17:51:46Z

## Part 2 — the marks and the notes

`V3-NOTES.md` sha256 `048faa9bd74a06f6292ff7add5a131caa48724880d8e3f737d7a4eaa5494a7b0` — equal to the brief's. `formalization.yaml` sha256 `35627bbc38ad1d915a23e571417f7d2699c6bb5a6da20f27df69d0a9abc8840f` — equal to the notes'. The served source's digest has not moved (`4467dd95` at the edition line), so no record quote needs a `print moved` line; spot-read: V1's "Part (iv) is bounded" sits at l. 2483 as cited.

Part 1 is not edited below; what part 2 changes in my reading is written here.

### (a) Marks

V3-MARK L:RA-065 — route: other · beyond: false — agrees with the manifest (`formalization.yaml` l. 120–121) and with the design's unit block (`UNITS-heavy-four.md` l. 27: beyond N, route O). Route: the printed proof (Legs 1–3, Assembly) runs Leg 1 through "a discrete group of isometries of a line, hence infinite cyclic or infinite dihedral" and the Assembly through w_p as the k = 0 half-turn (l. 2105); `Solution.lean` runs Leg 1 as a Euclid argument on the multipliers of the endpoint-fixing class (D3–D4, `as_aux_euclid`), the trace gap (2, n√p) and the even-order parity as lemmas (`as_aux_gap2/5`, `as_aux_ell2/5`), and the half-turn at the top as `as_aux_F02 = γ₀w₂` / `as_aux_F05 = γ₀w₅` (D8–D11) — another argument and another witness: other. Beyond: the theorem states (6.17)–(6.18) and the σ pin, which is equivalent to the print (below) — false.

V3-MARK L:RA-080 — route: other · beyond: false · count_held RC-06 — agrees with the manifest (l. 130–132) and the design block (l. 28: beyond N, route O). Route: the page prints no proof of (iv), only a bounded ball check (l. 2481–2488); the Lean proves it in G(4) itself through the Type-I/Type-II model (D13), the trace gap (`as_aux_gap4`), the setwise-stabiliser lemma shared with RA-065 (`as_aux_stab_set`, D14) and the point stabilisers (D19–D20) — not through RC-06's pointer route (Theorem 6.8 carried by conjugation). Beyond: false — the statement is (iv) as served, nothing more. The hold: RC-06 (statement-touching: either a proof pointer with the claim unchanged, or a statement bounded to the word-length-12 ball); the Lean states the SERVED unbounded text (`Set.Infinite`, ∀ z on the axis, no ball), neither corrected form.

**My part-1 V3-FINDING re-read.** The record settles it as a proof-only matter, and I agree: V1 l. 23's argument holds — the printed (6.18) puts ε⁰ = 1 in the reflection set, so some half-turn g of Stab(A) fixes the point u = 1; g = ±σNʲ for the printed σ, satisfies the same relation and generates the same {±Nᵏ, ±gNᵏ}; so the Lean's pinned σ makes `BeadLadder` equivalent to the printed (6.17)–(6.18), not stronger and not another statement. The object that differs is the PROOF's (l. 2105 "namely $w_p$ itself") and the §6.2 normalisation's (l. 1932–1933), both RC-03 (CANDIDATES l. 16: "no — Thm 6.8's proof (Assembly), not its statement"). Under notice item 6 that is `route: other` with no hold, which is what the yaml carries. The finding stands on disk as written in part 1 and is settled by this paragraph: no statement change; open only as RC-03's landing in the paper (the wall's).

### (b) Notes

`_UNIT-RA-AxisStabilizer.md`
- l. 12 (RA-065 marks, route other via RC-03) — settled; agrees with the yaml and my mark.
- l. 13 (RA-080 marks, RC-06) — settled; agrees.
- l. 15 (no split; 6.8 true as served; (iv) built to the served unbounded text; RC-06 a mark) — settled; my part 1 found the statements as served.
- l. 29 (sign / PSL: full preimages, set equality modulo ±1, σNσ⁻¹ = N⁻¹ exact, gᵐ = ±1) — settled; the same reading as my part-1 sign section.
- l. 33 (two coordinates, two names; origin i, unsigned) — settled; agrees with part 1.
- l. 64 (RC-03: i/√p off A, 3/2 vs 1/2 and 9/20 vs 1/20; σ existential at u = 1) — settled; my float defects 1 and 0.4 are the same differences.
- l. 72 (question to readers: is (6.17) carried exactly, is `reflSet` the page's reflection set, sign the three-set reading of (6.18)) — answered yes on all three (part 1 §2): settled.
- l. 73 (question: `IsConeOrder`, unsigned `arcFromI` with origin i, `closure {S, (TS)²}` for consecutive points) — answered yes on all three: settled.

`_V1-RA-AxisStabilizer.md`
- l. 11 (RA-065 V1-GREEN; marks confirmed) — settled; agrees.
- l. 12 (RA-080 V1-GREEN; served text, neither RC-06 form) — settled; agrees.
- l. 14 (no CC; RC-03 touches the proof only) — settled; agrees.
- l. 18 (σ named in the statement, never defined there; Assembly identifies it with w_p) — settled; my part 1 read the same.
- l. 23 (existential σ fixing u = 1 is not a strengthening) — settled; I accept the argument, and it is what re-reads my part-1 finding above.
- l. 55 (no σ = w_p, no "(= w_p)" normalisation encoded) — settled; agrees.
- l. 57 (no print-only claim beyond "σ undefined") — settled.
- l. 66 (coordinate origin; mathlib `dist` is the curvature −1 metric; cosh d(i, z₀) = √2) — settled; agrees with part 1.
- l. 82 (RC-06 read against the staged forms; the spec carries the served text) — settled; agrees.
- l. 84 (the print gives (iv) no proof; quote at l. 2483) — settled; my whole read of §7.4 finds no proof block for (iv).

`_V2-RA-AxisStabilizer.md`
- l. 33 (`uCoord` the bare (6.14) formula, no w_p normalisation) — settled; agrees.
- l. 43 (`arcFromI` the unsigned neighbour that says the same thing) — settled; agrees.
- l. 48 (σ and RC-03; σ satisfiable: (1/√2)[[2,−3],[2,−2]], (1/√5)[[5,−3],[10,−5]]) — settled; the Solution's `as_aux_F02 = [[3,1],[2,1]]·w₂` and `as_aux_F05 = [[3,1],[5,2]]·w₅` are exactly these matrices (multiplied out by hand).
- l. 53 (marks as the brief names them) — settled.

`BUILD-LOG.md`
- l. 30 (plan before Lean) — settled; no route bearing.
- l. 75 (comparator unchanged; yaml appended) — settled.
- l. 78 ("V₃ not seated … tools/check.sh not run") — superseded by later events: the check run of 2026-11-23T17:38:50Z on tree `df60960` (manifest PASS, per the brief and notes §(a)) and this seat. No route line in the log differs from the marks.

Notice (`NOTICE-2026-11-23-heavy-wave.md`)
- item 1 (what the unit is; `scope: beyond-agreed`) — settled: yaml l. 6–7 carry it.
- item 2 (templates with addenda) — settled for this unit; no bearing on the statements.
- item 3 (neighbours: restate where the page's object is the same; copy lemmas with a source comment) — settled: the 20 definitions read as the page's objects in part 1; copied lemmas carry their sources; no cross-unit import.
- item 4 (sequential proof parts, PLAN.md first) — settled: one part closed all four theorems (yaml l. 153–160).
- item 5 (a build past twenty minutes) — not triggered on the record I read; settled.
- item 6 (proof-only correction → route other, no hold; statement-touching → count_held) — settled for this unit: RA-065 route other, no hold (RC-03 proof-only); RA-080 count_held RC-06 (statement-touching).
- item 7 (unchanged rules) — settled; this seat ran no git, no Lean, no web.

Second look (`SECOND-LOOK-heavy-wave.md`)
- F-5 (D∞ and orders are PSL facts) — taken up: set equality modulo ±1 and gᵐ = ±1 throughout; settled.
- F-6 (two different u) — taken up: `uCoord` and `arcFromI`, no route through (6.13); settled.
- F-7 (count_held on a proof-only correction) — taken up for this unit: the yaml carries no hold on RA-065, route other (item 6's rule). Still open, for the wall: whether ruling word 3 ("RC-02/03/04/05's rows freeze only after their corrections land", as F-7 and CANDIDATES l. 31 read it) asks RA-065's row to wait on RC-03 regardless; and Generation's matching choice is not this unit's.
- F-12 (both inclusions; reflection set = bead set its own clause) — taken up: `beads = {u = εᵏ}` and `u '' beads = range εᵏ` carry both inclusions, `reflSet = beads` is its own conjunct; settled.
- l. 264–266 (RC-03 diagnosis; k = 0 half-turns; σ ≠ w_p) — taken up in the Lean (`as_aux_F02`, `as_aux_F05`); settled.
- l. 271–273 (RA-080 plan through the Type model; RC-06 a statement hold) — taken up (D13, D19); settled.
- l. 290–294 (LAUNCH-AFTER-FIXES; the two owed sentences are Reduction's and Generation's) — no item for this unit; settled here.
- Its part-1 reading of Theorem 6.8 (l. 77–104): my reading differs in one place only — classification: I wrote the σ pin as a V3-FINDING (another object than the proof's w_p) where l. 99–100 reads it as the statement surviving; in substance the same, and part 2 above settles it as theirs. Centre n/2 and radius √((pn² − 4)/(4p)) agree with my (1, √2/2) and (1/2, √5/10).

### (c) Errata and candidates
- `ERRATA-design-v0.3.md:16` (measured proof times; RA-105a; (10.6)) — no bearing on this unit's statements; settled.
- `CANDIDATES…:16` RC-03 — the Lean takes it up (σ = the top half-turn, never w_p); proof-only; still open for the wall: landing the replacement text at l. 1932–1933, 1947, 1961, 2104–2105. Its point (c) (at p = 2 the identification holds up to conjugation by T) and point (d) (false at p = 5 under every normalisation) do not touch the Lean, which states neither.
- `CANDIDATES…:19` RC-06 — the count hold on RA-080; the Lean states the served unbounded text; still open for the wall: which form lands (pointer, claim unchanged → the served statement stands; bounded form → RA-080's statement would no longer match).
- `CANDIDATES…:29` (count; RC-03 proof-touching) — consistent with the marks; settled.
- `CANDIDATES…:31` ("before the Lean rows freeze", RC-03 among them, RA-065 named) — still open, for the wall, as under F-7 above.
- `addendum-2-units:22` RC-24 (Prop 7.9 (v)) — not a statement of this unit (my V3-UNCARRIED (v)); its Axes provenance says (v) lives in `RootAtlas/Axes`; settled for this unit.
- `addendum-2-units:23` RC-25 (invisible-bead wording) — this unit defines no visibility; its note places Theorem 6.5's even-k half in Necklace, which answers my V3-UNCARRIED Theorem 6.5: carried by `RootAtlas/Necklace` (by that record, not read here); settled for this unit.
- `addendum-2-units:24` RC-26 ((7.23) holds in PSL, not as matrices) — this unit does not state (7.23) (`R ^ 2` is (TS)² as a matrix, which is exact); its "three Axes seats" place clause (ii) in Axes, answering my V3-UNCARRIED (ii); settled for this unit.
- `addendum-computed-legs:11` RC-17 (Obs 6.4's box) and `:12` RC-18 (Prop 6.7's box) — not statements of this unit; settled.
- `addendum-computed-legs:21` (the frames: the program's p = 2 axis is the centre-0 translate) — confirms the Lean uses the page's own axis (centre 1, radius √2/2 at p = 2), not the program's translate; settled.

**Part-1 uncarried, after part 2:** Theorem 6.5 → Necklace (RC-25's record); Proposition 7.9 (ii) and (v) → Axes (RC-26, RC-24 records); (i) carried here as a conjunct of `ra_080_stabilizer`. Still open, for the coordinator/wall: whether any unit carries Proposition 7.9 (iii) ((7.24)–(7.25)) and the G(5) statements of §7.4 (Propositions 7.10, 7.12, Theorem 7.13, Remark 7.14) — not answered by the files this seat may open.

### Verdict
`ra_065_floor2`, `ra_065_floor5`, `ra_080_cone_points`, `ra_080_stabilizer` and the 20 definitions say what the page says; the one part-1 finding (σ against the proof's w_p) is settled as a proof-only departure under RC-03, equivalent at the statement. Both marks agree with the manifest and the design block. Open for the wall: RC-03's and RC-06's landing; ruling word 3's reach over RA-065 (F-7); the owner of Proposition 7.9 (iii) and §7.4's G(5) statements.

### Scan
- Unit scan over `lean-papers/RootAtlas/AxisStabilizer/`: no output, exit 1 (clean).
- Self-scan of this file: `0` (run 2026-11-23T17:53:26Z, before this block was appended; re-run after, below).
- Self-scan re-run after the block: `0` (2026-11-23T17:53:26Z).

Files written: this file. Scratch (`units/AxisStabilizer/scratch/V3/`): `extract_decls.py`, `extract_thms.py`, `decls-challenge.txt`, `decls-solution.txt`, `wp_offaxis_check.py` (the float check of part 1, saved to the file after PART-1-CLOSED with the same code run inline before it); pdf text dumps `pdf-p50.txt`, `pdf-p60.txt`.
