# V2 — statement fidelity, unit RootAtlas.Floors (`RootAtlas/Floors/Challenge.lean`)

edition_read: source 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 2026-11-23T13:04:04Z
edition_read: pdf e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T13:04:04Z

Both digests equal the brief's. Seat: V₂, fresh context, a leaf; read in the order source passage → spec (§1–§3, §6; `V1:` lines filtered out by `grep -v '^V1:'`, `specs/_V1-RA-Floors.md` not opened) → theorem. `Solution.lean` not present, not opened. Verdict clock: 2026-11-23T13:11:02Z.

**Counts, by command** (`/usr/bin/grep -c` on `Challenge.lean`): `^theorem ` 24 · `^(noncomputable )?def ` 15 · `sorry` 25 (24 proofs + 1 in the module docstring). Every spec §5 theorem text is in `Challenge.lean` (whitespace-normalised substring test, `scratch/V2/spec_vs_challenge.out`: 24 of 24 `IN-CHALLENGE`).

**Scratch elaboration** (`scratch/V2/defs_check.lean`, `import Mathlib`, definitions copied byte-identical; `waitlean.sh` clear at 13:07:09Z, `lake env lean` exit 0 at 13:07:24Z, one linter warning, no error): `wMat 1 = !![0, -1; 1, 0]` and `wMat 1 ≠ 1` (w₁ = S, not id); `wMat 0 = 0`; `¬ Squarefree 0`, `Squarefree 1`; `Gamma0 1 = ⊤`; `n0 1 = 3`, `n0 2 = 2`; `floorN 1 n = !![n, -1; 1, 0]` (= TⁿS); `Real.arcosh x = log (x + √(x² − 1))` by `rfl`.

**Decimals** (`scratch/V2/decimals.py`, 60-digit `decimal`, `decimals.out`): 2 log(1 + √2) = 1.762747174039086…; 4 log(1 + √2) = 3.525494348078172…; 2 ln φ = 0.962423650119206…; 1 + √2 = 2.414213562373095…; 3 + 2√2 = 5.828427124746190… Every Lean interval pair is the printed digits' truncation interval [d, d + 10⁻ᵏ) and rounding interval [d − ½·10⁻ᵏ, d + ½·10⁻ᵏ) (§1.4, l. 253–256: "either an exact truncation … or its correct rounding"), k = 6 at (2.17) and k = 9 at (5.31), (6.2)–(6.5). Truncation and rounding both hold for every decimal except (6.3) 5.828427125…, where truncation fails and rounding holds — the disjunction is the print's own convention and makes the printed decimal true. Closed-form identities 2 arcosh 3 = 4 ln(1 + √2), 2 arcosh √2 = 2 ln(1 + √2), 2 arcosh(√5/2) = 2 ln φ: residual 0 at 60 digits.

## Per-theorem table

