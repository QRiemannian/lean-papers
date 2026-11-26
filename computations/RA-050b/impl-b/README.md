# RA-050b · implementation B

**Seat** c3b (family C3, side b), 2026-11-23. **Paper.** *The Root Atlas of the Modular Neighborhood*, served source
`Orchestrator/Papers/B1/draft/B1-PUB.md` sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`;
served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf` sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).

## The printed claim (B1-PUB.md l. 1625–1637, quoted exactly)

> *Verification.* Over the $6{,}141$ distinct realized trace values to syllable count $k \le 9$ —
> sign-distinguished, with the five rotation traces $0, \pm\varphi, \pm\varphi^{-1}$, the convention of
> Remark 5.7 — neither $\sqrt5$ nor $3$ occurs [App. A]. The value $2+\varphi = 3.618033988750\ldots$ also failed to
> occur in that sample, but it lies **above** $2\varphi$ and is therefore a bounded negative only, not
> covered by Corollary 5.6. Independently and earlier, a ball of $34{,}942$ elements of $G(5)$ —
> syllable length $\le 14$ in $\{S, T, T^{-1}\}$, $408$ distinct traces — returned no element of trace
> $\sqrt5$, and recorded that this was not a proof [App. A].
>
> > **Remark 5.7 (the integer traces).** Corollary 5.6 excludes $3$ but says nothing about integer traces
> > above $2\varphi$. The realized integer traces of $G(5)$ are $\{0, \pm 2\}$ over all cyclically
> > reduced words of syllable length $\le 12$ — exhaustive over conjugacy classes at that depth,
> > $22{,}369{,}620$ words visited, $182{,}474$ distinct traces — and no more than that is claimed
> > here; §11 states what stands in the way of more.

## The quantities, and where each definition is pinned

- **Words and traces.** A syllable sequence (a₁,…,a_k), aᵢ ∈ {1,2,3,4}, is the literal product R^{a₁}S ⋯ R^{a_k}S in
  SL(2, ℤ[φ]), S = [[0,−1],[1,0]], T = [[1,φ],[0,1]], R = TS (Prop 7.10's U = R; the convention reproduces Prop 7.12(ii)'s
  trace 43 + 65φ for (1,3,1,4,2,4), see RA-085b). "Words visited" = all 4^k sequences per k, rotations included — which
  is why the census is exhaustive over conjugacy classes. "Sign-distinguished" = the literal trace of this lift.
- **"with the five rotation traces"** (l. 1626) = the traces 0, ±φ, ±φ⁻¹ of S and R^a, added to the word traces. The
  same convention is applied to Remark 5.7's 182,474 (l. 1626 names Remark 5.7 as its source).
- **The ball** (l. 1630, "syllable length ≤ 14 in {S, T, T⁻¹}"): pinned as the distinct elements of PSL(2, ℤ[φ])
  (matrices up to sign) at word length ≤ 14 in the letters S, T, T⁻¹, grown breadth-first from I; "distinct traces"
  counted up to sign (the trace of a PSL element). This is the only reading I tried that the page admits directly, and it
  gives both printed counts. (The same reading at q = 4 gives 6,268 elements at length ≤ 12, the count printed in
  Theorem 8.2's Verification — computed in RA-109's cross-check.)

## Method

The No. 1 pair's second implementation: `g5enum.enumerate_traces(5, 12)` walks the prefix tree of all 22,369,620
sequences of k ≤ 12, one exact 2×2 product over ℤ[φ] per node (integer pairs x + yφ, φ² = φ + 1), asserting det = 1 at
every node, and records per distinct trace the bitmask of syllable counts at which it occurs. Counts at k ≤ 9 and k ≤ 12
are read from the masks. Membership tests for √5 = −1 + 2φ, 3 and 2 + φ are exact pair lookups (both signs).
"2 + φ above 2φ" is the exact sign of 2 − φ. The ball is a fresh breadth-first search over PSL keys (min of M, −M).
**Internal cross-checks:** (A) a second multiplication path (`g5lib.word_matrix`, generic `mmul`) over all 5,460
sequences of k ≤ 6 gives exactly the census's value set; (B) a declared float pass finds no k ≤ 9 trace within 10⁻⁹ of
|√5|, 3 or 2 + φ.

## How to run

```
cd lean-papers/computations/RA-050b/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I -B compute.py
```

Python 3.14.4, standard library only (plus the two copied files beside it). **Measured run time: 26.1 s** (wall clock,
2026-11-23T10:29:08Z, under `nice -n 10`); the depth-12 census is 24 s of it.

## Verdicts (`output.txt`)

| # | printed value | computed | verdict |
|---|---|---|---|
| 1 | 6,141 distinct traces, k ≤ 9 (signed, + 5 rotation traces) | 6,141 = 6,136 + 5 | REPRODUCES |
| 2 | √5 does not occur | absent (both signs) | REPRODUCES |
| 3 | 3 does not occur | absent (both signs) | REPRODUCES |
| 4 | 2 + φ does not occur in that sample | absent (both signs) | REPRODUCES |
| 5 | 2 + φ = 3.618033988750… | 3.61803398874989484820 → 3.618033988750 at the printed 12 decimals | REPRODUCES |
| 6 | 2 + φ lies above 2φ | 2 − φ > 0 (exact) | REPRODUCES |
| 7 | ball of 34,942 elements | 34,942 (pinned reading above) | REPRODUCES |
| 8 | 408 distinct traces | 408 up to sign | REPRODUCES |
| 9 | no element of trace √5 in the ball | none | REPRODUCES |
| 10 | 22,369,620 words visited | 22,369,620 = Σ_{k=1}^{12} 4^k | REPRODUCES |
| 11 | 182,474 distinct traces, k ≤ 12 | 182,474 = 182,469 + 5 | REPRODUCES |
| 12 | integer traces {0, ±2}, k ≤ 12 | {−2, 0, 2} (words give ±2 only; 0 is tr S) | REPRODUCES |

Summary line: `RA-050b impl-b: 12 values · 12 reproduce · 0 differ · 0 undetermined`.

Rounding rule for printed decimals: the printed digits must equal the computed value rounded to that many places.

## Reused, with sha256 (copied unmodified from `Orchestrator/Claude-Papers/No1-G5/phase-0/impl-b/`, read whole)

- `g5lib.py` `7e9ef95d973bbcdf03699aea019a9868c10e959906eb4a333981eaaad1e533bb` — exact pair arithmetic in ℤ[φ] / ℤ[√2],
  2×2 matrices as 8-tuples, exact sign of p + q√5 by squared integers, the literal syllables R^aS, mod-p reductions.
- `g5enum.py` `64e713f894fa0029f1270bae176cf132d3ccb0e2af4ed486d5cad37958091a3f` — the prefix-tree enumerator
  (inline generic product, det asserted per node, packed per-value record: k-mask, mod-2 order mask, witness).

`compute.py` is new (this seat).

## What this program does not check

- It does not prove anything beyond the enumerated depth: Corollary 5.6 and the k ≤ 12 integer-trace statement are
  finite censuses here, as on the page.
- The sign-distinguished counts are properties of the literal lift; another lift (e.g. R³, R⁴ replaced by −R⁻², −R⁻¹)
  changes signed counts and not up-to-sign ones.
- The ball's reading is pinned, not stated on the page; it is the reading that reproduces both numbers.
- "Recorded that this was not a proof" and "[App. A]" are not computed.
