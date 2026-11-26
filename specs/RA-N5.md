# RA-N5 — §7.3/§7.4, at G(5) the equivalence of Theorem 7.1 still holds

## 1. Header

- `row:` L:RA-N5
- `unit:` RootAtlas/Golden
- `paper:` *The Root Atlas of the Modular Neighborhood*
- `source_sha256:` 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 (`shasum -a 256` at 2026-11-23T12:01:07Z)
- `pdf_sha256:` e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f (same clock)
- `locus:` §7.4, l. 2490 ("At $G(5)$ the equivalence of Theorem 7.1 still holds class by class") and l. 2590–2591 ("On $G(5)$ the equivalence itself survives"); pdf pp. 60 and 62. Definition loci: Theorem 7.1 l. 2236–2247; threads l. 2210–2211; (7.4) l. 2227; reciprocal in G(5) l. 2531–2532.
- `grade:` A-local [G5, Ax, Thr]
- `route:` other
- `beyond:` false
- `count_held:` none
- `spec_clock:` 2026-11-23T12:26:30Z

## 2. Printed statement, verbatim

l. 2490–2491:

> At $G(5)$ the equivalence of Theorem 7.1 still holds class by class, and the shortest closed
> geodesic is not one of the classes it selects.

l. 2590–2591:

> inside the group, half-turns and all. On $G(5)$ the equivalence itself survives — reciprocity
> and threading still name the same classes — but the arithmetic partner changes: the unit-level

## 3. Formal reading

- **What is claimed.** l. 2490 says Theorem 7.1's equivalence holds at G(5) "class by class"; l. 2590–2591
  says "and threading still name the same classes". The first is the whole four-way
  equivalence read at G(5); the second is its (i) ⇔ (ii). The leg states the four-way equivalence (which
  contains the second), with the group G(5) in every place Theorem 7.1 has PSL(2,ℤ): the orbit is
  G(5) · i, the conjugators and the involution lie in G(5).
