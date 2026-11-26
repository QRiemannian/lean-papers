# RA-N2 · implementation A (method 1)

**Paper.** *The Root Atlas of the Modular Neighborhood* — served source `Orchestrator/Papers/B1/draft/B1-PUB.md`,
sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf
`qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).
Brief: `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md` (sha256 `e2e79a6b…ffa59e`), seat c2a (family C2, side a).

## The printed claim (quoted exactly from `B1-PUB.md`)

Lines 2831–2836:

    > **The realized set of $G(6)$.** *Up to sign,*
    > $$\Theta\bigl(G(6)\bigr) \;=\; \{\,t \in \mathbb Z \;:\; 3 \nmid t\,\} \;\cup\; \sqrt 3\cdot\mathbb Z,$$
    > *and every value of the right-hand side is realized. In the ambient trace ring
    > $\mathbb Z[\sqrt 3]$ the trace gaps of $G(6)$ are therefore exactly the mixed elements and the
    > non-zero rational integers divisible by $3$.*
    

Lines 2850–2852:

    *Verification.* The census of §5.1 — all cyclically reduced words of $G(6)$ of syllable length
    $\le 7$, exhaustive, $2{,}125$ distinct trace values, sign-distinguished as in Remark 5.7 ($1{,}931$ up
    to sign) [App. A] — contains no mixed trace and no non-zero integer trace divisible by $3$. The closed form is proved above; the census is a control on it.

## The quantities, and where they were pinned

- The census is §5.1's (all cyclically reduced words (R^a₁S)…(R^a_kS) of G(6), a_i ∈ {1, …, 5}, k ≤ 7 — 97,655
  words), counted sign-distinguished **with the rotation classes R^a** (a = 1 … 5), the convention this Verification
  itself cites ("sign-distinguished as in Remark 5.7"), stated in full at Cor 5.6's Verification (l. 1625–1627). Words
  alone give 2,120 signed / 1,928 up to sign; with the five rotation traces (±1, ±√3, 0) 2,125 / 1,931.
- "Mixed" = a + b√3 with ab ≠ 0; "non-zero integer trace divisible by 3" = b = 0, a ≠ 0, 3 | a.

## Method (method 1, as RA-044: words over ℤ[√3])

Exact integer pairs (x, y) = x + y√3; depth-first enumeration of every word; determinant checked exactly 1 for each;
traces recorded; up-to-sign by the exact sign of x + y√3. For scale the output also lists which integers prime to 3
and which multiples of √3 occur up to 40 (a control on the closed form, not a printed value; 31 is the one integer
prime to 3 below 40 that the depth-7 census does not reach).

**Internal cross-check (named):** a floating-point product carried beside the exact one, traces compared (max relative
deviation 5.5·10⁻¹⁶); and the reused `run_census.py` gives the same words-only counts (2,120 / 1,928).

## Reuse

- `census.py` (sha256 `278a3df45cd7b2e39b8085a370db7512578c366fe75902f7544c6b3c7f8175f4`), `run_census.py` (sha256 `56447f27e82b4fcd5afa0f08c5eb04e0939ef3033f70bf1584018786b8adeeea`) — read whole, copied to
  `reused/`, re-run (`reused/run_census.out.txt`); the copy of `run_census.py` has its first line (an insert of a
  vanished scratch path) replaced by an insert of its own folder (copy sha256 `9e7153d98504430a8c428b5764a4361616801b5142e90cfd92600b64936543cc`), nothing else changed.

## What a reader should not take from this program

- The census is the paper's control on the closed form, which is proved (l. 2837–2849); the program checks the
  census, not the proof.
- The 2,125 / 1,931 match depends on the rotation-class convention named above.
- RC-01 names the unnumbered statement this Verification belongs to (l. 2831); it does not touch the values here.

## How to run

```
cd <repo>/computations/RA-N2/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

No input, no network. Python 3.14.4; mpmath 1.3.0 where imported; standard library otherwise.
Pinned run: `output.txt` (first line `Mon Nov 23 10:44:33 UTC 2026`); **measured wall-clock 0.17 s**.

## Verdict per printed value (from `output.txt`)

| printed value | printed | computed | verdict |
|---|---|---|---|
| distinct trace values, sign-distinguished | 2,125 | 2,125 | REPRODUCES |
| distinct up to sign | 1,931 | 1,931 | REPRODUCES |
| no mixed trace | none | 0 mixed values | REPRODUCES |
| no non-zero integer trace divisible by 3 | none | 0 such values | REPRODUCES |

**Summary line:** `RA-N2 impl-a: 4 values · 4 reproduce · 0 differ · 0 undetermined`
