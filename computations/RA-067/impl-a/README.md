# RA-067 · implementation A (method 1)

**Paper.** *The Root Atlas of the Modular Neighborhood* — served source `Orchestrator/Papers/B1/draft/B1-PUB.md`,
sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf
`qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).
Brief: `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md` (sha256 `e2e79a6b…ffa59e`), seat c2a (family C2, side a).

## The printed claim (quoted exactly from `B1-PUB.md`)

Lines 2149–2177:

    > **Proposition 6.10 (the floor-is-systole criterion).** *For squarefree $p$ put*
    > $$n_0(p) \;=\; \min\{\,k \ge 1 \;:\; k^2 p > 4\,\}, \tag{6.22}$$
    > $$t_{\min}(p) \;=\; \min\{\,t \ge 3 \;:\; t \text{ is a trace of } \Gamma_0(p)\,\}. \tag{6.23}$$
    > *The systole trace of $\Gamma_0(p)^{+}$ is the smaller of the two progressions above the
    > parabolic threshold,*
    > $$\min\bigl(t_{\min}(p),\; n_0(p)\sqrt p\bigr), \tag{6.24}$$
    > *and consequently the rung $n$ is the shortest closed geodesic of $\Gamma_0(p)^{+}$ if and only
    > if*
    > $$n \;=\; n_0(p) \qquad\text{and}\qquad n_0(p)\sqrt p \;<\; t_{\min}(p). \tag{6.25}$$
    > *The criterion is effective: only the traces $t \in \{3,\ldots,\lfloor n_0\sqrt p\rfloor\}$ need
    > testing, an explicit finite range, and the test runs in $O(\sqrt p\,\cdot\omega(p)\cdot p)$.*
    
    *Verification.* On the $28$-member population the criterion has $4$ true positives, $0$ false
    positives, $0$ false negatives and $24$ true negatives, the four positives being
    $D \in \{5,8,13,53\}$ [App. A]. Its two clauses separate the two failure mechanisms of Remark 3.15:
    $n = n_0$ is the first, $n_0\sqrt p < t_{\min}$ the second. The three discriminants that a
    rung-geometry test alone admits are each rejected by the second clause — $D = 29$, where
    $\Gamma_0(29)$ has a trace-$3$ element because $5$ is a quadratic residue mod $29$, against
    $\sqrt{29} = 5.3852\ldots$; $D = 85$, where the integer trace $5$ beats $\sqrt{85} = 9.2195\ldots$;
    and $D = 173$, where $5$ beats $\sqrt{173} = 13.1529\ldots$ A second control, free to disagree with
    the first, ran the criterion over every squarefree $p$ with $2 \le p \le 20{,}000$, exhaustively,
    and returned exactly $25$ levels,
    
    $$p \in \{2,3,5,6,7,10,13,14,15,17,21,30,34,38,42,53,58,65,130,186,246,370,390,966,2046\},
    \tag{6.26}$$
    
    the largest being $2046$ — reproducing a list obtained independently by a direct level scan
    [App. A]. That the list is complete over all $p$ is *not* claimed here; §11 names what a proof
    would need.

## The quantities, and where they were pinned

All from Proposition 6.10's own statement (l. 2149–2160): n₀(p) (6.22), t_min(p) (6.23), the systole trace (6.24)
and the criterion (6.25). The 28-member population and (u, v, t, p, n) are Theorem 3.3's (l. 787–833).
"Rung-geometry test alone" is read as the first clause of (6.25), n = n₀(p) (the Verification itself says
"n = n₀ is the first [mechanism]", l. 2164). The confusion counts need a truth to be counted against; it is computed
separately from the criterion: N is the systole iff n√p is ≤ every hyperbolic trace of Γ₀(p)⁺, taken from the list of
witnessed integer traces t ∈ [3, ⌈n√p⌉] and witnessed rungs k√p > 2, compared exactly by squares.

## Method (method 1: the Prop 6.10 criterion — residuosity and the CRT)

As RA-034: exact integers; t is a trace of Γ₀(p) iff at every odd l | p, t² − 4 is 0 or a quadratic residue
(Euler's criterion) and, if 2 | p, t is even; local roots combined by the CRT; every claimed trace certified by its
lift (5.7) with determinant, trace and lower-left divisibility asserted. The 25-level scan runs over every squarefree
p, 2 ≤ p ≤ 20,000 (12,159 levels; smallest-prime-factor sieve), testing t = 3 … ⌊n₀√p⌋ (= `isqrt(n₀²p)`; n₀√p is
irrational for p > 1, so "n₀√p < t_min" is exactly "no trace in that range"). Each level's t_min is then certified by
its CRT lift.

**Internal cross-check (named):** every residuosity decision is made by Euler's criterion and by the Jacobi symbol
(quadratic reciprocity); the run asserts agreement on all 3,631,789 tests.

**Decimal rule.** A printed decimal ending in "…" is taken to agree when the computed value, truncated **or** rounded
half-up to the printed number of decimals, gives the printed digits; the output names which reading matched. The paper
uses both conventions — (5.25) prints √5 = 2.236067977500… (rounded), (11.10)'s sentence prints 0.402359478108525093…
(truncated; rounded would end …094).

## Reuse

- `arith.py` (sha256 `09b04a1d2bf44f8dfb18ac9037cbb17e6b8f8a6135d240dda407a0e5407ad7c7`) — read whole, copied unchanged to `reused/arith.py`, re-run
  (`reused/arith.out.txt`): 28 discriminants, positives [5, 8, 13, 53], rung-geometry admits [5, 8, 13, 29, 53, 85, 173]
  (= the four positives + {29, 85, 173}), and the same 25 levels. `compute.py` is written fresh and does not import it.
- `extra.py` (sha256 `8a3990e1f515876689eee7f0b33591d74c4679f9ddf3895cd852641917cdfce7`) — read whole; G(5) depth records and G(6) integer traces, not bearing on this
  leg; not reused.

## What a reader should not take from this program

- The confusion counts compare the criterion with a truth computed from the same two arithmetic facts (Lemma 5.2's
  criterion and the rung witnesses); they confirm the bookkeeping of (6.25), not an independent systole search (that is
  side b's method).
- The 25-level list is exhaustive over 2 ≤ p ≤ 20,000 only; completeness over all p is not claimed by the paper
  (l. 2176) and not touched here.
- The sentence "reproducing a list obtained independently by a direct level scan" (l. 2175) is about a third program;
  this leg does not reproduce that program.
- No correction candidate bears on these lines.

## How to run

```
cd <repo>/computations/RA-067/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

