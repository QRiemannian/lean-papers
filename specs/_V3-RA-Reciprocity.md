edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T17:39:53Z
challenge_sha256: 885736c73f2e6d0258b71b141b37dc15af85b0afb3b062194eed44bf2e0bfdb0 (matches the V₂ signature named in the brief) — read 2026-11-23T17:39:53Z

# V₃ — the row-independent pass, unit RA-Reciprocity (`RootAtlas/Reciprocity`)

Seat: general-purpose leaf, fresh context, under `atlas-lean/units/Reciprocity/SEAT-V3.md`
(sha256 `de44a9b2ade8400b1abe045d0002794fb77bc263914af72088124103f60a7e64`). Digests read at
17:39:53Z: source `4467dd95…` and pdf `e08954fc…` equal the brief's; `Challenge.lean` equals the
V₂ signature `885736c7…`; `Solution.lean` reads `9e83e840ff505bd6a7abc6b74ef53b981edc3ed3a5d4768e89c3f3b04ca66f44`.

## Part 1 — the reading (only the served source, the served pdf, `Challenge.lean`, `Solution.lean` open)

### 1. Sections read whole

The docstrings' loci are §7.1 and §7.2 (l. 2204–2411). Read whole in the served source:

- §7 preamble, l. 2188–2200.
- §7.1 Reciprocity on the modular surface, l. 2202–2305: (7.1)–(7.5), Theorem 7.1 and its proof
  with (7.6)–(7.7), the Verification paragraph, Proposition 7.2 with (7.8) and its Verification,
  Example 7.3 with (7.9)–(7.11).
- §7.2 The one criterion, l. 2307–2411: (7.12), Theorem 7.4 with (7.13)–(7.14) and proof,
  Verification, Theorem 7.5 with (7.15) and Verification, the degenerate-branch passage with
  (7.16) (l. 2357–2370), the "one criterion" paragraph (l. 2372–2375), Proposition 7.6 and its
  table and Verification (l. 2377–2393), Example 7.7 with its table and (7.17)–(7.18)
  (l. 2395–2411).
- Conventions the sections lean on: §1.5 Notation and conventions, l. 278–289 (traces up to sign,
  l. 280–282); the elliptic/parabolic/hyperbolic trichotomy, l. 1154–1155; Remark 3.2 and
  Theorem 3.3 with (3.9)–(3.16), l. 771–812 (the unit η, the norm −1 condition (3.15), the trace
  of the square (3.16), which Theorem 7.5 cites).
- The served pdf pp. 54–58 by `pdftotext -layout`, checked against the source for the numbered
  displays (7.1)–(7.18) and the theorem heads: same text, same numbering.

### 2. Definitions and theorems of `Challenge.lean` against the page

**Conventions.** l. 280: "Traces are taken up to sign throughout"; the trichotomy,
l. 1154: "An element of $\mathrm{PSL}(2,\mathbb R)$ is elliptic, parabolic or hyperbolic according as".
The unit's group is `SL(2, ℤ)` with every PSL identity written `X = Y ∨ X = -Y` and every trace
condition written `tr M = t ∨ tr M = -t` or through `|tr M|`. Read clause by clause below.

**Definitions.**

- `IsHyp` — `2 < |tr M|`; l. 1155: "$|t| < 2$, $|t| = 2$ or $|t| > 2$, so rung $k$ is elliptic exactly when". The paper's object, sign-free. Clean.
- `IsBdryFix` — a real `r` with `c r + d ≠ 0` and `(a r + b)/(c r + d) = r`: a finite real fixed
  point of the Möbius map. For hyperbolic `M ∈ SL(2, ℤ)` one has `c ≠ 0`, so the two fixed points of
  `M` on the boundary are both finite and both caught; the definition is the paper's endpoint
  notion `z_±` (l. 2231: "$$b \;=\; c \qquad\Longleftrightarrow\qquad z_+ z_- \;=\; -1, \tag{7.5}$$"). Clean.
- `axis` — the points `z ∈ ℍ` with `(Re z − r₁)(Re z − r₂) + (Im z)² = 0` for two distinct
  boundary fixed points: the semicircle on `[r₁, r₂]`, i.e. the geodesic joining the endpoints. For
  hyperbolic `M` this is the paper's axis; for non-hyperbolic `M` it is empty or degenerate, and
  every use in the unit is at a hyperbolic matrix (`Threads M` under `hM`; `InvertedOnAxis` at a
  conjugate of a hyperbolic `M`). Clean.
