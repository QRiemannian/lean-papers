# V1 — spec fidelity, unit RootAtlas.Generation (RA-015b, RA-039a, RA-039b, RA-039e1, RA-042b)

edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 2026-11-23T15:01:33Z (B1-PUB.md); served pdf e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f matches (same clock)

Seat: V₁, fresh context, Opus, leaf. Brief `units/Generation/SEAT-V1.md` (sha256 `10e0b3b5acb7b46f…`, checked at seat start).
Begun 2026-11-23T15:01Z; body written 2026-11-23T15:05:57Z. The paper was read first at every locus (l. 25–52, 276–284,
590–612, 722–776, 1160–1275, 1322–1366, 1404–1418, 1480–1484, 1531–1545, 1652–1700, 1928–1940), then the specs.
No Lean compiled; no git; no web. Exact checks: `units/Generation/scratch/V1/check.py` → `check.out` (sympy 1.14.0).

## Per-spec verdicts

| spec | theorem | verdict | smallest level | parse check |
|---|---|---|---|---|
| RA-015b | `ra_015b_g4_eq` | V1-GREEN (route note: accurate in conclusion, locus list incomplete — below) | not quantified over the level (p = 2 fixed) | 0 Lean line(s) over 100 code points |
| RA-039a | `ra_039a_not_hecke` | V1-GREEN | 5 — holds; 6 — holds | 0 Lean line(s) over 100 code points |
| RA-039b | `ra_039b_level_one` | V1-GREEN | 1 — holds (literal) | 0 Lean line(s) over 100 code points |
| RA-039b | `ra_039b_level_two` | V1-GREEN | (fixed level 2) | (same file) |
| RA-039b | `ra_039b_level_three` | V1-GREEN | (fixed level 3) | (same file) |
| RA-039e1 | `ra_039e1_order_five` | V1-GREEN | not quantified over the level (p = 5 fixed) | 0 Lean line(s) over 100 code points |
| RA-042b | `ra_042b_first_rung` | V1-GREEN | 1 — holds | 0 Lean line(s) over 100 code points |

Splits: none made; **V1-SPLIT-OK** on every leg — RA-039b's three levels sit as three theorems in one spec, RA-042b's
three levels as one conjunction; no clause needs its own leg.

## Drifts

None.

## CCs

