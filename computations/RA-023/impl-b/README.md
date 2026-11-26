# RA-023 · implementation B (method 2) — Theorem 3.3, the Verification over 28 discriminants

## Paper

*The Root Atlas of the Modular Neighborhood* — served source `Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256
`4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (checked with `shasum -a 256` before any program
was written, and again by the README builder); served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`,
sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (checked). Every line number is a
`B1-PUB.md` line.

## The printed claim

*B1-PUB.md l. 787–799, verbatim:*

> > **Theorem 3.3 (the level law).** *Let $D$ be a fundamental discriminant whose fundamental
> > unit*
> > $$\varepsilon_D \;=\; \frac{u + v\sqrt D}{2} \tag{3.9}$$
> > *has norm $-1$, and put*
> > $$t \;=\; \operatorname{Tr}(\varepsilon_D^{\,2}) \;=\; u^2 + 2. \tag{3.10}$$
> > *Then, in the notation of Proposition 3.1, the level-selection identity is*
> > $$t + 2 \;=\; u^2 + 4 \;=\; v^2 D, \tag{3.11}$$
> > *the level is*
> > $$p \;=\; \operatorname{kernel}(D), \tag{3.12}$$
> > *the rung is*
> > $$n \;=\; v\sqrt{D/p}, \tag{3.13}$$
> > *and the eigenvalue on the floor is*
> > $$\lambda_N \;=\; \tfrac12\bigl(v\sqrt D + u\bigr) \;=\; \varepsilon_D. \tag{3.14}$$

*B1-PUB.md l. 828–833, verbatim:*

> *Verification.* All four identities were checked for all $28$ fundamental discriminants $D$
> with $5 \le D \le 204$ and $N(\varepsilon_D) = -1$ — exhaustive over that range, the units
> found by a search bounded at $v \le 3\cdot 10^5$ — with $0$ failures [App. A]. The population
> and eleven of its rows $(u,v,t,p,n)$, including $D = 73$ with $(u,v) = (2136, 250)$, were
> subsequently reproduced by two further instruments written independently of the first
> [App. A].

## The quantities, and where each definition is pinned

- **The population** — l. 828–829: fundamental discriminants D with 5 ≤ D ≤ 204 and N(ε_D) = −1, ε_D the
  fundamental unit (3.9), ε_D = (u + v√D)/2.
- **The four identities** — (3.11) t + 2 = u² + 4 = v²D; (3.12) p = kernel(D), the squarefree kernel of (3.8);
  (3.13) n = v√(D/p) an integer (equivalently t + 2 = pn²); (3.14) λ_N = ½(n√p + √(n²p − 4)) = ½(v√D + u) = ε_D,
  checked as the two exact integer equalities n²p = v²D and n²p − 4 = u² with u, v, n > 0 (which make the surds equal
  as positive reals). (3.10), t = Tr(ε²) = u² + 2, is checked in passing as (u² + v²D)/2 = t.
- **"the units found by a search bounded at v ≤ 3·10⁵"** — read as a claim that every unit of the population lies
  inside that bound; checked as max v ≤ 3·10⁵.

## Method

For every fundamental discriminant 5 ≤ D ≤ 204 (62 of them) the least y ≥ 1 with x² − Dy² = ±4 is found by a
bounded search in y (−4 tested before +4 at the same y, since at equal y the −4 solution is the smaller unit). The
least such y is the fundamental unit, because the y-coordinates of the powers εᵏ increase strictly with k; its sign
is N(ε_D). No continued fraction is computed. On the population N = −1 the identities are checked in exact integers.
Internal cross-checks: (1) each (u, v) satisfies u² − Dv² = −4 and a re-scan finds no y < v solving ±4 (the same
scan, re-run); (2) independently of the scan, N(ε_D) = −1 needs −1 to be a norm, so no prime ≡ 3 (mod 4) divides D
(and D = 4m needs m ≡ 2 (mod 4)): every D of the population passes, and of the 29 fundamental D that pass, the only
one with N(ε) = +1 is 136 (= 4·34, ε = 35 + 6√34). The largest unit in the whole range is at D = 193,
v = 253,970.

## What a reader should not take from this program

The "eleven rows reproduced by two further instruments" are not printed (only D = 73's (u, v) is), so that count is
NOT DETERMINED. The search proves minimality only through the monotonicity argument above, which the program uses and
does not itself prove. Remark 3.4 (D = 40, l. 835–839) lies outside this leg's lines; its row is in the population
listing (D = 40, p = 10, n = 2).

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
cd <repo>/computations/RA-023/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

No input, no network, no randomness. Python 3.14.4 standard library.

## The pinned run

`output.txt` is the whole output of the run reported here: started Mon Nov 23 10:33:58 UTC 2026 (`date -u`), under `nice -n 10`,
wall-clock **0.130 s** (measured by the shell around the run; last line of `output.txt`).
`compute.py` sha256 `6b70b109ac9a1da011995f1127026c02e8a8d85ee1aaad4c9ddc72d78e40357c`; `output.txt` sha256 `457105e3831d4500ad84a26b960edc3fcbdc146cd70955d42d59929b3a2289ce`.

## Verdict per printed value (cut from `output.txt`, 9 rows)

| value | printed | computed | verdict |
|---|---|---|---|
| population: fundamental D, 5 <= D <= 204, N(eps_D) = -1 | 28 | 28 | REPRODUCES |
| identity (3.11) failures over the population | 0 | 0 | REPRODUCES |
| identity (3.12) failures over the population | 0 | 0 | REPRODUCES |
| identity (3.13) failures over the population | 0 | 0 | REPRODUCES |
| identity (3.14) failures over the population | 0 | 0 | REPRODUCES |
| D = 73: u | 2136 | 2136 | REPRODUCES |
| D = 73: v | 250 | 250 | REPRODUCES |
| every unit within the printed search bound v <= 3*10^5 | yes | yes (largest v = 253970) | REPRODUCES |
| "eleven of its rows (u,v,t,p,n)" reproduced by two further instruments | 11 rows | — | NOT DETERMINED (the eleven rows are not printed (only D = 73); the full population is listed above) |

**Summary line:** `RA-023 impl-b: 9 values · 8 reproduce · 0 differ · 1 undetermined`
