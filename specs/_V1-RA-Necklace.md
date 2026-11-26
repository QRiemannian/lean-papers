# V₁ — spec fidelity, unit RA-Necklace (RA-063a, RA-063b)

edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 2026-11-23T12:46:48Z (Orchestrator/Papers/B1/draft/B1-PUB.md)
edition_read: e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T12:46:48Z (qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf)

Both equal the brief's digests. Brief `atlas-lean/units/Necklace/SEAT-V1.md`, sha256 begins `d3a1180047928f4e` (checked). Seat opened 2026-11-23T12:46:48Z, verdicts 2026-11-23T12:49:47Z (`date -u`).

**Read first, before the specs:** `B1-PUB.md` l. 1909–1993 (§6.2 whole, Obs 6.4, Thm 6.5 and its proof and table), l. 725–770 (§3.1, (3.1)–(3.6), Prop 3.1), l. 41–44 ((1.2) and the two-coset sentence), l. 280–286 (traces up to sign; ε_D), l. 688–689 (ε₈ = 1 + √2, ε₅ = φ), l. 789 ((3.9)), l. 2040–2125 (§6.3, Thm 6.8, (6.19), Legs 1–3, the Assembly). The served pdf's text of Thm 6.5 and the definitions (`pdftotext -layout -f 47 -l 48`) reads the same words as the md.

## Per-leg verdicts

