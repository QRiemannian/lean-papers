# RA-062 · implementation B — Observation 6.4: the two necklaces

**Paper.** *The Root Atlas of the Modular Neighborhood.* Source of truth `Orchestrator/Papers/B1/draft/B1-PUB.md`,
sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`. Both digests checked (2026-11-23, 10:22Z) before this program was written. Every line number is a
`B1-PUB.md` line.

**Seat.** c2b — family C2, side b, method 2 of `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md`
(sha256 `e2e79a6b546d2ba9ea93f13ca137010fc9e2c5b176aaf16ce5cc0d4622ffa59e`). Written fresh; no existing program read (see "Reused").

## The printed claim (quoted exactly, l. 1938–1972)

```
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
```

## The quantity, and where it is pinned

- **The axis A** is the axis of the floor element N = Tⁿw_p (Prop 3.1; §6.2, l. 1916–1917): at p = 2 (D = 8,
  n = 2) the semicircle of centre 1, radius 1/√2; at p = 5 (D = 5, n = 1) centre 1/2, radius 1/(2√5) (both
  re-derived from N's fixed points in the program).
- **The coordinate** u(z) = (r − (x − e))/y and s = ln u, (6.13)–(6.14), l. 1926–1929.
- **Bead, visible, invisible**, l. 1918–1923: an elliptic fixed point of Γ0(p)⁺ on A; visible when its stabiliser
  in Γ0(p)⁺ meets Γ0(p). **Order** = the order of that stabiliser modulo ±I.
- The k = 0 cells "no (= w₂)", "no (= w₅)" are read as two claims: the bead is invisible, and its stabiliser is
  w_p's (the identification the normalisation sentence l. 1932–1933 makes).

## Method (method 2: the Pell parametrisation of Thm 6.8's legs)

For every k the point u = ε^k is placed on A exactly in ℚ(√p). Its Pell parameters are **read off u** by inverting
the coordinate formulas of Leg 3's table (l. 2085–2090) — e.g. at p = 5, odd coset, u = c/2 + (c/2 − a)√5 gives
c = 2·Re, a = c/2 − (√5-part) — and exactly one coset's parameters come out integral and satisfy that coset's
equation (C² − 5aC + 5a² = −5 or c² − 5ac + 5a² = −1 at p = 5; C² − 2a² = 2 or c² − 2a² = 1 at p = 2, where
Leg 3's a is the matrix entry shifted by C, resp. c). The involution the parameters name is built and shown to fix
the point exactly. The **order and visibility** come from the full stabiliser of the point, computed exactly:
an element of trace τ fixing z = x + iy has lower-left γ with γ² = (1 − τ²/4)/y², which fixes the element; it lies
in Γ0(p) iff its entries are integers with p | γ, in the Fricke coset iff √p·(entries) has the shape
[[pa, b], [pc, pd]]. Every elliptic trace either coset can carry is tried (0, ±1; k√p with k²p < 4); the program
re-derives that the integer cosets have no trace ±1, so the elliptic orders are {2, 4} at p = 2 and {2} at p = 5.
**Controls:** every solution of the two Pell-type equations with |a| ≤ 400, 1 ≤ C ≤ 400 lands on some u = ε^k
(15 at p = 2, 23 at p = 5, none off the ladder); for the k = 0 difference, two checks — the exact stabiliser at
u = 1 has one non-identity element, ±F₀, and w_p's own fixed point i/√p is not on A at all
(|i/√p − e|² = 3/2 against r² = 1/2 at p = 2; 9/20 against 1/20 at p = 5).

## How to run

```
cd <repo>/computations/RA-062/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

Python 3.14.4 at `/opt/homebrew/bin/python3`; standard library, plus mpmath 1.3.0 / numpy 2.4.6 where the
program imports them. No input, no network, no randomness. **Measured:** the run pinned in `output.txt` (started
Mon Nov 23 11:00:45 UTC 2026) took **0.85 s** wall-clock. Its summary line:

```
RA-062 impl-b: 70 values · 68 reproduce · 2 differ · 0 undetermined
```

## Verdicts

The s column is compared at six decimals, rounded (as printed). Every table row: s, order, u, visible.

| printed | computed | verdict |
|---|---|---|
| p = 2 rows k = −3..3: s, order, u, visible (28 cells) | as printed | REPRODUCES (28) |
| p = 5 rows k = −2..4: s, order, u, visible (28 cells) | as printed | REPRODUCES (28) |
| k = 0 at p = 2: "(= w₂)" (l. 1947) | w₂ does not fix the k = 0 bead; its stabiliser is generated by F₀ = (1/√2)[[2, −3], [2, −2]] | **DIFFERS** — **RC-03** |
| k = 0 at p = 5: "(= w₅)" (l. 1961) | w₅ does not fix it; stabiliser generated by (1/√5)[[5, −3], [10, −5]] | **DIFFERS** — **RC-03** |
| p = 2: beads at u = ε^k for every k in −5..5, "Eleven consecutive k" | 11 consecutive k, each a bead at u = ε^k | REPRODUCES |
| p = 2: orders alternating 4 and 2 | 4 at odd k, 2 at even k, k = −5..5 | REPRODUCES |
| p = 5: beads at u = φ^k, k in −8..10, "Nineteen consecutive k" | 19 consecutive k | REPRODUCES |
| p = 5: every order 2 | 2 at every k = −8..10 | REPRODUCES |
| visibility alternating, odd k visible (both floors) | yes, over both windows | REPRODUCES (2) |
| per period of N² (4 Reg): 4 beads, 2 visible (both floors) | 4 and 2 at both | REPRODUCES (4) |
| "eleven consecutive k, −5…5, from a search box of ±60" (p = 2) | under D2 in the record's frame: 11 consecutive k, −5…5 (page frame: 13, −5…7) | REPRODUCES — see the addendum section |
| "nineteen consecutive k, −8…10, from the same box" (p = 5) | under D2: 19 consecutive k, −8…10 | REPRODUCES — see the addendum section |

