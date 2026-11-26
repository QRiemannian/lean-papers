# RA-112b · implementation A (method 1)

**Paper.** *The Root Atlas of the Modular Neighborhood* — served source `Orchestrator/Papers/B1/draft/B1-PUB.md`,
sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf
`qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).
Brief: `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md` (sha256 `e2e79a6b…ffa59e`), seat c2a (family C2, side a).

## The printed claim (quoted exactly from `B1-PUB.md`)

Lines 3652–3661:

    **The distance to the order-$5$ orbit.** The corresponding closest approach of the same axis to
    the order-$5$ cone orbit is $0.402359478108525093\ldots$, attained at the home point
    $e^{i\pi/5}$, with
    
    $$\sinh d \;=\; \frac{\varphi - 1}{2\sqrt\varphi\,\sin(\pi/5)} \;=\;
    \frac{1}{2\varphi^{3/2}\sin(\pi/5)}, \tag{11.10}$$
    
    the minimum over the orbit being bounded by a ball of $247{,}039$ elements of $G(5)$, in which no
    point of the orbit comes closer; unlike (11.9) it has not been identified with an arithmetic
    quantity of $\mathbb Q(\sqrt5)$, and no such identification is offered here.

## The quantities, and where they were pinned

- G(5) = ⟨S, T⟩, T = [[1, φ], [0, 1]] (5.2), λ₅ = φ (5.15). The systolic axis is the axis of W₀ = TST = [[φ, φ],
  [1, φ]] (5.24, 5.36): the semicircle |z| = √φ (the program checks W₀ and its fixed-point equation z² = φ exactly).
- The order-5 cone orbit is G(5)·e^{iπ/5}, e^{iπ/5} fixed by R = TS (Prop 5.12, l. 1749–1750).
- Distance to the axis: the sinh form of the point-to-semicircle distance, sinh d = ||w|² − R²|/(2R·Im w) ((5.39)).
- **The ball.** The print says only "a ball of 247,039 elements of G(5)"; the ball is pinned to `orbit.py`'s, whose
  count is 247,039 (the second head of the October sweep records it the same way: `correction-wave/SECOND-HEAD-root-atlas.md`
  CA-08b, "words of length ≤ 22 in S, T^±1 (pruned at Im ≥ 10⁻⁴), 247,039 elements").

**The pinned ball.** Words of length ≤ 22 in S, T, T⁻¹, built breadth-first from the identity in the generator order
S, T, T⁻¹, deduplicated in PSL(2) (exact sign normalisation), the frontier pruned after each layer to Im(g·i) > 10⁻⁴ —
exactly c² + d² < 10⁴ in the real embedding of ℤ[φ] — and capped at 400,000 (the cap never bites). This is the
breadth-first ball of the existing program `orbit.py`, rebuilt here in exact arithmetic; it has 247,039 elements
besides the identity, the same count `orbit.py` prints.

## Method (method 1: the breadth-first ball of the order-5 orbit)

For g = [[a, b], [c, d]] in the ball, |e^{iπ/5}| = 1 and 2·Re e^{iπ/5} = φ give |g·z₅|² = (a² + φab + b²)/q₅ and
Im(g·z₅) = sin(π/5)/q₅ with q₅ = c² + φcd + d², so the denominators cancel in the distance formula:
sinh d(g·z₅, axis) = |N₅(g)| / (2√φ·sin(π/5)), N₅ = a² + φab + b² − φq₅ ∈ ℤ[φ]. The minimum over the ball is therefore
an **exact** minimum of |N₅| (exact sign tests in ℤ[φ]); only the final asinh is numerical (mpmath, 50 digits).
Distinct orbit points are counted by exact keys. At the home point N₅ = 1 − φ, so sinh d = (φ − 1)/(2√φ sin(π/5)) — the
first form of (11.10) — and (φ − 1)φ = 1 exactly gives the second.

**Internal cross-checks (named):** (i) the determinant of every ball element is exactly 1; (ii) at every minimising point
the distance is recomputed by a route sharing no formula with N₅ — the Möbius map z ↦ (z − √φ)/(z + √φ) sends the axis
to the imaginary axis, where sinh d = |Re w′|/Im w′ — from the 50-digit complex image (max deviation 6·10⁻⁴⁷).
(iii) The re-run of the reused float `orbit.py` gives the same element count, 247,039, and the order-5 minimum
0.40235947809657596 (float, at a translate; its error is ~10⁻¹¹).

**Decimal rule.** A printed decimal ending in "…" is taken to agree when the computed value, truncated **or** rounded
half-up to the printed number of decimals, gives the printed digits; the output names which reading matched. The paper
uses both conventions — (5.25) prints √5 = 2.236067977500… (rounded), (11.10)'s sentence prints 0.402359478108525093…
(truncated; rounded would end …094).

## Reuse

- `orbit.py` (sha256 `8b8a7feb06febef40499a332553a2b6bc1740ca336f1044bd805daeaed3c7776`) — read whole, copied unchanged to `reused/`, re-run (`reused/orbit.out.txt`).
  Its BFS defines the ball (above); `compute.py` rebuilds it exactly and does not import it.
- `geo.py` (sha256 `365a7265e3845c3e1ec7b2ea27d067890f2ab297525dd23237b7784f80c12aa3`) — read whole, copied unchanged, re-run (`reused/geo.out.txt`): true distance from
  e^{iπ/5} to the axis 0.4023594781085250936501898, equal to its closed form. Its line "(11.10) cosh value … acosh
  1.159356676611550298…" is the **pre-correction** form of (11.10) (CA-08b, applied in stage 3: the served print now
  carries the sinh form); it is not a value of the served edition and is not used.

## What a reader should not take from this program

- "No point of the orbit comes closer" is checked over this ball only, as the print says; nothing here bounds the
  whole orbit.
- The minimum is attained at 11 distinct points of the ball (the home point and its translates along the axis); the
  print's "attained at the home point" is read as "the home point attains it", which holds.
- The ball count 247,039 reproduces under the pinned ball; the print does not itself define the ball.
- The sentence's last clause (no identification with an arithmetic quantity of ℚ(√5)) is not computational.

## How to run

```
cd <repo>/computations/RA-112b/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

No input, no network. Python 3.14.4; mpmath 1.3.0 where imported; standard library otherwise.
Pinned run: `output.txt` (first line `Mon Nov 23 10:44:42 UTC 2026`); **measured wall-clock 1.47 s**.

## Verdict per printed value (from `output.txt`)

| printed value | printed | computed | verdict |
|---|---|---|---|
| l.3652-53 min distance to the order-5 orbit | 0.402359478108525093 | 0.4023594781085250936501898 | REPRODUCES (truncation) |
| l.3653-54 attained at the home point e^(i pi/5) | yes | home point among 11 minimising points | REPRODUCES |
| (11.10) sinh d = (phi-1)/(2 sqrt(phi) sin(pi/5)) | form 1 | \|N5\|_min = phi - 1 exactly | REPRODUCES |
| (11.10) = 1/(2 phi^(3/2) sin(pi/5)) | form 2 | (phi-1) phi = 1 | REPRODUCES |
| l.3659 the ball has 247,039 elements | 247,039 | 247,039 | REPRODUCES |
| l.3659-60 no point of the orbit comes closer | yes | min \|N5\| over the ball = phi - 1 | REPRODUCES |

**Summary line:** `RA-112b impl-a: 6 values · 6 reproduce · 0 differ · 0 undetermined`
