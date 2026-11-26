edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T17:54:08Z
challenge_sha256: 60d9f49500bc9e1f44e06c8993775cc13fe06455e0f7f353e58cd78ebb2e6522 (shasum -a 256 lean-papers/RootAtlas/Reduction/Challenge.lean at 2026-11-23T17:54:08Z) — equals the brief's V₂ signature
solution_sha256: 580cf26cdf5acfd5d99d294008dd69ca3db628393b9a1e9dbe3265fb89b72c91 (read at the same clock)

# V₃ row-independent pass — RA-Reduction (`RootAtlas/Reduction`), Theorem 10.5, legs RA-105a · RA-105b

## Part 1 — the reading from the page (opened so far: the served source, the served pdf, `Challenge.lean`, `Solution.lean`)

### Sections read, with line ranges (served source `B1-PUB.md`, sha256 `4467dd95…`)
- §10 whole, l. 3266–3402 — the section's opening (l. 3266–3274), §10.1 (l. 3276–3334: Proposition 10.1, (10.1)–(10.3), Remark 10.2, (10.4)) read as the ground Corollary 10.3 stands on, and **§10.2, l. 3336–3402 — the unit's section** (the definition l. 3338, Corollary 10.3, Remark 10.4, Theorem 10.5 with its attestation line, the paragraph (10.5)–(10.6), the count table l. 3377–3381, its attestation, Remark 10.6 with (10.7)–(10.8), the closing paragraph l. 3398–3400).
- Conventions where they live: l. 26–34 (the modular group, X(1), its conjugacy classes and their traces; G(3) = PSL(2,ℤ)); §1.3's §10 paragraph l. 241–246; §1.5 l. 278–315 (traces up to sign); §2.2 l. 435–492 (D = t² − 4, h⁺(D) the narrow class number, Table 2.2's elliptic / parabolic / hyperbolic split, the oriented count); §3.1 l. 724–778 (the fixed-point form (3.3), its discriminant, the correspondence classes ↔ form classes, content; T of (3.5)); §11.5 l. 3665–3666 (the one later use of Corollary 10.3).
- Served pdf pp. 79–80 dumped (`pdftotext -layout -f 79 -l 80`) to the scratch: Theorem 10.5, the definition, Corollary 10.3 and (10.5) sit there with the source's wording.

### The paper's conventions, as the statements lean on them
- Traces up to sign — l. 280: "Traces are taken up to sign throughout (the census counts reported in §5 and Appendix A are"; l. 281: "an element of $\mathrm{PSL}(2,\mathbb R)$ having a".
- The classes of X(1) are the conjugacy classes of PSL(2,ℤ) — l. 27: "$\mathrm{PSL}(2,\mathbb Z)$ and its surface $X(1) = \mathrm{PSL}(2,\mathbb Z)\backslash\mathbb H$"; l. 28: "— the conjugacy classes of that group, their traces, its two cone points, and the closed geodesics".
- Hyperbolic means t ≥ 3 — l. 448: "parabolic, and every $t \ge 3$ is hyperbolic."
- Form classes are proper (narrow) classes — l. 443: "and $h^{+}(D)$ for the narrow class number of forms of discriminant $D$ [5, 6]."
- The fixed-point form and its discriminant — l. 746: "$$\bigl(C,\; D-A,\; -B\bigr) \tag{3.3}$$"; l. 748: "of discriminant $t^2-4$, the fixed-point form of $M$; conjugacy classes"; l. 749: "of hyperbolic elements correspond to classes of such forms, and the *content* of a class is".
- Classes are counted with orientation (PSL(2,ℤ)-conjugacy, g and g⁻¹ apart unless reciprocal) — l. 3375: "$t^2-4$, all classes counted with orientation, and primitive classes:".

