# RA-N2 · implementation B — §8.4 Verification: the G(6) census as a control on the realized set

**Paper.** *The Root Atlas of the Modular Neighborhood.* Source of truth `Orchestrator/Papers/B1/draft/B1-PUB.md`,
sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`. Both digests checked (2026-11-23, 10:22Z) before this program was written. Every line number is a
`B1-PUB.md` line.

**Seat.** c2b — family C2, side b, method 2 of `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md`
(sha256 `e2e79a6b546d2ba9ea93f13ca137010fc9e2c5b176aaf16ce5cc0d4622ffa59e`). Written fresh; no existing program read (see "Reused").

## The printed claim (quoted exactly, l. 2850–2852)

```
*Verification.* The census of §5.1 — all cyclically reduced words of $G(6)$ of syllable length
$\le 7$, exhaustive, $2{,}125$ distinct trace values, sign-distinguished as in Remark 5.7 ($1{,}931$ up
to sign) [App. A] — contains no mixed trace and no non-zero integer trace divisible by $3$. The closed form is proved above; the census is a control on it.
```

## The quantity, and where it is pinned

The census is RA-044's at q = 6 (§5.1, l. 1431–1434): the words (5.17) of syllable count k = 1..7, plus the
rotations S, R, …, R⁵, "sign-distinguished as in Remark 5.7" — the convention spelled out at Cor 5.6's
Verification, l. 1627–1628 (literal-lift traces, sign kept, rotation traces included, each value once). "Up to
sign" counts |trace|. A **mixed** trace is an element of ℤ[√3] with both parts non-zero (l. 2824–2827: the gaps
are "the mixed elements and the non-zero rational integers divisible by 3").

## Method (method 2: integer matrices in Γ0(3)⁺)

As RA-044 impl-b: G(6)'s words are carried by diag(1, √3) into Γ0(3)⁺ (T ↦ [[1, 1], [0, 1]], S ↦ w₃) and
multiplied as integer matrices with a √3-denominator flag. A mixed trace **cannot be represented** in this model:
an element is integral (trace in ℤ) or (1/√3)·integral with 3 | tr M asserted (trace in √3ℤ). So "no mixed trace"
is checked by two things that could fail: the Type-model membership test on every word (integral, det 1,
3 | lower-left; or the Fricke shape with det 3) and the float control — every exact trace equals, to a relative
5.78·10⁻¹⁴, the trace of the same word multiplied with the original real matrices S, T = [[1, √3], [0, 1]]; a
word whose real trace were mixed would fail that comparison. "No non-zero integer trace divisible by 3" is a direct
scan of the integer values.

## How to run

```
cd <repo>/computations/RA-N2/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

Python 3.14.4 at `/opt/homebrew/bin/python3`; standard library, plus mpmath 1.3.0 / numpy 2.4.6 where the
program imports them. No input, no network, no randomness. **Measured:** the run pinned in `output.txt` (started
Mon Nov 23 10:46:23 UTC 2026) took **0.13 s** wall-clock. Its summary line:

```
RA-N2 impl-b: 4 values · 4 reproduce · 0 differ · 0 undetermined
```

## Verdicts

| printed value | computed | verdict |
|---|---|---|
| 2,125 distinct trace values, sign-distinguished | 2,125 (float control: 2,125) | REPRODUCES |
| 1,931 up to sign | 1,931 | REPRODUCES |
| no mixed trace | 0 (97,655 words, 0 Type-model failures, float control agrees) | REPRODUCES |
| no non-zero integer trace divisible by 3 | 0 | REPRODUCES |

The value 0 is realized only on the Fricke coset (by S and R³) and is counted once, as an element of √3ℤ.

## Reused

Built from this seat's RA-044 impl-b `compute.py` (the census functions, copied; same seat, same method).

## What a reader should not take from this program

The census is a control on §8.4's closed form, as the print says; the program does not prove the closed form and
says nothing beyond syllable count 7.