None added. The literal "=" of (4.8) and of Prop 2.8 is not a CC (below). RC-02 (the printed "w₁ = id", l. 773,
l. 1169, l. 1250) touches proofs only here: every statement uses w₁ = S from (1.2)/(3.1) (`check.out`: "w_1 == S:
True | w_1 == id: False"). RC-20…RC-22: no statement in the five specs reads "disjoint" cosets (`/usr/bin/grep -n -i
disjoint` over the five specs: 2 hits, both in RA-039b, both disclaimers — l. 86 and l. 212).

## The reading at l. 1234 / l. 1935 — CONFIRMED

- l. 1233–1234: "A genus-0 group with two cone points and one cusp is a triangle group, and its signature determines
  it up to conjugacy." The next block (Thm 4.5) proves (4.8) at p = 2, 3 by "the classification of genus-0
  two-cone-one-cusp groups" (l. 1249–1250), so its "=" is identification up to conjugacy.
- l. 1935: "do not assume the isomorphism Γ0(2)⁺ ≅ G(4) of §5" — the page's own word for the relation is an
  isomorphism, not set equality.
- **A third page witness the specs do not cite:** l. 1694–1696, after Prop 5.8's (5.29): "its signature determines
  it up to conjugacy; (5.29) therefore *derives* the identification Γ0(2)⁺ ≅ G(4)". Same reading, stated a third time.
- The literal reading is false: T = [[1, 1], [0, 1]] ∈ Γ0(2) ⊂ Γ0(2)⁺, while G(4) ⊆ Type I ∪ Type II at √2 (signed,
  `EvenStages/Solution.lean:218`, `es_mem_types`) and T has neither shape (its (0,1) entry 1 ≠ b√2 and its (0,0)
  entry 1 ≠ a√2 for integers a, b). Not a CC: the page does not say it.
- **Direction of the conjugation, by my own computation (`check.out`):** `MulAut.conj D h = D * h * D⁻¹`
  (`Mathlib/Algebra/Group/End.lean:723–735`, read). With D_p = diag(p^{1/4}, p^{−1/4}): D_p T D_p⁻¹ = T_{√p} and
  D_p w_p D_p⁻¹ = S, exactly, at p = 1, 2, 3; λ₃ = 1, λ₄ = √2, λ₆ = √3. So `(gamma0Plus p).map (MulAut.conj D_p)` is
  D_p Γ0(p)⁺ D_p⁻¹, whose generators go to S and T_{λ_q} — the right direction (the opposite, D⁻¹TD at p = 2, is
  [[1, √2/2], [0, 1]], not a Hecke translation). Also D_p L_p D_p⁻¹ = S T_{λ_q}⁻¹ S⁻¹ with L_p = [[1, 0], [p, 1]]
  (the proof's ⊆ step; a pointer only).
- **At p = 1 the equality is literal**: w₁ = S, D₁ = 1, and `ra_039b_level_one` is set equality — CONFIRMED.
- **The exhibited form:** naming D_p makes the statement formally stronger than "∃ conjugating element", by exactly a
  matrix fact (D_p's action on the generators) that the page's identification carries through (3.5)/(5.2); it is the
  form the unit's reading requires, and asserts nothing about the groups beyond the conjugacy. **Leaving the Type
  models out loses nothing the page states at these loci**: Thm 4.5, Prop 2.8 and Cor 4.10 never mention them (they
  are §8's (8.7)/(8.8)); they would only be proof helpers.

## Definitions table (each signed against the page, not against the neighbour)

| Lean name | page's object / defining locus | finding |
|---|---|---|
| `gamma0R p` | Γ0(p), (1.2) l. 36–41, §3.1 l. 726–727 | confirmed — mathlib `Gamma0 p` = {g ∈ SL(2, ℤ) : g₁₀ ≡ 0 mod p} (`CongruenceSubgroups.lean:79–90`, read), cast entrywise; both signs (−1 ∈ Γ0(p)); byte-identical to `Floors/Challenge.lean:46–47` |
| `wMat p` | w_p = (1/√p)[[0, −1], [p, 0]], (1.2) l. 40, (3.1) l. 729 | confirmed — det 1 at p = 1, 2, 3 (`check.out`); w₁ = S; byte-identical to Floors |
| `gamma0Plus p` | Γ0(p)⁺ = ⟨Γ0(p), w_p⟩, (1.2) l. 41, (3.2) l. 733 | confirmed — the generated subgroup, not the coset union; contains −1 (from Γ0(p), and w_p² = −1); byte-identical to Floors |
| `floorN p n` | Tⁿw_p, (3.5) l. 755–756; k-th rung l. 736–737 | confirmed — T·w_p = `floorN p 1` exactly at p = 1, 2, 3 (`check.out`); byte-identical to Floors |
| `heckeLambda q` | λ_q = 2cos(π/q), (1.1) l. 32, (5.2) l. 1415 | confirmed — used only at q = 3, 4, 5, 6 and under `3 ≤ q`; no statement reaches q < 3; byte-identical to `EvenStages/Challenge.lean:30` |
| `heckeS` | S, (5.2) l. 1413 | confirmed — byte-identical to `Axes/Challenge.lean:37–38` |
| `heckeT lam` | T_λ, (5.2) l. 1414 | confirmed — byte-identical to Axes |
| `heckeGroup lam` | G(q) = ⟨S, T⟩, (5.2) l. 1411–1412; (1.1) l. 28–29 | confirmed — the generated subgroup, not a Type model; contains S² = −1; byte-identical to Axes |
| `heckeR lam` | R = TS, (5.16) l. 1541, l. 1482 | confirmed — T_λ·S, the λ form of `EvenStages/Challenge.lean:46`; "of order q" is not built in |
| `IsHeckeParam lam` | the Hecke family q ≥ 3 ((1.1)) and q = ∞ (l. 1242–1243) | confirmed — exactly (∃ q ≥ 3, λ = λ_q) ∨ λ = 2; λ = 2 is written directly, not as `heckeLambda 0` |
| `diagSL x hx` | diag(x, x⁻¹), the conjugator of l. 1234 / l. 1935 / l. 1694–1696 | confirmed — the value depends on x only; `hx` is a proof of x ≠ 0, discharged by `positivity` at x = √√p > 0; it hides no case |

No definition builds in the generation of Γ0(2) or Γ0(3), the signatures of Theorem 4.4, or "every Type-shaped matrix
lies in G(q)". The trap: no statement assumes its hard step; none is true by a definitional accident (`heckeLambda 3 = 1`
holds through cos(π/3) = 1/2, its honest value).

## Per-leg notes

- **RA-039b.** Printed words (l. 1236–1238): "Let p ≥ 1 be squarefree. If √p < 2, that is if p ∈ {1,2,3}, then Γ0(p)⁺
  is a Hecke triangle group: Γ0(1)⁺ = G(3) = X(1), Γ0(2)⁺ = G(4), Γ0(3)⁺ = G(6)." The three theorems carry exactly the
  three identifications at the page's three levels: literal at p = 1 (G(3) = PSL(2, ℤ), l. 33–34), conjugacy by D_p at
  p = 2, 3. "X(1)" read as the group PSL(2, ℤ) (l. 33–34) — the surface is not stated, correctly declared.
- **RA-015b.** Prop 2.8's first clause only (l. 594); the same content as `ra_039b_level_two` in the proposition's
  order. The v-word paragraph at l. 609 is quoted as `[the v-word]` — the lane's rendering, not a drift; "[7]" (l. 595)
  attaches to the trace-set clause, as the spec says.
- **RA-039a.** Hypotheses from the printed words: `Squarefree p` and the level from "Let p ≥ 1 be squarefree" (l. 1236);
  `5 ≤ p` is "p ≥ 4" of "precisely when p < 4" (l. 1244) for squarefree p (4 is not squarefree — the two are
  equivalent under `Squarefree p`); "the first floor with √p > 2" is p = 5; "Γ0(6)⁺ … is not a Hecke group"
  (l. 1245–1246) is the instance p = 6 — carried. "Conjugate" is ∀ g ∈ SL(2, ℝ), i.e. PSL(2, ℝ) conjugacy (−1 central;
  both groups contain −1), the group the page works in. `IsHeckeParam` covers every Hecke group the page admits,
  non-arithmetic q included (the page's "precisely when" ranges over all of them) and the degenerate q = ∞. Not
  claimed and correctly declared: GL conjugacy, signatures, areas, Takeuchi. Smallest level 5 and the named p = 6:
  tr(T·w_p) = √5, √6 (`check.out`), irrational; |k√p| > 2 for k ≠ 0, so R's trace λ ∈ [1, 2] would force λ ∈ {1, 2}
  and an integral G(λ) — the statement holds at both.
- **RA-039e1.** Orders are PSL orders: `orderOf (QuotientGroup.mk g : PSL(2, ℝ))`, PSL = SL ⧸ center
  (`ProjectiveSpecialLinearGroup.lean:33`), center = scalars r with r² = 1 (`SpecialLinearGroup.lean:256`), i.e. {±1}.
  That is the page's "order 5". Checked: R = T_φS has R⁵ = −1 and Rᵏ ∉ {±1} for k = 1…4 (`check.out`), so order 5 in
  PSL (10 in SL — why the bare SL `orderOf` would be wrong); an order-5 element of PSL(2, ℝ) has trace ±(1 ± √5)/2
  (roots of t⁴ − 3t² + 1), none in ℤ ∪ √5·ℤ. "Torsion {2,2,2} against {2,5}" is read only as its element-order
  difference (an order-5 element exists in G(5); none in Γ0(5)⁺) — the reading the brief fixes. Observation, not a
  drift: the order-2 halves of the two sets (both groups realise order 2; Γ0(5)⁺ realises only order 2) are also
  element-order content of the printed sets; the spec's §6 declares them not carried, and the unit's NOT COVERED line
  covers the multiplicities.
- **RA-042b.** "The first rung" = (3.5)'s T·w_p at n = 1, the coset element of trace √p (l. 736–737) — the page's own
  representative (the coset holds other elements of trace √p; the page's "the" names (3.5)'s). "The elliptic
  generator" = R = TS of (5.16), the generator of order q — not S, which is also elliptic but of order 2; Prop 4.1 gives
  the first rung order q (4 at p = 2, 6 at p = 3, 3 at p = 1), which fixes R as the reading. Checked:
  D_p (T·w_p) D_p⁻¹ = T_{λ_q}S on the nose at p = 2, 3, and T·w₁ = T·S = [[1, −1], [1, 0]] = R at p = 1 with λ₃ = 1
  (`check.out`). The on-the-nose SL identity is not stronger in any way that matters: it holds exactly for these
  representatives and projects to the page's PSL statement. The ∃-membership of T·w_p in Γ0(p)⁺ is true (T ∈ Γ0(p),
  w_p a generator). The clause stands beside (4.8), not derived from it: with RA-039b it gives the page's sentence.

## Route notes

- RA-039a `route: other` — **accurate**: the print argues p = 5 by the signature (l. 1251) and the rest by Takeuchi
  (l. 1252); the lane argues by traces.
- RA-039b `route: other` — **accurate**: the print argues by "the classification of genus-0 two-cone-one-cusp groups"
  (l. 1249–1250) and, at p = 1, by (3.7)'s "w₁ = id" (RC-02); the lane by generation and the exhibited conjugacy.
- RA-015b `route: printed` with the note "no printed argument of its own … provable only by the generation route" —
  **accurate in its conclusion, incomplete in its loci.** Prop 2.8 carries no proof (only the l. 609 paragraph), and
  every printed argument for the identification goes through a signature plus the up-to-conjugacy classification, which
  has no declaration at the pin. But the spec names only §5's pointers to §4 (l. 1416–1417, l. 1535–1536) and §4's
  proof; it omits **Prop 5.8's last sentence (l. 1662–1664) and its proof's close (l. 1690–1696)**, which derive
  Γ0(2)⁺ ≅ G(4) a second time, via (5.29). Same route class, so the conclusion stands; the locus list should gain
  l. 1662–1664 and l. 1690–1696 (a note for M, not a verdict change).
  Grep behind it: `/usr/bin/grep -rn -c 'Gamma_0(2)^{+} = G(4)\|G(4) = \\Gamma_0(2)^{+}'
  Orchestrator/Papers/B1/` → root `Papers/B1/`, non-zero files: B1-PUB.md 6,
  B1-FULL.md 6, section-5.md 3, section-2.md 2, section-1.md 1, section-4.md 1 (19 hits); in B1-PUB.md the
  identification also appears as "≅ G(4)" at l. 1696 and l. 1935.
- RA-039e1 `route: printed` — accurate ((5.16) for G(5); Prop 4.3's p = 5 clause, l. 1201–1204, and Prop 5.8 Step 2,
  l. 1671–1677, for Γ0(5)⁺).
- RA-042b `route: printed` — accurate (the proof l. 1354–1355 reads the clause through the identification and
  λ_q = √p; the lane's identity is that matrix computation).

## Names (`tools/ledger_names.py`, run 2026-11-23T15:03:05Z, on the names the statements depend on)

All FOUND: `Squarefree`, `Subgroup.map`, `MulAut.conj`, `MulEquiv.toMonoidHom`, `Subgroup.closure`,
`CongruenceSubgroup.Gamma0`, `Matrix.SpecialLinearGroup.map`, `Int.castRingHom`, `Real.sqrt`, `Real.cos`, `Real.pi`,
`Matrix.ProjectiveSpecialLinearGroup`, `QuotientGroup.mk`, `orderOf`, `Matrix.det_fin_two_of`,
`Matrix.SpecialLinearGroup`. The unit summary's NOT FOUND list (`Subgroup.map_closure`, `Real.cos_lt_one`,
`Matrix.SpecialLinearGroup.center_eq`) are proof-plan names, none in a statement.

## NOT COVERED

The unit summary carries the sentence verbatim (`/usr/bin/grep -c -F` → 1): "the area, group-type and
torsion-multiplicity clause of Theorem 4.5, its sentence on Takeuchi's list and the signature of Gamma0(6)+ are NOT
COVERED". No spec quietly claims any of them: every mention of area, Takeuchi, group type, multiplicities or the
Γ0(6)⁺ signature in the five specs is a verbatim quote of the page, a source for `IsHeckeParam`'s q = ∞, or a "not"
line.

## Scan

Run 2026-11-23T15:07:14Z, the brief's scan line (SEAT-V1 l. 49; pattern not repeated here) over the six files, after
the `V1:` lines were appended:

```
RA-015b.md:0
RA-039a.md:0
RA-039b.md:0
RA-039e1.md:0
RA-042b.md:0
_V1-RA-Generation.md:0
grep exit 1
```

Parse check re-run at the same clock after the appends: every spec `0 Lean line(s) over 100 code points`.

## Files written

- `lean-papers/specs/_V1-RA-Generation.md` (this file)
- appended `V1:` lines: `lean-papers/specs/RA-015b.md`, `RA-039a.md`, `RA-039b.md` (three lines), `RA-039e1.md`, `RA-042b.md`
- scratch: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Generation/scratch/V1/check.py`, `check.out`
