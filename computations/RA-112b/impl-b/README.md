# RA-112b · implementation B — (11.10): the distance from the systolic axis to the order-5 orbit

**Paper.** *The Root Atlas of the Modular Neighborhood.* Source of truth `Orchestrator/Papers/B1/draft/B1-PUB.md`,
sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`. Both digests checked (2026-11-23, 10:22Z) before this program was written. Every line number is a
`B1-PUB.md` line.

**Seat.** c2b — family C2, side b, method 2 of `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md`
(sha256 `e2e79a6b546d2ba9ea93f13ca137010fc9e2c5b176aaf16ce5cc0d4622ffa59e`). Written fresh; no existing program read (see "Reused").

## The printed claim (quoted exactly, l. 3652–3661)

```
**The distance to the order-$5$ orbit.** The corresponding closest approach of the same axis to
the order-$5$ cone orbit is $0.402359478108525093\ldots$, attained at the home point
$e^{i\pi/5}$, with

$$\sinh d \;=\; \frac{\varphi - 1}{2\sqrt\varphi\,\sin(\pi/5)} \;=\;
\frac{1}{2\varphi^{3/2}\sin(\pi/5)}, \tag{11.10}$$

the minimum over the orbit being bounded by a ball of $247{,}039$ elements of $G(5)$, in which no
point of the orbit comes closer; unlike (11.9) it has not been identified with an arithmetic
quantity of $\mathbb Q(\sqrt5)$, and no such identification is offered here.
```

## The quantity, and where it is pinned

The least hyperbolic distance from the systolic axis of G(5) — |z| = √φ, the axis of W₀ = TST ((5.24), Prop 5.12)
— to the G(5)-orbit of the order-5 home point z₀ = e^(iπ/5) ("the same axis", l. 3652, follows (11.9), which is
Prop 5.13's distance to that axis). Distance to a semicircle centred at 0: (5.39), l. 1775–1777.

## Method (method 2: a distance scan over a ball)

Every element g = [[a, b], [c, d]] of a word-length ball in {S, T, T⁻¹} (the paper's ball convention, Cor 5.6
Verification, l. 1629–1630) is enumerated exactly in ℤ[φ] modulo ±I, and the distance from g(z₀) to the axis is
written in closed form. With 2cos(π/5) = φ and det g = 1: |g z₀|² = A/C with A = a² + abφ + b²,
C = c² + cdφ + d², and Im g z₀ = sin(π/5)/C, so
sinh d = |A − φC| / (2√φ sin(π/5)). The scan minimises |X|, X = A − φC ∈ ℤ[φ], by **exact** comparison in ℤ[φ]
(sign of x₀ + x₁φ decided by integer squares); only the final distance is evaluated (mpmath, 40 digits). At g = I,
X = 1 − φ, which is (11.10)'s numerator. No orbit point in the scanned balls is on the axis (asserted X ≠ 0).
**Internal cross-check:** the minimum is the same exact element of ℤ[φ] at every radius 15…20, and RA-055c impl-b's
breadth-first orbit of z₀ (a different method, points not elements) finds the same least distance,
0.40235947810852509365….

## How to run

```
cd <repo>/computations/RA-112b/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

Python 3.14.4 at `/opt/homebrew/bin/python3`; standard library, plus mpmath 1.3.0 / numpy 2.4.6 where the
program imports them. No input, no network, no randomness. **Measured:** the run pinned in `output.txt` (started
Mon Nov 23 10:55:20 UTC 2026) took **6.2 s** wall-clock. Its summary line:

```
RA-112b impl-b: 8 values · 8 reproduce · 0 differ · 0 undetermined
```

## Verdicts

A printed decimal written `x.xxx…` is compared with the computed value both truncated and rounded at the
printed length, and the program names which one matches: the paper uses both conventions (for example
`2√2 = 2.828427125…` and `√29 = 5.3852…` are roundings, (11.10)'s `0.402359478108525093…` is a truncation).

| printed value | computed | verdict |
|---|---|---|
| closest approach 0.402359478108525093… | 0.4023594781085250936502… — the printed 18 decimals are its truncation (rounding gives …094) | REPRODUCES |
| attained at the home point e^(iπ/5) | yes: g = I attains the minimum (with 64 other elements of the ≤ 20 ball; 14 distinct orbit points) | REPRODUCES |
| (11.10) sinh d = (φ − 1)/(2√φ sin(π/5)) | equal to 35 digits; exactly, min |X| = φ − 1 | REPRODUCES |
| = 1/(2φ^(3/2) sin(π/5)) | equal to 35 digits | REPRODUCES |
| the minimum |A − φC| is φ − 1 | (−1, 1) = φ − 1 | REPRODUCES |
| "no point of the orbit comes closer" in the ball | none closer in the balls ≤ 17 (250,270 elements) and ≤ 20 (1,792,416) | REPRODUCES (over those balls) |
| "a ball of 247,039 elements of G(5)" | under the addendum's ball D3: 247,039 | REPRODUCES — see the addendum section (first return: NOT DETERMINED; word-length balls have 129,836 (≤ 16) and 250,270 (≤ 17) elements) |
| "in which no point of the orbit comes closer" (the D3 ball) | least |A − φC| = φ − 1 over it (48 elements attain it) | REPRODUCES |

## Addendum section (added on `ADDENDUM-c2-pinned-definitions.md`, sha256 `fe6f698f33275791b5be4985b00fb149ac64c2e3bbedd59b6ad3c720975f2838`)

**The definition (D3).** The page does not define its ball. The definition below was found in the lab's record and
pinned by the orchestrator after the fact; **it is not on the page**: grown breadth-first from the identity by right
multiplication by S, T, T⁻¹ to depth 22, modulo ±I; an element is extended only while Im(g·i) > 10⁻⁴, i.e.
c² + d² < 10⁴ for its bottom row; elements failing the test stay in the ball unextended; the identity is not
counted.

**Built here** in exact ℤ[φ] arithmetic (the test c² + d² < 10⁴ decided by the exact sign routine), then scanned
with the same closed-form distance as above.

| cell | printed | computed under D3 | verdict |
|---|---|---|---|
| ball size | 247,039 | 247,039 | REPRODUCES |
| no orbit point closer than (11.10) in that ball | — | least |A − φC| = φ − 1, d = 0.40235947810852509365…, 48 elements | REPRODUCES |

## Reused

Nothing from outside this seat (the ℤ[φ] routines are the same as this seat's RA-048d impl-b).

## What a reader should not take from this program

The minimum over the whole orbit is not established; the scan is a recall bound over the balls named, as the print says
of its own. The D3 ball is rebuilt from the record's definition in words, not from the record's program (not
opened). The program offers no arithmetic identification of the value (neither does the paper).
