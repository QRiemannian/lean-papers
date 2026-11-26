# Unit RootAtlas.Generation — step M summary (legs RA-015b, RA-039a, RA-039b, RA-039e1, RA-042b)

unit: RootAtlas.Generation · namespace `RootAtlas.Generation` · directory `lean-papers/RootAtlas/Generation/` · targets `RootAtlas.Generation.Challenge` / `.Solution`
paper: The Root Atlas of the Modular Neighborhood
scope: beyond-agreed — Theorem 4.5, where it lands, carries the label **PROVED BEYOND THE AGREED SCOPE**
source_sha256: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 (`shasum -a 256` at 2026-11-23T14:47:35Z)
pdf_sha256: e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f (same clock)
mathlib pin: `db584cd6d46c92f209a44c0f1c829460d327499d`, Lean `v4.33.0` (`lean-papers/lake-manifest.json`)
summary_clock: 2026-11-23T14:57:15Z

## Legs

| leg | spec | theorem(s) | grade | route | status |
|---|---|---|---|---|---|
| RA-015b | `specs/RA-015b.md` | `ra_015b_g4_eq` | A-local [Fr, Hk, Gen] | printed (provable only by another route — §Route of the spec) | SPEC-DRAFT |
| RA-039a | `specs/RA-039a.md` | `ra_039a_not_hecke` | A-local [Fr, Hk] | other | SPEC-DRAFT |
| RA-039b | `specs/RA-039b.md` | `ra_039b_level_one`, `ra_039b_level_two`, `ra_039b_level_three` | A-local [Fr, Hk, Gen] | other | SPEC-DRAFT |
| RA-039e1 | `specs/RA-039e1.md` | `ra_039e1_order_five` | A-local [Fr, Hk] | printed | SPEC-DRAFT |
| RA-042b | `specs/RA-042b.md` | `ra_042b_first_rung` | A-local [Fr, Hk, Gen] | printed | SPEC-DRAFT |

- **Splits: none.** RA-039b carries three theorems (one per level) in one spec file; no part
  files, no suffixes; RA-039's design suffixes c, d, e2 are untouched.
- **Stopped as CC-CANDIDATE: none.** The literal "=" of (4.8) / Prop 2.8 at p = 2, 3 is read as
  the page's conjugacy (l. 1233–1234, l. 1935) and is not a candidate. RC-02 (the printed proof's
  "w₁ = id", l. 1250) touches Theorem 4.5's proof only: `route: other` on RA-039b, no count hold.
  No statement reads "disjoint cosets" at p = 1.
- **`beyond`: false on every leg. `count_held`: none.**
- **The reading, written into the specs:** (4.8) at p = 2, 3 and Prop 2.8's "G(4) = Γ0(2)⁺" are
  stated as conjugacy by D_p = diag(p^{1/4}, p^{−1/4}) (`diagSL (Real.sqrt (Real.sqrt p)) _`),
  which carries T ↦ T_{√p}, w_p ↦ S; at p = 1 the equality is literal (w₁ = S by (1.2)/(3.1)).
  Every group lives in `SL(2, ℝ)` and contains −1, so the SL statements are the page's PSL
  statements; element orders are PSL orders, `orderOf (QuotientGroup.mk g : PSL(2, ℝ))` (Floors'
  signed form).
- **Smallest level lines:** RA-039b `1 — holds`; RA-015b `not quantified over the level`; RA-039a
  `5 — holds` (and p = 6 holds); RA-039e1 `not quantified over the level`; RA-042b `1 — holds`.

## Definitions the Challenge will introduce (one list; written once in `specs/RA-039b.md` §3)