### The definitions, one by one — is each the paper's object?
- `powTrace` (l. 43–46) — l. 3366: "$$x_0 = 2, \qquad x_1 = s, \qquad x_k \;=\; s\,x_{k-1} - x_{k-2} \quad (k \ge 2), \tag{10.5}$$" — the recursion term for term (`0 => 2`, `1 => s`, `k + 2 => s * powTrace s (k + 1) - powTrace s k`), s integer. The paper's object.
- `classesOfTrace` (l. 51–54) — the conjugacy classes of PSL(2,ℤ) having an element with a determinant-one lift of trace `t` or `-t`. Since ±g have traces ±tr g and the trace is a conjugation invariant up to sign, "some lift of some element" equals "every lift of every element, up to sign": the page's trace value read up to sign (l. 280). The paper's object, with one edge the page does not draw: at `t = 2` the set also holds the class of the identity (tr I = 2), which is not parabolic and is not among "the classes of Proposition 10.1" (l. 3280: "> **Proposition 10.1 (the parabolic classes).** *The conjugacy classes of parabolic elements of"). No statement turns on it — the identity class is never primitive under `primitiveClassesOfTrace` (1 = S² with S ≠ 1 in PSL(2,ℤ)), and the only theorems at `t = 2` concern primitive classes — so it is a note, not a finding.
- `primitiveClassesOfTrace` (l. 59–61) — l. 3338: "Call a group element *primitive* when it is not a proper power of another element." The Lean: a class in `classesOfTrace t` none of whose elements `x` equals `y ^ k` with `y ≠ x` ("another element") and `k : ℕ`, `2 ≤ k` ("proper power"). Quantifying over every element of the class equals quantifying over one, primitivity being a conjugation invariant. Negative exponents are covered by `y⁻¹` (x = y^(−k) = (y⁻¹)^k; the case y⁻¹ = x forces x^(k−1) = 1, and on the torsion classes the outcome is the same either way), and k = ±1 is not a proper power. The group is PSL(2,ℤ), the page's (l. 3351: "this section *primitive* means element-primitive." sits on the PSL(2,ℤ) classes of l. 3353). The paper's object. A note on the elliptic values, where the page states nothing beyond finiteness: under this definition, read as the page words it, the class of S (order 2) is primitive and both order-3 classes are not (U = (U²)², U² ≠ U), so the primitive count at t = 1 is 0 — the page's literal definition gives the same, and no theorem states a count there.
- `formEval` (l. 66–67), `formDisc` (l. 71–72) — the triple (A, B, C) as A x² + B x y + C y², discriminant B² − 4AC; the page's triple convention of (3.3) (l. 746) with l. 748's discriminant t² − 4 (for (C, D − A, −B): (D − A)² + 4BC = (A + D)² − 4 = t² − 4). The paper's objects.
- `FormEquiv` (l. 76–78) — f' is f after the substitution by some γ ∈ SL(2,ℤ): proper equivalence, the equivalence of h⁺ (l. 443). Symmetric and transitive because SL(2,ℤ) is a group, so "finitely many classes" and "a finite set of representatives" say the same. Content is not restricted — every form of the discriminant, primitive or not, as the total class count needs (l. 749: classes of elements ↔ classes of forms, with content). The paper's object.

### The theorems, one by one, against the page
- `ra_105a_trace_pow` — l. 3364: "$k$-th power of an element of trace $s$, given by the power-trace recursion"; l. 3368: "with $p_k(s) = x_k$." The Lean: for every `g : SL(2, ℤ)` and every `k : ℕ`, tr(g^k) = `powTrace (tr g) k`. Every k is quantified, k = 0 and k = 1 included (x₀ = 2 is tr I; x₁ = s is tr g). Stated on the determinant-one lift with signs exact; the PSL reading (trace up to sign) follows because powTrace (−s) k = (−1)^k · powTrace s k, and is not stated. No hypothesis. Same as the page.
- `ra_105b_finite` — l. 3353: "*On $X(1)$, every trace value carries"; l. 3354: "finitely many primitive classes — the parabolic value $t = 2$ included". The Lean: for every `t : ℕ`, `(primitiveClassesOfTrace t).Finite`. Every trace value of X(1) up to sign is a natural number, and all are quantified (elliptic 0, 1; parabolic 2; hyperbolic ≥ 3). A conclusion; no bound or instance assumed. Same as the page.
- `ra_105b_count_two` — l. 3354: "where the count is $2$ by". The Lean: `(primitiveClassesOfTrace 2).ncard = 2`; `ncard = 2` forces the set finite (an infinite set has `ncard` 0), so this is the count itself, not a count modulo finiteness. The identity class in `classesOfTrace 2` (note above) is filtered out by primitivity, so the count is over the page's two classes. Same as the page.
- `ra_105b_form_classes_finite` — l. 3356: "count is finite — the number of classes of binary quadratic forms of a given discriminant being"; l. 3357: "finite, which is classical [5, 6] and is not derived here". The Lean: for `3 ≤ t`, a finite set `F` of triples such that every form of discriminant t² − 4 is properly equivalent to a member of `F`. It carries the clause at the discriminants the theorem uses (t² − 4 of a hyperbolic trace, every content), not at an arbitrary discriminant; the page's clause is cited in support of the hyperbolic-trace claim, and "a given discriminant" there is the discriminant t² − 4 at hand. The page says "not derived here"; the unit builds it — beyond the page, labelled as such in the docstring ("the cited clause, built here"). Not a finding; the general classical statement is a note below.
- `ra_105b_total_finite` — l. 3355: "At every hyperbolic trace the primitive count is finite because the total class"; l. 3356: "count is finite". The Lean: for `3 ≤ t`, `(classesOfTrace t).Finite`. The hypothesis `3 ≤ t` is the page's "hyperbolic" (l. 448), nothing more. Same as the page.
- `ra_105b_le_total` — l. 3357: "and the primitive count is bounded"; l. 3358: "above by it." The Lean: for `3 ≤ t`, `(primitiveClassesOfTrace t).ncard ≤ (classesOfTrace t).ncard`. With `ra_105b_total_finite` both counts are honest cardinals (the larger set finite), so this is the printed bound. Same as the page.