- `Threads` — `∃ γ : SL(2, ℤ), γ • i ∈ axis M`; l. 2210: "when $[M] = [M^{-1}]$, and it *threads the orbit of $i$* when the axis of one — equivalently of"
  and l. 2211: "every — representative meets $\mathrm{PSL}(2,\mathbb Z)\cdot i$." The orbit
  `SL(2, ℤ) • i` equals PSL(2, ℤ)·i (−1 acts trivially). The definition reads the axis of the given
  matrix; "one — equivalently every — representative" is delivered by `ra_070_threads_class`.
  Clean.
- `Reciprocal` — `∃ g, g M g⁻¹ = M⁻¹ ∨ g M g⁻¹ = −M⁻¹`; l. 2209: "projects to the order-$2$ cone point of $X(1)$. A hyperbolic class $[M]$ is called *reciprocal*"
  and l. 2210: "when $[M] = [M^{-1}]$". Equality of PSL(2, ℤ) conjugacy classes, with the sign
  clause. Clean.
- `HasSymmRep` — some conjugate `g M g⁻¹` is a symmetric matrix; l. 2244: "> *(iii) $[M]$ contains a symmetric matrix;*".
  The PSL class of `[M]` is `{±g M g⁻¹}`, and `X` is symmetric iff `−X` is, so the sign is
  immaterial. Clean.
- `InvertedOnAxis` — some conjugate `N = g M g⁻¹`, some `J` with `J * J = −1`, `J N J⁻¹ = ±N⁻¹`,
  and a fixed point `p ∈ ℍ` of `J` on `axis N`; l. 2246: "> *(iv) some representative is inverted by an involution of the group whose fixed point lies on"
  and l. 2247: "> its axis.*". An involution of PSL(2, ℤ) lifts exactly to a `J` with `J² = −1`
  (`J² = 1` in `SL(2, ℤ)` forces `J = ±1`, the identity of PSL); "inverted" carries the sign
  clause; "representative" as a conjugate covers the class since `axis (−N) = axis N` and inversion is
  sign-blind. Clean.

**RA-069 (§7.1, (7.1)–(7.5)).**

- `ra_069_S` — `S = [[0, −1], [1, 0]]`, `|tr S| < 2`, `S * S = −1`, `S ≠ ±1`, `S • i = i`;
  l. 2208: "is the elliptic element of order $2$ of $\mathrm{PSL}(2,\mathbb Z)$ fixing the point $i$, which".
  Order 2 in PSL read as `S² = −1 ∧ S ≠ ±1`: the paper's convention. The definite article (S is the
  only order-2 element fixing i) and the projection to the cone point (l. 2209) are not carried —
  see V3-UNCARRIED. The statement says what it says; no finding.
- `ra_069_conj_inv` — (7.2) entrywise: `S M S⁻¹ = [[d, −c], [−b, a]]`, `M⁻¹ = [[d, −b], [−c, a]]`;
  l. 2215: "$$S M S^{-1} \;=\; \begin{pmatrix} d & -c \\ -b & a\end{pmatrix}," and
  l. 2217: "M^{-1} \;=\; \begin{pmatrix} d & -b \\ -c & a\end{pmatrix}, \tag{7.2}$$". The page's M is
  "of determinant $1$" (l. 2213) inside a section on PSL(2, ℤ) ("Throughout this section", l. 2204);
  `SL(2, ℤ)` is the paper's object. Clean.
- `ra_069_symm_iff` — `S M S⁻¹ = M⁻¹ ↔ b = c`, exact in `SL(2, ℤ)`; l. 2219: "so that, as an identity of matrices,". Clean.
- `ra_069_neg_reading` — from `S M S⁻¹ = −M⁻¹`: `a = d = 0`, `b = −c`, `M = ±S`, `|tr M| < 2`;
  l. 2224: "$a = d = 0$ and $b = -c$, hence $M = \pm S$, which is elliptic, so for hyperbolic $M$ the two". Clean.
- `ra_069_psl_reading` — for `IsHyp M`, `(S M S⁻¹ = M⁻¹ ∨ S M S⁻¹ = −M⁻¹) ↔ b = c`; l. 2225: "readings of (7.3) coincide. The fixed points of $M$ solve". The PSL reading with its sign clause.
  Clean.
