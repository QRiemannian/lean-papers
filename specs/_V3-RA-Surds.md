edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T17:24:09Z
challenge_sha256: 545f08584f475d0e4c24fd1cb551c50fc0483b9b79cfa4cca82bd9951459d2a6 — equal to V₂'s signature (frozen; checked 2026-11-23T17:24:09Z)
solution_sha256 (read, not signed here): 59f5ed9736bc67c9f920d8fb19098021ba263969929dabe0bafca3c389bc056f

# V₃ — the row-independent pass for unit RA-Surds (`RootAtlas/Surds`)

## Part 1 — own reading (paper + Challenge.lean + Solution.lean only)

Files opened before PART-1-CLOSED: the served source `B1-PUB.md` (by line range), `RootAtlas/Surds/Challenge.lean`, `RootAtlas/Surds/Solution.lean`. Nothing else (the served pdf was digested, not dumped: no page was needed — every quote below is from the source).

### 1.1 The sections the unit covers (from the docstrings' loci), read whole

- §2.1 (l. 333–434) whole: (2.1)–(2.7), Prop 2.1 with proof, Prop 2.2, Remark 2.3, Prop 2.4 + Table 2.1.
- §2.3 (l. 494–554) whole: Tables 2.3–2.5, Props 2.6–2.7, the R2-d paragraph, the R5-b note.
- §2.5 (l. 636–709) whole, for Remark 2.12: Theorem 2.10, Prop 2.11 + Table 2.8, Remark 2.12.
- §4.4 (l. 1312–1364) whole: (4.10)–(4.12), Prop 4.9, Cor 4.10, Remark 4.11; with Prop 4.1 (l. 1163–1171) and Theorem 4.5 (l. 1236–1245) for the notation Cor 4.10 leans on.
- §5.5 (l. 1654–1740) whole, for Remark 5.11: Prop 5.8, Cor 5.9, Prop 5.10, Remark 5.11; with §5.1 (l. 1395–1441) for S, T of (5.2).
- §9.2 (l. 3043–3118) whole: Theorem 9.1, Remark 9.2, Prop 9.3, Remark 9.4; with §9.1 (9.1)–(9.2).
- Conventions: §1.5 (l. 278–315) — traces up to sign, ℓ = 2 arccosh(|t|/2), φ the golden ratio (l. 291–292); §2.2 (2.12) for D₀ and f.

### 1.2 Definitions — the paper's object, or a neighbour?

- `gap` — the paper's object. l. 353: "$$\gamma(m) \;=\; \sqrt{4 - \lambda_m^{\,2}} \;=\; 2\sin(\pi/m); \tag{2.2}$$". The Lean takes the first expression with λ_m = 2cos(π/m) inline (l. 338: "$$\lambda_q \;=\; 2\cos(\pi/q), \qquad q \ge 3 \tag{2.1}$$"), so "= 2 sin(π/m)" stays a theorem (`ra_006_gap`). At m = 2 the inline λ_2 = 0 is the paper's own order-2 elliptic trace (l. 1171). CLEAN.
- `H` — the paper's object, literal. l. 357: "$$H(m) \;=\; \prod_{k=1}^{\lceil m/2\rceil - 1} 2\sin(k\pi/m). \tag{2.3}$$". `Finset.Icc 1 (⌈(m:ℚ)/2⌉₊ − 1)` is the printed index range. CLEAN.
- `IsFundDisc` — the standard positive fundamental-discriminant predicate; the D₀ of l. 363–367 / (2.12). NOTE (not a finding): it admits D = 1 (1 ≡ 1 mod 4, squarefree), which is not the discriminant of a quadratic field — a neighbour larger by the one value 1. It makes no theorem of the unit easier: every use pairs it with t² − 4 = f²D₀ at |t| > 2 or with a named value (5, 8, 12, 13, 24), and t² − 4 = f²·1 has no solution with |t| > 2, so D₀ = 1 is unreachable in every statement; in `ra_006_conductor` an extra admissible D could only make uniqueness harder, not easier. CLEAN as used.

### 1.3 Theorems, against the page