### The sign convention, clause by clause
- `classesOfTrace`: "tr g = t ∨ tr g = −t" for a determinant-one lift — the page's trace up to sign (l. 280), t ≥ 0 as in Table 2.2 (l. 446–448).
- `primitiveClassesOfTrace`, `ra_105b_finite`, `ra_105b_count_two`, `ra_105b_total_finite`, `ra_105b_le_total`: classes and powers live in PSL(2,ℤ), traces enter only through `classesOfTrace` — the page's convention throughout.
- `ra_105a_trace_pow`: signed, on SL(2,ℤ) — the recursion (10.5) is a signed identity (x₀ = 2 is the signed trace of the identity matrix); the up-to-sign reading follows. The page's own convention for a signed identity.
- `ra_105b_form_classes_finite`: no trace sign enters (the discriminant t² − 4 is even in t).

### The trap
No statement assumes its own hard step. The only hypotheses in the unit are `3 ≤ t` on three theorems — the page's "hyperbolic". `ra_105b_total_finite` does not take the form finiteness as a hypothesis; `ra_105b_finite` takes nothing.

### Findings
V3-CLEAN — every definition is the paper's object and every theorem says what the page prints; no `V3-FINDING`.

### V3-UNCARRIED (report only; scope is the wall's)
- V3-UNCARRIED Corollary 10.3, l. 3340–3341 — l. 3341: "> 10.1 are primitive, namely $n = +1$ and $n = -1$; every other class is a power of one of these.*" The unit states the count 2 (`ra_105b_count_two`); which two (n = ±1) is proved only as the helper `red_two_eq` in `Solution.lean`, and "every other class is a power of one of these" is stated by no theorem of this unit (another unit may carry it — not opened in part 1).
- V3-UNCARRIED l. 3372 — "At $t = 2$ the non-primitive classes are the $T^{\,n}$ with $|n| \ge 2$, by Corollary 10.3." (the same content as Corollary 10.3's second clause).
- V3-UNCARRIED the criterion (10.6), l. 3368–3370 — l. 3370: "$$t \;=\; p_k(s) \qquad \text{for integers } s \ge 3,\; k \ge 2. \tag{10.6}$$" (a hyperbolic t carries a non-primitive class iff t = p_k(s) with s ≥ 3, k ≥ 2). The Challenge's header says it is carried by no leg.
- V3-UNCARRIED Remark 10.4, l. 3348–3350 — l. 3350: "$t^2 - 4$ and the number of element-primitive classes disagree at $t = 6, 10, 11$." (h⁺(t² − 4) vs the element-primitive count over t = 3, …, 12).
- V3-UNCARRIED the count table, l. 3377–3381 — l. 3381: "| primitive | 1 | 2 | 2 | 3 | 2 | 4 | 2 | 6 | 3 | 4 |" with the rows h⁺ (l. 3379) and all classes (l. 3380) — the finite counts at t = 3, …, 12 (and the attestation sentence l. 3383–3386 that they differ from the total at exactly one trace).
- V3-UNCARRIED Remark 10.6 with (10.7)–(10.8), l. 3388–3393 — l. 3389: "> exactly one trace carries a non-primitive class, namely $t = 7$, the square of $X(1)$'s systolic"; l. 3391: "> $$\operatorname{tr}(A^2) \;=\; 3^2 - 2 \;=\; 7, \qquad \operatorname{tr} A = 3. \tag{10.7}$$" (the arithmetic tr(A²) = 3² − 2 = 7 is an instance of `ra_105a_trace_pow` at k = 2, s = 3; the "exactly one trace in 3 ≤ t ≤ 12" claim is not carried).
- Not counted as uncarried, noted: the classical clause in its general form (finitely many proper classes at any given nonzero discriminant, l. 3356–3357) — the unit carries it at D = t² − 4, t ≥ 3, which is all the theorem uses; the general form is a citation [5, 6], not one of this section's own statements.

### V3-Q-GROUP
- V3-Q-GROUP ra_105a_trace_pow — `g : SL(2, ℤ)`, traces in ℤ with their sign — another: SL(2,ℤ), the determinant-one lift group, because (10.5) is a signed identity (x₀ = 2 is the trace of the identity matrix, fixed only on SL); the page's sentence (l. 3364) names no group, and the PSL reading up to sign follows from the SL statement (p_k(−s) = (−1)^k p_k(s)) and is not stated. The right home for the identity; not a finding.
- V3-Q-GROUP ra_105b_finite — classes `ConjClasses PSL(2, ℤ)`, elements and powers in `PSL(2, ℤ)`, trace values `t : ℕ` read through `SL(2, ℤ)` lifts up to sign — the page's.
- V3-Q-GROUP ra_105b_count_two — `ConjClasses PSL(2, ℤ)` at `t = 2`, primitivity in `PSL(2, ℤ)` — the page's (PSL(2,ℤ)-conjugacy keeps [T] and [T⁻¹] apart, which is the page's count 2; in GL(2,ℤ) or PSL(2,ℝ) the count would differ, l. 3330–3334).
- V3-Q-GROUP ra_105b_form_classes_finite — `SL(2, ℤ)` acting by substitution on triples `ℤ × ℤ × ℤ`; no class or element of the modular group is quantified — the page's proper equivalence (h⁺, l. 443).
- V3-Q-GROUP ra_105b_total_finite — `ConjClasses PSL(2, ℤ)` with `SL(2, ℤ)` lifts up to sign — the page's.
- V3-Q-GROUP ra_105b_le_total — `ConjClasses PSL(2, ℤ)` with `SL(2, ℤ)` lifts up to sign — the page's.

