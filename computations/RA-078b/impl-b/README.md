# RA-078b · implementation B (seat c4, the 24th computed leg — method 2, by reduction theory and continued fractions)

**Paper.** *The Root Atlas of the Modular Neighborhood*, served edition. Source of truth
`Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`;
served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).
Line numbers are `B1-PUB.md` lines. Briefs: `atlas-lean/computations/BRIEF-2026-11-23-ra078b-scan.md` (sha256
`8aa0caaf32665388…`, checked) and `BRIEF-2026-11-23-computed-legs.md` (sha256 `e2e79a6b…ffa59e`, checked).

## The printed claim (quoted exactly, lines 2426–2437)

```text
> *(b) The converse fails. Over the machine scan $3 \le t \le 60$ the criterion of Theorem 7.4
> holds with $0$ failures, while the equivalence with the solvability of the negative Pell
> equation fails at $t = 15$, $t = 39$ and $t = 43$. At the first of these,*
> $$221 \;=\; 13\cdot 17 \;=\; 5^2 + 14^2 \;=\; 11^2 + 10^2, \tag{7.19}$$
> *so reciprocity holds and is realised, through the second representation, by*
> $$M \;=\; \begin{pmatrix} 2 & 5 \\ 5 & 13\end{pmatrix}, \qquad \det M \;=\; 26-25 \;=\; 1, \tag{7.20}$$
> *while*
> $$\varepsilon_{221} \;=\; \frac{15+\sqrt{221}}{2}, \qquad
> N(\varepsilon_{221}) \;=\; \frac{225-221}{4} \;=\; +1, \tag{7.21}$$
> *so $x^2 - 221\,y^2 = -1$ is not solvable. Both prime factors of $221$ are $\equiv 1 \pmod 4$,
> so the classical necessary condition for $N(\varepsilon) = -1$ holds here and is not
> sufficient.*
```

