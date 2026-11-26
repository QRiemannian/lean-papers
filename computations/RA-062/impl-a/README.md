# RA-062 · implementation A (method 1)

**Paper.** *The Root Atlas of the Modular Neighborhood* — served source `Orchestrator/Papers/B1/draft/B1-PUB.md`,
sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf
`qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).
Brief: `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md` (sha256 `e2e79a6b…ffa59e`), seat c2a (family C2, side a).

## The printed claim (quoted exactly from `B1-PUB.md`)

Lines 1938–1972:

    > **Observation 6.4 (the two necklaces).** *On the systolic axis of $\Gamma_0(2)^{+}$ every bead
    > found sits at an exact integer multiple of $\operatorname{Reg}\mathbb Q(\sqrt 2) = \ln(1+\sqrt2)$
    > with $u = \varepsilon_8^{\,k}$, the orders alternating $4$ and $2$:*
    >
    > | $k$ | $s = k\operatorname{Reg}$ | order | $u = \varepsilon_8^{\,k}$ | visible in $\mathrm{PSL}(2,\mathbb Z)$ |
    > |---|---|---|---|---|
    > | $-3$ | $-2.644121$ | $4$ | $-7 + 5\sqrt 2$ | yes |
    > | $-2$ | $-1.762747$ | $2$ | $3 - 2\sqrt 2$ | no |
    > | $-1$ | $-0.881374$ | $4$ | $-1 + \sqrt 2$ | yes |
    > | $0$ | $0.000000$ | $2$ | $1$ | no ($= w_2$) |
    > | $1$ | $0.881374$ | $4$ | $1 + \sqrt 2$ | yes |
    > | $2$ | $1.762747$ | $2$ | $3 + 2\sqrt 2$ | no |
    > | $3$ | $2.644121$ | $4$ | $7 + 5\sqrt 2$ | yes |
    >
    > *Eleven consecutive $k$ were recovered, $-5 \le k \le 5$, with no exceptions, from a search box
    > of $\pm 60$ in the enumerating parameters. On the systolic axis of $\Gamma_0(5)^{+}$ the beads
    > sit at exact integer multiples of $\operatorname{Reg}\mathbb Q(\sqrt 5) = \ln\varphi$ with
    > $u = \varphi^k$, and every order is $2$:*
    >
    > | $k$ | $s = k\operatorname{Reg}$ | order | $u = \varphi^k$ | visible in $\mathrm{PSL}(2,\mathbb Z)$ |
    > |---|---|---|---|---|
    > | $-2$ | $-0.962424$ | $2$ | $(3-\sqrt 5)/2$ | no |
    > | $-1$ | $-0.481212$ | $2$ | $(-1+\sqrt 5)/2$ | yes |
    > | $0$ | $0.000000$ | $2$ | $1$ | no ($= w_5$) |
    > | $1$ | $0.481212$ | $2$ | $(1+\sqrt 5)/2 = \varphi$ | yes |
    > | $2$ | $0.962424$ | $2$ | $(3+\sqrt 5)/2 = \varphi^2$ | no |
    > | $3$ | $1.443635$ | $2$ | $2+\sqrt 5 = \varphi^3$ | yes |
    > | $4$ | $1.924847$ | $2$ | $(7+3\sqrt 5)/2 = \varphi^4$ | no |
    >
    > *Nineteen consecutive $k$ were recovered, $-8 \le k \le 10$, from the same box. Per period of
    > $N^2$ — that is, per $4\operatorname{Reg}$, the length (6.6) of the geodesic on $X(1)$ — there
    > are $4$ beads on each floor, of which $2$ are visible.*
    
    The two ranges are recall bounds on an enumeration, not the extent of the phenomenon; §6.3 removes
    them.

## The quantities, and where they were pinned

From §6.2's own text (l. 1909–1936): N = Tⁿw_p of Prop 3.1 (p = 2, n = 2; p = 5, n = 1); A its axis, the semicircle of
centre n/2 and radius r, r² = n²/4 − 1/p; a **bead** is an elliptic fixed point of Γ₀(p)⁺ on A; **visible** = its
stabiliser meets Γ₀(p); the **order** of a bead = the largest order of an element of Γ₀(p)⁺ fixing it; position
u = (r − (x − e))/y (6.14), s = ln u. "Per period of N²" = per 4·Reg (l. 1968).

**The box.** "A search box of ±60 in the enumerating parameters" does not say which parameters. Pinned here as **box P1**:
the integer parameters (a, c) ∈ [−60, 60]² of the two forms [[a, b], [pc, d]] (even coset) and (1/√p)[[pa, b], [pc,
pd]] (Fricke coset), b determined by the determinant. Under P1 the p = 2 range comes out exactly −5 … 5 (11) and the
p = 5 range −8 … 9 (18, printed −8 … 10, 19). A four-parameter reading (|a|, |b|, |c|, |d| ≤ 60) was tried in scratch
and gives −3 … 5 and −7 … 9. The two "recovered range" sentences are therefore NOT DETERMINED — they are recall bounds of
an undefined box (the paper says so itself, l. 1971) — and P1's results are shown beside them.

## Method (method 1: orbit search for beads on the axis)

Every elliptic element of Γ₀(p)⁺ in P1 (even coset: trace 0 and ±1; Fricke coset: trace k√p with |k|√p < 2 — so 0,
±√2 at p = 2, and 0 at p = 5) is listed with its order and its fixed point (x, y), where x and y² are rational. A
point is on A iff (x − e)² + y² = r² — an exact rational identity. u is computed exactly in ℚ(√p) and matched exactly
against ε^k (|k| ≤ 200), ε = 1 + √2 or φ. For the k = 0 bead the program lists its fixing elements and tests whether
w_p is one of them and whether w_p's fixed point i/√p lies on A.

**Internal cross-checks (named):** (i) s = ln u from the exact u against k·Reg (40 digits; max deviation 4·10⁻³⁸);
(ii) each bead's fixed point re-derived as a complex number from one of its matrices and its on-axis residual printed
(≤ 2·10⁻⁴¹); (iii) at p = 2 every order-4 element is squared and the square checked to be an even-coset involution fixing
the same point — visibility independent of the box (it is what shows the k = −5 bead visible, whose even-coset
involution [[99, −169], [58, −99]] lies outside P1).

**Decimal rule.** A printed decimal ending in "…" is taken to agree when the computed value, truncated **or** rounded
half-up to the printed number of decimals, gives the printed digits; the output names which reading matched. The paper
uses both conventions — (5.25) prints √5 = 2.236067977500… (rounded), (11.10)'s sentence prints 0.402359478108525093…
(truncated; rounded would end …094). (Here the 6-decimal s cells match by rounding where the two readings differ.)

## Differences from the print

- **l. 1947, k = 0 cell "no (= w₂)"** and **l. 1961, k = 0 cell "no (= w₅)"**: the visibility "no" reproduces; the
  identification does not. The k = 0 bead (the top of A, u = 1) is fixed by (1/√2)[[−2, 3], [−2, 2]] = −Tw₂T⁻¹ at
  p = 2 and by (1/√5)[[−5, 3], [−10, 5]] at p = 5, neither of which is w_p, and w_p's own fixed point i/√p is not on A.
  This is correction candidate **RC-03** (CANDIDATES-root-atlas-2026-11-23, "CONFIRMED IN PART"), which this program
  reproduces on both floors.

## Reuse

`orbit.py` (sha256 `8b8a7feb06febef40499a332553a2b6bc1740ca336f1044bd805daeaed3c7776`) and `geo.py` (sha256 `365a7265e3845c3e1ec7b2ea27d067890f2ab297525dd23237b7784f80c12aa3`) are the programs this leg's side a may read;
both were read whole. Both work in G(5) (Hecke) coordinates on the golden axis; §6.2 says its computations "run in
Γ₀(p)⁺ coordinates on both floors and use no Hecke coordinates" (l. 1933–1935), so neither applies and neither is
reused. `compute.py` is written fresh.

## What a reader should not take from this program

- The ranges are box ranges; the every-k statement is Theorem 6.8's (another leg).
- "Visible: no" for even k is "no even-coset element of the box fixes it" — box-bounded; the theorem-level statement is
  Theorem 6.5's.

## Addendum, 2026-11-23: the definitions from the lab's record

This section was added at the orchestrator's addendum `atlas-lean/computations/ADDENDUM-c2-pinned-definitions.md`
(sha256 `fe6f698f33275791…`, checked). The definition below was found in the lab's record by a lookup seat and
**pinned by the orchestrator after the fact; it is not on the page.** It is given in words, and this seat built it with
its own code; neither the lookup file nor the drafting-time programs were opened. The first return's text above is
kept as what it was. The pinned run, the verdict table and the summary line below are the latest addendum's.

**D2, the box:** one bounded parameter per coset, each in [−60, 60]. For Γ₀(p) it is the upper-left entry α (trace 0 or
±1). For the Fricke coset it is a in (1/√p)((pa, b), (pc, pd)). b runs over every divisor the determinant allows, and c
is then fixed by the determinant (b and c are unbounded). D2 is now the primary scan for every cell. The first return's
box P1 is printed as a context line.

**Computed.**
- **p = 5:** k = −8 … 10, nineteen consecutive. REPRODUCES.
- **p = 2:** k = −5 … 7, **thirteen** consecutive. **DIFFERS** (printed eleven, −5 … 5; computed thirteen, −5 … 7).
  The two extra beads are genuine. Inside D2 they come from:
  - k = 6: the Fricke involutions (1/√2)(∓58, ±17, ∓198, ±58), parameter a = ∓29.
  - k = 7: the order-4 Fricke elements (1/√2)(−100, 29, −338, 98) and relatives, a = −50 / −49.
  - Their fixed points lie on A at u = ε⁶ and ε⁷, which is exact.
  - **Checked twice:** (i) the exact on-axis identity and exact u; (ii) re-derived in floating point (determinant 1,
    trace 0 / −√2, fixed-point residual about 10⁻¹⁵, on-axis residual about 10⁻¹⁶).
  - The k = 7 bead is visible through the square (99, −29, 338, −99) ∈ Γ₀(2).
  - Under D2 as worded, the box reaches past k = 5 at p = 2. Taking only positive b recovers the same thirteen. So the
    print's eleven must come from a narrower box than the one stated, or the range was recorded short. No correction
    candidate names this line.
- **Every other cell is unchanged under D2.** The table rows, ε^k, orders, visibility and per-period counts all hold.
  The two k = 0 cells still differ, as RC-03 says.

## Addendum 2, 2026-11-23: the frame the p = 2 search ran in

This section was added at `atlas-lean/computations/ADDENDUM-c2-frame.md` (sha256 `4f58c4554deff16c…`, checked). The frame
was found in the lab's record and **pinned by the orchestrator after the fact; it is not on the page.** At p = 2 the
drafting-time search ran on the axis of (1/√2)((2, 1), (2, 2)) = T⁻¹NT: centre 0, the same radius 1/√2, where the page's
A has centre 1. At p = 5 it ran on the page's own axis. Translation by T preserves the coordinate u of (6.14), so k names
the same bead in both frames. This seat built the frame with its own code (the centre e of the on-axis test and of u is
moved to 0). **Both figures are true, of different boxes.** The box is fixed in matrix entries, so translating the axis
moves the window of k it reaches. The verdict table and summary line below are this addendum's.

**Beads at p = 2, box D2, by k:**
- page frame (centre 1): −5 … 7 (13).
- program frame (centre 0): −5 … 5 (11).

The longest consecutive run in the program frame is **−5 … 5, eleven: REPRODUCES** the printed "eleven, −5 ≤ k ≤ 5".
On the common k (−5 … 5) the two frames agree on every order and on box-free visibility (visible iff k is odd). The
box-limited visibility flag differs only at k = −5: in the page frame its even-coset involution (99, −169, 58, −99) lies
outside |α| ≤ 60, while in the program frame one with α = −41 lies inside. p = 5 is unchanged (−8 … 10, nineteen; the
frame there is the page's own).

## How to run

```
cd <repo>/computations/RA-062/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

