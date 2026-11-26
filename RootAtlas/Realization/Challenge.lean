import Mathlib

/-!
# Unit RA-Realization (`RootAtlas/Realization`) — statements

Statements of the legs L:RA-087a, L:RA-090, L:RA-091a, L:RA-091b, L:RA-092 and L:RA-093 of the
paper *The Root Atlas of the Modular Neighborhood* (§8.2, §8.5 and §8.6): Theorem 8.1 with
(8.5), Proposition 8.8 with (8.24)–(8.25) and Remark 8.9, Theorem 8.10 with (8.26)–(8.27),
Corollary 8.11, and Theorem 8.12 with (8.28)–(8.29). Served source `B1-PUB.md`, sha256 prefix
`4467dd95`; served PDF sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (prefix `e08954fc`). The
statement of each theorem is its spec's §5 text (`specs/RA-<id>.md`, signed `V1-GREEN`); every
proof here is `sorry`. The proofs live in `RootAtlas/Realization/Solution.lean`.

Conventions across the unit (the specs' readings, kept exactly):
* PSL(2, ℤ) is read as the image of SL(2, ℤ) in SL(2, ℝ),
  `(Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom ℝ)).range`; traces are taken in ℝ.
* Traces are understood up to sign (§8.1, l. 2618): a value `t` is realized by `g` when
  `tr g = t ∨ tr g = -t`. The subgroups of SL(2, ℝ) used contain or are read with `-1`, so this
  is the PSL(2, ℝ) reading.
* A discrete subgroup of PSL(2, ℝ) is read through the two-sheeted covering as a subgroup `H` of
  `Matrix.SpecialLinearGroup (Fin 2) ℝ` with `DiscreteTopology H` in the subspace topology of
  SL(2, ℝ) (the entrywise topology of `Matrix (Fin 2) (Fin 2) ℝ`).
* The Hecke objects of L:RA-091b (λ_q, S, T, G(q), U = TS) are the five definitions below; the
  other five legs use none of them.
-/

namespace RootAtlas.Realization

/-! ## L:RA-087a — Theorem 8.1 (every integer is a trace) -/

/-- RA-087a — Thm 8.1 (8.5): Θ(PSL(2,ℤ)) = ℤ up to sign. PSL(2,ℤ) is read as the image of
SL(2,ℤ) in SL(2,ℝ); a value t is realized when some g has trace t or −t.

L:RA-087a · §8.2, Theorem 8.1, (8.5)–(8.6) · `B1-PUB.md` l. 2647–2679 (statement
l. 2649–2654) · served pdf p. 64, sha256 prefix `e08954fc`. -/
theorem ra_087a_trace_set :
    {t : ℝ | ∃ g ∈ (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom ℝ)).range,
        Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = t ∨
          Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -t} =
      Set.range (Int.cast : ℤ → ℝ) := by
  sorry

/-- RA-087a — Thm 8.1, the elliptic part: the realized values with |t| < 2 are 0, 1, −1.

L:RA-087a · §8.2, Theorem 8.1 · `B1-PUB.md` l. 2647–2679 (statement l. 2649–2654) · served pdf
p. 64, sha256 prefix `e08954fc`. -/
theorem ra_087a_elliptic :
    {t : ℝ | |t| < 2 ∧
        ∃ g ∈ (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom ℝ)).range,
          Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = t ∨
            Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -t} =
      {0, 1, -1} := by
  sorry

/-- RA-087a — Thm 8.1, the parabolic value: ±2 is realized by T = [[1, 1], [0, 1]], (3.5).

L:RA-087a · §8.2, Theorem 8.1; T at (3.5) · `B1-PUB.md` l. 2647–2679 (statement
l. 2649–2654; (3.5) l. 756) · served pdf p. 64, sha256 prefix `e08954fc`. -/
theorem ra_087a_parabolic :
    ∃ g : Matrix.SpecialLinearGroup (Fin 2) ℤ,
      (g : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 1; 0, 1] ∧
        Matrix.trace (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ) g :
          Matrix (Fin 2) (Fin 2) ℝ) = 2 := by
  sorry

/-- RA-087a — Thm 8.1, the hyperbolic part: the realized values t > 2 are the integers t ≥ 3.

