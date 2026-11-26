# RA-034 · implementation B — Remarks 3.14 and 3.15: which floor elements realize their floor's systole

**Paper.** *The Root Atlas of the Modular Neighborhood.* Source of truth `Orchestrator/Papers/B1/draft/B1-PUB.md`,
sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`. Both digests checked (2026-11-23, 10:22Z) before this program was written. Every line number is a
`B1-PUB.md` line.

**Seat.** c2b — family C2, side b, method 2 of `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md`
(sha256 `e2e79a6b546d2ba9ea93f13ca137010fc9e2c5b176aaf16ce5cc0d4622ffa59e`). Written fresh; no existing program read (see "Reused").

## The printed claim (quoted exactly, l. 1113–1131)

```
> **Remark 3.14.** The floor halves the length in both families; what splits is the arithmetic
> beneath the halving. On the norm-$(-1)$ side the eigenvalue on the floor is $\varepsilon_D$,
> a unit of the *same* quadratic order, and the doubling downstairs is precisely the step
> $\varepsilon \mapsto \varepsilon^2$. On the norm-$(+1)$ side it is $\sqrt{\varepsilon_D}$, a
> unit of a quartic field: the halving is geometry with no number theory under it.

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
```

## The quantity, and where it is pinned

- **The population** is Theorem 3.3's (l. 829–830, "all 28 fundamental discriminants D with 5 ≤ D ≤ 204 and
  N(ε_D) = −1"): fundamental D in [5, 204] whose fundamental unit ε_D = (u + v√D)/2 has norm −1.
- **N** is the element of Prop 3.1 / Thm 3.3 (l. 741–747, 783–797): t = u² + 2, t + 2 = v²D = p n² with p
  squarefree, N = Tⁿw_p in the Fricke coset, tr N = n√p.
- **The systole of the floor** Γ0(p)⁺ is pinned from §5.1, l. 1404–1407: "the least |t| > 2 realized by a
  hyperbolic element of a Fuchsian group Γ its systolic trace". "N realizes the systole" is the exact integer
  equality n²p = (least hyperbolic trace)².
- **The two mechanisms** are read from l. 1121–1129: (1) n ≥ 2 while the first rung is already hyperbolic;
  (2) an integer trace of Γ0(p) beats √p. The program classifies (1) as n > n0(p) and (2) as n = n0(p) with an
  integer-coset systole (n0 as in Prop 6.10, (6.22)).
- **Remark 3.14** is checked as two exact identities: on the norm −1 side λ_N = ε_D, i.e. n²p = v²D and
  n²p − 4 = u² ((3.11), (3.18)); on the norm +1 side (t = Tr ε_D, every +1 fundamental D in the same range)
  λ_N² = ε_D (t² − 4 = v²D) and λ_N has degree 4 (neither t + 2 nor t − 2 a square, Prop 3.13's criterion).

## Method (method 2: elements of Γ0(p)⁺ by bounded entries)

The floor's systole is found by **enumerating group elements**, never by a residuosity criterion, a Legendre
symbol or the Chinese remainder theorem. Integer coset: matrices [[a, b], [c, d]] with c = p·k_c (k_c = 1, 2),
|a|, |d| ≤ B = p + 20, b = (ad − 1)/c when integral. Fricke coset: (1/√p)[[pa, b], [pc, pd]] with c = 1, 2,
|a|, |d| ≤ B, b = (pad − 1)/c when integral; its trace is (a + d)√p. Every element found is rebuilt and its
determinant, lower-left divisibility and trace are asserted; the least hyperbolic |trace| over both cosets is the
systole (compared as exact squares: t² against k²p). **Why the box suffices** (argued here, not assumed): every
trace that matters is below 15 > √204 (for p ≥ 5 the first Fricke rung √p ≤ √204 is hyperbolic; for p = 2 the
rung 2√2 is). If Γ0(p) has an element [[a, b], [c, d]] of trace t, then p | c and ad − bc = 1 give p | a(t − a) − 1,
so [[a mod p, ·], [p, t − (a mod p)]] is an element of trace t inside the box (|d| ≤ t + p ≤ B); and the Fricke rung
k√p is realized by (1/√p)[[0, −1], [p, pk]] (a = 0, d = k, c = 1), also inside the box. The program asserts the
minimum it finds is below 15. The fundamental unit is found by increasing v (least v with Dv² ∓ 4 a square; at
that v the smaller u). **Internal cross-check:** the minimum is recomputed in a box twice as wide
(B = 2p + 40, lower-left multiples 1..3) for every D — no disagreement.

## How to run

```
cd <repo>/computations/RA-034/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

