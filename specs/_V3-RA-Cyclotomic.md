edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T17:31:32Z
challenge_frozen: shasum -a 256 lean-papers/RootAtlas/Cyclotomic/Challenge.lean → 8024a0823ca870c18a04ed982191561cbbcb27261d26db925dae96a164761ffe (equals the brief's V₂ signature) 2026-11-23T17:31:32Z

# V₃ row-independent pass — unit RA-Cyclotomic (`RootAtlas/Cyclotomic`)

Seat: general-purpose leaf, fresh context, scoped from disk. Brief `atlas-lean/units/Cyclotomic/SEAT-V3.md` (sha256 `56aeec8ca5d27641…`). Both digests of the edition equal the brief's; `Challenge.lean` equals V₂'s signature (lines 1–2 above).

## Part 1 — my own reading (paper + `Challenge.lean` + `Solution.lean` only; Mathlib's own source consulted for one definition, named below)

### 1.1 Sections read whole, from the docstrings' loci

| section | lines of `B1-PUB.md` | why |
|---|---|---|
| §1.3 The results | l. 115–247 | (1.4), RA-003; the rest of §1.3 summarizes statements of §§3–10 carried elsewhere |
| §1.5 Notation and conventions | l. 278–315 | traces up to sign (l. 280–282), ε_D indexed by field discriminant (l. 286–287), φ vs φ-totient, Φ_q, γ(m) (l. 291–297) |
| §2 head + §2.1 Seats, mechanisms | l. 319–434 | (2.1)–(2.10), Prop 2.1–2.4, Table 2.1; RA-009, defs `fixedGap`, `halfProd` |
| §2.5 The organizing theorem | l. 636–709 | Thm 2.10, (2.18)–(2.22), Prop 2.11, Table 2.8, (2.23), Remark 2.12; RA-016, RA-018 |
| §9 head + §9.1 | l. 2988–3041 | (9.1)–(9.5); RA-095a |
| §9.2 | l. 3043–3117 | Thm 9.1, (9.6)–(9.14), Remarks 9.2, 9.4, Prop 9.3; RA-096 |
| §9.3 | l. 3119–3190 | Thm 9.5, Remark 9.6, Prop 9.7, (9.15)–(9.19); RA-100 |
| §9.4 | l. 3192–3221 | (9.20), the enumeration table; RA-101a |
| §9.5 (context only) | l. 3223–3262 | read for what §9.4's last rows lean on; no leg of this unit cites it |

The pdf was not dumped; the source was enough for every locus (no page was wanted).

### 1.2 Definitions — the paper's object, or a neighbour?

- `fixedGap` — l. 353: "$$\gamma(m) \;=\; \sqrt{4 - \lambda_m^{\,2}} \;=\; 2\sin(\pi/m); \tag{2.2}$$". Lean takes the printed right-hand form `2 * Real.sin (π / m)`. The paper's object (the page prints the equality). At m = 2 (used by (2.9)) λ₂ = 0 and both forms give 2. V3-CLEAN.
- `halfProd` — l. 357: "$$H(m) \;=\; \prod_{k=1}^{\lceil m/2\rceil - 1} 2\sin(k\pi/m). \tag{2.3}$$". Lean: `∏ k ∈ Finset.Icc 1 (⌈(m : ℝ) / 2⌉₊ - 1), 2 * Real.sin (k * π / m)`; ⌈·⌉₊ is the ceiling on the non-negative reals, so the index range is the page's (m = 2: empty product = 1 = √(2/2), as (2.7) gives). V3-CLEAN.
- `IsFundDisc` — the positive fundamental discriminants (D ≡ 1 mod 4 squarefree, or D = 4m with m ≡ 2, 3 mod 4 squarefree). The paper indexes by "field discriminant", l. 286: "Fundamental units are indexed by field discriminant, $\varepsilon_D$ denoting the fundamental unit". Every use in the unit pairs `IsFundDisc D` with `ℚ⟮λ⟯ = ℚ⟮√D⟯`, and a positive fundamental discriminant D with ℚ(√D) = K is the discriminant of K; so "field disc. = D" is carried exactly. (`IsFundDisc 1` is true, the trivial field; no theorem here touches D = 1.) V3-CLEAN.
- `IsUnitPair`, `IsFundUnit` — (x + y√D)/2 with x² − Dy² = ±4; ε = (u + v√D)/2 > 1 with every such element ± a power of ε. For a fundamental D these elements are exactly the units of the maximal order (D ≡ 1 mod 4: x ≡ y mod 2 is forced; D ≡ 0 mod 4: x is even and the element is x/2 + y√(D/4)), so `IsFundUnit D u v` is "(u + v√D)/2 = ε_D" as l. 286–287 and l. 374 ("$\varepsilon_D > 1$ its fundamental unit") use it. It is only ever applied at D ∈ {5, 8, 12}, all fundamental. V3-CLEAN.

### 1.3 Theorems, read against the page

**(1.4) and Theorem 2.10.**
- `ra_003_degree`, `ra_016_degree` — l. 645: "> $$[\,\mathbb Q(\lambda_q):\mathbb Q\,] \;=\; \tfrac12\phi(2q), \tag{2.19}$$"; l. 642: "For every integer $q \ge 3$". finrank of `ℚ⟮2cos(π/q)⟯` over ℚ, in ℚ, equals φ(2q)/2, for q ≥ 3. V3-CLEAN (the two statements are byte-identical; (1.4) at l. 122 is the same display).
- `ra_003_quadratic_iff`, `ra_016_quadratic_iff` — l. 647: "> $$[\,\mathbb Q(\lambda_q):\mathbb Q\,] \;=\; 2 \iff q \in \{4,5,6\}. \tag{2.20}$$". V3-CLEAN.
- `ra_016_trace_field` — l. 643: "> $$\mathbb Q(\lambda_q) \;=\; \mathbb Q(\zeta_{2q})^{+}, \tag{2.18}$$". Lean: for any primitive 2q-th root ζ in ℂ, the image in ℂ of `NumberField.maximalRealSubfield ℚ⟮ζ⟯` equals `ℚ⟮(λ_q : ℂ)⟯` as a subfield of ℂ. Mathlib's definition (consulted: `Mathlib/NumberTheory/NumberField/InfinitePlace/TotallyRealComplex.lean:125–126`) is the subfield `{x | ∀ φ : K →+* ℂ, star (φ x) = φ x}` — the totally real elements, which for the abelian field ℚ(ζ) is the maximal real subfield ℚ(ζ)⁺. The hypothesis "ζ primitive of order 2q" is the meaning of ζ₂q, not a hard step. V3-CLEAN.
- `ra_016_degree_list` — l. 678: "$$1,\,2,\,2,\,2,\,3,\,4,\,3,\,4,\,5,\,4. \tag{2.22}$$" at q = 3..12 (l. 676). Lean list identical. V3-CLEAN.

**Proposition 2.2.**
- `ra_009_agree_iff` — l. 403: "> $2 \le m \le 12$, $\gamma(m) = H(m)$ at $m = 3$ and at $m = 4$ and at no other order:*". Lean: for 2 ≤ m ≤ 12, `fixedGap m = halfProd m ↔ m = 3 ∨ m = 4`. The range travels with the statement, as l. 411–413 require. V3-CLEAN.
- `ra_009_values` — l. 404: "> $$\gamma(3) \;=\; H(3) \;=\; \sqrt 3, \qquad \gamma(4) \;=\; H(4) \;=\; \sqrt 2. \tag{2.8}$$". V3-CLEAN.
- `ra_009_degrees` — l. 406: "> $$\deg_{\mathbb Q}\gamma(m) \;=\; 1,\,2,\,2,\,4,\,1,\,6,\,4,\,6,\,2,\,10,\,4, \tag{2.9}$$" at m = 2..12 (l. 405). Lean reads deg as `(minpoly ℚ x).natDegree`; with every listed value ≥ 1 the statement forces algebraicity, so no vacuous reading (a non-integral x would give minpoly 0, degree 0). V3-CLEAN.
- `ra_009_halfProd_degree` — l. 407: "> *against $\deg_{\mathbb Q} H(m) \le 2$ throughout; at $m = 5$, for instance,*". "Throughout" is the m = 2..12 of l. 405; the Lean adds `IsIntegral ℚ (halfProd m)`, which makes the degree bound non-vacuous — stronger in the honest direction, said in the statement. V3-CLEAN. (The every-m version is Prop 2.1, see 1.5.)
- `ra_009_order_five` — l. 408: "> $$\gamma(5) \;=\; 2\sin(\pi/5) \;=\; 1.1755705\ldots \ (\text{degree } 4), \qquad"; l. 409: "> H(5) \;=\; \sqrt 5 \ (\text{degree } 2). \tag{2.10}$$". The truncated decimal is read as 1.1755705 ≤ γ(5) < 1.1755706 (true value 1.17557050458…). V3-CLEAN.

**Proposition 2.11, Table 2.8, (2.23).**
- `ra_018_parameters` — l. 688–690, λ_q column √2, φ, √3. V3-CLEAN.
- `ra_018_trace_fields` — trace field column ℚ(√2), ℚ(√5), ℚ(√3), as intermediate fields of ℝ/ℚ. V3-CLEAN.
- `ra_018_field_discs` — field disc. column 8, 5, 12 as (`IsFundDisc D` ∧ ℚ(λ_q) = ℚ(√D)); see `IsFundDisc` above. V3-CLEAN.
- `ra_018_traces_disc8`, `_disc5`, `_disc12` — l. 686: "| group | $\lambda_q$ | trace field | field disc. | $X(1)$ traces realizing that discriminant (traces $t \leq 40$) | $\lambda_q = \varepsilon$? |". Lean: each listed (t, f) is a trace of SL(2, ℤ) with t² − 4 = f²·D, and every t with 3 ≤ t ≤ 40 and t² − 4 = f²·D for some f is in the list. "Realizing discriminant D₀" is (2.4), l. 367: "$$\sqrt{t^2-4} \;=\; f\sqrt{D_0}; \tag{2.4}$$" — with D fundamental, t² − 4 = f²D says exactly that the field discriminant of the class is D and the conductor f. Sign convention: traces up to sign (l. 280), read by the positive representative; |t| ≤ 2 cannot give t² − 4 > 0, so restricting to 3 ≤ t loses nothing. The existence clause ∃ A ∈ SL(2, ℤ) with trace t is true for every integer (Theorem 8.1) — light, but it is the page's "realized on X(1)'s trace line" (l. 681). V3-CLEAN.
- `ra_018_fund_units` — λ_q = ε? column, l. 688: "no: $\varepsilon_8 = 1+\sqrt 2$", l. 689: "yes: $\varepsilon_5 = \varphi$", l. 690: "no: $\varepsilon_{12} = 2+\sqrt 3$". Lean: `IsFundUnit 8 2 1` with (2 + √8)/2 = 1 + √2 ≠ λ₄; `IsFundUnit 5 1 1` with (1 + √5)/2 = φ = λ₅; `IsFundUnit 12 4 1` with (4 + √12)/2 = 2 + √3 ≠ λ₆. With 2.11's l. 682: "the torsion parameter is itself the fundamental unit of the traveling side" (at exactly one of the three, l. 681), the three clauses together carry "exactly one". V3-CLEAN.
- `ra_018_norms` — N(λ₄) = −2, N(λ₅) = −1, N(λ₆) = −3 (l. 688–690), as `Algebra.norm ℚ` of the generator of ℚ(λ)/ℚ — the field norm of the trace field. V3-CLEAN.
- `ra_018_norm_cyclotomic` — l. 693: "> $|N(\lambda_q)| = |\Phi_q(-1)|$, which at $q = 3,\dots,8$ gives*"; l. 694: "> $$1,\,2,\,1,\,3,\,1,\,2, \tag{2.23}$$". Lean carries the equality for 3 ≤ q ≤ 8 and the value list of |Φ_q(−1)|. V3-CLEAN.

**§9.1.**
- `ra_095a_lambda5` — l. 3010: "$$\lambda_5 \;=\; 2\cos(\pi/5) \;=\; \tfrac12\bigl(1+\sqrt 5\bigr) \;=\; \varphi, \tag{9.2}$$". V3-CLEAN.
- `ra_095a_matrices` — (9.3), l. 3022–3024. Lean: det T = det A = 1 (not printed, true, and what puts them in SL(2, ℤ)) and T⁻¹AT = (1 1; 1 2) with the matrix inverse over ℤ (det 1, so the true inverse). V3-CLEAN.
- `ra_095a_one_class` — l. 3026: "the two matrices of (9.3) lie in one conjugacy class of $\mathrm{PSL}(2,\mathbb Z)$ and both". Lean: ∃ g ∈ SL(2, ℤ) with g⁻¹Ag = B or = −B. That is PSL(2, ℤ)-conjugacy, clause by clause the paper's own sign convention. V3-CLEAN.
- `ra_095a_traces` — l. 3027: "have trace $3$, while their fixed-point pairs are". Positive representative 3 for both. V3-CLEAN.
- `ra_095a_fixed_points` — see V3-FINDING 1 below.

**§9.2.**
- `ra_096_lambda5_fund_unit` — l. 3045: "> **Theorem 9.1.** *The identity (9.5) holds: the parameter of $G(5)$ is the fundamental unit"; l. 3047: "> $$N(\varepsilon_5) \;=\; -1. \tag{9.6}$$". Lean: `IsFundDisc 5` ∧ ∃ u v, `IsFundUnit 5 u v` ∧ λ₅ = (u + v√5)/2 ∧ N((u + v√5)/2) = −1, the norm of ℚ(ε)/ℚ = ℚ(√5)/ℚ. Discriminant-5 indexing as l. 3040–3041. The printed statement is delivered. V3-CLEAN on the statement; the mechanism Remark 9.2 attributes to the theorem is not carried — see V3-UNCARRIED (b).

**§9.3, Proposition 9.7.**
- `ra_100_unit_iff` — l. 3178: "> **Proposition 9.7 (the unit rule).** *$\lambda_q$ is a unit if and only if". "Unit" = λ and λ⁻¹ integral over ℤ, which is unit-in-the-ring-of-algebraic-integers (equivalently in the integers of ℚ(λ_q)); q ≥ 3 is the domain of (9.1). Φ_q over ℤ. V3-CLEAN.
- `ra_100_phi_iff` — l. 3179: "> $|\Phi_q(-1)| = 1$, if and only if $q$ is **not** of the form $2p^k$ with $p$ prime and". V3-CLEAN.
- `ra_100_value_two_prime_pow`, `ra_100_value_other` — l. 3181, (9.18), the two cases. The case hypotheses are the cases of the display, not hard steps. V3-CLEAN.
- `ra_100_three_groups` — l. 3183: "> $$4 = 2\cdot 2^{1}, \qquad 6 = 2\cdot 3^{1}, \qquad 5 \neq 2p^{k}, \tag{9.19}$$"; l. 3184: "> *so $q = 5$ carries the unique unit.*". Lean carries the three facts and "among q ∈ {4, 5, 6}, unit ↔ q = 5". V3-CLEAN.
- `ra_100_to_thirty` — l. 3188: "units are $q = 12, 20, 24, 28, 30$ and the non-units are"; l. 3189: "$q = 4, 6, 8, 10, 14, 16, 18, 22, 26$, every one of them of the form $2p^k$. A parity form of". Lean: on 3 ≤ q ≤ 30 the non-unit set and the even-unit set, and each non-unit is 2p^k. V3-CLEAN.

**§9.4.**
- `ra_101a_quadratic_set` — l. 3197: "$$\bigl\{\,q \ge 3 \;:\; \deg_{\mathbb Q}\mathbb Q(\lambda_q) = 2\,\bigr\} \;=\; \{4,\,5,\,6\}, \tag{9.20}$$". V3-CLEAN.
- `ra_101a_parameters` (l. 3206), `ra_101a_minpolys` (l. 3207: "| minimal polynomial | $x^2-2$ | $x^2-x-1$ | $x^2-3$ |"), `ra_101a_trace_fields` (l. 3208), `ra_101a_field_discs` (l. 3209), `ra_101a_norms` (l. 3210: "| $N(\lambda_q) = \pm\Phi_q(-1)$ | $-2$ | $-1$ | $-3$ |" — Lean: the value and value = Φ_q(−1) ∨ value = −Φ_q(−1)), `ra_101a_units` (l. 3211), `ra_101a_fund_units` (l. 3212), `ra_101a_squares` (l. 3213: "| $\lambda_q^2 \in \mathbb Q$? | yes ($=2$) | no ($=\varphi+1$) | yes ($=3$) |" — Lean: λ₄² = 2, λ₅² = φ + 1 and irrational, λ₆² = 3). Each row as printed. V3-CLEAN.

### 1.4 Findings

V3-FINDING 1 `ra_095a_fixed_points` — the paper's words, l. 3027: "have trace $3$, while their fixed-point pairs are" with l. 3029–3030 "$$\Bigl\{\varphi,\; -\varphi^{-1}\Bigr\} \qquad\text{and}\qquad" / "\Bigl\{\tfrac12(-1+\sqrt 5),\; \tfrac12(-1-\sqrt 5)\Bigr\} \tag{9.4}$$", i.e. the fixed points on ∂ℍ of the two matrices of (9.3) acting by Möbius maps — vs the Lean: `{z : ℝ | (1:ℝ) * z^2 + ((1:ℝ) - 2) * z - 1 = 0} = {φ, −φ⁻¹}` and `{z : ℝ | (1:ℝ) * z^2 + ((2:ℝ) - 1) * z - 1 = 0} = {(−1 + √5)/2, (−1 − √5)/2}`. The matrices and the action appear in no term of the statement: the coefficients c, d − a, −b are typed in by hand, and the step "fixed point of z ↦ (az + b)/(cz + d) ⇔ cz² + (d − a)z − b = 0 (cz + d ≠ 0), and ∞ is not fixed when c ≠ 0" lives only in the docstring. The statement is the roots of two named quadratics — a neighbour of the page's object, weaker than the page in that it would stand unchanged under any other (9.3). The coefficients as typed are the right ones (A: c = 1, d − a = 1 − 2, b = 1; T⁻¹AT: c = 1, d − a = 2 − 1, b = 1), so nothing false is carried; the link to the matrices is what is missing. A statement on the page's object would read, e.g., `{z : ℝ | (2 * z + 1) / (1 * z + 1) = z} = {φ, −φ⁻¹}` (and the same for (1 1; 1 2)), or with the entries read from the matrix `!![2, 1; 1, 1]` (`A 1 0 * z^2 + (A 1 1 - A 0 0) * z - A 0 1 = 0`), plus ∞ not fixed. Severity: low (the missing step is one line), but it is a definition-level neighbour by this pass's test. Report only.

No other statement says something other than the page. The sign convention (traces up to sign, PSL conjugacy up to ±) is the paper's own in every clause it appears (`ra_095a_one_class`, `ra_095a_traces`, `ra_018_traces_*`). No theorem assumes its own hard step. RC-11 (Theorem 8.10) does not touch this unit.

### 1.5 Printed formal statements in the sections read that no theorem of this unit carries (report only; scope is the wall's)

V3-UNCARRIED (a) §2.1, Proposition 2.1, l. 378–385 — l. 380: "> $$\prod_{k=1}^{m-1} 2\sin(k\pi/m) \;=\; m \tag{2.6}$$"; l. 382: "> $$H(m) \;=\; \sqrt m \quad (m \text{ odd}), \qquad H(m) \;=\; \sqrt{m/2} \quad (m \text{ even})."; l. 385: "> $\deg_{\mathbb Q} H(m) \le 2$ for every $m$.*". Not a named theorem here; `Solution.lean` proves its content privately (`ra_aux_sin_prod`, `ra_aux_H_odd`, `ra_aux_H_even`, `ra_aux_H_deg`) — the unit delivers only the m ≤ 12 slice (`ra_009_halfProd_degree`). Whether another unit carries Prop 2.1: part 2.
V3-UNCARRIED (b) §9.2, the mechanism of Theorem 9.1 — (9.8), l. 3059: "$$\mathbb Q(\sqrt 5) \;=\; \mathbb Q(\zeta_5)^{+}. \tag{9.8}$$"; (9.9), l. 3063: "$$2\cos(\pi/5) \;=\; -\bigl(\zeta_5^{\,2} + \zeta_5^{\,3}\bigr), \tag{9.9}$$"; the cyclotomic-unit sentence l. 3079–3080. Remark 9.2, l. 3096: "> not the numerical agreement — that Theorem 9.1 asserts." The printed theorem statement (l. 3045–3047) is carried; what Remark 9.2 says the theorem asserts — λ₅ is a level-5 cyclotomic unit / Gaussian period — is not carried by any statement of the unit. For the wall: either the mechanism enters as its own leg ((9.8), (9.9)), or the record says the formal leg carries the statement and not Remark 9.2's reading of it.
V3-UNCARRIED (c) §9.2, Proposition 9.3, l. 3101–3110 — (9.12) l. 3103–3104 "φ + φ⁻¹ = √5 and φ² − φ⁻² = √5", (9.13) l. 3106, and the iff (9.14) l. 3108: "> $$\varphi - \varphi^{-1} \;=\; 1, \qquad\text{i.e.}\qquad \varphi^2 - \varphi - 1 \;=\; 0. \tag{9.14}$$".
V3-UNCARRIED (d) §9.3, Theorem 9.5 (mutual exclusion), l. 3121–3128 — l. 3126: "> *(ii) $G(q)$ is arithmetic*". With its proof displays (9.15) l. 3137–3138 (invariant trace fields), (9.16) l. 3144–3145, (9.17) l. 3149: "$$N\bigl(\sqrt m\,\bigr) \;=\; -m, \tag{9.17}$$" (the last two are pure field arithmetic and could be carried without arithmeticity). Remark 9.6(b)'s "at $q = 8$ and $q = 10$ the parameter is not a unit and the group" (l. 3168) — the non-unit half is in `ra_100_to_thirty`; the non-arithmetic half is not.
V3-UNCARRIED (e) §9.4, the last three table rows — l. 3214: "| $k\Gamma = \mathbb Q(\lambda_q^2)$ | $\mathbb Q$ | $\mathbb Q(\sqrt 5)$ | $\mathbb Q$ |", l. 3215: "| $G(q)$ arithmetic? | yes | **no** | yes |", l. 3216: "| commensurable with $\mathrm{PSL}(2,\mathbb Z)$? | yes | **no** | yes |". (The field half of l. 3214 — ℚ(λ_q²) = ℚ, ℚ(√5), ℚ — is carriable without the invariant-trace-field identification; it is not carried.)
V3-UNCARRIED (f) §2.1, Remark 2.3, l. 415–420 — (2.11) l. 417 and the unbounded uniqueness, l. 419: "> $\cos$ and $\sin$. Uniqueness here is unbounded, since $2\cos(\pi/m) = 2\sin(\pi/m)$ already".
V3-UNCARRIED (g) §2.1, Proposition 2.4 and Table 2.1, l. 422–433 (the conductor separation; the four seats t = 6, 7, 10, 11).
V3-UNCARRIED (h) §2.5, Remark 2.12, (2.24) l. 704: "> $$H(10) \;=\; \sqrt{10/2} \;=\; \sqrt 5 \;=\; 2.2360679774997896964\ldots \tag{2.24}$$" and G(10) sharing ℚ(√5) with the traveling family (l. 705–706).
V3-UNCARRIED (i) §2.5, proof-internal and prose: (2.21) l. 666 "$$\phi(2q) \;=\; 4 \iff 2q \in \{5,\,8,\,10,\,12\}. \tag{2.21}$$" (proved privately as `ra_aux_totient_small`); Step 3's "For $q \ge 7$ the degree is at least $3$" (l. 672); Theorem 2.10's prose consequence l. 648–650 (traveling surds lie in real quadratic fields, so only q ∈ {4,5,6} can share). Lowest priority: proof displays and prose, listed so the list is whole.
(§1.3 beyond (1.4) summarizes §§3–10; those statements belong to their own sections' units and are not listed here.)

### 1.6 `Solution.lean`

Import lines (pasted): `Solution.lean:1:import Mathlib` — the only import (Challenge: `Challenge.lean:1:import Mathlib`). No cross-unit import.
Restated declarations: the five definitions (`fixedGap`, `halfProd`, `IsFundDisc`, `IsUnitPair`, `IsFundUnit`) extracted from both files with docstrings stripped (`scratch/V3/extract_decls.py` → `scratch/V3/decls-challenge.txt`, `scratch/V3/decls-solution.txt`), `diff` → `scratch/V3/decls.diff`: empty, exit 0. The `open Real in` lines before `fixedGap`/`halfProd` and `namespace RootAtlas.Cyclotomic` are the same. The 41 theorem statements, each with its preceding `open … in` line, extracted the same way (`scratch/V3/extract_thms.py` → `thms-challenge.txt`, `thms-solution.txt`), `diff` → `scratch/V3/thms.diff`: empty, exit 0; 41 theorems in each file.
Meaning-changing constructs: `/usr/bin/grep` for axiom · sorry · admit · instance · notation · local · macro · syntax · set_option · attribute · native_decide · implemented_by · extern · unsafe · opaque over `Solution.lean`: no hits. No `def`/`abbrev`/`structure`/`class`/`instance` beyond the five restated definitions; helpers are `private lemma ra_aux_*` inside `section RaAux` (its `open Polynomial IntermediateField Real` is closed by `end RaAux`, l. 1377); the only local names are `set … with` abbreviations inside proofs (l. 432, l. 1517). V3-CLEAN.

PART-1-CLOSED 2026-11-23T17:36:31Z
(The quote check `scratch/V3/check_quotes.py` ran over this part before the close: 52 quotes, one reported miss at l. 3207, which is the checker's regex running past a `")` and not a miss — `/usr/bin/grep -n -F` finds that row at l. 3207 and the norm row at l. 3210.)

## Part 2 — the marks and the notes

PART-2-OPENED 2026-11-23T17:36:36Z
V3-NOTES.md sha256: 324d6a11cdd9f34414fd2d4c2d7bd656b0a7809ef04c5fc4aef75cfdd3c22c11
(Equals the brief's digest. Record files opened in part 2: `V3-NOTES.md`; `lean-papers/RootAtlas/Cyclotomic/formalization.yaml`; `atlas-lean/build/UNITS-tier-ii.md` and `atlas-lean/CLAIM-INVENTORY-root-atlas-v0.2.md` / `v0.3.md` by `grep` for the homes of the part-1 uncarried items; `Solution.lean` re-read at the proof bodies for the route judgments. The source's digest has not moved since the record files were cut — every file names `4467dd95…` — so no quote needed the moved-print check.)

### 2.1 The marks

The rule I read the marks by, stated once: **route: printed** when the Lean proof follows the printed proof, or, where the page prints only a display, evaluates that display directly; **route: other** when the page prints a proof and the Lean takes another argument (*hard*), or the page prints no argument for a statement and the Lean supplies a substantive one the page does not contain (*soft*). **beyond: true** only when a theorem's statement says more than the printed statement (the pipeline brief's sense, `BRIEF-2026-11-23-unit-pipeline.md` l. 22: "a statement proved more generally than printed"); stronger evidence for the printed statement is not beyond.

V3-MARK RA-003 — route: printed · beyond: false — agrees with the manifest. (1.4) is proved in §2.5; `ra_003_*` reuse `ra_aux_lam_finrank` / `ra_aux_quadratic_iff`, Theorem 2.10's Step 1 (λ = ζ + ζ⁻¹, index 2, φ(2q)) and Step 2 ((2.21)).
V3-MARK RA-009 — route: other (soft) · beyond: false — differs: Proposition 2.2 (l. 402–409) carries no proof on the page (l. 411 goes on to §2.3's √5; the Verification of l. 393–395 is Prop 2.1's). `ra_009_agree_iff` excludes the other orders by `Real.sin_le` and π < 3.15 (γ(m) < 1.3 for m ≥ 5) against H(m)² ≥ m/2 — an argument the page does not print; `ra_009_degrees` reads each γ(m) as 2cos(2πk/n) and applies the unit's degree lemma `ra_aux_gap_deg` (Thm 2.10's formula moved to n = 4m-type levels). The H half follows Prop 2.1's printed pairing (route printed on that half). Agrees with BUILD-LOG l. 198 and with ERRATA l. 13's "derived where the print computes"; the yaml mark should read `other`.
V3-MARK RA-016 — route: printed · beyond: false — agrees with the manifest. Step 1's index 2 made explicit as the ℚ-linear bijection ℚ(λ) × ℚ(λ) → ℚ(ζ) and (2.18) read off from it is a device inside the printed route; (2.21) by φ(n) ≤ 4 ⇒ n ≤ 12 and a finite check is the printed display proved; (2.22) is (2.19) evaluated.
V3-MARK RA-018 — route: other (soft) · beyond: false — differs, on one column: Proposition 2.11 has no printed proof. Its norms (minimal-polynomial constant terms, as (9.11) does at q = 5), its Φ_q(−1) values and its trace columns (a bounded decision over 3 ≤ t ≤ 40, the table's own enumeration) evaluate printed displays — printed in my rule; but the λ_q = ε? column is proved by descent on ε^ℤ (`ra_aux_fu8`, `ra_aux_fu5`, `ra_aux_fu12`, via `ra_aux_fund_units`), an argument the page never gives for ε₈ or ε₁₂ and gives differently for ε₅ (Step 3, l. 3076–3079). Agrees with BUILD-LOG l. 199.
V3-MARK RA-095a — route: printed · beyond: false — agrees with the manifest. Direct evaluation of (9.2)–(9.4); the conjugacy witness in `ra_095a_one_class` is the printed T of (9.3).
V3-MARK RA-096 — route: other (hard) · beyond: false — differs: the page proves Theorem 9.1 by Step 1 (conductor–discriminant, (9.7)–(9.8)), Step 2 (Gaussian period (9.9)) and Step 3 (|N| = |Φ₅(−1)| = 1, then minimality "a, b ≥ 1 so η ≥ φ", l. 3076–3079). The Lean takes λ₅ = φ from `Real.cos_pi_div_five` (via `ra_aux_lam5`), proves generation up to sign by descent (`ra_aux_fu5` → `ra_aux_gen5` → `ra_aux_key5`), and shares with the page only N = −1 from the constant term of (9.11). Agrees with BUILD-LOG l. 200 and ERRATA l. 13.
V3-MARK RA-100 — route: other (soft) · beyond: false — differs on route, agrees on beyond (and differs from ERRATA l. 13's "beyond the print"): Proposition 9.7 is printed for every q ≥ 3 (l. 3178–3181) with a Verification over q ≤ 30 (l. 3186) and no proof. The Lean statements are the printed statements, so nothing is beyond; the Lean proof (λ_q = ζ⁻¹(1 + η), Φ_q(Y − 1) = Y·g(Y) + Φ_q(−1), the conjugates of (1 + η)⁻¹, the expansion relations) is an argument the page does not contain — route other. What goes past the page is the evidence (every q, not q ≤ 30), not the statement.
V3-MARK RA-101a — route: other (soft) · beyond: false — differs, on one row only: (9.20) follows the page's "By the organizing theorem" (`ra_aux_quadratic_iff`); the unit row follows (9.19) through the Prop 9.7 criterion (`ra_aux_unit_iff'`); the norm row the constant terms as (9.11); but `ra_101a_fund_units` is `ra_aux_fund_units`, the same descent as RA-018's ε column, for values the §9.4 table prints without argument. BUILD-LOG l. 202 lists RA-101a as printed; by the rule above the ε row makes it other, as RA-018. If the level above prefers to mark a leg by its majority route, RA-101a is printed with a note on the ε row — say which, so RA-018 and RA-101a are marked alike.
No leg is HELD; `count_held`, `open` and `scope` are absent from `formalization.yaml` (V3-NOTES l. 7).

Part-1 finding against the marks: V3-FINDING 1 (`ra_095a_fixed_points`) does not change RA-095a's marks; it is a statement matter, not a route matter.

### 2.2 The notes, §(b)

- `_UNIT-RA-Cyclotomic.md:27` (`NumberField.discr` alternative; no definition-free λ = ε form) — settled as to faithfulness: part 1 reads `IsFundDisc D ∧ ℚ⟮λ⟯ = ℚ⟮√D⟯` and `IsFundUnit` as the paper's objects. The choice between the in-unit form and per-field `NumberField` instances stays open for the level above (a style/grade call, not a meaning call).
- `_UNIT-RA-Cyclotomic.md:62` (RA-101a's two extra rows; kΓ row's home) — the trace-field and λ_q² ∈ ℚ rows: settled, both are printed rows (l. 3208, l. 3213) and carried as printed. The kΓ row: still open, for the level above (ledger LP-05; my V3-UNCARRIED (e)).
- `_V1-RA-Cyclotomic.md:53` (Fd definitions used faithfully) — settled; V₃ concurs.
- `_V1-RA-Cyclotomic.md:68` (kΓ row with RA-101b / RA-102) — open, for the level above. One addition: the row's field half, ℚ(λ_q²) = ℚ, ℚ(√5), ℚ, is elementary and carriable in this unit without the invariant-trace-field identification; the identification kΓ = ℚ(λ_q²) itself is FAR (RA-101b, or RA-102 at q = 5).
- `_UNIT-RA-Cyclotomic.md:25`, `:26` (GRADE-QUESTION RA-018, RA-101a) — the meaning side is settled (faithful). The grade: ERRATA l. 11 records both as A-local; `formalization.yaml` still reads `grade: "A"` for L:RA-018 and L:RA-101a — open, for the coordinator (record sync to A-local, or the level above says otherwise).
- `_UNIT-RA-Cyclotomic.md:58` (field-disc clause; the t ≥ 3 lower bound) — settled: the clause is the paper's object (part 1, `IsFundDisc`); t = 2 is the parabolic value, √(t² − 4) = 0 generates no field and realizes no discriminant, and the page reads traces up to sign by their positive hyperbolic representative (l. 280) — 3 ≤ t is the page's own domain.
- `_V1-RA-Cyclotomic.md:57` ((2.22) a printed statement inside the Verification) — settled; concur.
- `_V1-RA-Cyclotomic.md:60` (Prop 9.7's lists a printed statement) — settled; concur.
- `_V1-RA-Cyclotomic.md:63` ((9.7)–(9.11), (2.21) not claimed) — (9.10) at q = 5 is carried by `ra_018_norm_cyclotomic`, (9.11) by `ra_101a_minpolys`; (2.21) is proof-internal (settled). (9.8)/(9.9): open, for the wall, tied to RC-09 — see V3-UNCARRIED (b) and §2.3.
- `_V2-RA-Cyclotomic.md:140` (kΓ, arithmeticity, commensurability rows belong to other legs) — arithmeticity and commensurability: settled, RA-101b (FAR, out of tier-ii scope; CLAIM-INVENTORY v0.3 l. 251). kΓ: open, for the level above (LP-05).
- BUILD-LOG l. 198 (RA-009) — agrees with my mark (other), differs from the yaml; the yaml mark is the coordinator's to update.
- BUILD-LOG l. 199 (RA-018) — agrees (other, on the ε column); same.
- BUILD-LOG l. 200 (RA-096) — agrees (other, hard); same.
- BUILD-LOG l. 201 (RA-100) — agrees on route (other); beyond false — the general-q proof is evidence for a general printed statement.
- BUILD-LOG l. 202 (RA-003, RA-016, RA-095a, RA-101a printed) — agrees for RA-003, RA-016, RA-095a; for RA-101a I read other on the ε row (above) — the level above's call, to be made the same way for RA-018 and RA-101a.
- BUILD-LOG l. 206 (route fields left unchanged for the coordinator) — open, for the coordinator: the yaml's `route:` lines for L:RA-009, L:RA-018, L:RA-096, L:RA-100 (and L:RA-101a by the rule) still read `printed`.

### 2.3 The lines of §(c)

- `ERRATA-design-v0.3.md:11` (RA-018, RA-101a A-local) — settled in the errata; open in the yaml (grade still "A"), for the coordinator, as above.
- `ERRATA-design-v0.3.md:13` (marks to settle at V₃) — answered: RA-100 route other, beyond false (the errata's "beyond" reads the evidence, not the statement); RA-096 route other; RA-009, RA-018 route other (soft); the kΓ row is carried by no leg — concur, still open for the level above.
- `CANDIDATES-root-atlas-2026-11-23.md:22` (RC-09, Remark 9.2's wording) — still open, for the wall. V₃'s reading supports it: the Lean carries Theorem 9.1's printed statement (values, unit, norm), and the mechanism lives in the printed proof's Steps 1–2, which the Lean does not follow (RA-096 route other). If RC-09 lands, V3-UNCARRIED (b) closes as "not a statement"; if it does not, (b) stands as a claim Remark 9.2 attributes to the theorem and no leg carries.
- `CANDIDATES-…-addendum-2-units.md:32` (kΓ row, ledger matter) — open, for the level above (LP-05 in addendum 3); concur.

### 2.4 Homes of the part-1 uncarried items (read from `UNITS-tier-ii.md` and the claim inventory)

(a) Prop 2.1 → RA-008 (Surds, in scope). (b) Theorem 9.1's mechanism → no leg; RC-09 (wall). (c) Prop 9.3 → RA-097 (Surds, in scope). (d) Theorem 9.5 → RA-098 (FAR, not in tier ii); the inventory notes its Steps 2–3 ((9.16)–(9.17)) are an A-class leg — not seated in tier ii, open for the wall; (9.22) N(√5) = −5 likewise sits with RA-102 (CITED). (e) the kΓ row → no leg (LP-05); arithmetic/commensurable rows → RA-101b (FAR). (f) Remark 2.3 → RA-010 (Surds). (g) Prop 2.4, Table 2.1 → RA-011 (Surds). (h) Remark 2.12, (2.24) → RA-019 (Surds). (i) proof-internal and prose — no home needed. So the items that no leg anywhere carries are (b), the kΓ row of (e), and the A-class half of (d).

### Scan
Unit scan (the pattern over `lean-papers/RootAtlas/Cyclotomic/`): no output, exit 1.
Self-scan (`grep -c` over this file): `0`, exit 1.

### Files written
- `lean-papers/specs/_V3-RA-Cyclotomic.md` (this file).
- Scratch, `atlas-lean/units/Cyclotomic/scratch/V3/`: `extract_decls.py`, `decls-challenge.txt`, `decls-solution.txt`, `decls.diff` (empty), `extract_thms.py`, `thms-challenge.txt`, `thms-solution.txt`, `thms.diff` (empty), `check_quotes.py`. No pdf dump was made.

V3-CLOSED 2026-11-23T17:39:08Z
