# RA-087b · implementation A (seat c1a, family C1, side a — method 1)

**Paper.** *The Root Atlas of the Modular Neighborhood*, served edition. Source of truth
`Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`;
served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).
Line numbers are `B1-PUB.md` lines. Brief: `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md`
(sha256 `e2e79a6b…ffa59e`, checked).

## The printed claim (quoted exactly, lines 2666–2676)

```text
*Verification.* The hyperbolic realization was carried out in exact integer arithmetic for every
integer trace $3 \le t \le 80$ — $78$ traces, $0$ failures (§3, [App. A]). At the first four
hyperbolic traces the conjugacy classes are known exhaustively by an independent word census
[App. A]:

| $t$ | conjugacy classes (cyclic words) | classes | unoriented closed geodesics |
|---|---|---|---|
| $3$ | $RL$ | $1$ | $1$ (reciprocal) |
| $4$ | $R^2L$, $RL^2$ | $2$ | $1$ (inverse pair) |
| $5$ | $R^3L$, $RL^3$ | $2$ | $1$ (inverse pair) |
| $6$ | $R^4L$, $RL^4$, $R^2L^2$ | $3$ | $2$ (inverse pair, and one reciprocal) |
```

## The quantities, and where they are pinned

"Conjugacy classes": hyperbolic classes of PSL(2,ℤ) of |trace| t (= SL(2,ℤ) classes of trace t). "Cyclic words":
in R = ((1,1),(0,1)), L = ((1,0),(1,1)), the letters named at l. 2366–2370 ("used in §7.2 and §8.2"), up to
rotation. "Unoriented closed geodesics": classes up to inversion; "reciprocal" is [M] = [M⁻¹] (§7.1, l. 2209–2210),
"inverse pair" two classes exchanged by inversion.

## Method

The classes of trace t are the cycles of reduced forms of discriminant t² − 4. In each cycle a reduced form with
first coefficient > 0 has a matrix with all four entries positive; it is factored uniquely into R and L, and the
word taken up to rotation. Internal cross-check: each word is multiplied back out and its fixed-point form
reduced — it lands in the same cycle (asserted). Inversion is the negated form; reciprocal classes are asserted to
be exactly the cycles carrying a symmetric-shape form (Thm 7.1 (ii) ⇔ (iii)).

## Verdicts (from `output.txt`)

**RA-087b impl-a: 16 values · 16 reproduce · 0 differ · 0 undetermined.**

- t = 3: {RL}, 1 class, 1 unoriented (reciprocal). t = 4: {R²L, RL²}, 2, 1 (inverse pair). t = 5: {R³L, RL³}, 2, 1
  (inverse pair). t = 6: {R⁴L, RL⁴, R²L²}, 3, 2 (inverse pair and one reciprocal). **REPRODUCES** 16/16 (words, class
  count, geodesic count and kinds at each t).
- The set of words at each t is closed under R ↔ L, so the comparison does not depend on which letter the print
  writes first.
- The realisation count in the same paragraph ("every integer trace 3 ≤ t ≤ 80 — 78 traces", l. 2666–2667) belongs to
  Theorem 8.1's statement (row RA-087a), not to this leg, and is not computed here.
- No correction candidate touches these lines.

## What this program does not check

It does not enumerate words or matrices to find the classes (side b's method); the words are read off the form
cycles.

## Reused and written files

- `formlib.py` (sha256 `6beeaec86c43ba658160e083db34c0eb46a9d3b0b6e1ad2b86a61066b2b406c6`) — written in this seat: exact reduction theory of binary quadratic
  forms (reduced indefinite forms, the cycle operator ρ, the cycles as proper classes, reduction of an arbitrary
  form with its transforming matrix, the cycle automorph, positive definite reduced forms, the form ↔ matrix
  correspondence M = ((a,b),(c,d)) ↔ (c, d − a, −b), R/L factorisation of positive matrices). Integers only:
  every comparison with √D is made by squaring. The same file, byte for byte, sits in every family-C1 impl-a
  folder that uses it.
- **Reuse.** `correction-wave/code/root-atlas/forms.py` (sha256 `e3a1c3b7…bd2`) was read whole and not reused: it
  compares with `math.sqrt(D)` in floating point; `formlib.py` is the same reduction theory rewritten in exact
  integers.

## How to run

```
cd <repo>/computations/RA-087b/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I -B compute.py
```

No network, no input, no randomness; Python 3.14.4, standard library only. `compute.py` puts its own folder on
`sys.path` and imports the module(s) beside it. **Measured run:** 0.039 s wall-clock, started Mon Nov 23 10:38:10 UTC 2026 (the whole of
`output.txt` is that run: first line the command and the `date -u` stamp, last line the wall-clock seconds).

## Files and digests

- `compute.py` — sha256 `974cd98b47a7bbcbc0aea944617d002387b4a443447ab04b00fff6fa629403e1`
- `formlib.py` — sha256 `6beeaec86c43ba658160e083db34c0eb46a9d3b0b6e1ad2b86a61066b2b406c6`
- `output.txt` — sha256 `0b422a54f7fa31612bfaccedbd2e23074ab8d75e0eea9c44cde1eb167fe3ff08`

*Two hands, two methods; this is hand A. REPRODUCED is the word only where both agree with the page.*
