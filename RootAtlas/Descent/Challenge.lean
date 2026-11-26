import Mathlib

/-!
# Unit RootAtlas.Descent (`RootAtlas/Descent`) — statements

Statements of the legs RA-025, RA-026 and RA-028 of the paper *The Root Atlas of the Modular
Neighborhood*: Theorem 3.6(a) (necessity, §3.3), Theorem 3.6(b) (sufficiency, §3.3) and
Remark 3.8 ((3.34)–(3.35), §3.3). Served source `B1-PUB.md`, sha256
`4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5` (prefix `4467dd95`); served
PDF sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (prefix
`e08954fc`). The statement of each theorem is its spec's §5 text (`specs/RA-<id>.md`), each
signed `V1-GREEN`; each definition is its spec's §3 text (`specs/RA-025.md` §3 for the first
twelve, `specs/RA-028.md` §3 for `tracesN1`, `tracesN2`).

This unit is BEYOND the agreed scope (Theorem 3.6, one of the four heavy theorems ordered after
the twelve units).

RA-026's served lines (`B1-PUB.md` l. 886–958) carry the October correction CA-03, already
applied; the served text is the statement read here.

Every proof here is `sorry`; the proofs live in `RootAtlas/Descent/Solution.lean`.

Conventions across the unit (the specs' conventions, kept exactly):
* Binary quadratic forms are integral triples (A, B, C) (`BinForm`), discriminant B² − 4AC,
  content the gcd of the coefficients; classes are proper (SL(2, ℤ)) classes under
  q ↦ q ∘ g (`BinForm.comp`).
* "q descends from Γ0(p)⁺" is the page's l. 739–741 definition read on the trace-t integer
  matrix `attach t q` attached to q by (3.3): its PSL(2, ℤ) conjugacy class contains N² for some
  N in the Fricke coset, both sign branches g M g⁻¹ = ±N² kept.
* The class-level reading is carried by `ra_025_attach`, `ra_025_transport` and
  `ra_025_class_invariant`, stated theorems, a hypothesis of nothing.
* The three Fricke definitions (`gamma0R`, `wMat`, `frickeCoset`) are restated in this
  namespace with bodies byte-identical to `RootAtlas.Floors` (`RootAtlas/Floors/Challenge.lean`
  l. 46, l. 53, l. 66), never imported. w₁ = S (`wMat 1`); the print's "w₁ = id" (RC-02) is not
  used.
-/

open scoped MatrixGroups

namespace RootAtlas.Descent

/-- Γ0(p) inside SL(2, ℝ). Restated from `RootAtlas/Floors/Challenge.lean:46`.
Defining locus: §3.1, `B1-PUB.md` l. 726. Spec `specs/RA-025.md` §3. -/
noncomputable def gamma0R (p : ℕ) : Subgroup SL(2, ℝ) :=
  (CongruenceSubgroup.Gamma0 p).map (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ))

