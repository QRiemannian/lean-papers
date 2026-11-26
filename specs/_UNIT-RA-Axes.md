# Unit summary — RA-Axes (`RootAtlas/Axes`; legs RA-055a, RA-056, RA-079, RA-112a; RA-055b HELD)

**Seat M (statement author), Opus, effort high, a leaf.** Opened 2026-11-23T12:00:25Z; this summary written
2026-11-23T12:16:21Z. Brief `atlas-lean/units/Axes/SEAT-M.md` (sha256 `9660d7b215231663…`, checked at the start: full digest
`9660d7b21523166399739658a2a80201e690017dca06e417b7782ba0affac804`). No git, no web, no Lean run, no probe.

## Edition
- source_sha256: `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (`Orchestrator/Papers/B1/draft/B1-PUB.md`,
  3,993 lines, read 2026-11-23T12:00:25Z) — **equal to the brief's**.
- pdf_sha256: `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`
  (`qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, read 2026-11-23T12:00:25Z) — **equal to the
  brief's**. Pages by `pdftotext -layout` (`scratch/M/pdf.txt`): Prop 5.12 p. 42 · Prop 5.13 p. 43 · Prop 7.9
  pp. 59–60 · (11.10) p. 85.
- mathlib pin: `lean-papers/lake-manifest.json` rev `db584cd6d46c92f209a44c0f1c829460d327499d`; `lean-toolchain`
  `leanprover/lean4:v4.33.0`.
- Quoting: in all five files, straight double quotes outside code and verbatim blocks mark only verbatim runs
  of `B1-PUB.md` — each at most 15 words, from one physical line, and `/usr/bin/grep -c -F` reads `1` (the
  list with its counts: `scratch/M/quotes.out`); the print's words rendered in Unicode, or terms the print
  uses more than once, are set in italics instead. The § 2 blocks of each spec are the printed statements
  cut by line number (byte-exact), not quotations for citation.