| Lean name | object | defining locus (`B1-PUB.md`) | restated from |
|---|---|---|---|
| `gamma0R (p : ℕ) : Subgroup SL(2, ℝ)` | Γ0(p), entries cast from ℤ | (1.2) l. 36–41; §3.1 l. 726–727 | `RootAtlas/Floors/Challenge.lean:46–47` |
| `wMat (p : ℕ) : Matrix (Fin 2) (Fin 2) ℝ` | w_p = (1/√p)[[0, −1], [p, 0]] | (1.2) l. 40; (3.1) l. 729 | `RootAtlas/Floors/Challenge.lean:53–54` |
| `gamma0Plus (p : ℕ) : Subgroup SL(2, ℝ)` | Γ0(p)⁺ = ⟨Γ0(p), w_p⟩ (generated) | (1.2) l. 41; (3.2) l. 733 | `RootAtlas/Floors/Challenge.lean:60–61` |
| `floorN (p n : ℕ) : Matrix (Fin 2) (Fin 2) ℝ` | Tⁿ w_p; n = 1 the first rung | (3.5) l. 755–756; rung l. 736–737 | `RootAtlas/Floors/Challenge.lean:72–73` |
| `heckeLambda (q : ℕ) : ℝ` | λ_q = 2cos(π/q), used at q ≥ 3 | (1.1) l. 32; (5.2) l. 1415 | `RootAtlas/EvenStages/Challenge.lean:30` |
| `heckeS : SL(2, ℝ)` | S = [[0, −1], [1, 0]] | (5.2) l. 1413 | `RootAtlas/Axes/Challenge.lean:37–38` |
| `heckeT (lam : ℝ) : SL(2, ℝ)` | T_λ = [[1, λ], [0, 1]] | (5.2) l. 1414 | `RootAtlas/Axes/Challenge.lean:41–42` |
| `heckeGroup (lam : ℝ) : Subgroup SL(2, ℝ)` | G(λ) = ⟨S, T_λ⟩ | (5.2) l. 1411–1412; (1.1) l. 28–29 | `RootAtlas/Axes/Challenge.lean:46–47` |
| `heckeR (lam : ℝ) : SL(2, ℝ)` | R = TS, the elliptic generator | (5.16) l. 1541; l. 1482 | `RootAtlas/EvenStages/Challenge.lean:46` (λ-parametrised) |
| `IsHeckeParam (lam : ℝ) : Prop` | λ = λ_q (q ≥ 3) or λ = 2 (q = ∞) | (1.1) l. 32; l. 1242–1243 | new (second look F-4) |
| `diagSL (x : ℝ) (hx : x ≠ 0) : SL(2, ℝ)` | diag(x, x⁻¹); at x = p^{1/4} the identification's conjugator | l. 1233–1234; l. 1935 | new |

The Type I / Type II models at √2, √3 (`EvenStages/Challenge.lean:76–88`) are **not** introduced
by the Challenge: no statement uses them; they are proof-side (Solution) helpers if the proof
step wants them. No unit imports another; `Challenge.lean` imports Mathlib only.

## Mathlib names not found at the pin

`Subgroup.map_closure` (NOT FOUND; the name is `MonoidHom.map_closure`, FOUND
`Mathlib/Algebra/Group/Subgroup/Map.lean:571`). `Real.cos_lt_one` (NOT FOUND; replaced by `Real.cos_lt_cos_of_nonneg_of_le_pi`, FOUND
`Mathlib/Analysis/SpecialFunctions/Trigonometric/Basic.lean:565`). `Matrix.SpecialLinearGroup.center_eq`
(NOT FOUND; replaced by `Matrix.SpecialLinearGroup.mem_center_iff`, FOUND `…/SpecialLinearGroup.lean:256`).
No generators of Γ0(2) or Γ0(3), and no Fuchsian / triangle-group / Hecke-group development, exist
at the pin (`/usr/bin/grep -rli 'fuchsian\|triangle group\|hecke group'` over
`lean-papers/.lake/packages/mathlib/Mathlib`: 0 files) — proof development (below), not a statement gap;
no leg is NEEDS-DEVELOPMENT at the statement level.

One FOUND line with its namespace:

```
SpecialLinearGroup.SL2Z_generators	FOUND SpecialLinearGroup Mathlib/LinearAlgebra/Matrix/FixedDetMatrices.lean:274
```

(root-level name `SpecialLinearGroup.SL2Z_generators`, not `Matrix.…`; statement `closure {S, T} = ⊤` in SL(2, ℤ).)

## Declarations each leg targets

- **RA-039b:** `SpecialLinearGroup.SL2Z_generators`, `CongruenceSubgroup.Gamma0`, `CongruenceSubgroup.Gamma0_mem`, `Matrix.SpecialLinearGroup.map`, `Subgroup.closure`, `Subgroup.map`, `MulAut.conj`, `MulEquiv.toMonoidHom`, `ModularGroup.S`, `ModularGroup.T`, `Int.castRingHom`, `Real.sqrt`, `Real.cos`, `Real.cos_pi_div_three/four/six`.
- **RA-015b:** as RA-039b at p = 2 (`Real.cos_pi_div_four`).
- **RA-039a:** `Squarefree`, `CongruenceSubgroup.Gamma0(_mem)`, `Subgroup.closure(_induction)`, `Subgroup.map`, `Subgroup.mem_map`, `MulAut.conj(_apply)`, `Matrix.trace_mul_comm`, `Matrix.trace_mul_cycle`, `Irrational`, `irrational_sqrt_natCast_iff`, `Nat.squarefree_iff_prime_squarefree`, `Real.cos_le_one`, `Real.cos_lt_cos_of_nonneg_of_le_pi`, `Real.cos_pi_div_three`.
- **RA-039e1:** `Matrix.ProjectiveSpecialLinearGroup`, `QuotientGroup.mk`, `QuotientGroup.eq_one_iff`, `orderOf`, `orderOf_eq_iff`, `Matrix.SpecialLinearGroup.mem_center_iff`, `Real.cos_pi_div_five`, `Real.goldenRatio`, `Subgroup.closure(_induction)`, `CongruenceSubgroup.Gamma0`, `irrational_sqrt_natCast_iff`.
- **RA-042b:** `MulAut.conj(_apply)`, `Matrix.SpecialLinearGroup.coe_mul`, `Subgroup.closure`, `CongruenceSubgroup.Gamma0_mem`, `Real.sqrt`, `Real.cos_pi_div_three/four/six`.

