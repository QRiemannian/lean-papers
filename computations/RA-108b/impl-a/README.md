# RA-108b · implementation A (method 1: the pair's counts, first implementation)

**Paper.** *The Root Atlas of the Modular Neighborhood*, served edition. Source `Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`. Both checked first. Seat c3a.

## The printed claim (B1-PUB.md l. 3467–3487, quoted exactly)

> *What a proof would have to be.* By (11.3) the question is one about the coefficient $b$ of $\varphi$ in $\operatorname{tr}(w) \in \mathbb Z[\varphi]$ as a function of the word: that $b \ne 0$ for every cyclically reduced $w$ other than the three of Remark 5.7. One necessary condition is available. Since $2$ is inert in $\mathbb Q(\sqrt5)$ one has $\mathbb Z[\varphi]/(2) \cong \mathbb F_4$ and $\mathrm{PSL}(2,\mathbb F_4) \cong A_5$; in characteristic $2$ the trace fixes the order stratum, elements of order $1$ or $2$ having trace $0$, of order $3$ trace $1$, and of order $5$ trace $\omega$ or $\omega^2$, which do not lie in $\mathbb F_2$. Hence
> $$\operatorname{tr}(w) \in \mathbb Z \;\Longrightarrow\; \text{the image of } w \text{ in } A_5 \text{ has order } 1,\ 2 \text{ or } 3, \text{ never } 5. \tag{11.4}$$
> The condition is necessary and not sufficient, and its ceiling is measured rather than estimated: of the $182{,}471$ distinct non-integer trace values at syllable depth $12$, exactly $68{,}758$ arise from classes that also satisfy (11.4) [App. A]. Adjoining the analogous congruences at the further inert primes $3$, $7$ and $13$ narrows the survivors without emptying them — $32$ classes of syllable length at most $8$ pass all four, each of them removed instead by exact arithmetic in $\mathbb Z[\varphi]$ [App. A]. A proof, if there is one, is an exact statement about $b$ — a positivity law, a recursion with a sign invariant, or a congruence to a modulus growing with the word — of which (11.4) is a first instance whose reach is now known.

## The quantity, and where it is pinned

- Population: Remark 5.7's census, sign-distinguished, the five rotation traces counted (l. 1626–1627, 1634–1636); 182,471 = 182,474 less the three integer traces $\{0, \pm2\}$.
- "Satisfy (11.4)": the image in $\mathrm{PSL}(2,\mathbb F_4)$ has order 1, 2 or 3 — order computed by repeated multiplication of the reduced matrix.
- "The analogous congruence" at an odd inert $p$: $\operatorname{tr}(w) \bmod p \in \mathbb F_p \subset \mathbb Z[\varphi]/(p) = \mathbb F_{p^2}$, i.e. $p \mid b$; the pair's `survivors.py` verifies, on every one of the 87,380 sequences, that this equals the order-stratum form (image order dividing $(p-1)/2$, $(p+1)/2$ or $p$) at $p = 3, 7, 13, 17$, and the order-$\ne 5$ form at $p = 2$.
- "Classes": cyclic words up to rotation (5.17), l. 1545–1547.

## Method

The pair's first implementation, re-run unmodified from byte-identical copies in `pair/`: `census.py` (every word to $k = 12$ reduced mod 2, its image order by direct multiplication in $\mathrm{SL}(2,\mathbb F_4)$, the non-integer values from passing classes — both "from at least one passing class" and "from classes all passing") and `survivors.py` (pure-Python big-int enumeration of all 87,380 sequences of syllable count $\le 8$, the conditions at 2, 3, 7, 13 and 17, survivors as sequences, necklaces and values with exact $y$). `compute.py` adds the order/trace table of all 60 elements of $\mathrm{SL}(2,\mathbb F_4)$ and the standing of the rotation traces under (11.4) ($R^a$ has image order 5, so they do not pass). **Internal cross-checks:** (1) a second engine in `compute.py` — a pure-Python big-int DFS over all 22,369,620 sequences — builds the depth-12 value set and counts the non-integer values with $y$ even (the trace form of (11.4)): 182,471 and 68,758, equal to census.py's; census.py itself reports 0 violations of (order $\ne 5$) $\Leftrightarrow$ ($y$ even) over every sequence and 0 values carried by both a passing and a failing word; (2) for the survivors, the distinct rotations of each surviving class sum to the sequence count ($8+8+8+8 = 32$). The re-run JSON is byte-identical to the pair's pinned `out/` (13 of 13).

