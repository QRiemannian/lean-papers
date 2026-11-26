# RA-067 · implementation B — Prop 6.10 Verification and the 25 levels (6.26)

**Paper.** *The Root Atlas of the Modular Neighborhood.* Source of truth `Orchestrator/Papers/B1/draft/B1-PUB.md`,
sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`. Both digests checked (2026-11-23, 10:22Z) before this program was written. Every line number is a
`B1-PUB.md` line.

**Seat.** c2b — family C2, side b, method 2 of `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md`
(sha256 `e2e79a6b546d2ba9ea93f13ca137010fc9e2c5b176aaf16ce5cc0d4622ffa59e`). Written fresh; no existing program read (see "Reused").

## The printed claim (quoted exactly, l. 2161–2177)

```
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
```

## The quantity, and where it is pinned

From Prop 6.10's own text, l. 2143–2157: n0(p) = min{k ≥ 1 : k²p > 4} (6.22); t_min(p) = min{t ≥ 3 : t a trace of
Γ0(p)} (6.23); the criterion (6.25): n = n0(p) and n0√p < t_min(p). "Truth" on the population (Thm 3.3's 28 D) is
whether N realizes the floor's systole, evaluated from witnesses on both cosets (the systole (6.24) = the smaller of
t_min and n0√p, each realized by a constructed element). "Admitted by rung geometry alone" (l. 2167) is read as the
first clause n = n0 holding.

## Method (method 2: direct t_min search in Γ0(p), with the rung comparison)

t_min is found by **searching for elements**, never by a residuosity criterion, a Legendre symbol or the Chinese
remainder theorem: for t = 3, 4, … the program looks for a ∈ {0, …, p − 1} with p | a(t − a) − 1 and builds the
witness [[a, (a(t − a) − 1)/p], [p, t − a]], asserting det 1, trace t, p | lower-left. **Completeness** of the search:
an element [[a, b], [c, d]] of Γ0(p) with trace t has ad − bc = 1 and p | c, so p | a(t − a) − 1 and a mod p passes
the test; a failed search at t therefore proves that Γ0(p) has no element of trace t. The Fricke rung k√p is
realized for every k by (1/√p)[[0, −1], [p, pk]] (asserted). The rung comparison is exact (n0²p against t²; no tie,
since √p is irrational for squarefree p > 1). The sweep runs over **every** squarefree p in [2, 20 000] (12,159
levels), with numpy vectorizing the same divisibility test over a. **Internal cross-check:** the scalar witness
search and the vectorized sweep agree at every squarefree p ≤ 3,000 and at every one of the 25 hits.

## How to run

```
cd <repo>/computations/RA-067/impl-b
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

Python 3.14.4 at `/opt/homebrew/bin/python3`; standard library, plus mpmath 1.3.0 / numpy 2.4.6 where the
program imports them. No input, no network, no randomness. **Measured:** the run pinned in `output.txt` (started
Mon Nov 23 10:46:34 UTC 2026) took **1.82 s** wall-clock. Its summary line:

```
RA-067 impl-b: 16 values · 16 reproduce · 0 differ · 0 undetermined
```

## Verdicts

A printed decimal written `x.xxx…` is compared with the computed value both truncated and rounded at the
printed length, and the program names which one matches: the paper uses both conventions (for example
`2√2 = 2.828427125…` and `√29 = 5.3852…` are roundings, (11.10)'s `0.402359478108525093…` is a truncation).

| printed value | computed | verdict |
|---|---|---|
| 4 true positives | 4 | REPRODUCES |
| 0 false positives | 0 | REPRODUCES |
| 0 false negatives | 0 | REPRODUCES |
| 24 true negatives | 24 | REPRODUCES |
| the four positives D ∈ {5, 8, 13, 53} | {5, 8, 13, 53} | REPRODUCES |
| three D admitted by rung geometry and rejected by the second clause: 29, 85, 173 | {29, 85, 173} | REPRODUCES |
| D = 29: Γ0(29) has a trace-3 element | t_min(29) = 3, witness [[7, −1], [29, −4]] | REPRODUCES |
| 5 is a quadratic residue mod 29 | x² ≡ 5 at x = 11, 18 | REPRODUCES |
| D = 85: the integer trace 5 | t_min(85) = 5, witness [[12, −1], [85, −7]] | REPRODUCES |
| D = 173: 5 | t_min(173) = 5 | REPRODUCES |
| √29 = 5.3852… | 5.38516… (a rounding; the truncation is 5.3851) | REPRODUCES |
| √85 = 9.2195… | 9.21954… | REPRODUCES |
| √173 = 13.1529… | 13.15294… | REPRODUCES |
| exactly 25 levels, squarefree 2 ≤ p ≤ 20 000 | 25 | REPRODUCES |
| the list (6.26) | identical, element by element | REPRODUCES |
| the largest is 2046 | 2046 | REPRODUCES |

## Reused

Nothing from outside this seat. `squarefree_kernel`, `is_fundamental` and `fundamental_unit` are the same helpers as
this seat's RA-034 impl-b.

## What a reader should not take from this program

- The complexity statement O(√p·ω(p)·p) is not checked.
- Completeness of (6.26) beyond p = 20 000 is not addressed (the paper does not claim it).
- The "direct level scan" the print cites as an independent source is not this program.
