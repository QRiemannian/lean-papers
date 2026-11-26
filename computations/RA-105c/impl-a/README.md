# RA-105c · implementation A (seat c1a, family C1, side a — method 1)

**Paper.** *The Root Atlas of the Modular Neighborhood*, served edition. Source of truth
`Orchestrator/Papers/B1/draft/B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`;
served pdf `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).
Line numbers are `B1-PUB.md` lines. Brief: `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md`
(sha256 `e2e79a6b…ffa59e`, checked).

## The printed claim (quoted exactly, lines 3346–3400)

```text
> **Remark 10.4 (two senses of primitive).** Two notions of primitivity occur in this paper and
> they are not the same. A *form* is primitive when its content — the gcd of its coefficients, as
> in §3.1 — is $1$; an *element* is primitive in the sense just defined. The counts differ: over
> $t = 3, \dots, 12$ the number $h^{+}(t^2-4)$ of classes of primitive forms of discriminant
> $t^2 - 4$ and the number of element-primitive classes disagree at $t = 6, 10, 11$. Throughout
> this section *primitive* means element-primitive.

> **Theorem 10.5 (finiteness under the primitivity filter).** *On $X(1)$, every trace value carries
> finitely many primitive classes — the parabolic value $t = 2$ included, where the count is $2$ by
> Corollary 10.3. At every hyperbolic trace the primitive count is finite because the total class
> count is finite — the number of classes of binary quadratic forms of a given discriminant being
> finite, which is classical [5, 6] and is not derived here — and the primitive count is bounded
> above by it.*
>
> *Verified by explicit count at $t = 3, \dots, 12$. No primitivity count has been computed at
> $G(4)$, $G(5)$ or $G(6)$, and nothing is claimed about their trace values.*

The counts were obtained from a criterion rather than asserted. Write $p_k(s)$ for the trace of the
$k$-th power of an element of trace $s$, given by the power-trace recursion

$$x_0 = 2, \qquad x_1 = s, \qquad x_k \;=\; s\,x_{k-1} - x_{k-2} \quad (k \ge 2), \tag{10.5}$$

with $p_k(s) = x_k$. Then a *hyperbolic* trace $t$ carries a non-primitive class if and only if

$$t \;=\; p_k(s) \qquad \text{for integers } s \ge 3,\; k \ge 2. \tag{10.6}$$

At $t = 2$ the non-primitive classes are the $T^{\,n}$ with $|n| \ge 2$, by Corollary 10.3.

Over $t = 3, \dots, 12$ this gives the three counts — classes of primitive forms of discriminant
$t^2-4$, all classes counted with orientation, and primitive classes:

| $t$ | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---|---|---|---|---|---|---|---|---|---|
| $h^{+}(t^2-4)$ | 1 | 2 | 2 | 2 | 2 | 4 | 2 | 4 | 2 | 4 |
| all classes | 1 | 2 | 2 | 3 | 3 | 4 | 2 | 6 | 3 | 4 |
| primitive | 1 | 2 | 2 | 3 | 2 | 4 | 2 | 6 | 3 | 4 |

*Verification.* The element-primitive counts $1, 2, 2, 3, 2, 4, 2, 6, 3, 4$ at $t = 3, \dots, 12$
were computed twice by structurally unrelated routines — the power-trace recursion (10.5) and an
independent enumeration of reduced-form cycles — and differ from the total class count at exactly
one trace in that range [App. A].

> **Remark 10.6 (the one non-primitive hyperbolic trace in the range).** Over $3 \le t \le 12$
> exactly one trace carries a non-primitive class, namely $t = 7$, the square of $X(1)$'s systolic
> element:
> $$\operatorname{tr}(A^2) \;=\; 3^2 - 2 \;=\; 7, \qquad \operatorname{tr} A = 3. \tag{10.7}$$
> Its discriminant factors as
> $$t^2 - 4 \;=\; 45 \;=\; 3^2\cdot 5, \qquad D_0 = 5, \quad f = 3, \tag{10.8}$$
> so the one imprimitive trace in the range returns to $\mathbb Q(\sqrt 5)$ one conductor up. The
> identification was reached here from the recursion (10.5), and independently from a word-length
> census.

The trace line is infinite; every trace value on it carries finitely many primitive classes. The
infinity at $t = 2$ is the infinity of $\mathbb Z$ acting on one object by powers — an infinity of
repetition, not of distinct structure.
```

## The quantities, and where they are pinned

h⁺(t² − 4): primitive forms (Rem 10.4, l. 3348–3350). "All classes counted with orientation": the SL(2,ℤ)
classes of trace t (as RA-012's oriented column). "Primitive": element-primitive, "not a proper power of another
element" (l. 3338), as Rem 10.4 instructs for this section.

## Method

The classes of trace t are the cycles of reduced forms of discriminant t² − 4. Going once round a cycle gives the
generator G of the stabiliser of the class's axis; the class is element-primitive exactly when |tr G| = t, and
otherwise M = ±G^k with k ≥ 2 is found by multiplying out. Internal cross-check, independent of the automorph: the
class's cyclic RL word (read off a positive representative) is a proper power of a shorter word exactly for the
non-primitive classes (asserted at every class). The power-trace recursion (10.5) — side b's method — is not used.

## Verdicts (from `output.txt`)

**RA-105c impl-a: 37 values · 37 reproduce · 0 differ · 0 undetermined.**

- The table, 30 cells: h⁺ 1, 2, 2, 2, 2, 4, 2, 4, 2, 4; all classes 1, 2, 2, 3, 3, 4, 2, 6, 3, 4; primitive
  1, 2, 2, 3, 2, 4, 2, 6, 3, 4 at t = 3…12 — **REPRODUCES** 30/30.
- Primitive differs from all at exactly one trace; Rem 10.4's disagreement of h⁺ and primitive at t = 6, 10, 11;
  Rem 10.6's one non-primitive trace t = 7 (the class LRLR, content 3, the square of the trace-3 class); (10.7)
  tr A = 3, tr A² = 7; (10.8) 45 = 3²·5, D₀ = 5, f = 3 — **REPRODUCES** 7/7.
- No correction candidate touches these lines.

## What this program does not check

It does not use the recursion (10.5) or enumerate matrices; it does not check Theorem 10.5's finiteness statement
(an A-leg) or the t = 2 count of Corollary 10.3.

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
cd <repo>/computations/RA-105c/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I -B compute.py
```

No network, no input, no randomness; Python 3.14.4, standard library only. `compute.py` puts its own folder on
`sys.path` and imports the module(s) beside it. **Measured run:** 0.039 s wall-clock, started Mon Nov 23 10:38:10 UTC 2026 (the whole of
`output.txt` is that run: first line the command and the `date -u` stamp, last line the wall-clock seconds).

## Files and digests

- `compute.py` — sha256 `7defaf16995cd9cb01ffe038d4a4aaf6458ac482abbbb4ab4a49f1947e621cdb`
- `formlib.py` — sha256 `6beeaec86c43ba658160e083db34c0eb46a9d3b0b6e1ad2b86a61066b2b406c6`
- `output.txt` — sha256 `f6ee77a117fd56c2ee37e49cef4cc357e5c2f29277e8fa17fd437fcefef7c89e`

*Two hands, two methods; this is hand A. REPRODUCED is the word only where both agree with the page.*
