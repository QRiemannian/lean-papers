# RA-064 · implementation A (method 1)

**Paper.** *The Root Atlas of the Modular Neighborhood* — served source `Orchestrator/Papers/B1/draft/B1-PUB.md`,
sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf
`qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).
Brief: `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md` (sha256 `e2e79a6b…ffa59e`), seat c2a (family C2, side a).

## The printed claim (quoted exactly from `B1-PUB.md`)

Lines 1995–2038:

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

## The quantities, and where they were pinned

As RA-062, from §6.2 (l. 1909–1936): A, bead, order, visible, u, and **pivot** = a point of A fixed by an involution of
PSL(2, ℤ) (l. 1919–1920). Disc 8 = the floor p = 2 (N = T²w₂), disc 5 = p = 5 (N = Tw₅). "Per period" = per 4·Reg, the
length of the geodesic on X(1) (Rem 6.6's row label; checked: 2 arccosh 3 = 4 ln(1+√2), 2 arccosh(3/2) = 4 ln φ).
Box P1 for beads as in RA-062. **Pivot boxes** — the print gives none: P2 = |a| ≤ 60, 1 ≤ c ≤ 60 for the involution
[[a, b], [c, −a]] (b determined), and a wide W = |a| ≤ 1500, 1 ≤ c ≤ 1500. A printed pivot list is read two ways:
"every listed k is a pivot" (box-free; checked in W) and "the scan returns exactly this list" (box-dependent: NOT
DETERMINED, with P2 = {−3 … 5} / {−5 … 5} and W = {−7 … 7} / {−13 … 13} (odd) shown).

## Method (method 1: pivot and order patterns by scan)

Beads: the P1 scan of RA-062 (exact). Pivots: every involution [[a, b], [c, −a]] of PSL(2, ℤ) in the box, fixed point
(a + i)/c, on A iff (a/c − e)² + 1/c² = r² (exact), u exact in ℚ(√p), k by exact match with ε^k. The table's rows are
read off the two scans; "stabiliser wholly in the Fricke coset" for even k is "no even-coset element of P1 fixes it".

**Internal cross-checks (named):** (i) every pivot point is matched exactly (x, y²) to the bead of the same k; (ii) at
disc 8 every order-4 element is squared and the square checked to be an even-coset involution fixing the same point,
and that square is the pivot involution there (up to sign) — the check behind "PSL(2, ℤ) reaches the order-4 point only
through its square, an order-2 element of Γ₀(2)".

## Reuse

`geo.py` (sha256 `365a7265e3845c3e1ec7b2ea27d067890f2ab297525dd23237b7784f80c12aa3`) is the program this leg's side a may read; read whole. It works on the golden axis of
G(5) in Hecke coordinates, which §6.2 excludes (l. 1933–1935); not reused. `compute.py` is written fresh.

## What a reader should not take from this program

- Pivot and bead ranges are box ranges; "two pivots per period" and "precisely the odd-k beads" are checked on the
  overlap of the scanned windows (k ∈ [−5, 5] and [−8, 9]), not for every k (§7's general statement is another leg).
- The Verification's other route (the Pell condition (a − c)² − 2c² = −1 on a conjugate axis, l. 2029–2036) is side b's
  method and is not run here.
- No difference from the print; RC-03 concerns Obs 6.4 and Thm 6.8, not these lines.

## Addendum, 2026-11-23: the definitions from the lab's record

This section was added at the orchestrator's addendum `atlas-lean/computations/ADDENDUM-c2-pinned-definitions.md`
(sha256 `fe6f698f33275791…`, checked). The definition below was found in the lab's record by a lookup seat and
**pinned by the orchestrator after the fact; it is not on the page.** It is given in words, and this seat built it with
its own code; neither the lookup file nor the drafting-time programs were opened. The first return's text above is
kept as what it was. The pinned run, the verdict table and the summary line below are the latest addendum's.

**D2, Prop 6.7's scan:** involutions ((a, b), (c, −a)) of PSL(2, ℤ) with |a| ≤ 80; b and c unbounded (c runs over the
positive divisors of 1 + a², fixed point (a + i)/c).

**Computed.**
- **Disc 5:** k = −7, −5, …, 9. REPRODUCES.
- **Disc 8:** k = −3, −1, 1, 3, 5. **DIFFERS** (printed −5, −3, −1, 1, 3, 5; computed −3 … 5).
  - The k = −5 pivot (u = −41 + 29√2, which the print's own Verification lists) is fixed by (99, −169, 58, −99). Its
    a = 99 is outside |a| ≤ 80. In PSL the same element is (−99, 169, −58, 99), so |a| = 99 under either sign.
  - **Checked twice:** that involution is found by the wide box W, and its point equals the k = −5 bead's exactly.
  - So under D2 as worded, the scan cannot return k = −5 at disc 8. The print's list must come from a scan that is not
    the one stated. No correction candidate names this line.
- **Every other cell is unchanged.**

## Addendum 2, 2026-11-23: the frame the p = 2 search ran in

This section was added at `atlas-lean/computations/ADDENDUM-c2-frame.md` (sha256 `4f58c4554deff16c…`, checked). The frame
was found in the lab's record and **pinned by the orchestrator after the fact; it is not on the page.** At p = 2 the
drafting-time search ran on the axis of (1/√2)((2, 1), (2, 2)) = T⁻¹NT: centre 0, the same radius 1/√2, where the page's
A has centre 1. At p = 5 it ran on the page's own axis. Translation by T preserves the coordinate u of (6.14), so k names
the same bead in both frames. This seat built the frame with its own code (the centre e of the on-axis test and of u is
moved to 0). **Both figures are true, of different boxes.** The box is fixed in matrix entries, so translating the axis
moves the window of k it reaches. The verdict table and summary line below are this addendum's.

**Disc-8 pivots, the scan with |a| ≤ 80, by k:**
- page frame (centre 1): −3, −1, 1, 3, 5.
- program frame (centre 0): **−5, −3, −1, 1, 3, 5. REPRODUCES** the printed list.

The program-frame involutions are (41, −29, 58, −41), (7, −5, 10, −7), (1, −1, 2, −1), (−1, −1, 2, 1), (−7, −5, 10, 7)
and (−41, −29, 58, 41). Each is the T⁻¹-conjugate of a page-frame involution of the same k (for example k = −5: page
(99, −169, 58, −99), program (41, −29, 58, −41)). The pivots are the same; only the window of the |a| bound moves. Disc 5
is unchanged (−7 … 9, odd k; the page's own frame).

## How to run

```
cd <repo>/computations/RA-064/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

