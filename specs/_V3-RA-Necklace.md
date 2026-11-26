edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T18:02:55Z
challenge_lean: 624c3e92c51c805f5ce01cb46d929480b19fe588333946db97565e43fa1e64a6 — equal to the brief's V₂ signature (checked 2026-11-23T18:02:55Z)
solution_lean: 227ec82a515daa438b4b66cf0f197ebc7c410e6769f49f464a0032df826ff0e6 (read, not signed)

# V₃ — the row-independent pass, unit RA-Necklace (`RootAtlas/Necklace`)

Seat: general-purpose leaf, Opus, fresh context; brief `units/Necklace/SEAT-V3.md` (sha256 `c0499f49f24b7d17…`, checked at the seat's start). Read only: no Lean, no `lake`, no check tool, no git, no web.

## Part 1 — the seat's own reading (opened before this part closed: the served source, the served pdf, `Challenge.lean`, `Solution.lean`; and, for one name-collision question in item 3, a read-only grep of the Mathlib sources under `lean-papers/.lake/`)

### 1. Sections read, whole, in the served source `B1-PUB.md`
- §6.2 "The axis as a necklace", l. 1909–2039 — the definitions of bead / necklace / visible / invisible / pivot (l. 1911–1920), (6.13)–(6.14) (l. 1922–1936), Observation 6.4 with both tables (l. 1938–1969), l. 1971–1972, Theorem 6.5 with (6.15), its proof (6.16) and the parity table (l. 1974–1993), Remark 6.6 (l. 1995–2016), Proposition 6.7 and its paragraph (l. 2018–2038). This is the unit's section (the docstrings' loci: l. 1974–1993, l. 1911–1928).
- §6 opening and §6.1, l. 1810–1908 — ε₈ = 1 + √2, N(ε₈) = −1, p = 2, n = 2 at (6.1)–(6.2).
- §6.3, l. 2040–2128 — Theorem 6.8, (6.19) (n = 2 at p = 2, n = 1 at p = 5), Leg 3, the Assembly (l. 2104–2116).
- §6.4, l. 2129–2185 — Remark 6.9 (the scope of the bead law).
- Conventions: §1.5, l. 278–315 (traces up to sign, l. 280–285; ε_D indexed by discriminant, l. 286–287; φ the golden ratio, l. 291–292; *bead*, *visible* as the paper's own terms, l. 311); §3.1, l. 724–779 ((3.1) l. 729, (3.2) l. 733, the Fricke coset l. 735, Proposition 3.1 and (3.5) l. 752–761); §3.2, l. 780–799 ((3.9) l. 789); Table 2.8 l. 688–689 (ε₈ = 1 + √2; ε₅ = φ); the introduction's statement of the law, l. 180–189.
- Served pdf (`pdftotext -layout`, dump in the scratch): Observation 6.4 on p. 47, Theorem 6.5 on p. 48 (the docstrings' p. 48 agrees).

### 2. `Challenge.lean` against the page, definition by definition
- `wMat` — l. 729: "$$w_p \;=\; \frac{1}{\sqrt p}\begin{pmatrix} 0 & -1 \\ p & 0\end{pmatrix} \tag{3.1}$$". The paper's matrix, sign as printed. Agrees.
- `Tmat`, `floorN` — l. 755: "$$N \;=\; T^{\,n} w_p \;=\; \frac{1}{\sqrt p}\begin{pmatrix} np & -1 \\ p & 0\end{pmatrix},". Agrees. Floors: `floorN 2 2` is l. 1831: "p = 2,\quad n = 2"; `floorN 5 1` is l. 2064: "p = 5,\ n = 1".
- `IsTypeI` — the lifts to SL(2, ℤ) of l. 1917: "$\Gamma_0(p) \subset \mathrm{PSL}(2,\mathbb Z)$ nontrivially", read in SL(2, ℝ). Both lifts of each class are present (−1 ∈ Γ0(p)). Agrees.
- `FrickePlus` — l. 733: "$$\Gamma_0(p)^{+} \;=\; \langle\,\Gamma_0(p),\, w_p\,\rangle. \tag{3.2}$$". The closure contains −1, so it is the full preimage in SL(2, ℝ) of the paper's PSL group. Agrees.
- `IsEll` — `|tr g| < 2`; sign-free, so it reads a PSL class whichever lift is taken. Agrees with l. 1913: "A *bead* is an elliptic".
- `IsBdryFix`, `axis` — the geodesic between the two real fixed points (finite ones; ∞ excluded by the first clause). The paper's A is l. 1911: "$A$ be the axis of a Fricke-coset element $N$ of trace" (n√p, Proposition 3.1). For `floorN p n` the lower-left entry is √p ≠ 0, so ∞ is not a fixed point and both fixed points are finite; the definition is the paper's A at these two matrices, not a neighbour. The theorems pin it further by `IsSemicircle`: the seat's own computation of the fixed points — p = 2: 2x² − 4x + 1 = 0, x = 1 ± √2/2; p = 5: 5x² − 5x + 1 = 0, x = 1/2 ± √5/10 — gives exactly the `e`, `r` fed to the theorems, (1, √2/2) and (1/2, √5/10).
- `IsSemicircle` — l. 1922: "For the geodesic that is the semicircle of centre $e$". Agrees (with 0 < r).
- `uCoord` — l. 1927: "\frac{r - (x-e)}{y}" — the last printed form of (6.14), verbatim. Agrees. The arclength identities (6.13) and (6.14)'s "= e^s" are not carried (a definitional display; see `V3-UNCARRIED` below).
- `IsBead` — l. 1913: "A *bead* is an elliptic" · l. 1914: "fixed point of $\Gamma_0(p)^{+}$ lying on $A$". Agrees (z ∈ A, fixed by an elliptic element of Γ0(p)⁺). The necklace's orders (l. 1915: "the *necklace* is the set of beads with their orders") are not part of the bead.
- `IsVisible` — l. 1916: "bead is called *visible* when its stabiliser in $\Gamma_0(p)^{+}$ meets" · l. 1917: "$\Gamma_0(p) \subset \mathrm{PSL}(2,\mathbb Z)$ nontrivially". "Nontrivially" in PSL is `g ≠ 1 ∧ g ≠ -1` in SL. Agrees. (Mathlib has a root-level `IsVisible`, `Mathlib/Analysis/Convex/Visible.lean` l. 46; inside `namespace RootAtlas.Necklace` the unit's own declaration is the one both files' `BeadLaw` bodies name, and both files elaborate it in the same context, so the collision changes nothing between them.)
- `BeadLaw` — l. 1975: "$$k \text{ odd} \iff \text{the bead is visible} \iff N(\varepsilon^k) = -1. \tag{6.15}$$", at the point of A with l. 1940: "$u = \varepsilon_8^{\,k}$" / l. 1955: "$u = \varphi^k$". N(ε^k) is written `ε ^ k * ε' ^ k` with ε' = 1 − √2 (the conjugate of ε₈) and `Real.goldenConj` = (1 − √5)/2 (the conjugate of φ): the field norm, for every k ∈ ℤ (zpow). Agrees.

**The sign convention, clause by clause.** The paper's group is in PSL(2, ℝ), traces up to sign (l. 280: "Traces are taken up to sign throughout"). The unit's clauses that could carry a sign: elliptic is `|tr| < 2` (sign-free); "nontrivially" excludes both ±1; Γ0(p) and Γ0(p)⁺ are full preimages (−1 inside); SL(2, ℝ) acts on ℍ with −1 trivial; fixed points and axes are sign-free. No statement of the unit asserts a trace value, so no "tr g = t or tr g = −t" clause is needed and none is missing. The convention is the paper's.

**The trap.** The three theorems carry no hypotheses at all; no hard step is assumed.

**The theorems.**
- `ra_063a_accounting_law` — l. 1974: "On both floors, and for every bead of Observation 6.4," with the ranges l. 1952: "$-5 \le k \le 5$" (p = 2) and l. 1967: "$-8 \le k \le 10$" (p = 5). The Lean delivers (6.15) at each such k. It also asserts, as conjuncts, that the point u = ε^k exists uniquely on A and IS a bead — the content of Observation 6.4's position column (l. 1939: "found sits at an exact integer multiple of $\operatorname{Reg}\mathbb Q(\sqrt 2) = \ln(1+\sqrt2)$", l. 1940, l. 1955), which the printed theorem presupposes when it says "every bead of Observation 6.4". That makes the Lean stronger than Theorem 6.5 alone, but only by a printed claim, and the printed theorem is delivered by dropping conjuncts; nothing is made easier. Not a finding; noted for part 2's `beyond`.
- `ra_063b_floor2`, `ra_063b_floor5` — the same law for every k ∈ ℤ. Printed where the paper removes the range: l. 1971: "The two ranges are recall bounds on an enumeration, not the extent of the phenomenon; §6.3 removes"; the introduction, l. 185: "for all $k$: the cone points on the axis sit at the integer multiples of the regulator, indexed by" and l. 187: "group sees (Theorem 6.5)."; Theorem 6.8's (6.18) for "ε^k is a bead, all k"; Leg 3, l. 2101: "visibility of its bead — is decided by the parity of the index. This is Theorem 6.5's left-hand". More general than Theorem 6.5 as numbered; the printed statement is delivered by `ra_063a_accounting_law`, an immediate corollary (restriction of k). Allowed.
- RC-11 (Theorem 8.10's m ≥ 1) does not bear on this unit.

**V3-CLEAN** — every definition and every theorem of `Challenge.lean` says what the page says; no weaker, unflagged-stronger, other-object or extra-hypothesis statement found.

**Paper-side note (not a Lean finding; the unit already declines it, docstring "no w_p normalisation of u (RC-03)").** l. 1932: "The normalisation below puts $u = 1$ at the fixed point of" · l. 1933: "$w_p$ itself." Read literally of (3.1), this fails at both floors: w_p's fixed point is i/√p, and |i/√2 − 1|² = 3/2 ≠ r² = 1/2 at p = 2, |i/√5 − 1/2|² = 9/20 ≠ r² = 1/20 at p = 5, so it is not on A. The u = 1 point of (6.14) is the top e + ir, fixed by a Γ0(p)-translate of w_p in the Fricke coset (Solution's `F₀ = γ₀ w_p`, γ₀ = (3 1; 2 1) at p = 2 — which equals T w_2 T⁻¹ — and (3 1; 5 2) at p = 5). The same looseness is at l. 1947: "no ($= w_2$)", l. 1961: "no ($= w_5$)", and in Theorem 6.8's Assembly, l. 2105: "contains at least one half-turn, namely $w_p$ itself, which is the $k = 0$ bead of Observation 6.4." (w_p does not stabilise A: w_2(1 + √2/2) = −1/(2 + √2), not a fixed point of N). The Lean follows (6.14) as printed and is unaffected; the page's sentence wants "a Γ0(p)-conjugate of w_p".

**V3-UNCARRIED (report only; §6.2's printed formal statements no theorem of the unit carries; scope is the wall's):**
- `V3-UNCARRIED` Observation 6.4, l. 1939: "found sits at an exact integer multiple of $\operatorname{Reg}\mathbb Q(\sqrt 2) = \ln(1+\sqrt2)$" — the converse inclusion (every bead of A on the ladder): the unit carries {u = ε^k} ⊂ beads, not beads ⊂ {u = ε^k}. (For all k this is Theorem 6.8's (6.18) "exactly" — another unit's leg, if any.)
- `V3-UNCARRIED` Observation 6.4, l. 1940: "with $u = \varepsilon_8^{\,k}$, the orders alternating $4$ and $2$:*" and l. 1955: "$u = \varphi^k$, and every order is $2$:*" — the order column.
- `V3-UNCARRIED` Observation 6.4, l. 1969: "are $4$ beads on each floor, of which $2$ are visible.*" — the per-period count (and the s = k·Reg column of both tables).
- `V3-UNCARRIED` (6.13) l. 1925 and (6.14)'s "= e^s" l. 1928 — the arclength reading of u (definitional display).
- `V3-UNCARRIED` Remark 6.6, l. 2002: "order $4$; stabiliser meets $\Gamma_0(2)$" / "order $2$; stabiliser in $\Gamma_0(5)$" (the p = 5 row is stronger than "meets"); l. 2003: "stabiliser wholly in the Fricke coset" (the unit carries only ¬visible); the rows beads per X(1) period and pivots seen from X(1) (l. 2006–2007); the order-4 point reached through its square (l. 2009–2011).
- `V3-UNCARRIED` Proposition 6.7, l. 2027: "two pivots per period on both floors, and the pivots are precisely the odd-$k$ beads." — with the k-lists of l. 2024–2025.
- `V3-UNCARRIED` l. 2033: "$(a-c)^2 - 2c^2 = -1$, and a sweep over $c \le 10^5$ returns" — the orbit-of-i criterion on the t = 6 axis (a verification paragraph's statement).

### 3. `Solution.lean`
- Import lines (pasted): `Solution.lean:1:import Mathlib` — the only import (`Challenge.lean:1:import Mathlib`).
- Restated declarations: the region `namespace RootAtlas.Necklace` … `BeadLaw` (docstrings included) extracted from both files and compared: `diff` output empty, exit 0 (75 lines each); the same region with comments stripped: empty, exit 0 (33 lines each). The three theorem statements (`theorem` … `:= by`) extracted from both files: `diff` output empty, exit 0 (13 lines each). Byte-identical.
- Meaning-changing constructs: a scan for `instance|attribute|notation|macro|local|set_option|open|unsafe|implemented_by|extern` finds only l. 27 `open scoped MatrixGroups UpperHalfPlane` (restated) and l. 102 `open Matrix` (opened after the restated block, before the helpers; Mathlib carries no `Matrix.`-namespaced declaration named `axis`, `floorN`, `BeadLaw`, `IsSemicircle`, `uCoord`, `IsBead`, `IsVisible`, `IsEll`, `Tmat`, `wMat`, `IsTypeI`, `FrickePlus` or `IsBdryFix` — grep over `.lake/packages/mathlib/Mathlib`, the only hit being the root-level `IsVisible` above — so it re-resolves nothing in the theorem statements). A count of `sorry|axiom|native_decide|admit`: 0. The helpers are `private` with prefix `nk_aux_`; the private defs (`nk_aux_G0R`, `nk_aux_pt`, `nk_aux_W`, `nk_aux_T`, `nk_aux_Tz`, `nk_aux_N`, `nk_aux_g02`, `nk_aux_F02`, `nk_aux_E12`, `nk_aux_g05`, `nk_aux_F05`, `nk_aux_E15`) are new objects or SL-packagings of the unit's matrices (`nk_aux_W_coe : … = wMat p := rfl`, `nk_aux_N_coe : … = floorN p n`; `nk_aux_isTypeI_iff` relates `nk_aux_G0R` to `IsTypeI` by `simp` on the definitions) — none redefines a paper object the statements use.
- `V3-CLEAN` for `Solution.lean`.

PART-1-CLOSED 2026-11-23T18:08:13Z
PART-2-OPENED 2026-11-23T18:08:22Z

## Part 2 — the marks and the notes (V3-NOTES.md sha256 `da7a4ea1d326268658b3023cc2d7a5bb542ea3e0eb3d0a5e1844b379eca47700`, checked at the opening — equal to the brief's; `formalization.yaml` sha256 `1f93c38c58d88b97d7763c26d4d3392b371967eea8b2fa710d99cc16569bd99f`, equal to the notes' cut)

### (a) The legs
- `V3-MARK L:RA-063a — route: other · beyond: false — agrees with the manifest` (and with the unit block, UNITS-tier-ii.md l. 138, N / O). Route: the printed proof proves only the second equivalence, (6.16), and hands the left-hand one to Theorem 6.8 (l. 1983–1984; Leg 3, l. 2098–2102, the Pell coset table); `Solution.lean` l. 1020–1028 restricts `ra_063b_floor2` / `ra_063b_floor5`, whose left equivalence goes by N-equivariance and two base points, not by Leg 3's table — other. Its right equivalence `(εε')^k = (−1)^k` is (6.16) itself, so the route is printed on that half and other on the half that carries the content; "other" is the right mark for the leg. Beyond: part 1 found the statement stronger than Theorem 6.5 *as numbered* only by Observation 6.4's own printed position claim (the point u = ε^k is a bead) plus setup (`IsSemicircle`, `∃!`); nothing it asserts is beyond the page, so `false` stands.
- `V3-MARK L:RA-063b — route: other · beyond: true — agrees with the manifest` (and with the unit block, l. 139, Y / O). Route: BUILD-LOG l. 21 and `Solution.lean`'s header l. 13–22 and helpers (`nk_aux_main`, `nk_aux_step2`/`nk_aux_step5`, base points `nk_aux_F02`/`nk_aux_F05` at u = 1 and `nk_aux_E12`/`nk_aux_E15` at u = ε) are an induction in steps of two under conjugation by N, not the D∞ assembly with Leg 3's coset table. The seat's own spot-check of the base points from the matrices: E₁ = (1 −1; 2 −1) fixes 1/2 + i/2, on A at p = 2 ((1/2 − 1)² + 1/4 = 1/2 = r²) with u = (√2/2 + 1/2)/(1/2) = 1 + √2; E₁ = (2 −1; 5 −2) fixes 2/5 + i/5, on A at p = 5 (1/100 + 4/100 = 1/20 = r²) with u = (√5/10 + 1/10)/(1/5) = φ. Beyond: by the k-quantifier, relative to Theorem 6.5 as numbered (l. 1974, "every bead of Observation 6.4"); the paper's prose does claim the all-k law (l. 185–187, l. 1971, l. 2101), but no numbered statement prints (6.15) for all k, so `true` is the honest mark.

### (b) The notes
- `_UNIT-` l. 15 (no split, no CC-CANDIDATE, RC-03 not encoded, RA-063a a corollary stated by name): settled — part 1 reached each of these independently from the page and the two Lean files.
- `_UNIT-` l. 60 (i/√p not on A at either p; the certificates are not printed clauses): settled — part 1's own arithmetic (3/2 vs 1/2; 9/20 vs 1/20) agrees; the route note agrees with the `other` marks above.
- `_V1-` l. 17 (RA-063b = the second head's F1 row; the two extra conjuncts are setup, asserted and true): settled — agrees with part 1.
- `_V1-` l. 29 (RC-03 not encoded; u = 1 is the top of A by (6.14) alone): settled.
- `_V1-` l. 64 (no CC-CANDIDATE): settled — agrees.
- `_V1-` l. 66 (the "invisible" wording, l. 1917–1918, never true read literally): still open, for the correction track and the wall (filed as RC-25, addendum-2 l. 23, CONFIRMED as wording). The seat agrees with the observation; part 1 did not raise it because the unit carries only `IsVisible` and its negation, which is the intended reading (`g ≠ 1 ∧ g ≠ -1`); it touches no Lean statement.
- `_V2-` l. 25 (`uCoord` verbatim; no w_p normalisation; the top of A an invisible bead): settled — agrees.
- `_V2-` l. 34 (`ra_063b_floor2` beyond by the quantifier; exact-arithmetic spot range −12 ≤ k ≤ 12): settled — agrees with the mark.
- `_V2-` l. 36 (`ra_063a`'s ranges are the printed recall ranges l. 1952 / l. 1967, not the seven-row table excerpts; bead-hood is the presupposition, not an addition): settled — part 1 read it the same way.
- `_V2-` l. 43 (RC-03 not encoded anywhere in the Challenge): settled.
- `_V2-` l. 58 (the left-hand-equivalence token count: the page proves only the second equivalence and points the first to Theorem 6.8; "a route note and changes no statement"): settled — it is the ground of both `route: other` marks above.
- BUILD-LOG l. 21 (ROUTE L:RA-063b): agrees with the manifest's `route: other`; it says so itself ("does not use the coset table of Theorem 6.8 Leg 3"), and `Solution.lean` bears it out. No call to make.
- BUILD-LOG l. 22 (ROUTE L:RA-063a, the immediate corollary): agrees — `Solution.lean` l. 1027–1028 is exactly the restriction. Mark `other` inherited; agrees.

### (c) The errata and candidates lines
- CANDIDATES l. 16, **RC-03**: still open, for the correction track and the wall (a wording repair of l. 1932–1933, l. 1947, l. 1961, l. 2104–2105; marked outside Theorem 6.5's and Theorem 6.8's statements). The unit is unaffected: it encodes no w_p normalisation. **A correction to part 1's last sentence of its paper-side note:** part 1 wrote that the page's sentence wants "a Γ0(p)-conjugate of w_p"; that is right at p = 2 (F₀ = T w₂ T⁻¹, T ∈ Γ0(2)) and wrong at p = 5, where RC-03 (d) says F₀ is not conjugate to w₅ in Γ0(5)⁺. The seat's own check of (d) by another route: a conjugate of w₅ by any element of Γ0(5)⁺ fixes a point of the Γ0(5)⁺-orbit of i/√5, and that orbit is the Γ0(5)-orbit (w₅ fixes i/√5); for γ = (a b; c d) ∈ Γ0(5) with γ(i/√5) = 1/2 + i√5/10 the imaginary parts force (1/√5)/|ci/√5 + d|² = √5/10, i.e. c²/5 + d² = 2 with 5 | c — no integer solution. So F₀ at p = 5 is a Fricke-coset involution not conjugate to w₅, and the right wording is RC-03's own ("a Fricke-coset involution"), not part 1's.
- addendum-2 l. 23, **RC-25**: still open (wording, for the correction track and the wall); the unit's `IsVisible` carries the non-identity clause, as part 1 read.
- addendum-2 l. 36 (no unit repairs a statement; RC-25's non-identity clause signed as the paper's object): settled — agrees with part 1's reading of `IsVisible`.
- addendum-computed-legs l. 11, **RC-17** (Observation 6.4's ±60 box undefined): open for the correction track and the wall, wording only; no statement of this unit moves — the unit carries the printed ranges (l. 1952, l. 1967) and `ra_063b_*` covers every k, so the frame question (eleven beads in the program's frame, thirteen, −5…7, on the page's own axis) cannot falsify any theorem here. A reader's note for the wall: on the page's own axis Observation 6.4's "every bead found" set is −5…7 at p = 2, so the unit's −5 ≤ k ≤ 5 is the printed range, which is a subset of the beads the page's axis would give; nothing is lost because `ra_063b_floor2` carries all k.
- addendum-computed-legs l. 12, **RC-18** (Proposition 6.7's pivot box): open for the correction track; Proposition 6.7 is part 1's `V3-UNCARRIED` item, so no theorem of the unit touches it.
- addendum-computed-legs l. 19 and l. 21 (the PROVISIONAL mark on RC-17 / RC-18 and its lifting by the frame note): settled by the 11:03:28Z note; nothing for this unit.

Part 2 changes no part-1 verdict: `V3-CLEAN` (Challenge and Solution) stands; the one change is the wording correction to part 1's paper-side note recorded under (c).

## Scan line (run 2026-11-23T18:09:42Z)
- Unit scan over `lean-papers/RootAtlas/Necklace/`: no output; exit 1 (clean).
- Self-scan over this file: `0`; exit 1 (clean).

## Files
- Written: `lean-papers/specs/_V3-RA-Necklace.md` (this file).
- Scratch (outside the file list): `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Necklace/scratch/V3/pdf-dump.txt` (the served pdf's `pdftotext -layout` dump). Extraction and diff helpers lived in the session scratchpad only.
