# RA-002b-ce — §1.1, the sentence after (1.2) as the corrected edition prints it: for p > 1, Γ0(p)⁺ is the disjoint union of the two cosets Γ0(p) and w_p Γ0(p)

*A new leg in a new unit (`RootAtlas/CorrectedCosets`). It answers the stopped leg `specs/RA-002b.md` (CC-CANDIDATE, candidate RC-20): the served edition before 2026-11-24 printed the sentence without a hypothesis, false at p = 1; the corrected edition prints "For $p > 1$". The union for every squarefree p and the trace grading (1.3) stay with `Floors` (`specs/RA-002a.md`, signed); `Floors` is not edited.*

## 1 · Header
- leg: L:RA-002b-ce
- unit: RootAtlas/CorrectedCosets
- paper: The Root Atlas of the Modular Neighborhood
- source_sha256: `4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741` (read 2026-11-24T12:50:51Z, `shasum -a 256 Orchestrator/Papers/B1/draft/B1-PUB.md`; the corrected edition's served source, read on the live path by digest — no frozen copy of this edition exists under `atlas-lean/editions/` yet)
- pdf_sha256: `cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a` (read 2026-11-24T12:50:51Z and again 2026-11-24T12:53:28Z, `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`; page 2 read for the sentence, page 30 for l. 1174, through the render `scratch/M/pdf.txt`)
- locus: §1.1, (1.2) and the sentence after it, `B1-PUB.md` l. 36–44 (scope "for squarefree $p$" l. 36; (1.2) l. 40–41; the sentence l. 43–44); pdf page 2. Leaned on outside the range: §3.1, (3.1)–(3.2), l. 730–737 (the same w_p and Γ0(p)⁺ restated, "Let $p \ge 1$ be a squarefree integer"); Prop 4.1, l. 1173–1175 (the paper's own words at p = 1), pdf page 30.
- grade: A-local
- route: printed
- beyond: false
- answers: specs/RA-002b.md (stopped; RC-20) — the corrected edition's sentence
- spec_clock: 2026-11-24T12:54:00Z · M-2 repair 2026-11-24T13:04:46Z

## 2 · Printed statement, verbatim
l. 36 (the standing scope, its opening words): for squarefree $p$ the Hecke congruence subgroup $\Gamma_0(p)$ has finite index in

l. 40–44:

$$w_p \;=\; \frac{1}{\sqrt p}\begin{pmatrix} 0 & -1 \\ p & 0 \end{pmatrix},
\qquad \Gamma_0(p)^{+} \;=\; \bigl\langle\,\Gamma_0(p),\, w_p\,\bigr\rangle. \tag{1.2}$$

For $p > 1$ the group $\Gamma_0(p)^{+}$ is the disjoint union of the two cosets $\Gamma_0(p)$ and
$w_p\,\Gamma_0(p)$, and its traces are graded accordingly:

The leg is the sentence up to the comma after "$w_p\,\Gamma_0(p)$"; the clause "and its traces are graded accordingly" with (1.3) is RA-002a's (§6). Against the edition served before it (`B1-PUB-served-source-4467dd95.md`), l. 1–80 differ in l. 43 alone: the old line began "The group $\Gamma_0(p)^{+}$ is the disjoint union"; the corrected line begins "For $p > 1$ the group".

Quote reads (each one physical line, `/usr/bin/grep -c -F` on the corrected source → `1`), print_read: sha256:4d107d33 at 2026-11-24T12:53:22Z:
- "For $p > 1$ the group $\Gamma_0(p)^{+}$ is the disjoint union" — l. 43
- "the coset is the whole group" — l. 1174
- "Let $p \ge 1$ be a squarefree integer" — l. 730
- "For a floor at level $p > 1$ the decomposition" — l. 1423

## 3 · Formal reading
- **p.** `p : ℕ` with `Squarefree p` and `1 < p`. `Squarefree p` is l. 36's "for squarefree $p$" (the standing scope of (1.2) and of this sentence; §3.1 l. 730 restates it as "Let $p \ge 1$ be a squarefree integer"; `Squarefree 0` is false in ℕ, so p ≥ 1 comes with it). `1 < p` is l. 43's "For $p > 1$", the corrected edition's own words. No other hypothesis: in particular none on √p, on w_p's membership, or "p not a square" — the irrationality of √p for squarefree p > 1 is the disjointness proof's hard step and stays inside the proof.
- **Ambient group and sign convention.** The paper works in PSL(2, ℝ) (l. 26–27, the modular group as $\mathrm{PSL}(2,\mathbb Z)$; Prop 4.1 l. 1174 places w₁ "∈ PSL(2, ℤ)"). The statement lives in `SL(2, ℝ)` = `Matrix.SpecialLinearGroup (Fin 2) ℝ`; Γ0(p) is a subgroup of `SL(2, ℤ)` cast into `SL(2, ℝ)`, Γ0(p)⁺ a subgroup of `SL(2, ℝ)`, and the coset w_pΓ0(p) is the set of real matrices w_p·h, h ∈ Γ0(p) (each of determinant 1 for p ≥ 1, so each is the matrix of an element of `SL(2, ℝ)`). The PSL objects are the classes ±g. Because −I ∈ Γ0(p), every set here is closed under g ↦ −g, so each is the full preimage of the paper's PSL object, and:
  - **the union** read in SL(2, ℝ) is the PSL union (full preimages of a union);
  - **"disjoint" is read as matrices**: no element of Γ0(p) equals w_p·h′ for any h′ ∈ Γ0(p). This is the same statement as disjointness of the PSL classes: if ±h = w_p h′ for some sign, then h = w_p(±h′) with ±h′ ∈ Γ0(p), so a shared PSL class gives a shared matrix and conversely. So the matrix reading is neither stronger nor weaker than the page's.
- **"the disjoint union of the two cosets Γ0(p) and w_pΓ0(p)"** reads as three facts, all stated: (a) every element of Γ0(p)⁺ lies in Γ0(p) or in w_pΓ0(p); (b) every element of either coset lies in Γ0(p)⁺; (c) no element lies in both. (a)–(b) are the iff over g ∈ SL(2, ℝ); (c) is the inequality clause.
- **Definitions — restated in this unit's namespace, bodies byte-identical to `RootAtlas.Floors`** (`Floors/Challenge.lean` l. 46–47, 53–54, 60–61; docstrings name this spec and the corrected source's lines):

```lean
/-- Γ0(p) inside SL(2, ℝ): mathlib's `CongruenceSubgroup.Gamma0 p`, entries cast from ℤ.
Defining locus: (1.2) l. 36–41, §3.1 l. 730–731 (corrected source `4d107d33`).
Spec `specs/RA-002b-ce.md` §3. Body byte-identical to `RootAtlas.Floors.gamma0R`. -/
noncomputable def gamma0R (p : ℕ) : Subgroup SL(2, ℝ) :=
  (CongruenceSubgroup.Gamma0 p).map (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ))

/-- The Fricke involution w_p = (1/√p)[[0, −1], [p, 0]], as a real matrix.
Defining locus: (1.2) l. 40, (3.1) l. 733 (corrected source `4d107d33`).
Spec `specs/RA-002b-ce.md` §3. Body byte-identical to `RootAtlas.Floors.wMat`. -/
noncomputable def wMat (p : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
  (Real.sqrt p)⁻¹ • !![0, -1; (p : ℝ), 0]

/-- Γ0(p)⁺ = ⟨Γ0(p), w_p⟩: the subgroup of SL(2, ℝ) generated by Γ0(p) and w_p.
Defining locus: (1.2) l. 41, (3.2) l. 737 (corrected source `4d107d33`).
Spec `specs/RA-002b-ce.md` §3. Body byte-identical to `RootAtlas.Floors.gamma0Plus`. -/
noncomputable def gamma0Plus (p : ℕ) : Subgroup SL(2, ℝ) :=
  Subgroup.closure ((gamma0R p : Set SL(2, ℝ)) ∪ {g | (g : Matrix (Fin 2) (Fin 2) ℝ) = wMat p})
```

  Paper's object or a neighbour that makes the theorem easier?
  - `gamma0R` — **the paper's object.** l. 36 and l. 730–731 name "the Hecke congruence subgroup $\Gamma_0(p)$ of level $p$", which is mathlib's `CongruenceSubgroup.Gamma0 p` (integer matrices of determinant 1 with lower-left entry ≡ 0 mod p); the paper multiplies it with the real matrix w_p, so it is carried into SL(2, ℝ) by the entrywise cast and nothing else. No congruence condition is added or dropped, and the definition says nothing about w_p, so it hands the theorem neither the union nor the disjointness.
  - `wMat` — **the paper's object**: (1.2) l. 40 and (3.1) l. 733 letter for letter, (1/√p)·[[0, −1], [p, 0]], as a real matrix. Being a matrix (not an `SL(2, ℝ)` element) it carries no determinant proof; for p ≥ 1 its determinant is (1/p)·p = 1 (checked exactly at p = 1, 2, 3 in `scratch/M/checks.out`). At p = 1 it is S = [[0, −1], [1, 0]], not the identity (Prop 4.1 l. 1174 prints w₁ as this matrix). It does not encode irrationality or any coset fact.
  - `gamma0Plus` — **the paper's object**: (1.2) l. 41 and (3.2) l. 737 define Γ0(p)⁺ as the group *generated* by Γ0(p) and w_p, and `Subgroup.closure` of Γ0(p) together with the elements whose matrix is w_p is exactly that. The coset union Γ0(p) ∪ w_pΓ0(p) is NOT used as the definition — that equality is printed content and is half of this leg's theorem; defining Γ0(p)⁺ as the union would hand the statement its union step.
- **Level line:** smallest level: 2 — holds. Under the corrected sentence the range is squarefree p with p > 1, smallest value p = 2. Exact check (`scratch/M/checks.py` → `checks.out`, sha256 `fdbf84b7…05f6`, run 2026-11-24T12:52:57Z): w₂ = (1/√2)[[0, −1], [2, 0]] has det 1 and w₂² = −I; w₂ h w₂⁻¹ = [[d, −c], [−2b, a]] ∈ Γ0(2) for h = [[a, b], [2c, d]] (the union closes); w₂ h = [[−√2 c, −√2 d/2], [√2 a, √2 b]], an integer matrix only if a = b = 0, which det h = ad − 2bc = 1 forbids (disjoint); an enumeration of Γ0(2) with entries in [−3, 3] (38 elements) finds 0 pairs h = w₂h′. Same at p = 3 (30 elements, 0 pairs). **p = 1 (the value the correction excludes):** w₁ = S ∈ SL(2, ℤ) = Γ0(1), S = w₁·I lies in both cosets, the 116 sampled elements of Γ0(1) each equal w₁h′ for a sampled h′ — the two cosets coincide (the witness theorem below; and l. 1174's "the coset is the whole group").

## 4 · Target mathlib declarations (pin `db584cd6d46c92f209a44c0f1c829460d327499d`, Lean `v4.33.0`)
Classifier of record, `tools/ledger_names.py`, run 2026-11-24T12:52:29Z–12:52:37Z (`scratch/M/ledger.out`):
```
CongruenceSubgroup.Gamma0	FOUND CongruenceSubgroup Mathlib/NumberTheory/ModularForms/CongruenceSubgroups.lean:79
CongruenceSubgroup.Gamma0_mem	FOUND CongruenceSubgroup Mathlib/NumberTheory/ModularForms/CongruenceSubgroups.lean:90
Matrix.SpecialLinearGroup	FOUND Matrix Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:70
Matrix.SpecialLinearGroup.map	FOUND Matrix.SpecialLinearGroup Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:225
Int.castRingHom	FOUND Int Mathlib/Data/Int/Cast/Lemmas.lean:85
Subgroup.map	FOUND Subgroup Mathlib/Algebra/Group/Subgroup/Map.lean:112
Subgroup.mem_map	FOUND Subgroup Mathlib/Algebra/Group/Subgroup/Map.lean:128
Subgroup.closure	FOUND Subgroup Mathlib/Algebra/Group/Subgroup/Lattice.lean:329
Subgroup.closure_induction	FOUND Subgroup Mathlib/Algebra/Group/Subgroup/Lattice.lean:375
Subgroup.subset_closure	FOUND Subgroup Mathlib/Algebra/Group/Subgroup/Lattice.lean:341
Real.sqrt	FOUND Real Mathlib/Analysis/Real/Sqrt.lean:112
Real.sq_sqrt	FOUND Real Mathlib/Analysis/Real/Sqrt.lean:178
Real.sqrt_pos	FOUND Real Mathlib/Analysis/Real/Sqrt.lean:286
Squarefree	FOUND _root_ Mathlib/Algebra/Squarefree/Basic.lean:42
squarefree_one	FOUND _root_ Mathlib/Algebra/Squarefree/Basic.lean:52
irrational_sqrt_natCast_iff	FOUND _root_ Mathlib/NumberTheory/Real/Irrational.lean:133
irrational_intCast_mul_iff	FOUND _root_ Mathlib/NumberTheory/Real/Irrational.lean:490
Irrational	FOUND _root_ Mathlib/NumberTheory/Real/Irrational.lean:37
Matrix.det_fin_two	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean:807
Matrix.SpecialLinearGroup.det_coe	FOUND Matrix.SpecialLinearGroup Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean:162
```
No name came back NOT FOUND or AMBIGUOUS. Route (for the proof seat, not part of the statement): the union clause is `RootAtlas.Floors.ra_002a_two_cosets` at p (the proof may import `RootAtlas.Floors.Solution`), or directly `Subgroup.closure_induction` (w_p² = −I and w_p h w_p⁻¹ ∈ Γ0(p)) with `Subgroup.subset_closure`. Disjointness: for h′ = [[a, b], [pc, d]], the (1,0) and (1,1) entries of w_p h′ are a√p and b√p (`Real.sq_sqrt`, `Real.sqrt_pos`); integer entries force a = b = 0 by `irrational_sqrt_natCast_iff` (¬ IsSquare p from `Squarefree p` and `1 < p`, by the definition of `Squarefree`) and `irrational_intCast_mul_iff`, then det h′ = 0 contradicts `Matrix.SpecialLinearGroup.det_coe` via `Matrix.det_fin_two`. Witness: `squarefree_one`; w₁ = S has integer entries, so w₁·h′ is the image of S·h′ ∈ Γ0(1) (`CongruenceSubgroup.Gamma0_mem`, the congruence mod 1 vacuous).

## 5 · Intended Lean statement
**Prose.** (i) For squarefree p with p > 1: an element g of SL(2, ℝ) lies in the group generated by Γ0(p) and w_p exactly when g lies in Γ0(p) or g = w_p·h for some h ∈ Γ0(p); and no element of Γ0(p) equals w_p·h′ for any h′ ∈ Γ0(p). (ii) The witness at p = 1: 1 is squarefree; the two cosets Γ0(1) and w₁Γ0(1) are the same set; and the disjointness clause of (i) fails at p = 1.

```lean
/-- RA-002b-ce — §1.1, the sentence after (1.2), l. 43–44 (corrected source `4d107d33`): for
squarefree p > 1, Γ0(p)⁺ is the disjoint union of the two cosets Γ0(p) and w_p Γ0(p). -/
theorem ra_002b_ce_disjoint_union (p : ℕ) (hp : Squarefree p) (hp1 : 1 < p) :
    (∀ g : SL(2, ℝ), g ∈ gamma0Plus p ↔
      g ∈ gamma0R p ∨
        ∃ h ∈ gamma0R p,
          (g : Matrix (Fin 2) (Fin 2) ℝ) = wMat p * (h : Matrix (Fin 2) (Fin 2) ℝ)) ∧
      ∀ h ∈ gamma0R p, ∀ h' ∈ gamma0R p,
        (h : Matrix (Fin 2) (Fin 2) ℝ) ≠ wMat p * (h' : Matrix (Fin 2) (Fin 2) ℝ) := by
  sorry

/-- RA-002b-ce — the witness at p = 1 (l. 43 "For p > 1"; l. 1174 "the coset is the whole
group"): 1 is squarefree, the two cosets Γ0(1) and w₁Γ0(1) coincide, and the disjointness
clause fails. No new claim of the paper. -/
theorem ra_002b_ce_level_one :
    Squarefree (1 : ℕ) ∧
      (∀ g : SL(2, ℝ), g ∈ gamma0R 1 ↔
        ∃ h ∈ gamma0R 1,
          (g : Matrix (Fin 2) (Fin 2) ℝ) = wMat 1 * (h : Matrix (Fin 2) (Fin 2) ℝ)) ∧
      ¬ ∀ h ∈ gamma0R 1, ∀ h' ∈ gamma0R 1,
        (h : Matrix (Fin 2) (Fin 2) ℝ) ≠ wMat 1 * (h' : Matrix (Fin 2) (Fin 2) ℝ) := by
  sorry
```

**Why one theorem for the sentence.** "the disjoint union of the two cosets" is one predicate with two halves, union and disjointness; the corrected hypothesis "For $p > 1$" governs the whole sentence, so both halves sit under one `hp1` in one conjunction. The union half is restated here for p > 1 and is not a duplicate of `ra_002a_two_cosets`: the corrected sentence is a new sentence (its hypothesis is new), and "disjoint union" without its union half would state a different, weaker sentence ("the two cosets are disjoint"). The proof may take the union half from `Floors` (§4). The union half is written in `ra_002a_two_cosets`' exact form, so a reader can match the two by eye.

**Hypotheses and the printed words they come from.** `hp : Squarefree p` — l. 36 "for squarefree $p$" (and l. 730). `hp1 : 1 < p` — l. 43 "For $p > 1$". `g`, `h`, `h'` — the bound variables of "the group … is the disjoint union of the two cosets". Nothing else; no hypothesis carries a coset fact, a membership of w_p, or an irrationality.

**The witness (stated, as a companion theorem).** It answers the corrected sentence's "For $p > 1$" (that the hypothesis is not idle: at p = 1, which "squarefree" alone admits, the disjointness clause fails) and l. 1174's "the coset is the whole group" (at p = 1 the coset w₁Γ0(1) is Γ0(1) itself). It carries no new claim of the paper — both are the paper's own words at p = 1. The coincidence clause is written as the left coset w₁Γ0(1) (this sentence's coset); l. 1174 speaks of the Fricke coset Γ0(1)w₁ (l. 739), whose statement at p = 1 is `Floors`' `ra_035_order_level_one` (count_held RC-02) — at p = 1 both cosets equal Γ0(1), and this unit does not restate the right-coset form.

## 6 · What the leg does not claim
- **The trace grading (1.3)**, l. 43–47 "and its traces are graded accordingly" with Θ(Γ0(p)) ⊆ ℤ, Θ(w_pΓ0(p)) ⊆ √p·ℤ — `Floors`' signed `ra_002a_trace_grading`, for every squarefree p.
- **The union for every squarefree p** (including p = 1) — `Floors`' signed `ra_002a_two_cosets`. This leg repeats the union only for p > 1, as the half of the corrected sentence's "disjoint union" (§5), not as a second statement of RA-002a.
- l. 36–38: "has finite index in $\mathrm{PSL}(2,\mathbb Z)$", "$X_0(p)$ covers $X(1)$", "adjoining the Fricke involution passes to a quotient of that cover" — covering-space prose, outside the leg.
- l. 49–52: the methodological remark after (1.3) ("Both containments in (1.3) quantify over the whole group; …") — a remark about (1.3), not a mathematical clause of this sentence.
- **Echoes of the same decomposition in other sections** (other sentences, named, not specced here): §5.1 l. 1423–1424 ("For a floor at level $p > 1$ the decomposition $\Gamma_0(p)^{+} = \Gamma_0(p) \sqcup w_p\,\Gamma_0(p)$ …"; the edition served before printed "For a floor the decomposition" at its l. 1418, diff hunk `1418c1423`, so the corrected edition added the hypothesis here too), and l. 2868 (the proof at p = 3, "$G(6) = \Gamma_0(3)^{+} = \Gamma_0(3) \sqcup w_3\,\Gamma_0(3)$"). The token `sqcup w_` has 8 hits under the roots `Orchestrator/Papers/B1/` and `atlas-lean/editions/` (`/usr/bin/grep -rn -F`, 2026-11-24T12:53:22Z) — in `B1-PUB.md`, `B1-FULL.md`, `section-5.md`, `arxiv/out/root-atlas/tree/root-atlas.tex` and the old served source; none is this leg.
- Not the Fricke coset Γ0(p)w_p (right coset, l. 739) or its trace set √p·ℤ — RA-015a / RA-035 in `Floors`.

## 7 · Status
SPEC-DRAFT 2026-11-24T12:54:00Z

V1: V1-DRIFT 2026-11-24T13:02:10Z — one false sentence about the earlier edition, §6 bullet "Echoes": it says §5.1 l. 1423 "For a floor at level $p > 1$ the decomposition" was "already carrying "p > 1" in the edition served before too"; the earlier edition printed "For a floor the decomposition" (old l. 1418; diff hunk 1418c1423), so the corrected edition added the hypothesis there too. Repair that sentence only; §2–§5 are faithful: union AND disjointness for squarefree p > 1 under hp (l. 36) and hp1 (l. 43) and nothing else; gamma0R, wMat, gamma0Plus byte-identical to Floors (diff exit 0 ×3) and the paper's objects (the generated group, not the union); "disjoint" as matrices = PSL disjointness since −I ∈ Γ0(p); loci right line by line; the p = 1 companion answers l. 43 and l. 1174 and claims nothing beyond the page. Level: p = 2 holds (exact, 0 shared of 38; p = 3, 5, 6 likewise), p = 1 the cosets coincide (w₁ = S). `_V1-RA-CorrectedCosets.md`. Parse: 0 Lean line(s) over 100 code points

M-2 REPAIR 2026-11-24T13:04:46Z — §6 "Echoes", the one sentence V₁ named: "already carrying "p > 1" in the edition served before too" was false and is replaced by what the editions show — the edition served before printed "For a floor the decomposition" at its l. 1418 (diff hunk `1418c1423`), so the corrected edition added the hypothesis at §5.1 too. The other sentences about the earlier edition (the italic head, §1 source_sha256 note, §2 l. 1–80 note, §6 grep note) were read against both editions and the diff and stand; §2–§5 byte for byte unchanged, §1 only in spec_clock.

SPEC-DRAFT-2 2026-11-24T13:05:01Z

V1: V1-GREEN 2026-11-24T13:09:07Z — re-read whole after M-2: the one false §6 sentence is repaired and now true to both editions (earlier l. 1418 "For a floor the decomposition", corrected l. 1423 adds "at level $p > 1$", diff hunk 1418c1423); M-2 changed l. 16, l. 136 and two appended lines and nothing else (diff against the preserved pre-M2 copy, whose first 140 lines hash to the first V1's 2e4f3270…56c6); §2–§5 faithful: union AND disjointness for squarefree p > 1 under hp (l. 36) and hp1 (l. 43) and nothing else; gamma0R, wMat, gamma0Plus byte-identical to Floors (diff exit 0 ×3) and the paper's objects (the generated group, not the union); "disjoint" as matrices = PSL disjointness since −I ∈ Γ0(p); loci right line by line; the p = 1 companion answers l. 43 and l. 1174 and claims nothing beyond the page; every sentence about the earlier edition holds. Level: p = 2 holds (exact, 0 shared of 62; p = 3, 5, 6, 7 likewise), p = 1 the cosets coincide (w₁ = S). `_V1-RA-CorrectedCosets.md` §V₁-2. Parse: 0 Lean line(s) over 100 code points
V2: V2-GREEN 2026-11-24T13:18:46Z — both theorems and the three definitions say what the corrected page says at l. 36 and l. 43–44 (squarefree p > 1: union and disjointness of Γ0(p) and w_pΓ0(p), read in SL(2, ℝ) as the full preimage of the PSL statement since −I ∈ Γ0(p)); bodies byte-identical to Floors; p = 2 holds, p = 1 fails as the companion states (l. 1174); no hypothesis carries the hard step; signed at Challenge.lean sha256 9b5582298d8a427a…
