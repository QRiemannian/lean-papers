# RA-048a-min-ce — Theorem 5.5's Verification, the minimizer list of the corrected edition

## 1. Header

- `row:` L:RA-048a-min-ce
- `unit:` RootAtlas/CorrectedMinimizers
- `paper:` *The Root Atlas of the Modular Neighborhood*
- `source_sha256:` 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 (`shasum -a 256` at 2026-11-24T12:50:50Z; 4,068 lines by `awk 'END{print NR}'`)
- `pdf_sha256:` cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a (same clock)
- `locus:` §5.3, Theorem 5.5, the *Verification* paragraph, the minimizer clause; corrected `B1-PUB.md` l. 1605–1607 (the paragraph l. 1602–1608); pdf page 40 of 102 (printed folio 39). Definition loci: (5.2) l. 1416–1420; (5.15) l. 1540; (5.16) l. 1547–1548; (5.17) l. 1552; the cyclic word l. 1554–1555. Convention loci: traces up to sign l. 282–284; the trichotomy l. 1159–1160; the inverse class, Prop 7.10, l. 2524–2527.
- `grade:` A-local [G5]
- `route:` printed
- `beyond:` false
- `count_held:` none
- `spec_clock:` 2026-11-24T12:55:41Z

## 2. Printed statement, verbatim

Corrected `B1-PUB.md` l. 1602–1607 (sha256 `4d107d33…`), the clause of this leg in l. 1605–1607:

> *Verification.* Exhaustively over all $4^k$ cyclically reduced words with syllable count
> $k = 1,\dots,11$ — $5{,}592{,}404$ words visited — the minimal hyperbolic $|\text{trace}|$ at
> syllable count $k$ is exactly $(k+1)\varphi$ at $k = 1$ and at $3 \le k \le 11$, and $3 + \varphi$ at $k = 2$, strictly increasing in $k$ over that range, and the law $(k+1)\varphi$ holds at every $k \ge 3$
> [18, Theorem 5.11]; the
> minimizers are $(2)$ and $(3)$ at $k = 1$, $(1,4)$ at $k = 2$, and $(1^{k-1},2)$ with its inverse
> class $(3,4^{k-1})$ for $3 \le k \le 11$

The served edition (`4467dd95…`, l. 1597–1598) printed the list without $(3)$ at $k = 1$ and without the inverse class at $3 \le k \le 11$; the diff hunk `1597,1598c1604,1607` is kept at `Orchestrator/…/units/CorrectedMinimizers/scratch/M/hunk-locus.diff` (whole diff: `served-vs-corrected.diff`, same folder). The corrected wording is the filed W-F4 (`correction-wave/CC-A1-root-atlas-table-11-1-density-2026-10-29.md` l. 69), now in print.

## 3. Formal reading