- `ra_069_fixed_points` — every finite real fixed point solves `c r² + (d − a) r − b = 0`, for any
  `M`; l. 2227: "$$c\,z^2 \,+\, (d-a)\,z \,-\, b \;=\; 0, \tag{7.4}$$". Restricted to real `r`, which
  for the hyperbolic `M` of the passage is every fixed point; stated without the hyperbolic
  hypothesis (more general in `M`), and the printed claim is delivered by this theorem itself. Clean.
- `ra_069_root_product` — `IsHyp M`, two distinct fixed points: `c ≠ 0 ∧ r₁ r₂ = −b/c`; l. 2229: "whose root product is $-b/c$; therefore". `IsHyp` and distinctness are the passage's standing
  setting (the endpoints of a hyperbolic `M`), not the hard step: `c ≠ 0` is the conclusion, not a
  hypothesis. Clean.
- `ra_069_b_eq_c` — (7.5) at a hyperbolic `M` with its two endpoints; l. 2231 (quoted above). Clean.
- `ra_069_through_i` — `r₁ r₂ = −1 ↔ {−1/r₁, −1/r₂} = {r₁, r₂}` and `r₁ r₂ = −1 ↔ i ∈ axis M`;
  l. 2233: "and $z_+z_- = -1$ says precisely that the endpoint pair is preserved by $z \mapsto -1/z$, that" and l. 2234: "is, that the axis passes through $i$.". Lean's `−1/0 = 0` differs from the
  page's `−1/0 = ∞`; at an endpoint `0` both readings make the set equality false (the other
  endpoint would need `r² = −1` or would equal `0`), so the junk value changes no truth. Clean.
- `ra_069_axis_i` — for `IsHyp M`, `i ∈ axis M ↔ b = c`; l. 2252: "which the axis passes through $i$ itself is (7.3) together with (7.5).". Clean.

**RA-070 (Theorem 7.1).**

- `ra_070_equivalences` — for `IsHyp M`, `TFAE [Threads M, Reciprocal M, HasSymmRep M, InvertedOnAxis M]`;
  l. 2236: "> **Theorem 7.1 (the reciprocity equivalences).** *For a hyperbolic class $[M]$ of" and
  l. 2239: "> *(i) the axis of some — hence of every — representative passes through a point of the orbit". Hypothesis: hyperbolic only, the page's. (i) is read at the given representative; with
  `ra_070_threads_class` the "some — hence every" clause is delivered. (ii), (iii), (iv) per the
  definitions above. No hard step assumed. Clean.
- `ra_070_threads_class` — for `IsHyp M`, `Threads (g M g⁻¹) ↔ Threads M` for every `g`, and
  `Threads (−M) ↔ Threads M`; l. 2239 (quoted above), with l. 2210–2211. Every representative
  `±g M g⁻¹` is reached by the two clauses (the second applied at the hyperbolic `g M g⁻¹`, an
  immediate corollary). Clean.

**RA-072 (Example 7.3).**