L:RA-087a · §8.2, Theorem 8.1 · `B1-PUB.md` l. 2647–2679 (statement l. 2649–2654) · served pdf
p. 64, sha256 prefix `e08954fc`. -/
theorem ra_087a_hyperbolic :
    {t : ℝ | 2 < t ∧
        ∃ g ∈ (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom ℝ)).range,
          Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = t ∨
            Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -t} =
      {t : ℝ | ∃ n : ℤ, 3 ≤ n ∧ t = n} := by
  sorry

/-! ## L:RA-090 — Proposition 8.8 (the two layers) and Remark 8.9 (the approach is empty) -/

/-- RA-090 — Prop 8.8(a): the surd, the rotation angle and the translation length vary
continuously over their parts of the ambient trace interval (8.3).

L:RA-090 · §8.5, Proposition 8.8 (a) · `B1-PUB.md` l. 2854–2892 (statement l. 2859–2876) ·
served pdf p. 68, sha256 prefix `e08954fc`. -/
theorem ra_090_continuous :
    ContinuousOn (fun t : ℝ => Real.sqrt |t ^ 2 - 4|) (Set.Ici (-2)) ∧
    ContinuousOn (fun t : ℝ => 2 * Real.arccos (t / 2)) (Set.Ioo (-2) 2) ∧
    ContinuousOn (fun t : ℝ => 2 * Real.arcosh (t / 2)) (Set.Ioi 2) := by
  sorry

/-- RA-090 — Prop 8.8(a), (8.24) and the seam: with δ = 2 − t, √((2 − t)(2 + t)) =
2√δ (1 + O(δ)) as δ → 0⁺; the surd and the angle both tend to 0 as t → 2⁻, and the ratio of
the angle to the surd tends to 1.

L:RA-090 · §8.5, Proposition 8.8 (a), (8.24) · `B1-PUB.md` l. 2854–2892 (statement
l. 2859–2876) · served pdf p. 68, sha256 prefix `e08954fc`. -/
theorem ra_090_seam :
    Asymptotics.IsBigO (nhdsWithin 0 (Set.Ioi 0))
      (fun δ : ℝ => Real.sqrt ((2 - (2 - δ)) * (2 + (2 - δ))) / (2 * Real.sqrt δ) - 1)
      (fun δ : ℝ => δ) ∧
    Filter.Tendsto (fun t : ℝ => Real.sqrt |t ^ 2 - 4|) (nhdsWithin 2 (Set.Iio 2)) (nhds 0) ∧
    Filter.Tendsto (fun t : ℝ => 2 * Real.arccos (t / 2)) (nhdsWithin 2 (Set.Iio 2))
      (nhds 0) ∧
    Filter.Tendsto (fun t : ℝ => 2 * Real.arccos (t / 2) / Real.sqrt |t ^ 2 - 4|)
      (nhdsWithin 2 (Set.Iio 2)) (nhds 1) := by
  sorry

/-- RA-090 — Prop 8.8(a), the four printed ratios of the angle to the surd at t = 2 − δ, read
as rounded to nine decimals: |value − printed| ≤ 5·10⁻¹⁰.

L:RA-090 · §8.5, Proposition 8.8 (a) · `B1-PUB.md` l. 2854–2892 (statement l. 2859–2876) ·
served pdf p. 68, sha256 prefix `e08954fc`. -/
theorem ra_090_ratio_values :
    ∀ p ∈ ([((1 : ℝ) / 10, (1.017007305 : ℝ)), (1 / 10 ^ 2, 1.001670007),
        (1 / 10 ^ 4, 1.000016667), (1 / 10 ^ 6, 1.000000167)] : List (ℝ × ℝ)),
      |2 * Real.arccos ((2 - p.1) / 2) / Real.sqrt (abs ((2 - p.1) ^ 2 - 4)) - p.2| ≤
        5 / 10 ^ 10 := by
  sorry

/-- RA-090 — Prop 8.8(b), (8.25): on the elliptic trace line |t| < 2, some element of
PSL(2,ℤ) has trace t (up to sign) exactly when t ∈ {0, ±1}.

L:RA-090 · §8.5, Proposition 8.8 (b), (8.25) · `B1-PUB.md` l. 2854–2892 (statement
l. 2859–2876) · served pdf p. 69, sha256 prefix `e08954fc`. -/
theorem ra_090_indicator (t : ℝ) (ht : |t| < 2) :
    (∃ g ∈ (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom ℝ)).range,
        Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = t ∨
          Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -t) ↔
      t ∈ ({0, 1, -1} : Set ℝ) := by
  sorry

