edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 2026-11-23T12:57:14Z (Orchestrator/Papers/B1/draft/B1-PUB.md)
edition_read: e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T12:57:14Z (qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf)

# V₂ — statement fidelity, unit RA-Necklace (`RootAtlas/Necklace`; legs RA-063a, RA-063b)

Seat: V₂, fresh context, Opus. Brief `atlas-lean/units/Necklace/SEAT-V2.md`, sha256 `87d559c994a1fd1b0783996fdbf3a23dd5e83c57ab89ccdb35d53b0abade8e59` (begins `87d559c994a1fd1b`, as given). Both source digests equal the brief's. Challenge digest `624c3e92c51c805f5ce01cb46d929480b19fe588333946db97565e43fa1e64a6` at 12:57:14Z and again at 13:00:22Z, equal to `statement_sha256_draft:`. `Solution.lean` absent at 13:00:15Z (`ls`: No such file); not opened.

**Independence declared.** Not opened: `specs/_V1-RA-Necklace.md`, `BUILD-LOG.md`, any `scratch/M/` or `scratch/V1/` file. The `V1:` lines sit at the foot of `specs/RA-063a.md` and `specs/RA-063b.md`; the whole-file read the brief asks for put them in front of me. My verdicts rest on the passages read below and on my own exact check (`scratch/V2/v2check.py` → `v2check.out`, 358 PASS, 0 FAIL), written from the paper and the Challenge alone.

**Read.** `B1-PUB.md` l. 720–774 (§3.1: (3.1), (3.2), Proposition 3.1, (3.5), (3.6)), l. 1900–2110 (§6.2 whole, Observation 6.4, Theorem 6.5 and its proof, Remark 6.6, Proposition 6.7, Theorem 6.8 with (6.19) and Legs 1–3), l. 276–292 ((1.2)), l. 684–692 (§1.5: traces up to sign, ε_D, φ), l. 780–795 ((3.9)); RC-03 at `atlas-lean/CANDIDATES-root-atlas-2026-11-23.md` l. 16. Specs RA-063a, RA-063b whole. Challenge whole.

## Per-definition table