### `Solution.lean`
- Imports, pasted: `import Mathlib` (l. 1) — the only import line (`/usr/bin/grep -n '^import'`). The Challenge's: `import Mathlib` (l. 1).
- Restated declarations: `Challenge.lean` l. 37–79 (the `open scoped MatrixGroups` line, the namespace and the six definitions) against `Solution.lean` l. 32–74, extracted to the scratch (`ch_decls.txt`, `so_decls.txt`, 43 lines each): `diff` output empty, exit 0. The six theorem statements with their docstrings, extracted the same way (`ch_thms.txt`, `so_thms.txt`, 24 lines each): `diff` output empty, exit 0.
- Top-level declarations beyond the restated block: lemmas and two `def`s prefixed `red_` (`red_shear`, `red_turn`, `red_phi`, `red_par_U` — concrete matrices and the fixed-point map, none redefining a paper object); no `instance`, `notation`, `local`, `attribute`, `axiom`, `set_option`, `macro` or `variable` lines; no `sorry`, `admit`, `native_decide`, `decide`, `implemented_by` or `unsafe` (grep empty). The `red_par_…` block names its source lines in `RootAtlas/Parabolic/Solution.lean`, copied as text (allowed), each marked copied or adapted; read as the rest — they prove facts about T^n in SL/PSL(2,ℤ) and change no meaning.
- Proof shapes read against the meanings: `ra_105a` by Cayley–Hamilton (g² = (tr g) g − 1) and two-step induction; total finiteness at t ≠ 2 through the fixed-point form φ(g) = (g₁₀, g₁₁ − g₀₀, −g₀₁) of (3.3), (tr g, φ(g)) determining g, conjugation acting as substitution, and the classical reduction (|B| ≤ |A| ≤ |C|, box bound) built in the file; t = 2 by every trace-±2 element being conjugate to some Tⁿ, [1] = [S²] and [Tⁿ] (|n| ≥ 2) proper powers, [T], [T⁻¹] primitive and distinct. No hypothesis is emptied, no object redefined.
- V3-CLEAN for `Solution.lean`.

