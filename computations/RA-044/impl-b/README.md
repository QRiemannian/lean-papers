# RA-044 · implementation B — §5.1 Verification: the trace censuses of G(4) and G(6)

**Paper.** *The Root Atlas of the Modular Neighborhood.* Source of truth `Orchestrator/Papers/B1/draft/B1-PUB.md`,
sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`. Both digests checked (2026-11-23, 10:22Z) before this program was written. Every line number is a
`B1-PUB.md` line.

**Seat.** c2b — family C2, side b, method 2 of `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md`
(sha256 `e2e79a6b546d2ba9ea93f13ca137010fc9e2c5b176aaf16ce5cc0d4622ffa59e`). Written fresh; no existing program read (see "Reused").

## The printed claim (quoted exactly, l. 1431–1434)

```
*Verification.* Every trace of $G(4)$ was found to be an integer or an integer multiple of $\sqrt2$
over all cyclically reduced words of syllable length $\le 8$ — exhaustive at that depth, $335$
distinct traces — and likewise for $G(6)$ with $\sqrt3$ at syllable length $\le 7$, $2{,}125$
distinct traces [App. A].
```

## The quantity, and where it is pinned

- **The words** are (5.17), l. 1544–1549: W = R^(a1) S R^(a2) S ⋯ R^(ak) S, R = TS, a_i ∈ {1, …, q − 1},
  k the syllable count; "syllable length ≤ 8" is k = 1..8, (q − 1)^k words at each k.
- **The count convention** is not stated at l. 1431–1434. It is pinned from §8.4's Verification, l. 2850–2852,
  which describes this very census ("The census of §5.1 — all cyclically reduced words of G(6) of syllable length
  ≤ 7, exhaustive, 2,125 distinct trace values, sign-distinguished as in Remark 5.7"), and Cor 5.6's
  Verification, l. 1627–1628, which says what that convention is: "sign-distinguished, with the five rotation
  traces 0, ±φ, ±φ⁻¹, the convention of Remark 5.7". So: distinct values of the trace in the literal lift (S, T
  as in (5.2)), sign kept, over the words **plus the rotations S, R, …, R^(q−1)**; the value 0 counted once.
  The program prints all four conventions (words / +rotations × signed / up to sign) so the pinning is visible.

## Method (method 2: the words carried into Γ0(p)⁺ and multiplied as integer matrices)

By Prop 8.3's conjugation g = diag(1, √p), (8.15): gTg⁻¹ = [[1, 1], [0, 1]] and gSg⁻¹ = (1/√p)[[0, −1], [p, 0]] =
w_p, with p = 2 for q = 4 and p = 3 for q = 6. An element is held as (M, f): an integer matrix M and f ∈ {0, 1},
meaning M/√p^f; a product with f = 2 is divided by p exactly (asserted). No irrational number is represented.
The trace is tr M (f = 0) or (tr M / p)·√p (f = 1, with p | tr M asserted). **Trace membership cross-checked
against the Type models** for every word: f = 0 must be integral with det 1 and p | lower-left (the image of
Type I, (8.16)); f = 1 must have the shape [[pa, b], [pc, pd]] with det M = p (Type II, (8.17)). **Internal
cross-checks:** every exact trace is compared with the trace of the same word multiplied in floating point with
the original Hecke matrices (largest relative residual 2.98·10⁻¹⁴ at q = 4, 5.78·10⁻¹⁴ at q = 6), and the number of
distinct **float** traces is counted independently (335 and 2,125, agreeing with the exact counts). Every trace is
also tested against the closed forms (8.10) and §8.4 (0 outside).

## How to run

```
cd <repo>/computations/RA-044/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

Python 3.14.4 at `/opt/homebrew/bin/python3`; standard library, plus mpmath 1.3.0 / numpy 2.4.6 where the
program imports them. No input, no network, no randomness. **Measured:** the run pinned in `output.txt` (started
Mon Nov 23 10:46:22 UTC 2026) took **0.15 s** wall-clock. Its summary line:

```
RA-044 impl-b: 4 values · 4 reproduce · 0 differ · 0 undetermined
```

## Verdicts

| printed value | computed | verdict |
|---|---|---|
| G(4), k ≤ 8: every trace in ℤ ∪ √2ℤ | 9,840 words, 0 Type-model failures, 0 outside (8.10) | REPRODUCES |
| G(4), k ≤ 8: 335 distinct traces | 335 (words + rotations, signed) | REPRODUCES |
| G(6), k ≤ 7: every trace in ℤ ∪ √3ℤ | 97,655 words, 0 failures, 0 outside §8.4's set | REPRODUCES |
| G(6), k ≤ 7: 2,125 distinct traces | 2,125 (words + rotations, signed) | REPRODUCES |

For the record (other conventions, not the print's): G(4) words only 332 signed / 294 up to sign, with rotations
up to sign 296; G(6) words only 2,120 / 1,928, with rotations up to sign 1,931 (RA-N2's second value).

## Reused

Nothing from outside this seat. RA-N2 impl-b's `compute.py` is built from this file's functions (same seat).

## What a reader should not take from this program

- The count convention is pinned from l. 2850–2852 and l. 1627–1628, not read at l. 1431–1434; under words-only
  counting the G(4) figure would be 332, not 335.
- "Exhaustive at that depth" is exhaustive over the words (5.17); it says nothing about longer words. The closed
  forms (8.10) and §8.4 are used as a control on the census, not proved here.