| leg | verdict | clock | line count (brief's command) |
|---|---|---|---|
| RA-063a | **V1-GREEN** | 2026-11-23T12:49:47Z | `0 Lean line(s) over 100 code points` |
| RA-063b | **V1-GREEN** | 2026-11-23T12:49:47Z | `0 Lean line(s) over 100 code points` |

**RA-063b** is exactly the second head's restated F1 row (`SECOND-HEAD-inventory-v0.2.md` l. 55–61, a pointer): for every k ∈ ℤ, the point u = ε^k of A is fixed by an elliptic element of Γ0(p)⁺, and its stabiliser meets Γ0(p) (nontrivially) ⇔ k odd ⇔ N(ε^k) = −1; marked `beyond: true`, more than the print by the quantifier on k alone. The two extra conjuncts (`IsSemicircle` of A, and `∃!` the point u = ε^k on A) are the setup the print writes in words at l. 1911 and l. 1922–1923, asserted rather than assumed, and true.

**RA-063a** is the printed statement — "On both floors, and for every bead of Observation 6.4" (l. 1974) — as one named theorem, both floors conjoined, an immediate corollary of RA-063b by restricting k.

## Conventions confirmed (each against the print)

- **Γ0(p)⁺.** Print: "$\Gamma_0(p)^{+} \;=\; \langle\,\Gamma_0(p),\, w_p\,\rangle$" (3.2), l. 733, and (1.2), l. 41. Spec: `Subgroup.closure ({IsTypeI} ∪ {g | ↑g = wMat p})` in SL(2, ℝ). This is (3.2) itself. The departure from the design's Type I ∪ Type II key keeps the paper's object: the closure contains −1 (it lies in `Gamma0 p`), so it is the full preimage of the PSL group, which l. 43 calls the disjoint union of Γ0(p) and w_pΓ0(p). Nothing in either statement depends on that equality. The bead witnesses are words in the generators. The not-visible direction uses `IsTypeI`, which is defined without `FrickePlus`: the even-k points are fixed by no integral matrix other than ±1, in all of SL(2, ℤ). The set `{g | ↑g = wMat p}` is a singleton, since det w_p = 1.
- **(i) "nontrivially".** Print: "its stabiliser in $\Gamma_0(p)^{+}$ meets $\Gamma_0(p) \subset \mathrm{PSL}(2,\mathbb Z)$ nontrivially" (l. 1916–1917). Spec: `∃ g ∈ FrickePlus p, g • z = z ∧ IsTypeI p g ∧ g ≠ 1 ∧ g ≠ -1`. The print sits in PSL(2, ℤ), where the trivial class is {±1}, so this is the paper's reading. Without the clause, −1 would make every point visible and the even-k half would be false. My own check confirms that the clause decides the truth: every even-k point has a primitive form of discriminant −8 (p = 2) or −20 (p = 5), and t² − Δv² = 4 then forces v = 0, so ±1 is its whole integral stabiliser.
- **(ii) "elliptic".** `IsEll g := |tr g| < 2` in SL(2, ℝ). This is sign-blind, excludes ±1 and equals `Matrix.IsElliptic` at det 1. The realised elliptic traces of Leg 2 (l. 2081–2082: 0, ±√2) all satisfy it.
- **(iii) The SL(2, ℝ) carrier.** The paper works in PSL(2, ℝ) with traces up to sign (l. 280–282). Bead-hood, fixing z and ellipticity are all invariant under g ↦ −g, so the lift changes no truth value once "nontrivially" is read as ≠ ±1.
- **The axis.** Print: "let $A$ be the axis of a Fricke-coset element $N$ of trace $n\sqrt p$, as constructed in Proposition 3.1" (l. 1911–1912). Spec: `axis (floorN p n)` with `floorN p n = Tmat ^ n * wMat p`, the first equality of (3.5), at n = 2 (p = 2) and n = 1 (p = 5). These are (6.19)'s values (l. 2061–2064) and the floors' systoles (Leg 1, l. 2066–2072). My own exact run gives fixed points 1 ± √2/2 and 1/2 ± √5/10, so centre and radius are (1, √2/2) and (1/2, √5/10), as asserted. `axis M` is the semicircle on the diameter between two distinct real fixed points, and `IsBdryFix` excludes ∞ by its denominator guard (floorN's lower-left entry √p ≠ 0).
- **The coordinate.** Print (6.14): "$u(z) := \tan(\theta/2) = \ldots = \frac{r - (x-e)}{y} = e^{\,s}$". Spec: `uCoord e r z = (r - (z.re - e)) / z.im`, verbatim. (e, r) are pinned to A by the asserted `IsSemicircle` conjunct, so they are not free parameters.
- **RC-03 is not encoded.** No definition puts u = 1 at w_p's fixed point. u = 1 is the top of A by (6.14) alone. My run confirms that i/√p lies on A at neither p, so the l. 1932–1933 sentence is false as printed. Thm 6.5's statement does not use it: the k = 0 point is the top of A, a bead (fixed by a Fricke-coset involution, count 2 below) and not visible.
- **The norm.** Print: "On the norm-$(-1)$ side $N(\varepsilon_D) = -1$, so $N(\varepsilon_D^{\,k}) = (-1)^k$" (6.16), with ε₈ = 1 + √2 (l. 688) and ε₅ = φ (l. 689; (3.9), D = 5, u = v = 1). Spec: `ε ^ k * ε' ^ k` in ℝ with ε' = 1 − √2, resp. `Real.goldenConj`, using `zpow`. This is the field norm x·σ(x) of ℚ(√D) applied to ε^k, because σ(ε^k) = σ(ε)^k, including k < 0. It is the paper's norm.
- **The chain of biconditionals.** Print: "$k \text{ odd} \iff \text{the bead is visible} \iff N(\varepsilon^k) = -1$". Spec: `(Odd k ↔ IsVisible p z) ∧ (IsVisible p z ↔ ε ^ k * ε' ^ k = -1)`. Equivalent, and nothing is added.
- **No splits.** M made none (`V1-SPLIT-OK` / `V1-SPLIT-WRONG` do not apply).

## Definitions — each against its defining locus

| Lean name | locus read | verdict |
|---|---|---|
| `wMat p` | (3.1), l. 729 | **Paper's object.** (1/√p)[[0, −1], [p, 0]] entry for entry. |
| `Tmat` | (3.5), l. 756 | **Paper's object.** |
| `floorN p n` | (3.5), l. 755; (6.19), l. 2061–2064 | **Paper's object.** The product Tⁿ w_p, with n per floor as in (6.19). |
| `IsTypeI p g` | l. 726, l. 1917 | **Paper's object.** The image of `Gamma0 p` in SL(2, ℝ). Fricke-coset elements are never integral (entries in √p·ℤ with det 1 force a contradiction), so this is exactly Γ0(p) inside Γ0(p)⁺. |
| `FrickePlus p` | (3.2), l. 733; (1.2), l. 41 | **Paper's object.** The generated subgroup, not a neighbour (see (iii)). |
| `IsEll g` | l. 1913; l. 2081–2082 | **Paper's object.** |
| `IsBdryFix M x` | l. 1911 | **Paper's object.** A finite real fixed point of the Möbius map. |
| `axis M` | l. 1911 | **Paper's object** for the only matrices it is applied to (two real fixed points; the conjunct `IsSemicircle` asserts the resulting set). |
| `IsSemicircle A e r` | l. 1922–1923 | **Paper's object.** Asserted of A, never assumed. |
| `uCoord e r z` | (6.14), l. 1926–1928 | **Paper's object.** Verbatim, with no w_p normalisation. |
| `IsBead p A z` | l. 1913–1914 | **Paper's object.** "an elliptic fixed point of $\Gamma_0(p)^{+}$ lying on $A$". It encodes no visibility, no order and no k. |
| `IsVisible p z` | l. 1915–1917 | **Paper's object**, with "nontrivially" read in PSL(2, ℤ) as ≠ ±1. That reading is what keeps it from being true of every point. |
| `BeadLaw p N e r ε ε' k` | (6.15), l. 1975 | **Paper's statement at one k.** The point u = ε^k exists uniquely on A, is a bead, and satisfies (6.15). No hypothesis is added: every clause is a conclusion. |

## RA-063a's k-range — decided from the print

Print, Obs 6.4: "every bead / found sits at an exact integer multiple of … with $u = \varepsilon_8^{\,k}$" (l. 1938–1940); "Eleven consecutive $k$ were recovered, $-5 \le k \le 5$, with no exceptions" (l. 1952); "Nineteen consecutive $k$ were recovered, $-8 \le k \le 10$, from the same box." (l. 1967); "The two ranges are recall bounds on an enumeration" (l. 1971). The beads of Observation 6.4 are the beads it found. The tables print an excerpt of seven rows (k = −3..3, −2..4) inside the recovered ranges. **The spec's reading (−5 ≤ k ≤ 5 at p = 2, −8 ≤ k ≤ 10 at p = 5) is the printed statement.** One more piece of evidence M did not cite: Thm 6.5's own table (l. 1987–1993) runs k = 1..5 on both floors, so at p = 2 it includes k = 4, 5, which lie outside Observation 6.4's printed rows but inside the recovered range. The paper itself applies the theorem across the recovered range.

**Bead-hood is asserted, and that is not stronger than the print.** "for every bead of Observation 6.4" quantifies over objects that Observation 6.4 asserts to be beads. The quantifier presupposes their bead-hood, and the theorem is about them. Asserting bead-hood (through `BeadLaw`'s `IsBead`) carries that presupposition into the statement. A hypothetical form ("for every z that is a bead with u(z) = ε^k") would be weaker than the print and could be vacuous, which is the trap. The order column, the s-values and "no other bead was found" are not asserted (RA-062, RA-065), and (6.15) itself is unchanged. The bead-hood is true at every k in range (independent check below).

## Drifts

None.

## CCs

None. I agree with M's "no CC-CANDIDATE": (6.15) is true as printed at every k of both ranges. RC-03 sits outside the statement (l. 1932–1933, the k = 0 cells, Thm 6.8's Assembly).

**Observation for the correction track (not a CC of either leg; Thm 6.5 uses *visible* only):** l. 1917–1918 defines *invisible* as "its whole stabiliser lies in the Fricke coset". Read literally, that is never true, because the identity of the stabiliser lies in Γ0(p) and not in the Fricke coset. The intended reading is "every nontrivial element of the stabiliser lies in the Fricke coset", which is what RA-063b §3's note uses. I found no record of this wording in the atlas-lean tree outside this unit (`/usr/bin/grep -rn -i -E 'its whole|whole stabili'` over `atlas-lean/`: only copies of the paper's text). It is offered as a candidate, wording only.

## Independent check (my route, not M's)

`atlas-lean/units/Necklace/scratch/V1/indep.py` → `indep.out` (sympy, exact; **290 PASS, 0 FAIL**; sha256 `indep.py` `c33b9a34ec8bf9ccd51bbb2e32c633b5f37f885b0860325b5e5495c634d1b8f8`, `indep.out` `df61f1a7c7ca696892e1fe246470633b4e1e64411081fd056bae661749b2851c`). This route does not use equivariance. For each k it computes the point u = ε^k of A from (6.14) and its primitive integral fixed-point form (A, B, C) with Δ = B² − 4AC. It classifies the whole integral stabiliser by t² − Δv² = 4 and keeps the elements with p | Av (Γ0(p)), and it solves for Fricke-coset elliptic elements (1/√p)[[pa, b], [pc, pd]] directly. Every element found is checked exactly to fix z with det 1.
- p = 2, k = −7..7 (covers −5..5): odd k have Δ = −4 with an order-2 Γ0(2) element ≠ ±1, plus four Fricke-coset elliptic elements (trace ±√2, order 4). Even k have Δ = −8, an integral stabiliser of ±1 only, and two Fricke involutions. Bead at every k; visible ⇔ odd ⇔ norm −1 at every k.
- p = 5, k = −9..11 (covers −8..10): odd k have Δ = −4 with a Γ0(5) involution ≠ ±1 and no Fricke elliptic. Even k have Δ = −20, an integral stabiliser of ±1 only, and two Fricke involutions. Same three facts at every k. All orders are 2, which agrees with Obs 6.4.
- i/√p is on A at neither p (RC-03).

M's `certs.py` was not rerun. The independent route covers both ranges.

## Print-only greps

Neither spec nor the unit summary calls any printed clause "print-only" or "not in the record": `/usr/bin/grep -n -i -E 'print-only|not in the record'` over the three files gives no hit (exit 1). No grep over `Orchestrator/Papers/B1/` is therefore owed.

## Scan

The brief's `/usr/bin/grep -c -i -E …` over the three files written or appended reads `0` for each (output pasted in the seat's return).

## Files written

- `lean-papers/specs/_V1-RA-Necklace.md` (this file)
- `lean-papers/specs/RA-063a.md`, `lean-papers/specs/RA-063b.md`: one `V1:` line appended to each, no other line touched
- scratch `atlas-lean/units/Necklace/scratch/V1/indep.py`, `indep.out`. A later step may read `indep.out` for the per-k forms and the Γ0(p) witnesses; it is not required by the L route, which is RA-063b §8.