Python 3.14.4 at `/opt/homebrew/bin/python3`; standard library, plus mpmath 1.3.0 / numpy 2.4.6 where the
program imports them. No input, no network, no randomness. **Measured:** the run pinned in `output.txt` (started
Mon Nov 23 10:46:19 UTC 2026) took **2.95 s** wall-clock. Its summary line:

```
RA-034 impl-b: 15 values · 15 reproduce · 0 differ · 0 undetermined
```

## Verdicts

| printed value (l.) | computed | verdict |
|---|---|---|
| 28 fundamental D, 5 ≤ D ≤ 204, N(ε_D) = −1 (1123–1124) | 28 | REPRODUCES |
| N realizes its floor's systole exactly for D ∈ {5, 8, 13, 53} (1124–1125) | {5, 8, 13, 53} | REPRODUCES |
| first failure at D = 17 (1125) | 17 | REPRODUCES |
| D = 17: floor trace 2√17 (1127) | 2√17 (n = 2, p = 17) | REPRODUCES |
| D = 17: √17 is a closed geodesic of Γ0(17)⁺ (1127–1128) | the box's systole is √17 (Fricke, hyperbolic) | REPRODUCES |
| D = 8: n = 2 (1128) | 2 | REPRODUCES |
| D = 8: √2 < 2 elliptic, the order-4 cone point (1128–1129) | (1/√2)[[0, −1], [2, 2]]: M² trace 0, M⁴ = −I | REPRODUCES |
| D = 8: "the second wins" (1129) | floor systole 2√2 | REPRODUCES |
| D = 29: floor trace √29 (1130) | √29 (n = 1) | REPRODUCES |
| √29 ≈ 5.385 (1130) | 5.3845² < 29 < 5.3855² (exact) | REPRODUCES |
| Γ0(29) contains an element of trace 3 (1130–1131) | [[−36, −41], [29, 33]] | REPRODUCES |
| 5 is a quadratic residue mod 29 (1131) | x² ≡ 5 at x = 11, 18 (direct search) | REPRODUCES |
| "two distinct mechanisms account for the failures" (1126) | 24 failures: 21 of kind (1), 3 of kind (2) (D = 29, 85, 173), 0 outside | REPRODUCES |
| Rem 3.14, norm −1 side: eigenvalue on the floor = ε_D | 28 of 28 (exact identities) | REPRODUCES |
| Rem 3.14, norm +1 side: √ε_D, a unit of a quartic field | 34 of 34 +1 discriminants in range | REPRODUCES |

A note, not a difference: 18 of the 21 kind-(1) failures carry kind (2) as well (an integer trace below √p:
D = 37, 41, 61, 73, 89, 97, 101, 104, 109, 113, 137, 145, 149, 157, 181, 185, 193, 197). The print's two mechanisms
are a partition by the first clause, which is how the program counts them; it does not say they are exclusive.

## Reused

Nothing from outside this seat. The unit search and kernel functions are written here; RA-067 impl-b carries
copies of the same three helper functions (`squarefree_kernel`, `is_fundamental`, `fundamental_unit`).

## What a reader should not take from this program

- It does not compute the units by a method independent of RA-023's (both are a search on v); the D list it
  prints is a by-product, not this leg's claim.
- The box completeness argument is a paragraph above, not a machine check; the program asserts only that the
  minimum it found is below 15.
- Remark 3.14's sentences "the doubling downstairs is precisely the step ε ↦ ε²" and "geometry with no number
  theory under it" are read, not computed.
