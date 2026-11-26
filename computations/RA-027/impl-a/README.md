# RA-027 · implementation A (seat c1a, family C1, side a — method 1)

**Paper.** *The Root Atlas of the Modular Neighborhood*, served edition. Source of truth
`Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`;
served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).
Line numbers are `B1-PUB.md` lines. Brief: `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md`
(sha256 `e2e79a6b…ffa59e`, checked).

## The printed claim (quoted exactly, lines 960–975)

```text
> **Example 3.7 (trace 6).** Here
> $$t + 2 \;=\; 8 \;=\; 2\cdot 2^2, \qquad\text{so}\qquad p = 2, \quad n = 2. \tag{3.33}$$
> The three classes of discriminant $32$ are:
>
> | reduced form | content | descends from $\Gamma_0(2)^{+}$ |
> |---|---|---|
> | $(-4,\,4,\,1)$ | $1$ | no |
> | $(-2,\,4,\,2)$ | $2$ | yes |
> | $(-1,\,4,\,4)$ | $1$ | no |
>
> Exactly one content is even, so exactly one class descends from
> $\Gamma_0(2)^{+}$: the class of the symmetric form $(-2,4,2)$. The same selection had been
> obtained independently by a content-invariance argument using two $2\times 2$ matrix
> multiplications and a conjugation inside $\Gamma_0(2)^{+}$; that route and the one here —
> reduction cycles of indefinite forms together with the identity of Theorem 3.6(a) — share no
> step.
```

## The quantities, and where they are pinned

(3.33): p and n from t + 2 = p n², p squarefree (Theorem 3.6, l. 856–857). "Content": the gcd of the coefficients
(§3.1). "Descends from Γ₀(2)⁺": Theorem 3.6, l. 856–872 — (a) a descending class has n | content, (b) every class
with n | content descends; the column is read through that equivalence. "Symmetric form": a form (A, B, −A), the
fixed-point form of a symmetric matrix (§7.1).

## Method

The reduced forms of discriminant 32 and their ρ-cycles (exact integers): three cycles,
{(−4,4,1), (1,4,−4)}, {(−2,4,2), (2,4,−2)}, {(−1,4,4), (4,4,−1)}. Each printed form is asserted reduced and of
discriminant 32 and located in its cycle; the three land in three different cycles and exhaust them. The
"descends" column is decided by n = 2 | content. For the class with even content the program also runs the
construction of the proof of Theorem 3.6 (b), Steps 1–4, and checks what it builds: N = (1/√2)((2, 1), (2, 2)),
N² = ((3, 2), (4, 3)) — determinant 1, trace 6, lower-left ≡ 0 (mod 2) — with fixed-point form (4, 0, −2) in the
class of (−2, 4, 2).

## Verdicts (from `output.txt`)

**RA-027 impl-a: 17 values · 17 reproduce · 0 differ · 0 undetermined.**

- (3.33): t + 2 = 8, p = 2, n = 2 — **REPRODUCES** 3/3.
- Three classes of discriminant 32; each printed form reduced and a different class; contents 1, 2, 1; descends
  no, yes, no — **REPRODUCES** 11/11 (with the class count and "three different classes").
- Exactly one content even; exactly one class descends; it is the class of the symmetric form (−2, 4, 2) —
  **REPRODUCES** 3/3.
- No correction candidate touches these lines.

## What this program does not check

The two "no" entries rest on Theorem 3.6 (a) as a theorem: this program does not search Γ₀(2)⁺ for descents (that
search is side b's method). The final sentence (the earlier content-invariance route) is provenance, not a value.

## Reused and written files

- `formlib.py` (sha256 `6beeaec86c43ba658160e083db34c0eb46a9d3b0b6e1ad2b86a61066b2b406c6`) — written in this seat: exact reduction theory of binary quadratic
  forms (reduced indefinite forms, the cycle operator ρ, the cycles as proper classes, reduction of an arbitrary
  form with its transforming matrix, the cycle automorph, positive definite reduced forms, the form ↔ matrix
  correspondence M = ((a,b),(c,d)) ↔ (c, d − a, −b), R/L factorisation of positive matrices). Integers only:
  every comparison with √D is made by squaring. The same file, byte for byte, sits in every family-C1 impl-a
  folder that uses it.
- **Reuse.** `forms.py` (sha256 `e3a1c3b7fe2af06ceeee2b4c2a3cb4660a023ea53fecf05baf1f3d0db8c4abd2`) was read whole and
  not reused (floating-point √D comparisons); `descent.py` (sha256
  `f9a174b89e7ff5578e1e995a91e55e5520a3aad7e12abdbb1f7ac2f7e07b22ba`) was read whole — its Steps 2–4 are the same
  algebra as `construct_descent` here, which is rewritten (Step 1 here follows the proof's per-prime choice and
  CRT rather than descent.py's box search, and descent.py imports `forms` from a scratchpad path that no longer
  holds).

## How to run

```
cd <repo>/computations/RA-027/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I -B compute.py
```

No network, no input, no randomness; Python 3.14.4, standard library only. `compute.py` puts its own folder on
`sys.path` and imports the module(s) beside it. **Measured run:** 0.034 s wall-clock, started Mon Nov 23 10:38:10 UTC 2026 (the whole of
`output.txt` is that run: first line the command and the `date -u` stamp, last line the wall-clock seconds).

## Files and digests

- `compute.py` — sha256 `440d390cead3f432204153858beb50d6314a2e93131d0dea18cf42433552a12a`
- `formlib.py` — sha256 `6beeaec86c43ba658160e083db34c0eb46a9d3b0b6e1ad2b86a61066b2b406c6`
- `output.txt` — sha256 `4fc6cdd26c7ac2bf586b79df67584acbb9ccbfe53a182d2a23419c7b946a3f6b`

*Two hands, two methods; this is hand A. REPRODUCED is the word only where both agree with the page.*