| Lean name | the paper's object, at its locus | verdict | reason |
|---|---|---|---|
| `wMat p` | w_p = (1/√p)[[0, −1], [p, 0]], (3.1) l. 729; (1.2) | V2-GREEN | Entry for entry. det = 1 at p = 2, 5 (check), so the singleton generator set `{g | ↑g = wMat p}` is non-empty and w_p is a real element of the group. |
| `Tmat` | T = [[1, 1], [0, 1]], (3.5) l. 756 | V2-GREEN | Verbatim. |
| `floorN p n` | N = Tⁿ w_p, (3.5) | V2-GREEN | The product as printed; equals (3.5)'s closed form (1/√p)[[np, −1], [p, 0]] (check). The n per floor: n = 2 at p = 2, n = 1 at p = 5 — (6.19) l. 2062–2064 prints exactly these, and "the floor element is the floor's systole" (l. 2070–2071) matches Observation 6.4's "systolic axis" (l. 1938, 1953): at p = 2 the rung n = 1 has trace √2 < 2 (elliptic), so n = 2 is the first hyperbolic Fricke rung (check). |
| `IsTypeI p g` | Γ0(p) ⊂ PSL(2, ℤ), read in SL(2, ℝ) (l. 726, l. 1917) | V2-GREEN | The image of mathlib's `Gamma0 p` (lower-left ≡ 0 mod p) under SL(2, ℤ) → SL(2, ℝ). Contains −1, which is harmless because `IsVisible` excludes it. |
| `FrickePlus p` | Γ0(p)⁺ = ⟨Γ0(p), w_p⟩, (3.2) l. 733, (1.2) | V2-GREEN | The generated subgroup, as (3.2) defines it. It contains −1, so it is the full preimage in SL(2, ℝ) of the paper's PSL group: membership, fixing a point and |tr| are all the same for g and −g. Every witness the statements need is a word in the generators: the integral elliptic fixers are generators, and each Fricke involution I found has the form γ·w_p with γ integral in Γ0(p) (check). |
| `IsEll g` | "elliptic" (l. 1913) | V2-GREEN | In PSL(2, ℝ) an element is elliptic when its trace, taken up to sign (§1.5), has absolute value < 2. |·| < 2 is that reading, and it excludes ±1. It agrees with the paper's own use: Leg 2's elliptic traces are 0 and ±√2 (l. 2080–2082). |
| `IsBdryFix M x` | a real fixed point of N, the ends of "the axis of … N" (l. 1911) | V2-GREEN | The Möbius fixed point with nonzero denominator. For `floorN` (lower-left ≠ 0) these are exactly the two finite real fixed points: 1 ± √2/2 and 1/2 ± √5/10 (check). |
| `axis M` | the axis of N (l. 1911) | V2-GREEN | The circle on the diameter between two distinct real fixed points, intersected with ℍ. It is used only at `floorN`, which has exactly two. The ordered pairs (x₁, x₂) and (x₂, x₁) give the same circle. |
| `IsSemicircle A e r` | "the semicircle of centre e and radius r" (l. 1922) | V2-GREEN | 0 < r, and A is the upper semicircle. It is *asserted* in each theorem (the first conjunct), so the (e, r) fed to u are A's own: (1, √2/2) and (1/2, √5/10) (check). |
| `uCoord e r z` | u(z) = (r − (x − e))/y, (6.14) l. 1927 | V2-GREEN | (6.14)'s last closed form, verbatim. On A it equals tan(θ/2) (check at θ = jπ/12), so it is a bijection of A onto (0, ∞) with z(u) as inverse (check). **No w_p normalisation is encoded** (l. 1932–1933, RC-03, false as printed: i/√p is not on A, check at both p). u = 1 is set by (6.14) alone, at the top of A (1 + i√2/2, resp. 1/2 + i√5/10). That point is fixed by a Fricke-coset involution γ·w_p, and no non-±1 integral matrix fixes it (check). So it is an invisible bead, which is what the printed k = 0 rows assert ("no"), and nothing in Theorem 6.5's statement moves. |
| `IsBead p A z` | "an elliptic fixed point of Γ0(p)⁺ lying on A" (l. 1913–1914) | V2-GREEN | On A, and fixed by an elliptic element of Γ0(p)⁺. It mentions neither visibility nor k. The order and the cone-point gloss are not encoded; no statement uses them. |
| `IsVisible p z` | "its stabiliser in Γ0(p)⁺ meets Γ0(p) ⊂ PSL(2, ℤ) nontrivially" (l. 1915–1917) | V2-GREEN | In SL(2, ℝ), −1 is in Γ0(p) and fixes every point. "Nontrivially" in PSL(2, ℤ) therefore must exclude ±1, and `g ≠ 1 ∧ g ≠ -1` does exactly that. Without the clause every point would be visible. With it, the even-k points have **no** non-±1 integral fixer at all, in all of SL(2, ℤ) (check, −12 ≤ k ≤ 12). On a bead, "not visible" coincides with the paper's *invisible* (whole stabiliser in the Fricke coset): the Fricke cosets are the only other part of Γ0(p)⁺, and the even-k beads carry Fricke involutions (check). |
| `BeadLaw p N e r ε ε' k` | (6.15) at the bead u = ε^k of A | V2-GREEN | (i) The point u = ε^k of A exists and is unique (`∃!`), so the following ∀ is never vacuous. (ii) It is a bead. (iii) k odd ⇔ visible. (iv) Visible ⇔ ε^k·ε'^k = −1. (iii) and (iv) are the printed chain k odd ⇔ visible ⇔ N(ε^k) = −1, written as two biconditionals. N(ε^k) is the field norm of (6.16): ε' is the Galois conjugate (1 − √2, resp. `goldenConj`), εε' = −1, and ε^k ε'^k = (−1)^k for all k in −12..12 (check). `zpow` covers k < 0. No hypothesis appears; k odd occurs only inside the biconditionals. |

## Per-theorem table