(In the first return these two cells were NOT DETERMINED, because the page does not define the box. Here they are
read under the definition and frame the orchestrator pinned from the record after the fact; see below.)

The two differences are the cells **RC-03** already words (CANDIDATES-root-atlas-2026-11-23.md): the u-values,
orders and visibility of the k = 0 rows reproduce; the identification with w_p does not, at either level, under the
paper's normalisation. (RC-03's further point — at p = 2 the k = 0 involution is Tw₂T⁻¹, a conjugate of w₂ — is not
tested here.)

## Addendum section (added on `ADDENDUM-c2-pinned-definitions.md`, sha256 `fe6f698f33275791b5be4985b00fb149ac64c2e3bbedd59b6ad3c720975f2838`)

**The definition (D2).** The page leaves the ±60 box undefined. The definition below was found in the lab's
record and pinned by the orchestrator after the fact; **it is not on the page**. One bounded parameter per coset,
in [−60, 60]: for Γ0(p) the upper-left entry α of an element of trace 0 or ±1; for the Fricke coset the
parameter a of (1/√p)[[pa, b], [pc, pd]]. The other entries are unbounded: b runs over every divisor the
determinant condition allows and c is fixed by it.

**How this program builds it** (enumerated directly, not through the Pell parameters): Γ0(p): t ∈ {0, ±1},
|α| ≤ 60, bc = α(t − α) − 1, b over every divisor of either sign, kept when p | c. Fricke coset: |a| ≤ 60, every
elliptic Fricke trace k√p (k²p < 4: k ∈ {−1, 0, 1} at p = 2, k = 0 at p = 5), d = k − a, bc = pad − 1, b over every
divisor. Each element's fixed point is tested on A exactly and its u identified as ε^k (none off the ladder).

**The frame (second addendum, `ADDENDUM-c2-frame.md`, sha256 `4f58c4554deff16c7c08eefcec06617c87bf65edc9f4b4256ffebd76d50b180e`).**
The record also says the drafting-time search at p = 2 ran on a translate of the page's axis: the axis of
T⁻¹NT = (1/√2)[[2, 1], [2, 2]] (centre 0, radius 1/√2; checked in the program), while at p = 5 it ran on N's own
axis. This is also not on the page. The coordinate u = (r − (x − e))/y does not change under the translation, so a
given k names the same bead in both frames; only the box's window moves. The figure reported is the longest run of
consecutive k, with beads merged by fixed point.

| cell | printed | page frame (axis of N) | program frame (the record's) | verdict |
|---|---|---|---|---|
| p = 2 beads | eleven consecutive k, −5…5 | 13: −5…7 (50 elements) | 11: −5…5 (46 elements) | REPRODUCES (in the record's frame) |
| p = 5 beads | nineteen consecutive k, −8…10 | 19: −8…10 (38 elements) | same frame | REPRODUCES |
| p = 2 pivots, scan \|a\| ≤ 80 (Prop 6.7, disc 8) | −5, −3, −1, 1, 3, 5 | −3, −1, 1, 3, 5 | −5, −3, −1, 1, 3, 5 | as printed in the record's frame (not a counted cell here; the closed-form cell is RA-064's) |
| p = 5 pivots, scan \|a\| ≤ 80 (disc 5) | −7, −5, …, 9 | −7, −5, …, 9 | same frame | as printed (not counted here) |

Both figures are true; they belong to two different boxes. The beads at k = −5…5 are present in both frames with the
printed data (main table above). The page-frame box also reaches k = 6, 7: k = 6 through Fricke involutions with
a = ±29, and k = 7 through the Fricke order-4 elements (trace ±√2) with a ∈ {−50, −49, 49, 50}. The translated box
stops at 5. In the first addendum's return this cell was a DIFFERS; the record's frame resolves it. The counted
verdict is the one in the record's frame. Control, not counted: with the Fricke coset restricted to trace 0, the page
frame gives −4…6 and the program frame −5…5.

## Reused

Nothing from outside this seat. RA-064 impl-b and RA-055c impl-b carry copies of this file's `Q` class and exact
routines.

## What a reader should not take from this program

- It does not prove that the beads lie at u = ε^k for every k (that is Thm 6.8, RA-063b/RA-065); it shows each k in
  the printed windows is a bead with the printed data, and that no Pell solution in the control range lands off the
  ladder.
- Under D2 it reproduces the box as the record defines it in words, not the record's program (not opened).
