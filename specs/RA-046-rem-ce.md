# RA-046-rem-ce — Remark 5.4, what the corrected edition added: the size bound at p = 2, the widened margin, and 3 < 2√3 at p = 3

## 1. Header

- `leg:` L:RA-046-rem-ce
- `unit:` RootAtlas/CorrectedRemarks
- `paper:` *The Root Atlas of the Modular Neighborhood*
- `source_sha256:` 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 (`shasum -a 256` at 2026-11-24T13:01:14Z, again at 13:07:51Z and 13:08:06Z; path `Orchestrator/Papers/B1/draft/B1-PUB.md`, the corrected edition's served source, read live by digest — no frozen copy of this edition exists yet)
- `pdf_sha256:` cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a (same clock; `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, 102 pages)
- `locus:` §5.2, Remark 5.4 with (5.14); corrected `B1-PUB.md` l. 1519–1528 (the added clauses at l. 1521–1523 and l. 1525); served pdf physical page 38. Defining loci: Lemma 5.2 l. 1451–1458 (its (b), the parity, l. 1457–1458); Theorem 5.3's proof, Step 1 (the integer coset at p = 2, with (5.10)) l. 1493–1497, Step 3 (the rungs, (5.12)) l. 1507–1510; the rung, (4.1) l. 1154–1157; the trichotomy l. 1159–1160; traces up to sign, §1.5 l. 282–284; Γ0(p), §3.1.
- `grade:` A-local
- `route:` printed
- `beyond:` false
- `answers:` `specs/RA-046.md` `ra_046_rem54_margins` — the corrected edition's added clause (at p = 2 the integer side loses by size, and the parity only widens a margin that is already positive; at p = 3, 3 < 2√3)
- `spec_clock:` 2026-11-24T13:10:33Z

## 2. Printed statement, verbatim

Corrected `B1-PUB.md` l. 1519–1528 (sha256 `4d107d33…`):

> **Remark 5.4 (the two proofs win for different reasons).** The integer side does not lose for the
> same reason at the two primes, and a single sentence covering both cases would hide that. At
> $p = 2$ no obstruction is needed: every integer trace above $2$ is at least $3 > 2\sqrt2$, and the
> **parity** of Lemma 5.2(b) — $\Gamma_0(2)$ realizes no odd trace whatever — only widens the
> rung's margin from $3 - 2\sqrt2$ to
> $$4 - 2\sqrt2 \;=\; 1.1716\ldots \tag{5.14}$$
> At $p = 3$ an obstruction is needed, since $3 < 2\sqrt3$, and it is a **quadratic non-residue**:
> the trace $3$ is excluded by (5.11) alone, and the rung wins by the smaller margin
> $4 - 2\sqrt3$. One comparison is settled by size and the other by an obstruction — which is why
> neither case generalises to the other for free.

The served edition (`4467dd95…`, l. 1514–1521) read, at p = 2, "it is a **parity**: $\Gamma_0(2)$ realizes no odd trace whatever, and the rung wins by" (5.14), and at p = 3 "it is a **quadratic non-residue**", closing "Two different obstructions, neither of them an absence of obstruction". `diff` of served l. 1514–1521 against corrected l. 1519–1528 (run 2026-11-24T13:07:51Z; whole diff `Orchestrator/…/units/CorrectedRemarks/scratch/M/served-vs-corrected.diff`): the display (5.14) is unchanged; the changed lines are the p = 2 sentence, the p = 3 opening, and the closing sentence. The corrected text is the filed RC-08 (`specs/RA-046.md` §6), now in print.

## 3. Formal reading

**Which phrases are about real numbers and which about trace sets.**

| printed phrase (corrected l.) | kind | object, group, coset | carried by |
|---|---|---|---|
| "every integer trace above $2$ is at least $3$" (1521) | trace set | Θ(Γ0(2)), the integer side at p = 2 — the integer coset of Γ0(2)⁺ (Step 1, l. 1493: "the integer coset at $p = 2$"), up to sign | `ra_046_rem_ce_int_side_ge_three` (new) |
| "$3 > 2\sqrt2$" (1521) | real | 2√2 is the rung's value: the second rung t₂ = 2√2 of the Fricke coset of Γ0(2)⁺, (4.1) l. 1154–1157, the least hyperbolic odd-coset trace (5.12) l. 1508–1510 | `ra_046_rem_ce_p2_reals` (new) |
| "the rung's margin from $3 - 2\sqrt2$" (1523) | real | the size margin, positive because 3 > 2√2 | `ra_046_rem_ce_p2_reals` (new) |
| "$\Gamma_0(2)$ realizes no odd trace whatever" (1522) | trace set | Θ(Γ0(2)) — Lemma 5.2(b), restated in the remark (unchanged from the served edition) | RA-045, `ra_045_level_two` (unit Floors) — named, not re-specced |
| "only widens the rung's margin … to $4 - 2\sqrt2$" (1522–1524) | trace set + real | the margin is the gap the integer side's lower bound above 2 certifies over the rung; that the parity certifies 4 − 2√2 is the trace-set fact that every t ∈ Θ(Γ0(2)) above 2 is at least 4 (a bound; the realization of 4 is Step 1's (5.10), l. 1494, not this sentence's); that it is wider than 3 − 2√2 is real | `ra_046_rem_ce_parity_margin` (trace set, the bound, new); `ra_046_rem_ce_p2_reals` (the widening, real, new) |
| "$= 1.1716\ldots$" (5.14) (1524) | real | the decimal | `ra_046_rem54_margins` (signed) |
| "an obstruction is needed, since $3 < 2\sqrt3$" (1525) | real | 2√3 is the second rung at p = 3 ((5.12)); the size bound 3 does not beat it | `ra_046_rem_ce_p3_real` (new) |
| "the trace $3$ is excluded by (5.11) alone" (1526) | trace set | Θ(Γ0(3)) at t = 3 (unchanged from the served edition) | RA-045, `ra_045_odd_prime` at t = 3 — named, not re-specced |
| "the rung wins by the smaller margin $4 - 2\sqrt3$" (1526–1527) | real | (unchanged) | `ra_046_rem54_margins` (signed) |

- **"The integer side" and "every integer trace above 2", read on the page.** At p = 2 the integer side is Γ0(2), the integer coset of G(4) = Γ0(2)⁺ (Theorem 5.3, Step 1: "every integer trace of $\Gamma_0(2)$ is" even, l. 1493). The phrase is read as a statement about the realized trace set of Γ0(2): every t ∈ Θ(Γ0(2)) with t > 2 has t ≥ 3. It is true without the parity because Γ0(2) ⊂ SL(2,ℤ) has integer traces — the remark's "no obstruction is needed" — and the statement carries no parity hypothesis (the trap). It is not read as the bare integer fact "n > 2 ⇒ n ≥ 3 for n ∈ ℤ": the printed subject is the integer side's traces, and integrality of those traces is the clause's (light) content. Γ0(2) is mathlib's `CongruenceSubgroup.Gamma0 2` (lower-left entry ≡ 0 mod 2 in SL(2,ℤ), the paper's §3.1 object), carried into SL(2,ℝ) by `Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ)`, exactly as the signed `ra_043b_fricke_grading` carries `Gamma0 p` (`RootAtlas/EvenStages/Challenge.lean` l. 126–127).
- **"the rung's margin".** The rung at p = 2 is the second rung of the Fricke coset, trace 2√2 (Step 3, l. 1508: "the least hyperbolic odd-coset traces are therefore the second rungs,"; (4.1) l. 1155: the "$k$-th rung being the coset element of trace" t_k = k√p). Its margin is the amount by which the rung undercuts the integer side: (the integer side's least trace above 2) − 2√2. The rung itself is realized in G(4) by R²S (`ra_046_attained_R2S`, signed); the clauses here use its value 2√2 only, a real number.
- **"only widens the rung's margin from 3 − 2√2 to 4 − 2√2".** Size alone gives the integer side's traces above 2 the lower bound 3, a positive margin 3 − 2√2 (`ra_046_rem_ce_p2_reals`). The subject that widens is the "**parity** of Lemma 5.2(b)" (l. 1522): it removes 3 (and every odd value), raising the certified bound to 4, and the margin it certifies becomes 4 − 2√2. The sentence's two ends are parallel: its from-end 3 − 2√2 is a certified margin (bound 3 minus the rung), not a realized one — 3 is not a trace of Γ0(2) at all — so its to-end is read the same way, as the margin the bound 4 certifies. The leg states the bound: every trace of Γ0(2) above 2 is at least 4 (`ra_046_rem_ce_parity_margin`). A parity can certify the bound and cannot certify that 4 is attained; that 4 is realized is printed elsewhere, at Step 1's (5.10), `[[1, 1], [2, 3]]` (l. 1494: "is at least $4$; and $4$ is realized, by"), and is not stated by this leg (§6). Ruled by V₁ at 2026-11-24T13:22:28Z between this reading and the `IsLeast … 4` reading of the first draft; the repair takes V₁'s ruling.
- **What is a statement and what is not.** "no obstruction is needed" and "an obstruction is needed" are claims about which argument suffices: at p = 2 the size bound beats the rung (int_side_ge_three with 2√2 < 3), at p = 3 it does not (3 < 2√3). The statements carry exactly those facts; the modal word "needed" is not a formal object (§6).
- **Sign convention.** The paper: "Traces are taken up to sign throughout" (l. 282; the census counts are the one sign-distinguished exception, l. 282–283, and Remark 5.4 is not a census count). The two trace-set clauses are read up to sign, through `realizedTraceSet` (`t ∈ Θ` iff some g has `tr g = t` or `tr g = −t`); "above 2" is `2 < t` on that symmetric set — the neighbour's `IsSystolicTrace` convention, `{t | 2 < t ∧ t ∈ realizedTraceSet G}`. Since −1 ∈ Γ0(2), the up-to-sign set equals the sign-distinguished set of traces here; the up-to-sign form is kept because it is the page's reading and the neighbour's. The real clauses carry no sign.
- **Hypotheses:** none; every theorem is closed. **The trap:** no parity, membership or realization hypothesis; integrality and parity are the proofs' (the realization of 4 is in no statement of this leg) (RA-045's `ra_045_level_two` may be used in L's proof through `RootAtlas.Floors.Solution` only if the coordinator opens it; the brief opens `EvenStages` and `Golden` Solutions — parity is a two-line fact from `Gamma0_mem` either way).
- **smallest level:** not quantified over the level — Remark 5.4's clauses are at the named primes p = 2 and p = 3.

**Restated definition (one), body byte-identical to `RootAtlas/EvenStages/Challenge.lean` l. 50–52 (`diff` in the unit summary):**

```lean
def realizedTraceSet (G : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℝ)) : Set ℝ :=
  {t | ∃ g ∈ G, Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = t ∨
    Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -t}