No input, no network. Python 3.14.4; mpmath 1.3.0 where imported; standard library otherwise.
Pinned run: `output.txt` (first line `Mon Nov 23 11:00:35 UTC 2026`); **measured wall-clock 0.32 s**.

## Verdict per printed value (from `output.txt`)

| printed value | printed | computed | verdict |
|---|---|---|---|
| 6.6 disc 8 bead spacing Reg = ln(1+sqrt2) | Reg Q(sqrt2) | u_{k+1}/u_k = 1 + sqrt2 exactly | REPRODUCES |
| 6.6 disc 5 bead spacing Reg = ln phi | Reg Q(sqrt5) | u_{k+1}/u_k = phi exactly | REPRODUCES |
| 6.6 disc 8 positions k Reg, u = eps_8^k | eps_8^k | 11 beads, all eps^k | REPRODUCES |
| 6.6 disc 5 positions k Reg, u = phi^k | phi^k | 18 beads, all phi^k | REPRODUCES |
| 6.6 disc 8 odd k: order 4 | 4 | [4] | REPRODUCES |
| 6.6 disc 8 odd k: stabiliser meets Gamma_0(2) | yes | all | REPRODUCES |
| 6.6 disc 5 odd k: order 2 | 2 | [2] | REPRODUCES |
| 6.6 disc 5 odd k: stabiliser in Gamma_0(5) | yes | all | REPRODUCES |
| 6.6 disc 8 even k: order 2 | 2 | [2] | REPRODUCES |
| 6.6 disc 8 even k: stabiliser wholly Fricke (box) | yes | no even-coset fixer in P1 | REPRODUCES |
| 6.6 disc 5 even k: order 2 | 2 | [2] | REPRODUCES |
| 6.6 disc 5 even k: stabiliser wholly Fricke (box) | yes | no even-coset fixer in P1 | REPRODUCES |
| 6.6 disc 8 order pattern alternating 4/2 | alternating | 4/2 by parity of k | REPRODUCES |
| 6.6 disc 5 order pattern uniform 2 | uniform 2 | all 2 | REPRODUCES |
| 6.6 disc 8 visibility alternating | alternating | visible iff k odd | REPRODUCES |
| 6.6 disc 5 visibility alternating | alternating | visible iff k odd | REPRODUCES |
| 6.6 disc 8 beads per X(1) period 4 Reg | 4 | 4 | REPRODUCES |
| 6.6 disc 5 beads per X(1) period 4 Reg | 4 | 4 | REPRODUCES |
| 6.6 disc 8 pivots seen from X(1) per period | 2 | 2 | REPRODUCES |
| 6.6 disc 5 pivots seen from X(1) per period | 2 | 2 | REPRODUCES |
| 6.6 disc 8: PSL2Z reaches the order-4 bead only via its square, an order-2 element of Gamma_0(2) | yes | pivot involution = (order-4 element)^2, lower-left even | REPRODUCES |
| 6.6 disc 5: an order-2 point outright (involution in Gamma_0(5)) | yes | pivot involutions have 5 \| c | REPRODUCES |
| 6.6 odd coset of Gamma_0(2)^+ has trace sqrt2 = 2cos(pi/4) < 2, order 4 | yes | (1/sqrt2)(0,1,-2,2), M^4 = -I | REPRODUCES |
| 6.6 smallest nonzero odd-coset trace of Gamma_0(5)^+ is sqrt5 > 2 | yes | (1/sqrt5)(0,1,-5,5): det 1, trace sqrt5 | REPRODUCES |
| 6.6 its only elliptic odd-coset trace is 0 | yes | k sqrt5 elliptic iff k = 0 | REPRODUCES |
| 6.7 disc 8: each listed k is a pivot | [-5, -3, -1, 1, 3, 5] | all in W | REPRODUCES |
| 6.7 disc 8: the scan returns exactly this list (\|a\| <= 80, program frame) | [-5, -3, -1, 1, 3, 5] | [-5, -3, -1, 1, 3, 5] (page frame: [-3, -1, 1, 3, 5]) | REPRODUCES |
| 6.7 disc 8: spacing 2 | 2 | consecutive odd k | REPRODUCES |
| 6.7 disc 8: per period | 2 | 2 | REPRODUCES |
| 6.7 disc 5: each listed k is a pivot | [-7, -5, -3, -1, 1, 3, 5, 7, 9] | all in W | REPRODUCES |
| 6.7 disc 5: the scan returns exactly this list (D2, \|a\| <= 80) | [-7, -5, -3, -1, 1, 3, 5, 7, 9] | [-7, -5, -3, -1, 1, 3, 5, 7, 9] under D2 | REPRODUCES |
| 6.7 disc 5: spacing 2 | 2 | consecutive odd k | REPRODUCES |
| 6.7 disc 5: per period | 2 | 2 | REPRODUCES |
| 6.7 disc 8: the pivots are precisely the odd-k beads | yes | on k in [-5, 5] | REPRODUCES |
| 6.7 disc 5: the pivots are precisely the odd-k beads | yes | on k in [-8, 9] | REPRODUCES |
| 6.7 Verif. disc 8 pivot at u = 1 + 1*sqrt2 | 1 + 1*sqrt2 | k = 1, (1, -1, 2, -1) | REPRODUCES |
| 6.7 Verif. disc 8 pivot at u = -1 + 1*sqrt2 | -1 + 1*sqrt2 | k = -1, (3, -5, 2, -3) | REPRODUCES |
| 6.7 Verif. disc 8 pivot at u = 7 + 5*sqrt2 | 7 + 5*sqrt2 | k = 3, (3, -1, 10, -3) | REPRODUCES |
| 6.7 Verif. disc 8 pivot at u = -7 + 5*sqrt2 | -7 + 5*sqrt2 | k = -3, (17, -29, 10, -17) | REPRODUCES |
| 6.7 Verif. disc 8 pivot at u = 41 + 29*sqrt2 | 41 + 29*sqrt2 | k = 5, (17, -5, 58, -17) | REPRODUCES |
| 6.7 Verif. disc 8 pivot at u = -41 + 29*sqrt2 | -41 + 29*sqrt2 | k = -5, (99, -169, 58, -99) | REPRODUCES |

**Summary line:** `RA-064 impl-a: 41 values · 41 reproduce · 0 differ · 0 undetermined`