/-- RA-090 — Prop 8.8(b): at the five probed values no element of PSL(2,ℤ) has that trace
(up to sign).

L:RA-090 · §8.5, Proposition 8.8 (b) · `B1-PUB.md` l. 2854–2892 (statement l. 2859–2876) ·
served pdf p. 69, sha256 prefix `e08954fc`. -/
theorem ra_090_probes :
    ∀ t ∈ ({0.5, 1.5, Real.sqrt 2, Real.sqrt 3, 1.99} : Set ℝ),
      ∀ g ∈ (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom ℝ)).range,
        Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) ≠ t ∧
          Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) ≠ -t := by
  sorry

/-- RA-090 — Rem 8.9: no trace of PSL(2,ℤ) in (2, 3) (up to sign); every hyperbolic length
2 arcosh(|t|/2), (5.1), is at least 2 arcosh(3/2); the trace-3 class realizes it; and
2 arcosh(3/2) = 1.924847300… (truncated reading).

L:RA-090 · §8.5, Remark 8.9; (5.1) · `B1-PUB.md` l. 2854–2892 (Remark 8.9 l. 2888–2892;
(5.1) l. 1399) · served pdf p. 69, sha256 prefix `e08954fc`. -/
theorem ra_090_length_gap :
    (∀ g ∈ (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom ℝ)).range,
        ¬ (2 < |Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ)| ∧
          |Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ)| < 3)) ∧
    (∀ g ∈ (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom ℝ)).range,
        2 < |Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ)| →
          2 * Real.arcosh (3 / 2) ≤
            2 * Real.arcosh (|Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ)| / 2)) ∧
    (∃ g ∈ (Matrix.SpecialLinearGroup.map (n := Fin 2) (Int.castRingHom ℝ)).range,
        Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = 3) ∧
    (1.924847300 : ℝ) ≤ 2 * Real.arcosh (3 / 2) ∧ 2 * Real.arcosh (3 / 2) < 1.924847301 := by
  sorry

/-! ## L:RA-091a — Theorem 8.10 (the elliptic criterion), the equivalence -/

/-- RA-091a — Thm 8.10 (8.26), with m ≥ 1 (RC-11): for |t| < 2, t is the trace (up to sign)
of an element of some discrete subgroup of SL(2,ℝ) iff t = 2 cos(kπ/m), k m : ℤ, m ≥ 1.

L:RA-091a · §8.6, Theorem 8.10, (8.26) · `B1-PUB.md` l. 2894–2922 (the equivalence
l. 2901–2903) · served pdf p. 69, sha256 prefix `e08954fc` · count held: RC-11. -/
theorem ra_091a_elliptic_criterion (t : ℝ) (ht : |t| < 2) :
    (∃ H : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℝ), DiscreteTopology H ∧
        ∃ g ∈ H, Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = t ∨
          Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -t) ↔
      ∃ k m : ℤ, 1 ≤ m ∧ t = 2 * Real.cos (k * Real.pi / m) := by
  sorry

/-! ## L:RA-091b — Theorem 8.10, the *Moreover* sentence (the Hecke family) -/

/-- λ_q = 2 cos(π/q): (1.1) l. 32, (5.2) l. 1415.

Defining locus: `B1-PUB.md` (1.1) l. 32 and (5.2) l. 1415 · served pdf sha256 prefix
`e08954fc`. -/
noncomputable def heckeLambda (q : ℕ) : ℝ := 2 * Real.cos (Real.pi / q)

/-- S = [[0, −1], [1, 0]], the matrix of z ↦ −1/z: (5.2) l. 1413, (7.1) l. 2206.

Defining locus: `B1-PUB.md` (5.2) l. 1413, (7.1) l. 2206, §1 l. 29 · served pdf sha256
prefix `e08954fc`. -/
noncomputable def heckeS : Matrix.SpecialLinearGroup (Fin 2) ℝ :=
  ⟨!![0, -1; 1, 0], by simp [Matrix.det_fin_two_of]⟩

/-- T = [[1, λ_q], [0, 1]], the matrix of z ↦ z + λ_q: (5.2) l. 1414.