```

Defining locus in the corrected source: §1.5 l. 282–284 — "Traces are taken up to sign throughout" and Θ(G) "the set of traces realized by a group $G$" (l. 284). **The paper's object, or a neighbour that makes the theorem easier?** The paper's: Θ is defined by the page as the set of realized traces with traces taken up to sign, and the set is exactly that; it neither adds nor drops a value (`EvenStages`' own answer, `specs/RA-043a.md` §3, is a pointer — the reading here is from l. 282–284). No other definition: Γ0(2) is mathlib's `CongruenceSubgroup.Gamma0` (FOUND below), the paper's object; `heckeGroup` and the Types are not needed, because the remark names Γ0(2) and the rung's value, not G(4)'s S, T coordinates.

- **Exact and brute checks** (`Orchestrator/…/units/CorrectedRemarks/scratch/M/checks.py`, output `checks.out`, run 2026-11-24T13:05:30Z): 2√2 = 2.8284271247…, 3 − 2√2 = 0.1715728752…, 4 − 2√2 = 1.1715728752…, 2√3 = 3.4641016151…; |traces| in (2, 12] realized by Γ0(2) over |a|, |d| ≤ 40: {4, 6, 8, 10, 12}; by Γ0(3): {4, 5, 7, 8, 10, 11}; (5.10) has determinant 1 and trace 4.
- **print_read:** sha256:4d107d33 at 2026-11-24T13:08:06Z. Quoted runs, each `1` by `/usr/bin/grep -c -F` on the corrected source in that act: "every integer trace above $2$ is at least $3 > 2\sqrt2$" (l. 1521); "rung's margin from $3 - 2\sqrt2$ to" (l. 1523); "At $p = 3$ an obstruction is needed, since $3 < 2\sqrt3$" (l. 1525); "every integer trace of $\Gamma_0(2)$ is" (l. 1493); "is at least $4$; and $4$ is realized, by" (l. 1494); "the least hyperbolic odd-coset traces are therefore the second rungs," (l. 1508); "$k$-th rung being the coset element of trace" (l. 1155); "Traces are taken up to sign throughout" (l. 282).

## 4. Target mathlib declarations

Classifier of record, `tools/ledger_names.py` on `.lake/packages/mathlib` (mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`, Lean `v4.33.0`), run 2026-11-24T13:06:16Z, output `Orchestrator/…/units/CorrectedRemarks/scratch/M/names.out`:

