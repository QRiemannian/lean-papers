# RA-050b · implementation A (method 1: the Claude Paper No. 1 pair's first implementation)

**Paper.** *The Root Atlas of the Modular Neighborhood*, served edition. Source `Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`. Both checked before this program was written. Seat c3a, brief `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md` (sha256 `e2e79a6b…a59e`).

## The printed claim (B1-PUB.md l. 1625–1637, quoted exactly)

> *Verification.* Over the $6{,}141$ distinct realized trace values to syllable count $k \le 9$ — sign-distinguished, with the five rotation traces $0, \pm\varphi, \pm\varphi^{-1}$, the convention of Remark 5.7 — neither $\sqrt5$ nor $3$ occurs [App. A]. The value $2+\varphi = 3.618033988750\ldots$ also failed to occur in that sample, but it lies **above** $2\varphi$ and is therefore a bounded negative only, not covered by Corollary 5.6. Independently and earlier, a ball of $34{,}942$ elements of $G(5)$ — syllable length $\le 14$ in $\{S, T, T^{-1}\}$, $408$ distinct traces — returned no element of trace $\sqrt5$, and recorded that this was not a proof [App. A].
>
> > **Remark 5.7 (the integer traces).** Corollary 5.6 excludes $3$ but says nothing about integer traces above $2\varphi$. The realized integer traces of $G(5)$ are $\{0, \pm 2\}$ over all cyclically reduced words of syllable length $\le 12$ — exhaustive over conjugacy classes at that depth, $22{,}369{,}620$ words visited, $182{,}474$ distinct traces — and no more than that is claimed here; §11 states what stands in the way of more.

## The quantity, and where it is pinned

- Words: every sequence $(a_1,\dots,a_k)$, $a_i \in \{1,2,3,4\}$, mapped to the literal SL(2) product $R^{a_1}S\cdots R^{a_k}S$, $R = TS$ — (5.16)–(5.17), l. 1540–1547. "Words visited" counts sequences, rotations included ($4^k$ at each $k$).
- Distinct traces: distinct values $x + y\varphi \in \mathbb Z[\varphi]$ of the literal trace, sign-distinguished, **with** the five rotation traces $0, \pm\varphi, \pm\varphi^{-1}$ — the convention the sentence itself names (l. 1626–1627, "the convention of Remark 5.7"). Remark 5.7's 182,474 is read under the same convention.
- "Integer traces": $y = 0$; Remark 5.7's set is read with the rotation trace $0$ included (that is how $0$ enters $\{0,\pm2\}$).

## Method

Method 1 is the pair's first implementation, re-run unmodified from byte-identical copies in `pair/`: `census.py` (exact int64 level-by-level products of the literal syllable matrices to $k = 12$, determinant asserted on all 22,369,620 products, a pure-Python reference engine compared elementwise to $k = 9$) and `crosscheck.py` (an independent pure-Python big-int DFS to $k = 12$, per-level digests). `compute.py` re-runs both into `run/`, then makes a third pass with `pair/zphi.py` to $k \le 9$ that builds the trace **set** itself, so the membership of $\sqrt5 = -1 + 2\varphi$, $3$ and $2 + \varphi$ (each with both signs) is decided on exact integer pairs. All ordering and membership is exact; no float enters a test. **Internal cross-check:** the per-level distinct-trace digests of the three engines agree at every $k \le 9$, and census/crosscheck agree at every $k \le 12$; the re-run JSON outputs in `run/` are byte-identical to the pair's pinned `No1-G5/phase-0/impl-a/out/` (checked with `cmp`, 13 of 13 files).

## How to run

```
cd lean-papers/computations/RA-050b/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I -B compute.py
```
Python 3.14.4, numpy 2.4.6. Measured: **39.1 s** wall-clock (census 9.6 s, crosscheck 27.9 s, the rest the $k \le 9$ pass), peak RSS 3.0 GB (`/usr/bin/time -l`). Output pinned in `output.txt`.

## Verdict per printed value