Defining locus: `B1-PUB.md` (5.2) l. 1414, §1 l. 30 · served pdf sha256 prefix `e08954fc`. -/
noncomputable def heckeT (q : ℕ) : Matrix.SpecialLinearGroup (Fin 2) ℝ :=
  ⟨!![1, heckeLambda q; 0, 1], by simp [Matrix.det_fin_two_of]⟩

/-- G(q) = ⟨S, T⟩: (5.2) l. 1411, §1 l. 29–30. In SL(2,ℝ) it is the full preimage of the
paper's G(q) ⊂ PSL(2,ℝ) (it contains S² = −1).

Defining locus: `B1-PUB.md` (5.2) l. 1411, §1 l. 29–30 · served pdf sha256 prefix
`e08954fc`. -/
noncomputable def heckeGroup (q : ℕ) : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℝ) :=
  Subgroup.closure {heckeS, heckeT q}

/-- U = R = TS, the elliptic generator of G(q), of order q: (5.16) l. 1541, Cor 4.10 l. 1349.

Defining locus: `B1-PUB.md` (5.16) l. 1540–1541, Cor 4.10 l. 1349, Thm 8.10 l. 2905–2906 ·
served pdf sha256 prefix `e08954fc`. -/
noncomputable def heckeU (q : ℕ) : Matrix.SpecialLinearGroup (Fin 2) ℝ := heckeT q * heckeS

/-- RA-091b — Thm 8.10 "Moreover", (8.27): for m ≥ 3 and 1 ≤ k < m, U^k lies in G(m) and has
trace 2 cos(kπ/m).

L:RA-091b · §8.6, Theorem 8.10 (Moreover), (8.27) · `B1-PUB.md` l. 2894–2922 (Moreover
l. 2904–2906; (8.27) l. 2918) · served pdf p. 69, sha256 prefix `e08954fc`. -/
theorem ra_091b_powers (m : ℕ) (hm : 3 ≤ m) (k : ℕ) (hk : 1 ≤ k) (hkm : k < m) :
    heckeU m ^ k ∈ heckeGroup m ∧
      Matrix.trace ((heckeU m ^ k : Matrix.SpecialLinearGroup (Fin 2) ℝ) :
        Matrix (Fin 2) (Fin 2) ℝ) = 2 * Real.cos (k * Real.pi / m) := by
  sorry

/-- RA-091b — U is the elliptic generator of order m, (5.16): U^m = −1 and U^k ≠ ±1 for
1 ≤ k < m (order m in PSL(2,ℝ)).

