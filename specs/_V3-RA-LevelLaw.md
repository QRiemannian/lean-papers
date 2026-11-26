edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T17:32:07Z
challenge_sha256: 8fc81d7149f8f5c035b88d63d9c39604e44bb335dee62983d5475a6e409d4617 (equal to V2 signature) 2026-11-23T17:32:07Z

# V3 — the row-independent pass, unit RA-LevelLaw (`RootAtlas/LevelLaw`)

Seat: general-purpose, Opus, fresh context, a leaf. Brief `atlas-lean/units/LevelLaw/SEAT-V3.md` (sha256 `9ea41034a87808b241369778ccf787061cdc7ba541b14a414cec6a2a824c6509`, prefix equal to the dispatch's `9ea41034a87808b2`). Both edition digests equal the brief's; `Challenge.lean` equals V₂'s signature (above).

## Part 1 — my own reading (paper + `Challenge.lean` + `Solution.lean` only)

Sections read whole in the served source (from the docstrings' loci): §1.5 conventions (l. 278–315), §3.1 for the construction the unit leans on (l. 724–778), §3.2 (l. 780–850), §3.4 (l. 984–1087), §3.5 (l. 1089–1131), §6 head + §6.1 (l. 1810–1907), §6.4 (l. 2129–2184). §3.3 (Theorem 3.6) read for the cross-references only; it is not a locus of this unit.

### Definitions (five)

- `IsFundDisc` — the positive fundamental discriminants (D ≡ 1 mod 4 squarefree, or D = 4m, m ≡ 2, 3 mod 4 squarefree). The paper's object (l. 787: "Let $D$ be a fundamental discriminant whose fundamental"). It admits D = 1; every theorem that needs a real quadratic field carries `1 < D`, and in `ra_059_conductor` admitting D₀ = 1 only strengthens the uniqueness clause (32 is not a square). V3-CLEAN.
- `IsUnitPair` — x² − Dy² = ±4. For a fundamental D every such pair gives an integral (x + y√D)/2 (parity forced: D ≡ 1 mod 4 gives x ≡ y mod 2; D = 4m gives x even), and every unit of the maximal order has this form; so the pairs are exactly the units, the paper's (3.9)/(3.15) normalization (l. 805: "$$u^2 - v^2 D \;=\; -4, \qquad\text{i.e.}\qquad u^2 + 4 \;=\; v^2 D, \tag{3.15}$$"). V3-CLEAN.
- `IsFundUnit` — a unit pair with ε > 1 such that every unit is ±ε^k, k ∈ ℤ. That is the fundamental unit, and (u, v) is pinned by ε since √D is irrational for fundamental D > 1. V3-CLEAN.
- `floorN` — (√p)⁻¹ · [[np, −1], [p, 0]], exactly (3.5) (l. 755), the positive-trace representative of its PSL(2, ℝ) class. V3-CLEAN.
- `IsLargerEigenvalue` — a real eigenvalue with no real eigenvalue above it. On a hyperbolic determinant-1 real matrix of positive trace this is the paper's λ > 1 (l. 1095: "> larger eigenvalue,*"; formula (3.17)). V3-CLEAN.

### Sign convention, clause by clause

- `floorN` carries trace +n√p; every λ_N in the unit is its larger eigenvalue, the positive root ½(n√p + √(n²p − 4)) of (3.17) — the paper's own reading of N (the up-to-sign convention of §1.5, l. 280, resolved by the positive representative). Clean.
- `ra_059_fundamental_unit` (last clause) and `ra_060_companion` quantify over integer determinant-1 matrices of trace exactly +6 / +3: every PSL(2, ℤ) class of trace ±6 (±3) has such a representative, so "the trace-6 class" (l. 1881: "> $\varepsilon_8^{\,2}$, of norm $+1$, and that unit is the eigenvalue (6.3).*") is covered whole. Clean.
- `ra_060_length_reading` takes N² as the real product `floorN p n * floorN p n`, trace t > 0. Clean.
- Fundamental units are taken > 1 (`IsFundUnit`), so in the norm −1 theorems u, v > 0, matching (3.9) and (3.14). Clean.

### Theorems (thirteen)

- `ra_022_level_law` — Theorem 3.3 as printed: hypotheses = fundamental D, its fundamental unit, norm −1 (l. 790: "> *has norm $-1$, and put*"); conclusions (3.10) t = u² + 2 together with t = ε² + ε'² = Tr(ε²); (3.11) t + 2 = u² + 4 = v²D; (3.12) p squarefree with D = p·s² (= kernel(D), l. 795), the factorisation (3.4) of t + 2 and its uniqueness (l. 753); (3.13) n = v·s = v√(D/p) (l. 797); (3.14) λ_N = ε (l. 799). No hypothesis beyond the page's. V3-CLEAN.
- `ra_022_level_law_general` — the same conclusions for every (u, v) ∈ ℕ² with u² − Dv² = −4 (every norm −1 unit > 1, not only ε_D). Stronger than the print; the printed statement is delivered as the named theorem `ra_022_level_law`, and the docstring says "beyond the print". Allowed. V3-CLEAN.
- `ra_030_kernel_minimal` — Remark 3.10's minimality (l. 1028: "> kernel level $\operatorname{kernel}(D)$, in the setting of Theorem 3.3 — is the **minimal**"), against the trace equation (3.37) Qn² = t + 2, Q, n > 0, Q not required squarefree (l. 996). The Lean proves minimality for every t ≥ 3 and every solution Q; the page claims it over its searched range (l. 1030: "> trace at which admissible levels were found, over levels $N \le 60$, and **not the"; and l. 1034–1035, "the minimality of the kernel level over the stated range"). Proved more generally than printed; the printed range claim is an immediate specialization of `ra_030_kernel_minimal`. Allowed; the docstring does not mark it beyond the print (a marking matter for part 2, not a statement fault). "Admissible level" is read as a solution of (3.37), the page's own phrase "admissible level of the trace equation" (l. 1029). V3-CLEAN.
- `ra_030_not_only` — "not the only one" (l. 1030–1031) as an existential: some t ≥ 3 at which (3.37) has a solution Q ≠ p. The page's words, literally; the page's instance is t = 6, (Q, n) = (8, 1) against p = 2 (l. 1000: "> solutions at $t = 6$, namely $(Q,n) = (2,2)$ and $(Q,n) = (8,1)$. Both of the latter are"), and the statement does not pin that instance (the instance is Proposition 3.9's, listed under V3-UNCARRIED). V3-CLEAN.
- `ra_033_degree_dichotomy` — Proposition 3.13 at every t ≥ 3 with t + 2 = pn², p squarefree: (3.46) both identities; (3.47) as `adjoin ℚ {√(t+2), √(t−2)} ≤ adjoin ℚ {μ}`; "quadratic iff one of t ± 2 is a perfect square" (l. 1100–1101) as finrank 2 ↔ `IsSquare (t+2) ∨ IsSquare (t−2)` (ℕ, t ≥ 3 so the subtraction is exact); "in every other case λ_N has degree 4" (l. 1103–1104) as the last clause. `finrank` of ℚ(μ) is the degree for algebraic μ, and the theorem's own values 2 / 4 make μ algebraic. V3-CLEAN.
- `ra_033_families` — the two quadratic families of Prop 3.13: norm −1 (l. 1102: "> $t - 2 = u^2$ always and $\lambda_N = \varepsilon_D$, and in the degenerate branch $p=1$ of") with t − 2 = u², λ_N = ε_D, degree 2; p = 1 (l. 1103) with degree 2 and λ_N ∈ ℚ(√(t² − 4)). V3-CLEAN.
- `ra_033_eight` — the eight D of l. 1109 ("discriminants with $N(\varepsilon_D) = +1$ are $D \in \{12, 21, 24, 28, 33, 44, 56, 57\}$, and"), each fundamental, its fundamental unit of norm +1 (asserted, not assumed), and at t = Tr ε_D = u the floor's λ_N has degree 4 and equals √ε_D (l. 1105). The print does not state t in the proposition; t = Tr ε_D is the one reading under which λ_N = √ε_D (N² has trace t and eigenvalue λ_N²), and the page's own instance (D = 12, t = 4, l. 1110–1111) is that reading. V3-CLEAN.
- `ra_059_conductor` — Proposition 6.2's (6.8) (l. 1873), the uniqueness of 32 = f²D₀ with D₀ fundamental (l. 1874), (6.9) and (6.10) (l. 1876, 1878–1879). The order O₃₂ is carried as `Subring.closure {2√2}` in ℤ√2, characterised as the ring ℤ[ω] of every ω ∈ ℤ[√2] whose monic integer quadratic has discriminant B² − 4C = 32, and as {z : im z even} = ℤ + 2ℤ[√2]. The page's object is "the order of discriminant 32"; the Lean's encoding reads it through generators, equivalent to the page by the standard fact that a quadratic order is ℤ[ω] (stated in the docstring, not itself a theorem of the unit). ε₈ = 1 + √2 enters as ⟨1, 1⟩, the identification of l. 1827. V3-CLEAN (encoding note above).
- `ra_059_fundamental_unit` — "no unit of norm −1" (l. 1880) as: no element of O₃₂ has norm −1 (equivalent: a norm −1 element is a unit); ε₈² of norm +1; every unit of ℤ[√2] lying in O₃₂ is ±e^k with e = 3 + 2√2 (the units of O₃₂ are exactly these, conjugation preserving O₃₂); e > 1 is stated for the real 3 + 2√2 under the standard embedding; and every trace-6 class has larger eigenvalue 3 + 2√2, (6.3). V3-CLEAN.
- `ra_060_length_reading` — Remark 6.3 (l. 1902–1903): with ℓ = 2 log λ, the floor realizes 2 log ε_D = 2 Reg and N² (the X(1) record) realizes 4 Reg, and μ₂ = μ² (the doubling *is* the squaring). Reg ℚ(√D) = log ε_D by the paper's convention (l. 287) and `IsFundUnit`. Hypotheses are Theorem 3.3's (Corollary 3.5 is "under the hypotheses of Theorem 3.3", l. 841) plus the (3.4) decomposition. V3-CLEAN.
- `ra_060_companion` — l. 1907 ("> $\ell_{X(1)} = 4\ln\varphi = 4\operatorname{Reg}\mathbb Q(\sqrt 5)$ [App. A]."): φ = ε₅ (as `IsFundUnit 5 1 1` and φ = (1 + √5)/2) and every trace-3 class has 2 log λ = 4 log φ. V3-CLEAN.
- `ra_068_vacuous` — (6.27) (l. 2181) over exactly the population of l. 2136 (fundamental D, 5 ≤ D ≤ 204, norm −1), with t, p, n as in (3.4); conclusions n²p − 4 = v²D − 4 = u² and that it is a square. The page's scope, not widened. V3-CLEAN.
- `ra_068_seventeen` — "D = 17 included" (l. 2182): 17 fundamental with a norm −1 fundamental unit (5 ≤ 17 ≤ 204 is arithmetic). V3-CLEAN.

**The trap.** No theorem takes its own hard step as a hypothesis: each hypothesis set is the page's (fundamental D, its fundamental unit, the norm, and the (3.4) notation t + 2 = pn², p squarefree); norm +1 in `ra_033_eight` and `IsFundUnit` in `ra_060_companion` / `ra_068_seventeen` are conclusions. V3-CLEAN.

**Part 1, statements and definitions: V3-CLEAN** — no V3-FINDING.

### `Solution.lean`

- Imports, pasted: `import Mathlib` (l. 1 — the only import line). `Challenge.lean` imports likewise `import Mathlib`.
- Restated declarations: the five definitions extracted from each file (from the `IsFundDisc` docstring through the end of `IsLargerEigenvalue`, 30 lines each) to `units/LevelLaw/scratch/V3/decls-challenge.txt` and `decls-solution.txt`; `diff` output empty, exit 0. Byte-identical.
- The thirteen `ra_` theorem statements extracted the same way (`stmts-Challenge.txt`, `stmts-Solution.txt`, 13 each): `diff` empty, exit 0.
- Nothing redefines a paper object: the one further `def` is `llS` (the set of values (x + y√D)/2 of unit pairs), a helper over `IsUnitPair`; no `instance`, `notation`, `local`, `axiom`, `set_option`, `sorry` or `native_decide` in the file (grep, no hit); two `open Polynomial in` scopings on helper lemmas only. `decide +kernel` certificates in `ra_033_eight` / `ra_068_seventeen` are kernel-checked bounded searches. V3-CLEAN.

### V3-UNCARRIED (report only; scope is the wall's)

- V3-UNCARRIED §3.2 Remark 3.4 — l. 836: "> $$D \;=\; 40 \;=\; 10\cdot 2^2, \qquad \operatorname{kernel}(D) \;=\; 10, \tag{3.19}$$" (with ε₄₀ of norm −1 and the composite level Γ₀(10)⁺); no theorem of the unit instantiates D = 40.
- V3-UNCARRIED §3.2 / §3.4 / §6.4 the population's size — l. 1036: "> symbolic derivation; and the identity (3.11) over the $28$-member population." (also l. 2182): the count 28 of fundamental D with 5 ≤ D ≤ 204 and N(ε_D) = −1 is carried by no theorem (`ra_068_vacuous` quantifies over the population without counting it).
- V3-UNCARRIED §3.4 Proposition 3.9 — l. 999: "> trace equation (3.37) has the unique solution $(Q,n) = (5,1)$ at $t = 3$, and exactly two" (with l. 1000, the realising witnesses (3.38)–(3.39) and the content-1 form (8, −8, 1)).
- V3-UNCARRIED §3.4 Remark 3.10, second half — l. 1033: "> is false as an unquantified statement about descents from arbitrary admissible levels." (the necessity of Theorem 3.6(a) fails at an arbitrary admissible level — Proposition 3.9's level-8 witness).
- V3-UNCARRIED §3.4 Proposition 3.11 — l. 1040: "> **Proposition 3.11 (one geodesic, two levels).** *At $t = 6$ the two admissible pairs give the" (with h(8) = 2 and the common normalizer).
- V3-UNCARRIED §3.4 Proposition 3.12 — l. 1054: "> **Proposition 3.12 (the normalizer contributes no new level).** *The normalizer of" (with (3.42)–(3.44) and the list (3.45), l. 1080).
- V3-UNCARRIED §3.5 Remark 3.14 — l. 1117: "> unit of a quartic field: the halving is geometry with no number theory under it." (interpretive; the unit-of-a-quartic-field claim).
- V3-UNCARRIED §3.5 Remark 3.15 — l. 1122: "> exactly $D \in \{5, 8, 13, 53\}$; the first failure is at $D = 17$. Two distinct mechanisms" (with the D = 17 and D = 29 mechanisms).
- V3-UNCARRIED §3.5 Prop 3.13's instance — l. 1111: "$\lambda_N = \sqrt{2+\sqrt 3}$." at D = 12, t = 4 (`ra_033_eight` gives √ε₁₂ for its witnessing pair, not the explicit value; light, a Verification line).
- V3-UNCARRIED §6.1 the D = 8 instance — l. 1827: "Take $D = 8$ in Theorem 3.3. Then $\varepsilon_D = 1 + \sqrt 2$ has $(u,v) = (2,1)$ and norm $-1$," (`IsFundUnit 8 2 1` stated nowhere in the unit; `ra_059_conductor` uses ⟨1, 1⟩ under this name).
- V3-UNCARRIED §6.1 Proposition 6.1 — l. 1843: "> $$\ell_{X(1)} \;=\; 2\operatorname{arccosh}(6/2) \;=\; 4\ln(1+\sqrt 2) \;=\; 3.525494348\ldots," (with (6.5)–(6.7)).
- V3-UNCARRIED §6.4 Remark 6.9 — l. 2137: "> $D \in \{5, 8, 13, 53\}$ and fails first at $D = 17$, by Remark 3.15. Leg 2 needs every elliptic".
- V3-UNCARRIED §6.4 Proposition 6.10 — l. 2157: "> $$n \;=\; n_0(p) \qquad\text{and}\qquad n_0(p)\sqrt p \;<\; t_{\min}(p). \tag{6.25}$$" (with (6.22)–(6.24) and the list (6.26), l. 2172).

Note, not uncarried: Corollary 3.5 (l. 841–846) is carried by corollary — the floor eigenvalue ε_D by `ra_022_level_law`, the X(1) eigenvalue ε_D² and both readings (eigenvalue: halve the lengths) by `ra_060_length_reading`; the membership N² ∈ PSL(2, ℤ) it reads through is Proposition 3.1's (§3.1), outside this unit's loci.

PART-1-CLOSED 2026-11-23T17:37:39Z

## Part 2 — the marks and the notes

PART-2-OPENED 2026-11-23T17:37:44Z

`V3-NOTES.md` sha256 `71f8ce59c5bed0f9ac8ae4feac22e53a13a816a03cc8739d281e06846b8a86e8` — equal to the cut. `formalization.yaml` sha256 `8523225d05b06e17b1625601d6fefb8d7c1fba8aa9e54ec758174d4486c47892` — equal to the notes' cut. Read beside them: `Solution.lean`'s proofs (whole, for the route), `ERRATA-design-v0.3.md` and `corrections/chosen-set.json` (grep for RA-060 / RC-12 / RC-15 only).

### (a) The marks

- V3-MARK RA-022 — route: printed · beyond: true — agrees with the manifest (and with the design block's Y / P). The Lean follows Steps 1–3: the kernel by `Nat.sq_mul_squarefree`, (3.11) by the norm identity, the eigenvalue as (√(t+2) + √(t−2))/2 = ½(n√p + √(n²p − 4)), which is (3.17), with √(t+2) = v√D and √(t−2) = u, which is (3.18). Beyond is `ra_022_level_law_general`; the print is delivered by `ra_022_level_law`.
- V3-MARK RA-030 — route: other · beyond: true — differs from the manifest (route printed · beyond false) and from the design block (N / P). Why: (1) route — the print gives no argument for the minimality, only a search (l. 1030: "> trace at which admissible levels were found, over levels $N \le 60$, and **not the"; and l. 1035: "> over the stated range; the descent identity (3.22) of Theorem 3.6(a), which is a two-line", the range of l. 1034's "the minimality of the kernel level"); the Lean proves it by an argument the page does not print (Q's squarefree part equals p by uniqueness of the squarefree decomposition, so Q = p·s² ≥ p). `ra_030_not_only` is closed by a witness the page does not print: t = 7, p = 1, n₀ = 3, Q = 9, n = 1 (`Solution.lean` l. 820–821), not the page's t = 6, p = 2, Q = 8 (l. 1000). (2) beyond — `ra_030_kernel_minimal` holds for every t ≥ 3 and every solution of (3.37); the page claims minimality over its searched range. The printed claim is an immediate specialization, so the statement is allowed (part 1 stands, no finding); the mark is what differs. The beyond mark turns on one open question, below (RC-12): if the wall lifts Rem 3.10's range qualifier as idle, `beyond: false` becomes right.
- V3-MARK RA-033 — route: printed · beyond: false — agrees with the manifest, with its route_note confirmed by reading: (3.46) and (3.47) are the page's own steps (μ and μ⁻¹ added and subtracted); the degree clauses go through the minimal polynomial and the ℚ-linear independence of 1, √(t+2), √(t−2), √(t²−4) — the content of the page's "hence" from (3.47), packaged differently; the eight certificates replace the page's computed Verification. Statement no larger than the print.
- V3-MARK RA-059 — route: printed · beyond: false — agrees with the manifest and its route_note: (6.8)–(6.10) and the y-even description of O₃₂ are the page's; the no-norm −1 argument runs mod 4 where the page runs mod 8 (same shape); the generator clause goes through Mathlib's Pell fundamental solution (3, 2) for x² − 2y² = 1 where the page reads it off (6.10) and the absence of norm −1 — another argument for that one clause, which the route_note already names.
- V3-MARK RA-060 — route: printed · beyond: false — agrees. μ = ε_D by the RA-022 eigenvalue lemma, μ₂ = μ² by the eigenvalue of the square, the lengths by ℓ = 2 log λ (l. 1902); the companion t = 3 computes φ² as the trace-3 eigenvalue directly where the page cites App. A.
- V3-MARK RA-068 — route: printed · beyond: false — agrees. (6.27) is a linear combination of (3.4), (3.10) and (3.15), the page's "the identity (3.11) makes the condition vacuous"; D = 17 by the certificate (u, v) = (8, 2).

### (b) The notes

- `_UNIT-RA-LevelLaw.md:83` (RA-030 conjunct dropped; "`beyond: false` stands") — the conjunct: settled (the Challenge states minimality only, which is the print's wording; part 1 clean). "`beyond: false` stands": still open, for the wall — my reading is beyond: true on the range dimension (see the RA-030 mark), independent of the dropped conjunct.
- `_V1-RA-LevelLaw.md:36` (the first conjunct is not printed; drop it or rule the leg beyond) — settled by M's drop (M-2 revision, V1-GREEN); the residual beyond question is the one above, for the wall.
- `_V1-RA-LevelLaw.md:43` (carry the discriminant of O₃₂) — settled: the revised `ra_059_conductor` carries it as the existence of a discriminant-32 monic quadratic for 2√2 and "every ω of discriminant 32 generates ℤ[2√2]" — a different form from the ⟨16, 2⟩ suggestion, same content; it rests on the standard fact that a quadratic order is ℤ[ω] (docstring, not a theorem) — an encoding note, not open.
- `_V1-RA-LevelLaw.md:68` with l. 69–72 (RA-033 / RA-059 / RA-068 graded A carry definitions; RA-030 carries none) — settled by `ERRATA-design-v0.3.md:8` (A-local).
- `_V1-RA-LevelLaw.md:73` (RA-060 graded A-local [Len] carries the Fd-class definitions too; key list narrower than its definitions) — still open, for the design record's keeper (the errata file names RA-033, RA-059, RA-068 at l. 8, not RA-060's key list; grep for RA-060 in `ERRATA-design-v0.3.md`: no hit).
- `_V2-RA-LevelLaw.md:42` (`ra_068_seventeen` omits 5 ≤ 17 ≤ 204) — settled: closed numeral fact; I read it the same way in part 1.

### (c) The errata and candidates lines

- `ERRATA-design-v0.3.md:8` — settled as recorded; my part 1 agrees that RA-030 states the print (minimality only). Its "the unit states the print" is true of the statement; the beyond mark is the open question above.
- `ERRATA-design-v0.3.md:11` — other units; for this unit it only re-counts the l. 8 drift. Settled here.
- `CANDIDATES-root-atlas-2026-11-23.md:25` (RC-12: Prop 3.9's range is idle; "the October sweep observed the same about Rem 3.10") — still open, for the wall: it bears on this unit only through RA-030's beyond mark. If Rem 3.10's "over levels N ≤ 60" is corrected to an unbounded claim, `ra_030_kernel_minimal` is exactly the print and `beyond: false` is right; as the served edition reads, it is beyond. (`corrections/chosen-set.json:37` carries RC-12 as "optional" at l. 3554, which is §11.2, not Rem 3.10.)
- `CANDIDATES-…-addendum-computed-legs.md:9` (RC-15: Prop 3.9's "six witnesses" false as worded) — still open, for the wall (a correction to Prop 3.9 and Table A.1). No theorem of this unit reads the box or the witnesses (Prop 3.9 is V3-UNCARRIED here), so nothing in the unit moves with it.

### Errata to part 1 (part 1 left as written; corrections here)

Part 1's quote discipline slipped in five places — each quote below in part 1 spans two physical lines or is a paraphrase in quotation marks. The readings are unchanged; the one-line quotes are:
- `ra_030_kernel_minimal`: part 1's "the minimality of the kernel level over the stated range" (l. 1034–1035) spans two lines — l. 1034: "> What is untouched by this: the level-relative law itself; the minimality of the kernel level" and l. 1035: "> over the stated range; the descent identity (3.22) of Theorem 3.6(a), which is a two-line".
- `ra_030_not_only`: part 1's "not the only one" (l. 1030–1031) spans two lines — l. 1031: "> only** one. Accordingly, every unqualified "descends" in §§3.2–3.3 is to be read as".
- `ra_033_degree_dichotomy`: part 1's "quadratic iff one of t ± 2 is a perfect square" (l. 1100–1101) is a paraphrase — l. 1100: "> *and hence $\lambda_N$ is quadratic over $\mathbb Q$ if and only if one of $t\pm 2$ is a"; and "in every other case λ_N has degree 4" (l. 1103–1104) — l. 1104: "> case $\lambda_N$ has degree $4$ — in particular at each of eight fundamental".
- `ra_060_length_reading`: part 1's "under the hypotheses of Theorem 3.3" (l. 841) is lower-cased — l. 841: "> **Corollary 3.5 (the two-floor identity).** *Under the hypotheses of Theorem 3.3 the same".

### Scan
- Unit scan over `lean-papers/RootAtlas/LevelLaw/` (recursive, case-insensitive): output empty, grep exit 1 (no hit).
- Self-scan, count over this file: `0` (grep exit 1).

