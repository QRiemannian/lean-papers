# V₁ — spec fidelity, unit RootAtlas.Descent (RA-025, RA-026, RA-028)

edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · pdf e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f · 2026-11-23T15:01:27Z

- Seat: V₁, fresh context, leaf, no git, no web. Brief `atlas-lean/units/Descent/SEAT-V1.md`, sha256 `ce1ce25772bca17b8cd70423790fe459c551f219ec6a1342e899c213fa1c14f1` (checked 2026-11-23T15:01:23Z, begins `ce1ce25772bca17b` as dispatched). `UNITS-heavy-four.md` sha256 `1bc487c8325d85e2be0c149c21a09b0e80397988f27a770e0d9e3dc32b01336d` (begins as the brief says). Both served digests equal the brief's.
- Order of reading: the served source first (`B1-PUB.md` l. 270–295, 720–1040 by `sed -n`), then the served pdf (`pdftotext -layout`, Theorem 3.6 through Remark 3.8: the text reads as the source, the CA-03 lines of the proof of (b) included), then the four specs.
- Header/body check: the brief's body names no unit, module, file or digest its header does not. No mismatch.
- Independent check: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Descent/scratch/V1/v1_check.py` (sha256 `488c3f3f0766f941…`), run 2026-11-23T15:03:54Z with search box 80, output `v1_check.out` (sha256 `ebfe4e70ace1750f…`). Exact integer arithmetic. Descent decided from the coset side: every Fricke-coset element N = (1/√p)[[pa, b], [pc, pd]], pad − bc = 1, a + d = ±n, |a|, |c| ≤ 80, its N² and fixed-point form computed, (3.21)–(3.22) asserted on each, the proper class of the fixed-point form taken by its reduced cycle; the classes of discriminant t² − 4 enumerated by reduced forms. A first run at box 12 left 6 classes at t = 28 (p = 30) unwitnessed; at box 80 none — a box-size effect, recorded.

## Per-leg verdicts

| leg | verdict | parse check | level values tested (own check) |
|---|---|---|---|
| RA-025 | **V1-GREEN** | `0 Lean line(s) over 100 code points` | p = 1: t = 7 (n = 3; 3 classes, 1 descends), t = 14 (n = 4; 8 classes, 2 descend), t = 23 (n = 5; 6 classes, 2 descend) — 0 descending classes with n ∤ content. n = 1: t = 3, 4, 5, 8 — trivially true (1 ∣ content), all classes descend. t = 3: p = 5, n = 1, 1 class, descends. Over 3 ≤ t ≤ 30: 0 violations of (a); (3.21)–(3.22) hold on every enumerated coset element, both signs of a + d. |
| RA-026 | **V1-GREEN** | `0 Lean line(s) over 100 code points` | p = 1: t = 7, 14, 23 — every class with n ∣ content has a witness N ∈ SL(2, ℤ) = SL(2, ℤ)·S. n = 1: t = 3, 4, 5, 8 — every class has a witness. t = 3: the one class of discriminant 5 has a witness. Over 3 ≤ t ≤ 30 (box 80): 0 classes with n ∣ content left without a witness. |
| RA-028 | **V1-GREEN** | `0 Lean line(s) over 100 code points` | The three clauses recomputed over 3 ≤ t ≤ 30 from the coset-side table: {t : every class descends} = (3.34), {t : some class fails} = (3.35), {t : some class descends} = {3, …, 30}; {t : n = 1} = (3.34) (17), {t : n ≥ 2} = (3.35) (11). p = 1 traces 7, 14, 23 all in (3.35); t = 3 in (3.34). |

No CC on any leg; I agree with the author's "no CC-CANDIDATE". No split in the unit (none reported, none found).

## Convention checks (the brief's "look hardest" items)

- **Descent is matrix-side, read through (3.3).** `Descends p t q := ClassDescends p (attach t q)`. `ClassDescends` is l. 739–741 literally: the PSL(2, ℤ) class of ±M contains the PSL element ±N² for some N in Γ0(p)·w_p, read as ∃ g ∈ SL(2, ℤ), ∃ N ∈ `frickeCoset p`, g M g⁻¹ = N² ∨ = −N². Conjugation is by PSL(2, ℤ) (g ∈ SL(2, ℤ)), not by Γ0(p)⁺ or SL(2, ℝ); both sign branches kept; N's trace sign unconstrained (±n√p both admitted; my search uses both and both occur). The form-side neighbour is not used. GREEN.
- **The attached matrix has q as its fixed-point form by (3.3).** `attach t q` = [[(t − B)/2, −C], [A, (t + B)/2]]; (3.3) applied gives (A, B, C); det = (t² − disc)/4 = 1; trace t; it is the unique integer matrix of trace t with fixed-point form q. 2000 random instances, 0 failures. Convention confirmed: the trace-(+t) representative of the PSL element. The other choice (the trace-(−t) matrix with the same form) is the inverse class up to sign; descent is closed under N ↦ N⁻¹ (w_p normalises Γ0(p)) and content under q ↦ −q, so the choice cannot change a truth value.
- **The orientation of the transport.** Q_M(v) = det(v, Mv) is exactly (3.3)'s form (C x² + (D − A) x y − B y²), so fixedForm(g⁻¹ M g) = (fixedForm M) ∘ g with (q ∘ g)(v) = q(g v). 2000 random (M, g), 0 failures; the opposite orientation (g M g⁻¹) agrees on only 33/500 — the control separates them. `BinForm.comp`'s three coefficients are the expansion of q(αx + βy, γx + δy), term by term. GREEN.
- **The transport is proved, never assumed.** It is carried by `ra_025_attach`, `ra_025_transport`, `ra_025_class_invariant` (stated theorems, true as stated — the class-invariance of descent follows from the first two and the conjugation-invariance of `ClassDescends`), and it is a hypothesis of no theorem in the unit (every hypothesis named below).
- **Proper classes.** `ProperEquiv` is SL(2, ℤ)-orbit. My enumeration reproduces Example 3.7 exactly: three proper classes at discriminant 32, (−4, 4, 1) content 1 no · (−2, 4, 2) content 2 yes · (−1, 4, 4) content 1 no. GREEN.
- **Quantification over forms = quantification over classes.** Every theorem is ∀ q of discriminant t² − 4 (or ∃ q, in RA-028). With content and descent constant on proper classes (`ra_025_class_invariant`), the per-form statement is the class statement: "𝒬 descends" and "content of 𝒬" are the per-form predicates at any member. Faithful to l. 748–749.
- **The Fricke coset at every squarefree p, p = 1 included.** `frickeCoset p` = Γ0(p)·w_p literally (l. 735), with `wMat 1` = (√1)⁻¹·[[0, −1], [1, 0]] = S by (3.1). RC-02's "w₁ = id" (l. 773) is stated nowhere: the three specs and the summary name it only as the reading not used (RA-025 l. 45 and l. 208, RA-026 l. 44, RA-028 l. 47, summary l. 74).
- **The level.** All statements at the (3.4) level p (the squarefree part of t + 2); consistent with Remark 3.10 (l. 1027–1034), which reads every unqualified "descends" of §3.3 at that level. RA-025 §6 carries the trailing sentence l. 866–868 as a pointer only. GREEN.

## Hypotheses of every theorem, with the printed words

- `ra_025_attach (t q) (hq : q.disc = t ^ 2 - 4)` — hq ← (3.3) "of discriminant t² − 4" (l. 746). A grading lemma of the definitions; restates l. 743–749.
- `ra_025_transport (M g)` — no hypothesis. The SL(2, ℤ) action presupposed by "classes" (l. 748) and Step 2's "transformed form" (l. 909–910).
- `ra_025_class_invariant (p t q) (hq) (g)` — hq ← l. 746. Content and descent constant on a proper class: l. 748–749 ("the content of a class is the gcd of the coefficients of any of its forms"; "conjugacy classes … correspond to classes of such forms").
- `ra_025_necessity` — `ht : 3 ≤ t` ← "Fix an integer t ≥ 3" (l. 856); `hp : Squarefree p`, `hn : 1 ≤ n`, `htpn : t + 2 = p * n ^ 2` ← "write t + 2 = p n² with p squarefree, as in (3.4)" (l. 856–857; (3.4) l. 753 carries n ≥ 1); `q`, `hq` ← "Let 𝒬 be a class of binary quadratic forms of discriminant t² − 4" (l. 857–858); `hd : Descends p t q` ← "if 𝒬 descends from Γ0(p)⁺" (l. 860). Conclusion `n ∣ q.content` ← "n divides the content of 𝒬" (l. 860–861). No hypothesis carries the coset shape (3.20), the identity (3.22), or the matrix-to-form transport.
- `ra_026_sufficiency` — ht, hp, hn, htpn, q, hq as above; `hc : n ∣ q.content` ← "if n divides the content of 𝒬" (l. 863); conclusion `Descends p t q` ← "then 𝒬 descends from Γ0(p)⁺" (l. 863–864). No hypothesis gives a vector, a CRT choice, a completion, a parity n ≡ B₁, the unit identity (3.30), a coset element, or a conjugating matrix — the four steps and the "∼" of (3.32) are all the proof seat's.
- `ra_028_level (t) (ht) (ht')` — ht, ht' ← "Over 3 ≤ t ≤ 30" (l. 977). Conclusion: a (3.4) factorisation exists.
- `ra_028_lists`, `ra_028_all_descend`, `ra_028_some_fails`, `ra_028_some_descends` — ht, ht' ← "Over 3 ≤ t ≤ 30"; hp, hn, htpn ← the n of "the traces with n = 1 / n ≥ 2" and the level of "descends", which are (3.4)'s via Theorem 3.6 (l. 856–857). No hypothesis carries a descent fact or Theorem 3.6.

## Per-leg reasons

- **RA-025 — V1-GREEN.** `ra_025_necessity` is clause (a) at l. 860–861, no stronger, no weaker: same domain (t ≥ 3 integer, the (3.4) pair, every form of discriminant t² − 4 = every proper class), same conclusion (n divides the gcd of the three coefficients), descent the page's matrix-side definition. The three transport theorems restate l. 743–749 and are true as stated (own check above). True at p = 1, n = 1, t = 3 (values in the table).
- **RA-026 — V1-GREEN.** `ra_026_sufficiency` is clause (b) at l. 863–864, read on the served (CA-03) lines; I read the served source and the served pdf, which agree. The conclusion's second branch (−N²) does not weaken it: tr(−N²) = 2 − (tr N)² ≤ 2 < t. The trap is clear: no step of the construction and no part of the transport sits in a hypothesis. True at p = 1, n = 1, t = 3.
- **RA-028 — V1-GREEN.** The remark's three clauses are `ra_028_all_descend`, `ra_028_some_fails`, `ra_028_some_descends`, each at the remark's range and level, no stronger, no weaker; the "namely" identifications are their own theorem (`ra_028_lists`), so the squarefree lists sit as the remark's identification and the proof's computation, not inside the descent clauses. `ra_028_level` is the remark's own presupposition (n is read off t; Proposition 3.1's existence half, restricted to the range): it keeps the ∀-(p, n) clauses from holding vacuously and adds no claim the page does not make. All three clauses and both lists come out true in my coset-side recomputation.