| # | printed | computed | verdict |
|---|---|---|---|
| 1 | 6,141 distinct values, $k \le 9$ (signed, + 5 rotation traces) | 6,141 (6,136 + 5) | REPRODUCES (CA-12, applied in this edition) |
| 2 | $\sqrt5$ does not occur, $k \le 9$ | absent (both signs; absent to $k \le 12$ too) | REPRODUCES |
| 3 | $3$ does not occur, $k \le 9$ | absent (both signs; absent to $k \le 12$ too) | REPRODUCES |
| 4 | $2 + \varphi$ does not occur in that sample | absent (both signs) | REPRODUCES |
| 5 | ball of 34,942 elements | 34,942 (the identity included) | REPRODUCES under the pinned definition (below) |
| 6 | ball: 408 distinct traces | 408 (up to sign; the identity's trace 2 included) | REPRODUCES under the pinned definition |
| 7 | ball: no element of trace $\sqrt5$ | none, either sign | REPRODUCES under the pinned definition |
| 8 | integer traces $\{0,\pm2\}$, $k \le 12$ | $\{-2, 0, 2\}$ with the rotation trace $0$; the word traces alone give $\{-2, 2\}$ | REPRODUCES (wording: CC-A1 W-F5a) |
| 9 | 22,369,620 words visited | 22,369,620 | REPRODUCES |
| 10 | 182,474 distinct traces | 182,474 (182,469 without the rotation traces) | REPRODUCES |

Summary line: `RA-050b impl-a: 10 values · 10 reproduce · 0 differ · 0 undetermined`.

**The ball: the definition was pinned after the fact by the orchestrator, not by the page.** The first return left cells 5–7 NOT DETERMINED: the page says only "syllable length $\le 14$ in $\{S, T, T^{-1}\}$". Orchestrator A then pinned the quantity (`atlas-lean/computations/ADDENDUM-c3a-ball.md`, sha256 `f38da664…b7cb1f9`): *the distinct elements of PSL(2, ·) — matrices up to sign — given by words of length ≤ 14 in the three letters S, T, T⁻¹ of G(5); traces counted up to sign.* `compute.py` §[4b] computes it with this seat's own code, written for the addendum and using no other program's ball code: breadth-first by word length, right multiplication by $S$, $T$, $T^{-1}$ in exact $\mathbb Z[\varphi]$ (`pair/zphi.py`), determinant asserted on every product, elements keyed up to sign. The count **includes the identity** (the empty word). Without it the count is 34,941, so the printed figure is reached only with the identity counted. Cumulative counts per length are printed in `output.txt`, ending 18,126 / 245 at length 13 and 34,942 / 408 at length 14. **Check at q = 4, same reading, no verdict counted:** 6,268 elements at length ≤ 12 and 21,214 at length ≤ 14. These equal the 6,268 printed in Prop 7.9's Verification and Thm 8.2's table row, and the 21,214 printed for Thm 8.2 (l. 3891). The ball adds 0.2 s to the run.

## Reused, with sha256 (copied byte-identical from `Orchestrator/Claude-Papers/No1-G5/phase-0/impl-a/`, read whole)

- `pair/zphi.py` `ded2f4604e62516af5d100ec125270f13e2eb1c93c5f294e5330d063e0d1d906`
- `pair/census.py` `02372dc6639460c0fd05bc3b4fd5d4497ecb7431eca31289568b7fa49bd31ff9`
- `pair/crosscheck.py` `3217d31161777ea12aa84bda752299e51b843ff541f308ef37a3275f0153abed`

## What not to take from this program

It does not prove anything beyond $k \le 12$ (the integer-trace set is a census; Corollary 5.6 is proved in the paper, not here). The ball cells hold only under the definition pinned after the fact; the page's own wording ("syllable length") is not that definition, and nothing here says which definition the original computation used. It does not test the paper's word "exhaustive over conjugacy classes" beyond counting necklaces (census.py asserts the necklace formula). The "five rotation traces" are added by convention, not enumerated as elements.