| theorem | leg | the print | verdict | reason |
|---|---|---|---|---|
| `ra_063b_floor2` | RA-063b (`beyond: true`) | Theorem 6.5 at Γ0(2)⁺, quantifier widened to k ∈ ℤ | V2-GREEN | The floor is Γ0(2)⁺, A = axis(T² w₂), and ε = ε₈ = 1 + √2 (l. 688, (3.9) with D = 8), matching l. 1939–1940. The statement is (6.15) at every k ∈ ℤ, which is more than the print and is marked `beyond: true`. Every clause is otherwise the print's. It holds in exact arithmetic for −12 ≤ k ≤ 12: odd k visible (an integral involution in Γ0(2)), even k invisible (Fricke involutions only). |
| `ra_063b_floor5` | RA-063b (`beyond: true`) | Theorem 6.5 at Γ0(5)⁺, quantifier widened to k ∈ ℤ | V2-GREEN | The floor is Γ0(5)⁺, A = axis(T w₅), ε = φ = `Real.goldenRatio` (l. 689; (3.9) with D = 5), and ε' = `Real.goldenConj`. The reading and the check are the same as for p = 2. |
| `ra_063a_accounting_law` | RA-063a (`beyond: false`) | "On both floors, and for every bead of Observation 6.4, k odd ⇔ visible ⇔ N(ε^k) = −1" (l. 1974–1975) | V2-GREEN | "On both floors" becomes one conjunction. **The range:** −5 ≤ k ≤ 5 at p = 2 and −8 ≤ k ≤ 10 at p = 5 are the beads of Observation 6.4. The Observation's own words are "every bead found" (l. 1938–1939), "Eleven consecutive k were recovered, −5 ≤ k ≤ 5" (l. 1952) and "Nineteen consecutive k were recovered, −8 ≤ k ≤ 10" (l. 1967), and these are named "the two ranges" (l. 1971). The seven-row tables are excerpts: Theorem 6.5's own table (l. 1987–1993) uses k = 4, 5 at p = 2, which lie outside the printed p = 2 rows (−3..3) but inside −5..5, and Proposition 6.7 lists pivots at k = ±5 for disc 8 and −7..9 for disc 5. Reading only the table rows would be weaker than the print. **Nothing more is asserted about those beads.** The statement asserts that the semicircle and the existence and uniqueness of the point u = ε^k are setup. Bead-hood is the presupposition of "every bead of Observation 6.4": without it the statement would be vacuous. The order column, the s-values and the per-period count are not asserted. It is RA-063b restricted to these ranges. |

## Points the brief named, answered

- **Sign convention.** The paper takes traces up to sign (§1.5, l. 686–688) and works in PSL. The SL(2, ℝ) statements are sign-blind wherever the paper's are (membership in `FrickePlus`, fixing z, |tr|). The one place a sign matters is "nontrivially", and there the ≠ ±1 clause supplies the reading.
- **Γ0(p)⁺ = (3.2):** yes. It is the closure of Γ0(p) and w_p, not a coset description.
- **The axis, centre, radius and u:** these are Proposition 3.1's N = Tⁿ w_p with n = 2 at p = 2 and n = 1 at p = 5 ((6.19)), the centre n/2, and the radius √(n²/4 − 1/p). The coordinate u is (6.14).
- **RC-03:** not encoded anywhere in the Challenge. `uCoord` takes only (e, r), and no definition or theorem mentions i/√p or the fixed point of w_p.
- **N(ε^k):** the field norm, (6.16).
- **The trap:** no statement assumes its hard step. `IsBead` and `IsVisible` are asserted, never assumed, and `∃!` rules out vacuity. The quantifiers are explicit: ∀ k ∈ ℤ, or the two ranges. No definition makes a clause trivially true:
  - `FrickePlus` is non-degenerate because det w_p = 1.
  - `IsVisible` excludes ±1.
  - `IsSemicircle` is a set equality with r > 0.
