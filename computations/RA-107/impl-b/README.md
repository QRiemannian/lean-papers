# RA-107 · implementation B

**Seat** c3b (family C3, side b), 2026-11-23. **Paper.** *The Root Atlas of the Modular Neighborhood*, served source
`Orchestrator/Papers/B1/draft/B1-PUB.md` sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`;
served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf` sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).

## The printed claim (B1-PUB.md l. 3459–3465, quoted exactly)

> No separation argument, no gap argument and no interval-arithmetic argument can therefore settle
> the question, however deep the enumeration: the evidence such an argument would collect is
> exactly what a false statement with a shrinking gap would also produce (§A.3). The computed record bears
> the mechanism out — at syllable depth $12$ the realized non-integer trace nearest to $\mathbb Z$
> is $75023 + 121393\varphi = 271440.9999963\ldots$, whose $\varphi$-coefficient is $F_{26}$ (at
> depth $10$ it is $4179 + 6765\varphi = 15124.999934\ldots$, with coefficient $F_{20}$), and the
> near misses generally are the convergents of $\varphi$ [App. A].

## The quantity, and where it is pinned

"Realized non-integer trace at syllable depth K": a distinct literal trace x + yφ, y ≠ 0, of some sequence
R^{a₁}S ⋯ R^{a_k}S with k ≤ K (all 4^k sequences per k, rotations included), sign-distinguished — the census of
Remark 5.7 (l. 1633–1637), which this paragraph's "computed record" continues. "Nearest to ℤ": least |t − n| over
integers n, compared exactly. "Depth 12" is read cumulatively (k ≤ 12); the program also reports exactly k = 12 and
k = 10, which give the same minimisers. Fₙ with F₁ = F₂ = 1.

## Method

The No. 1 pair's second implementation (`g5enum.enumerate_traces(5, 12)`, exact ℤ[φ] pairs, det = 1 asserted at all
22,369,620 nodes). For each value, `g5lib.nearest_int_phi` gives the exact nearest integer n and δ = t − n as a ℤ[φ]
element; minima and ties are decided by the exact comparator on |δ|. The minimal distances are matched exactly against
φ^{−26} and φ^{−20} built in ℤ[φ] (φ⁻¹ = φ − 1). **Internal cross-check:** the whole minimiser set at each of the four
scopes is recomputed independently in 50-digit decimals and agrees exactly. For the "convergents" sentence the program
orders the distinct |y| at depth ≤ 12 by exact distance and marks the Fibonacci ones, and lists the minimiser's |y| at
every cumulative depth 1…12.

## How to run

```
cd lean-papers/computations/RA-107/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I -B compute.py
```

**Measured run time: 26.8 s** (wall clock, 2026-11-23T10:31:18Z, under `nice -n 10`); the census is 25.6 s of it.

## Verdicts (`output.txt`)

| # | printed value | computed | verdict |
|---|---|---|---|
| 1 | 75023 + 121393φ is the nearest at depth 12 | it attains the minimum distance 196418 − 121393φ = φ^{−26} | REPRODUCES |
| 2 | "the" nearest — one value | **two values tie**: 75023 + 121393φ and 75027 + 121393φ (witnesses (1,3,2,2,3,2,2,2,3,3,2,3), (1,3,2,2,3,3,3,2,3,3,2,3)) | DIFFERS |
| 3 | 271440.9999963… | 271440.99999631598530809941 → 271440.9999963 at 7 decimals | REPRODUCES |
| 4 | φ-coefficient F₂₆ | 121393 = F₂₆ | REPRODUCES |
| 5 | 4179 + 6765φ at depth 10 | attains the minimum 10946 − 6765φ = φ^{−20} | REPRODUCES |
| 6 | "it is" — one value at depth 10 | **two values tie**: 4179 + 6765φ and 4183 + 6765φ | DIFFERS |
| 7 | 15124.999934… | 15124.99993389303864810403 → 15124.999934 at 6 decimals | REPRODUCES |
| 8 | coefficient F₂₀ | 6765 = F₂₀ | REPRODUCES |
| 9 | the near misses generally are the convergents of φ | qualitative; data: the minimiser's \|y\| is Fibonacci at every depth K = 1…12 except K = 7 (\|y\| = 754); of the 10 / 20 nearest distinct \|y\| at depth ≤ 12, 7 / 9 are Fibonacci | NOT DETERMINED ("generally" carries no count) |

Summary line: `RA-107 impl-b: 9 values · 6 reproduce · 2 differ · 1 undetermined`.

**The two differences (rows 2 and 6) are the tie named by W-F8** in
`correction-wave/CC-A1-root-atlas-table-11-1-density-2026-10-29.md` §3 (the ties at φ^{−26} and φ^{−20}); the
value, decimal and Fibonacci index printed are each right. The tie is forced: the distance depends on y alone, so any
two realized values with the same y tie. Up to sign the attaining sets are the same two values.

## Reused, with sha256 (copied unmodified from `Orchestrator/Claude-Papers/No1-G5/phase-0/impl-b/`, read whole)

- `g5lib.py` `7e9ef95d973bbcdf03699aea019a9868c10e959906eb4a333981eaaad1e533bb` — exact ℤ[φ] pairs, exact comparator,
  exact nearest integer to x + yφ (via `isqrt(5y²)`), formatting.
- `g5enum.py` `64e713f894fa0029f1270bae176cf132d3ccb0e2af4ed486d5cad37958091a3f` — the prefix-tree enumerator.

`compute.py` is new (this seat).

## What this program does not check

- (11.3) and the Binet mechanism of the preceding proof (l. 3440–3457) — outside this leg's lines.
- Whether a value nearer to ℤ exists beyond depth 12; the statement is about the depth-12 record only.
- The pointer "[App. A]" (CC-A1 W-F9 notes Appendix A has no §11 table).