- **The population (l. 1602).** "all $4^k$ cyclically reduced words with syllable count $k$" are the $4^k$ syllable lists $(a_1,\dots,a_k)$, $a_i \in \{1,2,3,4\}$, each giving the word $W = R^{a_1}S\cdots R^{a_k}S$ of (5.17) (l. 1552). In Lean: `w : List ℕ` with `IsWord w ∧ w.length = k`, the matrix `word w`.
- **"hyperbolic"** is $|t| > 2$ (the trichotomy, l. 1159–1160). **"the minimal hyperbolic $|\text{trace}|$ at syllable count $k$"** is the least element of $\{|\operatorname{tr} W| : W$ of syllable count $k$, $|\operatorname{tr} W| > 2\}$ — the same set object as the signed neighbour's `ra_048a_ladder` (`RootAtlas/Golden/Challenge.lean` l. 183), restated here.
- **"a minimizer" at $k$** is a syllable list of length $k$ whose $|\operatorname{tr}|$ is that least element: the definition `IsMinimizer k w` (`IsWord w ∧ w.length = k ∧ IsLeast {…} |tr (word w)|`). Membership in the set carries hyperbolicity ($|\operatorname{tr}| > 2$). The definition names no value: which value the minimum takes is RA-048a's clause, not this leg's, so the leg does not lean on it.
- **"the minimizers are …" claims both attainment and exhaustiveness.** The sentence lists the minimizers, so the set of minimizers EQUALS the listed classes (an `↔`): every listed class attains the minimum (`←`) and nothing else does (`→`). "Include" is not the reading: it is weaker than the words, and the served edition's list was stopped exactly because, read as the list of minimizers, it was incomplete (`specs/RA-048a-min.md`). Theorem 5.5 reads the same at $k = 1$: "attained exactly by the cyclic words $(2)$ and $(3)$" (l. 1562).
- **"class" and the equivalence the minimizers are taken up to: cyclic rotation.** The paper writes the class of $W$ "as the cyclic word $(a_1,\dots,a_k)$" — "we write the class as the cyclic word $(a_1,\dots,a_k)$ and" (l. 1554) — the list up to rotation (unique up to cyclic rotation, l. 1554, cited [13, 14]). A Lean list is a representative; a list is a minimizer iff it is a rotation (`List.IsRotated`) of a named list. Rotation preserves the trace (conjugation by a product of syllables), so the reading is rotation-invariant on both sides.
- **Inversion is NOT an identification here.** At $3 \le k \le 11$ the sentence names TWO classes, $(1^{k-1},2)$ and $(3,4^{k-1})$, and says the second is the inverse class of the first. The inverse class is Prop 7.10's map: "and the inverse class is the reversed sequence with $a_i \mapsto 5-a_i$" (l. 2527); on $(1^{k-1},2)$ it gives $(3,4^{k-1})$, a different cyclic word, so the minimizer set at such $k$ is two rotation classes, each named. The appositive "with its inverse class" is itself a claim (that $(3,4^{k-1})$ IS the inverse class of $(1^{k-1},2)$); it is stated as its own theorem in the group's sense — the class of $(3,4^{k-1})$ is the class of the inverse: some $g \in G(5)$ conjugates $W^{-1}$ to $\pm W'$ — rather than by taking Prop 7.10's combinatorial map as a definition (that would take 7.10's claim as given).
- **$k = 2$, the entry "$(1,4)$".** As a cyclic word it is the rotation class $\{[1,4],[4,1]\}$; stated `List.IsRotated w [1, 4]`. (Its own inverse class is itself, by the map of l. 2527; the print does not say so and the leg does not state it.)
- **$k = 1$.** The rotation class of a one-letter list is the list itself; stated `w = [2] ∨ w = [3]`. (These two are inverse classes of each other; the print does not say so at $k = 1$, and the leg does not state it.)
- **The constant words $(1^k)$, $(4^k)$ are out**, by the definition and not by a hypothesis: their trace is $\pm 2$ (parabolic, "the parabolic $T^{\pm k}$, of trace $\pm 2$", Step 2 of the proof, l. 1592), so they are not hyperbolic and are not in the set. `checks.out` records $\operatorname{tr} = \pm 2$ for all 22 constant words, $k = 1,\dots,11$.
- **Sign convention.** The paper works in $\mathrm{PSL}(2,\mathbb R)$: "Traces are taken up to sign throughout" (l. 282; the census counts are the sign-distinguished exception, l. 282–283, and this clause is not a count). The Lean words are matrices of $\mathrm{SL}(2,\mathbb R)$ (entries in $\mathbb Z[\varphi] \subset \mathbb R$); the minimizer clause is carried on $|\operatorname{tr}|$, which is exactly the PSL trace up to sign, so no sign choice enters the minimizer theorems. The inverse-class theorem is a PSL statement and carries the sign as `= W' ∨ = −W'`; $G(5)$ is the subgroup `G5R` of `GL (Fin 2) ℝ` generated by $S$ and $T$ (it contains $-1 = S^2$).
- **Range.** Exactly the printed regimes: $k = 1$; $k = 2$; $3 \le k \le 11$. Not extended (beyond: false), not narrowed.
- **Definitions the leg uses** (the unit summary's §"Definitions" block): `RMat` and `S`, `T` — (5.2) l. 1416–1420, with $\lambda_5 = \varphi$ (5.15) l. 1540; `R = T * S` — (5.16) l. 1548; `G5R` — "the Hecke group generated by" $S$, $T$, l. 1416 (used by the inverse-class theorem only); `IsWord` — (5.17) l. 1552, $a_i \in \{1,\dots,q-1\}$, $k \ge 1$; `word` — (5.17) l. 1552 with the cyclic word l. 1554–1555; `IsMinimizer` — the Verification l. 1602–1606, with hyperbolic l. 1159–1160 and traces up to sign l. 282–284.
- **smallest level: k = 1 — holds.** Each regime tested at its first value and, beyond the required, over the whole printed range, in exact arithmetic over $\mathbb Z[\varphi]$ (integer pairs, $\varphi^2 = \varphi + 1$): `Orchestrator/…/units/CorrectedMinimizers/scratch/M/checks.py`, output `checks.out` (run 2026-11-24T12:53:00Z–12:53:10Z, 5,592,404 lists visited). At $k = 1$ the minimizing lists are $[2]$, $[3]$ (minimum $2\varphi$); at $k = 2$ the lists $[1,4]$, $[4,1]$, one class $(1,4)$ (minimum $3 + \varphi$); at $k = 3$ the six rotations of $(1,1,2)$ and $(3,4,4)$ (minimum $4\varphi$); at every $k$ from 3 to 11 exactly the $2k$ rotations of $(1^{k-1},2)$ and $(3,4^{k-1})$, `match=True` at all eleven $k$. The identity $S\,W^{-1}S^{-1} = W'$ ($W$ the word of $(1^{k-1},2)$, $W'$ that of $(3,4^{k-1})$) holds exactly, with sign $+$, at every $k = 1,\dots,11$.

## 4. Target declarations

Classifier of record, `tools/ledger_names.py` on `.lake/packages/mathlib` (mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`, Lean `v4.33.0`), run 2026-11-24T12:53:04Z, output `Orchestrator/…/units/CorrectedMinimizers/scratch/M/names.out`:

```
IsLeast	FOUND _root_ Mathlib/Order/Bounds/Defs.lean:45
List.IsRotated	FOUND List Mathlib/Data/List/Rotate.lean:362
List.replicate	NOT FOUND
Matrix.trace	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Trace.lean:45
Real.goldenRatio	FOUND Real Mathlib/NumberTheory/Real/GoldenRatio.lean:37
Matrix.inv	FOUND Matrix Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean:169
List.reverse	NOT FOUND
List.prod	NOT FOUND
```

The three NOT FOUND names are Lean core, not mathlib (the classifier reads mathlib only); by `/usr/bin/grep -n` in the pinned toolchain `~/.elan/toolchains/leanprover--lean4---v4.33.0/src/lean/Init/Data/List/Basic.lean`: `List.replicate` :706, `List.reverse` :575, `List.prod` :2083. `List.reverse` is used by no statement (named for L: the general inverse-class lemma reverses the list). `Subgroup.closure`, `GL`, `Matrix.of` (`!![…]`) are the neighbour's, elaborated by the probe. Every name the statements use elaborates (probe, unit summary).

**Pointers for L only** (never hypotheses, never vocabulary of the statement), by `/usr/bin/grep -n`:
- Other repository, `G5/Ladder/Challenge.lean`: `G5.g5_u5_lad_b_one` :100, `G5.g5_u5_lad_b_two` :105, `G5.g5_u5_lad_b_ge3` :111 (attainment exactly at the named words / rotations, every $k$, non-constant words, on the normalized trace `ntr`); `G5.g5_u5_lad_a_one` :76, `G5.g5_u5_lad_a_two` :81, `G5.g5_u5_lad_a_ge3` :86 (the lower bounds). `G5/Ring/Challenge.lean`: `G5.g5_u1_trace` :175 (`ntr w = (−1)^k tr (W w)`), `G5.g5_u1_r5` :152 (`R^5 = −1`). `G5/Ladder/Solution.lean` carries 0 `sorry` (`/usr/bin/grep -c`).
- Signed neighbour, `RootAtlas/Golden/Challenge.lean`: `ra_048a_ladder` :183, `ra_048a_ladder_two` :190 (the minimum's value, so a minimizer's `|tr|` is pinned), `ra_047_r_order` :144 (`R^5 = −1`). `RootAtlas/Golden/Solution.lean` (0 `sorry`), its public transfer helpers: `ra_aux_tr_word` :324, `ra_aux_abs_tr_word` :331, `ra_aux_ntr_const` :368, `ra_aux_ntr_lb` :379, `ra_aux_uS_mem` :303, `ra_aux_uS_coe` :297; `ra_aux_iota_inj` :124 is `private` and is restated where needed. This unit's `S`, `T`, `R`, `word` are new constants equal by unfolding to the neighbour's.
- The inverse-class theorem: witness `g = S` (sign `+`, `checks.out`); a list induction gives `S * (word w)⁻¹ * S⁻¹ = word ((w.reverse).map (5 - ·))` for `IsWord w` from `R^5 = −1` and `S⁻¹ = −S`; no theorem of either library states it — a short new lemma.

## 5. Intended Lean statement

In prose: (one) at $k = 1$, a list is a minimizer iff it is $[2]$ or $[3]$; (two) at $k = 2$, iff it is a rotation of $[1,4]$; (ge3) for $3 \le k \le 11$, iff it is a rotation of $(1^{k-1},2)$ or of $(3,4^{k-1})$; (inverse) for $3 \le k \le 11$, some element of $G(5)$ conjugates the inverse of the word of $(1^{k-1},2)$ to plus or minus the word of $(3,4^{k-1})$. Written against the unit's definitions block (`_UNIT-RA-CorrectedMinimizers.md` §"Definitions"); this block followed after that one is the probe's text.

```lean
/-- RA-048a-min-ce — Thm 5.5 Verification, B1-PUB l. 1606: at `k = 1` the minimizers are the
cyclic words `(2)` and `(3)`. -/
theorem ra_048a_min_ce_one (w : List ℕ) : IsMinimizer 1 w ↔ w = [2] ∨ w = [3] := by
  sorry

/-- RA-048a-min-ce — l. 1606: at `k = 2` the minimizer is the cyclic word `(1, 4)` (the lists
`[1, 4]` and its rotation `[4, 1]`). -/
theorem ra_048a_min_ce_two (w : List ℕ) : IsMinimizer 2 w ↔ List.IsRotated w [1, 4] := by
  sorry

/-- RA-048a-min-ce — l. 1606–1607: for `3 ≤ k ≤ 11` the minimizers are the cyclic words
`(1^{k−1}, 2)` and `(3, 4^{k−1})`. -/
theorem ra_048a_min_ce_ge3 (k : ℕ) (hk : 3 ≤ k) (hk' : k ≤ 11) (w : List ℕ) :
    IsMinimizer k w ↔
      List.IsRotated w (List.replicate (k - 1) 1 ++ [2]) ∨
        List.IsRotated w (3 :: List.replicate (k - 1) 4) := by
  sorry

/-- RA-048a-min-ce — l. 1606–1607, "its inverse class": for `3 ≤ k ≤ 11` the class of
`(3, 4^{k−1})` is the class of the inverse of `(1^{k−1}, 2)` — conjugate in `G(5)`, up to sign. -/
theorem ra_048a_min_ce_inverse (k : ℕ) (hk : 3 ≤ k) (hk' : k ≤ 11) :
    ∃ g ∈ G5R,
      (g : RMat) * (word (List.replicate (k - 1) 1 ++ [2]))⁻¹ * ((g⁻¹ : GL (Fin 2) ℝ) : RMat) =
          word (3 :: List.replicate (k - 1) 4) ∨
        (g : RMat) * (word (List.replicate (k - 1) 1 ++ [2]))⁻¹ * ((g⁻¹ : GL (Fin 2) ℝ) : RMat) =
          -word (3 :: List.replicate (k - 1) 4) := by
  sorry
```

No hypothesis beyond the printed range: none of "the ladder values are the minima", "every hyperbolic class has a cyclically reduced representative", "a non-constant word has $|\operatorname{tr}| \ge$ the rung" enters a statement; `IsMinimizer` names no value.

## 6. What the leg does not claim

- **The minimal values and the strict increase** ($(k+1)\varphi$, $3 + \varphi$ at $k = 2$, strictly increasing): RA-048a, unit `Golden` (`ra_048a_ladder`, `ra_048a_ladder_two`, `ra_048a_strict`, `ra_048a_printed`). The minimizer theorems are stated without the value.
- **"the law $(k+1)\varphi$ holds at every $k \ge 3$" [18, Theorem 5.11]** (l. 1604, new in the corrected edition): a value clause over every $k \ge 3$, not a minimizer clause — RA-048a's territory (its beyond theorem `ra_048a_ladder` already states the law at every $k \ge 1$, $k \ne 2$); not this leg's.
- **The count $5{,}592{,}404$** and the $4^k$ count: RA-048b.
- **The second channel** — $W_0 = TST$, its trace, translation length, eigenvalue, Salem number, endpoint field, cone count (l. 1608–1617): RA-048c / RA-048d.
- **"The minimality is proved above and not searched"** (l. 1608) as a claim: method prose about the record, not a mathematical statement.
- **Minimizers beyond $k = 11$** (true by the other repository's `g5_u5_lad_b_ge3`, but not printed in this sentence: beyond false), **inverse-class facts at $k = 1, 2$** (not printed), **that the two classes at $3 \le k \le 11$ are distinct** (not printed; true, `checks.out`), and **conjugacy-class uniqueness of the normal form** (cited [13, 14] at l. 1554; the statement is on cyclic words, which is how the sentence names its classes).

## 7. Status

SPEC-DRAFT 2026-11-24T12:55:41Z
V1: V1-GREEN 2026-11-24T13:02:09Z — faithful to corrected l. 1606–1607 (sha256 4d107d33…): `IsMinimizer` + `↔` reads the minimizer list as attainment and exhaustiveness over all 4^k syllable lists, classes up to rotation (`List.IsRotated`), |tr| for traces up to sign (l. 282), constant words out by hyperbolicity (l. 1592), range exactly k = 1 · k = 2 · 3 ≤ k ≤ 11; the inverse class ("with its inverse", l. 1606) stated as G5R-conjugacy of W⁻¹ to ±W′ (Prop 7.10, l. 2527, the class of the inverse); every definition is the paper's object at its corrected locus; no hypothesis carries a hard step; no split, no CC; own exact ℤ[φ] census k = 1…11 agrees (k = 1: (2),(3) at 2φ; k = 2: (1,4) at 3+φ; k = 3: (1,1,2),(3,4,4) at 4φ); S W⁻¹ S⁻¹ = +W′ exact; 0 Lean lines over 100 code points; detail `specs/_V1-RA-CorrectedMinimizers.md`.
V2: V2-GREEN 2026-11-24T13:13:59Z — all eight definitions and all four theorems say what the corrected B1-PUB (4d107d33) l. 1602-1607 says, no stronger, no weaker; smallest values k = 1, 2, 3 checked exactly over Z[phi]; signed at Challenge sha256 29c10d50; specs/_V2-RA-CorrectedMinimizers.md
