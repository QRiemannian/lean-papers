# RA-034 · implementation A (method 1)

**Paper.** *The Root Atlas of the Modular Neighborhood* — served source `Orchestrator/Papers/B1/draft/B1-PUB.md`,
sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf
`qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).
Brief: `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md` (sha256 `e2e79a6b…ffa59e`), seat c2a (family C2, side a).

## The printed claim (quoted exactly from `B1-PUB.md`)

Lines 1113–1117:

    > **Remark 3.14.** The floor halves the length in both families; what splits is the arithmetic
    > beneath the halving. On the norm-$(-1)$ side the eigenvalue on the floor is $\varepsilon_D$,
    > a unit of the *same* quadratic order, and the doubling downstairs is precisely the step
    > $\varepsilon \mapsto \varepsilon^2$. On the norm-$(+1)$ side it is $\sqrt{\varepsilon_D}$, a
    > unit of a quartic field: the halving is geometry with no number theory under it.

Lines 1119–1131:

    > **Remark 3.15 (the systole is not carried).** Nor does the correspondence carry the systole.
    > Over the $28$ fundamental discriminants $D$ with $5 \le D \le 204$ and
    > $N(\varepsilon_D) = -1$, the element $N$ of Theorem 3.3 realizes the systole of its floor for
    > exactly $D \in \{5, 8, 13, 53\}$; the first failure is at $D = 17$. Two distinct mechanisms
    > account for the failures. (1) $n \ge 2$ with $\sqrt p > 2$: the element $N$ sits on the
    > $n$-th rung while the first rung is already hyperbolic and shorter. At $D = 17$ the floor
    > trace is $2\sqrt{17}$, and $\sqrt{17}$ is itself a closed geodesic of $\Gamma_0(17)^{+}$.
    > This is exactly what does not happen at $D = 8$, where $n = 2$ but $\sqrt 2 < 2$ is elliptic
    > — the order-$4$ cone point — so that the first rung is not a geodesic at all and the second
    > wins. (2) An integer trace of $\Gamma_0(p)$ beats $\sqrt p$: at $D = 29$ the floor trace is
    > $\sqrt{29} \approx 5.385$, but $\Gamma_0(29)$ contains an element of trace $3$, since
    > $5$ is a quadratic residue mod $29$. §6 carries the hypothesis this leaves standing, and
    > §11 names what remains open.

## The quantities, and where they were pinned

- **The population and (u, v, t, p, n)** — Theorem 3.3 (l. 787–833): fundamental D, 5 ≤ D ≤ 204, N(ε_D) = −1,
  ε_D = (u + v√D)/2, t = u² + 2, p = kernel(D), n = v√(D/p); N = Tⁿw_p of trace n√p (Prop 3.1, (3.5)).
- **"Realizes the systole of its floor"** — the systolic trace is "the least |t| > 2 realized by a hyperbolic element"
  (§5.1, l. 1401–1404); by (5.3) the hyperbolic traces of Γ₀(p)⁺ are the integer traces ≥ 3 of Γ₀(p) and the Fricke
  rungs k√p > 2. So N realizes the systole iff no integer trace of Γ₀(p) and no lower hyperbolic rung lies below n√p.
- **The two mechanisms** are read literally from l. 1123 and l. 1128: (1) n ≥ 2 with √p > 2; (2) an integer trace of
  Γ₀(p) below the first hyperbolic rung n₀(p)√p (for every p > 4 that is √p itself). "Account for the failures" =
  every failure carries at least one of them.
- **The norm-(+1) side of Remark 3.14** is read with t = Tr(ε_D) = u — pinned from Prop 3.13, l. 1104–1111 ("at each
  of eight fundamental discriminants with N(ε_D) = +1 … where λ_N = √ε_D") and its instance D = 12, t = 4,
  λ_N = √(2 + √3). It is checked over all 34 fundamental D ∈ [5, 204] with N(ε_D) = +1 (the remark names no range).

## Method (method 1: t_min(p) by the residuosity criterion of Lemma 5.2 and the CRT)

Exact integers throughout. Fundamental units by the least v with Dv² ∓ 4 a square (the −4 equation first). For the
squarefree level p, "t is a trace of Γ₀(p)" is decided prime by prime: at odd l | p, t² − 4 must be 0 or a quadratic
residue mod l (Lemma 5.2(a), Euler's criterion); at l = 2, t must be even (Lemma 5.2(b), and a = 1 solves the
congruence when t is even). The local roots of a² − ta + 1 ≡ 0 are combined by the CRT into a mod p, and every trace
the program claims is certified by its lift [[a, (a(t−a)−1)/p], [p, t−a]] (5.7), with determinant, trace and
lower-left divisibility asserted. Rungs k√p are certified by (1/√p)[[0, 1], [−p, pk]]. Every comparison of an integer
with k√p is made exactly, by squares. The order-4 claim at D = 8 is checked by raising √2·M = [[0, 1], [−2, 2]] to the
fourth power (= 4·(−I)). Rem 3.14's norm-(−1) identities are the integer identities n²p = v²D and n²p − 4 = u².

**Internal cross-check (named):** every residuosity decision is made twice — Euler's criterion and the Jacobi symbol
by quadratic reciprocity — and the run asserts they agree (80 tests here). The output prints the whole 28-row table
with t_min, the two mechanism columns, and a witness matrix for every t_min.

**Decimal rule.** A printed decimal ending in "…" is taken to agree when the computed value, truncated **or** rounded
half-up to the printed number of decimals, gives the printed digits; the output names which reading matched. The paper
uses both conventions — (5.25) prints √5 = 2.236067977500… (rounded), (11.10)'s sentence prints 0.402359478108525093…
(truncated; rounded would end …094).

## Reuse

- `arith.py` (sha256 `09b04a1d2bf44f8dfb18ac9037cbb17e6b8f8a6135d240dda407a0e5407ad7c7`) — read whole, copied unchanged to `reused/arith.py`, re-run; its output is
  `reused/arith.out.txt` (28 discriminants, systole at [5, 8, 13, 53], rung-geometry admits [5, 8, 13, 29, 53, 85,
  173]) and agrees with `compute.py` on every overlapping value. `compute.py` is written fresh and does not import it.
- `extra.py` (sha256 `8a3990e1f515876689eee7f0b33591d74c4679f9ddf3895cd852641917cdfce7`) — read whole; it computes G(5) depth records and the G(6) integer traces, none
  of which bears on this leg; not reused.

## What a reader should not take from this program

- It does not prove Theorem 3.3 or Lemma 5.2; it applies them. The t_min values rest on Lemma 5.2's criterion
  (non-existence of smaller traces is the criterion's verdict, not a search).
- Rem 3.14's norm-(+1) sentence is checked only over fundamental D ≤ 204 and only under the pinned reading t = Tr(ε_D).
- "Two mechanisms account for the failures" is checked as a covering (every failure has ≥ 1); the two overlap on 18 of
  the 24 failures, which the remark does not deny.
- No correction candidate bears on these lines (RC-01…RC-14 and CC-A1 checked; none names l. 1113–1131).

## How to run

```
cd <repo>/computations/RA-034/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