## Per-definition lines (each checked against the page, not against the neighbour)

- `gamma0R p` — GREEN. §3.1 l. 726 "Γ0(p) the Hecke congruence subgroup of level p": mathlib's `CongruenceSubgroup.Gamma0 p` cast into SL(2, ℝ); at p = 1 all of SL(2, ℤ). Body byte-identical to `RootAtlas/Floors/Challenge.lean:46` (the cited line holds the def), which is not the evidence.
- `wMat p` — GREEN. (3.1) l. 729 literally, (√p)⁻¹·[[0, −1], [p, 0]]; `wMat 1` = S. Floors l. 53 identical.
- `frickeCoset p` — GREEN. l. 735 "We call Γ0(p) w_p the Fricke coset", as the set {h·w_p : h ∈ Γ0(p)} of real matrices; closed under N ↦ −N (−I ∈ Γ0(p)), so it is the full preimage of the PSL coset. Its elements are exactly (1/√p)[[pa, b], [pc, pd]] with pad − bc = 1 (h = [[α, β], [pγ, δ]] gives (1/√p)[[pβ, −α], [pδ, −pγ]]) — the shape (3.20), left a lemma, as on the page. Not the "other coset of an index-2 extension", which is the neighbour that breaks at p = 1. Floors l. 66 identical.
- `BinForm` — GREEN. The coefficient triple (A, B, C) for A x² + B x y + C y², (3.3) l. 743–746. Not mathlib's `QuadraticForm` (no discriminant B² − 4AC over ℤ): the paper's object is the triple.
- `BinForm.disc` — GREEN. B² − 4AC: (3.3)'s form (C, D − A, −B) has (D − A)² + 4BC = t² − 4 at det 1; (3.24) l. 895 uses the same convention.
- `BinForm.content` — GREEN. gcd of the three coefficients (l. 748–749, §1.5 l. 288–289), ℕ-valued `Int.gcd`, so "n divides the content" is `n ∣ q.content` in ℕ, with n ≥ 1.
- `BinForm.comp q g` — GREEN. q(αx + βy, γx + δy), the expansion term by term; its A-coefficient q(α, γ) is Step 2's A″ = q(x, y) for the completed first column (l. 909–910). Right action.
- `BinForm.ProperEquiv` — GREEN. SL(2, ℤ) orbit; proper, by Example 3.7's count of three (reproduced).
- `fixedForm M` — GREEN. (3.3) l. 743–746 literally: (M₁₀, M₁₁ − M₀₀, −M₀₁) = (C, D − A, −B).
- `attach t q` — GREEN. (3.3) read backwards: the unique trace-t integer matrix with fixed-point form q; its det, trace, form and uniqueness are a stated theorem, not built in. Integer division exact under the discriminant hypothesis (B ≡ t mod 2).
- `ClassDescends p M` — GREEN. l. 739–741 literally, both PSL sign branches, conjugation in PSL(2, ℤ), N anywhere in the coset.
- `Descends p t q` — GREEN. l. 740–741 through (3.3) and l. 748–749: the class of forms descends when the corresponding conjugacy class (that of the attached trace-t matrix) does — the page's object, not the form-side neighbour.
- `tracesN1` — GREEN. (3.34) l. 979, 17 entries, transcribed literally (compared against the source and the pdf).
- `tracesN2` — GREEN. (3.35) l. 981, 11 entries, transcribed literally.

