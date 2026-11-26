# RA-064 · implementation B — Remark 6.6 and Proposition 6.7: the order pattern, the pivots

**Paper.** *The Root Atlas of the Modular Neighborhood.* Source of truth `Orchestrator/Papers/B1/draft/B1-PUB.md`,
sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`. Both digests checked (2026-11-23, 10:22Z) before this program was written. Every line number is a
`B1-PUB.md` line.

**Seat.** c2b — family C2, side b, method 2 of `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md`
(sha256 `e2e79a6b546d2ba9ea93f13ca137010fc9e2c5b176aaf16ce5cc0d4622ffa59e`). Written fresh; no existing program read (see "Reused").

## The printed claim (quoted exactly, l. 1995–2038)

```
> **Remark 6.6 (the order pattern differs; the visibility pattern does not).** The two necklaces
> agree on everything the modular group can measure and disagree on everything else:
>
> | | $\Gamma_0(2)^{+}$, disc $8$ | $\Gamma_0(5)^{+}$, disc $5$ |
> |---|---|---|
> | bead spacing | $\operatorname{Reg}\mathbb Q(\sqrt 2) = \ln(1+\sqrt 2)$ | $\operatorname{Reg}\mathbb Q(\sqrt 5) = \ln\varphi$ |
> | bead positions | $k\operatorname{Reg}$, $u = \varepsilon_8^{\,k}$ | $k\operatorname{Reg}$, $u = \varphi^k$ |
> | odd $k$ | order $4$; stabiliser meets $\Gamma_0(2)$ | order $2$; stabiliser in $\Gamma_0(5)$ |
> | even $k$ | order $2$; stabiliser wholly in the Fricke coset | order $2$; stabiliser wholly in the Fricke coset |
> | order pattern | alternating $4/2$ | uniform $2$ |
> | visibility pattern | alternating | alternating |
> | beads per $X(1)$ period $4\operatorname{Reg}$ | $4$ | $4$ |
> | pivots seen from $X(1)$ | $2$ | $2$ |
>
> At disc $8$ the visible bead is an order-$4$ point which $\mathrm{PSL}(2,\mathbb Z)$ reaches only
> through its square, an order-$2$ element of $\Gamma_0(2)$; at disc $5$ it is an order-$2$ point
> outright. Either way what $\mathrm{PSL}(2,\mathbb Z)$ sees is an order-$2$ pivot, which is why a
> view from $X(1)$ alone cannot separate the two discs at the pivot layer. The order itself is set
> by the first Fricke rung and hence by the single inequality of §4: the odd coset of
> $\Gamma_0(2)^{+}$ contains the trace $\sqrt 2 = 2\cos(\pi/4) < 2$, an order-$4$ element, while
> the smallest nonzero odd-coset trace of $\Gamma_0(5)^{+}$ is $\sqrt 5 > 2$ and already
> hyperbolic, so its only elliptic odd-coset trace is $0$ — order $2$.

> **Proposition 6.7 (the pivots, counted without the beads).** *Enumerating instead the
> involutions of $\mathrm{PSL}(2,\mathbb Z)$ whose fixed point lies on the axis returns, with the
> last column counting per period $4\operatorname{Reg}$ of the geodesic on $X(1)$,*
>
> | disc | pivots on the axis ($k$) | spacing | per period |
> |---|---|---|---|
> | $8$ | $-5,-3,-1,1,3,5$ | $2$ | $2$ |
> | $5$ | $-7,-5,-3,-1,1,3,5,7,9$ | $2$ | $2$ |
>
> *— two pivots per period on both floors, and the pivots are precisely the odd-$k$ beads.*

*Verification.* The computation shares no step with the bead analysis; the two agree [App. A]. The
disc-$8$ pivots come out at the coordinates $u = \pm 1 + \sqrt 2$, $\pm 7 + 5\sqrt 2$,
$\pm 41 + 29\sqrt 2$. On the $t = 6$ axis the same passages had been computed from the other side
and by a different route: a point $(a+i)/c$ of the orbit of $i$ lies on that axis exactly when
$(a-c)^2 - 2c^2 = -1$, and a sweep over $c \le 10^5$ returns
$(a,c) = (0,1), (2,1), (-2,5), (12,5), (-12,29), (70,29), \ldots$, i.e. the coefficient pairs
$(|a-c|,c) = (1,1), (7,5), (41,29)$ — the first three solutions of the negative Pell equation of
discriminant $8$. The same three pairs, in the same order, from two computations that share no
step [App. A]. Two pivots per period is also the general statement of §7, obtained there from the
structure of the inverting involutions rather than from an enumeration.
```

## The quantity, and where it is pinned

- A, u, bead, order, visible as in RA-062 (§6.2, l. 1916–1929). A **pivot** is "a point of A fixed by an involution
  of PSL(2, ℤ)" (l. 1923–1924). "Per period" is per 4 Reg, the period of N² (Prop 6.7's own caption), i.e. four
  consecutive k.
- **The "t = 6 axis"** of the Verification (l. 2028–2033) is pinned from the Verification's own points: (a + i)/c
  with (a, c) = (0, 1), (2, 1) lie on |z − 1| = √2, the axis of the trace-6 matrix [[5, 2], [2, 1]] (fixed-point form
  (2, −4, −2)). The program finds h = [[−2, −1], [−1, −1]] ∈ SL(2, ℤ) with h[[5, 2], [2, 1]]h⁻¹ = N² = [[7, −2], [4, −1]]
  (D = 8), so this axis carries the class of the floor element's square — the "other side" the print means.

## Method (method 2: the closed form of the Pell pairs)

Every solution set is **generated in closed form from powers of the fundamental unit**, never searched in a box:
- PSL(2, ℤ) involutions [[α, β], [γ, −α]] whose fixed point (α + i)/γ lies on A: at p = 2 the on-axis condition is
  2(α − γ)² + 2 = γ², so γ = 2m and X² − 2m² = −1 (X = α − γ), X + m√2 = ±ε^(2j+1); at p = 5 it forces γ = 5m and
  Y² − 5m² = −4 (Y = 2α − γ), (Y + m√5)/2 = ±φ^(2j+1).
- Fricke-coset involutions on A (Leg 3's odd-coset rows): c + a√2 = ±ε^(2j) at p = 2; at p = 5,
  c² − 5ac + 5a² = N((c − 2a) − aφ), so (c − 2a) − aφ = ±φ^(±(2j+1)).
- The Verification's pairs: (a − c) + c√2 = ±ε^(2j+1).
Each generated parameter set is turned into its involution, shown to fix its point exactly, and its u is identified
exactly as ε^k. Remark 6.6's order and visibility columns come from the exact stabiliser of each bead u = ε^k,
k = −8..10 (the same routine as RA-062 impl-b), which is independent of the closed forms — the two agree that the
pivots are exactly the odd-k beads. Each Verification pair is also placed in the orbit of i by an explicit
g ∈ SL(2, ℤ) with g(i) = (a + i)/c.

## How to run

```
cd <repo>/computations/RA-064/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

