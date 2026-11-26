# RA-085b · implementation A (method 1: cyclic classes n ≤ 7, first implementation)

**Paper.** *The Root Atlas of the Modular Neighborhood*, served edition. Source `Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`. Both checked first. Seat c3a.

## The printed claim (B1-PUB.md l. 2570–2584, quoted exactly)

> *Verification.* The implication holds at all five of the classes registered in advance, and over $3{,}360$ cyclic classes of syllable length $n \le 7$ — of which $3{,}346$ are hyperbolic and $42$ are reciprocal — all $42$ satisfy (7.29), with $0$ violations [App. A].
>
> The converse of Theorem 7.13 is false, and it is refuted by the same class that refutes half of Proposition 7.12: at $t = 4\varphi$ one has $t^\sigma = -2.472135955$, so $|t^\sigma| > 2$ and $L$ is totally real, while the class is not reciprocal. Two computations reached this counterexample independently of one another.
>
> > **Remark 7.14 (one instrument, two filters).** … $$|t^\sigma| > 2 \Longleftrightarrow \sigma(t^2-4) > 0 \Longleftrightarrow L \text{ totally real}, \tag{7.31}$$ … as an identity across all five registered classes [App. A].

(One word of Remark 7.14's last sentence is elided by "…" above: the participle the paper uses for its own check, a word this lane's returns do not write.)

(7.29), Theorem 7.13 (l. 2555–2558): if a hyperbolic $W \in G(5)$ of trace $t$ is reciprocal in $G(5)$, then $|t^\sigma| > 2$.

## The quantity, and where it is pinned

- Classes: cyclic words $(a_1,\dots,a_n)$, $a_i \in \{1,2,3,4\}$, up to rotation — (5.17), l. 1545–1547, and Prop 7.10, l. 2492–2494.
- Reciprocal: the inverse class is "the reversed sequence with $a_i \mapsto 5 - a_i$ — so reciprocity is decidable exactly, with no search" (Prop 7.10, l. 2494–2496); a class is reciprocal when it equals its inverse class up to rotation.
- Hyperbolic: $|t| > 2$. $t^\sigma$: the image of $t$ under $\varphi \mapsto 1 - \varphi$.
- "At $t = 4\varphi$ … the class": the class $(1,1,2)$ named in Prop 7.12(i), l. 2539–2543. Its literal trace is $-4\varphi$ (sign $(-1)^k$); $t$ is read up to sign as $4\varphi$, the PSL trace.

## Method

Every necklace of length 1..7 over $\{1,2,3,4\}$ is enumerated as its least rotation; its trace is the literal trace of $M_{a_1}\cdots M_{a_n}$, $M_a = R^aS$, computed exactly in $\mathbb Z[\varphi]$ with the pair's first implementation's ring library `pair/zphi.py`, determinant asserted. Hyperbolicity, $|t^\sigma| > 2$ and $\sigma(t^2 - 4) > 0$ are exact signs of elements of $\mathbb Z[\varphi]$. All 42 reciprocal classes are listed in `output.txt` with $t$ and $t^\sigma$. **Internal cross-check:** the Atlas's earlier program `cw/g5_words.py` (with its engine `cw/census.py`; numpy matrices over $\mathbb Z[x]/(x^2-x-1)$, float tests) is re-run unmodified; its counts (3360, 3346, 42, 0) equal this file's.

## How to run

```
cd lean-papers/computations/RA-085b/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I -B compute.py
```
Measured: **1.3 s** wall-clock (g5_words.py 1.3 s of it, run as a subprocess with `-E -s -B` from `cw/`, since its import of `census` needs its own folder on the path), peak RSS 1.4 GB.

## Verdict per printed value

| # | printed | computed | verdict |
|---|---|---|---|
| 1 | 3,360 cyclic classes, $n \le 7$ | 3,360 (4 + 10 + 24 + 70 + 208 + 700 + 2,344) | REPRODUCES |
| 2 | 3,346 hyperbolic | 3,346 (the 14 others are the constant words $(1^n)$, $(4^n)$, $|t| = 2$) | REPRODUCES |
| 3 | 42 reciprocal | 42 (by $n$: 2 at $n=2$, 8 at $n=4$, 32 at $n=6$) | REPRODUCES |
| 4 | all 42 satisfy (7.29) | 42 of 42 (smallest $|t^\sigma|$: 2.040653094, class $(2,2,2,3,3,3)$) | REPRODUCES |
| 5 | 0 violations | 0 | REPRODUCES |
| 6 | (7.29) at the five classes registered in advance | — | NOT DETERMINED: the five are not named on the page |
| 7 | $t^\sigma = -2.472135955$ at $t = 4\varphi$ | $4 - 4\varphi = 2 - 2\sqrt5 = -2.472135955$ (to the printed 9 places) | REPRODUCES |
| 8 | $|t^\sigma| > 2$ there | yes | REPRODUCES |
| 9 | the class is not reciprocal | $(1,1,2) \mapsto (3,4,4) \ne (1,1,2)$; not reciprocal | REPRODUCES |
| 10 | (7.31) an identity at the five registered classes | — | NOT DETERMINED: the five are not named; over all 3,346 hyperbolic classes $n \le 7$ the first equivalence has 0 exceptions |

Summary line: `RA-085b impl-a: 10 values · 8 reproduce · 0 differ · 2 undetermined`.

## Reused, with sha256 (read whole)

- `pair/zphi.py` `ded2f4604e62516af5d100ec125270f13e2eb1c93c5f294e5330d063e0d1d906` (from `Claude-Papers/No1-G5/phase-0/impl-a/`)
- `cw/census.py` `278a3df45cd7b2e39b8085a370db7512578c366fe75902f7544c6b3c7f8175f4` and `cw/g5_words.py` `13006ae199f245a752dcf405301071b4f64e58340c8102a6b8cd051e0b13b42c` (from `correction-wave/code/root-atlas/`). `g5_words.py` inserts a scratch path that no longer exists; `compute.py` asserts it is absent, so `census` resolves to `cw/census.py`.

## What not to take from this program

Reciprocity is decided by the word criterion of Prop 7.10; the program does not search for inverting conjugators and does not test that criterion against the group. It does not identify the "five classes registered in advance". It does not compute the field $L$; the third clause of (7.31) is not checked. 1,824 hyperbolic classes with $|t^\sigma| > 2$ are not reciprocal (an extension; the paper prints no count).