## Drifts

None.

## CCs

None. The served statement of Theorem 3.6 (both halves) and Remark 3.8 is true at every level value tested and over the whole of 3 ≤ t ≤ 30 by the coset-side recomputation; nothing is vacuous (n = 1 makes (a) trivial but true, and makes (b) the substantive "every class descends" — neither degenerates).

## Rules carried

- Print-only grep: no spec or the summary says a printed clause is print-only or not in the record (`/usr/bin/grep -n -i -E 'print-only|not in the record|print only'` on the four spec files: no hit, exit 1). No grep owed under the rule.
- Moved draft: the specs cite only `B1-PUB.md` (served, frozen, digest unchanged) and the neighbour `RootAtlas/Floors/Challenge.lean` by line (46, 53, 66 — each holds the named def, read at 15:02Z). No moved quote.
- The paper's check paragraph at l. 949 (to l. 958) is pointed at, not quoted.

## Scan

Final run 2026-11-23T15:06:41Z on this file and the three specs, after the append (exit 1, clean): `_V1-RA-Descent.md:0` · `RA-025.md:0` · `RA-026.md:0` · `RA-028.md:0`. Parse re-run after the append: 0 Lean line(s) over 100 code points on each spec.

## Files

- written: `lean-papers/specs/_V1-RA-Descent.md` (this file); one `V1:` line (clock 2026-11-23T15:06:35Z) appended at the end of each of `lean-papers/specs/RA-025.md`, `RA-026.md`, `RA-028.md` (nothing above it edited).
- scratch (a later stage may read): `…/units/Descent/scratch/V1/v1_check.py`, `v1_check.out` (box 80 run), `pdf.txt` (the served pdf rendered by `pdftotext -layout`).
