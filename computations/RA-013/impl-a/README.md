# RA-013 · implementation A (seat c1a, family C1, side a — method 1)

**Paper.** *The Root Atlas of the Modular Neighborhood*, served edition. Source of truth
`Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`;
served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).
Line numbers are `B1-PUB.md` lines. Brief: `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md`
(sha256 `e2e79a6b…ffa59e`, checked).

## The printed claim (quoted exactly, lines 473–492)

```text
at $t = 3, 6, 7, 11$ respectively. Where $f > 1$ with $f$ prime the oriented class count exceeds $h^{+}(D)$
and the excess is $h^{+}(D_0)$ (in general the count is $\sum_{d \mid f} h^{+}(d^{2}D_0)$); over
Table 2.1's range: at
$t = 6$ the count is $3 = h^{+}(32) + h^{+}(8) = 2 + 1$, at $t = 7$ it is
$3 = h^{+}(45) + h^{+}(5) = 2 + 1$, at $t = 10$ it is
$6 = h^{+}(96) + h^{+}(24) = 4 + 2$, and at $t = 11$ it is
$3 = h^{+}(117) + h^{+}(13) = 2 + 1$. Every narrow class number in the table was recomputed by a
reduced-form-cycle routine written independently of the routine that produced it, against a
five-value control fixed before that routine existed; all ten hyperbolic rows were checked, $32$
checks, $32$ pass, $0$ fail [App. A].

> **Remark 2.5 (the imprimitive third class at $t = 6$).** The oriented class counts
> $1, 2, 2, 3$ at $t = 3, 4, 5, 6$ were obtained here from cycles of reduced indefinite forms,
> and they reproduce exactly a count obtained from an enumeration of reduced words in the
> generators — a different route to the same four numbers. The decomposition
> $$3 \;=\; h^{+}(32) + h^{+}(8) \;=\; 2 + 1 \tag{2.14}$$
> identifies the third class at $t = 6$ as the imprimitive one, sitting at the non-fundamental
> discriminant $32$ over the fundamental $8$. Both computations were carried out inside the same
> project; the agreement is corroboration, and is reported as such rather than as independent
> confirmation.
```

## The quantity, and where it is pinned

The "oriented class count" is the number of SL(2,ℤ)-conjugacy classes of trace t, equivalently proper classes of
forms of every content of discriminant D = t² − 4 = f²D₀ — pinned from l. 473–475 itself ("in general the count
is Σ_{d|f} h⁺(d²D₀)") and Rem 2.5 ("cycles of reduced indefinite forms"). h⁺ is the narrow class number (l. 442).
"The imprimitive one … at the non-fundamental discriminant 32 over the fundamental 8": the class of content > 1,
whose primitive part has discriminant 32/g² = 8.

## Method

Every cycle of reduced forms of discriminant D has a content g; its primitive part sits at discriminant
(f/g)²D₀, i.e. at conductor d = f/g. Sorting the cycles by d gives the conductor decomposition of the oriented
count directly. h⁺(d²D₀) is computed independently from the reduced forms of d²D₀, and each per-conductor tally
is asserted equal to it. The general identity oriented = Σ_{d|f} h⁺(d²D₀) is asserted at every 3 ≤ t ≤ 60 (a
wider control than the paper prints), and "f prime ⇒ excess = h⁺(D₀)" at every f-prime trace t ≤ 12
(t = 6, 7, 10, 11).

## Verdicts (from `output.txt`)

**RA-013 impl-a: 28 values · 28 reproduce · 0 differ · 0 undetermined.**

- t = 6, 7, 10, 11: the counts 3, 3, 6, 3; h⁺(32) = 2, h⁺(8) = 1; h⁺(45) = 2, h⁺(5) = 1; h⁺(96) = 4, h⁺(24) = 2;
  h⁺(117) = 2, h⁺(13) = 1; the second discriminant in each sum is D₀; each sum equals the count — **REPRODUCES** 20/20.
- Rem 2.5: oriented counts 1, 2, 2, 3 at t = 3…6; (2.14) 3 = 2 + 1; exactly one imprimitive class at t = 6 (the
  cycle {(−2, 4, 2), (2, 4, −2)}, content 2), its primitive part at discriminant 8; 8 fundamental, 32 not —
  **REPRODUCES** 8/8.
- Lines 478–482 (the recomputation record "32 checks") are carried by RA-012's program, not counted here.
- No correction candidate touches these lines.

## What this program does not check

It does not compute the conductor sum from matrices (side b evaluates Σ h⁺(d²D₀) from its RA-012 method); Rem 2.5's
"reduced words" census is RA-087b's. The "corroboration, not independent confirmation" sentence is a statement
about provenance, not a value.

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
cd <repo>/computations/RA-013/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I -B compute.py
```

No network, no input, no randomness; Python 3.14.4, standard library only. `compute.py` puts its own folder on
`sys.path` and imports the module(s) beside it. **Measured run:** 0.045 s wall-clock, started Mon Nov 23 10:38:09 UTC 2026 (the whole of
`output.txt` is that run: first line the command and the `date -u` stamp, last line the wall-clock seconds).

## Files and digests

- `compute.py` — sha256 `994d76b20984f6c5ee7b760bdd90eb5f51c5a40823c6fcd4a54a99d2c32123f2`
- `formlib.py` — sha256 `6beeaec86c43ba658160e083db34c0eb46a9d3b0b6e1ad2b86a61066b2b406c6`
- `output.txt` — sha256 `9eadc41897d7e4bd94445b76afc1e4cded6293b7d4fd7d358234c0588c737be2`

*Two hands, two methods; this is hand A. REPRODUCED is the word only where both agree with the page.*
