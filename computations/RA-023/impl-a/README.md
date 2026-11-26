# RA-023 · implementation A (seat c1a, family C1, side a — method 1)

**Paper.** *The Root Atlas of the Modular Neighborhood*, served edition. Source of truth
`Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`;
served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).
Line numbers are `B1-PUB.md` lines. Brief: `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md`
(sha256 `e2e79a6b…ffa59e`, checked).

## The printed claim (quoted exactly, lines 828–833, with the theorem it verifies at 787–806)

```text
> **Theorem 3.3 (the level law).** *Let $D$ be a fundamental discriminant whose fundamental
> unit*
> $$\varepsilon_D \;=\; \frac{u + v\sqrt D}{2} \tag{3.9}$$
> *has norm $-1$, and put*
> $$t \;=\; \operatorname{Tr}(\varepsilon_D^{\,2}) \;=\; u^2 + 2. \tag{3.10}$$
> *Then, in the notation of Proposition 3.1, the level-selection identity is*
> $$t + 2 \;=\; u^2 + 4 \;=\; v^2 D, \tag{3.11}$$
> *the level is*
> $$p \;=\; \operatorname{kernel}(D), \tag{3.12}$$
> *the rung is*
> $$n \;=\; v\sqrt{D/p}, \tag{3.13}$$
> *and the eigenvalue on the floor is*
> $$\lambda_N \;=\; \tfrac12\bigl(v\sqrt D + u\bigr) \;=\; \varepsilon_D. \tag{3.14}$$

*Proof.*

**Step 1 (the level-selection identity).** The norm condition $N(\varepsilon_D) = -1$ reads

$$u^2 - v^2 D \;=\; -4, \qquad\text{i.e.}\qquad u^2 + 4 \;=\; v^2 D, \tag{3.15}$$

```

```text
*Verification.* All four identities were checked for all $28$ fundamental discriminants $D$
with $5 \le D \le 204$ and $N(\varepsilon_D) = -1$ — exhaustive over that range, the units
found by a search bounded at $v \le 3\cdot 10^5$ — with $0$ failures [App. A]. The population
and eleven of its rows $(u,v,t,p,n)$, including $D = 73$ with $(u,v) = (2136, 250)$, were
subsequently reproduced by two further instruments written independently of the first
[App. A].
```

## The quantities, and where they are pinned

- The population: fundamental discriminants D, 5 ≤ D ≤ 204, whose fundamental unit ε_D = (u + v√D)/2 (3.9) has
  norm −1 (l. 787–790, 828–829).
- "All four identities": (3.11) t + 2 = u² + 4 = v²D, (3.12) p = kernel(D), (3.13) n = v√(D/p), (3.14)
  λ_N = ε_D — with t = u² + 2 (3.10) and the level p, rung n taken from the decomposition t + 2 = p n², p
  squarefree, of Proposition 3.1 (3.4, l. 752), to which Step 2 of the proof refers (l. 814–816).
- "Parity of the continued-fraction period of √D" is read as the period of √d, **d = kernel(D)**: for D = 4m the
  expansion of √D = 2√m belongs to the order of conductor 2 and its period can be even while N(ε_D) = −1
  (√8 = [2; 1, 4], period 2, yet ε_8 = 1 + √2 has norm −1). For D ≡ 1 (mod 4) the index [O_K^× : ℤ[√d]^×] is 1 or
  3, odd, so the parity reads the field unit's norm.

## Method

For every fundamental D in [5, 204] (62 of them): the period of √(kernel D) by the classical integer recurrence;
N(ε_D) = (−1)^period. The unit itself: the first convergent with norm ±1 of the continued fraction of the ring
generator (θ = (√D − 1)/2 for D ≡ 1 mod 4, √(D/4) otherwise), converted to (u, v). Internal cross-check: the
norm of that unit equals the parity reading at all 62 D (asserted) — two different expansions. The four
identities are then checked in integers on each of the 28 (112 checks). The helper functions `sqfree`,
`kernel`, `is_fund` are copied verbatim from `correction-wave/code/root-atlas/arith.py` (sha256
`09b04a1d2bf44f8dfb18ac9037cbb17e6b8f8a6135d240dda407a0e5407ad7c7`, read whole); that file's `fund_unit` — a bounded
search for u² − Dv² = ±4 — is side b's method and is neither copied nor run.

## Verdicts (from `output.txt`)

**RA-023 impl-a: 5 values · 4 reproduce · 0 differ · 1 undetermined.**

- The population has **28** members — **REPRODUCES**: 5, 8, 13, 17, 29, 37, 40, 41, 53, 61, 65, 73, 85, 89, 97, 101,
  104, 109, 113, 137, 145, 149, 157, 173, 181, 185, 193, 197 (the list is not printed in the paper).
- D = 73: (u, v) = (2136, 250) — **REPRODUCES** (t = 4562498, p = 73, n = 250).
- The four identities, 0 failures over the population — **REPRODUCES** (112 integer checks).
- "the units found by a search bounded at v ≤ 3·10⁵": the largest v in the population is 253970 (D = 193), inside
  the bound — **REPRODUCES** as "the bound covers every unit".
- "eleven of its rows … reproduced by two further instruments": **NOT DETERMINED** — a record of other
  instruments, not a quantity.
- No correction candidate touches these lines.

## What this program does not check

It runs no bounded search (side b's method) and does not prove that the first ±1-norm convergent is the
fundamental unit; that is the classical theorem it relies on, cross-checked here only through the parity of a
second expansion. It does not check Corollary 3.5 or Remark 3.4.

## Reused and written files

- `cflib.py` (sha256 `5b63613c30a9f58daac0920bb2203a7e938ed642e51d127a28bc4d63927cf6d7`) — written in this seat: exact continued fractions of quadratic
  irrationals (P + √d)/Q, the period of √d, and the fundamental unit as the first convergent of the ring
  generator's expansion with norm ±1.
- `arith.py` functions `sqfree`, `kernel`, `is_fund` — copied verbatim into `compute.py` (source sha256 above).

## How to run

```
cd <repo>/computations/RA-023/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I -B compute.py
```

No network, no input, no randomness; Python 3.14.4, standard library only. `compute.py` puts its own folder on
`sys.path` and imports the module(s) beside it. **Measured run:** 0.033 s wall-clock, started Mon Nov 23 10:38:10 UTC 2026 (the whole of
`output.txt` is that run: first line the command and the `date -u` stamp, last line the wall-clock seconds).

## Files and digests

- `compute.py` — sha256 `f17def8e9e37c4d64aca67773ef974c16390d6cde535a783bc2ca5f4d90627e2`
- `cflib.py` — sha256 `5b63613c30a9f58daac0920bb2203a7e938ed642e51d127a28bc4d63927cf6d7`
- `output.txt` — sha256 `20fd48bd7a25a758959f746e6d4c42b58003f6f42ca3c21c7b77d1a277942cc4`

*Two hands, two methods; this is hand A. REPRODUCED is the word only where both agree with the page.*