No input, no network. Python 3.14.4; mpmath 1.3.0 where imported; standard library otherwise.
Pinned run: `output.txt` (first line `Mon Nov 23 10:44:32 UTC 2026`); **measured wall-clock 0.09 s**.

## Verdict per printed value (from `output.txt`)

| printed value | printed | computed | verdict |
|---|---|---|---|
| l.1120 population size | 28 | 28 | REPRODUCES |
| l.1121-22 N realizes the systole exactly at | {5,8,13,53} | [5, 8, 13, 53] | REPRODUCES |
| l.1122 the first failure | D = 17 | D = 17 | REPRODUCES |
| l.1124-25 D=17: floor trace | 2 sqrt 17 | 2 sqrt 17 | REPRODUCES |
| l.1125 D=17: sqrt 17 is a closed geodesic of the floor | yes | rung 1 hyperbolic, witnessed | REPRODUCES |
| l.1126 D=8: n = 2 | 2 | 2 | REPRODUCES |
| l.1126-27 D=8: sqrt 2 < 2 elliptic, order-4 cone point | yes | order 4 | REPRODUCES |
| l.1128-29 D=29: floor trace sqrt 29 = 5.385 | 5.385 | 1 sqrt 29 = 5.385165 (both) | REPRODUCES |
| l.1129 D=29: Gamma_0(29) contains trace 3 | yes | witness (25, -19, 29, -22) | REPRODUCES |
| l.1130 since 5 is a QR mod 29 | yes | 5^14 = 1 mod 29 | REPRODUCES |
| l.1122-23 two mechanisms account for every failure | yes | (1) 21, (2) 21, both 18, neither 0 | REPRODUCES |
| l.1114 norm -1: lambda_N = eps_D (all 28) | yes | True | REPRODUCES |
| l.1115-16 norm -1: doubling downstairs eps -> eps^2 | yes | True | REPRODUCES |
| l.1116 norm +1: lambda_N = sqrt(eps_D) | yes | 34 D checked | REPRODUCES |
| l.1116-17 norm +1: a unit of a quartic field | yes | quadratic at [] | REPRODUCES |

**Summary line:** `RA-034 impl-a: 15 values · 15 reproduce · 0 differ · 0 undetermined`