/-- The Fricke involution w_p = (1/√p)[[0, −1], [p, 0]], (3.1). Restated from Floors l. 53.
Defining locus: (3.1), `B1-PUB.md` l. 729. Spec `specs/RA-025.md` §3. -/
noncomputable def wMat (p : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
  (Real.sqrt p)⁻¹ • !![0, -1; (p : ℝ), 0]

/-- The Fricke coset Γ0(p) w_p, l. 735. Restated from Floors l. 66.
Defining locus: §3.1, `B1-PUB.md` l. 735. Spec `specs/RA-025.md` §3. -/
noncomputable def frickeCoset (p : ℕ) : Set (Matrix (Fin 2) (Fin 2) ℝ) :=
  {M | ∃ h ∈ gamma0R p, M = (h : Matrix (Fin 2) (Fin 2) ℝ) * wMat p}

/-- An integral binary quadratic form A x² + B x y + C y², the triple (A, B, C).
Defining locus: (3.3), `B1-PUB.md` l. 743–746; Theorem 3.6, l. 857. Spec `specs/RA-025.md` §3. -/
@[ext] structure BinForm where
  A : ℤ
  B : ℤ
  C : ℤ

/-- The discriminant B² − 4AC.
Defining locus: `B1-PUB.md` l. 746–748; (3.24), l. 895. Spec `specs/RA-025.md` §3. -/
def BinForm.disc (q : BinForm) : ℤ := q.B ^ 2 - 4 * q.A * q.C

/-- The content: the gcd of the three coefficients.
Defining locus: `B1-PUB.md` l. 748–749; §1.5, l. 288–289. Spec `specs/RA-025.md` §3. -/
def BinForm.content (q : BinForm) : ℕ := Int.gcd (Int.gcd q.A q.B) q.C

/-- q ∘ g: the form (x, y) ↦ q(αx + βy, γx + δy) for g = [[α, β], [γ, δ]] ∈ SL(2, ℤ).
Defining locus: "class", `B1-PUB.md` l. 748, l. 857; Step 2's transformed form, l. 909–910.
Spec `specs/RA-025.md` §3. -/
def BinForm.comp (q : BinForm) (g : SL(2, ℤ)) : BinForm where
  A := q.A * g 0 0 ^ 2 + q.B * g 0 0 * g 1 0 + q.C * g 1 0 ^ 2
  B := 2 * q.A * g 0 0 * g 0 1 + q.B * (g 0 0 * g 1 1 + g 0 1 * g 1 0) + 2 * q.C * g 1 0 * g 1 1
  C := q.A * g 0 1 ^ 2 + q.B * g 0 1 * g 1 1 + q.C * g 1 1 ^ 2

/-- Proper equivalence: q' = q ∘ g for some g ∈ SL(2, ℤ).
Defining locus: "class", `B1-PUB.md` l. 748, l. 857; proper by Example 3.7's count,
l. 960–968. Spec `specs/RA-025.md` §3. -/
def BinForm.ProperEquiv (q q' : BinForm) : Prop := ∃ g : SL(2, ℤ), q' = q.comp g

/-- The fixed-point form (C, D − A, −B) of M = [[A, B], [C, D]], (3.3).
Defining locus: (3.3), `B1-PUB.md` l. 743–746. Spec `specs/RA-025.md` §3. -/
def fixedForm (M : Matrix (Fin 2) (Fin 2) ℤ) : BinForm := ⟨M 1 0, M 1 1 - M 0 0, -M 0 1⟩

/-- The trace-t matrix attached to q = (A, B, C): [[(t − B)/2, −C], [A, (t + B)/2]].
Defining locus: (3.3) read backwards, `B1-PUB.md` l. 743–749. Spec `specs/RA-025.md` §3. -/
def attach (t : ℤ) (q : BinForm) : Matrix (Fin 2) (Fin 2) ℤ :=
  !![(t - q.B) / 2, -q.C; q.A, (t + q.B) / 2]

/-- The conjugacy class of ±M in PSL(2, ℤ) contains N² for some N in the Fricke coset.
Defining locus: `B1-PUB.md` l. 739–741. Spec `specs/RA-025.md` §3. -/
def ClassDescends (p : ℕ) (M : Matrix (Fin 2) (Fin 2) ℤ) : Prop :=
  ∃ g : SL(2, ℤ), ∃ N ∈ frickeCoset p,
    ((g : Matrix (Fin 2) (Fin 2) ℤ) * M * ((g⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ)).map
        (Int.cast : ℤ → ℝ) = N * N ∨
    ((g : Matrix (Fin 2) (Fin 2) ℤ) * M * ((g⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ)).map
        (Int.cast : ℤ → ℝ) = -(N * N)

/-- The form q of discriminant t² − 4 descends from Γ0(p)⁺: its attached matrix's class does.
Defining locus: `B1-PUB.md` l. 740–741 through (3.3), l. 748–749. Spec `specs/RA-025.md` §3. -/
def Descends (p : ℕ) (t : ℤ) (q : BinForm) : Prop := ClassDescends p (attach t q)

/-- (3.34).
Defining locus: (3.34), `B1-PUB.md` l. 979 (17 traces). Spec `specs/RA-028.md` §3. -/
def tracesN1 : Finset ℕ := {3, 4, 5, 8, 9, 11, 12, 13, 15, 17, 19, 20, 21, 24, 27, 28, 29}

/-- (3.35).
Defining locus: (3.35), `B1-PUB.md` l. 981 (11 traces). Spec `specs/RA-028.md` §3. -/
def tracesN2 : Finset ℕ := {6, 7, 10, 14, 16, 18, 22, 23, 25, 26, 30}

/-- RA-025 — the matrix attached to a form of discriminant t² − 4 has determinant 1, trace t
and fixed-point form q, and is the only integer matrix of trace t with fixed-point form q.
Locus: §3.1, (3.3), `B1-PUB.md` l. 743–749 (the class correspondence carried by Theorem 3.6,
l. 856–861). PDF `e08954fc`. Spec `specs/RA-025.md` §5. -/
theorem ra_025_attach (t : ℤ) (q : BinForm) (hq : q.disc = t ^ 2 - 4) :
    (attach t q).det = 1 ∧ (attach t q).trace = t ∧ fixedForm (attach t q) = q ∧
      ∀ M : Matrix (Fin 2) (Fin 2) ℤ, M.trace = t → fixedForm M = q → M = attach t q := by
  sorry

/-- RA-025 — the fixed-point form transports under conjugation: the fixed-point form of
g⁻¹ M g is (fixed-point form of M) ∘ g. Locus: §3.1, (3.3), `B1-PUB.md` l. 743–749 (the
correspondence of conjugacy classes and form classes). PDF `e08954fc`.
Spec `specs/RA-025.md` §5. -/
theorem ra_025_transport (M : Matrix (Fin 2) (Fin 2) ℤ) (g : SL(2, ℤ)) :
    fixedForm (((g⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) * M * (g : Matrix (Fin 2) (Fin 2) ℤ))
      = (fixedForm M).comp g := by
  sorry

/-- RA-025 — discriminant, content and descent are constant on proper classes.
Locus: §3.1, (3.3), `B1-PUB.md` l. 743–749 ("the content of a class is the gcd of the
coefficients of any of its forms"); Theorem 3.6, l. 856–858. PDF `e08954fc`.
Spec `specs/RA-025.md` §5. -/
theorem ra_025_class_invariant (p : ℕ) (t : ℤ) (q : BinForm) (hq : q.disc = t ^ 2 - 4)
    (g : SL(2, ℤ)) :
    (q.comp g).disc = q.disc ∧ (q.comp g).content = q.content ∧
      (Descends p t (q.comp g) ↔ Descends p t q) := by
  sorry

/-- RA-025 — Theorem 3.6(a) (necessity): if a class of discriminant t² − 4 descends from
Γ0(p)⁺, then n divides its content. Locus: §3.3, Theorem 3.6(a), (3.20)–(3.22),
`B1-PUB.md` l. 856–884 (statement l. 856–861, proof l. 870–884). PDF `e08954fc`, page 23.
Spec `specs/RA-025.md` §5. -/
theorem ra_025_necessity (t p n : ℕ) (ht : 3 ≤ t) (hp : Squarefree p) (hn : 1 ≤ n)
    (htpn : t + 2 = p * n ^ 2) (q : BinForm) (hq : q.disc = (t : ℤ) ^ 2 - 4)
    (hd : Descends p t q) : n ∣ q.content := by
  sorry

/-- RA-026 — Theorem 3.6(b) (sufficiency): if n divides the content of a class of
discriminant t² − 4, the class descends from Γ0(p)⁺. Locus: §3.3, Theorem 3.6(b),
(3.23)–(3.32), `B1-PUB.md` l. 856–858, l. 863–864 (statement) and l. 886–958 (proof, served
lines carrying CA-03). PDF `e08954fc`, pages 23–24. Spec `specs/RA-026.md` §5. -/
theorem ra_026_sufficiency (t p n : ℕ) (ht : 3 ≤ t) (hp : Squarefree p) (hn : 1 ≤ n)
    (htpn : t + 2 = p * n ^ 2) (q : BinForm) (hq : q.disc = (t : ℤ) ^ 2 - 4)
    (hc : n ∣ q.content) : Descends p t q := by
  sorry

/-- RA-028 — Remark 3.8's presupposition: every t with 3 ≤ t ≤ 30 has a (3.4) factorisation
t + 2 = p n². Locus: §3.3, Remark 3.8, `B1-PUB.md` l. 977–982; (3.4), l. 753.
PDF `e08954fc`, page 25. Spec `specs/RA-028.md` §5. -/
theorem ra_028_level (t : ℕ) (ht : 3 ≤ t) (ht' : t ≤ 30) :
    ∃ p n : ℕ, Squarefree p ∧ 1 ≤ n ∧ t + 2 = p * n ^ 2 := by
  sorry

/-- RA-028 — Remark 3.8's "namely": n = 1 exactly at (3.34), n ≥ 2 exactly at (3.35).
Locus: §3.3, Remark 3.8, (3.34)–(3.35), `B1-PUB.md` l. 977–982. PDF `e08954fc`, page 25.
Spec `specs/RA-028.md` §5. -/
theorem ra_028_lists (t p n : ℕ) (ht : 3 ≤ t) (ht' : t ≤ 30) (hp : Squarefree p) (hn : 1 ≤ n)
    (htpn : t + 2 = p * n ^ 2) :
    (n = 1 ↔ t ∈ tracesN1) ∧ (2 ≤ n ↔ t ∈ tracesN2) := by
  sorry

/-- RA-028 — Remark 3.8: every class descends exactly at the traces (3.34).
Locus: §3.3, Remark 3.8, (3.34), `B1-PUB.md` l. 977–979. PDF `e08954fc`, page 25.
Spec `specs/RA-028.md` §5. -/
theorem ra_028_all_descend (t p n : ℕ) (ht : 3 ≤ t) (ht' : t ≤ 30) (hp : Squarefree p)
    (hn : 1 ≤ n) (htpn : t + 2 = p * n ^ 2) :
    (∀ q : BinForm, q.disc = (t : ℤ) ^ 2 - 4 → Descends p t q) ↔ t ∈ tracesN1 := by
  sorry

/-- RA-028 — Remark 3.8: some class fails to descend exactly at the traces (3.35).
Locus: §3.3, Remark 3.8, (3.35), `B1-PUB.md` l. 980–981. PDF `e08954fc`, page 25.
Spec `specs/RA-028.md` §5. -/
theorem ra_028_some_fails (t p n : ℕ) (ht : 3 ≤ t) (ht' : t ≤ 30) (hp : Squarefree p)
    (hn : 1 ≤ n) (htpn : t + 2 = p * n ^ 2) :
    (∃ q : BinForm, q.disc = (t : ℤ) ^ 2 - 4 ∧ ¬ Descends p t q) ↔ t ∈ tracesN2 := by
  sorry

/-- RA-028 — Remark 3.8: no trace in the range fails to have a descending class.
Locus: §3.3, Remark 3.8, `B1-PUB.md` l. 982. PDF `e08954fc`, page 25.
Spec `specs/RA-028.md` §5. -/
theorem ra_028_some_descends (t p n : ℕ) (ht : 3 ≤ t) (ht' : t ≤ 30) (hp : Squarefree p)
    (hn : 1 ≤ n) (htpn : t + 2 = p * n ^ 2) :
    ∃ q : BinForm, q.disc = (t : ℤ) ^ 2 - 4 ∧ Descends p t q := by
  sorry

end RootAtlas.Descent