- **"Not in the record", with its grep.** RA-063b §8 says the print's proof is (6.16) only and that the first equivalence is deferred to Theorem 6.8 Leg 3. The greps, root `Orchestrator/Papers/B1/`:

  | token | count |
  |---|---|
  | `Proof of the first equivalence` | 0 |
  | `first equivalence` | 0 |
  | `Proof of the second equivalence` | 3 (B1-PUB.md, B1-FULL.md, section-6.md) |
  | `left-hand equivalence` | 3; B1-PUB.md l. 1983 points to Theorem 6.8; l. 2101–2102 reads "This is Theorem 6.5's left-hand equivalence" |

  Confirmed. It is a route note and changes no statement.
- **Record runs for the range, root `Orchestrator/Papers/B1/`:**

  | token | count |
  |---|---|
  | `for every bead of Observation 6.4` | 4 |
  | `Eleven consecutive` | 4 |
  | `Nineteen consecutive` | 3 |
  | `recall bounds on an enumeration` | 3 |
  | `The normalisation below puts` | 3 |

  The counts above 1 come from copies of the paper in sibling drafts in the same folder. B1-PUB.md is the served edition read.

## Exact check

`atlas-lean/units/Necklace/scratch/V2/v2check.py` (sha256 `4f4511ede980c270e5bd919b354c5d0474d48a6a629e141de910f0c4d86a7aba`) → `v2check.out` (sha256 `65a20ca9c467b8c1c6ac784a8df24cd7909af9cd5f5062e37c2584a43cd389a1`): **TOTAL PASS 358 FAIL 0**, sympy 1.14.0, `python3 -I`, run 2026-11-23T12:59:49Z.

**Per floor:**
- det w_p = 1.
- N matches (3.5), and tr N = n√p.
- N is the systole rung.
- The two real fixed points give (e, r) as stated.
- i/√p is not on A (RC-03).
- εε' = −1, and ε' is the Galois conjugate.
- z(U) lies on A, u(z(U)) = U, and u = tan(θ/2).
- N maps u to u/ε².

**Per k ∈ [−12, 12], both floors:**
- The point lies on A with u = ε^k.
- Its primitive fixed-point form is computed, and every integral fixer is enumerated from (2a + λB)² + λ²|Δ| = 4.
- Visible (a non-±1 integral fixer with p | c) holds exactly when k is odd. At even k there is no non-±1 integral fixer at all.
- Bead-hood is witnessed by an integral elliptic fixer at odd k, and by a Fricke involution γ·w_p at even k.
- N(ε^k) = (−1)^k.

**Printed tables:** every u cell is ε^k, and every visibility cell equals "k odd".

The first run reported two FAILs. They came from sympy's `trigsimp` not closing the symbolic half-angle identity; this was a script limit, not a mathematical failure. The check was replaced by exact angles jπ/12 and re-run: 0 FAIL.

## Verdicts

| leg | verdict |
|---|---|
| RA-063a | **V2-GREEN** |
| RA-063b | **V2-GREEN** |
| all thirteen definitions | **V2-GREEN** |

There are no drifts and no V2-CC.

## Signature

The Challenge digest is `624c3e92c51c805f5ce01cb46d929480b19fe588333946db97565e43fa1e64a6`. It equals `statement_sha256_draft:` in `RootAtlas/Necklace/formalization.yaml`. Two lines were appended after that line:

```
statement_sha256: "624c3e92c51c805f5ce01cb46d929480b19fe588333946db97565e43fa1e64a6"
v2_signed: "2026-11-23T13:00:22Z"
```

## Scan

The brief's self-scan was run at 2026-11-23T13:01:41Z, after every append. Each file reads 0:

```
<repo>/specs/_V2-RA-Necklace.md:0
<repo>/specs/RA-063a.md:0
<repo>/specs/RA-063b.md:0
<repo>/RootAtlas/Necklace/formalization.yaml:0
```

It was re-run after this section was written; the result is in the return.

## Files written

- `lean-papers/specs/_V2-RA-Necklace.md` (this file)
- `lean-papers/specs/RA-063a.md`: one `V2:` line appended
- `lean-papers/specs/RA-063b.md`: one `V2:` line appended
- `lean-papers/RootAtlas/Necklace/formalization.yaml`: the two signature lines appended
- scratch: `atlas-lean/units/Necklace/scratch/V2/v2check.py` and `v2check.out`