## How to run

```
cd lean-papers/computations/RA-108b/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I -B compute.py
```
Measured: **47.8 s** wall-clock (census 9.9 s, survivors 14.5 s, the second engine 24 s), peak RSS 2.1–3.1 GB across runs.

## Verdict per printed value

| # | printed | computed | verdict |
|---|---|---|---|
| 1 | the order-stratum sentence: orders 1, 2 ↔ trace 0; 3 ↔ 1; 5 ↔ ω, ω² | all 60 elements of $\mathrm{SL}(2,\mathbb F_4)$ agree (1 + 15 of trace 0, 20 of trace 1, 12 + 12 of trace ω, ω²) | REPRODUCES |
| 2 | 182,471 distinct non-integer values, depth 12 | 182,471 (182,467 + the 4 non-integer rotation traces) | REPRODUCES |
| 3 | 68,758 arise from classes satisfying (11.4) | 68,758 (≥ 1 passing = all passing) | REPRODUCES |
| 4 | the four congruences narrow without emptying | 859 → 440 → 54 → 1 values (31,444 → 18,966 → 3,196 → 32 sequences); the fifth prime 17 empties it | REPRODUCES |
| 5 | **32 classes** of syllable length ≤ 8 pass all four | **4 classes** — 32 sequences, one value $674 + 1092\varphi$, all at $k = 8$: (1,3,2,2,2,4,2,3), (1,3,2,4,2,2,2,3), (1,3,2,4,2,3,3,3), (1,3,3,3,2,4,2,3) | DIFFERS (printed 32 classes, computed 4 classes; 32 is the sequence count) — CC-A1 W-F1a (and W-F1b at App. A.3) |
| 6 | each removed by exact arithmetic in $\mathbb Z[\varphi]$ | $y = 1092 = 2^2\cdot3\cdot7\cdot13 \ne 0$ for all | REPRODUCES |

Summary line: `RA-108b impl-a: 6 values · 5 reproduce · 1 differ · 0 undetermined`.

## Reused, with sha256 (from `Claude-Papers/No1-G5/phase-0/impl-a/`, read whole)

- `pair/zphi.py` `ded2f4604e62516af5d100ec125270f13e2eb1c93c5f294e5330d063e0d1d906`
- `pair/census.py` `02372dc6639460c0fd05bc3b4fd5d4497ecb7431eca31289568b7fa49bd31ff9`
- `pair/survivors.py` `e4396d4232e53d48cf78f75fd88d74f9bd81200702d9148b8c51e89cc1f665ee`

Read and not re-run: `correction-wave/code/root-atlas/g5_checks.py` (sha256 `bb8fda85…3d54`) — it loads `g5_t0.npy`/`g5_t1.npy`, produced by a program outside this seat's read list; its count (non-integer values with even $\varphi$-coefficient) is the one the second engine above recomputes from scratch. `extra.py` is reused under RA-107, not here.

## What not to take from this program

$\mathrm{PSL}(2,\mathbb F_4) \cong A_5$ is not proved here; only the order statistics (1, 15, 20, 24) are shown to match $A_5$'s. The "analogous congruence" at odd $p$ is a reading of the word "analogous", found equal to the order-stratum form on every sequence by `survivors.py`, not taken from a printed definition. Nothing beyond $k \le 12$ (resp. $k \le 8$) is checked.
