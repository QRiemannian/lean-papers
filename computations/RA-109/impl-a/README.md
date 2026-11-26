# RA-109 · implementation A (method 1: word counts and fitted exponents by census)

**Paper.** *The Root Atlas of the Modular Neighborhood*, served edition. Source `Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`. Both checked first. Seat c3a.

## The printed claim (B1-PUB.md l. 3489–3535; the computed parts quoted exactly)

> **Pure and mixed traces at the even stages.** In $G(4)$ every realized trace is a rational integer or an integer multiple of $\sqrt 2$, never a mixed value $a + b\sqrt2$ with $ab \ne 0$; this is proved by Theorem 8.2, the odd integers excluded by the relation $ad - 2bc = 1$ and the mixed values by the shape of (8.10) itself. At $G(5)$ mixed traces occur, $3+\varphi$ and $4+3\varphi$ appearing already in the census of Proposition 7.10. At $G(6)$ the mixed values are excluded in the same way, by the coset grading (5.4), while the odd-integer exclusion has no analogue there, its place taken by a congruence modulo $3$ (§8.4); …
>
> **How large the realized sets are.** … A finite enumeration — matched by population rather than by word length, at syllable depths $11$, $9$, $8$ for $q = 4, 5, 6$, giving $265{,}719$, $349{,}524$ and $488{,}280$ words, and counted in the Minkowski box $|t| \le X$, $|t^\sigma| \le X$ for $25 \le X \le 800$ — gives the following, against the ring's own exponent $2$ and with each group's structural hull as the second ambient.
>
> | $q$ | trace ring | fitted exponent in the ring | structural hull | density in the hull |
> |---|---|---|---|---|
> | $4$ | $\mathbb Z[\sqrt2]$ | $1.014$ | $\mathbb Z \cup \sqrt2\,\mathbb Z$ | $0.31$ |
> | $5$ | $\mathbb Z[\varphi]$ | $1.117$ | $\mathbb Z[\varphi]$ | $0.0005$ |
> | $6$ | $\mathbb Z[\sqrt3]$ | $1.023$ | $\mathbb Z \cup \sqrt3\,\mathbb Z$ | $0.35$ |
>
> … the exponent of the non-arithmetic group is not the smallest of the three; in each group's own hull the picture separates the other way, $G(4)$ and $G(6)$ filling theirs while $G(5)$ occupies a proportion smaller by a factor of about $700$. …

## The quantity, and where it is pinned

