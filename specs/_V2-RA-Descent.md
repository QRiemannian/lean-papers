edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · pdf e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f · 2026-11-23T15:12:33Z

# V2 — statement fidelity, unit RootAtlas.Descent (RA-025, RA-026, RA-028)

- brief: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Descent/SEAT-V2.md`, sha256 `0725dc20c71cc9f5975fb807c810f5d37fee08105a7549237647b51c1ade081f` (prefix equal to the dispatch prompt's `0725dc20c71cc9f5`), read 2026-11-23T15:12:29Z. Header and body name the same unit, files and digests; no mismatch.
- seat: fresh context, leaf, no Agent tool, no git, no web. First artefact (this file with its `edition_read:` line) on disk 2026-11-23T15:12:33Z.
- `lean-papers/RootAtlas/Descent/Solution.lean`: does not exist (`ls` at 15:12:33Z: No such file or directory). Not opened.
- `specs/_V1-RA-Descent.md`: not opened. Specs read only by `awk '/^V1:/{exit} {print}'`.
- Challenge.lean read: sha256 `10d4bcf2f27390a4c9a156545069612da12b0358e3d4a29037ec2aec30fd8d95` at 15:12:29Z and again at 15:16:00Z (unchanged).
- Served passages read by `sed -n`: l. 280–289, 724–770, 850–982 of `B1-PUB.md` (the check paragraphs at l. 949–958 read, not quoted). Served pdf rendered by `pdftotext -layout` into scratch: the statement of Theorem 3.6 (page 23), the definition of "descends from" (page 20) and Remark 3.8 with (3.34)–(3.35) (page 25) read as in the source; the render was removed from scratch after the read.

## V1 text that reached this seat
1. **Challenge.lean's module docstring, l. 11–12**, read at the first read of `Challenge.lean`, between 15:12:33Z and 15:15:00Z (the two clocks bracketing the read): "each signed `V1-GREEN`". This came **before** my judgment formed. It carries the verdict word only, no reasoning; every row below was read against the page independently of it.
2. **A tail check at 15:16:00Z** (to confirm each spec's last line before appending) printed the first 40–60 characters of each spec's `V1:` line: RA-025 "V1: V1-GREEN 2026-11-23T15:06:35Z — clause (a) as printed", RA-026 "… — cl", RA-028 "… — th". This came **after** my judgment formed (the table below was settled at 15:15:36Z, before that command). The tail check should have printed three characters only; recorded as a slip of this seat.

## Per-definition table (14; read at Challenge.lean l. 44–113)

| # | definition | page object | verdict | reading |
|---|---|---|---|---|
| 1 | `gamma0R p` | Γ0(p), l. 726 | V2-GREEN | mathlib's `CongruenceSubgroup.Gamma0 p` (lower-left ≡ 0 mod p) mapped into SL(2, ℝ) beside w_p. At p = 1 it is all of SL(2, ℤ). Body equal to `RootAtlas/Floors/Challenge.lean` l. 46–47 (`/usr/bin/grep -n -F` hit at l. 47). |
| 2 | `wMat p` | w_p, (3.1), l. 729 | V2-GREEN | (1/√p)[[0, −1], [p, 0]] literally; det 1; `wMat 1` = S. Body equal to Floors l. 53–54. |
| 3 | `frickeCoset p` | Γ0(p)·w_p, l. 735 | V2-GREEN | {h·w_p : h ∈ Γ0(p)} as real matrices, the page's coset at every squarefree p ≥ 1, p = 1 included (= SL(2, ℤ)·S = SL(2, ℤ)); −I ∈ Γ0(p), so the set is closed under N ↦ −N and N's trace may be +n√p or −n√p. No "w₁ = id": the only occurrence of RC-02 in the file is the docstring at l. 34 saying it is not used. Body equal to Floors l. 66–67. |
| 4 | `BinForm` | the triple of (3.3), l. 743–746; "binary quadratic forms", l. 857 | V2-GREEN | Ax² + Bxy + Cy² over ℤ, odd B admitted (as (3.3) requires: (C, D − A, −B) has D − A of either parity). Not mathlib's `QuadraticForm`, whose discriminant needs ⅟2 — the triple is the page's object. |
| 5 | `BinForm.disc` | B² − 4AC, l. 746–748, (3.24) | V2-GREEN | The page's convention: (D − A)² + 4BC = t² − 4 for (3.3); Example 3.7's (−4, 4, 1) has 16 + 16 = 32. |
| 6 | `BinForm.content` | gcd of the coefficients, l. 748–749, l. 288–289 | V2-GREEN | `Int.gcd` (natAbs-based, ℕ-valued) of the three; sign-blind as the page's gcd is. "n divides the content" is `n ∣ q.content` in ℕ. |
| 7 | `BinForm.comp q g` | the SL(2, ℤ) action "class" presupposes, l. 748, l. 857; Step 2's transformed form, l. 909–910 | V2-GREEN | The three coefficients expanded by hand from q(αx + βy, γx + δy) with g = [[α, β], [γ, δ]] = [[g00, g01], [g10, g11]]: x²: Aα² + Bαγ + Cγ²; xy: 2Aαβ + B(αδ + βγ) + 2Cγδ; y²: Aβ² + Bβδ + Cδ² — the Lean text term for term. A″ = q(α, γ) = q(x, y) for first column (x, y), as Step 2 reads. |
| 8 | `BinForm.ProperEquiv` | "class" under SL(2, ℤ), l. 748, l. 857; proper by Example 3.7's three classes at discriminant 32, l. 960–968 | V2-GREEN | ∃ g ∈ SL(2, ℤ), q' = q ∘ g: proper equivalence. Used by no theorem (the theorems quantify over g or over every q directly); it names 𝒬, and it is the page's object, not a neighbour. |
| 9 | `fixedForm M` | (3.3), l. 743–746 | V2-GREEN | (M 1 0, M 1 1 − M 0 0, −M 0 1) = (C, D − A, −B) literally. |
| 10 | `attach t q` | (3.3) read backwards: the matrix of determinant 1 and trace t whose fixed-point form is q, l. 743–749 | V2-GREEN | [[(t − B)/2, −C], [A, (t + B)/2]]. **Integer division tested:** every use of `attach` in a theorem sits under `q.disc = t² − 4` (or under the disc-preserving `q.comp g` beside it in `ra_025_class_invariant`), which forces B ≡ t (mod 2), so both divisions are exact and no rounding convention enters. Its trace-(+t) choice is the page's "matrix … of trace t", t ≥ 3; the other PSL representative −M carries the form −q, of the same content, so no theorem's content depends on the sign choice. `ra_025_attach` states det = 1, trace = t, form = q, uniqueness — nothing is assumed in the definition. Scratch: 4146 forms of disc t² − 4 (3 ≤ t ≤ 39), 0 failures of det 1 / trace t / form q. |
| 11 | `ClassDescends p M` | "a conjugacy class of PSL(2, ℤ) descends from Γ0(p)⁺ when it contains N² for some N in the Fricke coset", l. 739–741 | V2-GREEN | ∃ g ∈ SL(2, ℤ), ∃ N ∈ Γ0(p)·w_p, g M g⁻¹ = N² ∨ g M g⁻¹ = −N² (as real matrices). The PSL class of ±M is {±g M g⁻¹}; it contains the PSL element ±N² exactly when one branch holds — the literal PSL reading, both branches kept, N's trace sign free, no trace constraint on N (the page imposes none). **Matrix-side, as on the page.** Not vacuous and not universal: N² = −h·(w_p h w_p⁻¹) is integral; at t = 6, p = 2 a scratch search (h ∈ Γ0(2), entries in [−6, 6]) found 6 integral trace-6 squares N², all with fixed-point forms of content 2, and of Example 3.7's three reduced forms only (−2, 4, 2) has an attached matrix SL(2, ℤ)-conjugate (g entries in [−5, 5]) to one of them — the page's table, read through the Lean definition. |
| 12 | `Descends p t q` | "𝒬 descends from Γ0(p)⁺", l. 740–741 through (3.3) and l. 748–749 | V2-GREEN | `ClassDescends p (attach t q)`: the page's l. 740–741 definition applied to the conjugacy class attached to the form by (3.3) — not the form-side neighbour "q is equivalent to the form of some N²". The passage between a class of forms and its conjugacy class is carried by `ra_025_attach`, `ra_025_transport`, `ra_025_class_invariant` (stated theorems) and appears in no hypothesis. Γ0(p)⁺ itself enters only through its Fricke coset, exactly as l. 740–741 has it. |
| 13 | `tracesN1` | (3.34), l. 979 | V2-GREEN | The printed set, 17 elements, transcribed. Recomputed at 15:15:00Z (scratch Python): {t ∈ [3, 30] : t + 2 squarefree} has 17 elements, equal to (3.34). Defined as the printed list, not as the squarefree set, so the "namely" is a theorem (`ra_028_lists`). |
| 14 | `tracesN2` | (3.35), l. 981 | V2-GREEN | The printed set, 11 elements, transcribed; recomputed at 15:15:00Z: {t ∈ [3, 30] : t + 2 not squarefree} has 11 elements, equal to (3.35); 17 + 11 = 28, the number of traces in [3, 30]. |

## Per-theorem table (10)

| leg | theorem | printed words | verdict | reading |
|---|---|---|---|---|
| RA-025 | `ra_025_attach` | l. 743–749: the matrix of det 1 and trace t and its form (3.3); the correspondence | V2-GREEN | Under disc = t² − 4: det = ((t² − B²) + 4AC)/4 = 1, trace t, form (A, B, C), and uniqueness (trace t and form q fix all four entries). A restatement of (3.3) read backwards, not a new claim; the carrier of the form → matrix direction. |
| RA-025 | `ra_025_transport` | l. 748–749: conjugacy classes correspond to form classes | V2-GREEN | fixedForm(g⁻¹ M g) = (fixedForm M) ∘ g. Orientation: Q_M(v) = det(v, Mv) = Cx² + (D − A)xy − By², so Q_{g⁻¹Mg}(v) = det(g⁻¹)·det(gv, Mgv) = Q_M(gv) = (Q_M ∘ g)(v). Holds for every integer M (no det needed). Scratch: 2000 random (M, g), 0 mismatches. |
| RA-025 | `ra_025_class_invariant` | l. 748–749: "the content of a class is the gcd of the coefficients of any of its forms"; "𝒬 descends" a class property | V2-GREEN | Discriminant, content, and `Descends p t ·` constant on proper orbits (the last via attach t (q ∘ g) = g⁻¹ (attach t q) g, from the two theorems above). With "∀ q of discriminant t² − 4" in the main theorems this is exactly "a class 𝒬". |
| RA-025 | `ra_025_necessity` | Theorem 3.6(a), l. 856–861 | V2-GREEN | Hypotheses: t ≥ 3 (an integer ≥ 3 is a natural number), p squarefree, n ≥ 1, t + 2 = p n² ((3.4)); q of discriminant t² − 4 ("a class 𝒬", any member); `Descends p t q` ("𝒬 descends from Γ0(p)⁺"). Conclusion n ∣ content. No stronger, no weaker; nothing about the transport, the coset shape (3.20) or the sign of a + d in any hypothesis. The level p is fixed by (3.4), i.e. "relative to the level p — the squarefree part of t + 2" (l. 866–867). |
| RA-026 | `ra_026_sufficiency` | Theorem 3.6(b), l. 856–858, l. 863–864 (served lines, CA-03 applied) | V2-GREEN | Same setting; `n ∣ q.content` → `Descends p t q`. **The trap:** no hypothesis supplies a vector, a CRT choice, a completion, a parity n ≡ B₁, the unit identity (3.30), a coset element, or a conjugating matrix; the hypotheses are ht, hp, hn, htpn, hq, hc only. The conclusion's −N² branch is empty at t ≥ 3 (N has det 1, so tr(−N²) = 2 − (tr N)² ≤ 2), so the disjunction does not weaken the conclusion. |
| RA-028 | `ra_028_level` | Remark 3.8's presupposition: "the traces with n = 1" reads n off t via (3.4), l. 753, l. 856–857 | V2-GREEN | ∃ (p, n) with p squarefree, n ≥ 1, t + 2 = p n², for 3 ≤ t ≤ 30: Proposition 3.1's existence half restricted to the remark's range, the remark's own presupposition, not an addition. It keeps the four ∀-(p, n) theorems from reading as vacuous. |
| RA-028 | `ra_028_lists` | "exactly at the traces with n = 1, namely (3.34)"; "exactly at the traces with n ≥ 2, namely (3.35)", l. 977–981 | V2-GREEN | (n = 1 ↔ t ∈ (3.34)) ∧ (n ≥ 2 ↔ t ∈ (3.35)) at the (3.4) data of t: the remark's "namely", its own clause, not hidden in the descent theorems. True by the recount above. |
| RA-028 | `ra_028_all_descend` | clause 1: "every class descends exactly at the traces with n = 1, namely (3.34)" | V2-GREEN | For 3 ≤ t ≤ 30 at its (p, n): (∀ q of disc t² − 4, Descends p t q) ↔ t ∈ (3.34). A statement about descent against the printed set; the squarefree computation is proof, not content. |
| RA-028 | `ra_028_some_fails` | clause 2: "some class fails to descend exactly at the traces with n ≥ 2, namely (3.35)" | V2-GREEN | (∃ q of disc t² − 4, ¬ Descends p t q) ↔ t ∈ (3.35). Printed as its own clause; stated as its own theorem. |
| RA-028 | `ra_028_some_descends` | clause 3: "no trace in that range fails to have a descending class", l. 982 | V2-GREEN | ∃ q of disc t² − 4 with Descends p t q, for every t in the range. |

Remark 3.8, the three clauses: each stands as one theorem, no stronger (stated at the remark's range only, not extended beyond t ≤ 30) and no weaker (both directions of "exactly"); the added theorems (`ra_028_level`, `ra_028_lists`) are the remark's presupposition and its "namely", not additions.

## The level values read

| statement | p = 1 (t = 7, 14, 23 in [3, 30]; t + 2 = n²) | n = 1 (t + 2 squarefree) | t = 3 (p = 5, n = 1) |
|---|---|---|---|
| definitions 1–3 | Γ0(1) = SL(2, ℤ); `wMat 1` = S; coset = SL(2, ℤ)·S = SL(2, ℤ); RC-02's "w₁ = id" (served l. 773) stated nowhere | — | Γ0(5), w_5 |
| `ra_025_necessity` | holds: N ∈ SL(2, ℤ) has tr N = ±n and N² = (tr N)N − I, so fixedForm(N²) = (tr N)·fixedForm(N) and n ∣ content (−N² branch empty). Example t = 7, n = 3. | true and trivial (1 ∣ content) — trivial on the page too; not a definitional accident; the clause carries its content at n ≥ 2 | as n = 1 |
| `ra_026_sufficiency` | holds: q = n·q′ with disc q′ = (t² − 4)/n² = n² − 4; N = attach n q′ ∈ SL(2, ℤ) has trace n, N² = nN − I has trace t and form n q′ = q, so N² = attach t q (g = 1). Example t = 7: (3, −9, 3) descends. | the substantive case: every class of disc t² − 4 descends from Γ0(t + 2)⁺ | disc 5, one proper class (1, 1, −1); Proposition 3.1's N² = [[4, −1], [5, −1]] has form (5, −5, 1) of disc 5 |
| `ra_028_*` | t = 7, 14, 23 all in (3.35): (1, t, 1) (content 1, disc t² − 4) fails since n ≥ 3; n·(1, −n, 1) (disc n²(n² − 4) = t² − 4) descends | the (3.34) half; all descend | 3 ∈ (3.34) |

No clause fails or degenerates at p = 1, at n = 1, or at t = 3. No correction candidate. No `V2-CC`: the printed statements are neither false nor vacuous.

## Rules carried
- **"Not specced, by the record":** none of the three specs (above their `V1:` lines) says a printed clause is not in the record or print-only (`/usr/bin/grep -n -i -E 'print-only|not in the record|by the record|not specced'` on the awk-cut text, 15:15:36Z: no hit in any of the three). Rule not triggered. For RC-02, which the specs leave unstated: `/usr/bin/grep -rn -F` on the (3.7) "w₁ = id" token under `Orchestrator/Papers/B1/`: 3 hits — `draft/B1-FULL.md:763`, `draft/B1-PUB.md:773`, `draft/section-3-reset.md:62`; the served locus is l. 773, as RA-025 §6 names it; the Challenge states it nowhere.
- **A moved draft:** the specs cite only `B1-PUB.md` (frozen, digest equal) and the served pdf (digest equal) by digest; the Floors neighbour is cited by line, and its three bodies were found byte-equal at Floors l. 47, 54, 67 (`/usr/bin/grep -n -F`, 15:15:00Z; the cited l. 46, 53, 66 are the `def` lines). Nothing moved.
- **A brief cut from another unit's brief:** no mismatch between header, body and dispatch prompt.

## Drifts
None. No theorem and no definition is a neighbour of the page's object, and no hypothesis carries the transport or any step of the four-step construction.

## Verdict
**V2-GREEN** for all 10 theorems and all 14 definitions.

## Signature
At 2026-11-23T15:18:06Z, in one shell chain: `shasum -a 256 RootAtlas/Descent/Challenge.lean` = `10d4bcf2f27390a4c9a156545069612da12b0358e3d4a29037ec2aec30fd8d95`, equal to `statement_sha256_draft:` in `formalization.yaml`; the two lines appended after it:
```
statement_sha256: "10d4bcf2f27390a4c9a156545069612da12b0358e3d4a29037ec2aec30fd8d95"
v2_signed: "2026-11-23T15:18:06Z"
```
`V2: V2-GREEN 2026-11-23T15:18:06Z — …` appended as the last line of `specs/RA-025.md`, `RA-026.md`, `RA-028.md` (below each `V1:` line, by `printf '%s\n' … >>`).

## Scan
The brief's self-scan command (its pattern not pasted here), on the five files, run at 2026-11-23T15:18:14Z after the signature (exit 1, clean), and again after this section was written (see the return):
```
specs/_V2-RA-Descent.md:0
RootAtlas/Descent/formalization.yaml:0
specs/RA-025.md:0
specs/RA-026.md:0
specs/RA-028.md:0
```

## Files written
- `lean-papers/specs/_V2-RA-Descent.md` (this file)
- `lean-papers/RootAtlas/Descent/formalization.yaml` (the two signature lines, appended after `statement_sha256_draft:`)
- `lean-papers/specs/RA-025.md`, `RA-026.md`, `RA-028.md` (one `V2:` line appended to each)
- scratch: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Descent/scratch/V2/defs_check.py` (the pdf render written there was removed after the read)