## Routes

RA-039a `other` (traces, not the print's signatures/Takeuchi) · RA-039b `other` (generation and
the exhibited conjugacy, not the classification of genus-0 two-cone-one-cusp groups) · RA-015b
`printed` as the block marks it, but the clause has no printed argument of its own and its
§4 route is the classification, absent at the pin — provable only by the generation route, said
in the spec · RA-039e1 `printed` ((5.16) and Prop 4.3's p = 5 clause) · RA-042b `printed` (the
identification with λ_q = √p; a direct matrix computation).

## NOT COVERED

**the area, group-type and torsion-multiplicity clause of Theorem 4.5, its sentence on Takeuchi's list and the signature of Gamma0(6)+ are NOT COVERED**

Beside it: RA-039e1 carries the element orders only (order 5 in G(5), none in Γ0(5)⁺), not the
multiplicities {2,2,2}/{2,5}; the clause "Γ0(6)⁺ … is not a Hecke group" IS carried, by RA-039a
at p = 6 — its signature half (0; 2, 2; 2) is not (RA-039d, FAR); the Takeuchi sentence is RA-039c
(CITED); the area and group type are RA-039e2 (FAR). Prop 2.8's other clauses are RA-015a (unit
Floors); Cor 4.10's (4.14) and term-by-term correspondence are RA-042a (unit Surds).

## Probe