- `ra_072_det` — `det [[5, 2], [2, 1]] = 1`; l. 2296: "> $$M \;=\; \begin{pmatrix} 5 & 2 \\ 2 & 1\end{pmatrix}, \qquad \operatorname{tr} M = 6, \tag{7.9}$$". Clean.
- `ra_072_half_turns` — for `M = [[5, 2], [2, 1]]` and `σ₂ = T² S T⁻²`: `tr M = 6`, `M` symmetric,
  `S² = −1`, `S • i = i`, `S M S⁻¹ = M⁻¹` exactly, `σ₂ = [[2, −5], [1, −2]]`, `tr σ₂ = 0`,
  `σ₂² = −1`, `σ₂` fixes `2 + i`, `σ₂ M σ₂⁻¹ = ±M⁻¹`, `σ₂ S = [[−5, −2], [−2, −1]] = −M`, and the
  two have equal images in `PSL(2, ℤ)`; l. 2299: "> \sigma_2 \;=\; T^2 S T^{-2} \;=\; \begin{pmatrix} 2 & -5 \\ 1 & -2\end{pmatrix}",
  l. 2300: "> \ \ (\text{trace } 0,\ \text{fixing } 2+i), \tag{7.10}$$", l. 2302: "> $$\sigma_2\,\sigma_1 \;=\; \begin{pmatrix} -5 & -2 \\ -2 & -1\end{pmatrix} \;=\; -M",
  l. 2303: "> \;=\; M \ \text{ in } \mathrm{PSL}(2,\mathbb Z). \tag{7.11}$$". Hand checks: `T² S = [[2, −1], [1, 0]]`, times `T⁻² = [[1, −2], [0, 1]]` gives `[[2, −5], [1, −2]]`;
  `(2(2+i) − 5)/((2+i) − 2) = (−1 + 2i)/i = 2 + i`. "Inverted by the two involutions" (l. 2297) is
  carried with the sign clause for σ₂ and exactly for S (which the page's (7.3) gives as matrices).
  The pivots sentence (l. 2304) is not carried — see V3-UNCARRIED. Clean.

**RA-073 ((7.12), Theorem 7.4).**

- `ra_073_symmetric_core` — for integers `t, a, b`: `det [[a, b], [b, t − a]] = 1 ↔ a(t − a) − b² = 1`,
  and that `↔ (2a − t)² + (2b)² = t² − 4`; l. 2312: "$a(t-a) - b^2 = 1$, that is, when" and
  l. 2314: "$$(2a-t)^2 \,+\, (2b)^2 \;=\; t^2 - 4. \tag{7.12}$$". The page's `d` is fixed by the
  trace as `t − a` (l. 2311: "d\end{smallmatrix}\right)$ of trace $t$ and determinant $1$ exists exactly when"). Clean.
- `ra_073_even_leg` — `(t² − 4) % 4 ∈ {0, 1}` and every two-square representation of `t² − 4` has an
  even leg, for every integer `t`; l. 2316: "Since $t^2-4 \equiv 0$ or $1 \pmod 4$ and never $2$ or $3$, the even leg of any representation". `Int.emod` by `4` is non-negative, so `{0, 1}`
  excludes `2, 3`. Stated for all `t ∈ ℤ` (more general), the printed claim delivered by the theorem
  itself. Clean.
- `ra_073_criterion` — for `t : ℕ`, `3 ≤ t`: some `M` with `tr M = ±t` threads iff
  `∃ s b, t² − 4 = s² + (2b)² ∧ b ≠ 0`; l. 2320: "> **Theorem 7.4 (the threading criterion).** *Let $t \ge 3$ be an integer. Some class of trace" and l. 2322: "> $$t^2 - 4 \;=\; s^2 + (2b)^2, \qquad b \ne 0, \tag{7.13}$$". The trace is
  read up to sign, the class through a representative (class-invariance by `ra_070_threads_class`),
  the quantifier on `(s, b)` existential over `ℤ` as printed ("is solvable in integers", l. 2323).
  Clean.
- `ra_073_odd` / `ra_073_even` — (7.13)-solvable `↔` `t² − 4` (odd `t`) resp. `(t² − 4)/4` (even
  `t`) a sum of two squares of naturals; l. 2324: "> $$t \text{ odd}: \ t^2-4 \ \text{ a sum of two squares}; \qquad" and l. 2325: "> t \text{ even}: \ \tfrac{1}{4}(t^2-4) \ \text{ a sum of two squares}; \tag{7.14}$$". `ℕ` subtraction is exact at `t ≥ 3`, `ℕ` division by `4` exact at even `t`;
  naturals vs integers in the two squares changes nothing (squares). Clean.
- `ra_073_two_squares` — for each parity, the sum-of-two-squares condition `↔` every prime
  `q ≡ 3 (mod 4)` has even `padicValNat` in the relevant quantity; l. 2326: "> *equivalently again, by the two-squares theorem [16], no prime $\equiv 3 \pmod 4$ divides" and l. 2327: "> the relevant quantity to an odd power.*". The relevant quantity is positive at `t ≥ 3`
  (`t² − 4 ≥ 5`, `(t² − 4)/4 ≥ 3`). With the two parity theorems the printed chain
  (7.13) ⇔ (7.14) ⇔ two-squares form is delivered link by link. Clean.

**RA-074 (Theorem 7.5).**

- `ra_074_witness` — for `u ≥ 1`, `t = u² + 2`: the four links of (7.15), `u ≠ 0`, and `u² = t − 2`;
  l. 2348: "> $$t^2-4 \;=\; (t-2)(t+2) \;=\; u^2\bigl(u^2+4\bigr) \;=\; (u^2)^2 + (2u)^2, \tag{7.15}$$"
  and l. 2349: "> *so (7.13) is solvable with witness $(s,b) = (u^2, u) = (t-2, \operatorname{Tr}\eta)$,". `b = u ≠ 0` is (7.13)'s side condition; `s = u² = t − 2` is the first equality of the witness;
  `b = Tr η` is carried by `ra_074_trace_eta`. Clean.
- `ra_074_trace_eta` — for integers `u ≥ 1`, `v`, natural `D` with `u² − D v² = −4`, the conjugates
  `η, η' = (u ± v√D)/2` have product `−1`, sum `u`, and `η² + η'² = u² + 2`; l. 2346: "> containing the traces of Theorem 3.3, $t$ being the trace of $\eta^2$ for the unit" and
  l. 2347: "> $\eta = \tfrac12(u + v\sqrt D)$ of norm $-1$ —*". The hypothesis is the norm condition
  itself in the paper's own form (l. 805: "$$u^2 - v^2 D \;=\; -4, \qquad\text{i.e.}\qquad u^2 + 4 \;=\; v^2 D, \tag{3.15}$$"),
  not the conclusion. Stated for any `(u, v, D)` solving it rather than only the fundamental unit of
  a fundamental discriminant (more general; the printed instance is a specialization). Clean.
- `ra_074_threads` — for `u ≥ 1`, some `M` with `tr M = ±(u² + 2)` threads; l. 2350: "> and every such trace threads. The pivot arithmetic and the floor arithmetic are the same two". Clean.

**RA-077 (Example 7.7).**

- `ra_077_fifteen` — `t − 2 = 13`, `t + 2 = 17`, both prime `≡ 1 (mod 4)`, neither a square,
  `13 = 2² + 3²`, `17 = 1² + 4²`, `15² − 4 = 221 = 13 · 17 = 11² + (2 · 5)²`; l. 2398: "> **Example 7.7 (the traces $15$ and $39$).** At $t = 15$ and $t = 39$ the numbers $t-2$ and",
  l. 2399: "> $t+2$ are themselves primes $\equiv 1 \pmod 4$, and neither is a perfect square:", l. 2403: "> | $15$ | $13 = 2^2+3^2$ | $17 = 1^2+4^2$ | $221 = 13\cdot 17$ | $(11,5)$ |". The witness `(s, b) = (11, 5)` read in the (7.13) form `s² + (2b)²`. Clean.
- `ra_077_thirtynine` — the same for `t = 39`: `37 = 1² + 6²`, `41 = 4² + 5²`, `1517 = 37 · 41 = 29² + (2 · 13)²`;
  l. 2404: "> | $39$ | $37 = 1^2+6^2$ | $41 = 4^2+5^2$ | $1517 = 37\cdot 41$ | $(29,13)$ |". Arithmetic:
  `841 + 676 = 1517`, `39² = 1521`. Clean.
- `ra_077_gaussian` — `(2 + 3i)(1 − 4i) = 14 − 5i` in `ℤ[i]`, `14² + 5² = 221`, `221` odd, and in every
  integer representation `x² + y² = 221` exactly one of `x, y` is even; l. 2409: "> $$(2+3i)(1-4i) \;=\; 14 - 5i, \qquad 14^2 + 5^2 \;=\; 221, \tag{7.18}$$", l. 2410: "> and the even coordinate is forced rather than lucky: $221$ is odd, so exactly one coordinate",
  l. 2411: "> is even in *every* representation.". (7.17) is carried in `ra_077_fifteen`. Clean.

**Sign convention, clause by clause.** Every PSL identity in the unit carries its sign clause
(`Reciprocal`, `InvertedOnAxis`, `ra_069_psl_reading`, σ₂'s inversion and the `PSL` image equality
in `ra_072_half_turns`); every identity the page prints "as an identity of matrices" is exact
(`ra_069_conj_inv`, `ra_069_symm_iff`, `ra_072_det`, S's inversion of `M` in `ra_072_half_turns` —
the page's (7.3) at `b = c = 2`); every trace condition on a class is `tr = t ∨ tr = −t`
(`ra_073_criterion`, `ra_074_threads`) or through `|tr|` (`IsHyp`, `ra_069_S`,
`ra_069_neg_reading`); order 2 in PSL is `X² = −1` (`ra_069_S`, `InvertedOnAxis`,
`ra_072_half_turns`). Each is the paper's own convention (l. 280–282, l. 2223).

**The trap.** No theorem carries a hypothesis the page does not state: the hypotheses in the unit are
hyperbolicity (`IsHyp`, the page's "hyperbolic" / "$t \ge 3$"), the endpoint pair (`IsBdryFix`, `r₁ ≠ r₂`,
the page's `z_±`), the norm equation (the page's "of norm $-1$"), the example's defining equalities
(`hM`, `hσ`), and the parity/range of `t`. None is a hard step of its theorem.

**The sanctioned deviation (Theorem 8.10, RC-11)** does not bear on this unit.

**V3-CLEAN** — every definition and every theorem of `Challenge.lean` says what the page says.

**V3-UNCARRIED (report only; scope is the wall's).** Printed formal statements in §7.1–§7.2 that no
theorem of the unit carries:

- `V3-UNCARRIED` §7.1 l. 2208–2209 — "the elliptic element of order $2$ … fixing the point $i$" as the
  unique such element, and l. 2209: "projects to the order-$2$ cone point of $X(1)$. A hyperbolic class $[M]$ is called *reciprocal*" — descriptive; `ra_069_S` carries the properties, not the uniqueness or
  the cone point.
- `V3-UNCARRIED` §7.1 proof of Theorem 7.1, (7.6)–(7.7) — l. 2271: "for every $k$: *every* element conjugating $M$ to $M^{-1}$ is an involution with fixed point on" — a claim stated in the
  proof, stronger than Theorem 7.1 (iv); belongs with Proposition 7.2.
- `V3-UNCARRIED` §7.1 Proposition 7.2 with (7.8), l. 2283–2288 — l. 2283: "> **Proposition 7.2 (two pivots per period).** *Let $[M]$ be a primitive reciprocal class. The" and l. 2288: "> reciprocal geodesic passes through exactly two points of the orbit of $i$ per period.*".
- `V3-UNCARRIED` §7.1 Example 7.3, l. 2304 — "> The two pivots of Proposition 7.2 are here $i$ and $2+i$, and the class is the product of the": that `i` and `2 + i` lie on the axis of `M`
  (they do: the axis is the semicircle on `[1 − √2, 1 + √2]`, centre 1, radius √2) is not stated;
  `ra_072_half_turns` carries the fixing and the product, not the on-axis clause.
- `V3-UNCARRIED` §7.2 l. 2357–2370, (7.16) — l. 2361: "$$t^2 - 4 \;=\; (t-2)\,n^2, \tag{7.16}$$" for `t + 2 = n²`, and l. 2363–2364: at `t = 7, 34` the threading classes are exactly the squares of the
  trace-3 and trace-6 classes, `(LR)²` and `(L²R²)²` (l. 2366).
- `V3-UNCARRIED` §7.2 Proposition 7.6, l. 2377–2387 — l. 2377: "> **Proposition 7.6 (the classification of threading traces).** *Over $3 \le t \le 200$," the 33 traces and the 14/4/15 split.
- `V3-UNCARRIED` §7.2 l. 2395 — "The two smallest traces outside both families are not anomalies, and what they are is visible in": that 15 and 39 are the two smallest threading traces outside
  both families (a range claim; `ra_077_*` carry only that `t ∓ 2` are non-squares at 15 and 39).
- `V3-UNCARRIED` §7.2 Theorem 7.5, l. 2345–2346 — "a family containing the traces of Theorem 3.3":
  the containment is carried in essence by `ra_074_trace_eta` (`Tr η² = u² + 2` for any η of norm −1);
  the Theorem 3.3 traces themselves belong to §3.

(The Verification paragraphs, l. 2277–2279, 2290–2293, 2337–2340, 2353–2355, 2389–2393, are machine
records, not formal statements; not listed.)

### 3. `Solution.lean`

- Imports, pasted: `import Mathlib` (l. 1) — the only import line. `open scoped MatrixGroups UpperHalfPlane`
  and `namespace RootAtlas.Reciprocity` as in the Challenge.
- The seven restated definitions: Challenge l. 40–72 and Solution l. 29–61 extracted to
  `units/Reciprocity/scratch/V3/defs-challenge.txt` and `defs-solution.txt` (33 lines each);
  `diff` output `units/Reciprocity/scratch/V3/defs.diff`, empty, exit 0 — byte-identical.
- The 26 theorem statements: extracted from `theorem <name>` to `:= by` in both files
  (`scratch/V3/stmts.py`): 26 and 26, no name missing, no text differing, no extra theorem.
- Local notation, instances, attributes, `axiom`, `sorry`, `admit`, `native_decide`,
  `implemented_by`: none (`/usr/bin/grep` over `Solution.lean`, exit 1, no line).
- One further `def`, `ra_aux_F` (l. 290): `c (Re² z + Im² z) + (d − a) Re z − b`, a helper whose zero
  set is proved equal to `axis M` for hyperbolic `M` (`ra_aux_mem_axis`); it redefines no paper
  object and enters no statement.

`V3-CLEAN` on `Solution.lean`.

PART-1-CLOSED 2026-11-23T17:43:50Z

## Part 2 — the marks and the notes

PART-2-OPENED 2026-11-23T17:43:55Z — `V3-NOTES.md` sha256 `1815632337de456c7a6c565e9464781d543a58b737acb6877532f4f6f72dcdec`, equal to the brief's.

Record files opened in part 2 (digests read between PART-2-OPENED and 2026-11-23T17:45:07Z): `RootAtlas/Reciprocity/formalization.yaml`
`0e2bddc2…` and `build/UNITS-tier-ii.md` `deaba8bf…`, both equal to V3-NOTES' cut; the `seats/d0/ra-section.md`
rows for RA-071, RA-075, RA-076 (to place the part-1 uncarried items). The source digest has not
moved since any record file's cut (`4467dd95…` throughout), so no quote needed re-location.

### (a) The legs and their marks

- `V3-MARK L:RA-069 — route: printed · beyond: false — agrees with the manifest` (and with the unit
  block, P / N). `Solution.lean` proves (7.2)–(7.3) entrywise, the `−M⁻¹` reading by the page's own
  `a = d = 0`, `b = −c`, `det` step, (7.4) from the fixed-point equation, the root product by Vieta on
  two distinct roots, and the axis clause through the zero set of `c|z|² + (d − a) Re z − b`, which is
  the root-product computation written on ℍ. `ra_069_fixed_points` holds for every `M` with no
  hyperbolic hypothesis, which is the page's own generality (l. 2213: any `M` of determinant 1), so not
  beyond.
- `V3-MARK L:RA-070 — route: other · beyond: false — agrees with the manifest` (and the unit block,
  O / N). The page's cycle is Step 1 (iii) ⇔ (i at `i`), Step 2 (i) ⇒ (ii), (iv) by `J = γ S γ⁻¹`,
  Step 3 (ii) ⇒ (i) geometrically (endpoint swap, a fixed point on the axis, `g² = 1`, torsion in
  `ℤ/2 * ℤ/3` conjugate into a factor [13], [15]). `Solution.lean` runs (i) ⇔ (iii) by transporting the
  axis equation under conjugation, (iii) ⇒ (iv) at `J = S`, `p = i`, (iv) ⇒ (ii) by conjugating `J`
  back, and (ii) ⇒ (iii) by a trace computation (`g M = M⁻¹ g` forces `tr g = 0`, so `g² = −1`) and a
  torsion lemma through the fundamental domain (`ModularGroup.exists_smul_mem_fd`) instead of the
  free-product theorem — another argument for the hard step. The TFAE states exactly (i)–(iv).
- `V3-MARK L:RA-072 — route: printed · beyond: false — agrees with the manifest` (computation of
  (7.9)–(7.11) as printed; unit block P / N).
- `V3-MARK L:RA-073 — route: printed · beyond: false — agrees with the manifest` (the page's matrix
  `[[(t + s)/2, b], [b, (t − s)/2]]` and Theorem 7.1 (i) ⇔ (iii); the two-squares form through mathlib's
  `Nat.eq_sq_add_sq_iff`, the theorem the page cites as [16]; `ra_073_even_leg` for every `t ∈ ℤ` states
  the page's mod-4 fact, which the page does not restrict either; unit block P / N).
- `V3-MARK L:RA-074 — route: printed · beyond: false — agrees with the manifest` (the threading clause
  by `[[u² + 1, u], [u, 1]]`, which is Theorem 7.4's construction at the printed witness
  `(s, b) = (u², u)`; `ra_074_trace_eta` for every integer solution of `u² − D v² = −4` is the page's "the
  unit … of norm −1" with `u` the `u` of `t = u² + 2`, not a fundamental-unit restriction the page
  imposes at this locus; unit block P / N).
- `V3-MARK L:RA-077 — route: printed · beyond: false — agrees with the manifest` (computation; unit
  block P / N).

No leg in §(a) is `HELD`. Every V3-MARK agrees; none differs.

**Placement of the part-1 V3-UNCARRIED items** (from `seats/d0/ra-section.md` l. 93, 97, 98): Proposition
7.2 with (7.8) and the proof-internal (7.7) claim are leg **RA-071** ("OPEN — BEYOND THE AGREED SCOPE",
A-local, tier (iii), dev heavy) — no theorem of this unit touches it; the pivots sentence of Example 7.3
(l. 2304) leans on it. (7.16) at `t = 7, 34` is **RA-075** and Proposition 7.6 is **RA-076**, both grade C,
"REPRODUCED-PENDING" — computations, outside this unit's theorems; l. 2395's "two smallest" sits with
RA-076's range. Theorem 7.5's "a family containing the traces of Theorem 3.3" is placed with RA-022
(unit LevelLaw) by V1 item 6 and V2 l. 52. The cone-point and uniqueness wording of l. 2208–2209 is
recorded as not claimed by V2 l. 31 (spec §6). All report-only; scope is the wall's.

### (b) The notes

- `_UNIT-RA-Reciprocity.md:20` (GRADE-QUESTION, RA-074 threading clause) — settled as a statement:
  V1 (l. 39, 54) reads the clause faithful through the unit's `Threads`/`axis`/`IsBdryFix`, V2 green,
  and part 1 here finds it the page's. The GRADE itself (table A vs A-local) is still open: ERRATA
  l. 11 records A-local, while `UNITS-tier-ii.md` l. 63 still reads `A` — for the level above (the
  design table's owner; a grade is the wall's word).
- `_UNIT-RA-Reciprocity.md:140` (`ra_074_trace_eta` for every integer solution) — settled: V1 l. 39
  (not beyond; every solution with `u ≥ 1` is a unit of norm −1), V2 l. 52, and the RA-074 mark above.
- `_V1-RA-Reciprocity.md:39` — settled (same as above; the family clause placed at RA-022).
- `_V1-RA-Reciprocity.md:54` — settled (faithful as stated; the grade, as in the first note, is for the level above).
- `_V2-RA-Reciprocity.md:31` (`ra_069_S`, the cone point not claimed) — settled as scope; part 1 lists
  it as V3-UNCARRIED, report only, for the wall.
- `_V2-RA-Reciprocity.md:36` (`ra_069_fixed_points` on real fixed points) — settled; part 1 reads the
  same (every fixed point of the passage's hyperbolic `M`; the theorem needs no hyperbolic hypothesis).
- `_V2-RA-Reciprocity.md:52` (`ra_074_trace_eta`) — settled; "containing the traces of Theorem 3.3"
  is RA-022's.
- `BUILD-LOG.md:74` (ROUTE-NOTE RA-070, the fundamental-domain torsion lemma; the axis fixed point of
  `J` not used) — agrees with the mark `other`. Not using the on-axis clause in (iv) ⇒ (ii) is sound: it
  is a hypothesis there, and (iii) ⇒ (iv) still produces it (`p = i` on the axis by `ra_069_axis_i`).
  The call is the manifest's, already made; nothing open.
- `BUILD-LOG.md:75` (no route note for the printed legs) — agrees with every `printed` mark above;
  nothing open.

### (c) The errata and candidates lines

- `ERRATA-design-v0.3.md:11` (RA-074 graded A, should be A-local) — open on the table: the unit table
  (`UNITS-tier-ii.md` l. 63) still reads `A`. For the level above / the wall (grade). The statement
  is unaffected.
- `CANDIDATES…addendum-2-units.md:21` (RC-23, "an element" → "a non-identity element" at l. 1154–1155)
  — bears on `IsHyp`'s cited locus but on no statement of this unit: the unit reads only the
  hyperbolic clause (`2 < |tr|`) and the elliptic one (`|tr| < 2`), and `±1` (trace ±2) enters no
  theorem. Open for the wall as a prose candidate; nothing for this unit.
- `CANDIDATES-root-atlas-2026-11-23.md:20` (RC-07, Theorem 7.1's equivalence at G(5), §7.3–§7.4) —
  outside this unit's sections (leg RA-N5). One observation for whoever holds it: this unit's proof of
  (ii) ⇒ (iii) runs through `SL(2, ℤ)`'s fundamental domain and a trace step, not through the page's
  group-independent Step 3, so it gives no Lean transport to G(5). Open for RA-N5 / the wall.

Part 2 changes nothing in the part-1 reading: **V3-CLEAN** stands.

## Scan

- Unit scan over `lean-papers/RootAtlas/Reciprocity/` (2026-11-23T17:45:11Z): no output line; exit 1.
- Self-scan of this file (before this section was appended, 2026-11-23T17:45:11Z): `0`, exit 1.
- Self-scan of this file as finished (2026-11-23T17:45:27Z): `0`, exit 1.
