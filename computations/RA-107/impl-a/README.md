# RA-107 · implementation A (method 1: depth 12, the pair's first implementation)

**Paper.** *The Root Atlas of the Modular Neighborhood*, served edition. Source `Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`. Both checked first. Seat c3a.

## The printed claim (B1-PUB.md l. 3459–3465, quoted exactly)

> No separation argument, no gap argument and no interval-arithmetic argument can therefore settle the question, however deep the enumeration: the evidence such an argument would collect is exactly what a false statement with a shrinking gap would also produce (§A.3). The computed record bears the mechanism out — at syllable depth $12$ the realized non-integer trace nearest to $\mathbb Z$ is $75023 + 121393\varphi = 271440.9999963\ldots$, whose $\varphi$-coefficient is $F_{26}$ (at depth $10$ it is $4179 + 6765\varphi = 15124.999934\ldots$, with coefficient $F_{20}$), and the near misses generally are the convergents of $\varphi$ [App. A].

## The quantity, and where it is pinned

- Population: Remark 5.7's census (all cyclically reduced words of syllable length $\le 12$, l. 1634–1636); "at syllable depth 12" read cumulatively, as the same census is read at l. 3481. Depth 10: $k \le 10$.
- Non-integer: $y \ne 0$ in $x + y\varphi$. Distance to $\mathbb Z$: $|t - n|$, $n$ the nearest integer, exact in $\mathbb Q(\sqrt5)$; it depends on $y$ alone. The rotation traces $\pm\varphi^{\pm1}$ sit at distance $\varphi^{-2}$ and do not affect the minimum.
- $F_j$ with $F_1 = F_2 = 1$. A printed decimal is compared as the exact value **rounded** to the printed number of places.
- "The near misses generally are the convergents of $\varphi$": not a count. Read as: each of the ten nearest values has $y = \pm F_j$ and nearest integer $n$ with $n - x = \pm F_{j+1}$ (so $(n-x)/y$ is the convergent $F_{j+1}/F_j$), and a majority of the ten nearest distinct $y$ are Fibonacci.

## Method

`pair/census.py` (byte-identical to the pair's first implementation) is re-run unmodified to $k = 12$; its C1(f) report ranks every distinct non-integer value by exact distance and lists the ten nearest values (ties ranked by exact $|t|$). `compute.py` reads it and, for every value at the minimal distance, recomputes the trace from its witness word with `pair/zphi.py`, re-derives the exact distance, evaluates the decimal with mpmath at 40 digits (printing only), and indexes $y$ in the Fibonacci sequence. **Internal cross-check:** the Atlas's earlier program `cw/extra.py` (meet-in-the-middle numpy engine `cw/census.py`, float distances) is re-run unmodified; its depth-$\le 10$ and depth-$\le 12$ records carry the same $\varphi$-coefficients (6765, 121393). The re-run census JSON is byte-identical to the pair's pinned `out/` (12 of 12 files).

## How to run

```
cd lean-papers/computations/RA-107/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I -B compute.py
```
Measured: **10.2 s** wall-clock (census 10 s), peak RSS 2.1 GB.

## Verdict per printed value

| # | printed | computed | verdict |
|---|---|---|---|
| 1 | depth 12: $75023 + 121393\varphi$ is the nearest non-integer trace | realized (first at $k = 12$, word $(1,3,2,2,3,2,2,2,3,3,2,3)$), at the minimal distance $\varphi^{-26} = 3.684021\times10^{-6}$ | REPRODUCES |
| 2 | $271440.9999963\ldots$ | $271440.99999631598\ldots$ | REPRODUCES |
| 3 | coefficient $F_{26}$ | $121393 = F_{26}$ | REPRODUCES |
| 4 | "the" nearest — one value | **two** values tie: $75023 + 121393\varphi$ and $75027 + 121393\varphi$ | DIFFERS (printed one, computed 2) — CC-A1 W-F8 |
| 5 | depth 10: $4179 + 6765\varphi$ | realized (first at $k = 10$), at the minimal distance $\varphi^{-20} = 6.610696\times10^{-5}$ | REPRODUCES |
| 6 | $15124.999934\ldots$ | $15124.9999338930\ldots$, which rounds to $15124.999934$ | REPRODUCES (the printed last digit is rounded; the truncated digits are $15124.999933$) |
| 7 | coefficient $F_{20}$ | $6765 = F_{20}$ | REPRODUCES |
| 8 | "the" nearest at depth 10 — one value | **two** values tie: $4179 + 6765\varphi$ and $4183 + 6765\varphi$ | DIFFERS (printed one, computed 2) — CC-A1 W-F8 |
| 9 | the near misses are generally the convergents of $\varphi$ | the ten nearest values: 10 of 10 ($y = F_{22}\dots F_{26}$, $n - x = F_{j+1}$); the ten nearest distinct $y$: 7 of 10 Fibonacci (185472, 39603, 53133 are not) | REPRODUCES under the reading above |

Summary line: `RA-107 impl-a: 9 values · 7 reproduce · 2 differ · 0 undetermined`.

**The two differences, checked twice.** (i) Both tied values are recomputed from their witness words by `pair/zphi.py` (a second code path from census.py's int64 engine) and their exact distances asserted equal to the minimum; (ii) the tie is forced: the distance of $x + y\varphi$ to $\mathbb Z$ equals that of $y\varphi$, so two realized values with the same $y$ always tie. `cw/extra.py` names only one value per depth because it keeps the first arg-min. The named values in the print are correct; what differs is the definite article. CC-A1 §3 W-F8 already words the repair.

## Reused, with sha256 (read whole)

- `pair/zphi.py` `ded2f4604e62516af5d100ec125270f13e2eb1c93c5f294e5330d063e0d1d906`, `pair/census.py` `02372dc6639460c0fd05bc3b4fd5d4497ecb7431eca31289568b7fa49bd31ff9` (from `Claude-Papers/No1-G5/phase-0/impl-a/`)
- `cw/census.py` `278a3df45cd7b2e39b8085a370db7512578c366fe75902f7544c6b3c7f8175f4`, `cw/run_census.py` `56447f27e82b4fcd5afa0f08c5eb04e0939ef3033f70bf1584018786b8adeeea`, `cw/extra.py` `8a3990e1f515876689eee7f0b33591d74c4679f9ddf3895cd852641917cdfce7` (from `correction-wave/code/root-atlas/`; extra.py also runs a $G(6)$ check whose lines this program does not use)

## What not to take from this program

Nothing here bears on Proposition 11.1 itself (a theorem in the paper). "Generally" is given a reading, not a test the paper defines. Only depths $\le 10$ and $\le 12$ are checked.