No input, no network. Python 3.14.4; mpmath 1.3.0 where imported; standard library otherwise.
Pinned run: `output.txt` (first line `Mon Nov 23 11:00:51 UTC 2026`); **measured wall-clock 0.08 s**.

## Verdict per printed value (from `output.txt`)

| printed value | printed | computed | verdict |
|---|---|---|---|
| p=2 k=-3 s | -2.644121 | -2.644120761 (rounding) | REPRODUCES |
| p=2 k=-3 order | 4 | 4 | REPRODUCES |
| p=2 k=-3 u | -7 + 5*sqrt2 | -7 + 5*sqrt2 | REPRODUCES |
| p=2 k=-3 visible | yes | yes | REPRODUCES |
| p=2 k=-2 s | -1.762747 | -1.762747174 (both) | REPRODUCES |
| p=2 k=-2 order | 2 | 2 | REPRODUCES |
| p=2 k=-2 u | 3 - 2*sqrt2 | 3 - 2*sqrt2 | REPRODUCES |
| p=2 k=-2 visible | no | no | REPRODUCES |
| p=2 k=-1 s | -0.881374 | -0.881373587 (rounding) | REPRODUCES |
| p=2 k=-1 order | 4 | 4 | REPRODUCES |
| p=2 k=-1 u | -1 + 1*sqrt2 | -1 + 1*sqrt2 | REPRODUCES |
| p=2 k=-1 visible | yes | yes | REPRODUCES |
| p=2 k= 0 s | 0.000000 | 0.0 (both) | REPRODUCES |
| p=2 k= 0 order | 2 | 2 | REPRODUCES |
| p=2 k= 0 u | 1 | 1 | REPRODUCES |
| p=2 k= 0 visible | no | no | REPRODUCES |
| p=2 k= 0 the stabiliser is w_2 | (= w_2) | (1/sqrt 2)(-2, 3, -2, 2), not w_2; w_2's fixed point i/sqrt 2 is not on A [RC-03] | DIFFERS (printed (= w_2), computed (1/sqrt 2)(-2, 3, -2, 2), not w_2; w_2's fixed point i/sqrt 2 is not on A [RC-03]) |
| p=2 k= 1 s | 0.881374 | 0.881373587 (rounding) | REPRODUCES |
| p=2 k= 1 order | 4 | 4 | REPRODUCES |
| p=2 k= 1 u | 1 + 1*sqrt2 | 1 + 1*sqrt2 | REPRODUCES |
| p=2 k= 1 visible | yes | yes | REPRODUCES |
| p=2 k= 2 s | 1.762747 | 1.762747174 (both) | REPRODUCES |
| p=2 k= 2 order | 2 | 2 | REPRODUCES |
| p=2 k= 2 u | 3 + 2*sqrt2 | 3 + 2*sqrt2 | REPRODUCES |
| p=2 k= 2 visible | no | no | REPRODUCES |
| p=2 k= 3 s | 2.644121 | 2.644120761 (rounding) | REPRODUCES |
| p=2 k= 3 order | 4 | 4 | REPRODUCES |
| p=2 k= 3 u | 7 + 5*sqrt2 | 7 + 5*sqrt2 | REPRODUCES |
| p=2 k= 3 visible | yes | yes | REPRODUCES |
| p=2 every bead found at k Reg with u = eps^k | yes | 13 beads, 0 off the ladder | REPRODUCES |
| p=2 orders alternate 4 and 2 | yes | 4 at odd k, 2 at even k | REPRODUCES |
| p=2 eleven consecutive k, -5..5, box +-60 (D2, program frame) | 11, -5..5 | 11, -5..5 (page frame: 13, -5..7) | REPRODUCES |
| p=2 beads per period 4 Reg | 4 | 4 | REPRODUCES |
| p=2 of which visible | 2 | 2 | REPRODUCES |
| p=5 k=-2 s | -0.962424 | -0.9624236501 (rounding) | REPRODUCES |
| p=5 k=-2 order | 2 | 2 | REPRODUCES |
| p=5 k=-2 u | 3/2 - 1/2*sqrt5 | 3/2 - 1/2*sqrt5 | REPRODUCES |
| p=5 k=-2 visible | no | no | REPRODUCES |
| p=5 k=-1 s | -0.481212 | -0.4812118251 (rounding) | REPRODUCES |
| p=5 k=-1 order | 2 | 2 | REPRODUCES |
| p=5 k=-1 u | -1/2 + 1/2*sqrt5 | -1/2 + 1/2*sqrt5 | REPRODUCES |
| p=5 k=-1 visible | yes | yes | REPRODUCES |
| p=5 k= 0 s | 0.000000 | 0.0 (both) | REPRODUCES |
| p=5 k= 0 order | 2 | 2 | REPRODUCES |
| p=5 k= 0 u | 1 | 1 | REPRODUCES |
| p=5 k= 0 visible | no | no | REPRODUCES |
| p=5 k= 0 the stabiliser is w_5 | (= w_5) | (1/sqrt 5)(-5, 3, -10, 5), not w_5; w_5's fixed point i/sqrt 5 is not on A [RC-03] | DIFFERS (printed (= w_5), computed (1/sqrt 5)(-5, 3, -10, 5), not w_5; w_5's fixed point i/sqrt 5 is not on A [RC-03]) |
| p=5 k= 1 s | 0.481212 | 0.4812118251 (rounding) | REPRODUCES |
| p=5 k= 1 order | 2 | 2 | REPRODUCES |
| p=5 k= 1 u | 1/2 + 1/2*sqrt5 | 1/2 + 1/2*sqrt5 | REPRODUCES |
| p=5 k= 1 visible | yes | yes | REPRODUCES |
| p=5 k= 2 s | 0.962424 | 0.9624236501 (rounding) | REPRODUCES |
| p=5 k= 2 order | 2 | 2 | REPRODUCES |
| p=5 k= 2 u | 3/2 + 1/2*sqrt5 | 3/2 + 1/2*sqrt5 | REPRODUCES |
| p=5 k= 2 visible | no | no | REPRODUCES |
| p=5 k= 3 s | 1.443635 | 1.443635475 (both) | REPRODUCES |
| p=5 k= 3 order | 2 | 2 | REPRODUCES |
| p=5 k= 3 u | 2 + 1*sqrt5 | 2 + 1*sqrt5 | REPRODUCES |
| p=5 k= 3 visible | yes | yes | REPRODUCES |
| p=5 k= 4 s | 1.924847 | 1.9248473 (both) | REPRODUCES |
| p=5 k= 4 order | 2 | 2 | REPRODUCES |
| p=5 k= 4 u | 7/2 + 3/2*sqrt5 | 7/2 + 3/2*sqrt5 | REPRODUCES |
| p=5 k= 4 visible | no | no | REPRODUCES |
| p=5 every bead found at k Reg with u = eps^k | yes | 19 beads, 0 off the ladder | REPRODUCES |
| p=5 every order is 2 | yes | [2] | REPRODUCES |
| p=5 nineteen consecutive k, -8..10, same box (D2) | 19, -8..10 | 19, -8..10 under D2 | REPRODUCES |
| p=5 beads per period 4 Reg | 4 | 4 | REPRODUCES |
| p=5 of which visible | 2 | 2 | REPRODUCES |

**Summary line:** `RA-062 impl-a: 68 values · 66 reproduce · 2 differ · 0 undetermined`