- **Definitions [Ax, Thr]:** `axis` — the geodesic joining the two real roots of (7.4) c z² + (d − a) z − b = 0,
  written as the point set c|z|² + (d − a) Re z − b = 0 in ℍ (the semicircle on the roots; a vertical line
  when c = 0, which the Reciprocity unit's form did not need over ℤ); `Threads` (i); `Reciprocal` (ii);
  `HasSymmRep` (iii); `InvertedOnAxis` (iv), the involution as j² = −1 (order 2 in PSL). The orbit point
  γ • i uses mathlib's action of `GL (Fin 2) ℝ` on ℍ.
- **"some — hence of every — representative"** (Thm 7.1 (i)) is the separate theorem `ra_n5_threads_class`,
  stated as the print states it — of a hyperbolic class of the group (l. 2236–2240): M ∈ G(5) with
  |tr M| > 2, conjugated by g ∈ G(5). Its hypotheses are membership and hyperbolicity only, both printed.
- **Sign convention.** The paper works in PSL(2,ℝ) and takes traces up to sign (§1.5, B1-PUB l. 280–283; (8.1) l. 2616–2618). The Lean lives in `GL (Fin 2) ℝ`, where `G5R` contains `−1 = S²`; [M] = [M⁻¹] is up to sign (`Reciprocal`), "inverted" in (iv) likewise; the axis is
  sign-free (axis(−M) = axis(M)); a symmetric matrix stays symmetric under −.
- **The trap.** "every element of order 2 is conjugate to S" (Thm 7.1's Step 3 at l. 2273–2274, needed
  at G(5) through G(5) ≅ ℤ/2 ∗ ℤ/5) is the argument and is not a hypothesis; the statement quantifies over
  every hyperbolic M ∈ G(5). **RC-07** (PLAUSIBLE) names this row: the printed claim carries no argument;
  the statement is not touched.

## 4. Target declarations

Classifier of record, `tools/ledger_names.py` on `.lake/packages/mathlib` (mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`), runs of 2026-11-23T12:10:50Z, 12:16:54Z and 12:25:49Z, output `Orchestrator/…/units/Golden/scratch/M/names.out`:

```
List.TFAE	FOUND List Mathlib/Data/List/TFAE.lean:29
UpperHalfPlane	FOUND _root_ Mathlib/Analysis/Complex/UpperHalfPlane/Basic.lean:25
UpperHalfPlane.I	FOUND UpperHalfPlane Mathlib/Analysis/Complex/UpperHalfPlane/Basic.lean:41
UpperHalfPlane.glAction	FOUND UpperHalfPlane Mathlib/Analysis/Complex/UpperHalfPlane/MoebiusAction.lean:183
UpperHalfPlane.coe_smul_of_det_pos	FOUND UpperHalfPlane Mathlib/Analysis/Complex/UpperHalfPlane/MoebiusAction.lean:193
UpperHalfPlane.re	FOUND UpperHalfPlane Mathlib/Analysis/Complex/UpperHalfPlane/Basic.lean:74
UpperHalfPlane.im	FOUND UpperHalfPlane Mathlib/Analysis/Complex/UpperHalfPlane/Basic.lean:70
Matrix.IsSymm	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Symmetric.lean:35
Subgroup.closure	FOUND Subgroup Mathlib/Algebra/Group/Subgroup/Lattice.lean:329
```

**CP pointer for L:** `G5.g5_u7_nf` G5/Group/Challenge.lean:39 (every element of G(5) is conjugate to ±I, ±S, ±Rᵃ or ±W w; only ±S has trace 0 — the torsion step).

## 5. Intended Lean statement

Two theorems: the four-way equivalence (`List.TFAE`) for a hyperbolic element of G(5); and threading as a
class property of a hyperbolic element of G(5), under conjugation by G(5).

```lean
/-- RA-N5 — B1-PUB l. 2490 and l. 2590–2591: at `G(5)` the equivalence of Theorem 7.1 holds class
by class — for a hyperbolic element of `G(5)`: (i) threads, (ii) reciprocal, (iii) a symmetric
representative, (iv) inverted by an involution with fixed point on its axis, are equivalent. -/
theorem ra_n5_equivalence (M : GL (Fin 2) ℝ) (hM : M ∈ G5R) (hyp : 2 < |(M : RMat).trace|) :
    List.TFAE [Threads M, Reciprocal M, HasSymmRep M, InvertedOnAxis M] := by
  sorry

/-- RA-N5 — Thm 7.1 (i) at `G(5)`, "some — hence of every — representative": for a hyperbolic
element of `G(5)`, threading is a property of its class in `G(5)`. -/
theorem ra_n5_threads_class (M g : GL (Fin 2) ℝ) (hM : M ∈ G5R) (hyp : 2 < |(M : RMat).trace|)
    (hg : g ∈ G5R) :
    Threads M ↔ Threads (g * M * g⁻¹) := by
  sorry
```

## 6. What the leg does not claim

- Not l. 2490–2491's second half, "geodesic is not one of the classes it selects"
  (Prop 7.10: the classes (2), (3) are not reciprocal — RA-081b, FreeProduct unit).
- Not l. 2591–2595's "but the arithmetic partner changes" (Prop 7.12, Theorem 7.13: other legs).

## 7. Status

SPEC-DRAFT 2026-11-23T12:26:30Z

V1: V1-DRIFT 2026-11-23T12:39:40Z — one theorem stronger than printed on a beyond:false leg. `ra_n5_equivalence` is faithful: the four clauses of Theorem 7.1 (l. 2236–2247) with G(5) in place of PSL(2,ℤ) (orbit G(5)·i, conjugators and involution in G(5), j² = −1 = order 2 in PSL), for every hyperbolic M ∈ G(5), no torsion hypothesis (the trap is clear); `axis` is the geodesic on the roots of (7.4) (checked: centre (a − d)/2c, radius² ((a + d)² − 4)/4c², the vertical line at c = 0). But `ra_n5_threads_class (M g : GL (Fin 2) ℝ) (hg : g ∈ G5R)` states threading's class invariance for EVERY invertible real M, where the print's "the axis of some — hence of every — representative" (Theorem 7.1 (i), l. 2239–2240) is said of a hyperbolic class [M] of the group. Back to M with the words: add `(hM : M ∈ G5R) (hyp : 2 < |(M : RMat).trace|)`. RC-07 read, statement untouched — agree. Header equals the block (O, N). Lean widths: 0 Lean line(s) over 100 code points.

SPEC-REPAIRED 2026-11-23T12:46:13Z — `ra_n5_threads_class` gains the printed hypotheses `(hM : M ∈ G5R) (hyp : 2 < |(M : RMat).trace|)` (a hyperbolic class of G(5), l. 2236–2240); `ra_n5_equivalence` unchanged; §3 and §5 prose follow — in answer to V1 12:39:40Z

V1: V1-GREEN 2026-11-23T12:51:23Z — (repeat 2, whole leg.) Printed: "At $G(5)$ the equivalence of Theorem 7.1 still holds class by class" (l. 2490) and "reciprocity and threading still name the same classes" (l. 2590–2591), Theorem 7.1 at l. 2236–2247. `ra_n5_equivalence` is Theorem 7.1's four clauses with G(5) in every place PSL(2,ℤ) stands — orbit G5R • i (threads, l. 2210–2211), conjugators in G5R ((ii), and "reciprocal in G(5)", l. 2531–2532), a symmetric conjugate ((iii)), an involution j ∈ G5R with j² = −1 (exactly order 2 in PSL for det 1) fixing a point of the axis ((iv)) — for every M ∈ G5R with 2 < |tr M|, no torsion hypothesis (the trap is clear). The repaired `ra_n5_threads_class` now carries exactly the printed hypotheses (a hyperbolic class of the group, l. 2236–2240: `hM`, `hyp`, `hg : g ∈ G5R`) and says "some — hence of every — representative" for the GL lift; the other lift −g M g⁻¹ is covered by the declared sign convention, axis(−M) = axis(M), which holds by the defining equation (checked symbolically). `axis` = the geodesic on the roots of (7.4) (c·(circle) − (spec equation) = 0, symbolic; conjugation-equivariant to 5e−48 on 200 samples). Sign convention: [M] = [M⁻¹] up to sign as l. 2223–2225 reads PSL — confirmed. Not false: Step 3 of Theorem 7.1 is group-independent and every involution of G(5) ≅ ℤ/2 ∗ ℤ/5 is conjugate to S, so RC-07 (no argument printed) is read and the statement stands — no V1-CC. Header equals the block (A-local, N, O); CP name only as L's pointer. Lean widths: 0 Lean line(s) over 100 code points

V2: V2-GREEN 2026-11-23T13:08:19Z — every theorem of the leg says what the served print says at its locus, no stronger, no weaker (beyond legs deliver the printed statement by name), with the ± the print allows; definitions signed with it; unit signed, statement_sha256 47de1cac…acfdf. Table: specs/_V2-RA-Golden.md