Leaned on at l. 205 (*"the two first coming apart at $t = 15$ (Proposition 7.8)"*) and l. 2440–2441 (*"the trace at
which the two conditions first come apart"*).

## The quantities, and where each is pinned

- **"the fundamental unit"** — l. 2419–2420: *"the fundamental unit of $\mathbb Q\bigl(\sqrt{t^2-4}\bigr)$"*: the
  fundamental unit of the **maximal order** of ℚ(√d), **d the squarefree part of t² − 4** (the paper's phrase,
  l. 2423); (7.21)'s ε₂₂₁ = (15 + √221)/2, a half-integer element, confirms the maximal order.
- **"the criterion of Theorem 7.4"** — l. 2320–2328 (t² − 4 = s² + (2b)², b ≠ 0; by parity (7.14): t odd, t² − 4 a sum
  of two squares; t even, (t² − 4)/4 a sum of two squares). **"holds with 0 failures"**: a failure at t is a trace where
  the criterion and the left side of the theorem — *some class of trace t threads the orbit of i*, which Theorem 7.1
  (l. 2236–2248) makes equivalent to (ii) [M] = [M⁻¹] — disagree. Pinned from the theorem's statement and its
  Verification (l. 2337–2338, where the paper's own instrument checks an equivalence of two forms of the criterion);
  this side tests the criterion against the class-level form of the left side, which is the strongest reading.
- **"the equivalence … fails at t"** — *trace t reciprocal ⇔ x² − dy² = −1 solvable* (the negative Pell equation on the
  squarefree kernel, as (7.21) writes it for 221); it fails at t when t is reciprocal and the equation is not
  solvable (the converse of (a), l. 2426). The opposite direction is listed too and is empty, as (a) requires.

## Method

At each 3 ≤ t ≤ 60, exact integers and `Fraction`s only, no step shared with side a:

1. **Reciprocity at class level.** The SL(2, ℤ)-classes of trace t are the proper classes of binary quadratic forms of
   discriminant D₀ = t² − 4 (M = ((α, β), (γ, δ)) ↔ (γ, δ − α, −β); imprimitive forms included). The reduced forms
   (0 < b < √D₀, √D₀ − b < 2|a| < √D₀ + b, every comparison squared) are enumerated from the divisors of (D₀ − b²)/4,
   split into cycles of the operator ρ (asserted to be a permutation of the reduced set), and each cycle is a class.
   M⁻¹ corresponds to −f, properly equivalent (via S) to ν(a, b, c) = (−c, b, −a); t is **reciprocal** iff some cycle
   contains ν of its own form. Control: the reciprocal set up to 40 is {3, 6, 7, 11, 15, 18, 27, 34, 38, 39}, the set
   the paper prints at l. 2354 and l. 2390.
2. **The criterion by Jacobi's count** r₂(n) = 4(d₁(n) − d₃(n)) on the relevant quantity n of (7.14), divisors
   enumerated (no prime factorisation); n is never a square for t ≥ 3, so every representation has b ≠ 0.
3. **d** = D₀ / f², f the largest integer with f² | D₀ (scanned down from ⌊√D₀⌋).
4. **ε by continued fractions** — the expansion of the principal irrational ω_d ((1 + √d)/2 for d ≡ 1 mod 4, √d
   otherwise) by the integer (P, Q) recurrence, the first repeated state closing the period; ε is the exact product of
   the complete quotients (P + √d)/Q over one period; N(ε) is read as (−1)^period and as the exact norm, asserted equal.
5. **Negative Pell by Legendre** — x² − dy² = −1 solvable iff the period of √d is odd; asserted equal to [N(ε) = −1]
   at all 58 traces (the internal cross-check).
6. The neighbouring reading — the same continued-fraction product for the principal irrational of discriminant D₀.

## Verdicts (from `output.txt`)

**RA-078b impl-b: 20 values · 20 reproduce · 0 differ · 0 undetermined.**

- The scan's range 3 ≤ t ≤ 60 — **REPRODUCES**.
- The criterion of Theorem 7.4: **0 failures** (class-level reciprocity and Jacobi's count agree at all 58 traces) —
  **REPRODUCES**; reciprocal traces 3, 6, 7, 11, 15, 18, 27, 34, 38, 39, 43, 47, 51.
- The equivalence with negative Pell fails at **t = 15**, **39**, **43** — **REPRODUCES** 3/3; **no fourth** in the
  range — **REPRODUCES**; **t = 15 first** — **REPRODUCES**. Norm −1 without reciprocity: none.
- (7.19): 221 = 13·17 = 5² + 14² = 11² + 10² — **REPRODUCES** 3/3; and there are exactly two representations
  (r₂(221)/8 = 2) — **REPRODUCES** (this side's extra value; the print shows two).
- (7.20): det M = 26 − 25 = 1; trace 15 with S M S⁻¹ = M⁻¹; through the second representation (11², 10²) —
  **REPRODUCES** 3/3; t = 15 reciprocal at class level (2 of its 4 classes) — **REPRODUCES**. M's form (5, 11, −5) is
  reduced, ν-fixed, in the cycle {(−7, 9, 5), (5, 11, −5), (−5, 9, 7), (7, 5, −7)}.
- (7.21): ε₂₂₁ = (15 + √221)/2 from the period-2 expansion of (1 + √221)/2; N = (225 − 221)/4 = +1 = (−1)²;
  x² − 221y² = −1 not solvable (period of √221 is 6, even) — **REPRODUCES** 4/4.
- Both prime factors of 221 are ≡ 1 (mod 4) — **REPRODUCES**.
- No correction candidate touches these lines.

**Information beside the verdicts.** t = 39: 1517 squarefree, ε = (39 + √1517)/2, N = +1, 4 classes, 2 reciprocal;
t = 43: 1845 = 3²·205, ε = (43 + 3√205)/2 (period 4), N = +1, 12 classes, 2 reciprocal.
**The neighbouring reading — the order ℤ[(t + √(t² − 4))/2]:** its fundamental unit has norm −1 only at t = 3 and is
(t + √(t² − 4))/2 itself at every other trace; there the equivalence would fail at **12** traces, 6, 7, 11, 15, 18, 27,
34, 38, 39, 43, 47, 51. The three-trace claim belongs to the maximal order of ℚ(√d), which is the paper's object.

## What this program does not check

It takes from the literature, not from code: the class ↔ form correspondence, that classes are cycles of reduced forms,
that the product of the complete quotients over one period of the principal irrational is the fundamental unit of the
corresponding order, Legendre's parity theorem, and Jacobi's two-square formula. It does not search for symmetric
matrices or least Pell solutions (side a's method). "0 failures" is the agreement on this window, not a proof of
Theorem 7.4.

## Files

- `compute.py` — written fresh in this seat; reuses no program.

## How to run

```
cd <repo>/computations/RA-078b/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I -B compute.py
```

No network, no input, no randomness; Python 3.14.4, standard library only. **Measured run:** 0.041 s wall-clock,
started Mon Nov 23 12:35:02 UTC 2026 (the whole of `output.txt` is that run).

## Files and digests

- `compute.py` — sha256 `194d26eee1a880820a589c7aa5a41758d8300304f0e84bc7ea0ed3bb003736aa`
- `output.txt` — sha256 `2b8f0457669500cf1c7afbefabb30398af443870bfe01914f4b7c9ede57427e2`

*Two hands, two methods; this is hand B. REPRODUCED is the word only where both agree with the page.*
