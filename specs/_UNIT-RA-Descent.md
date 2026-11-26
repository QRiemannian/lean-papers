# Unit RootAtlas.Descent — step M (statement author), unit summary

- unit: RootAtlas.Descent — directory `lean-papers/RootAtlas/Descent/`, namespace `RootAtlas.Descent`, build targets `RootAtlas.Descent.Challenge` / `.Solution`; scope: **beyond the agreed scope** (Theorem 3.6, one of the four heavy theorems ordered after the twelve units; where it lands it carries PROVED BEYOND THE AGREED SCOPE)
- paper: The Root Atlas of the Modular Neighborhood
- brief: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Descent/SEAT-M.md` (sha256 `416ca75ff8fab0ebcb7e3bee2cac0ddc9f01459f20d82ec472db08819a78d1d5`, checked at the start, 2026-11-23T14:47Z)
- source_sha256: `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (`B1-PUB.md`, read 2026-11-23T14:47:40Z — equal to the brief's)
- pdf_sha256: `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (read 2026-11-23T14:47:40Z — equal to the brief's; pages 23–25 read by `pdftotext -layout`)
- mathlib pin: `db584cd6d46c92f209a44c0f1c829460d327499d` (`lean-papers/lake-manifest.json`), Lean `v4.33.0` (`lean-toolchain`)
- seat began 2026-11-23T14:47:40Z; first artefact `specs/RA-025.md` on disk 2026-11-23T14:49:37Z; summary clock 2026-11-23T14:58:27Z

## 1 · The legs

| leg (block row) | spec file | status | theorems | route | count_held |
|---|---|---|---|---|---|
| RA-025 | `RA-025.md` | SPEC-DRAFT | `ra_025_attach`, `ra_025_transport`, `ra_025_class_invariant`, `ra_025_necessity` | printed | — |
| RA-026 | `RA-026.md` | SPEC-DRAFT | `ra_026_sufficiency` | printed | — |
| RA-028 | `RA-028.md` | SPEC-DRAFT | `ra_028_level`, `ra_028_lists`, `ra_028_all_descend`, `ra_028_some_fails`, `ra_028_some_descends` | printed | — |

Counts (from the probe file, `/usr/bin/grep -c '^theorem'`): **10 theorems** over 3 spec files; **14 definitions** (`/usr/bin/grep -c -E '^(noncomputable )?def|^@\[ext\] structure'`). No split. No CC-CANDIDATE. No leg held. Every leg reads `beyond: false`, `route: printed`, `scope: beyond-agreed`. RA-026 is the leg changed in the served edition (CA-03): its served lines were read as the statement; the October text was not read.

## 2 · Every definition the Challenge will introduce (one list; Lean text in `specs/RA-025.md` §3 for the first twelve and `specs/RA-028.md` §3 for the last two, the probe's text byte for byte)

| definition | defining locus in `B1-PUB.md` | used by |
|---|---|---|
| `gamma0R p` — Γ0(p) in SL(2, ℝ) (mathlib `CongruenceSubgroup.Gamma0 p`, cast) | §3.1 l. 726; restated from `RootAtlas/Floors/Challenge.lean:46` | all |
| `wMat p` — w_p = (1/√p)[[0, −1], [p, 0]] | (3.1) l. 729; restated from Floors l. 53 | all |
| `frickeCoset p` — Γ0(p)·w_p as real matrices | l. 735; restated from Floors l. 66 (the shape (3.20) is a lemma for the proof seat) | all |
| `BinForm` — the triple (A, B, C) | (3.3) l. 743–746; l. 857 | all |
| `BinForm.disc` — B² − 4AC | l. 746–748; (3.24) l. 895 | all |
| `BinForm.content` — gcd of the coefficients (`Int.gcd`, ℕ-valued) | l. 748–749; §1.5 l. 288–289 | all |
| `BinForm.comp q g` — q(αx + βy, γx + δy), the SL(2, ℤ) action | l. 748, l. 857 ("class"); Step 2's transformed form l. 909–910 | all |
| `BinForm.ProperEquiv` — q' = q ∘ g, g ∈ SL(2, ℤ) | "class", l. 748, l. 857; proper by Example 3.7's count l. 960–968 | names 𝒬 |
| `fixedForm M` — (C, D − A, −B) | (3.3) l. 743–746 | all |
| `attach t q` — [[(t − B)/2, −C], [A, (t + B)/2]] | (3.3) read backwards, l. 743–749 | all |
| `ClassDescends p M` — ∃ g ∈ SL(2, ℤ), ∃ N ∈ Fricke coset, g M g⁻¹ = N² ∨ = −N² | l. 739–741, literally | all |
| `Descends p t q` — `ClassDescends p (attach t q)` | l. 740–741 through (3.3), l. 748–749 | all |
| `tracesN1` — the set (3.34) | l. 979 | RA-028 |
| `tracesN2` — the set (3.35) | l. 981 | RA-028 |

No `gamma0Plus`: Γ0(p)⁺ enters "descends" only through its Fricke coset (l. 740–741). No neighbour defines binary forms; Bf is built here. Nothing is imported from another unit; the three Fricke definitions are restated with bodies byte-identical to Floors' and are signed against the page.

## 3 · How the class-level reading and the transport are carried

- **Descent is matrix-side, as on the page.** "q descends" is l. 740–741 read on the trace-t integer matrix `attach t q` attached to q by (3.3): its PSL(2, ℤ) conjugacy class contains N² for some N in Γ0(p)·w_p. The form-side neighbour ("q is equivalent to the form of some N²") is not used.
- **Classes are carried through the forms.** Every theorem is quantified over every form q of discriminant t² − 4; the class 𝒬 is the proper (SL(2, ℤ)) orbit of any member (`BinForm.ProperEquiv`).
- **The transport is three stated theorems, signed with RA-025, proved in-unit, a hypothesis of nothing:**
  - `ra_025_attach` — `attach t q` has det 1, trace t, fixed-point form q, and is the unique integer matrix of trace t with fixed-point form q;
  - `ra_025_transport` — fixedForm(g⁻¹ M g) = (fixedForm M) ∘ g for every integer M and g ∈ SL(2, ℤ) (orientation: Q_M(v) = det(v, Mv), so Q_M(gv) = Q_{g⁻¹Mg}(v); checked numerically on 300 random (M, g) and on attach-conjugacy for 300 random (t, g) by scratch Python before the probe — 0 failures);
  - `ra_025_class_invariant` — for q of discriminant t² − 4 and every g: q ∘ g has the same discriminant, the same content, and `Descends p t (q ∘ g) ↔ Descends p t q`.
  From them: properly equivalent forms have SL(2, ℤ)-conjugate attached matrices, and a trace-t matrix conjugate to `attach t q` has a fixed-point form properly equivalent to q — the correspondence of l. 748–749 in both directions — so "𝒬 descends" and "content of 𝒬" are the per-form predicates at any member, and the ∀-q statements are the class statements.
- **Sign.** PSL(2, ℤ) / traces up to sign on the page; integer and real matrices and `SL(2, ℤ)` in Lean. The PSL class is read with both branches (g M g⁻¹ = N² ∨ = −N²); at t ≥ 3 the −N² branch is empty (tr(−N²) = 2 − (tr N)² ≤ 2), a fact for the proof seat. N's trace may be ±n√p; the coset as a set of real matrices is closed under N ↦ −N (−I ∈ Γ0(p)).

## 4 · mathlib names not found at the pin

From the classifier of record (`tools/ledger_names.py`, runs 2026-11-23T14:51:32Z–14:51:56Z):
- `Int.gcd`, `Int.gcd_dvd_left`, `Int.dvd_gcd` — NOT FOUND in mathlib; **Lean core**, `Init/Data/Int/Gcd.lean:43 / :50 / :93` of the v4.33.0 toolchain. Present at the pin; used as is.
- `BinaryQuadraticForm` — NOT FOUND: integral binary forms are not an object at the pin; built in-unit (`BinForm`). mathlib's `QuadraticForm` (FOUND, `Mathlib/LinearAlgebra/QuadraticForm/Basic.lean:164`) is not the paper's object: its discriminant `QuadraticForm.discr'` (FOUND, `:1253`) is `toMatrix'.det`, which needs ⅟2, unavailable over ℤ.
- `Squarefree.dvd_of_squarefree_of_mul_dvd`, `Int.emod_emod_of_dvd` — exploratory, NOT FOUND, not used (replaced by `Squarefree.dvd_pow_iff_dvd`, FOUND, and plain `Int.emod` arithmetic).
- `QuadraticMap.discr` — NOT FOUND (deprecated alias at the pin of `QuadraticForm.discr'`); not used.
- No leg is `NEEDS-DEVELOPMENT`.

One FOUND line with its namespace: `CongruenceSubgroup.Gamma0	FOUND CongruenceSubgroup Mathlib/NumberTheory/ModularForms/CongruenceSubgroups.lean:79`.

## 5 · Declarations each leg targets

- **RA-025** (statement and proof): `Squarefree`, `CongruenceSubgroup.Gamma0`, `CongruenceSubgroup.Gamma0_mem` (the coset shape (3.20)), `Matrix.SpecialLinearGroup` (+ `instCoeFun`, `map`, `coe_inv`, `SL2_inv_expl`), `Int.castRingHom`, `Matrix.map`, `Matrix.trace`, `Matrix.det`, `Matrix.trace_fin_two`, `Matrix.det_fin_two`, `Matrix.adjugate_fin_two`, `Real.sqrt`, `Int.gcd` (core).
- **RA-026**: `ZMod.chineseRemainder` (P28) / `Nat.chineseRemainder` / `Nat.chineseRemainderOfList` (Step 1, CRT over the primes of squarefree p), `IsCoprime`, `Int.isCoprime_iff_gcd_eq_one`, `Int.gcd_eq_gcd_ab` (the primitive lift), `ModularGroup.bottom_row_surj` (Step 2, completion to SL(2, ℤ)), `Squarefree.dvd_pow_iff_dvd`, `Nat.squarefree_iff_prime_squarefree`, `Nat.Prime.dvd_of_dvd_pow` (p ∣ B″), `CongruenceSubgroup.Gamma0_mem`, `Matrix.det_fin_two`.
- **RA-028**: `Squarefree` (decidable on ℕ, P25), `Nat.sq_mul_squarefree` (`ra_028_level`), `Nat.squarefree_iff_prime_squarefree`, `Finset`; the descent clauses from `ra_025_necessity` + `ra_026_sufficiency` in-unit with explicit forms (1, t, 1) and n·(p, −np, 1).

## 6 · The standing line at p = 1 and at n = 1

| leg | p = 1 (t = 7, 14, 23, …) | n = 1 (t = 3, 4, 5, 8, …) | t = 3 | line |
|---|---|---|---|---|
| RA-025 | holds — coset = SL(2, ℤ)·S = SL(2, ℤ) (w₁ = S; RC-02's "w₁ = id" not used); N² = (tr N) N − I, so the form of N² is (tr N)·(form of N) | holds, trivially (1 ∣ content) — true, not vacuous or false | p = 5, n = 1 | `smallest level: p = 1 — holds` |
| RA-026 | holds — Step 1 has no prime ℓ ∣ 1; Steps 2–4 run with p = 1 (odd) | holds — the substantive case: every class descends from Γ0(t + 2)⁺ | p = 5, n = 1 | `smallest level: p = 1 — holds` |
| RA-028 | holds — p = 1 at t = 7, 14, 23, all in (3.35) (n = 3, 4, 5): (1, t, 1) fails, n·(1, −n, 1) descends | holds — the (3.34) half | in (3.34) | `smallest level: p = 1 — holds` |

## 7 · The probe

`probe: 0 · none · 2026-11-23T14:53:02Z–14:53:07Z` — `lake env lean` on `…/units/Descent/scratch/M/probe.lean` (sha256 `fc4b8349b8bdedbbdd706a9cae550abe89ef8dd6e2f2e3375c6f15f77c51d263`), after `tools/waitlean.sh` (one wait, 14:52:47Z on lean:66105 lake:66078, clear 14:53:02Z; `pgrep -f 'check[.]sh --allow-dirty'` printed nothing beforehand); exit 0; no error; 10 `declaration uses 'sorry'` warnings (the 10 theorems); 4.95 s real; **maximum resident set size 5506383872** bytes. One probe; no second. Every Lean block in the three specs is a substring of the probe file byte for byte (17 blocks, scripted check 2026-11-23T14:58:07Z), and each spec's line check prints `0 Lean line(s) over 100 code points`.

## 8 · What V₁ should look at hardest, per leg

- **RA-025:** the class-level reading — whether "per form, over every form of discriminant t² − 4, with `ra_025_attach` / `ra_025_transport` / `ra_025_class_invariant`" carries l. 748–749's correspondence faithfully, and in particular whether the orientation q ↦ q ∘ g (`BinForm.comp`, q(g·v)) against conjugation g⁻¹ M g in `ra_025_transport` is right (the page fixes no orientation; Step 2's "transformed form" with A″ = q(x, y) is this one). Also the two-branch `ClassDescends` (±N²) as the literal PSL reading.
- **RA-026:** that the conclusion `Descends p t q` (the page's matrix-side descent on `attach t q`) is what (3.32)'s "∼ n q = 𝒬" delivers once the transport is proved — i.e. that no step of the four-step construction or the transport has leaked into a hypothesis — and that the served (CA-03) lines were the ones read.
- **RA-028:** the quantifier shape — the clauses stated at every (3.4) factorisation of t, with `ra_028_level` added as the remark's presupposition so they are not vacuous — and that `ra_028_lists` carries "namely … n = 1 / n ≥ 2" as its own theorem rather than inside the descent clauses; `tracesN1` / `tracesN2` are the printed sets, transcribed (17 + 11).

## 9 · Scan

The brief's scan command (`/usr/bin/grep -c -i -E` with the brief's pattern — not pasted here, since a pasted pattern names one of the retired words and would hit itself) on the four files, at 2026-11-23T14:59:22Z (exit 1, clean):
```
specs/RA-025.md:0
specs/RA-026.md:0
specs/RA-028.md:0
specs/_UNIT-RA-Descent.md:0
```
A re-run at 14:59:33Z read `_UNIT-RA-Descent.md:1` — the hit was this paragraph's first draft, which pasted the pattern itself; rewritten as above, and the run at 14:59:41Z read 0 on all four files (exit 1). The return carries the final run.

## 10 · Files written

- `lean-papers/specs/RA-025.md`
- `lean-papers/specs/RA-026.md`
- `lean-papers/specs/RA-028.md`
- `lean-papers/specs/_UNIT-RA-Descent.md`
- scratch: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Descent/scratch/M/probe.lean`, `probe.out`, `waits.log`
- outside the write paths: none in the repository; one scratch Python check and one `pdftotext` render in the session scratchpad (not under any repository).