```
CongruenceSubgroup.Gamma0	FOUND CongruenceSubgroup Mathlib/NumberTheory/ModularForms/CongruenceSubgroups.lean:79
CongruenceSubgroup.Gamma0_mem	FOUND CongruenceSubgroup Mathlib/NumberTheory/ModularForms/CongruenceSubgroups.lean:90
Matrix.SpecialLinearGroup.map	FOUND Matrix.SpecialLinearGroup Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:225
Subgroup.map	FOUND Subgroup Mathlib/Algebra/Group/Subgroup/Map.lean:112
Subgroup.mem_map	FOUND Subgroup Mathlib/Algebra/Group/Subgroup/Map.lean:128
Int.castRingHom	FOUND Int Mathlib/Data/Int/Cast/Lemmas.lean:85
Matrix.trace	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Trace.lean:45
Matrix.trace_fin_two	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Trace.lean:220
Matrix.det_fin_two_of	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean:814
IsLeast	FOUND _root_ Mathlib/Order/Bounds/Defs.lean:45
Real.sqrt	FOUND Real Mathlib/Analysis/Real/Sqrt.lean:112
Real.lt_sqrt	FOUND Real Mathlib/Analysis/Real/Sqrt.lean:395
Real.sqrt_lt'	FOUND Real Mathlib/Analysis/Real/Sqrt.lean:235
```