L:RA-091b · §8.6, Theorem 8.10 (Moreover); (5.16) · `B1-PUB.md` l. 2894–2922 (Moreover
l. 2904–2906; (5.16) l. 1540–1541) · served pdf p. 69, sha256 prefix `e08954fc`. -/
theorem ra_091b_U_order (m : ℕ) (hm : 3 ≤ m) :
    ((heckeU m ^ m : Matrix.SpecialLinearGroup (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) = -1 ∧
      ∀ k : ℕ, 1 ≤ k → k < m →
        ((heckeU m ^ k : Matrix.SpecialLinearGroup (Fin 2) ℝ) : Matrix (Fin 2) (Fin 2) ℝ) ≠ 1 ∧
          ((heckeU m ^ k : Matrix.SpecialLinearGroup (Fin 2) ℝ) :
            Matrix (Fin 2) (Fin 2) ℝ) ≠ -1 := by
  sorry

/-- RA-091b — Thm 8.10 "Moreover", last clause: the one value 2 cos(π/2) = 0 of m = 2 is the
trace of S, and S lies in every G(q).

L:RA-091b · §8.6, Theorem 8.10 (Moreover) · `B1-PUB.md` l. 2894–2922 (Moreover
l. 2904–2906) · served pdf p. 69, sha256 prefix `e08954fc`. -/
theorem ra_091b_S (q : ℕ) (hq : 3 ≤ q) :
    heckeS ∈ heckeGroup q ∧
      Matrix.trace (heckeS : Matrix (Fin 2) (Fin 2) ℝ) = 2 * Real.cos (1 * Real.pi / 2) := by
  sorry

/-- RA-091b — Thm 8.10 "Moreover", head clause: every value t, |t| < 2, of the form (8.26)
(m ≥ 1, RC-11) is realized (up to sign) inside some Hecke group G(q), q ≥ 3.

L:RA-091b · §8.6, Theorem 8.10 (Moreover), (8.26) · `B1-PUB.md` l. 2894–2922 (Moreover
l. 2904–2906) · served pdf p. 69, sha256 prefix `e08954fc`. -/
theorem ra_091b_family (t : ℝ) (ht : |t| < 2)
    (h : ∃ k m : ℤ, 1 ≤ m ∧ t = 2 * Real.cos (k * Real.pi / m)) :
    ∃ q : ℕ, 3 ≤ q ∧ ∃ g ∈ heckeGroup q,
      Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = t ∨
        Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -t := by
  sorry

/-! ## L:RA-092 — Corollary 8.11 (the elliptic interval is almost entirely unrealized) -/

/-- RA-092 — Cor 8.11, first sentence: all but countably many points of (−2, 2) are
universally unrealized — the points of (−2, 2) realized (up to sign) in some discrete
subgroup of SL(2,ℝ) form a countable set.

L:RA-092 · §8.6, Corollary 8.11 · `B1-PUB.md` l. 2924–2935 (statement l. 2924–2927; the
coinage l. 2897–2899) · served pdf p. 70, sha256 prefix `e08954fc`. -/
theorem ra_092_cocountable :
    (Set.Ioo (-2 : ℝ) 2 ∩
      {t : ℝ | ∃ H : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℝ), DiscreteTopology H ∧
        ∃ g ∈ H, Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = t ∨
          Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -t}).Countable := by
  sorry

/-- RA-092 — Cor 8.11, second sentence: a rational t with |t| < 2 other than 0, ±1 is
universally unrealized.

L:RA-092 · §8.6, Corollary 8.11 · `B1-PUB.md` l. 2924–2935 (statement l. 2924–2927) · served
pdf p. 70, sha256 prefix `e08954fc`. -/
theorem ra_092_rational (r : ℚ) (hr : |(r : ℝ)| < 2) (h0 : r ≠ 0) (h1 : r ≠ 1)
    (h2 : r ≠ -1) :
    ¬ ∃ H : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℝ), DiscreteTopology H ∧
        ∃ g ∈ H, Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = r ∨
          Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -r := by
  sorry

/-- RA-092 — Cor 8.11, the reason it cites [11]: the rational values of 2 cos(rπ), r ∈ ℚ,
are exactly 0, ±1, ±2.

L:RA-092 · §8.6, Corollary 8.11 · `B1-PUB.md` l. 2924–2935 (statement l. 2924–2927) · served
pdf p. 70, sha256 prefix `e08954fc`. -/
theorem ra_092_niven_values :
    {x : ℚ | ∃ r : ℚ, 2 * Real.cos (r * Real.pi) = x} = {0, 1, -1, 2, -2} := by
  sorry

/-! ## L:RA-093 — Theorem 8.12 (no hyperbolic trace is universally unrealized) -/

/-- RA-093 — Thm 8.12: for every real t > 2 some discrete subgroup of SL(2,ℝ) contains an
element of trace t (up to sign).

L:RA-093 · §8.6, Theorem 8.12 · `B1-PUB.md` l. 2937–2963 (statement l. 2940–2941) · served
pdf p. 70, sha256 prefix `e08954fc`. -/
theorem ra_093_hyperbolic (t : ℝ) (ht : 2 < t) :
    ∃ H : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℝ), DiscreteTopology H ∧
      ∃ g ∈ H, Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = t ∨
        Matrix.trace (g : Matrix (Fin 2) (Fin 2) ℝ) = -t := by
  sorry

/-- RA-093 — Thm 8.12, the printed witness (8.28) and Step 2: for any hyperbolic A the
translation length 2 arcosh(|tr A|/2) is positive and the cyclic group ⟨A⟩ is discrete.

L:RA-093 · §8.6, Theorem 8.12, (8.28)–(8.29) · `B1-PUB.md` l. 2937–2963 (Steps 1–2
l. 2945–2956) · served pdf p. 70, sha256 prefix `e08954fc`. -/
theorem ra_093_witness (A : Matrix.SpecialLinearGroup (Fin 2) ℝ)
    (hA : 2 < |Matrix.trace (A : Matrix (Fin 2) (Fin 2) ℝ)|) :
    0 < 2 * Real.arcosh (|Matrix.trace (A : Matrix (Fin 2) (Fin 2) ℝ)| / 2) ∧
      DiscreteTopology (Subgroup.zpowers A) := by
  sorry

end RootAtlas.Realization