probe: 0 · none (seven `declaration uses 'sorry'` warnings, one per theorem; no error) · 2026-11-23T14:53:16Z
peak memory: `maximum resident set size` 5572132864 (bytes) · `peak memory footprint` 136486464 · wall 4.18 s
waited 2026-11-23T14:52:41Z → 14:53:11Z (`waits.log`: lean:66105 lake:66078, then clear). One probe run; no second.
Probe file: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Generation/scratch/M/probe.lean`
(the definitions of RA-039b §3 and every §5 statement, byte for byte); output `scratch/M/probe1.out`.

## What V₁ should look at hardest, per leg

- **RA-039b:** the conjugacy reading against l. 1234 and l. 1935 — and the direction: `MulAut.conj D`
  maps h ↦ D h D⁻¹, so `(gamma0Plus p).map (MulAut.conj D_p).toMonoidHom` is D_p Γ0(p)⁺ D_p⁻¹, which
  must be G(q) (D_p T D_p⁻¹ = T_{√p}, D_p w_p D_p⁻¹ = S). And that `ra_039b_level_one` is the literal
  equality with `heckeLambda 3` (= 1 only through cos(π/3) = 1/2, not by definition).
- **RA-015b:** that it is the first clause only, read as the same conjugacy (G(4) on the left);
  the `[the v-word]` quote at l. 609.
- **RA-039a:** that `IsHeckeParam` is exactly the page's Hecke family (q ≥ 3 from (1.1), plus
  q = ∞ from l. 1242–1243) and not `heckeLambda` at q < 3; that "conjugate" is PSL conjugacy (∀ g ∈
  SL(2, ℝ)), not GL; that the hypotheses 5 ≤ p, Squarefree p come from "p ≥ 1 squarefree" and
  "precisely when p < 4".
- **RA-039e1:** that `orderOf (QuotientGroup.mk g : PSL(2, ℝ)) = 5` is the page's "order 5" (center
  = {±1}), and that existence in G(5) (not "R has order 5") is the reading of "torsion {2,5}".
- **RA-042b:** the choice of `floorN p 1` (T·w_p) for "the first rung" when the coset holds many
  elements of trace √p; and that the SL identity on the nose (no ±) is not stronger than the page
  in a way that matters (it holds exactly for these representatives).

## Note for the proof step (a pointer, not a proof)

- **The two inclusions of (4.8) at p = 2, 3.** ⊇ is generators only: T_{√p} = D T D⁻¹ and
  S = D w_p D⁻¹ both lie in D Γ0(p)⁺ D⁻¹ (`MonoidHom.map_closure`, FOUND
  `Mathlib/Algebra/Group/Subgroup/Map.lean:571`; `Subgroup.map_closure` is NOT FOUND at the pin). ⊆ needs
  the **generation lemma** Γ0(p) = ⟨−1, T, L_p⟩ with L_p = [[1, 0], [p, 1]] (p = 2, 3), by the
  Euclid reduction on the lower-left entry modelled on `SpecialLinearGroup.SL2Z_generators`
  (`FixedDetMatrices.lean:274`, the `induction_on`/`reduce` machinery): for M = [[a, b], [c, d]]
  in Γ0(p) with c ≠ 0, reduce to |a| ≤ |c|/2 by powers of T (row a ↦ a + kc), then the new
  lower-left entry c + mpa to at most (p/2)|a| ≤ (p/4)|c| < |c| by powers of L_p (p ≤ 3 is what
  makes it decrease; a ≠ 0 since p | c and ad − bc = 1); at c = 0, M = ±Tᵏ; then D L_p D⁻¹ = [[1, 0], [√p, 1]] = S T_{√p}⁻¹ S⁻¹ ∈ G, and
  −1 = S². −1 ∈ Γ0(p)⁺ also as w_p². The Type-model containment G(q) ⊆ Type I ∪ Type II
  (`EvenStages/Solution.lean:218`, `es_mem_types`) is an alternative for ⊇, not needed.
- **p = 1.** Γ0(1) = ⊤ (`Gamma0 1`), w₁ = S as matrices, image of `closure {S, T} = ⊤`
  under the cast; `heckeLambda 3 = 1` from `Real.cos_pi_div_three`.
- **The trace lemma (RA-039a, RA-039e1).** By `Subgroup.closure_induction`: every g ∈ Γ0(p)⁺ has
  matrix either integral in Γ0(p) or (1/√p)[[pa, b], [pc, pd]] with integers (the Fr key, l. 78 of
  the inventory); so tr g ∈ ℤ ∪ √p·ℤ. Conjugation preserves trace (`Matrix.trace_mul_cycle`).
  RA-039a: R = T_λS ∈ G(λ) has trace λ ∈ [1, 2]; with p ≥ 5, |k√p| ≥ √5 > 2 for k ≠ 0, so
  λ ∈ {1, 2}; then G(λ) is integral and has integer traces, while T·w_p ∈ Γ0(p)⁺ has trace √p,
  irrational for squarefree p ≥ 5 (`irrational_sqrt_natCast_iff`). RA-039e1, Γ0(5)⁺ half: if
  g⁵ = ±1 and g ≠ ±1 then, by Cayley–Hamilton (g² = t g − 1), t⁴ − 3t² + 1 = 0, so t² = (3 ± √5)/2,
  irrational — impossible for t ∈ ℤ ∪ √5·ℤ. G(5) half: R = T_φS with φ² = φ + 1 gives R⁵ = −1 and
  Rᵏ ≠ ±1 for 0 < k < 5 (`Real.cos_pi_div_five`, `Real.goldenRatio`).
- **RA-042b** is a matrix computation (λ₃ = 1, λ₄ = √2, λ₆ = √3) plus T·w_p ∈ Γ0(p)⁺; it needs no
  generation lemma.

## Scan

Final run 2026-11-23T14:59:08Z (the first run, 14:58:50Z, read 0 on all six; pasting the scan pattern into this
section then hit this file once — the pattern was removed and the scan rerun), the brief's scan line (SEAT-M l. 68, `/usr/bin/grep -c -i -E` with its pattern, not
repeated here because the pattern names the retired words) over the six files (in `lean-papers/specs/`):

```
RA-015b.md:0
RA-039a.md:0
RA-039b.md:0
RA-039e1.md:0
RA-042b.md:0
_UNIT-RA-Generation.md:0
grep exit 1
```

Line check (the brief's 100-code-point script), every spec and this file: `0 Lean line(s) over 100 code points`.
Byte check: every ```lean block of every spec is a substring of `scratch/M/probe.lean` (sha256 `afe05ec10bb54f98…`).

## Files written

- `lean-papers/specs/RA-015b.md`
- `lean-papers/specs/RA-039a.md`
- `lean-papers/specs/RA-039b.md`
- `lean-papers/specs/RA-039e1.md`
- `lean-papers/specs/RA-042b.md`
- `lean-papers/specs/_UNIT-RA-Generation.md`
- scratch: `…/units/Generation/scratch/M/probe.lean`, `probe1.out`, `waits.log`, `paper.txt` (pdftotext of the served pdf)