- Words: every sequence $(a_1,\dots,a_k)$, $a_i \in \{1,\dots,q-1\}$, $k = 1..K$ ($K$ = 11, 9, 8), mapped to the literal product of $M_a = R^aS$, $R = TS$, $T = \begin{pmatrix}1&\lambda_q\\0&1\end{pmatrix}$ — (5.16)–(5.17), l. 1540–1547 and l. 3509–3511.
- $N(X)$: distinct literal traces in the box $|t| \le X$, $|t^\sigma| \le X$ (l. 3511–3512). **The print does not say** the sign convention, whether rotation traces count, or the grid. Pinned: sign-distinguished (Remark 5.7's convention, l. 1626–1627), rotation traces out, $X = 25, 50, 100, 200, 400, 800$ — from CC-A1 (a) (`correction-wave/CC-A1-root-atlas-table-11-1-density-2026-10-29.md` §2). The other conventions are printed beside it in `output.txt`.
- Exponent: the least-squares slope of $\log N(X)$ on $\log X$ over that grid.
- Density in the hull: $N(X)$ over the number of hull elements in the box, $0$ counted once. **The print gives the range $25 \le X \le 800$ and no single $X$**; the density is therefore evaluated at every grid $X$ of the printed range (the verdict) and, beside it, at CC-A1's recovered box $X = \rho/8$, $\rho$ the largest $|t|$ or $|t^\sigma|$ over the enumerated traces.
- "Congruence modulo 3" at $G(6)$: read as "no integer trace is divisible by 3" (§8.4's closed form $\{t \in \mathbb Z: 3 \nmid t\} \cup \sqrt3\mathbb Z$).

## Method

The Atlas's census programs `cw/census.py` and `cw/run_census.py` (byte-identical copies, read whole) generate every word's literal trace (numpy, ring $\mathbb Z[x]/(x^2 - sx - n)$); `compute.py` counts. Every box and hull test is the exact sign of $u + v\sqrt d$ with integers $u, v$; floats enter only the least-squares fit, decimals, and pre-screens that are corrected exactly. Hull counts are exact (for $\mathbb Z[\varphi]$, row by row in $y$). **Internal cross-checks:** (1) a second engine in `compute.py` — pure-Python big-int products built from $S$ and $T$ directly, not from `cw/census.py`'s blocks — gives the same word count and the same trace set at every $q$; (2) the hull-count routine equals a brute-force count at $X = 10, 25$ for every $q$.

## How to run

```
cd lean-papers/computations/RA-109/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I -B compute.py
```
Measured: **2.2 s** wall-clock, peak RSS 0.5 GB.

## Verdict per printed value

| # | printed | computed | verdict |
|---|---|---|---|
| 1 | $G(4)$: no mixed trace | 0 mixed among 2,927 traces, depth 11 | REPRODUCES (the paper proves it; the census is a bounded control) |
| 2 | $G(4)$: no odd integer | 0 | REPRODUCES |
| 3 | $G(5)$: mixed traces occur, $3+\varphi$ and $4+3\varphi$ among them | 6,125 of 6,136 are mixed; both present | REPRODUCES |
| 4 | $G(6)$: no mixed trace | 0 among 7,721 | REPRODUCES |
| 5 | $G(6)$: integer traces obey a congruence mod 3 | no integer trace divisible by 3 | REPRODUCES |
| 6–8 | words 265,719 / 349,524 / 488,280 | 265,719 / 349,524 / 488,280 | REPRODUCES ×3 |
| 9–11 | exponents 1.014 / 1.117 / 1.023 | 1.0136 / 1.1168 / 1.0226 → 1.014 / 1.117 / 1.023 (signed, rotation traces out; up to sign gives 1.027 / 1.128 / 1.027, with rotation traces 0.991 / 1.087 / 0.988) | REPRODUCES ×3 under the pinned convention |
| 12 | density $q = 4$: 0.31 | 0.3765 … 0.4066 over $25 \le X \le 800$ | DIFFERS (printed 0.31, computed 0.38–0.41) — CC-A1; at $X = \rho/8 = 2029.75$: 2,165 / 6,929 = 0.312455 |
| 13 | density $q = 5$: 0.0005 | 0.0017 … 0.0366 over the range | DIFFERS (printed 0.0005, computed 0.0017–0.037) — CC-A1; at $X = \rho/8 = 2117.68$: 3,905 / 8,022,261 = 0.000487 |
| 14 | density $q = 6$: 0.35 | 0.4430 … 0.4780 over the range | DIFFERS (printed 0.35, computed 0.44–0.48) — CC-A1; at $X = \rho/8 = 4704.25$: 5,188 / 14,841 = 0.349572 |
| 15 | the non-arithmetic group's exponent is not the smallest | 1.117 > 1.014, 1.023 | REPRODUCES |
| 16 | $G(5)$'s proportion smaller by a factor of about 700 | at a common $X$ in the range: 10.3 … 236.1 ($q = 4$), 12.1 … 285.2 ($q = 6$) | DIFFERS (printed ~700, computed 10–285) — CC-A1 (c); at the boxes $X = \rho/8$ the factors are 641.9 and 718.1 |

Summary line: `RA-109 impl-a: 16 values · 12 reproduce · 4 differ · 0 undetermined`.

**The differences, checked twice.** The trace sets come from two engines that agree exactly; the hull counts from a routine that agrees with brute force; and the same program, at CC-A1's box $X = \rho/8$, gives exactly CC-A1's independently recorded counts (2,165/6,929, 3,905/8,022,261, 5,188/14,841) and the printed densities after rounding. The column was counted at one box per row outside the printed range — CC-A1's diagnosis, open on the correction track (Form A / Form B at the wall). This program computes against the print as printed and repairs nothing.

## Reused, with sha256 (from `correction-wave/code/root-atlas/`, read whole)

- `cw/census.py` `278a3df45cd7b2e39b8085a370db7512578c366fe75902f7544c6b3c7f8175f4`
- `cw/run_census.py` `56447f27e82b4fcd5afa0f08c5eb04e0939ef3033f70bf1584018786b8adeeea` (its `sys.path` line names a scratch folder that no longer exists; `compute.py` asserts that and that `census` resolves to `cw/`)

## What not to take from this program

The exponent fit is a description of truncated data (saturation 0.4–37 % across the grid; `output.txt` prints it), not an asymptotic claim. The closed forms of Theorem 8.2 and §8.4 (method 2's domain) are not used; the pure/mixed rows are bounded census controls of proved statements. The grid and the sign convention are pinned from CC-A1, not from the page.
