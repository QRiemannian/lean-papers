# RA-087b · implementation B (method 2) — Theorem 8.1's class-census table, t = 3..6

## Paper

*The Root Atlas of the Modular Neighborhood* — served source `Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256
`4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (checked with `shasum -a 256` before any program
was written, and again by the README builder); served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`,
sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (checked). Every line number is a
`B1-PUB.md` line.

## The printed claim

*B1-PUB.md l. 2666–2677, verbatim:*

> *Verification.* The hyperbolic realization was carried out in exact integer arithmetic for every
> integer trace $3 \le t \le 80$ — $78$ traces, $0$ failures (§3, [App. A]). At the first four
> hyperbolic traces the conjugacy classes are known exhaustively by an independent word census
> [App. A]:
>
> | $t$ | conjugacy classes (cyclic words) | classes | unoriented closed geodesics |
> |---|---|---|---|
> | $3$ | $RL$ | $1$ | $1$ (reciprocal) |
> | $4$ | $R^2L$, $RL^2$ | $2$ | $1$ (inverse pair) |
> | $5$ | $R^3L$, $RL^3$ | $2$ | $1$ (inverse pair) |
> | $6$ | $R^4L$, $RL^4$, $R^2L^2$ | $3$ | $2$ (inverse pair, and one reciprocal) |
>

## The quantities, and where each definition is pinned

- **conjugacy classes (cyclic words)** — classes of hyperbolic elements of PSL(2,ℤ) at trace t, written as cyclic
  words in R = [[1,1],[0,1]] and L = [[1,0],[1,1]] (l. 2366–2369: "the letters … used in §7.2 and §8.2"). A printed
  word is compared through its canonical form: the least rotation, after the word is multiplied out as a matrix and
  reduced (asserted equal to its own least rotation).
- **unoriented closed geodesics** — the classes modulo inversion [M] ~ [M⁻¹]; "reciprocal" = a class equal to its
  inverse class, "inverse pair" = two classes exchanged by inversion.

## Method

Matrix conjugacy enumeration: every M ∈ SL(2,ℤ) of trace t with |entries| ≤ max(t, ⌊t²/4⌋) — a box that holds a
representative of every hyperbolic class — is reduced to its canonical class key (the core); the keys are the
classes. Inversion is applied to each class's word matrix and reduced. Internal cross-checks (asserted): the class
set is unchanged in a box three times larger; the key is unchanged under 800 conjugations by eight fixed matrices;
content is constant on each class; each printed word, multiplied out, reduces to its own rotation class.

## What a reader should not take from this program

It does not compute the Verification's other sentence (Prop 3.1's 78 traces, l. 2666–2667, which belongs to another
leg's statement); it covers t = 3..6 only.

## Reuse

Side b reads no existing program, and none was read. Nothing is reused. The block between the `core` markers in
`compute.py` is this seat's own and is identical in all nine C1 impl-b programs (sha256 of the block
`0806f4bf8ad88a5a5659154ced985e533bcd5659b36d5d4574993a513eaf856e`): SL(2,ℤ) matrix arithmetic; the S/T word of a matrix by the Euclidean algorithm on its first
column (its reconstruction asserted on every call); free and cyclic reduction in PSL(2,ℤ) = ℤ/2 ∗ ℤ/3 with
U = TS; the reading of a cyclically reduced word (U^e₁S)…(U^eₖS) as an R/L word (US = R, U⁻¹S = L in PSL(2,ℤ));
the least rotation as canonical key; the exhaustive enumeration of trace-t matrices in a box. No binary quadratic
form is reduced anywhere in the core.

## How to run

```
cd <repo>/computations/RA-087b/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

No input, no network, no randomness. Python 3.14.4 standard library.

## The pinned run

`output.txt` is the whole output of the run reported here: started Mon Nov 23 10:36:26 UTC 2026 (`date -u`), under `nice -n 10`,
wall-clock **0.042 s** (measured by the shell around the run; last line of `output.txt`).
`compute.py` sha256 `25279badc5a2d2c4450a4a9bbd81f169661f0198aca074cde48fbd83703d7412`; `output.txt` sha256 `dbc14ba2f5ba941da75efd24272ee5db1f5629232b738f14d1fd62cd51d37d72`.

## Verdict per printed value (cut from `output.txt`, 16 rows)

| value | printed | computed | verdict |
|---|---|---|---|
| cyclic words [printed RL] | LR | LR | REPRODUCES |
| classes | 1 | 1 | REPRODUCES |
| unoriented closed geodesics | 1 | 1 | REPRODUCES |
| their kinds | reciprocal:1 | reciprocal:1 | REPRODUCES |
| cyclic words [printed R^2L, RL^2] | LLR, LRR | LLR, LRR | REPRODUCES |
| classes | 2 | 2 | REPRODUCES |
| unoriented closed geodesics | 1 | 1 | REPRODUCES |
| their kinds | inverse pair:1 | inverse pair:1 | REPRODUCES |
| cyclic words [printed R^3L, RL^3] | LLLR, LRRR | LLLR, LRRR | REPRODUCES |
| classes | 2 | 2 | REPRODUCES |
| unoriented closed geodesics | 1 | 1 | REPRODUCES |
| their kinds | inverse pair:1 | inverse pair:1 | REPRODUCES |
| cyclic words [printed R^4L, RL^4, R^2L^2] | LLLLR, LLRR, LRRRR | LLLLR, LLRR, LRRRR | REPRODUCES |
| classes | 3 | 3 | REPRODUCES |
| unoriented closed geodesics | 2 | 2 | REPRODUCES |
| their kinds | inverse pair:1, reciprocal:1 | inverse pair:1, reciprocal:1 | REPRODUCES |

**Summary line:** `RA-087b impl-b: 16 values · 16 reproduce · 0 differ · 0 undetermined`