No name NOT FOUND for this leg. Proof routes: integrality of the mapped traces (`Subgroup.mem_map`, the trace of a cast integer matrix is a cast integer); `Gamma0_mem` with det = 1 for the parity; `Matrix.det_fin_two_of` for (5.10); `Real.lt_sqrt` / `Real.sqrt_lt'` for the real inequalities (8 < 9, 9 < 12).

## 5. Intended Lean statement

**Prose.** (i) Every trace (up to sign) of Γ0(2) above 2 is at least 3. (ii) 2√2 < 3, so 3 − 2√2 > 0, and 3 − 2√2 < 4 − 2√2. (iii) Every trace (up to sign) of Γ0(2) above 2 is at least 4 — what the parity certifies, the bound that makes 4 − 2√2 the certified margin; not that 4 is realized. (iv) 3 < 2√3. Four theorems: one per printed clause, each of one kind — trace set (i), (iii); real (ii), (iv) — so that the remark's separation of size from obstruction is visible in the statements.

```lean
/-- RA-046-rem-ce — Rem 5.4 at `p = 2`, corrected B1-PUB l. 1521 (the trace set of `Γ0(2)`, the
integer side, up to sign): every trace above 2 is at least 3. -/
theorem ra_046_rem_ce_int_side_ge_three :
    ∀ t ∈ realizedTraceSet ((CongruenceSubgroup.Gamma0 2).map
        (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ))), 2 < t → 3 ≤ t := by
  sorry

/-- RA-046-rem-ce — Rem 5.4 at `p = 2`, corrected B1-PUB l. 1521–1523 (real numbers): `3 > 2√2`,
the size margin `3 − 2√2` is positive, and `4 − 2√2` is wider. -/
theorem ra_046_rem_ce_p2_reals :
    2 * Real.sqrt 2 < 3 ∧ 0 < 3 - 2 * Real.sqrt 2 ∧ 3 - 2 * Real.sqrt 2 < 4 - 2 * Real.sqrt 2 := by
  sorry

/-- RA-046-rem-ce — Rem 5.4 at `p = 2`, corrected B1-PUB l. 1522–1524 (the trace set of `Γ0(2)`,
up to sign): what the parity certifies — every trace above 2 is at least 4, so the rung's margin
widens to `4 − 2√2`. A bound only: that 4 is realized is Step 1's (5.10), l. 1494, not stated. -/
theorem ra_046_rem_ce_parity_margin :
    ∀ t ∈ realizedTraceSet ((CongruenceSubgroup.Gamma0 2).map
        (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ))), 2 < t → 4 ≤ t := by
  sorry

/-- RA-046-rem-ce — Rem 5.4 at `p = 3`, corrected B1-PUB l. 1525 (real numbers): `3 < 2√3`. -/
theorem ra_046_rem_ce_p3_real : (3 : ℝ) < 2 * Real.sqrt 3 := by
  sorry
```