| # | theorem | leg · locus (`B1-PUB.md`) | verdict | reason |
|---|---|---|---|---|
| 1 | `ra_002a_two_cosets` | RA-002a · (1.2), l. 40–44 | V2-GREEN | "Γ0(p)⁺ is the … union of the two cosets Γ0(p) and w_pΓ0(p)", for squarefree p (l. 36): membership in the GENERATED group ⟺ in Γ0(p) or = w_p·h, both inclusions. "disjoint" is not stated (RA-002b). SL(2, ℝ) sets are full preimages of the PSL objects (−I ∈ Γ0(p)). p = 1: closure(SL(2, ℤ) ∪ {S}) = SL(2, ℤ), and the right side is SL(2, ℤ) — true and the printed union. |
| 2 | `ra_002a_trace_grading` | RA-002a · (1.3), l. 46–49 | V2-GREEN | Θ(Γ0(p)) ⊆ ℤ, Θ(w_pΓ0(p)) ⊆ √p·ℤ over the whole cosets; ℤ and √p·ℤ are symmetric, so signed = up to sign (l. 49). p = 1: √1·ℤ = ℤ, true. Containment only, as printed. |
| 3 | `ra_015a_trace_set` | RA-015a · Prop 2.8, l. 593–594 | V2-GREEN | trace set of Γ0(2)w₂ EQUALS √2·ℤ ("has trace set"); signed set = up-to-sign set. The coset is l. 735's right coset. "G(4) = Γ0(2)⁺" not stated (RA-015b). |
| 4 | `ra_015a_first_rung` | RA-015a · Prop 2.8, l. 594–595 | V2-GREEN | a coset element of trace √2 exists; √2 = 2cos(π/4); every coset element of trace √2 is elliptic (|t| < 2, l. 1154) of PSL(2, ℝ)-order 4. Rung = "the coset element of trace k√Q" (l. 737); the claims depend only on trace, so ∀ + ∃ is the printed "the rung". |
| 5 | `ra_015a_second_rung` | RA-015a · Prop 2.8, (2.16)–(2.17), l. 596–604 | V2-GREEN | existence of rung 2; for every coset N of trace 2√2: hyperbolic, tr N² = (2√2)² − 2 = 6 (both equalities), N² the cast of an element of Gamma0 2, ℓ(N) = 2 arcosh √2 = 2 log(1 + √2), ℓ(N²) = 4 log(1 + √2); decimals 1.762747…, 3.525494… against the printed digits (both readings hold). `len` at |tr| = 2√2 and 6 is the paper's (5.1). |
| 6 | `ra_020_factorisation` | RA-020 · Prop 3.1, (3.4), l. 752–754 | V2-GREEN | t ≥ 3 integer; existence of squarefree p, n ≥ 1 with t + 2 = pn², and uniqueness ("this factorisation is unique"). |
| 7 | `ra_020_fricke_square_root` | RA-020 · Prop 3.1, (3.5)–(3.6), l. 755–761 | V2-GREEN | hypotheses are exactly (3.4)'s "write" (t ≥ 3, p squarefree, n ≥ 1, t + 2 = pn²), not a hard step; conclusions: Tⁿw_p = closed form (3.5), in the Fricke coset, tr = n√p, (3.6) as a real identity, and an h ∈ Gamma0 p with that integer matrix, cast = N², det 1, trace n²p − 2, = t, p ∣ lower-left. p = 1: N = TⁿS ∈ SL(2, ℤ), all clauses true (w₁ = S; not Rem 3.2's id). |
| 8 | `ra_024_kernel_forty` | RA-024 · Rem 3.4, (3.19), l. 835–839 | V2-GREEN | 40 under the law (fundamental disc.; ε₄₀ = (6 + √40)/2 = 3 + √10 fundamental, 6² − 40 = −4), 40 = 10·2², kernel(40) = 10 by (3.8)'s "unique squarefree k", 10 not prime. The law's hypotheses at 40 are conclusions, not assumptions; "not a partial Atkin–Lehner involution" is prose. |
| 9 | `ra_024_two_floor` | RA-024 · Cor 3.5, l. 841–846 | V2-GREEN | hypotheses = Thm 3.3's (fundamental D, D > 1 — redundant: `IsFundUnit 1 u v` has no unit > 1 —, fundamental unit (u + v√D)/2 of norm −1, t = u² + 2 (3.10)) plus Prop 3.1's notation (p squarefree, t + 2 = pn²); p = kernel(D) and λ_N = ε_D are NOT assumed. Conclusions: N = floorN p n in the Fricke coset, N² ∈ PSL(2, ℤ), N hyperbolic, same real fixed points (same axis = "the same closed geodesic"), larger eigenvalues ε and ε², ℓ = 2 log ε = 2 Reg and 4 log ε = 4 Reg (Reg = log ε_D, §1.5 l. 286–287). Hand check: N's form is p r² − np r + 1 (scaled), N²'s is n × that — equal root sets, a real identity, not a definitional accident. p = 1 is never reached (t + 2 = v²D square forces D square). |
| 10 | `ra_035_rungs` | RA-035 · (4.1)–(4.2), l. 1149–1157 | V2-GREEN | trace set √p·ℤ (rung k of trace k√p) and |k√p| < 2 ⟺ k²p < 4, for every squarefree p. p = 1: trace set ℤ, true. |
| 11 | `ra_035_threshold` | RA-035 · Prop 4.1, (4.3), l. 1159–1166 | V2-GREEN | √p < 2 ⟺ p ∈ {1, 2, 3} (squarefree); for the first rung (every coset element of trace √p) elliptic ⟺ p ∈ {1, 2, 3}, hyperbolic for p ≥ 5; n₀ = 2 at p ∈ {2, 3}, 1 at p ≥ 5 (n₀(1) = 3 not claimed, not printed). p = 1 true. |
| 12 | `ra_035_order` | RA-035 · Prop 4.1, (4.4), l. 1166–1168 | V2-GREEN | (4.4) both identities; PSL-order 4 at p = 2, 6 at p = 3, for every coset element of trace √2 / √3. |
| 13 | `ra_035_order_level_one` | RA-035 · Prop 4.1, l. 1168–1170 (`count_held: RC-02`, `route: other`) | V2-GREEN | stated with w₁ = S (`wMat 1 = !![0, -1; 1, 0]`, confirmed in scratch), not the print's "w₁ = id"; otherwise the printed p = 1 clause: "the coset is the whole group" (frickeCoset 1 = SL(2, ℤ)), "1 = 2cos(π/3)", a coset element of trace 1 exists, and it is elliptic of PSL-order 3. The mark is on the theorem docstring and the yaml clause. |
| 14 | `ra_035_hyperbolic_case` | RA-035 · Prop 4.1, l. 1170–1171 | V2-GREEN | squarefree p ≥ 5: the only elliptic trace in the coset is 0, and trace-0 coset elements have PSL-order 2. |
| 15 | `ra_036_two_progressions` | RA-036 · Rem 4.2, (4.5), l. 1178–1187 | V2-GREEN | scope `Squarefree p`, `1 < p` from the printed words "for squarefree p > 1" (l. 1183); at p = 1 the tie occurs (rung 3 = trace 3 = t_min(1)) and the "exactly when" fails, so the scope is the print's, not added quietly ((6.25) printed without it is RA-066b). Conjuncts: k√p irrational (k ≠ 0); the hyperbolic trace set of the generated group = integer traces ≥ 3 of Γ0(p) ∪ hyperbolic rungs; no tie; systolic trace (§5.1, "least |t| > 2") = min(t_min, n₀√p); rung n realises it ⟺ n = n₀ ∧ n₀√p < t_min — made at the trace, as §5.1 l. 1402–1404 permits. |
| 16 | `ra_037_level_two` | RA-037 · Prop 4.3, l. 1195–1198 | V2-GREEN | no order-3 element in Γ0(2); an order-4 coset element; every elliptic element of the generated Γ0(2)⁺ has order 2 or 4 — CONTAINMENT, as printed ("contained in {2, 4}"). |
| 17 | `ra_037_level_three` | RA-037 · Prop 4.3, l. 1198–1201 | V2-GREEN | no order 2 in Γ0(3); order 3 exists; order-6 coset element; the elliptic orders of Γ0(3)⁺ EQUAL {2, 3, 6} ("the orders are"); for order-6 g, g³ of order 2 and g² of order 3 — the algebraic content of "absorbing … at the same fixed point" (powers of g). |
| 18 | `ra_037_level_five` | RA-037 · Prop 4.3, l. 1201–1204 | V2-GREEN | no order 3 in Γ0(5); the coset's only elliptic trace is 0; every elliptic element of Γ0(5)⁺ has order exactly 2. The "since" clauses are proof steps (RA-045, RA-035). |
| 19 | `ra_045_odd_prime` | RA-045 · Lemma 5.2(a), l. 1446–1450 | V2-GREEN | p prime and odd, t ∈ ℤ: Γ0(p) has an element of trace ±t ⟺ t² − 4 is a square in ZMod p (0 included). The ± is the up-to-sign reading and equals the signed one since −I ∈ Γ0(p). |
| 20 | `ra_045_level_two` | RA-045 · Lemma 5.2(b), l. 1452–1453 | V2-GREEN | every element of Gamma0 2 has even trace; no element of odd trace (the "in particular", its own conjunct). |
| 21 | `ra_052b_floor_systole` | RA-052b · Cor 5.9, (5.31), l. 1709–1710 | V2-GREEN | systolic trace of the generated Γ0(5)⁺ is √5 (`IsLeast` over |tr| > 2: realised and a lower bound); systole = least `len` over hyperbolic elements = 2 log φ; ε₅ = (1 + √5)/2 the fundamental unit and = `Real.goldenRatio` (2 Reg = 2 ln φ); decimal 0.962423650… against the printed nine digits. (5.30) is RA-052a, not here. |
| 22 | `ra_058_setup` | RA-058 · §6.1, (6.1)–(6.3), l. 1827–1839 | V2-GREEN | D = 8 under Thm 3.3 (fundamental; (2 + √8)/2 fundamental unit, norm −1); t = u² + 2 = 6; (6.1) every equality of the chain t + 2 = u² + 4 = v²D = 8 = 2·2², 2 squarefree, n = v√(D/p) = 2; ε₈ = 1 + √2, ε₈² = 3 + 2√2; the larger eigenvalues of floorN 2 2 and its square; decimals 2.414213562…, 5.828427125… (the latter true by rounding only — the print's convention). |
| 23 | `ra_058_doubling_law` | RA-058 · Prop 6.1, (6.4)–(6.6), l. 1841–1849 | V2-GREEN | the trace-6 class exists and every integer det-1 matrix of trace ±6 has ℓ = 2 arcosh(6/2) (the class, up to sign); 2 arcosh 3 = 4 ln(1 + √2); N = floorN 2 2 (the (6.1) floor element) in the Fricke coset, trace 2√2, ℓ(N) = 2 ln(1 + √2); Reg via `IsFundUnit 8 2 1` and ε₈ = 1 + √2; ℓ_X(1) = 2ℓ(N); both decimals. |
| 24 | `ra_066a_floor_systole` | RA-066a · Prop 6.10, (6.22)–(6.24) and l. 2158–2159 | V2-GREEN | for every squarefree p (p = 1 included and true: n₀(1) = t_min(1) = 3, least hyperbolic trace of SL(2, ℤ) is 3): systolic trace = min(t_min, n₀√p); "only the traces t ∈ {3, …, ⌊n₀√p⌋} need testing" as n₀√p < t_min ⟺ no t in that range is a trace of Γ0(p) (true at p = 1: 3 < 3 false, and t = 3 is a trace). (6.25) is RA-066b; the O(√p·ω(p)·p) bound is not carried (an unprinted algorithm). |

## Per-definition table

| # | definition | defining locus | verdict | the paper's object, or a neighbour? |
|---|---|---|---|---|
| 1 | `gamma0R` | (1.2) l. 36–41; §3.1 l. 726 | V2-GREEN | mathlib's `Gamma0 p` (lower-left ≡ 0 mod p) cast entrywise into SL(2, ℝ) — the Hecke congruence subgroup, no new condition. `Gamma0 1 = ⊤` (scratch). p = 0 (upper-triangular) reached by no theorem. |
| 2 | `wMat` | (1.2) l. 40; (3.1) l. 729 | V2-GREEN | (1/√p)[[0, −1], [p, 0]] literally, as a matrix. p = 1: S, ≠ id (scratch). Junk `wMat 0 = 0` (scratch): no SL element, and every theorem carries `Squarefree p` or a literal level ≥ 1 — nothing leans on it. |
| 3 | `gamma0Plus` | (1.2) l. 41; (3.2) l. 733 | V2-GREEN | `Subgroup.closure` of Γ0(p) ∪ {w_p} — (1.2)'s ⟨Γ0(p), w_p⟩, the GENERATED group, not the coset union (which is theorem 1). |
| 4 | `frickeCoset` | §3.1 l. 735 | V2-GREEN | "We call Γ0(p) w_p the Fricke coset": the right coset, literally; not the Type II matrix shape. |
| 5 | `floorN` | (3.5) l. 755–756 | V2-GREEN | (1/√p)[[np, −1], [p, 0]], (3.5)'s closed form; the identity with Tⁿw_p is a conjunct of theorem 7, not built in. p = 1: TⁿS (scratch). |
| 6 | `len` | §1.5 l. 283–284; (5.1) l. 1397–1399 | V2-GREEN | 2 arcosh(|tr M|/2): sign-blind as the paper's length (|t|), the paper's trace formula, not an inf-displacement neighbour. mathlib `arcosh x = log(x + √(x² − 1))` (rfl, scratch) is junk below 1, but every `len` in a statement is at a hyperbolic matrix (|tr| = 2√2, 6, n√p > 2, or under a `2 < |tr|` guard). |
| 7 | `IsGamma0Trace` | §1.5 l. 280–282; (6.23) l. 2151 | V2-GREEN | some element of `Gamma0 p` has trace t or −t — "t is a trace of Γ0(p)", up to sign. Not a congruence criterion. |
| 8 | `n0` | (4.3) l. 1159–1161; (6.22) l. 2150 | V2-GREEN | `sInf {k | 1 ≤ k ∧ 4 < k²p}` = min{k ≥ 1 : k²p > 4}. Nonempty for p ≥ 1 (k = 3); `sInf ∅ = 0` only at p = 0, reached by no theorem. n0 1 = 3, n0 2 = 2 (scratch). |
| 9 | `tMin` | l. 1178–1179; (6.23) l. 2151 | V2-GREEN | `sInf {t ≥ 3 | IsGamma0Trace p t}` = "the least integer trace exceeding 2 realised in Γ0(p)". Nonempty for p ≥ 1 ([[1, 1], [p, p + 1]] has trace p + 2); at p = 0 the set is empty (Γ0(0) traces are ±2) and the junk 0 is reached by no theorem (`ra_036`, `ra_066a` carry `Squarefree p`). |
| 10 | `hypTraces` | l. 1154–1155; §5.1 l. 1401–1403 | V2-GREEN | {|tr g| : g ∈ gamma0Plus p, |tr g| > 2} — the trace set above the parabolic threshold, up to sign, over the generated group (so the two-progression union is a theorem). |
| 11 | `realFixedPts` | (3.3) l. 743–746; §1.5 l. 287–288 | V2-GREEN | roots of (C, D − A, −B), i.e. Cr² + (D − A)r − B = 0 — exactly the fixed-point equation of z ↦ (Az + B)/(Cz + D) cleared of the denominator; endpoints of the axis. Degenerate (all of ℝ) only at ±I, which no statement reaches. |
| 12 | `IsFundDisc` | l. 787 | V2-GREEN | positive fundamental discriminants (D ≡ 1 mod 4 squarefree, or 4m with m ≡ 2, 3 mod 4 squarefree). Admits D = 1; the only general use (`ra_024_two_floor`) adds 1 < D, and `IsFundUnit 1` is unsatisfiable anyway. |
| 13 | `IsUnitPair` | (3.9), (3.15), l. 789, 803–805 | V2-GREEN | x² − Dy² = ±4, the half-integer form (x + y√D)/2 of a unit of norm ±1 — for a fundamental D exactly the units of the maximal order. |
| 14 | `IsFundUnit` | l. 787–788; §1.5 l. 286–287 | V2-GREEN | a unit > 1 of which every unit is ±εᵏ (k ∈ ℤ): the fundamental unit (unique generator > 1), not merely "some unit". |
| 15 | `IsLargerEigenvalue` | Prop 3.13, l. 1094–1095 | V2-GREEN | a real eigenvalue of the matrix that bounds every real eigenvalue — "its larger eigenvalue", not the formula (3.17). |

## The marks
- RA-021 (HELD, grade B, RC-02), RA-002b and RA-066b (correction candidates): none stated — `/usr/bin/grep -nE '^theorem ra_(021|002b|066b)' Challenge.lean` exit 1, 0 lines. The yaml carries them under `held:` and `correction_candidates:` only.
- `ra_035_order_level_one`: `count_held: RC-02`, `route: other` on the theorem docstring and on the yaml clause; stated with w₁ = S; otherwise the printed p = 1 clause (row 13).
- No theorem is `beyond`: `grep -c 'beyond: true' formalization.yaml` = 0; every row reads `beyond: false`.
- "Not specced, by the record": `/usr/bin/grep -n -i -E 'not in the record|not specced|by the record'` over the eleven specs: exit 1, 0 lines — no spec makes that claim, so no `B1/` grep is owed.

## The p = 1 reading (squarefree quantifiers)
Read by hand at p = 1 for every theorem quantifying over squarefree p: `ra_002a_two_cosets` (true; union only), `ra_002a_trace_grading` (true), `ra_020_*` (true; N = TⁿS), `ra_035_rungs` (true), `ra_035_threshold` (true), `ra_066a_floor_systole` (true, both clauses). `ra_036_two_progressions` excludes p = 1 by the printed "p > 1" (row 15). `ra_024_two_floor` never reaches p = 1.

## Drifts
None.

## Verdict
V2-GREEN for all twenty-four theorems and all fifteen definitions. Freeze: `shasum -a 256 lean-papers/RootAtlas/Floors/Challenge.lean` = `4e7c5e5ba8ca54736b529d6283d4132cac12c4126aa6cb70c0de6a2c503662d9` at 2026-11-23T13:08:14Z, equal to `statement_sha256_draft:`; rechecked in the signing chain (below).

## Signature
Signed: `statement_sha256: "4e7c5e5ba8ca54736b529d6283d4132cac12c4126aa6cb70c0de6a2c503662d9"` and `v2_signed: "2026-11-23T13:11:02Z"` appended after `statement_sha256_draft:` in `RootAtlas/Floors/formalization.yaml` (recomputed digest = draft digest in the signing chain at 2026-11-23T13:11:02Z). That digest is the freeze.

## Scan
2026-11-23T13:11:06Z, the brief's scan (`/usr/bin/grep -c -i -E` with the brief's pattern, not quoted here so the file does not match itself) over the thirteen files: every file `0` (`_V2-RA-Floors.md`, RA-002a, RA-015a, RA-020, RA-024, RA-035, RA-036, RA-037, RA-045, RA-052b, RA-058, RA-066a, `formalization.yaml`), exit 1 (clean). A first fill of this line quoted the pattern and matched itself (1 hit); rewritten, and the full scan re-run after the rewrite reads 0 on all thirteen.

## Files written
- `lean-papers/specs/_V2-RA-Floors.md` (this file)
- `V2:` line appended to `lean-papers/specs/RA-002a.md`, `RA-015a.md`, `RA-020.md`, `RA-024.md`, `RA-035.md`, `RA-036.md`, `RA-037.md`, `RA-045.md`, `RA-052b.md`, `RA-058.md`, `RA-066a.md`
- the two-line signature block in `lean-papers/RootAtlas/Floors/formalization.yaml`
- scratch: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Floors/scratch/V2/` — `defs_check.lean`, `defs_check.out`, `decimals.py`, `decimals.out`, `spec_vs_challenge.py`, `spec_vs_challenge.out`
