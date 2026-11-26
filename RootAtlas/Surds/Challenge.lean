import Mathlib

/-!
# Unit RootAtlas.Surds (`RootAtlas/Surds`) — statements

Statements of the legs RA-006, RA-008, RA-010, RA-011, RA-014a, RA-014b, RA-019, RA-041, RA-042a,
RA-054 and RA-097 of the paper *The Root Atlas of the Modular Neighborhood*: the manufacturing
mechanisms (2.2)–(2.4) and Proposition 2.1 (§2.1), Remark 2.3, Proposition 2.4 and Table 2.1 (§2.1),
the seat index Tables 2.3–2.5 with Propositions 2.6–2.7 (§2.3), Remark 2.12, Proposition 4.9 and
Corollary 4.10 (§4.4), Remark 5.11 (§5) and Proposition 9.3 with Remark 9.4 (§9.2). Served source
`B1-PUB.md`, sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (prefix
`4467dd95`); served PDF sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`
(prefix `e08954fc`). The statement of each theorem is its spec's §5 text (`specs/RA-<id>.md`), each
signed `V1-GREEN`; the three definitions are RA-006 §3.1's. Every proof here is `sorry`; the proofs
live in `RootAtlas/Surds/Solution.lean`.

Conventions across the unit (the specs' sign convention, kept exactly):
* Traces are defined up to sign; integer traces t are quantified with 2 < |t| (hyperbolic), and
  t² − 4 is sign-free. λ_m = 2cos(π/m) is the positive representative fixed by (2.1).
* Integer matrices of determinant 1 stand for their PSL(2, ℤ) classes; in RA-054 the square's
  trace is independent of the representatives' signs.
* RA-014b is NEEDS-DEVELOPMENT (closed-form L(1, χ) values absent at the pin); RA-097's
  `ra_097_seam_iff` is read over a variable (beyond: true).
-/

namespace RootAtlas.Surds

/-- M-T1, the fixed-point gap γ(m) = √(4 − λ_m²) with λ_m = 2cos(π/m) written inline (its first
expression, so that "= 2 sin(π/m)" stays a claim). Defining locus: (2.2), §2.1, `B1-PUB.md` l. 353;
λ_m from (2.1), l. 337–339. Used by RA-006, RA-010, RA-014a. -/
noncomputable def gap (m : ℕ) : ℝ := Real.sqrt (4 - (2 * Real.cos (Real.pi / m)) ^ 2)

/-- M-T2, the cone-point half-product H(m) = ∏_{k=1}^{⌈m/2⌉−1} 2 sin(kπ/m), transcribed literally.
Defining locus: (2.3), §2.1, `B1-PUB.md` l. 357. Used by RA-006, RA-008, RA-010, RA-014a, RA-019,
RA-097. -/
noncomputable def H (m : ℕ) : ℝ :=
  ∏ k ∈ Finset.Icc 1 (⌈(m : ℚ) / 2⌉₊ - 1), 2 * Real.sin (k * Real.pi / m)

/-- Fundamental discriminant, positive form: D ≡ 1 (mod 4) squarefree, or D = 4m with
m ≡ 2, 3 (mod 4) squarefree. Restated (copied, not imported) from `ms13IsFundDisc`,
lean-papers/ModularSurface/Now/Solution.lean:387. The D₀ of (2.4), (2.12). Defining locus:
"the fundamental discriminant D₀", §2.1, `B1-PUB.md` l. 364–367 ((2.4) l. 367), and (2.12),
l. 441. Used by RA-006, RA-011, RA-014a. -/
def IsFundDisc (D : ℕ) : Prop :=
  (D ≡ 1 [MOD 4] ∧ Squarefree D) ∨
  (∃ m : ℕ, D = 4 * m ∧ (m ≡ 2 [MOD 4] ∨ m ≡ 3 [MOD 4]) ∧ Squarefree m)

/-- RA-006 (a) — (2.2): γ(m) = 2 sin(π/m) at every order m ≥ 2.
Locus: §2.1, (2.2), `B1-PUB.md` l. 349–354 (display l. 353); (2.1), l. 337–339.
PDF prefix `e08954fc`. -/
theorem ra_006_gap (m : ℕ) (hm : 2 ≤ m) : gap m = 2 * Real.sin (Real.pi / m) := by
  sorry

/-- RA-006 (b) — the conductor f and the fundamental discriminant D₀ of a hyperbolic integer trace t
exist and are unique: t² − 4 = f² D₀.
Locus: §2.1, (2.4), `B1-PUB.md` l. 363–367; (2.12), l. 441. PDF prefix `e08954fc`. -/
theorem ra_006_conductor (t : ℤ) (ht : 2 < |t|) :
    ∃! fD : ℕ × ℕ, 0 < fD.1 ∧ IsFundDisc fD.2 ∧ t ^ 2 - 4 = (fD.1 : ℤ) ^ 2 * fD.2 := by
  sorry

/-- RA-006 (c) — (2.4): √(t² − 4) = f √D₀ (M-V1 factors through the conductor).
Locus: §2.1, (2.4), `B1-PUB.md` l. 363–367 (display l. 367); (2.12), l. 441.
PDF prefix `e08954fc`. -/
theorem ra_006_eigen_gap (t : ℤ) (f D₀ : ℕ) (ht : 2 < |t|) (hD : IsFundDisc D₀)
    (hfD : t ^ 2 - 4 = (f : ℤ) ^ 2 * D₀) :
    Real.sqrt ((t : ℝ) ^ 2 - 4) = f * Real.sqrt D₀ := by
  sorry

/-- RA-008 (a) — Proposition 2.1, (2.6): ∏_{k=1}^{m−1} 2 sin(kπ/m) = m for every m ≥ 2.
Locus: §2.1, Proposition 2.1, (2.6), `B1-PUB.md` l. 378–384 (display l. 380).
PDF prefix `e08954fc`. -/
theorem ra_008_prod_sin (m : ℕ) (hm : 2 ≤ m) :
    ∏ k ∈ Finset.Icc 1 (m - 1), 2 * Real.sin (k * Real.pi / m) = m := by
  sorry

/-- RA-008 (b) — Proposition 2.1, (2.7): H(m) = √m (m odd), H(m) = √(m/2) (m even).
Locus: §2.1, Proposition 2.1, (2.7), `B1-PUB.md` l. 378–384 (display l. 382–383);
H from (2.3), l. 357. PDF prefix `e08954fc`. -/
theorem ra_008_fold (m : ℕ) (hm : 2 ≤ m) :
    (Odd m → H m = Real.sqrt m) ∧ (Even m → H m = Real.sqrt ((m : ℝ) / 2)) := by
  sorry

/-- RA-008 (c) — Proposition 2.1, "In particular": H(m) is the square root of an integer, so
deg_ℚ H(m) ≤ 2 (with H(m) integral over ℚ).
Locus: §2.1, Proposition 2.1, `B1-PUB.md` l. 378–384 (the last sentence, l. 384–385).
PDF prefix `e08954fc`. -/
theorem ra_008_deg (m : ℕ) (hm : 2 ≤ m) :
    (∃ n : ℕ, H m = Real.sqrt n) ∧ IsIntegral ℚ (H m) ∧
      (minpoly ℚ (H m)).natDegree ≤ 2 := by
  sorry

/-- RA-010 (a) — Remark 2.3, (2.11): at order 4 the defining trace, the gap and the half-product
are one number, √2.
Locus: §2.1, Remark 2.3, (2.11), `B1-PUB.md` l. 415–420 (display l. 417). PDF prefix `e08954fc`. -/
theorem ra_010_coincidence :
    2 * Real.cos (Real.pi / 4) = 2 * Real.sin (Real.pi / 4) ∧
      2 * Real.sin (Real.pi / 4) = Real.sqrt 2 ∧
      gap 4 = Real.sqrt 2 ∧ H 4 = Real.sqrt 2 := by
  sorry

/-- RA-010 (b) — Remark 2.3: the triple coincidence holds at order m ≥ 2 exactly when m = 4
("at no other order whatever").
Locus: §2.1, Remark 2.3, `B1-PUB.md` l. 415–420. PDF prefix `e08954fc`. -/
theorem ra_010_triple_unique (m : ℕ) (hm : 2 ≤ m) :
    (2 * Real.cos (Real.pi / m) = gap m ∧ gap m = H m) ↔ m = 4 := by
  sorry

/-- RA-010 (b) — Remark 2.3: 2cos(π/m) = 2sin(π/m) already forces m = 4 ("Uniqueness here is
unbounded").
Locus: §2.1, Remark 2.3, `B1-PUB.md` l. 415–420 (l. 419–420). PDF prefix `e08954fc`. -/
theorem ra_010_cos_eq_sin (m : ℕ) (hm : 2 ≤ m)
    (h : 2 * Real.cos (Real.pi / m) = 2 * Real.sin (Real.pi / m)) : m = 4 := by
  sorry

/-- RA-011 (a) — Proposition 2.4: by (2.4) the eigenvalue gap and the field discriminant agree
exactly when the conductor f = 1.
Locus: §2.1, Proposition 2.4, `B1-PUB.md` l. 422–424; (2.4) l. 367; (2.12) l. 441.
PDF prefix `e08954fc`. -/
theorem ra_011_separation (t : ℤ) (f D₀ : ℕ) (ht : 2 < |t|) (hD : IsFundDisc D₀)
    (hfD : t ^ 2 - 4 = (f : ℤ) ^ 2 * D₀) :
    Real.sqrt ((t : ℝ) ^ 2 - 4) = Real.sqrt D₀ ↔ f = 1 := by
  sorry

/-- RA-011 (b) — Table 2.1's caption over its whole range: for 3 ≤ t ≤ 12, f > 1 exactly at the four
printed rows.
Locus: §2.1, Table 2.1, `B1-PUB.md` l. 426–433. PDF prefix `e08954fc`. -/
theorem ra_011_table (t f D₀ : ℕ) (ht3 : 3 ≤ t) (ht12 : t ≤ 12) (hD : IsFundDisc D₀)
    (hfD : (t : ℤ) ^ 2 - 4 = (f : ℤ) ^ 2 * D₀) :
    1 < f ↔ (t, D₀, f) ∈ ({(6, 8, 2), (7, 5, 3), (10, 24, 2), (11, 13, 3)} :
      Finset (ℕ × ℕ × ℕ)) := by
  sorry

/-- RA-011 (c) — Table 2.1's rows: t² − 4 = f² D₀ with D₀ a fundamental discriminant.
Locus: §2.1, Table 2.1, `B1-PUB.md` l. 426–433 (rows l. 430–433). PDF prefix `e08954fc`. -/
theorem ra_011_rows :
    (6 ^ 2 - 4 = 32 ∧ 32 = 2 ^ 2 * 8 ∧ IsFundDisc 8) ∧
      (7 ^ 2 - 4 = 45 ∧ 45 = 3 ^ 2 * 5 ∧ IsFundDisc 5) ∧
      (10 ^ 2 - 4 = 96 ∧ 96 = 2 ^ 2 * 24 ∧ IsFundDisc 24) ∧
      (11 ^ 2 - 4 = 117 ∧ 117 = 3 ^ 2 * 13 ∧ IsFundDisc 13) := by
  sorry

/-- RA-011 (d) — Table 2.1's "returns" columns: √32 = 4√2, √8 = 2√2, √45 = 3√5, √117 = 3√13.
Locus: §2.1, Table 2.1, `B1-PUB.md` l. 426–433 (rows l. 430–433). PDF prefix `e08954fc`. -/
theorem ra_011_returns :
    Real.sqrt 32 = 4 * Real.sqrt 2 ∧ Real.sqrt 8 = 2 * Real.sqrt 2 ∧
      Real.sqrt 45 = 3 * Real.sqrt 5 ∧ Real.sqrt 117 = 3 * Real.sqrt 13 := by
  sorry

/-- RA-014a — Proposition 2.7, (2.15): for odd n, H(2n) = √(2n/2) = √n = H(n).
Locus: §2.3, Proposition 2.7, (2.15), `B1-PUB.md` l. 544–548 (display l. 545); (2.7) l. 382–383.
PDF prefix `e08954fc`. -/
theorem ra_014a_forced (n : ℕ) (hn : Odd n) :
    H (2 * n) = Real.sqrt (2 * (n : ℝ) / 2) ∧ Real.sqrt (2 * (n : ℝ) / 2) = Real.sqrt n ∧
      Real.sqrt n = H n := by
  sorry

/-- RA-014a — Proposition 2.7, "Hence": H(6) = H(3) and H(10) = H(5) (R3-a ↔ R3-b, R5-a ↔ R5-b).
Locus: §2.3, Proposition 2.7, `B1-PUB.md` l. 544–548. PDF prefix `e08954fc`. -/
theorem ra_014a_forced_instances : H 6 = H 3 ∧ H 10 = H 5 := by
  sorry

/-- RA-014a — Table 2.3, the √2 torsion seats R2-a, R2-b, R2-c.
Locus: §2.3, Table 2.3, `B1-PUB.md` l. 503–511 (rows l. 507–509); Proposition 2.6, l. 513–516.
PDF prefix `e08954fc`. -/
theorem ra_014a_sqrt2_torsion :
    (2 * Real.sin (Real.pi / 4) = Real.sqrt 2 ∧ gap 4 = Real.sqrt 2) ∧
      (H 4 = Real.sqrt (4 / 2) ∧ Real.sqrt (4 / 2) = Real.sqrt 2) ∧
      2 * Real.cos (Real.pi / 4) = Real.sqrt 2 := by
  sorry

/-- RA-014a — Table 2.3 R2-e: t ↦ √(4 − t²) is an involution of [0, 2] whose only fixed point
there is √2.
Locus: §2.3, Table 2.3 row R2-e, `B1-PUB.md` l. 511; Proposition 2.6, l. 513–516.
PDF prefix `e08954fc`. -/
theorem ra_014a_involution :
    (∀ t ∈ Set.Icc (0 : ℝ) 2, Real.sqrt (4 - Real.sqrt (4 - t ^ 2) ^ 2) = t) ∧
      ∀ t ∈ Set.Icc (0 : ℝ) 2, (Real.sqrt (4 - t ^ 2) = t ↔ t = Real.sqrt 2) := by
  sorry

/-- RA-014a — Proposition 2.6: the order-indexed descriptions γ(m), H(m), λ_m coincide only at
m = 4 ("coincide only there").
Locus: §2.3, Proposition 2.6, `B1-PUB.md` l. 513–516; (2.11) l. 417. PDF prefix `e08954fc`. -/
theorem ra_014a_only_there (m : ℕ) (hm : 2 ≤ m)
    (h : gap m = H m ∧ H m = 2 * Real.cos (Real.pi / m)) : m = 4 := by
  sorry

/-- RA-014a — Table 2.3 R2-d and the paragraph after Proposition 2.6: M = [[5, 2], [2, 1]], anchors
1 ± √2, ℓ = 4 log(1 + √2) = 3.52549…, conductor f = 2 over D₀ = 8 at t = 6.
Locus: §2.3, Table 2.3 row R2-d, `B1-PUB.md` l. 510; l. 518–522; ℓ = 2 arccosh(|t|/2), l. 283–284.
PDF prefix `e08954fc`. -/
theorem ra_014a_sqrt2_traveling :
    (!![5, 2; 2, 1] : Matrix (Fin 2) (Fin 2) ℤ).det = 1 ∧
      (!![5, 2; 2, 1] : Matrix (Fin 2) (Fin 2) ℤ).trace = 6 ∧
      (∀ z : ℝ, (5 * z + 2) / (2 * z + 1) = z ↔
        z = 1 + Real.sqrt 2 ∨ z = 1 - Real.sqrt 2) ∧
      2 * Real.arcosh (6 / 2) = 4 * Real.log (1 + Real.sqrt 2) ∧
      3.52549 ≤ 4 * Real.log (1 + Real.sqrt 2) ∧ 4 * Real.log (1 + Real.sqrt 2) < 3.52550 ∧
      ((6 : ℤ) ^ 2 - 4 = 2 ^ 2 * 8 ∧ IsFundDisc 8) := by
  sorry

/-- RA-014a — Table 2.4, the √3 seats R3-a, R3-b, R3-c, R3-d.
Locus: §2.3, Table 2.4, `B1-PUB.md` l. 524–532 (rows l. 528–531); ℓ = 2 arccosh(|t|/2), l. 283–284.
PDF prefix `e08954fc`. -/
theorem ra_014a_sqrt3 :
    (gap 3 = H 3 ∧ H 3 = Real.sqrt 3) ∧
      (H 6 = Real.sqrt (6 / 2) ∧ Real.sqrt (6 / 2) = Real.sqrt 3) ∧
      2 * Real.cos (Real.pi / 6) = Real.sqrt 3 ∧
      ((4 : ℤ) ^ 2 - 4 = 1 ^ 2 * 12 ∧ IsFundDisc 12) ∧
      2 * Real.arcosh (4 / 2) = 2 * Real.log (2 + Real.sqrt 3) ∧
      (2 + Real.sqrt 3) * (2 - Real.sqrt 3) = 1 := by
  sorry

/-- RA-014a — Table 2.5, the √5 seats R5-a, R5-b, R5-c.
Locus: §2.3, Table 2.5, `B1-PUB.md` l. 534–542 (rows l. 538–540); ℓ = 2 arccosh(|t|/2), l. 283–284;
φ from (9.2), l. 3010. PDF prefix `e08954fc`. -/
theorem ra_014a_sqrt5 :
    (H 5 = 2 * Real.sin (Real.pi / 5) * (2 * Real.sin (2 * Real.pi / 5)) ∧
        2 * Real.sin (Real.pi / 5) * (2 * Real.sin (2 * Real.pi / 5)) = Real.sqrt 5) ∧
      (H 10 = Real.sqrt (10 / 2) ∧ Real.sqrt (10 / 2) = Real.sqrt 5) ∧
      (Real.sqrt (3 ^ 2 - 4) = Real.goldenRatio ^ 2 - Real.goldenRatio⁻¹ ^ 2 ∧
        Real.goldenRatio ^ 2 - Real.goldenRatio⁻¹ ^ 2 = Real.sqrt 5) ∧
      2 * Real.arcosh (3 / 2) = 4 * Real.log Real.goldenRatio ∧
      ((3 : ℤ) ^ 2 - 4 = 1 ^ 2 * 5 ∧ IsFundDisc 5) := by
  sorry

/-- RA-014b — Table 2.4 R3-e: 1/(3√3) = L(1, χ₋₃)/π. NEEDS-DEVELOPMENT (no closed form of
L(1, χ) at the pin).
Locus: §2.3, Table 2.4 row R3-e, `B1-PUB.md` l. 532; (2.5), l. 372–374. PDF prefix `e08954fc`. -/
theorem ra_014b_r3e (χ : DirichletCharacter ℂ 3) (hχ : χ ≠ 1) :
    (1 : ℂ) / (3 * Real.sqrt 3) = DirichletCharacter.LFunction χ 1 / Real.pi := by
  sorry

/-- RA-014b — Table 2.5 R5-d: L(1, χ₅) = 2 log φ / √5 (ε = φ at D₀ = 5). NEEDS-DEVELOPMENT (no
closed form of L(1, χ) at the pin).
Locus: §2.3, Table 2.5 row R5-d, `B1-PUB.md` l. 541; (2.5), l. 372–374; Table 2.2 row t = 3, l. 455.
PDF prefix `e08954fc`. -/
theorem ra_014b_r5d (χ : DirichletCharacter ℂ 5) (hχ : χ ≠ 1) (hχ2 : χ ^ 2 = 1) :
    DirichletCharacter.LFunction χ 1 = 2 * Real.log Real.goldenRatio / Real.sqrt 5 := by
  sorry

/-- RA-019 — Remark 2.12, (2.24): H(10) = √(10/2) = √5 = 2.2360679774997896964… (the printed
nineteen decimals as an interval).
Locus: §2, Remark 2.12, (2.24), `B1-PUB.md` l. 700–708 (display l. 704). PDF prefix `e08954fc`. -/
theorem ra_019_h10 :
    H 10 = Real.sqrt (10 / 2) ∧ Real.sqrt (10 / 2) = Real.sqrt 5 ∧
      (2.2360679774997896964 : ℝ) ≤ Real.sqrt 5 ∧ Real.sqrt 5 < 2.2360679774997896965 := by
  sorry

/-- RA-041 — (4.11): λ_q² = 4cos²(π/q) = 2 + 2cos(2π/q), λ_q = 2cos(π/q) of (4.10).
Locus: §4.4, (4.10)–(4.11), `B1-PUB.md` l. 1312–1322 (displays l. 1318, l. 1322).
PDF prefix `e08954fc`. -/
theorem ra_041_sq (q : ℕ) (hq : 3 ≤ q) :
    (2 * Real.cos (Real.pi / q)) ^ 2 = 4 * Real.cos (Real.pi / q) ^ 2 ∧
      4 * Real.cos (Real.pi / q) ^ 2 = 2 + 2 * Real.cos (2 * Real.pi / q) := by
  sorry

/-- RA-041 — Proposition 4.9, (4.13): for integers q ≥ 3, λ_q² ∈ ℚ iff q ∈ {3, 4, 6}.
Locus: §4.4, Proposition 4.9, (4.13), `B1-PUB.md` l. 1328–1330. PDF prefix `e08954fc`. -/
theorem ra_041_rational_iff (q : ℕ) (hq : 3 ≤ q) :
    (∃ r : ℚ, (2 * Real.cos (Real.pi / q)) ^ 2 = r) ↔ q ∈ ({3, 4, 6} : Finset ℕ) := by
  sorry

/-- RA-041 — Proposition 4.9, (4.13): λ_3² = 1, λ_4² = 2, λ_6² = 3.
Locus: §4.4, Proposition 4.9, (4.13), `B1-PUB.md` l. 1328–1330. PDF prefix `e08954fc`. -/
theorem ra_041_values :
    (2 * Real.cos (Real.pi / 3)) ^ 2 = 1 ∧ (2 * Real.cos (Real.pi / 4)) ^ 2 = 2 ∧
      (2 * Real.cos (Real.pi / 6)) ^ 2 = 3 := by
  sorry

/-- RA-042a — Corollary 4.10, (4.14) term by term: p = λ_q² on orders q ≥ 3 and levels p (p ≥ 1
squarefree) exactly at (3, 1), (4, 2), (6, 3).
Locus: §4.4, Corollary 4.10, (4.14), `B1-PUB.md` l. 1346–1352 (display l. 1348); p in the notation
of Theorem 4.5, l. 1236. PDF prefix `e08954fc`. -/
theorem ra_042a_term_by_term (q p : ℕ) (hq : 3 ≤ q) (hp : 1 ≤ p) (hsq : Squarefree p) :
    (p : ℝ) = (2 * Real.cos (Real.pi / q)) ^ 2 ↔
      (q, p) ∈ ({(3, 1), (4, 2), (6, 3)} : Finset (ℕ × ℕ)) := by
  sorry

/-- RA-042a — Corollary 4.10: the two enumerations are one, read through (4.14); the level side
read as √p < 2 (Prop 4.1, l. 1163–1164).
Locus: §4.4, Corollary 4.10, `B1-PUB.md` l. 1346–1352. PDF prefix `e08954fc`. -/
theorem ra_042a_one_enumeration (p : ℕ) (hp : 1 ≤ p) (hsq : Squarefree p) :
    Real.sqrt p < 2 ↔ ∃ q : ℕ, 3 ≤ q ∧ (p : ℝ) = (2 * Real.cos (Real.pi / q)) ^ 2 := by
  sorry

/-- RA-054 — Remark 5.11, (5.34): TST has trace 2λ_q and tr((TST)²) = 4λ_q² − 2.
Locus: §5, Remark 5.11, (5.34), `B1-PUB.md` l. 1730–1739 (display l. 1733); G(q)'s generators
l. 334–335. PDF prefix `e08954fc`. -/
theorem ra_054_square_trace (q : ℕ) (hq : 3 ≤ q) :
    let lam := 2 * Real.cos (Real.pi / q)
    let M : Matrix (Fin 2) (Fin 2) ℝ := !![1, lam; 0, 1] * !![0, -1; 1, 0] * !![1, lam; 0, 1]
    M.trace = 2 * lam ∧ (M ^ 2).trace = 4 * lam ^ 2 - 2 := by
  sorry

/-- RA-054 — Remark 5.11: tr((TST)²) is 6 at q = 4, 10 at q = 6, and 4φ + 2 ∉ ℤ at q = 5 (5.35).
Locus: §5, Remark 5.11, (5.34)–(5.35), `B1-PUB.md` l. 1730–1739 (displays l. 1733, l. 1735).
PDF prefix `e08954fc`. -/
theorem ra_054_values :
    let M (q : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
      !![1, 2 * Real.cos (Real.pi / q); 0, 1] * !![0, -1; 1, 0] *
        !![1, 2 * Real.cos (Real.pi / q); 0, 1]
    (M 4 ^ 2).trace = 6 ∧ (M 6 ^ 2).trace = 10 ∧
      (M 5 ^ 2).trace = 4 * Real.goldenRatio + 2 ∧
      ¬ ∃ n : ℤ, 4 * Real.goldenRatio + 2 = n := by
  sorry

/-- RA-054 — Remark 5.11: the block at q = 5 is not repairable by any choice of representative (the
trace is a conjugation invariant).
Locus: §5, Remark 5.11, `B1-PUB.md` l. 1730–1739 (l. 1736–1739). PDF prefix `e08954fc`. -/
theorem ra_054_no_integer_representative :
    let lam := 2 * Real.cos (Real.pi / 5)
    let M : Matrix (Fin 2) (Fin 2) ℝ := !![1, lam; 0, 1] * !![0, -1; 1, 0] * !![1, lam; 0, 1]
    ¬ ∃ (P : Matrix (Fin 2) (Fin 2) ℝ) (N : Matrix (Fin 2) (Fin 2) ℤ), P.det = 1 ∧ N.det = 1 ∧
      (P * M ^ 2 * P⁻¹ = N.map (↑) ∨ P * M ^ 2 * P⁻¹ = -N.map (↑)) := by
  sorry

/-- RA-097 — Proposition 9.3, (9.12): H(5) = φ + φ⁻¹ = √5 and √(3² − 4) = φ² − φ⁻² = √5.
Locus: §9.2, Proposition 9.3, (9.12), `B1-PUB.md` l. 3101–3110 (display l. 3103–3104).
PDF prefix `e08954fc`. -/
theorem ra_097_two_routes :
    (H 5 = Real.goldenRatio + Real.goldenRatio⁻¹ ∧
        Real.goldenRatio + Real.goldenRatio⁻¹ = Real.sqrt 5) ∧
      (Real.sqrt (3 ^ 2 - 4) = Real.goldenRatio ^ 2 - Real.goldenRatio⁻¹ ^ 2 ∧
        Real.goldenRatio ^ 2 - Real.goldenRatio⁻¹ ^ 2 = Real.sqrt 5) := by
  sorry

/-- RA-097 — Proposition 9.3, (9.13): φ² − φ⁻² = (φ − φ⁻¹)(φ + φ⁻¹).
Locus: §9.2, Proposition 9.3, (9.13), `B1-PUB.md` l. 3101–3110 (display l. 3106).
PDF prefix `e08954fc`. -/
theorem ra_097_factor :
    Real.goldenRatio ^ 2 - Real.goldenRatio⁻¹ ^ 2 =
      (Real.goldenRatio - Real.goldenRatio⁻¹) * (Real.goldenRatio + Real.goldenRatio⁻¹) := by
  sorry

/-- RA-097 (beyond the print: read over a variable x ≠ 0) — Proposition 9.3, (9.14):
x² − x⁻² = x + x⁻¹ iff x − x⁻¹ = 1 iff x² − x − 1 = 0.
Locus: §9.2, Proposition 9.3, (9.13)–(9.14), `B1-PUB.md` l. 3101–3110 (display l. 3108).
PDF prefix `e08954fc`. -/
theorem ra_097_seam_iff (x : ℝ) (hx : x ≠ 0) :
    (x ^ 2 - x⁻¹ ^ 2 = x + x⁻¹ ↔ x - x⁻¹ = 1) ∧ (x - x⁻¹ = 1 ↔ x ^ 2 - x - 1 = 0) := by
  sorry

/-- RA-097 — Remark 9.4: for a monic quadratic x² − sx + n the roots have sum s and product n.
Locus: §9.2, Remark 9.4, `B1-PUB.md` l. 3112–3117 (l. 3112–3113). PDF prefix `e08954fc`. -/
theorem ra_097_vieta {K : Type*} [Field K] (s n r₁ r₂ : K)
    (h : (Polynomial.X ^ 2 - Polynomial.C s * Polynomial.X + Polynomial.C n : Polynomial K) =
      (Polynomial.X - Polynomial.C r₁) * (Polynomial.X - Polynomial.C r₂)) :
    r₁ + r₂ = s ∧ r₁ * r₂ = n := by
  sorry

/-- RA-097 — Remark 9.4: φ − φ⁻¹ = φ + φ′ once φφ′ = −1, and that sum is s = 1.
Locus: §9.2, Remark 9.4, `B1-PUB.md` l. 3112–3117 (l. 3114–3115). PDF prefix `e08954fc`. -/
theorem ra_097_sum_reading :
    (∀ x y : ℝ, x ≠ 0 → x * y = -1 → x - x⁻¹ = x + y) ∧
      Real.goldenRatio * Real.goldenConj = -1 ∧
      Real.goldenRatio - Real.goldenRatio⁻¹ = Real.goldenRatio + Real.goldenConj ∧
      Real.goldenRatio + Real.goldenConj = 1 := by
  sorry

/-- RA-097 — Remark 9.4: a unit of norm −1 with another trace, 1 + √2, would not close the seam.
Locus: §9.2, Remark 9.4, `B1-PUB.md` l. 3112–3117 (l. 3116–3117). PDF prefix `e08954fc`. -/
theorem ra_097_silver_open :
    (1 + Real.sqrt 2) * (1 - Real.sqrt 2) = -1 ∧ (1 + Real.sqrt 2) + (1 - Real.sqrt 2) ≠ 1 ∧
      (1 + Real.sqrt 2) ^ 2 - (1 + Real.sqrt 2)⁻¹ ^ 2 ≠
        (1 + Real.sqrt 2) + (1 + Real.sqrt 2)⁻¹ := by
  sorry

end RootAtlas.Surds