Overlap with the neighbour, and why it is the sentence: none with `ra_046_rem54_margins` (it carries (5.14)'s decimal and 0 < 4 − 2√3 < 4 − 2√2; neither is restated). `ra_046_rem_ce_parity_margin` overlaps with RA-045 (`ra_045_level_two`, Floors l. 394–396: every integer trace of Γ0(2) is even, none odd) only in what its proof uses — the statement is the bound ≥ 4 on Θ(Γ0(2)) above 2, which carries the widened margin and which no signed theorem states (grep of `RootAtlas/*/Challenge.lean` for `Gamma0 2`, 2026-11-24T13:04:23Z and again 13:25Z: `ra_045_level_two`, `ra_089a_lands_in`, `ra_015a_second_rung` (Floors l. 190, N² ∈ Γ0(2)) — none states a bound on Γ0(2)'s traces above 2). Repaired at M-2 to the bound (the `lowerBounds` half of the first draft's `IsLeast … 4`), in answer to V₁ 13:22:28Z; `IsLeast` (§4, classifier record of the first draft) is no longer a target of this leg's statements. Line check (the brief's script): `0 Lean line(s) over 100 code points`. Probe: summary.

## 6. What the leg does not claim

- Not (5.14)'s decimal 1.1716… nor "the rung wins by the smaller margin $4 - 2\sqrt3$": `ra_046_rem54_margins` (signed).
- Not "$\Gamma_0(2)$ realizes no odd trace whatever" nor "the trace $3$ is excluded by (5.11) alone": Lemma 5.2(b) and (5.11) — RA-045, `ra_045_level_two` and `ra_045_odd_prime` at t = 3 (unit Floors); both clauses are unchanged from the served edition, which `specs/RA-046.md` §6 already names.
- Not the methodological prose: "The integer side does not lose for the same reason at the two primes, and a single sentence covering both cases would hide that" (l. 1519–1520); "One comparison is settled by size and the other by an obstruction — which is why neither case generalises to the other for free" (l. 1527–1528); the modal "is needed" (l. 1521, 1525). Their formal residue is the four theorems above; the rest is a reading of the proof and is carried by nothing formal. Print-only greps for the distinctive tokens are in the unit summary §"Print-only greps".
- Not that the trace 4 is realized by Γ0(2): that is Theorem 5.3's proof, Step 1, (5.10), `[[1, 1], [2, 3]]` (l. 1493–1497; l. 1494 "is at least $4$; and $4$ is realized, by"), Step 1's content and the neighbour RA-046's proof material, not words of Remark 5.4; `ra_046_rem_ce_parity_margin` states the bound the parity certifies, and no theorem of this leg states the realization.
- Not Theorem 5.3 itself (`ra_046_systolic_traces`, `ra_046_attained_R2S`, `ra_046_systole_G4`), nor that the rung is realized in G(4).
- Not the *Verification* paragraph after the remark (l. 1530–1534): computations.

## 7. Status

SPEC-DRAFT 2026-11-24T13:10:33Z

V1: V1-DRIFT 2026-11-24T13:22:28Z — stronger, one theorem of four: `ra_046_rem_ce_parity_margin` states `IsLeast … 4` (bound AND 4 ∈ Θ(Γ0(2))), where the corrected l. 1522–1524 has the parity of Lemma 5.2(b) widen the rung's margin from 3 − 2√2 to 4 − 2√2 — a parity certifies the bound only, and the same sentence's from-end 3 − 2√2 is a certified (not realized) margin; the realization of 4 is Step 1's (5.10), l. 1494, not this sentence's. Change asked: state `∀ t ∈ realizedTraceSet ((CongruenceSubgroup.Gamma0 2).map (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ))), 2 < t → 4 ≤ t` and name the realization in §6. The other three theorems are faithful (`int_side_ge_three`: Θ(Γ0(2)) up to sign, no parity hypothesis; `p2_reals`; `p3_real`); conventions confirmed: up to sign via `realizedTraceSet` (l. 282), above 2 as `2 < t`, the integer side = Γ0(2) mapped as `ra_043b_fricke_grading` maps it, the rung = the real 2√2; `realizedTraceSet` byte-identical to EvenStages l. 50–52 and the paper's Θ; locus l. 1519–1528 right; not quantified over the level; parse: 0 Lean line(s) over 100 code points. Reasoning: `_V1-RA-CorrectedRemarks.md`.

SPEC-REPAIRED 2026-11-24T13:25:50Z — `ra_046_rem_ce_parity_margin` restated from `IsLeast {t | 2 < t ∧ t ∈ Θ(Γ0(2))} 4` to the bound `∀ t ∈ Θ(Γ0(2)), 2 < t → 4 ≤ t` (what the parity certifies), §3 and §5 rewritten to that reading and the realization of 4 named in §6 as Step 1's (5.10), l. 1494, in answer to V₁ 13:22:28Z; the other three theorems and `realizedTraceSet` byte for byte; probe 0 (M-2).

V1: V1-GREEN 2026-11-24T13:29:28Z — repeat 2, in answer to SPEC-REPAIRED 13:25:50Z: `ra_046_rem_ce_parity_margin` now states the bound `∀ t ∈ Θ(Γ0(2)), 2 < t → 4 ≤ t`, what the parity of Lemma 5.2(b) certifies in "only widens the" (l. 1522) "rung's margin from $3 - 2\sqrt2$ to" (l. 1523) 4 − 2√2 — no membership of 4 (Step 1's (5.10), l. 1494, named in §6), no parity hypothesis; the other three theorems and `realizedTraceSet` byte-identical to `scratch/M/probe.lean` and `scratch/M-2/probe.lean` and faithful; the rewritten §3/§6 sentences hold against the page and the neighbours; conventions: up to sign via `realizedTraceSet` (l. 282), above 2 as `2 < t`, Γ0(2) mapped as `ra_043b_fricke_grading` maps it; locus l. 1519–1528 right; not quantified over the level (p = 2, 3); parse: 0 Lean line(s) over 100 code points. Reasoning: `_V1-RA-CorrectedRemarks.md` §V₁-2.
V2: V2-GREEN 2026-11-24T13:39:08Z — ra_046_rem_ce_int_side_ge_three, ra_046_rem_ce_p2_reals, ra_046_rem_ce_parity_margin, ra_046_rem_ce_p3_real and the definition realizedTraceSet (byte-identical to EvenStages l. 50–52) each say what corrected Remark 5.4 added at l. 1521–1525 (sha256 4d107d33), no stronger, no weaker; signed with the unit, statement_sha256 bc9a3c8d…3f69, report specs/_V2-RA-CorrectedRemarks.md