No input, no network. Python 3.14.4; mpmath 1.3.0 where imported; standard library otherwise.
Pinned run: `output.txt` (first line `Mon Nov 23 10:44:37 UTC 2026`); **measured wall-clock 5.82 s**.

## Verdict per printed value (from `output.txt`)

| printed value | printed | computed | verdict |
|---|---|---|---|
| l.2161 true positives | 4 | 4 | REPRODUCES |
| l.2161-62 false positives | 0 | 0 | REPRODUCES |
| l.2162 false negatives | 0 | 0 | REPRODUCES |
| l.2162 true negatives | 24 | 24 | REPRODUCES |
| l.2163 the positives | {5,8,13,53} | [5, 8, 13, 53] | REPRODUCES |
| l.2164-65 admitted by the rung-geometry test alone | {29,85,173} | [29, 85, 173] | REPRODUCES |
| l.2165 each rejected by the second clause | yes | yes | REPRODUCES |
| l.2165-66 D=29: Gamma_0(29) has a trace-3 element | yes | tmin(29) = 3, witness (25, -19, 29, -22) | REPRODUCES |
| l.2166 D=29: because 5 is a QR mod 29 | yes | 5^14 = 1 mod 29 | REPRODUCES |
| l.2167 sqrt 29 | 5.3852 | 5.3851648071 (rounding) | REPRODUCES |
| l.2167 D=85: the integer trace 5 beats sqrt 85 | yes | tmin(85) = 5, witness (63, -43, 85, -58) | REPRODUCES |
| l.2167 sqrt 85 | 9.2195 | 9.2195444573 (both) | REPRODUCES |
| l.2168 D=173: 5 beats sqrt 173 | yes | tmin(173) = 5, witness (32, -5, 173, -27) | REPRODUCES |
| l.2168 sqrt 173 | 13.1529 | 13.1529464380 (both) | REPRODUCES |
| l.2169-70 number of levels, 2 <= p <= 20,000 | 25 | 25 | REPRODUCES |
| (6.26) the list of levels | (6.26) | = (6.26) | REPRODUCES |
| l.2175 the largest level | 2046 | 2046 | REPRODUCES |

**Summary line:** `RA-067 impl-a: 17 values · 17 reproduce · 0 differ · 0 undetermined`