- `ra_006_gap` — l. 353 (2.2), at every order m ≥ 2. Sign: λ_m enters squared. CLEAN.
- `ra_006_conductor` — existence and uniqueness of (f, D₀) with 0 < f, t² − 4 = f²D₀, |t| > 2. The page presupposes this pair (l. 363: "**The traveling mechanisms.** There are three. **M-V1** is the eigenvalue gap $\sqrt{t^2-4}$ at", continuing at l. 364: "a hyperbolic class of integer trace $t$, which factors through the conductor $f$ and the" and l. 365: "fundamental discriminant $D_0$ of the field the class generates,"). Sign-free in t (|t| > 2, t²). CLEAN.
- `ra_006_eigen_gap` — l. 367: "$$\sqrt{t^2-4} \;=\; f\sqrt{D_0}; \tag{2.4}$$". The hypothesis `hfD` is the definition (2.12) of f and D₀, not the statement's hard step (existence/uniqueness are carried by `ra_006_conductor`). CLEAN.
- `ra_008_prod_sin` — l. 380: "> $$\prod_{k=1}^{m-1} 2\sin(k\pi/m) \;=\; m \tag{2.6}$$", m ≥ 2 as the proposition's head. CLEAN.
- `ra_008_fold` — l. 382: "> $$H(m) \;=\; \sqrt m \quad (m \text{ odd}), \qquad H(m) \;=\; \sqrt{m/2} \quad (m \text{ even})." CLEAN.
- `ra_008_deg` — l. 384: "> *In particular $H(m)$ is the square root of an integer at every order, so" and l. 385: "> $\deg_{\mathbb Q} H(m) \le 2$ for every $m$.*". The Lean adds `IsIntegral ℚ (H m)`, which is what makes the `minpoly` degree bound non-vacuous (an `IsIntegral`-free `natDegree ≤ 2` would hold trivially for a transcendental, minpoly = 0); stronger than the page and said so in the docstring. CLEAN.
- `ra_010_coincidence` — l. 417: "> $$2\cos(\pi/4) \;=\; 2\sin(\pi/4) \;=\; \sqrt 2, \tag{2.11}$$", plus γ(4) = H(4) = √2 from l. 416: "> whatever, the defining trace, the fixed-point gap and the half-product are one number:". CLEAN.
- `ra_010_triple_unique` — l. 416 (above) with l. 415: "> **Remark 2.3 (order 4 is the unique triple coincidence).** At order $4$, and at no other order". The Lean reads the triple as λ_m = γ(m) ∧ γ(m) = H(m), over all m ≥ 2, as an iff. The page's "whatever" is unbounded; m ≥ 2 is the range of orders. CLEAN.
- `ra_010_cos_eq_sin` — l. 419: "> $\cos$ and $\sin$. Uniqueness here is unbounded, since $2\cos(\pi/m) = 2\sin(\pi/m)$ already" / l. 420: "> forces $m = 4$. Four separate checks of the coincidence returned true, $4$ of $4$ [App. A].". CLEAN.
- `ra_011_separation` — l. 423: "> the field discriminant agree exactly when the conductor $f = 1$, and differ whenever $f > 1$.". "Differ whenever f > 1" is the contrapositive given 0 < f (forced: f = 0 would make t² − 4 = 0). CLEAN.
- `ra_011_table` — l. 426: "> **Table 2.1.** *The seats of $X(1)$ with $f > 1$ in the range $t \le 12$.*". The Lean quantifies the caption over the whole hyperbolic range 3 ≤ t ≤ 12 (positive representatives of traces up to sign; t ≤ 2 is not hyperbolic, l. 447–448), for every admissible (f, D₀), and names exactly the four printed rows. CLEAN.
- `ra_011_rows`, `ra_011_returns` — the four rows l. 430–433; the t = 10 row prints √96 and √24 unsimplified and the Lean asserts nothing about them beyond the row. CLEAN.
- `ra_014a_forced` — l. 545: "> $$H(2n) \;=\; \sqrt{2n/2} \;=\; \sqrt n \;=\; H(n), \tag{2.15}$$", all odd n (n = 1 included, where both sides are the empty product 1). CLEAN.
- `ra_014a_forced_instances` — l. 546: "> *by (2.7). Hence R3-a $\leftrightarrow$ R3-b and R5-a $\leftrightarrow$ R5-b are identities and". CLEAN.
- `ra_014a_sqrt2_torsion` — rows R2-a, R2-b, R2-c (l. 507–509). CLEAN.
- `ra_014a_involution` — l. 511: "| R2-e | the fixed point of the involution $t \mapsto \sqrt{4-t^2}$ | (2.11) | torsion, self-dual |". The page names no domain; [0, 2] is the one on which t ↦ √(4 − t²) is an involution (it is the image of [−2, 2] and is mapped onto itself), and E-8 (l. 573) reads the same involution on the elliptic range with fixed point √2. CLEAN.
- `ra_014a_only_there` — l. 514: "> R2-e are one point — $G(4)$'s order-$4$ cone point — reached by four descriptions that coincide" / l. 515: "> only there, the coincidence being (2.11). No other surd in the atlas has a torsion seat". "Coincide" read as all together (γ = H = λ): correct, since γ = H alone also holds at m = 3 (l. 403). The fourth description (R2-e, a number, not order-indexed) enters through `ra_014a_involution` (its fixed point is √2) and `ra_014a_sqrt2_torsion` (the three equal √2 at m = 4). The second sentence is not carried (V3-UNCARRIED below). CLEAN for what it states.
- `ra_014a_sqrt2_traveling` — l. 510 (R2-d) and l. 519: "$X(1)$'s own $t = 6$ disc-$8$ closed geodesic, of length $4\log(1+\sqrt 2) = 3.52549\ldots$,". Anchors 1 ± √2 are the fixed points of z ↦ (5z + 2)/(2z + 1) (the Lean's real-division convention at z = −1/2 gives 0 ≠ −1/2, so no spurious root). ℓ = 2 arccosh(|t|/2) at t = 6 (l. 283–284). The interval [3.52549, 3.52550) is the printed truncation. Sign: the representative M has trace +6, a sign choice the page itself makes by printing M. CLEAN.
- `ra_014a_sqrt3` — rows R3-a … R3-d (l. 528–531). R3-d is carried as disc 12 at f = 1, ℓ = 2 log(2 + √3) and N(2 + √3) = +1; that 2 + √3 is the FUNDAMENTAL unit, and "the geodesic through ρ", are not stated (V3-UNCARRIED). CLEAN for what it states.
- `ra_014a_sqrt5` — rows R5-a, R5-b, R5-c (l. 538–540); φ = `Real.goldenRatio` = ½(1 + √5) is the paper's φ (l. 291–292, (9.2) l. 3010). ℓ = 2 arccosh(3/2) = 4 log φ. CLEAN.
- `ra_014b_r3e` — l. 532: "| R3-e | the elliptic weight $1/(3\sqrt 3) = L(1,\chi_{-3})/\pi$ | the elliptic scalar of the trace formula at $m = 3$ | torsion |". A nontrivial character mod 3 is unique, so χ ≠ 1 picks χ₋₃. The identity is carried; the identification with the trace formula's elliptic scalar is not (V3-UNCARRIED). CLEAN for what it states.
- `ra_014b_r5d` — l. 541: "| R5-d | the field discriminant of $\mathbb Q(\sqrt 5)$, through $L(1,\chi_5) = 2\log\varepsilon/\sqrt 5$ | M-V2 | traveling |". (ℤ/5)ˣ is cyclic of order 4, so χ ≠ 1 ∧ χ² = 1 picks the one quadratic character, χ₅; ε = φ by Table 2.2 row t = 3 (l. 455), which the Lean writes in. CLEAN.
- `ra_019_h10` — l. 704: "> $$H(10) \;=\; \sqrt{10/2} \;=\; \sqrt 5 \;=\; 2.2360679774997896964\ldots \tag{2.24}$$" as a half-open interval on the printed nineteen decimals. CLEAN.
- `ra_041_sq` — l. 1322: "$$\lambda_q^{\,2} \;=\; 4\cos^2(\pi/q) \;=\; 2 + 2\cos(2\pi/q). \tag{4.11}$$", q ≥ 3. CLEAN.
- `ra_041_rational_iff`, `ra_041_values` — l. 1329: "> $$\lambda_q^{\,2} \in \mathbb Q \iff q \in \{3,4,6\}, \qquad\text{with}\qquad" and l. 1330: "> \lambda_3^{\,2} = 1, \quad \lambda_4^{\,2} = 2, \quad \lambda_6^{\,2} = 3. \tag{4.13}$$"; l. 1328: "> **Proposition 4.9.** *For integers $q \ge 3$,*". CLEAN.
- `ra_042a_term_by_term` — l. 1349: "> *the first rung of the floor being the elliptic generator of the Hecke group. Hence $q \in \{3,4,6\}$" / l. 1350: "> corresponds to $p \in \{1,2,3\}$ term by term, and the two enumerations — the orders $q$ at which". The Lean carries the "Hence … term by term" clause as the solution set of the numeric equation p = λ_q² over q ≥ 3 and squarefree p ≥ 1 (the p of Theorem 4.5, l. 1236). It does NOT carry (4.14)'s own reading — l. 1347: "> Hecke order of a floor are related by*" — the relation between the level and the Hecke order OF ONE FLOOR (Γ₀(p)⁺ = G(q)), nor the first rung being the elliptic generator; that group-level content is Theorem 4.5's identification and is reported as V3-UNCARRIED, not as a finding: the Lean statement is on the page, it is the clause the docstring names, and nothing in it is made easier by the omission.
- `ra_042a_one_enumeration` — l. 1351: "> $\lambda_q^{\,2}$ is rational, and the levels $p$ at which the first rung is elliptic — are the same". The level side "the first rung is elliptic" is read as √p < 2 — the paper's own equivalence, l. 1164: "> $\Gamma_0(p)^{+}$ is elliptic if and only if $\sqrt p < 2$, that is, if and only if" — which is definitional given the first rung's trace √p ((4.1), l. 1152) and the trichotomy of l. 1155: "$|t| < 2$, $|t| = 2$ or $|t| > 2$, so rung $k$ is elliptic exactly when". The order side is read as "p = λ_q² for some q ≥ 3", which for integer p is the image under (4.14) of the q with λ_q² ∈ ℚ. The neighbour is declared in the docstring and assumes no hard step. CLEAN.
- `ra_054_square_trace` — l. 1731: "> than any statement about commensurability. The element $TST$ of trace $2\lambda_q$ has a square of" and l. 1733: "> $$\operatorname{tr}\bigl((TST)^2\bigr) \;=\; 4\lambda_q^2 - 2, \tag{5.34}$$". S, T are the matrices of (5.2) (l. 1413–1415), so TST is the paper's own representative and "trace 2λ_q" is its sign; tr((TST)²) is sign-free. CLEAN.
- `ra_054_values` — l. 1734: "> which is $6$ at $q = 4$ and $10$ at $q = 6$, both integers, but" and l. 1735: "> $$4\varphi + 2 \;\notin\; \mathbb Z \tag{5.35}$$". The Lean also states (M 5 ^ 2).trace = 4φ + 2, which the page implies by (5.34) with λ_5 = φ ((9.2), l. 3010). CLEAN.
- `ra_054_no_integer_representative` — l. 1738: "> $\Gamma_0(p)^{+}$ is reached; and the block is not repairable by any choice of representative," / l. 1739: "> since the trace is a conjugation invariant.". The Lean: no SL(2, ℝ)-conjugate of (TST)² equals ±N for an integer N of determinant 1. The conjugators are det-1 real matrices (PSL(2, ℝ)-conjugacy, the paper's ambient) and the ± is the sign convention of PSL(2, ℤ) classes. CLEAN.
- `ra_097_two_routes` — l. 3103: "> $$\varphi + \varphi^{-1} \;=\; \sqrt 5 \qquad\text{and}\qquad" / l. 3104: "> \varphi^{2} - \varphi^{-2} \;=\; \sqrt 5 \tag{9.12}$$", with the two sources named (H(5), √(3² − 4)) as the proposition names them (l. 3101–3102). CLEAN.
- `ra_097_factor` — l. 3106 (9.13). CLEAN.
- `ra_097_seam_iff` — l. 3107: "> *the two expressions in (9.12) are equal if and only if*" and l. 3108: "> $$\varphi - \varphi^{-1} \;=\; 1, \qquad\text{i.e.}\qquad \varphi^2 - \varphi - 1 \;=\; 0. \tag{9.14}$$". Proved more generally than printed (over a variable x ≠ 0, where the iff has content; at the constant φ both sides are true). Allowed: the printed statement is the immediate corollary at x = `Real.goldenRatio` (φ ≠ 0) of this same named theorem. The first iff over ℝ needs x + x⁻¹ ≠ 0, which holds for every real x ≠ 0. CLEAN (beyond the print, declared).
- `ra_097_vieta` — l. 3112: "> **Remark 9.4 (one polynomial, two readings).** For a monic quadratic $x^2 - sx + n$ the roots" / l. 3113: "> have sum $s$ and product $n$. Step 3 of Theorem 9.1 reads the product alone: $\lambda_5$ is a". Over any field, given the split form — that is what "the roots" presupposes. CLEAN.
- `ra_097_sum_reading` — l. 3115: "> $\varphi - \varphi^{-1} = \varphi + \varphi'$ once $\varphi\varphi' = -1$, and that sum is $s = 1$.". φ′ = `Real.goldenConj` = ½(1 − √5). CLEAN.
- `ra_097_silver_open` — l. 3116: "> A unit of norm $-1$ with another trace, $1 + \sqrt 2$ for instance, would not close the seam; the". Norm −1, trace 2 ≠ 1, and the seam equation u² − u⁻² = u + u⁻¹ failing at u = 1 + √2. CLEAN.

**The sign convention, clause by clause.** Integer traces enter as |t| > 2 or through t² (`ra_006_*`, `ra_011_separation`); tabulated traces are the positive representatives the tables print (`ra_011_table`, `ra_014a_*`); lengths are 2 arccosh(|t|/2) at the printed positive t; matrix statements use the paper's own printed representatives (M of R2-d; TST from (5.2)) and every class-level claim is sign-free (tr of a square) or carries ± explicitly (`ra_054_no_integer_representative`). No statement fixes a sign the page leaves free.

**The trap.** No statement assumes its own hard step: the hypotheses are definitions ((2.12) in `ra_006_eigen_gap`, `ra_011_separation`, `ra_011_table`), the character's identification (`ra_014b_*`), the split form Vieta's statement presupposes (`ra_097_vieta`), or the range (m ≥ 2, q ≥ 3, odd n, squarefree p ≥ 1, x ≠ 0). The one sanctioned deviation of the paper's scope (Theorem 8.10, RC-11) does not touch this unit.

V3-CLEAN — no statement or definition of `Challenge.lean` says something other than the page (one definitional note on `IsFundDisc` at 1.2; the floor reading of (4.14) is reported as uncarried, not as a finding).

### 1.4 V3-UNCARRIED (report only; scope is the wall's — items marked † lie outside the unit's declared statement list and may belong to another unit)

- V3-UNCARRIED §2.1 Prop 2.2 — l. 403: "> $2 \le m \le 12$, $\gamma(m) = H(m)$ at $m = 3$ and at $m = 4$ and at no other order:*", with (2.9) l. 406: "> $$\deg_{\mathbb Q}\gamma(m) \;=\; 1,\,2,\,2,\,4,\,1,\,6,\,4,\,6,\,2,\,10,\,4, \tag{2.9}$$" and (2.10) l. 408. The two equalities of (2.8) are carried in pieces (`ra_014a_sqrt3` at m = 3, `ra_010_coincidence` at m = 4); the bounded exclusion, the degree list and (2.10) are not. †
- V3-UNCARRIED §2.1 (2.5) — l. 372: "$$L(1,\chi_D) \;=\; \frac{2\,h(D)\log\varepsilon_D}{\sqrt D}, \tag{2.5}$$" (cited [3]); used only at its two instances in `ra_014b_*`. †
- V3-UNCARRIED §2.3 Prop 2.6, second sentence — l. 515: "> only there, the coincidence being (2.11). No other surd in the atlas has a torsion seat" and l. 516: "> determined four times over.*" (a statement over Tables 2.3–2.5).
- V3-UNCARRIED §2.3 Table 2.4 R3-d — l. 531: "| R3-d | $X(1)$ at $t = 4$, disc $12$: the geodesic through $\rho$, $\ell = 2\log(2+\sqrt 3)$, $\varepsilon = 2+\sqrt 3$, $N(\varepsilon) = +1$ | M-V1 $=$ M-V2 at $f = 1$ | traveling |": that 2 + √3 is the fundamental unit of ℚ(√3), and the geodesic passing through ρ (only N = +1 is carried).
- V3-UNCARRIED §2.3 Table 2.4 R3-e — l. 532: the mechanism "the elliptic scalar of the trace formula at $m = 3$" (only the L-value identity is carried, and that one is NEEDS-DEVELOPMENT).
- V3-UNCARRIED §2.3 Table 2.5 R5-c — l. 540: "the systole" (that the t = 3 class is X(1)'s systole) is not carried; the values are. †
- V3-UNCARRIED §2.3 Table 2.5 R5-e — l. 542: "| R5-e | the Lagrange–Hurwitz spectrum minimum | M-V3 | traveling |".
- V3-UNCARRIED §2.3 the R2-d paragraph — l. 520: "whose surd carries the conductor $f = 2$, and the surfaces $X(1)$ and $G(4)$ are commensurable." (commensurability not carried); and R2-d's "the disc-$8$ class" (l. 510) read as M's own fixed-point form 2x² − 4xy − 2y² (content 2, primitive part of discriminant 8) — only "f = 2 over D₀ = 8 at t = 6" is carried.
- V3-UNCARRIED §2.5 Theorem 2.10 — l. 643 (2.18), l. 645 (2.19), l. 647: "> $$[\,\mathbb Q(\lambda_q):\mathbb Q\,] \;=\; 2 \iff q \in \{4,5,6\}. \tag{2.20}$$", with (2.21)–(2.22). †
- V3-UNCARRIED §2.5 Prop 2.11 + Table 2.8 + (2.23) (l. 680–695). †
- V3-UNCARRIED §2.5 Remark 2.12 — l. 705: "> recomputed to $40$ decimal places, is a fourth Hecke group sharing $\mathbb Q(\sqrt 5)$ with" (the G(10) sharing claim; only the value (2.24) is carried).
- V3-UNCARRIED §4.4 (4.12) Niven — l. 1324: "Niven's theorem [11] states that the only rational values of $2\cos(r\pi)$ at rational $r$ are" (cited; reached in the proof through Mathlib, not stated in the unit). †
- V3-UNCARRIED §4.4 Cor 4.10, first sentence — l. 1347: "> Hecke order of a floor are related by*" with (4.14) l. 1348 and l. 1349's "the first rung of the floor being the elliptic generator of the Hecke group": the level–order relation for one floor Γ₀(p)⁺ = G(q) (rests on Theorem 4.5's (4.8)); only its numeric shadow is carried (`ra_042a_term_by_term`).
- V3-UNCARRIED §4.4 Remark 4.11 (l. 1357–1363) — a remark of four readings; its fourth (l. 1361) is the content of Remark 5.11, which is carried. †
- V3-UNCARRIED §5.5 Prop 5.8 (signatures, (5.26)–(5.29)), Cor 5.9 ((5.30) l. 1708, (5.31) l. 1710), Prop 5.10 ((5.32) l. 1717, (5.33), and l. 1720's non-realization claim) — none carried here. †
- V3-UNCARRIED §9.2 Theorem 9.1 — l. 3045: "> **Theorem 9.1.** *The identity (9.5) holds: the parameter of $G(5)$ is the fundamental unit" and l. 3047 (9.6), with (9.7)–(9.11); and Remark 9.4's reading of it (l. 3113–3114: λ_5 a unit of norm −1). †

### 1.5 Solution.lean

- Import lines (pasted): `import Mathlib` — the one import (`/usr/bin/grep -n '^import'`: `Solution.lean:1:import Mathlib`; `Challenge.lean:1:import Mathlib`).
- Restated declarations: the three definitions `gap`, `H`, `IsFundDisc` with their docstrings, extracted from both files (19 lines each) to `scratch/V3/defs-challenge.txt` and `scratch/V3/defs-solution.txt`; `diff` output `scratch/V3/defs.diff`: empty (0 bytes, exit 0) — byte-identical.
- Theorem statements: 38 in the Challenge, 36 in the Solution, each of the 36 byte-identical from `theorem` to `:= by` (`scratch/V3/thm-stmts.diff`: "missing in solution: ['ra_014b_r3e', 'ra_014b_r5d']", "extra in solution: []", no DIFFERS line) — the two RA-014b theorems are absent, as the Solution header declares (OPEN, NEEDS-DEVELOPMENT).
- No `local notation`, `notation`, `instance`, `open`, `set_option`, `axiom`, `attribute`, `macro`, `native_decide`, `implemented_by` or `sorry` in the Solution (grep: the one hit is the word "notation" inside a docstring, l. 925). No `def` redefines a paper object; helpers are `aux_…` lemmas. `Real.arcosh` is Mathlib's (unfolded as log(x + √(x² − 1)) in the proofs), not a local definition. Nothing empties a hypothesis.
- V3-CLEAN for Solution.lean.


PART-1-CLOSED 2026-11-23T17:29:53Z

## Part 2 — the marks and the notes

PART-2-OPENED 2026-11-23T17:29:54Z — `V3-NOTES.md` sha256 `1fa603eda9e146d1cb9e2b908f464580a7540de48f542600d2bb6d0daeea5593` (equal to the brief's). `formalization.yaml` sha256 `b55b9ae7eaa60856cc6bca3eb71f1b43da83aacf49ecd7e00328201dc69a0b75` (equal to the notes'). Opened after: `formalization.yaml` (by the notes' quotation), `specs/RA-006.md` and `specs/RA-042a.md` (headers and the D₀ note, by grep), and the header lines of specs whose loci carry part 1's † items.

### 2.1 V3-MARK, per leg of §(a) (route judged from the printed proof beside the shape of the proof in `Solution.lean`)

- V3-MARK RA-006 — route: printed · beyond: false — agrees with the manifest. (2.2) by cos² + sin² = 1 and sin(π/m) ≥ 0 (the evident derivation of the printed equality); (2.4) from (2.12); the (f, D₀) pair by the squarefree decomposition (`Nat.sq_mul_squarefree`) — the page prints no proof of either, and the Lean takes the standard one. The ∃! states what the page's definite articles presuppose, not more.
- V3-MARK RA-008 — route: printed · beyond: false — agrees. (2.7) follows the printed proof step for step: the pairing k ↦ m − k (`aux_reflect`), the self-paired middle factor 2 sin(π/2) = 2 at even m, m = H² resp. m = 2H². (2.6) is "classical" on the page, no proof printed; the Lean uses the norm of ∏(1 − ζ^k) = m over a primitive m-th root — the classical proof.
- V3-MARK RA-010 — route: printed · beyond: false — agrees. The page's reason (π/4 the fixed point of θ ↦ π/2 − θ) is the Lean's: sin(π/2 − π/m) = sin(π/m) and injectivity of sin on [−π/2, π/2] give π/m = π/4.
- V3-MARK RA-011 — route: printed · beyond: false — agrees. Separation "by (2.4)" is the Lean's rewrite by `ra_006_eigen_gap` and cancellation of √D₀ > 0; the table is a case check over t = 3..12 through uniqueness of (f, D₀) — the table's own content, no printed proof.
- V3-MARK RA-014a — route: printed · beyond: false — agrees. (2.15) "by (2.7)" is `ra_008_fold`; "coincide only there" goes through (2.11)'s cos = sin; the rest are evaluations. `ra_014a_involution` states the involution the table names, on its natural domain — not beyond. (The design's unit block carries one row RA-014; the record splits RA-014a / RA-014b — the split is the record's, not a disagreement of marks.)
- V3-MARK RA-014b — route: printed · beyond: false — agrees as stated; the route cannot be judged from a proof, since none exists (STATED, OPEN; absent from `Solution.lean`, as part 1's statement diff shows). The statement side is part 1's: clean.
- V3-MARK RA-019 — route: printed · beyond: false — agrees. (2.24) through (2.7) (`ra_008_fold` at m = 10) and the printed decimals as a √-interval.
- V3-MARK RA-041 — route: printed · beyond: false — agrees. The printed proof is (4.11) + Niven (4.12); the Lean applies Mathlib's `niven_angle_eq` to 2π/q (a rational multiple of π with rational cosine, from (4.11)) and reads q off the admissible angles — the same argument, with the q-table of the proof replaced by solving q·c = 2.
- V3-MARK RA-042a — route: printed · beyond: false — agrees. The leg carries the numeric half (the spec's header: "the numeric half of the split leg RA-042"); on that half the Lean runs exactly the printed proof's last clause, "the values 1, 2, 3 of (4.13) are the three levels" (via `ra_041_rational_iff`, `aux_val3/4/6`), with p < 4 from √p < 2 for the enumeration. The printed proof's group step ((4.4) + Prop 4.1 → √p = λ_q for the floor) is not on the Lean path because the statement carried does not need it.
- V3-MARK RA-054 — route: printed · beyond: false — agrees. TST computed as [[λ, λ² − 1], [1, λ]], tr(A²) by multiplication, 4φ + 2 irrational, and conjugation invariance of the trace (`Matrix.trace_mul_comm`) — the remark's own three moves.
- V3-MARK RA-097 — route: printed · beyond: true — agrees with the manifest (`beyond_theorem: ra_097_seam_iff`); DIFFERS from the design's unit block (UNITS-tier-ii.md:18, "beyond the print" N) — I agree with the manifest: `ra_097_seam_iff` is read over a variable x ≠ 0, more than the print's statement at φ, and the printed statement is its immediate corollary at x = φ (part 1). The proof is the printed (9.13) factorization plus cancellation of x + x⁻¹ ≠ 0.

### 2.2 §(b) notes

- §(b) reads "none" (0 lines over the four files) — nothing to settle.

### 2.3 §(c) lines

- `ERRATA-design-v0.3.md:6` ("D₀ squarefree" in the design vs the print's *fundamental discriminant*) — settled in the unit: `IsFundDisc` is the fundamental-discriminant predicate (part 1 §1.2 found it the paper's object; `specs/RA-006.md` V1 line records D₀ = 8, 24, 12, 60, 140 against the squarefree kernels 2, 6, 3, 15, 35). The design text's own correction stays with the design's owner (the errata file is where it lives). Part 1's one definitional note — `IsFundDisc` admits D = 1, unreachable in every statement of the unit — is not raised by the errata line or the RA-006 spec; still open, for the unit's record (a one-line note at RA-006), non-blocking.

### 2.4 What part 2 changes in the reading of part 1 (part 1 unedited)

- Cor 4.10's floor reading (part 1 §1.4): the spec's header names it RA-042b in the Generation unit — uncarried HERE by design, carried by another unit's leg; not open for this unit.
- The † items, located by the spec headers: Prop 2.2 → RA-009 (`specs/RA-009.md` title); Theorem 2.10 → named in RA-003 / RA-016 / RA-018 specs; Prop 2.11 → RA-018; Theorem 9.1 → named in RA-004 / RA-018 specs; Prop 5.8–5.10 → named in RA-047 / RA-052a / RA-052b / RA-053 specs; Niven's rational values → RA-092. Not located (no claim either way, report only, for the wall): Prop 2.6's second sentence; R3-d's fundamental unit and "the geodesic through ρ"; R3-e's trace-formula identification; R5-c's "the systole" (likely RA-090's realization at trace 3, not checked); R5-e (Lagrange–Hurwitz); the commensurability of X(1) and G(4); R2-d's M as the imprimitive disc-8 class; Remark 2.12's "fourth Hecke group sharing ℚ(√5)".

## Scan line (2026-11-23T17:31:05Z)

- Unit scan over `lean-papers/RootAtlas/Surds/`: no output; exit 1 (clean).
- Self-scan over this file: `0`; exit 1 (clean).
- Self-scan over the four scratch files (`scratch/V3/defs-challenge.txt`, `defs-solution.txt`, `defs.diff`, `thm-stmts.diff`): `0` each.