## The legs
| leg | file | grade | route | theorems | status |
|---|---|---|---|---|---|
| RA-055a | `specs/RA-055a.md` | A (no definition) | printed | `ra_055a_TST` | SPEC-DRAFT |
| RA-055b | — | B | — | — | **HELD (RC-04)** — no spec, no theorem |
| RA-056 | `specs/RA-056.md` | A-local [Ax] (+ [Hk]'s S, T; two [Fd] definitions) | other | `ra_056_closest_approach`, `ra_056_cosh_chain` | SPEC-DRAFT |
| RA-079 | `specs/RA-079.md` | A-local [Hk, Ax] | printed | `ra_079_A`, `ra_079_i`, `ra_079_ii`, `ra_079_iii`, `ra_079_v` | SPEC-DRAFT |
| RA-112a | `specs/RA-112a.md` | A-local [Hk, Ax] | printed | `ra_112a_home_point` | SPEC-DRAFT |

- **RA-055b HELD (RC-04):** Prop 5.12's *For any Hecke group* needs q ≥ 4 for the axis clause and (5.37) — at
  q = 3, TST = [[1, 0], [1, 1]] is parabolic and has no axis (reproduced, `scratch/M/checks.out`). No spec.
  RA-055c ("cone-free", RC-05) and RA-112b (the orbit minimum over 247,039 elements) are computed legs, not here.
- **Split:** none. **CC-CANDIDATE:** none. **GRADE-QUESTION:** none. **NEEDS-DEVELOPMENT:** none at the statement
  level (RA-056's *least unit > 1* at D = 5 and the point-to-axis minimisation are Solution obligations).
- **Exact checks** (`scratch/M/checks.py` → `checks.out`, mpmath at 60 digits, 2026-11-23T12:07:15Z): **86 PASS,
  0 FAIL** — (5.36) at q = 3…12; λ₅ = φ, the fixed points ±√φ; d(i, |w| = √φ) = ½ ln φ (minimum at θ = π/2);
  (5.40), (5.41); no unit of discriminant 5 strictly between 1 and φ (|x|, |y| ≤ 20); A = [[√2, 1], [1, √2]],
  (7.22) exact; (TS)² = [[1, −√2], [√2, −1]]; (TS)²S = −TST (≠ +TST); S² = −1, (TS)⁴ = −1; S fixes i, TS and (TS)²
  fix e^{iπ/4}; A fixes ±1; (7.24); (7.25) and its truncated decimal; the displacement along the axis equals
  2 d(i, z₀) at five axis points; (v) at q = 3…40; (11.10) both equalities and the truncated decimal
  (d = 0.4023594781085250936501…); (5.39) at three spot points.

## Points for the level above (none stops a leg)
- **RA-079 (ii), the sign.** (7.23)'s *TST = (TS)²·S* is false as a matrix identity — (TS)²S = TST·S² = −TST — and
  true in PSL(2,ℝ), the paper's group (l. 280–282). Specced as `A = R ^ 2 * heckeS ∨ A = -(R ^ 2 * heckeS)`. Not a
  CC-candidate (the paper's convention covers it); V₁ to sign the reading.
- **RA-079 (v), a wording candidate (V7 tag, for the correction track; the leg is NOT stopped).** *q = 4 is the
  only Hecke order at which the minimal element does* — read at class level with "the minimal element" = the
  minimal hyperbolic element of G(q), it fails at q = 3 (X(1)'s trace-3 class contains the symmetric
  [[2, 1], [1, 1]]; TST is parabolic there) — the same q ≥ 4 domain as RC-04. The printed justification (*the
  matrix TST … is symmetric if and only if λ² = 2, that is if and only if q = 4*, l. 2477–2479) fixes the matrix
  reading, which holds at every q ≥ 3 and is what is specced. Suggested wording, if the correction pass wants it:
  *…and q = 4 is the only Hecke order q ≥ 3 at which the matrix TST is symmetric*. CORRECTION-CANDIDATE status,
  not adjudicated here.
- **RA-056, keys beyond the design row.** The design tags RA-056 [Ax]; the statement also uses [Hk]'s `heckeS`,
  `heckeT` (to write TST — the axis is that of the group element, not of a hand-copied matrix) and two [Fd]
  definitions, `IsUnitPair`, `IsFundUnit`, restated byte for byte from `specs/RA-022.md` §3 (LevelLaw), to carry
  *= ½ Reg ℚ(√5)* the way LevelLaw's RA-060 carries *= 4 Reg ℚ(√5)* (V1-GREEN and V2-GREEN there). No
  cross-unit import.

## The definitions block (one text; `Challenge.lean` carries each once)
| name | key | first leg | defining locus (`B1-PUB.md`, sha256 `4467dd95…`) | users |
|---|---|---|---|---|
| `heckeS` | Hk | RA-056 | l. 1413 (5.2); l. 2206 (7.1) | RA-056, RA-079, RA-112a |
| `heckeT` | Hk | RA-056 | l. 1414 (5.2) | RA-056, RA-079, RA-112a |
| `heckeGroup` | Hk | RA-079 | l. 1411–1415 (5.2); l. 335–338 (2.1) | RA-079 |
| `IsBdryFix` | Ax | RA-056 | l. 1749 (the axis of TST via its fixed points); l. 2225–2227 (fixed points, (7.4)) | RA-056, RA-079, RA-112a |
| `axis` | Ax | RA-056 | first use l. 283 (§1.5); l. 1749; never defined in words | RA-056, RA-079, RA-112a |
| `IsUnitPair` | Fd | RA-056 | §1.5 l. 286–287 (ε_D, Reg); restated from `specs/RA-022.md` §3 | RA-056 |
| `IsFundUnit` | Fd | RA-056 | §1.5 l. 286–287; restated from `specs/RA-022.md` §3 | RA-056 |

RA-055a uses none (grade A: S, T inline as real matrices). Each definition's reason for being the paper's object
and not a neighbour is in the first user's spec §3 (RA-056 for all but `heckeGroup`, RA-079 for that). In one
line each: `heckeS`/`heckeT` are the printed generators of (5.2) with det 1 recorded; `heckeGroup` is the
subgroup they generate (its image mod ±1 is the paper's G(q)); `IsBdryFix` is the Möbius fixed-point condition
itself, not the fixed-point quadratic; `axis` is the geodesic between two distinct real fixed points, written
through the endpoints — not *the semicircle of radius √(λ² − 1)* (Prop 5.12's own claim, RA-055b) and not
(5.39)'s closed form, either of which would make a leg a substitution; the [Fd] pair is ε_D as *a unit > 1
generating the units up to sign*, so log ε_D is Reg. The distance from a point to a set is mathlib's
`Metric.infDist` (the infimum of `dist`), no new definition. `axis` for c = 0 (∞ fixed) misses the vertical
geodesic; every use in the unit is at TST, whose c = 1.

With the preamble, byte for byte as in the specs (not elaborated — this seat may not run a probe; the L step
elaborates; the proof terms `by norm_num [Matrix.det_fin_two_of]` inside `heckeS`/`heckeT` and the coercion
`((Real.pi / 4 : ℝ) : ℂ)` are the spots most likely to need an elaboration-only touch, never a change of meaning):

```lean
import Mathlib

open scoped MatrixGroups UpperHalfPlane

namespace RootAtlas.Axes

/-- [Hk] `S = [[0, -1], [1, 0]]` in `SL(2, ℝ)` (B1-PUB l. 1413, (5.2); l. 2206, (7.1)). -/
noncomputable def heckeS : SL(2, ℝ) :=
  ⟨!![0, -1; 1, 0], by norm_num [Matrix.det_fin_two_of]⟩

/-- [Hk] `T = [[1, λ], [0, 1]]` in `SL(2, ℝ)` (B1-PUB l. 1414, (5.2)). -/
noncomputable def heckeT (lam : ℝ) : SL(2, ℝ) :=
  ⟨!![1, lam; 0, 1], by norm_num [Matrix.det_fin_two_of]⟩

/-- [Hk] the Hecke group `G(λ) = ⟨S, T⟩ ≤ SL(2, ℝ)`; at `λ = λ_q = 2 cos(π/q)` its image in
`PSL(2, ℝ)` is the paper's `G(q)` (B1-PUB l. 1411–1415, (5.2); l. 335–338, (2.1)). -/
noncomputable def heckeGroup (lam : ℝ) : Subgroup SL(2, ℝ) :=
  Subgroup.closure {heckeS, heckeT lam}

/-- [Ax] `r : ℝ` is a fixed point of the Möbius map `z ↦ (az + b)/(cz + d)` of `M` on the
real boundary line (the endpoints of an axis; B1-PUB l. 1749, l. 2225–2227). -/
def IsBdryFix (M : SL(2, ℝ)) (r : ℝ) : Prop :=
  M 1 0 * r + M 1 1 ≠ 0 ∧ (M 0 0 * r + M 0 1) / (M 1 0 * r + M 1 1) = r

/-- [Ax] the axis of `M`: the geodesic of `ℍ` between two distinct real fixed points
`r₁ ≠ r₂`, the semicircle on the diameter `[r₁, r₂]` (B1-PUB l. 283, l. 1749). -/
def axis (M : SL(2, ℝ)) : Set ℍ :=
  {z | ∃ r₁ r₂ : ℝ, r₁ ≠ r₂ ∧ IsBdryFix M r₁ ∧ IsBdryFix M r₂ ∧
    (z.re - r₁) * (z.re - r₂) + z.im ^ 2 = 0}

/-- (x + y√D)/2 has norm ±1: x² − D y² = ±4 (the form of (3.9), (3.15)). -/
def IsUnitPair (D : ℕ) (x y : ℤ) : Prop :=
  x ^ 2 - (D : ℤ) * y ^ 2 = 4 ∨ x ^ 2 - (D : ℤ) * y ^ 2 = -4

/-- ε = (u + v√D)/2 is the fundamental unit: a unit > 1 generating the units up to sign. -/
def IsFundUnit (D : ℕ) (u v : ℤ) : Prop :=
  IsUnitPair D u v ∧ 1 < ((u : ℝ) + v * Real.sqrt D) / 2 ∧
    ∀ x y : ℤ, IsUnitPair D x y → ∃ k : ℤ,
      ((x : ℝ) + y * Real.sqrt D) / 2 = (((u : ℝ) + v * Real.sqrt D) / 2) ^ k ∨
      ((x : ℝ) + y * Real.sqrt D) / 2 = -(((u : ℝ) + v * Real.sqrt D) / 2) ^ k

end RootAtlas.Axes
```

The theorems (byte for byte as in the leg specs; they sit inside the namespace above, before `end`):

```lean
/-- RA-055a — Prop 5.12, (5.36), at every Hecke order `q ≥ 3`, `λ = λ_q = 2 cos(π/q)`:
`TST = [[λ, λ² − 1], [1, λ]]` and `tr(TST) = 2λ`. -/
theorem ra_055a_TST (q : ℕ) (hq : 3 ≤ q) :
    let lam : ℝ := 2 * Real.cos (Real.pi / q)
    let S : Matrix (Fin 2) (Fin 2) ℝ := !![0, -1; 1, 0]
    let T : Matrix (Fin 2) (Fin 2) ℝ := !![1, lam; 0, 1]
    T * S * T = !![lam, lam ^ 2 - 1; 1, lam] ∧ (T * S * T).trace = 2 * lam := by
  sorry

/-- RA-056 — Prop 5.13, (5.38): at `q = 5` (`λ = λ₅ = 2 cos(π/5)`), the distance from `i` to
the axis of `TST` is `½ ln φ`; and `φ = (1 + 1·√5)/2` is the fundamental unit of `ℚ(√5)`,
so `½ ln φ = ½ Reg ℚ(√5)`. -/
theorem ra_056_closest_approach :
    let lam : ℝ := 2 * Real.cos (Real.pi / 5)
    Metric.infDist UpperHalfPlane.I (axis (heckeT lam * heckeS * heckeT lam)) =
        Real.log Real.goldenRatio / 2 ∧
      IsFundUnit 5 1 1 ∧
      (((1 : ℤ) : ℝ) + ((1 : ℤ) : ℝ) * Real.sqrt ((5 : ℕ) : ℝ)) / 2 = Real.goldenRatio := by
  sorry

/-- RA-056 — (5.40), (5.41): `cosh d = (1 + φ)/(2√φ) = φ²/(2√φ) = φ^{3/2}/2` with `d` the
distance of (5.38), and `cosh(½ ln φ) = (φ^{1/2} + φ^{-1/2})/2 = φ^{-1/2}(φ + 1)/2
= φ^{-1/2} φ²/2 = φ^{3/2}/2`. -/
theorem ra_056_cosh_chain :
    let lam : ℝ := 2 * Real.cos (Real.pi / 5)
    let gr : ℝ := Real.goldenRatio
    Real.cosh (Metric.infDist UpperHalfPlane.I (axis (heckeT lam * heckeS * heckeT lam))) =
        (1 + gr) / (2 * Real.sqrt gr) ∧
      (1 + gr) / (2 * Real.sqrt gr) = gr ^ 2 / (2 * Real.sqrt gr) ∧
      gr ^ 2 / (2 * Real.sqrt gr) = gr ^ ((3 : ℝ) / 2) / 2 ∧
      Real.cosh (Real.log gr / 2) = (gr ^ ((1 : ℝ) / 2) + gr ^ (-(1 : ℝ) / 2)) / 2 ∧
      (gr ^ ((1 : ℝ) / 2) + gr ^ (-(1 : ℝ) / 2)) / 2 = gr ^ (-(1 : ℝ) / 2) * ((gr + 1) / 2) ∧
      gr ^ (-(1 : ℝ) / 2) * ((gr + 1) / 2) = gr ^ (-(1 : ℝ) / 2) * (gr ^ 2 / 2) ∧
      gr ^ (-(1 : ℝ) / 2) * (gr ^ 2 / 2) = gr ^ ((3 : ℝ) / 2) / 2 := by
  sorry

/-- RA-079 — Prop 7.9, the preamble: `A = TST` at `λ = λ₄ = 2 cos(π/4)` lies in `G(4)`, has
trace `2√2`, and is hyperbolic. -/
theorem ra_079_A :
    let lam : ℝ := 2 * Real.cos (Real.pi / 4)
    let A : SL(2, ℝ) := heckeT lam * heckeS * heckeT lam
    A ∈ heckeGroup lam ∧ (A : Matrix (Fin 2) (Fin 2) ℝ).trace = 2 * Real.sqrt 2 ∧
      (A : Matrix (Fin 2) (Fin 2) ℝ).IsHyperbolic := by
  sorry

/-- RA-079 — Prop 7.9 (i), (7.22): inversion is inner, realised by the elliptic `S ∈ G(4)`:
`S A S⁻¹ = A⁻¹`. -/
theorem ra_079_i :
    let lam : ℝ := 2 * Real.cos (Real.pi / 4)
    let A : SL(2, ℝ) := heckeT lam * heckeS * heckeT lam
    heckeS ∈ heckeGroup lam ∧ (heckeS : Matrix (Fin 2) (Fin 2) ℝ).IsElliptic ∧
      heckeS * A * heckeS⁻¹ = A⁻¹ := by
  sorry

/-- RA-079 — Prop 7.9 (ii), (7.23): `TST = (TS)²·S` in `PSL(2, ℝ)` (up to sign in `SL(2, ℝ)`),
`(TS)² = [[1, -√2], [√2, -1]]` in `G(4)`; `S` is the half-turn at `i`; `(TS)²` is the half-turn
at `z₀ = e^{iπ/4}`, the square of `TS`, which fixes `z₀` and has order 4 in `PSL(2, ℝ)`. -/
theorem ra_079_ii :
    let lam : ℝ := 2 * Real.cos (Real.pi / 4)
    let A : SL(2, ℝ) := heckeT lam * heckeS * heckeT lam
    let R : SL(2, ℝ) := heckeT lam * heckeS
    (A = R ^ 2 * heckeS ∨ A = -(R ^ 2 * heckeS)) ∧
      ((R ^ 2 : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ) = !![1, -Real.sqrt 2; Real.sqrt 2, -1] ∧
      R ^ 2 ∈ heckeGroup lam ∧
      heckeS • UpperHalfPlane.I = UpperHalfPlane.I ∧ heckeS * heckeS = -1 ∧
      ∃ z₀ : ℍ, (z₀ : ℂ) = Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * Complex.I) ∧
        R ^ 2 • z₀ = z₀ ∧ R ^ 2 * R ^ 2 = -1 ∧ R • z₀ = z₀ := by
  sorry

/-- RA-079 — Prop 7.9 (iii), (7.24), (7.25): `i` and `z₀ = e^{iπ/4}` lie on the axis of `A`;
`cosh d(i, z₀) = 1 + (2 − √2)/√2 = √2`; `A` moves every point of its axis by `2 d(i, z₀)`
(the translation length), and `2 d(i, z₀) = 2 ln(1 + √2) = 1.762747174…`. -/
theorem ra_079_iii :
    let lam : ℝ := 2 * Real.cos (Real.pi / 4)
    let A : SL(2, ℝ) := heckeT lam * heckeS * heckeT lam
    ∃ z₀ : ℍ, (z₀ : ℂ) = Complex.exp (((Real.pi / 4 : ℝ) : ℂ) * Complex.I) ∧
      UpperHalfPlane.I ∈ axis A ∧ z₀ ∈ axis A ∧
      Real.cosh (dist UpperHalfPlane.I z₀) = 1 + (2 - Real.sqrt 2) / Real.sqrt 2 ∧
      1 + (2 - Real.sqrt 2) / Real.sqrt 2 = Real.sqrt 2 ∧
      (∀ w ∈ axis A, dist w (A • w) = 2 * dist UpperHalfPlane.I z₀) ∧
      2 * dist UpperHalfPlane.I z₀ = 2 * Real.log (1 + Real.sqrt 2) ∧
      (1.762747174 : ℝ) ≤ 2 * Real.log (1 + Real.sqrt 2) ∧
      2 * Real.log (1 + Real.sqrt 2) < 1.762747175 := by
  sorry

/-- RA-079 — Prop 7.9 (v): the class of `A` in `G(4)` contains a symmetric matrix; and at every
Hecke order `q ≥ 3` the matrix `TST` (at `λ_q`) is symmetric iff `λ_q² = 2`, iff `q = 4`. -/
theorem ra_079_v :
    let lam : ℝ := 2 * Real.cos (Real.pi / 4)
    let A : SL(2, ℝ) := heckeT lam * heckeS * heckeT lam
    (∃ g ∈ heckeGroup lam, ((g * A * g⁻¹ : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ).IsSymm) ∧
      ∀ q : ℕ, 3 ≤ q → ∀ lq : ℝ, lq = 2 * Real.cos (Real.pi / q) →
        ((((heckeT lq * heckeS * heckeT lq : SL(2, ℝ)) : Matrix (Fin 2) (Fin 2) ℝ).IsSymm ↔
            lq ^ 2 = 2) ∧
          (lq ^ 2 = 2 ↔ q = 4)) := by
  sorry

/-- RA-112a — (11.10) at the home point `z₀ = e^{iπ/5}`: with `d` the distance from `z₀` to the
axis of `TST` at `q = 5` (`λ = λ₅ = 2 cos(π/5)`), `sinh d = (φ − 1)/(2√φ sin(π/5))
= 1/(2φ^{3/2} sin(π/5))`, and `d = 0.402359478108525093…`. -/
theorem ra_112a_home_point :
    let lam : ℝ := 2 * Real.cos (Real.pi / 5)
    let A : SL(2, ℝ) := heckeT lam * heckeS * heckeT lam
    let gr : ℝ := Real.goldenRatio
    ∃ z₀ : ℍ, (z₀ : ℂ) = Complex.exp (((Real.pi / 5 : ℝ) : ℂ) * Complex.I) ∧
      Real.sinh (Metric.infDist z₀ (axis A)) =
        (gr - 1) / (2 * Real.sqrt gr * Real.sin (Real.pi / 5)) ∧
      (gr - 1) / (2 * Real.sqrt gr * Real.sin (Real.pi / 5)) =
        1 / (2 * gr ^ ((3 : ℝ) / 2) * Real.sin (Real.pi / 5)) ∧
      (0.402359478108525093 : ℝ) ≤ Metric.infDist z₀ (axis A) ∧
      Metric.infDist z₀ (axis A) < 0.402359478108525094 := by
  sorry
```

## Sign convention, per leg
- **RA-055a:** real 2×2 matrices `Matrix (Fin 2) (Fin 2) ℝ`; (5.36) as an exact matrix identity between the
  representatives of (5.2) (the display fixes them), and the exact trace 2λ; the up-to-sign trace of l. 280
  follows.
- **RA-056, RA-112a:** `SL(2, ℝ)`; the axis and the distance to it depend only on ±TST (`IsBdryFix` and `axis`
  are invariant under M ↦ −M; the Möbius action of −g is that of g, `UpperHalfPlane.neg_smul`), so the
  statements are about the PSL element, as printed; no further sign enters.
- **RA-079:** `SL(2, ℝ)`. (i) exact (it is §7.1's (7.3), "as an identity of matrices", at b = c = 1, and holds
  exactly); (ii) *TST = (TS)²·S* as the PSL disjunction `A = R²S ∨ A = −(R²S)` (exact reading false by the
  central sign), *(TS)² = [[1, −√2], [√2, −1]]* exact; half-turn = fixes the point and squares to −1 (order 2
  in PSL); TS of order 4 in PSL as (TS)²(TS)² = −1; the trace 2√2 exact; (v) symmetry, sign-blind.

## Target declarations, per leg (all FOUND at the pin unless marked)
One hit with its namespace: `UpperHalfPlane.cosh_dist	FOUND UpperHalfPlane Mathlib/Analysis/Complex/UpperHalfPlane/Metric.lean:67`.
- RA-055a: `Matrix.trace`, `Matrix.trace_fin_two`, `Real.cos`, `Real.pi`; proof: `Matrix.mul_fin_two`.
- RA-056: `Metric.infDist` (+ `infDist_eq_iInf`, `infDist_le_dist_of_mem`, `le_infDist`), `UpperHalfPlane`,
  `UpperHalfPlane.I/re/im`, `UpperHalfPlane.cosh_dist`, `sinh_half_dist`, `dist_eq`, `metricSpaceAux`,
  `Matrix.SpecialLinearGroup`, `Matrix.det_fin_two_of`, `Matrix.SpecialLinearGroup.coe_mul`, `Real.goldenRatio`,
  `Real.goldenRatio_sq`, `Real.goldenRatio_pos`, `Real.one_lt_goldenRatio`, `Real.cos_pi_div_five`, `Real.log`,
  `Real.cosh`, `Real.cosh_log`, `Real.sqrt`, `Real.rpow`, `Real.sqrt_eq_rpow`; neighbours named, not used:
  `Real.arcosh`, `Real.cosh_arcosh` (proof aids), `NumberField.Units.regulator`.
- RA-079: `Matrix.SpecialLinearGroup` (+ `coe_mul`, `coe_inv`, `coe_neg`, `instNeg`, `coe_pow`, `ext`),
  `Fintype.card_fin_two`, `Matrix.det_fin_two_of`, `Matrix.adjugate_fin_two`, `Matrix.trace`,
  `Matrix.trace_fin_two`, `Matrix.IsHyperbolic`, `Matrix.IsElliptic`, `Matrix.discr`, `Matrix.discr_fin_two`,
  `Matrix.IsSymm`, `Subgroup.closure`, `Subgroup.subset_closure`, `Subgroup.mul_mem`, `UpperHalfPlane.SLAction`,
  `UpperHalfPlane.coe_specialLinearGroup_apply`, `UpperHalfPlane.specialLinearGroup_apply`,
  `UpperHalfPlane.neg_smul`, `UpperHalfPlane.coe_inj`, `UpperHalfPlane.cosh_dist`, `UpperHalfPlane.dist_eq`,
  `Real.cos_pi_div_four`, `Real.sqrt`, `Real.log`, `Real.cosh`, `Real.arcosh`, `Real.cosh_arcosh`,
  `Real.injOn_cos`, `Complex.exp`, `Complex.I`, `Complex.exp_mul_I`, `Matrix.mul_fin_two`; the isometric action
  is an unnamed instance (`UpperHalfPlane/Metric.lean:328`).
- RA-112a: `Metric.infDist`, `UpperHalfPlane`, `UpperHalfPlane.coe_inj`, `UpperHalfPlane.sinh_half_dist`,
  `UpperHalfPlane.cosh_dist`, `Real.goldenRatio`, `Real.cos_pi_div_five`, `Real.sin`, `Real.sinh`,
  `Real.arsinh`, `Real.sinh_arsinh`, `Real.sqrt`, `Real.rpow`, `Complex.exp`, `Complex.I`, `Complex.exp_mul_I`.

**Names NOT FOUND by the classifier (none is used in a statement):** `UpperHalfPlane.ext` and
`UpperHalfPlane.ext_iff` — generated by the `@[ext]` attribute on the structure (`UpperHalfPlane/Basic.lean:24`);
`UpperHalfPlane.instMetricSpace` — the instance is unnamed (`UpperHalfPlane/Metric.lean:252`,
`instance : MetricSpace ℍ :=`); `UpperHalfPlane.SL_neg_smul` — the lemma is `ModularGroup.SL_neg_smul`
(`MoebiusAction.lean:469`, FOUND, for `SL(2, ℤ)`), replaced by `UpperHalfPlane.neg_smul` (GL);
`OfScientific.ofScientific` — core Lean (decimal literals), outside the Mathlib index. Classifier outputs:
`scratch/M/names1.out` (2026-11-23T12:07:22Z), `names2.out`, `names3.out` (2026-11-23T12:13:30Z, 12:14:14Z).

## The one thing V₁ should look hardest at, per leg
- **RA-055a:** that the statement is (5.36) alone and exact (no PSL ±), over q ≥ 3 as the paper's domain — and
  that nothing of Prop 5.12's axis clause (RA-055b, HELD) leaked in.
- **RA-056:** the object measured — `axis (TST)` under [Ax], not the semicircle |z| = √φ (which would make (5.38)
  a calculus exercise on a given set and claim RA-055b's clause); and the Reg clause carried by the restated
  `IsFundUnit 5 1 1` (keys beyond the design row, above).
- **RA-079:** (ii)'s PSL disjunction (the exact matrix reading is false by the sign) and *translation length* as
  the displacement along the axis (`∀ w ∈ axis A, dist w (A • w) = 2 d(i, z₀)`), with i, z₀ ∈ axis as content,
  not hypothesis; and (v)'s matrix reading (wording candidate above).
- **RA-112a:** the home point pinned by its coordinate (∃ over `ℍ`, not ∀), the distance to the same [Ax] axis,
  and the decimal as the truncated interval at eighteen printed digits — and that the orbit minimum (RA-112b)
  is not claimed.

## Scan
Self-scan output (pasted in the return; each file reads `0`).

## Files
Written: `lean-papers/specs/RA-055a.md`, `lean-papers/specs/RA-056.md`, `lean-papers/specs/RA-079.md`,
`lean-papers/specs/RA-112a.md`, `lean-papers/specs/_UNIT-RA-Axes.md`. Scratch
(`Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Axes/scratch/M/`), for later
steps: `checks.py` + `checks.out` (the exact checks), `defs_block.lean` + `theorems_block.lean` (the Lean text of
the specs, one file each — the L step's starting point), `names1.out`–`names3.out` (classifier verdicts),
`pdf.txt` (page numbers), `gen_specs.py` + `gen_summary.py` (the renderers; the verbatim blocks are cut by line
number from `B1-PUB.md`, so they are byte-exact), `fix_quotes.py` + `quotes.out` (the quoting pass, run
after the renderers; one hand fix after it: RA-079's bold **minimal**, logged in `quotes.out`), `START.txt`.

SPEC-DRAFT 2026-11-23T12:16:21Z

*The spec says what the paper says, and only that — we hand it to V₁ together.*
