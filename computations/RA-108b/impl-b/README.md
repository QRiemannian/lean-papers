# RA-108b · implementation B

**Seat** c3b (family C3, side b), 2026-11-23. **Paper.** *The Root Atlas of the Modular Neighborhood*, served source
`Orchestrator/Papers/B1/draft/B1-PUB.md` sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`;
served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf` sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).

## The printed claim (B1-PUB.md l. 3467–3487; the counts at l. 3480–3485), quoted exactly

> $$\operatorname{tr}(w) \in \mathbb Z \;\Longrightarrow\;
> \text{the image of } w \text{ in } A_5 \text{ has order } 1,\ 2 \text{ or } 3,
> \text{ never } 5. \tag{11.4}$$
>
> The condition is necessary and not sufficient, and its ceiling is measured rather than estimated:
> of the $182{,}471$ distinct non-integer trace values at syllable depth $12$, exactly $68{,}758$
> arise from classes that also satisfy (11.4) [App. A]. Adjoining the analogous congruences at the further inert primes
> $3$, $7$ and $13$ narrows the survivors without emptying them — $32$ classes of syllable length
> at most $8$ pass all four, each of them removed instead by exact arithmetic in
> $\mathbb Z[\varphi]$ [App. A].

## The quantities, and where each definition is pinned

- **Population.** As Remark 5.7 (l. 1625–1637): distinct literal traces of all sequences of syllable count k ≤ 12,
  sign-distinguished, **with** the rotation traces (the convention l. 1626 names). 182,471 = the census's 182,474 minus
  its three integer values {0, ±2}; of the 182,471, four are rotation values (φ, −φ, ±φ⁻¹).
- **"Arise from classes that also satisfy (11.4)"**: values with at least one realizing sequence whose image in
  SL(2, 𝔽₄) ≅ A₅ (reduction φ ↦ ω) has order 1, 2 or 3. The order is read from the exact matrix's mod-2 code via the
  60-element order table, not through the trace.
- **"The analogous congruence" at an odd inert prime p** (pinned from l. 3470–3474, the char-2 argument transported):
  tr(w) ∈ ℤ forces tr(w) mod p ∈ 𝔽_p ⊂ 𝔽_{p²} = ℤ[φ]/(p), i.e. **p | y** for tr = x + yφ (trace form). Its order-stratum
  form — the order o of w̄ in SL(2, 𝔽_{p²}) satisfies o | p − 1, o | p + 1 or o ∈ {p, 2p} — is the same condition (it
  reads o ∈ {1,2,3} at p = 2, i.e. (11.4)). "Pass all four" = p | y for p = 2, 3, 7, 13 ⟺ 546 | y.
- **"Classes"** = cyclic words up to rotation, as everywhere else in the paper (Prop 7.10, Thm 7.13 Verification);
  "removed by exact arithmetic" = the trace's φ-coefficient y is a non-zero integer, so the trace is not in ℤ.

## Method (the brief's method 2: for the 32, exact arithmetic in ℤ[φ] against the four inert-prime congruences)

Depth 12: the No. 1 pair's second implementation (`g5enum`, exact pairs, det = 1 at all 22,369,620 nodes, per-value
mask of mod-2 orders seen). Length ≤ 8: a **fresh** depth-first pass over all 87,380 sequences with the generic
`g5lib.mmul` product, det = 1 asserted per sequence, each exact trace tested against the four congruences on y; survivors
grouped into classes by least rotation. **Internal cross-checks:** (i) 𝔽₄ exhaustion — the trace fixes the order stratum
(orders 1, 2 ↔ 0; 3 ↔ 1; 5 ↔ ω, ω²); (ii) per depth-12 value, "some class passes (11.4)" = "every class passes" =
"y even"; (iii) the fresh pass's value set at k ≤ 8 equals the reused census's; (iv) at p = 2, 3, 7, 13 the trace form
and the order form (order computed by repeated multiplication in SL(2, 𝔽_{p²})) agree on all 11,590 classes of k ≤ 8,
0 mismatches.

## How to run

```
cd lean-papers/computations/RA-108b/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I -B compute.py
```

**Measured run time: 26.2 s** (wall clock, 2026-11-23T10:32:35Z, under `nice -n 10`).

## Verdicts (`output.txt`)

| # | printed value | computed | verdict |
|---|---|---|---|
| 1 | 182,471 distinct non-integer values, depth 12 | 182,471 = 182,467 word values + 4 rotation values | REPRODUCES |
| 2 | 68,758 arise from classes satisfying (11.4) | 68,758 (the rotation values have image order 5) | REPRODUCES |
| 3 | 32 classes of syllable length ≤ 8 pass all four | **32 sequences, forming 4 classes** — (1,3,2,2,2,4,2,3), (1,3,2,4,2,2,2,3), (1,3,2,4,2,3,3,3), (1,3,3,3,2,4,2,3) — with one value, 674 + 1092φ | DIFFERS (printed 32 classes, computed 4 classes / 32 sequences) |
| 4 | the survivors are not emptied | non-empty | REPRODUCES |
| 5 | each removed by exact arithmetic in ℤ[φ] | all 32 have y = 1092 = 2²·3·7·13 ≠ 0 | REPRODUCES |

Summary line: `RA-108b impl-b: 5 values · 4 reproduce · 1 differ · 0 undetermined`.

Shrinkage of the non-integer survivors at k ≤ 8 (sequences / classes / values): 2 → 31,444 / 4,382 / 859; 2,3 →
18,966 / 2,635 / 440; 2,3,7 → 3,196 / 437 / 54; 2,3,7,13 → 32 / 4 / 1. Integer-trace sequences at k ≤ 8: 16 (traces ±2).

**The difference (row 3) is the one named by W-F1a** (and, at App. A.3, W-F1b) in
`correction-wave/CC-A1-root-atlas-table-11-1-density-2026-10-29.md` §3: the 32 are syllable sequences, not classes.

## Reused, with sha256 (copied unmodified from `Orchestrator/Claude-Papers/No1-G5/phase-0/impl-b/`, read whole)

- `g5lib.py` `7e9ef95d973bbcdf03699aea019a9868c10e959906eb4a333981eaaad1e533bb` — exact ℤ[φ] pairs and matrices, 𝔽_{p²}
  reduction and order by repeated multiplication (`forder`), the 𝔽₄ order table, canonical rotation, necklaces.
- `g5enum.py` `64e713f894fa0029f1270bae176cf132d3ccb0e2af4ed486d5cad37958091a3f` — the prefix-tree enumerator with the
  per-value mod-2 order mask.

`compute.py` is new (this seat).

## What this program does not check

- (11.4) as a theorem (only the 𝔽₄ exhaustion behind it), and the analogous congruences beyond the trace/order
  equivalence on the classes enumerated.
- Anything beyond depth 12 (the ceiling) or length 8 (the survivors). The census's sign convention is the literal
  lift's; parity of y, and so every count here, is sign-invariant.