### Notes (not findings)
- N-1 The identity class sits in `classesOfTrace 2` (not a parabolic class; the page's t = 2 classes are those of Proposition 10.1). Filtered out by primitivity; no theorem's meaning moves.
- N-2 At t = 1 the primitive set is empty under the definition (an order-3 element is the square of its inverse: U = (U²)², with U² = U⁻¹ ≠ U) — the page's literal wording gives the same, and the page states only finiteness there.
- N-3 `ra_105b_form_classes_finite` carries the classical clause at D = t² − 4, t ≥ 3, not at a general discriminant; the proof's box lemma `red_form_box` holds for every t ≠ 2.

PART-1-CLOSED 2026-11-23T17:58:15Z

## Part 2 — the marks and the notes

PART-2-OPENED 2026-11-23T17:58:16Z
V3-NOTES.md sha256: 84d5ab6144d13bc891a0a6241e910a6d964ec519a2ac50b53b63039837cb93c0 — equals the brief's
`formalization.yaml` sha256 `6ef0ee59c85c6930ddb5069e5f43238f5a9ded6615380a5ae619476d3f53ab2b` — equals the notes' cut. The source's digest has not moved (`4467dd95…` at the edition line), so no quote needed a moved-print line.

### §(a) — the marks
- V3-MARK L:RA-105a — route: printed · beyond: false — agrees with the manifest (`formalization.yaml` l. 17–18) and with the design's unit block (UNITS-heavy-four l. 34: beyond N, route P). The page prints the recursion (10.5) as given, with no separate proof; the Lean proves it by g² = (tr g) g − 1 and two-step induction, which is the identity the printed recursion is the trace of — no other argument or witness. The theorem states tr(gᵏ) = p_k(tr g) for every g ∈ SL(2,ℤ), k : ℕ — what l. 3364–3368 print, no more.
- V3-MARK L:RA-105b — route: printed · beyond: false — agrees with the manifest (l. 34–35) and the design's block (l. 35: beyond N, route P). The printed proof: t = 2 by Corollary 10.3 (Proposition 10.1's rigidity); hyperbolic t by classes ↔ form classes (l. 748–749) and the classical finiteness, then the bound. The Lean follows it: t = 2 through every trace-±2 element conjugate to some Tⁿ (Prop 10.1 Step 3, done by a Bezout completion where the page uses transitivity on ℚ ∪ {∞} — the same move), [T^±1] not proper powers and not conjugate ((10.2)), [Tⁿ] (|n| ≥ 2) and [±I] = [S²] proper powers; t ≠ 2 through the fixed-point form (3.3), (tr g, φ(g)) determining g, conjugation as substitution, and the reduction |B| ≤ |A| ≤ |C| into a box. Two departures inside the printed route, neither a different argument: the cited clause is built rather than cited (a proof choice; the statement `ra_105b_form_classes_finite` states only the printed clause at the theorem's discriminants), and the elliptic values t = 0, 1, on which the printed proof is silent, ride the same reduction at the definite discriminants −4, −3. No theorem states more than the print. No leg carries `count_held`.

### §(b) — the notes, one line each
- `_V1` l. 69 (the *because* as route; counts 1 at t = 0 and 0 at t = 1 tested, not stated; the second italic paragraph uncarried) — settled: my part 1 reads the same (N-2; the attestation paragraph is not a statement).
- `_V1` l. 77 ((10.6) not claimed) — settled as a fact of the record; it stands as my `V3-UNCARRIED`; whether a leg should carry it is open for the wall (scope).
- `_V2` l. 59 ((10.6) uncarried, confirmed) — same as the line above; open for the wall only.
- `_UNIT` l. 16 (the form clause stated at D = t² − 4, t ≥ 3, because the clause over every discriminant fails at D = 0) — settled: agrees with my reading and N-3.
- `_UNIT` l. 31–35 (the `y ≠ x` conjunct is the page's "another"; counts 1 at t = 0, 0 at t = 1; the forms agree off torsion; the Parabolic-form set is a subset) — settled: agrees with my part 1 (the definition entry, N-2); the subset direction is right (dropping `y ≠ x` removes torsion classes from the primitive set), so this unit's finiteness implies the other form's.
- `_UNIT` l. 36 (SL(2,ℤ) with traces up to sign is not the page's reading: −T^(2^j) primitive at trace −2) — settled: agrees with my `V3-Q-GROUP` lines; the Lean's classes and powers live in PSL(2,ℤ).
- `_UNIT` l. 71 (RA-105a: is the SL lift identity the page's sentence; `powTrace` term for term) — settled: yes to both (part 1, `powTrace` and `V3-Q-GROUP ra_105a_trace_pow`).
- `_UNIT` l. 72–75 (RA-105b: the `y ≠ x` reading over the elliptic traces; the cited clause as stated; the five theorems = the first italic paragraph, no hypothesis beyond `3 ≤ t`) — settled: yes on all three (part 1's definition, theorem and trap entries).
- `_V1` l. 34–37, 44 (primitive: `y ≠ x` the literal reading; the forms differ only on torsion, at S, t = 0; finiteness either way) — settled: agrees.
- `_V1` l. 75 (the PSL reading of (10.5) follows, unstated, correctly) — settled: agrees.
- `_V2` l. 52 (primitive the page's word for word; ℕ exponents lose nothing; every/some element agree) — settled: agrees; its order-3 witness clause checks (x = y^(−k) with y⁻¹ = x forces x^(k−1) = 1, so x has order 1, 2 or 3; orders 1 and 2 give y = x, excluded; order 3 is witnessed by x = (x²)²).
- `_V2` l. 60–62 (the second italic paragraph and the provenance remark have no formal counterpart; counts at t = 0, 1 not printed) — settled: agrees.
- `_UNIT` l. 25 (both legs printed; the cited clause stated as its own theorem, built, never assumed) — agrees with the §(a) marks; settled.
- `BUILD-LOG` l. 77 (the restated block byte-identical, sha256 `3f034ffc…`) — settled and re-read: `sed -n '37,79p' Challenge.lean | shasum -a 256` and `sed -n '32,74p' Solution.lean | shasum -a 256` both print `3f034ffcc246088d343c9b7e718091925322eec53fe756e85ed88660312c1c12`; my own `diff` of the same blocks is empty.
- `BUILD-LOG` l. 78 (build P1 exit 0; `wc -c Solution.lean` = 36595) — the build is the record's (this pass runs no Lean); the size re-reads 36595. Settled.
- `BUILD-LOG` l. 98 (routes printed; the yaml's proofs-phase block) — agrees with my marks; settled.
- `formalization.yaml` l. 36, a wording note on the record (not raised by the notes): the parenthesis "(no y ≠ x, k : ℕ, 2 ≤ k, y ^ k = x)" reads as "there is no y ≠ x with …", which is the Lean; read in a hurry it could pass for "without a y ≠ x conjunct", the opposite. Open for the record's keeper (orchestrator), a word's clarification only; no statement moves.
- Notice item 1 (beyond-scope label; `scope: beyond-agreed`) — settled in the record (yaml l. 5); the count is the wall's (step K held).
- Notice item 2 (templates with today's addenda) — process; nothing in this unit's statements turns on it. Settled.
- Notice item 3 (neighbours; no imports; copied lemmas named) — settled: `Solution.lean` imports Mathlib only; the `red_par_…` lemmas name their `Parabolic/Solution.lean` lines; the primitive definition is written to the page, not copied from the neighbour (§(d)).
- Notice item 4 (sequential proof parts, PLAN first) — settled: closed in part 1 (yaml l. 45–54).
- Notice item 5 (a growing build) — settled: 19 s (BUILD-LOG l. 78).
- Notice item 6 (corrections; count holds) — settled: no staged correction touches Theorem 10.5 (second look l. 262); no leg carries `count_held`; RC-23 is prose (§(c)).
- Notice item 7 (unchanged rules) — settled for this pass: no Lean, no git, no web, nothing under the excluded tree.
- Second look F-1 (state 10.5 in PSL(2,ℤ); `k : ℕ`, `2 ≤ k`) — taken up: `ConjClasses PSL(2, ℤ)` via `QuotientGroup.mk`, exponent `k : ℕ` with `2 ≤ k`; settled.
- Second look F-8 (test t = 0, 1, 2; carry the elliptic traces; the identity at t = 2 non-primitive) — taken up: every `t : ℕ` quantified; t = 0, 1 carried by the reduction (`red_not_sq` covers them), the identity class excluded by S² (`red_two_subset`); settled.
- Second look F-13 (RA-105a graded A but needs a definition — A-local; (10.6) uncarried) — the grade is recorded in the errata (ERRATA l. 16), the design's to carry; (10.6) is in my `V3-UNCARRIED`, scope open for the wall.
- Second look l. 262–263 (no staged correction touches 10.5; build to the served text) — agrees; settled.
- Second look l. 274 (trap sentence, "counts at no tier") — agrees with part 1's trap entry; settled.
- Second look l. 290–294 (launch after F-1) — F-1 is in the Challenge as signed; settled.
- Second look l. 106–125 (its own reading of 10.5) — no difference from mine.

### §(c) — the errata and candidates lines
- `ERRATA-design-v0.3.md` l. 16 (measured times; RA-105a A vs A-local; (10.6) carried by no leg) — a settled record line; the grade is the design's, the scope of (10.6) the wall's.
- `…addendum-2-units.md` l. 21, RC-23 (l. 3268's "where the elements are parabolic" and its kin miss the identity at t = ±2) — bears on part 1's N-1: the Lean's `classesOfTrace 2` already holds the identity class and the primitivity filter removes it, so no statement of this unit turns on the wording; the prose correction is open for the wall.
- `…addendum-2-units.md` l. 29 and `…addendum-3-later-pass.md` l. 8, LP-02 (Cor 8.5(iv) uses "primitive" at l. 2788 before l. 3338 defines it) — another unit's statement (EvenStages); for this unit only the shared definition at l. 3338, read in §(d). Open for the wall (prose order), not for this unit.
- `…addendum-3-later-pass.md` l. 23, RC-23's (8.3) entry — not this unit's sections; nothing for this unit.

### §(d) — the question that travels with this unit
`Challenge.lean` l. 59–61, pasted:
```
59	def primitiveClassesOfTrace (t : ℕ) : Set (ConjClasses PSL(2, ℤ)) :=
60	  {c | c ∈ classesOfTrace t ∧ ∀ x : PSL(2, ℤ), ConjClasses.mk x = c →
61	    ¬ ∃ y : PSL(2, ℤ), y ≠ x ∧ ∃ k : ℕ, 2 ≤ k ∧ y ^ k = x}
```
V3-PRIMITIVE Challenge.lean l. 59–61 — l. 3338: "Call a group element *primitive* when it is not a proper power of another element." — is the paper's: "another element" is `y ≠ x`, "proper power" is `k : ℕ`, `2 ≤ k` (negative exponents through `y⁻¹`, k = ±1 not a power), the group PSL(2,ℤ); on hyperbolic elements (the question's case) `y ≠ x` is automatic (yᵏ = x with y = x forces x of finite order), so this definition and a form without the conjunct agree there, and differ only on torsion.

### Scan line (2026-11-23T17:59:59Z)
- Unit scan over `lean-papers/RootAtlas/Reduction/`: no output, exit 1 (clean).
- Self-scan of this file: `0`, exit 1 (clean).

### Files
- Written: `lean-papers/specs/_V3-RA-Reduction.md` (this file).
- Scratch (`Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Reduction/scratch/V3/`): `ch_decls.txt`, `so_decls.txt`, `ch_thms.txt`, `so_thms.txt` (the diff extracts); the pdf dump `pdf-p79-80.txt` (pp. 79–80, kept out of the file list).

V3 RA-Reduction — V3-CLEAN; six V3-UNCARRIED items (report only); no V3-MARK differs.
