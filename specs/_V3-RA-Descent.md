edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T17:54:13Z
challenge_sha256: 10d4bcf2f27390a4c9a156545069612da12b0358e3d4a29037ec2aec30fd8d95 (equal to the brief's V2 signature; read 2026-11-23T17:54:13Z)

# V₃ — the row-independent pass, unit RA-Descent (`RootAtlas/Descent`), legs RA-025 · RA-026 · RA-028

Seat: general-purpose leaf, fresh context, brief `atlas-lean/units/Descent/SEAT-V3.md` (sha256 `2225baeb627fc13b…`, checked at the start). Served source `Orchestrator/Papers/B1/draft/B1-PUB.md` and served pdf digests equal to the brief's (line 1). `Challenge.lean` digest equal to V₂'s signature (line 2).

## Part 1 — my own reading (opened so far: the served source, the served pdf, `Challenge.lean`, `Solution.lean`; nothing else)

### Sections read whole, with line ranges (served source)
- §1.5 Notation and conventions, l. 278–315 (traces up to sign, l. 280–281; the fixed-point form and content, l. 287–289; the self-defined terms incl. *descends from*, l. 307–315).
- §3 head, l. 712–722.
- §3.1 Notation, and the construction, l. 724–778 (squarefree p ≥ 1, (3.1) w_p, (3.2), the Fricke coset l. 735, *descends from* l. 739–741, (3.3) l. 743–750, Proposition 3.1 with (3.4)–(3.6), Remark 3.2 with (3.7)).
- §3.2 The level law, l. 780–849 (read for Theorem 3.3, which Theorem 3.6's closing clause cites).
- §3.3 Which classes descend, l. 851–982 — the unit's section: Theorem 3.6 l. 856–868, proof of (a) l. 870–884 ((3.20)–(3.22)), proof of (b) l. 886–944 ((3.23)–(3.32)), the uniformity remark l. 946–947, the machine paragraph l. 949–958, Example 3.7 l. 960–975, Remark 3.8 l. 977–982.
- §3.4 Level-relativity, l. 984–1087 (read for the level-relative reading Theorem 3.6 points at: Proposition 3.9, Remark 3.10 l. 1027–1036, Propositions 3.11–3.12).
- Served pdf: dumped by `pdftotext -layout` to my scratch; Theorem 3.6 (pdf text l. 994–998), Example 3.7 (l. 1104–1116) and Remark 3.8 with (3.34)/(3.35) (l. 1121–1128) read against the source — the two trace lists and the theorem's clauses agree with the source.

### The definitions, one by one
- `gamma0R` — Γ0(p) mapped into SL(2, ℝ); the page's Γ0(p) (l. 726: "Let $p \ge 1$ be a squarefree integer, $\Gamma_0(p)$ the Hecke congruence subgroup of"). The paper's object. Clean.
- `wMat` — (1/√p)·[[0, −1], [p, 0]]; l. 729: "$$w_p \;=\; \frac{1}{\sqrt p}\begin{pmatrix} 0 & -1 \\ p & 0\end{pmatrix} \tag{3.1}$$". The paper's object. At p = 1 the Lean gives S where l. 773 prints "$w_1 \;=\; \mathrm{id}$" (RC-02, named in the docstring); the Fricke coset is the same set either way (S ∈ Γ0(1), so Γ0(1)·S = Γ0(1) = Γ0(1)·id), so no statement of this unit reads differently. Clean.
- `frickeCoset` — {h·w_p : h ∈ Γ0(p)} as real matrices; l. 735: "We call $\Gamma_0(p)\,w_p$ the *Fricke coset*." The page's coset lives in PSL(2, ℝ); the matrix set is closed under negation (−I ∈ Γ0(p)) and N·N is the same for ±N, so the PSL reading and the matrix reading give the same predicate. Clean.
- `BinForm`, `BinForm.disc` (B² − 4AC), `BinForm.content` (gcd of the three coefficients, l. 289: "forms is the gcd of the coefficients of any of its forms (§3.1).") — the paper's objects. Clean.
- `BinForm.comp` — q ∘ g, (x, y) ↦ q(αx + βy, γx + δy); I expanded the three coefficients by hand: A′ = q(α, γ), B′ = 2Aαβ + B(αδ + βγ) + 2Cγδ, C′ = q(β, δ) — the Lean bodies agree. The standard right action; "class" at l. 857 read as the SL(2, ℤ) orbit. Clean.
- `BinForm.ProperEquiv` — ∃ g, q′ = q ∘ g. Defined; used by no theorem of the unit (the theorems are stated per form with the invariance stated separately, which delivers the class statement for any class notion the predicates are invariant under). Clean.
- `fixedForm` — (M₁₀, M₁₁ − M₀₀, −M₀₁) = (C, D − A, −B) for M = [[A, B], [C, D]]; l. 746: "$$\bigl(C,\; D-A,\; -B\bigr) \tag{3.3}$$". The paper's object. Clean.
- `attach` — [[(t − B)/2, −C], [A, (t + B)/2]]; its fixed-point form is (A, B, C) and its trace is t; integer division is exact whenever disc = t² − 4 (t ≡ B mod 2), and every theorem that reads `attach` carries that hypothesis. This is (3.3) read backwards — the page's correspondence at l. 748–749 ("of discriminant $t^2-4$, the fixed-point form of $M$; conjugacy classes" / "of hyperbolic elements correspond to classes of such forms, and the *content* of a class is"), choosing the trace-+t representative, which is the page's own (l. 744: "determinant $1$ and trace $t$ we attach, as usual, the binary quadratic form", with t ≥ 3). Clean.
- `ClassDescends` — ∃ g ∈ SL(2, ℤ), ∃ N ∈ Fricke coset, g M g⁻¹ = N·N ∨ g M g⁻¹ = −(N·N). l. 740: "conjugacy class of $\mathrm{PSL}(2,\mathbb Z)$ *descends from* $\Gamma_0(p)^{+}$ when it" / l. 741: "contains $N^2$ for some $N$ in the Fricke coset." Sign convention, clause by clause: the PSL(2, ℤ) class of ±M is {±gMg⁻¹}; "contains N²" in PSL is gMg⁻¹ = ±N² as matrices — both branches kept, conjugation over all of SL(2, ℤ) (= over PSL(2, ℤ)). The paper's object, not a neighbour. Clean.
- `Descends` — `ClassDescends p (attach t q)`: the class of q descends when the PSL class attached to it by (3.3) does. The paper's reading of "$\mathcal Q$ descends" (l. 860) through l. 740–741 and l. 748–749. Not a neighbour that eases a theorem. Clean.
- `tracesN1` — {3, 4, 5, 8, 9, 11, 12, 13, 15, 17, 19, 20, 21, 24, 27, 28, 29}; l. 979: "> $$t \in \{3,4,5,8,9,11,12,13,15,17,19,20,21,24,27,28,29\}; \tag{3.34}$$" — element by element equal (17). Clean.
- `tracesN2` — {6, 7, 10, 14, 16, 18, 22, 23, 25, 26, 30}; l. 981: "> $$t \in \{6,7,10,14,16,18,22,23,25,26,30\}; \tag{3.35}$$" — equal (11). Clean.

### The theorems, one by one
- `ra_025_attach` — for disc q = t² − 4: det(attach t q) = 1, trace t, fixed-point form q, and it is the only integer matrix of trace t with fixed-point form q. The page's (3.3) correspondence read form → matrix (l. 744–748). Not a printed numbered statement; the auxiliary that carries the page's "as usual" correspondence; it assumes nothing the page does not (the disc hypothesis is the page's "of discriminant $t^2-4$"). Clean.
- `ra_025_transport` — fixedForm(g⁻¹ M g) = (fixedForm M) ∘ g, for every integer M. The page's "conjugacy classes … correspond to classes of such forms" (l. 748–749) at the level of one conjugation. Clean.
- `ra_025_class_invariant` — disc, content and `Descends p t` constant along q ↦ q ∘ g (disc hypothesis carried). The page's "the *content* of a class is the gcd of the coefficients of any of its forms" (l. 749–750) and the well-definedness of "$\mathcal Q$ descends" (l. 860). Clean.
- `ra_025_necessity` — t p n : ℕ, 3 ≤ t, Squarefree p, 1 ≤ n, t + 2 = p n², disc q = t² − 4, Descends p t q ⊢ n ∣ content q. Page l. 856: "> **Theorem 3.6 (the descent criterion).** *Fix an integer $t \ge 3$ and write $t + 2 = p\,n^2$"; l. 857: "> with $p$ squarefree, as in (3.4). Let $\mathcal Q$ be a class of binary quadratic forms of"; l. 860: "> *(a) (necessity) if $\mathcal Q$ descends from $\Gamma_0(p)^{+}$, then $n$ divides the content". Every hypothesis is the page's: n ≥ 1 is (3.4)'s own (l. 753: "> $$t + 2 \;=\; p\,n^2, \qquad p \text{ squarefree}, \quad n \ge 1; \tag{3.4}$$"); the pair (p, n) is taken as a hypothesis rather than computed, which is the same statement because (3.4) is unique (l. 754) — and it is the level-relative reading the page requires (l. 866: "> *Both statements are relative to the level $p$ — the squarefree part of $t+2$, which by"; l. 1032–1033, the necessity "is false as an unquantified statement about descents from arbitrary admissible levels"): p is pinned squarefree by the hypothesis, so no other admissible level enters. No hypothesis carries the hard step. Clean.
- `ra_026_sufficiency` — the same hypotheses with n ∣ content q ⊢ Descends p t q. Page l. 863: "> *(b) (sufficiency) conversely, if $n$ divides the content of $\mathcal Q$, then $\mathcal Q$"; l. 864: "> descends from $\Gamma_0(p)^{+}$.*". Exactly the page; the trap is absent (nothing about a representable multiple of p, a transformed form or a parity is assumed). Clean.
- `ra_028_level` — every 3 ≤ t ≤ 30 has t + 2 = p n² with p squarefree, n ≥ 1. Remark 3.8's presupposition (the page states it for every t ≥ 3 in Proposition 3.1, l. 752–754; this unit states only the range it uses). Weaker than Proposition 3.1 but it is not offered as Proposition 3.1; Remark 3.8's statements only need the range. Clean.
- `ra_028_lists` — (n = 1 ↔ t ∈ (3.34)) ∧ (2 ≤ n ↔ t ∈ (3.35)) over 3 ≤ t ≤ 30. The page's "namely" (l. 978: "> exactly at the traces with $n = 1$, namely"; l. 980: "> some class fails to descend exactly at the traces with $n \ge 2$, namely"). Clean.
- `ra_028_all_descend` — (∀ q, disc q = t² − 4 → Descends p t q) ↔ t ∈ (3.34), over 3 ≤ t ≤ 30 with (3.4). l. 977: "> **Remark 3.8 (the shape of the descent).** Over $3 \le t \le 30$: every class descends" with l. 978–979. "Exactly at" is the ↔. Clean.
- `ra_028_some_fails` — (∃ q, disc = t² − 4 ∧ ¬ Descends p t q) ↔ t ∈ (3.35). l. 980–981. Clean.
- `ra_028_some_descends` — ∃ q, disc = t² − 4 ∧ Descends p t q, for 3 ≤ t ≤ 30. l. 982: "> and no trace in that range fails to have a descending class." Clean.

### Sign convention (the paper works in PSL(2, ℝ), traces up to sign; l. 280: "Traces are taken up to sign throughout (the census counts reported in §5 and Appendix A are")
- The descent predicate keeps both branches g M g⁻¹ = ±N² (`ClassDescends`), the page's PSL equality.
- The Fricke coset is a ±-closed matrix set; N and −N give the same N².
- The attached matrix is the trace-+t representative (t ≥ 3); the page attaches its form to "a matrix … of determinant $1$ and trace $t$" (l. 743–744). The alternative representative −attach t q has fixed-point form −q, a form of the same content and disc; the page's choice and the Lean's agree.
- Theorem 3.6(a)'s "n = a + d" (l. 875: "so that $\operatorname{tr} N = \sqrt p\,(a+d)$ and $n = a+d$. Then") is the PSL reading (a + d = ±n); no statement of the unit fixes that sign.
Each statement's convention is the page's own. Clean.

### `Solution.lean`
- Import lines, pasted: `import Mathlib` (l. 1) — the only import.
- The fourteen non-theorem declarations: `Challenge.lean` l. 42–113 and `Solution.lean` l. 25–96 extracted to my scratch (`decls-challenge.txt`, `decls-solution.txt`, 72 lines each); `diff` output empty, exit 0 — byte-identical.
- The ten theorem statements (each `theorem ra_…` through its `:= by`) extracted from both files (`stmts-challenge.txt`, `stmts-solution.txt`, 10 theorems each); `diff` output empty, exit 0 — byte-identical.
- No local notation, no instance, no `set_option`, no `axiom`, no `sorry`, no `macro`, no `opaque`, no `native_decide` (a scan over those words hit only the helper name `ds_local`, l. 386 and l. 462).
- Three new definitions, none a paper object redefined: `ds_fm` (the (3.20) shape, (1/√p)[[pa, b], [pc, pd]]) — tied to `frickeCoset` by `ds_coset_iff`, proved in both directions, so it does not replace the paper's coset; `ds_K` (the (3.21) integer matrix) — tied to `ds_fm`² by `ds_fm_sq`; `ds_val` (q(x, y)). None of them occurs in a theorem statement.
- `ds_mem_gamma0R` is copied as text from `RootAtlas/Floors/Solution.lean` l. 127 with a comment naming its source — allowed by the build's rules; read as the rest of the file: it unfolds the `Subgroup.map` membership and is what it says.
- Nothing proves a theorem by changing what it means. Clean.

### Findings
V3-CLEAN — no statement or definition of `Challenge.lean` says something other than the page; no hypothesis carries a hard step; `Solution.lean` imports Mathlib only and restates every declaration byte-identically.

### Uncarried (report only; scope is the wall's)
- V3-UNCARRIED §3.1 (3.3), l. 744–748 — the forward half of the correspondence: the fixed-point form of a determinant-1, trace-t integer matrix has discriminant t² − 4 (l. 748: "of discriminant $t^2-4$, the fixed-point form of $M$; conjugacy classes"), and the correspondence of classes as a bijection (l. 748–749). The unit carries the backward half (`ra_025_attach`) and the transport (`ra_025_transport`, `ra_025_class_invariant`) — the pieces Theorem 3.6's reading needs — but no theorem states disc(fixedForm M) = (tr M)² − 4 det M or the class bijection. Background ("as usual", l. 744), not a numbered statement.
- V3-UNCARRIED Example 3.7, l. 960–975 — at t = 6, (p, n) = (2, 2); "The three classes of discriminant $32$ are:" (l. 962) the reduced forms (−4, 4, 1), (−2, 4, 2), (−1, 4, 4) with contents 1, 2, 1, and exactly one class — that of (−2, 4, 2) — descends from Γ0(2)⁺ (l. 966–968, l. 970–971). The descends column follows from `ra_025_necessity`/`ra_026_sufficiency` at t = 6 once the three forms are in hand; the class count "three" and the reduced representatives are carried by no theorem of the unit.
- Not uncarried here, named so a reader does not look for it: Theorem 3.6's closing clause "which by Theorem 3.3 is kernel(D)" (l. 866–868) is Theorem 3.3's (3.12), §3.2, another unit's statement; Proposition 3.1's uniqueness of (3.4) (l. 754) is §3.1's.

PART-1-CLOSED 2026-11-23T17:57:22Z

## Part 2 — the marks and the notes

PART-2-OPENED 2026-11-23T17:57:27Z

`V3-NOTES.md` sha256 `c11b28db50ba26a634100419d75dc16f30396bb77098e58f70832a7251eb12a0` — equal to the brief's. The served source's digest equals every record's (`formalization.yaml` l. 8, the specs' `4467dd95`), so no quoted passage moved; no `print moved` line is owed.

### (a) The marks
- V3-MARK RA-025 — route: printed · beyond: false — agrees with the manifest. `ra_025_necessity` runs the page's (a): N in the (3.20) shape (`ds_coset_iff`, both directions, p = 1 included), N² as (3.21) (`ds_fm_sq`), its fixed-point form as (3.22) with the factor a + d (`ds_fixedForm_K`); the trace gives (a + d)² = n², the page's "n = a+d" read up to sign (PSL), and the −N² branch is closed by the trace at t ≥ 3. The three correspondence theorems state the page's "as usual" (3.3) link (l. 744–749), nothing past it. The unit block (`UNITS-heavy-four.md` l. 9: N · P) marks it the same.
- V3-MARK RA-026 — route: printed · beyond: false — agrees with the manifest. Step 1 is the served (CA-03) per-prime choice case for case — (1, 0) when ℓ ∣ A, (−B, 2A) when ℓ ∤ 2A, (C, 1) when ℓ = 2 ∤ A (`ds_local`, matching l. 902–904) — then the CRT and the primitive lift (`ds_crt`, `ds_primitive`, l. 905–907); Step 2 the unimodular completion with A″ = q(x, y) and p ∣ B″ from (3.26) (`ds_step2`); Steps 3–4 the parity (3.29) and the unit identity (3.30) (`ds_step34`); (3.31)–(3.32) closed through `ra_025_attach`'s uniqueness and the class transport — the page's "∼ n q = 𝒬". The unit block (l. 10: N · P, changed in the served edition Y) the same; CA-03 is an October correction already in the served text, not a staged one, so notice item 6's `route: other` rule does not reach it.
- V3-MARK RA-028 — route: printed · beyond: false — agrees with the manifest, with one remark on the route word: the page prints no separate proof of Remark 3.8; it seats the remark under Theorem 3.6 (with a machine paragraph over the same range, l. 949–952). The Lean reads the three clauses off 3.6(a)/(b), with witness forms the page does not name — (1, t, 1) of content 1 and n·(p, −n p, 1) of content divisible by n — and the lists through "n = 1 ⇔ t + 2 squarefree". I read that as the page's own route (the remark is Theorem 3.6 evaluated on the range), so `printed`; a reader who reserves `printed` for a printed argument would write `other` — no statement changes either way. Beyond: each clause is stated on 3 ≤ t ≤ 30 only, no stronger than the print. The unit block (l. 11: N · P) the same.
- No leg carries `count_held`.

### (b) The notes
- Pattern lines (`level above|note for V₃|for V₃|uncarried`): none to answer.
- `_UNIT` l. 19 (counts: 10 theorems, 14 definitions, no split, no CC, no hold) — settled: my extraction reads 10 `theorem ra_` statements in each file and 14 non-theorem declarations (13 `def` + 1 structure), 72 lines byte-identical.
- `_UNIT` l. 40 (no `gamma0Plus`; Fricke definitions byte-identical to Floors') — settled: "descends" needs only the coset (l. 740–741); a `diff` of Descent `Challenge.lean` l. 44–45/49–50/54–55 against Floors `Challenge.lean` l. 46–47/53–54/66–67 is empty (exit 0).
- `_UNIT` l. 44 (descent matrix-side) — settled; my part 1 reads `Descends` as the page's l. 740–741 on `attach t q`, the form-side neighbour unused.
- `_UNIT` l. 51 (sign: both branches; −N² empty at t ≥ 3; N's trace ±n√p) — settled; part 1's sign section reads the same, and `ra_025_necessity`'s proof closes the −N² branch by the trace.
- `_UNIT` l. 74 (p = 1: coset = SL(2, ℤ)·S = SL(2, ℤ)) — settled; part 1 reads the same; `ds_coset_iff` holds at every p ≥ 1.
- `_UNIT` l. 84 (RA-025: class-level reading and the orientation q ↦ q ∘ g against g⁻¹ M g) — settled: I expanded `BinForm.comp` by hand (A′ = q(α, γ), C′ = q(β, δ)), `ra_025_transport` pairs it with g⁻¹ M g, and Step 2's A″ = q(x, y) is the first column of g (`ds_step2`, g = [[x, −w], [y, u]]) — the page's orientation; per-form statements plus `ra_025_class_invariant` deliver the class statement; the two-branch `ClassDescends` is the literal PSL reading.
- `_UNIT` l. 85 (RA-026: no step leaked into a hypothesis; served CA-03 lines read) — settled: the hypotheses are t ≥ 3, (3.4), disc t² − 4 and n ∣ content only; the source I read is the served one (digest `4467dd95`).
- `_UNIT` l. 86 (RA-028: quantifier shape, `ra_028_level`, the lists as their own theorem, 17 + 11) — settled; the two sets equal l. 979 and l. 981 element by element.
- `_V1` l. 28 (coset at every squarefree p, p = 1 included; "w₁ = id" stated nowhere) — settled.
- `_V1` l. 29 (level = (3.4)'s p; consistent with Remark 3.10) — settled; part 1 reads the same at l. 1031–1033.
- `_V1` l. 45 (RA-028 V1-GREEN) — settled; my reading agrees.
- `_V1` l. 76 (the check paragraph l. 949–958 pointed at, not quoted) — settled: it is machine evidence, not a formal statement for the unit to carry.
- `_V2` l. 14 (that seat's tail-check slip, recorded by it) — settled as a recorded process slip of the V₂ seat; my part-1 reading, formed without the specs, reaches the same verdict on every statement, so the slip shaped no statement. Nothing open.
- `_V2` l. 22 (`frickeCoset` V2-GREEN) — settled.
- `_V2` l. 44 (`ra_028_level` as the remark's presupposition) — settled.
- `_V2` l. 50 (the three Remark 3.8 clauses, no stronger, no weaker) — settled.
- `_V2` l. 61 (no clause fails at p = 1, n = 1, t = 3; no CC) — settled: Theorem 3.6 is true at p = 1 (t = 7, 14, 23 in range) and the Lean proves it at every squarefree p.
- BUILD-LOG l. 44–45 (RA-026 Steps 1–4 as `ds_local` / `ds_crt` / `ds_primitive` / `ds_step2` / `ds_step34`) — agrees with the mark `route: printed`; the call is the manifest's, and I concur.
- BUILD-LOG l. 52–53 (unused statement hypotheses `hn`, `ht`, `ht`/`ht'`, `ht'`; statements kept as signed) — settled: each unused hypothesis is a printed one (t ≥ 3, n ≥ 1, the range); keeping them keeps the statements the page's.
- BUILD-LOG l. 78–80 (proofs-phase lines appended; all legs PROVED; no STATEMENT-CHANGE-NEEDED) — settled.
- Notice item 1 (beyond the agreed scope; `scope: beyond-agreed`) — settled: `formalization.yaml` l. 9 and `scope_label` at l. 89.
- Notice item 2 (template addenda) — settled for this unit as far as the record shows (the V₁ line carries the smallest-level reading p = 1, n = 1, t = 3).
- Notice item 3 (neighbours; no imports; copied lemmas named) — settled: `Solution.lean` imports Mathlib only; `ds_mem_gamma0R` is `fl_mem_gamma0R` of Floors `Solution.lean` l. 127, same body, comment naming it; the three Fricke bodies are byte-identical to Floors'.
- Notice item 4 (sequential proof parts) — settled: one part closed all ten (`formalization.yaml` l. 81).
- Notice item 5 (build time) — settled: build 15:36:30Z–15:36:49Z (l. 86).
- Notice item 6 (corrections) — settled: no staged correction touches Theorem 3.6 (second look l. 262); CA-03 is applied in the served text; no count hold owed.
- Notice item 7 (unchanged rules) — nothing for this unit to answer.
- Second look F-10 (descent matrix-side; attach matrix; proper equivalence; transport proved in-unit) — taken up by the Lean whole. One difference of form: F-10 says "no sign branch", the Lean keeps g M g⁻¹ = ±N²; on a trace-t matrix with t ≥ 3 the −N² branch is empty (proved inside `ra_025_necessity`), so both define the same predicate, and the Lean's is the literal PSL reading. Settled.
- Second look F-11 (RA-028's statement is the descent clauses, the lists its proof) — taken up: the clauses are `ra_028_all_descend` / `ra_028_some_fails` / `ra_028_some_descends`, the "namely" sits in `ra_028_lists`. Settled.
- Second look l. 262–263 (no staged correction touches Theorem 3.6) — settled.
- Second look l. 278 (p = 1 standing line) — settled.
- Second look l. 290–294 (verdict LAUNCH-AFTER-FIXES; F-1 Reduction, F-2 Generation) — nothing owed by this unit; those items belong to the Reduction and Generation units.
- Second look's own reading l. 20–45 — mine differs on one line only: l. 36–37 call Example 3.7 a control, "not the theorem"; my part 1 lists Example 3.7 as V3-UNCARRIED (report only) because its class count at discriminant 32 and its reduced representatives are a printed formal claim no theorem carries. Whether it belongs in scope is the wall's.

### (c) Errata and candidates
- `ERRATA-design-v0.3.md:16` (the heavy forecast vs the measured 20 min for Descent) — settled; no bearing on a statement.
- RC-02 (`CANDIDATES-root-atlas-2026-11-23.md:15`, w₁ = S, not id) — settled: the unit uses `wMat 1` = S and states "w₁ = id" nowhere; the coset is the same set.
- RC-20 (`…addendum-2-units.md:7`, :11; with RC-21/RC-22 in the same table) — settled for this unit: those loci are §1 (1.2), §5.1 and §6 (6.25), not §3.3; Theorem 3.6 quantifies over squarefree p with p = 1 included and is true there, so nothing in this unit needs "p > 1".

### What part 2 changes in my reading
Nothing. V3-CLEAN stands; the two V3-UNCARRIED items stand (report only).

### Scan
- Unit scan over `lean-papers/RootAtlas/Descent/` (2026-11-23T17:59:09Z): output empty, exit 1 — no hit.
- Self-scan of this file (2026-11-23T17:59:09Z, before this block was appended): `0`, exit 1.

### Files
- Written: `lean-papers/specs/_V3-RA-Descent.md` (this file).
- Scratch (`Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Descent/scratch/V3/`): `decls-challenge.txt`, `decls-solution.txt`, `stmts-challenge.txt`, `stmts-solution.txt`, `floors-fricke.txt`, `descent-fricke.txt` (diff inputs); the pdf dump `served-pdf.txt` separately.
