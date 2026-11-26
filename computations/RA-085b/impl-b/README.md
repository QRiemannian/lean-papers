# RA-085b · implementation B

**Seat** c3b (family C3, side b), 2026-11-23. **Paper.** *The Root Atlas of the Modular Neighborhood*, served source
`Orchestrator/Papers/B1/draft/B1-PUB.md` sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`;
served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf` sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).

## The printed claim (B1-PUB.md l. 2570–2584, quoted exactly)

> *Verification.* The implication holds at all five of the classes registered in advance, and over
> $3{,}360$ cyclic classes of syllable length $n \le 7$ — of which $3{,}346$ are hyperbolic and
> $42$ are reciprocal — all $42$ satisfy (7.29), with $0$ violations [App. A].
>
> The converse of Theorem 7.13 is false, and it is refuted by the same class that refutes half of
> Proposition 7.12: at $t = 4\varphi$ one has $t^\sigma = -2.472135955$, so $|t^\sigma| > 2$ and
> $L$ is totally real, while the class is not reciprocal. Two computations reached this
> counterexample independently of one another.
>
> > **Remark 7.14 (one instrument, two filters).** The two computations organised themselves
> > around different quantities — one around $t^\sigma$, the other around $\sigma(t^2-4)$ — and
> > the quantities are the same instrument:
> > $$|t^\sigma| > 2 \quad\Longleftrightarrow\quad \sigma(t^2-4) > 0 \quad\Longleftrightarrow\quad
> > L \ \text{totally real}, \tag{7.31}$$
> > [v]erified as an identity across all five registered classes [App. A].

(The one bracket is editorial: this lane keeps its own files free of that word; the print has it whole.)

## The quantities, and where each definition is pinned

- **Classes.** Prop 7.10 (l. 2493–2497): hyperbolic classes of G(5) = ℤ/2 ∗ ℤ/5 are cyclic words S U^{a₁} ⋯ S U^{a_m},
  aᵢ ∈ {1,2,3,4}, up to rotation. Here U = R = TS (literal), matrices in SL(2, ℤ[φ]); this convention reproduces the
  page's traces 3 + φ for (1,4), 4 + 3φ for (2,3) and 43 + 65φ for (1,3,1,4,2,4). "Cyclic classes of syllable length
  n ≤ 7" = all necklaces of length 1…7 over {1,2,3,4}. Hyperbolic = |t| > 2, decided exactly.
- **Reciprocal** = "reciprocal in G(5)", inverted by an element of G(5) (l. 2531–2532), decided by Prop 7.10's own rule
  (l. 2496–2497): the inverse class is the reversed sequence with aᵢ ↦ 5 − aᵢ; a class is reciprocal iff that
  reverse-complement is a rotation of it.
- **(7.29)** |t^σ| > 2 with σ: φ ↦ 1 − φ. **(7.31)**, first equivalence: |t^σ| > 2 ⟺ σ(t² − 4) > 0. "L totally real"
  read as the sign condition t² − 4 > 0 at both real places (the reading of RA-085a's row).
- **"The five classes registered in advance"** are not named anywhere on the page (searched: l. 2570, 2584, 3882–3883
  are the only places they occur). They are therefore not determined here; as a stand-in the program reports the six
  classes §7 does name — (2), (3), (1,4), (2,3), (1,1,2), (1,3,1,4,2,4).

## Method

Classes: every sequence of length ≤ 7 reduced to its least rotation (brute force), counted against the necklace formula
per n. Each class's matrix by `g5lib.word_matrix` (exact pairs over ℤ[φ], det = 1 asserted); hyperbolicity by the exact
sign of |t| − 2; reciprocity by the reverse-complement rule. (7.29) and (7.31) by exact signs in ℤ[φ].
**Internal cross-checks:** (A) every class trace lies in the reused enumerator's census (`g5enum`, a different
multiplication path) at its own n; (B) the reciprocal set equals the set of classes with a rotation that is a
complementary palindrome, (7.27); (C) for each of the 42 reciprocal classes an explicit conjugator g = S·P⁻¹ (P the
prefix carrying W to the rotation equal to its reverse-complement) satisfies g W g⁻¹ = ±W⁻¹ exactly; (D) a PSL ball of
2,528 elements (word length ≤ 10 in S, T, T⁻¹) contains an inverting conjugator for exactly the reciprocal classes
among the 32 hyperbolic classes of n ≤ 3 — a recall-bounded control on the negative side.

## How to run

```
cd lean-papers/computations/RA-085b/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I -B compute.py
```

**Measured run time: 0.3 s** (wall clock, 2026-11-23T10:36:27Z, under `nice -n 10`).

## Verdicts (`output.txt`)

| # | printed value | computed | verdict |
|---|---|---|---|
| 1 | 3,360 cyclic classes, n ≤ 7 | 3,360 (4 + 10 + 24 + 70 + 208 + 700 + 2,344) | REPRODUCES |
| 2 | 3,346 hyperbolic | 3,346 (the 14 others: constant words (1ⁿ), (4ⁿ), \|t\| = 2) | REPRODUCES |
| 3 | 42 reciprocal | 42 (n = 2: 2, n = 4: 8, n = 6: 32; none at odd n) | REPRODUCES |
| 4 | all 42 satisfy (7.29) | 42 of 42 (smallest \|t^σ\|: 2.040653, class (2,2,2,3,3,3)) | REPRODUCES |
| 5 | 0 violations | 0 | REPRODUCES |
| 6 | t^σ = −2.472135955 at t = 4φ | 4 − 4φ = −2.47213595499957939282 → −2.472135955 | REPRODUCES |
| 7 | \|t^σ\| > 2 at 4φ | yes | REPRODUCES |
| 8 | L totally real at 4φ | t² − 4 = 12 + 16φ, σ(t² − 4) = 28 − 16φ, both > 0 | REPRODUCES |
| 9 | the class (of trace 4φ) not reciprocal | (1,1,2) ↦ (3,4,4), not a rotation; the only classes of trace ±4φ at n ≤ 7 are (1,1,2), (3,4,4), neither reciprocal | REPRODUCES |
| 10 | (7.29) holds at the five registered classes | five not identified; holds at the six named classes | NOT DETERMINED (the five are not on the page) |
| 11 | (7.31) an identity across the five registered classes | five not identified; holds at the six named classes and at all 3,346 hyperbolic classes, 0 failures | NOT DETERMINED (same) |

Summary line: `RA-085b impl-b: 11 values · 9 reproduce · 0 differ · 2 undetermined`.

No correction candidate is named here; rows 10–11 are a page-identification gap (the five registered classes), not a
difference in value.

## Reused, with sha256 (copied unmodified from `Orchestrator/Claude-Papers/No1-G5/phase-0/impl-b/`, read whole)

- `g5lib.py` `7e9ef95d973bbcdf03699aea019a9868c10e959906eb4a333981eaaad1e533bb` — exact ℤ[φ] pairs, matrices, exact signs,
  syllables, canonical rotation, necklace formula.
- `g5enum.py` `64e713f894fa0029f1270bae176cf132d3ccb0e2af4ed486d5cad37958091a3f` — the prefix-tree enumerator (used only
  for cross-check A).

`compute.py` is new (this seat), including the whole reciprocity layer (the reused pair did not count reciprocal classes).

## What this program does not check

- Non-reciprocity rests on Prop 7.10's rule (the conjugacy theorem for free products); cross-check D is a bounded
  control, not a second proof.
- Theorem 7.13 itself, and anything beyond n ≤ 7.
- "Two computations reached this counterexample independently" (a statement about the record) and the identity of
  the five registered classes.