Python 3.14.4 at `/opt/homebrew/bin/python3`; standard library, plus mpmath 1.3.0 / numpy 2.4.6 where the
program imports them. No input, no network, no randomness. **Measured:** the run pinned in `output.txt` (started
Mon Nov 23 10:46:34 UTC 2026) took **0.65 s** wall-clock. Its summary line:

```
RA-064 impl-b: 31 values · 31 reproduce · 0 differ · 0 undetermined
```

## Verdicts

| printed (l.) | computed | verdict |
|---|---|---|
| Prop 6.7, disc 8: pivots k = −5, −3, −1, 1, 3, 5 | closed form: every odd k; in the printed window exactly these | REPRODUCES |
| disc 8: spacing 2, per period 2 | 2, 2 | REPRODUCES (2) |
| disc 5: pivots k = −7, …, 9 (odd) | every odd k; in the window exactly these | REPRODUCES |
| disc 5: spacing 2, per period 2 | 2, 2 | REPRODUCES (2) |
| "the pivots are precisely the odd-k beads" (both) | yes; no pivot is a Fricke-coset point | REPRODUCES (2) |
| disc-8 pivot coordinates u = ±1 + √2, ±7 + 5√2, ±41 + 29√2 | ε^(±1), ε^(±3), ε^(±5) | REPRODUCES |
| (a, c) = (0,1), (2,1), (−2,5), (12,5), (−12,29), (70,29), … | the first six of 14 closed-form pairs with c ≤ 10⁵, in this order | REPRODUCES |
| (|a − c|, c) = (1,1), (7,5), (41,29) | as printed | REPRODUCES |
| … the first three solutions of the negative Pell equation of disc 8 | ε, ε³, ε⁵ = (1,1), (7,5), (41,29) | REPRODUCES |
| "the same three pairs … from two computations" | the floor-side pivots u = m√2 − X give the same three pairs | REPRODUCES |
| Rem 6.6: bead spacing Reg (both floors) | u_(k+1)/u_k = ε exactly | REPRODUCES (2) |
| odd k: order 4, stabiliser meets Γ0(2) / order 2, stabiliser in Γ0(5) | as printed, k = −8..10 | REPRODUCES (2) |
| even k: order 2, stabiliser wholly in the Fricke coset (both) | as printed | REPRODUCES (2) |
| order pattern alternating 4/2 / uniform 2 | as printed | REPRODUCES (2) |
| visibility pattern alternating (both) | as printed | REPRODUCES (2) |
| beads per X(1) period 4 Reg: 4 (both) | 4 | REPRODUCES (2) |
| pivots seen from X(1): 2 (both) | 2 | REPRODUCES (2) |
| disc 8: PSL(2, ℤ) reaches the order-4 point only through its square | the stabiliser's only PSL(2, ℤ) element is one involution | REPRODUCES |
| Γ0(2)⁺'s odd coset contains √2, an order-4 element | (1/√2)[[0, −1], [2, 2]], its square has trace 0 | REPRODUCES |
| smallest non-zero odd-coset trace of Γ0(5)⁺ is √5 > 2 | realized by (1/√5)[[0, −1], [5, 5]] | REPRODUCES |
| its only elliptic odd-coset trace is 0 | k√5 with 5k² < 4: k = 0 only | REPRODUCES |

## Reused

The exact `Q` class, `perfect_square_fr`, `fixes` and `stabiliser` are copied from this seat's RA-062 impl-b
`compute.py`. Nothing from outside the seat.

## What a reader should not take from this program

- Prop 6.7's lists are windows; the closed forms give every odd k, and the program compares inside the printed
  windows. It does not reproduce the paper's own enumeration or its bound.
- The sweep "over c ≤ 10⁵" is reproduced as the closed-form list up to that bound (14 pairs); no box sweep is run.
