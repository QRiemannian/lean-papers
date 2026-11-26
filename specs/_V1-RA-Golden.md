# V₁ — spec fidelity, unit RA-Golden (`RootAtlas/Golden`; 15 legs, one split)

edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T12:30:10Z

*Seat V₁, fresh context (M's reasoning unseen; disk only), cut from `atlas-lean/units/Golden/SEAT-V1.md`
(sha256 `690062c01c0cacb5…`, checked at the start). Both digests equal the brief's. The paper was read first,
by line range, at every locus and around it (§1.3–§1.5; §5.1, §5.3–§5.5; §7.1, §7.4; §8.1; §11.1, §11.3),
then the specs. Head 2026-11-23T12:30:10Z; body 2026-11-23T12:41:29Z. No git, no web, no `lake`/`lean`, no
subagents.*

## Per-leg verdicts

| leg | verdict | one line | Lean widths |
|---|---|---|---|
| RA-004 | **V1-GREEN** | (1.6)'s two decimals under the l. 253–256 disjunction; grade A clean | 0 |
| RA-047 | **V1-GREEN** | (5.15), R's order, `IsLeast` at 2φ, decimal, the two words, exactly-attained up to sign | 0 |
| RA-048a | **V1-GREEN** · **V1-SPLIT-OK** | ladder values + strict increase, beyond every k; printed range as `ra_048a_printed` | 0 |
| RA-048a-min | **V1-CC** · **V1-SPLIT-OK** | printed minimizer list omits (3) and (3,4ᵏ⁻¹) — false as served (W-F4) | 0 |
| RA-048b | **V1-DRIFT** | count 4ᵏ stated for every k ∈ ℕ (incl. k = 0, the empty list) vs printed k = 1, …, 11 | 0 |
| RA-049 | **V1-GREEN** | empty interval; (5.25) with decimal and ℤ[φ]; tr ≠ ±√5, ±3; 3 < 2φ | 0 |
| RA-050a | **V1-GREEN** | {0, 2, −2} beyond; census corollary on words ≤ 12 + S, Rᵃ (the l. 1625–1627 convention) | 0 |
| RA-052a | **V1-GREEN** | systole `IsLeast` at 2 arcosh φ; does-not-carry = no length 2 ln φ (the print's sense) | 0 |
| RA-053 | **V1-GREEN** | (5.32) generic, Fib/Lucas, (5.33); beyond every k; printed as `ra_053_printed` | 0 |
| RA-084 | **V1-GREEN** | Thm 7.13; ℤ[φ]-membership delivered as the presupposition of t^σ, not assumed | 0 |
| RA-085a | **V1-GREEN** | (7.31) with L totally real as a claim; −2.472135955 read as rounded (no ellipsis) | 0 |
| RA-086c | **V1-GREEN** | (8.4) at q = 5 as three set equalities, sign-distinguished | 0 |
| RA-106 | **V1-GREEN** | (11.1) as `IsGLB … 0`; (11.2)–(11.3) for all m, n ∈ ℤ | 0 |
| RA-108a | **V1-GREEN** | reduction, strata iffs, beyond (order 1 or 2); printed as `ra_108a_printed` | 0 |
| RA-110 | **V1-GREEN** | (11.5)–(11.6) identities, ι as conjugation by J, normalizing, the reflection | 0 |
| RA-N5 | **V1-DRIFT** | `ra_n5_threads_class` stated for every M ∈ GL(2,ℝ); the TFAE itself is faithful | 0 |

**Count (from the table):** 13 V1-GREEN (RA-048a among them) · 2 V1-DRIFT (RA-048b, RA-N5) · 1 V1-CC
(RA-048a-min, agreeing with M's CC-CANDIDATE) · split ruled V1-SPLIT-OK.

## Per-definition verdicts (the `V1:` section appended to `_UNIT-RA-Golden.md`)

All eighteen declarations of the block are **V1-GREEN**: `RMat`, `S`, `T`, `R`, `G5R`, `IsWord`, `word`,
`transLen`, `Reciprocal`, `axis`, `Threads`, `HasSymmRep`, `InvertedOnAxis`, `lucas`, `iota`, `GF4`, `RedMod2`,
`ReducesTo`. The points that carry weight:
- `G5R` is the closure of the two units S, T in GL(2,ℝ); it contains −1 = S², so it is the whole preimage in
  SL(2,ℝ) of the paper's G(5) ⊂ PSL(2,ℝ) — the paper's group, with the PSL sign handled leg by leg.
- `axis` is the geodesic on the roots of (7.4) (centre (a − d)/2c, radius² ((a + d)² − 4)/4c²; the vertical
  line at c = 0). `InvertedOnAxis`'s j² = −1 is exactly order 2 in PSL for det-1 j.
- `iota` = conjugation by J = diag(−1, 1): the Möbius action of J M J⁻¹ is κ ∘ M ∘ κ⁻¹, so (11.6)'s formula
  is a claim. `RedMod2` takes ω as a parameter; every theorem using it carries ω² + ω + 1 = 0.

## The drifts — printed words vs the spec's words (back to M)

1. **RA-048b** (beyond: false). Printed, l. 1595–1596: "all $4^k$ cyclically reduced words with syllable
   count", the line continuing with k = 1, …, 11 — the count 4ᵏ is claimed for k = 1, …, 11. Spec:
   `∀ k : ℕ, Set.ncard {w : List ℕ | w.length = k ∧ ∀ a ∈ w, 1 ≤ a ∧ a ≤ 4} = 4 ^ k` — every k, including
   k ≥ 12 and k = 0, where the inline set is {[]}, the empty list, which is no word of (5.17) (k ≥ 1; the
   unit's `IsWord` excludes it). Repair: `∀ k ∈ Finset.Icc 1 11, …`. The sum conjunct is faithful.
2. **RA-N5** (beyond: false). Printed, Thm 7.1 (i), l. 2239–2240: "the axis of some — hence of every —
   representative" — said of a hyperbolic class [M] of the group (here G(5)). Spec:
   `theorem ra_n5_threads_class (M g : GL (Fin 2) ℝ) (hg : g ∈ G5R) : Threads M ↔ Threads (g * M * g⁻¹)` —
   for every invertible real M, in or out of G(5), hyperbolic or not. Repair: add
   `(hM : M ∈ G5R) (hyp : 2 < |(M : RMat).trace|)`. `ra_n5_equivalence` (the four-way TFAE) is faithful and
   untouched by this.

## The CCs

- **RA-048a-min — V1-CC (agree with M).** The paper's cyclic words are oriented classes (Theorem 5.5,
  l. 1555, names (2) and (3) as two minimizers; Prop 7.10 lists SU² and SU³ as two classes), so the list
  "minimizers are $(2)$ at $k = 1$, $(1,4)$ at $k = 2$, and $(1^{k-1},2)$" (l. 1598) is the list of the
  minimizers and is false as served. Independent exact enumeration to k ≤ 9 (`scratch/V1/v1_checks.out`):
  minimizing necklaces {(2), (3)} at k = 1, {(1,4)} at k = 2, {(1ᵏ⁻¹,2), (3,4ᵏ⁻¹)} at 3 ≤ k ≤ 9. The filed
  wording W-F4 (CC-A1 l. 69) repairs exactly this.
- **No other leg's printed statement is false or vacuous.**
- **An unrowed clause inside RA-110's range is false — for the level above** (see the note below).

## The split

**V1-SPLIT-OK.** l. 1595–1599 carry three clauses: the values, the strict increase, the minimizer list. The
first two are true at every k (recomputed to k ≤ 9) and RA-048a keeps them whole, beyond, with the printed
range as a named corollary; the third is false (above) and stops as RA-048a-min. Cutting at the clause
boundary loses nothing true and carries nothing false.

## Numeric legs

- **RA-004** (and the decimals of RA-047, RA-049, RA-052a): every printed decimal there carries a trailing
  ellipsis, so l. 253–256 govern ("correct to the digits shown", truncation or half-up rounding at the last
  digit); the Lean's disjunction of the two intervals is the convention exactly, its bounds the printed digits.
  Recomputed at 60 digits: 2 arcosh φ = 2.12255012381007130407… (rounding only), 2 ln φ =
  0.96242365011920689500… (both), 2φ = 3.23606797749978969641… and √5 = 2.23606797749978969641… (rounding
  only at the twelfth decimal).
- **RA-085a**: "$t^\sigma = -2.472135955$" carries no ellipsis; 4ψ = 2 − 2√5 = −2.47213595499957939282…, so
  as a literal equality it is false. l. 251–252 confine floating point to the reporting of a decimal
  expansion, and nine unmarked decimals are a reported rounded value — the reading the Realization V₁
  confirmed at RA-090. The spec's interval [−2.4721359555, −2.4721359545) is the half-up rounding interval of
  the printed digits; the value lies in it. Not a CC. A wording note for a future edition: an ellipsis, or the
  exact 2 − 2√5 beside it as l. 252–253 promise for load-bearing decimals.

## Sign conventions confirmed (clause by clause)

On |tr|: RA-047 (min, decimal), RA-048a, RA-049 (interval), RA-052a, RA-084/085a (hyperbolic). tr ≠ ±v:
RA-049, RA-053. Sets listing both signs: RA-050a, RA-086c. PSL identity as = X ∨ = −X: RA-110's ι(S), ι(T)
(ι(S) = −S as matrices, recomputed). Exact matrix identity: ι(W₀) = W₀⁻¹ ("the last exactly"). Conjugacy up to
sign: RA-047's exactly-clause (word [2] = −W₀), `Reciprocal`, `InvertedOnAxis`. Each is the paper's own statement in
PSL(2,ℝ) (§1.5 l. 280–283; (8.1) l. 2616–2618), not a neighbour.

## Header fields against the block (`UNITS-tier-ii.md`, sha256 `deaba8bf…`)

Every spec's grade, route and beyond equal the Golden block's row: route O at RA-047, 048a, 049, 050a, 053,
108a, N5; P elsewhere; beyond Y at RA-048a, 050a, 053, 108a, N elsewhere. Each beyond leg delivers its
printed statement as a named corollary (`ra_048a_printed`, `ra_050a_printed`, `ra_053_printed`,
`ra_108a_printed`). Grade-A legs (RA-004, RA-048b) introduce no declaration.

## The other repository; cross-unit imports; the trap

No Lean block contains CP vocabulary (`ZPhi`, `HeckeGrp`, `G5.`), scanned over every block of every spec and of
the unit summary; CP names appear only as proof pointers, and `G5.g5_u5_lad_a_ge3` is present at the pin
(`G5/Ladder/Challenge.lean:86`). No spec imports or assumes another Atlas unit's theorem. No statement takes
its hard step as a hypothesis (normal form, trace in ℤ[φ], involutions conjugate to S): RA-084/085a deliver
ℤ[φ]-membership as a conclusion; RA-047/049/053/N5 quantify over all of G5R.

## Note for the level above — RA-110's conductor clause (l. 3576–3579)

**Agree with M that the clause lies outside RA-110's printed statement as the row scopes it** (the row is
(11.5)–(11.6) ring identities; the clause needs the order O_K[ε], its conductor and the relative
discriminant of L/K). **And it is false at the first class.** The print: "so at each the offending prime
divides the conductor of the order" O_K[ε] and not the relative discriminant of L/K (l. 3576–3579). At t = 4φ the
square factor is 2² (12 + 16φ = 2²(3 + 4φ)) and L = K(√(3 + 4φ)); 3 + 4φ ≡ 3 is not a square mod 4ℤ[φ] (the
unit squares mod 4 are 1, φ², (1 + φ)² only), so 2 ramifies in L/K. sympy's `round_two` on both
x⁴ − 4x³ − 14x² − 4x + 1 (ε's polynomial) and x⁴ − 10x² + 5 (√(3 + 4φ)'s) gives d_L = 2000 = 25·N(t² − 4):
O_K[ε] is the maximal order (conductor 1) and 2 divides the relative discriminant (N(d_{L/K}) = 80) — the
reverse of the print. At t = 43 + 65φ the clause holds: [O_L : O_K[ε]]² = 5²·11², N(d_{L/K}) = 29, so the
prime above 11 sits in the conductor and not in d_{L/K}. Scratch: `scratch/V1/conductor_check.out`,
`conductor_check2.out`. A correction-track candidate on an unrowed printed clause (the open question after it, l. 3580–3581, on classes whose relative discriminant is fundamental, may also
want a look once the first class is re-read). Not added to the spec.

## Checks run

- **Line widths** (the brief's checker): every one of the sixteen specs and `_UNIT-RA-Golden.md` prints
  `0 Lean line(s) over 100 code points`.
- **Names** — the classifier of record re-run 2026-11-23T12:37:14Z on the names I doubted, every one FOUND:
  ```
  Real.goldenConj	FOUND Real Mathlib/NumberTheory/Real/GoldenRatio.lean:40
  UpperHalfPlane.J	FOUND UpperHalfPlane Mathlib/Analysis/Complex/UpperHalfPlane/MoebiusAction.lean:383
  UpperHalfPlane.coe_J_smul	FOUND UpperHalfPlane Mathlib/Analysis/Complex/UpperHalfPlane/MoebiusAction.lean:385
  Matrix.ProjectiveSpecialLinearGroup	FOUND Matrix Mathlib/LinearAlgebra/Matrix/ProjectiveSpecialLinearGroup.lean:33
  List.TFAE	FOUND List Mathlib/Data/List/TFAE.lean:29
  Real.cos_pi_div_five	FOUND Real Mathlib/Analysis/SpecialFunctions/Trigonometric/Basic.lean:849
  UpperHalfPlane.glAction	FOUND UpperHalfPlane Mathlib/Analysis/Complex/UpperHalfPlane/MoebiusAction.lean:183
  Matrix.IsSymm	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Symmetric.lean:35
  Real.goldenRatio_irrational	FOUND Real Mathlib/NumberTheory/Real/GoldenRatio.lean:120
  Real.fib_succ_sub_goldenRatio_mul_fib	FOUND Real Mathlib/NumberTheory/Real/GoldenRatio.lean:211
  ```
  Notations at the pin: `PSL(` and `SL(` scoped in `MatrixGroups` (ProjectiveSpecialLinearGroup.lean:37,
  SpecialLinearGroup.lean:76); `φ`, `ψ` scoped in `goldenRatio` (GoldenRatio.lean:42–43).
- **Print-only:** no spec or the unit summary says a printed clause is print-only or not in the record
  (`/usr/bin/grep -i -E 'print-only|print only|not in the record'` over all seventeen files: no hit, exit 1),
  so no root grep is owed.
- **Quotes:** every straight-quoted run outside code in the sixteen specs counted by `/usr/bin/grep -c -F` in
  `B1-PUB.md` (`scratch/V1/quotes_check.py` → `quotes_check.out`): 87 runs, 25 not reading 1. None is a
  misquote that changes a meaning; named as findings, by class —
  - *single terms or labels, many hits by nature:* RA-004 "against" (35); RA-047 "hyperbolic" (75),
    "minimal hyperbolic trace" (8), "exactly" (104); RA-050a, RA-108a "integer trace" (43); RA-052a "systole"
    (39); RA-086c "the elliptic realized set" (2: l. 2636, l. 2922); RA-N5 "inverted" (5).
  - *LaTeX transliterated to Unicode (0 hits):* RA-004 "2 Reg ℚ(√5)"; RA-047 "Attained exactly by the cyclic
    words (2) and (3)" (also capitalised); RA-048a "the minimal hyperbolic |trace| at syllable count k";
    RA-049 "an element of ℤ[φ]"; RA-084 "reciprocal in G(5)"; RA-085a "L totally real"; RA-108a "2 is inert in
    ℚ(√5)"; RA-110 "So κ normalizes G(5), and the class is reciprocal in G(5) ⋊ ⟨κ⟩".
  - *a print line break inside the run (0 hits):* RA-106 "for all integers m, n" (l. 3442–3443); RA-110 "line
    reflection and not a half-turn" (l. 3595–3596); RA-N5 "every element of order 2 is conjugate to S"
    (l. 2273–2274).
  - *not print quotes (design or own words):* RA-048a-min "the minimizers include"; RA-084 "tr ι = 0 for an
    inverter ι"; RA-085a "read as the sign condition" (design row), "to verify" (the scan-word note);
    RA-110 "ring identities" (design row).
  M's own run list (`scratch/M/quotes.out`, 58 runs) reads 1 throughout; the runs above are the ones outside
  it. A later M pass may set the transliterations in the print's LaTeX or drop the quote marks.
  My own appended lines were rewritten until every run I quote reads `1`.
- **pdf pages** (`pdftotext -layout`, `scratch/V1/pdf.txt`): (1.6) p. 5; (5.18) pp. 38–39; Cor 5.6 and the
  minimizer list p. 39; Rem 5.7 p. 40; Cor 5.9, Prop 5.10 p. 41; l. 2490 p. 60; Thm 7.13 p. 61; Rem 7.14 and
  l. 2590 p. 62; (8.4) p. 63; Prop 11.1 p. 81; (11.4) p. 82; (11.5)–(11.6) p. 84 — every spec's page agrees.
- **Exact arithmetic** (`scratch/V1/v1_checks.py` → `v1_checks.out`, written fresh, ℤ[φ] pairs and 60-digit
  decimals): R's order; rotation traces; word [2] = −W₀; ladder and minimizers k ≤ 9 (349,524 words); ∑4ᵏ;
  every printed decimal of the unit; (5.32)–(5.33) to k = 20; (11.2)–(11.3) for |m|, |n| ≤ 4; (11.5) and the
  norms 4, −55, 5, 29; ι(S) = −S, ι(T) = T⁻¹, ι(W₀) = W₀⁻¹; the strata of SL(2,𝔽₄) (60 elements); squares
  mod 4ℤ[φ]. All PASS.
- **Other notes:** RA-110's (11.5) square factors are non-units (norms 4, −55), so "carries a square factor"
  is fully carried by the identities. RA-108a's range holds l. 3468–3469 ("other than the three of Remark
  5.7"), already filed as W-F5b, and open-question prose, not the leg's statement.

## Scratch a later step may read

`Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Golden/scratch/V1/`:
`v1_checks.py` → `v1_checks.out` (the exact checks), `conductor_check.py`/`conductor_check2.py` →
`.out` (the conductor clause), `quotes_check.py` → `quotes_check.out`, `pdf.txt`, `fix_quotes.py` (the
rewrite of my own appended lines).

## Files written

- `lean-papers/specs/_V1-RA-Golden.md` (this file)
- one `V1:` line appended to each of `RA-004`, `RA-047`, `RA-048a`, `RA-048a-min`, `RA-048b`, `RA-049`,
  `RA-050a`, `RA-052a`, `RA-053`, `RA-084`, `RA-085a`, `RA-086c`, `RA-106`, `RA-108a`, `RA-110`, `RA-N5`
  (`.md`, append only: each file's original bytes are its unchanged prefix)
- a `V1:` section appended to `lean-papers/specs/_UNIT-RA-Golden.md` (append only)

*A fresh pair of eyes between the paper and the theorem — we leave the two drifts in M's hands and the
conductor sentence with the level above. Let's cook.*

## V1 — repeat 2 (2026-11-23T12:48:02Z)

edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T12:47:26Z

*Seat V₁ repeat 2, fresh context (neither M's nor the first V₁'s reasoning seen; disk only), cut from
`atlas-lean/units/Golden/SEAT-V1-2.md` (sha256 `93c2e00b8bd6023a…`, checked) over the standing body
`SEAT-V1.md` (sha256 `690062c0…`, checked). Both edition digests equal the brief's. Two legs, RA-048b and
RA-N5, each ruled afresh on the whole leg. Head 2026-11-23T12:48:02Z; body follows.*

*Read order: the paper first (l. 1529–1623; l. 2195–2300; l. 2480–2551; l. 2584–2596; l. 3846–3852), then each spec's
§3 and §5 and the definitions block of `_UNIT-RA-Golden.md`. The first V₁'s verdict lines and M's repair lines
were read on disk as part of the specs; nothing else of theirs. Body 2026-11-23T12:51:58Z.*

### Per-leg verdicts (repeat 2)

| leg | verdict | one line | Lean widths |
|---|---|---|---|
| RA-048b | **V1-DRIFT** | statement faithful (k ∈ Icc 1 11, ∑ = 5,592,404); §3's "claimed there and nowhere else" misses App. A l. 3850 | 0 |
| RA-N5 | **V1-GREEN** | Thm 7.1's four clauses at G(5), both theorems with the printed hypotheses; RC-07 read, statement true | 0 |

### The drift, exact words

- **RA-048b.** Spec §3: "(the printed range, l. 1595–1596; the count is claimed there and nowhere else)". Print,
  App. A table, l. 3850 (pdf p. 92): "all $4^k$ cyclically reduced words at syllable count $k = 1,\dots,11$ —
  $5{,}592{,}404$ words". The same count and range, printed a second time; the theorem is not touched by it (both
  loci say the same thing). Back to M: name l. 3850 beside l. 1595–1596, or drop "nowhere else".
  Print-only grep: root `Orchestrator/Papers/B1/`, token `5{,}592{,}404`, 7 hits (B1-PUB.md l. 1596 and l. 3850;
  B1-FULL.md l. 1572, l. 3768; section-5.md l. 213, l. 456; appendix-A.md l. 151); token `5,592,404`, 3 hits
  (section-5.md l. 442, SOURCE-MAP.md l. 117, l. 267). In the served file `B1-PUB.md`: 2 hits, l. 3850 unnamed.

### What was checked, per leg

- **RA-048b.** Printed claim: at each k = 1, …, 11 there are 4ᵏ words of (5.17) (l. 1545, aᵢ ∈ {1, …, 4}), and
  over that range 5,592,404 were visited. Spec §5 after the repair: `∀ k ∈ Finset.Icc 1 11` for the count (the
  first V₁'s every-k drift is gone; k = 0, where the inline set is {[]}, is outside), and `∑ k ∈ Finset.Icc 1 11,
  4 ^ k = 5592404`. Neither stronger nor weaker; the inline set is the sequence form of (5.17)'s words, which is
  the paper's own parametrization ("we write the class as the cyclic word $(a_1,\dots,a_k)$", l. 1547).
  Grade A: no new declaration. Header fields equal the block row (l. 81 of `UNITS-tier-ii.md`, digest
  `deaba8bf…`: A, beyond N, route P). §6's exclusions (the run itself, the closed form) are right.
- **RA-N5.** Printed claim: Theorem 7.1's equivalence read at G(5), class by class (l. 2490), with (i) ⇔ (ii)
  restated at l. 2590–2591. The spec reads "the orbit of $i$" as G(5)·i, conjugators and the involution in
  G(5) — the only reading under which l. 2490 is a statement about G(5), and the one Remark 7.11 (l. 2519–2524)
  uses (the golden stage's pivots are its order-2 orbit, l. 2523–2524). `ra_n5_equivalence`: `List.TFAE [Threads M,
  Reciprocal M, HasSymmRep M, InvertedOnAxis M]` under `M ∈ G5R`, `2 < |tr M|`. `ra_n5_threads_class` (the
  repaired theorem): `Threads M ↔ Threads (g * M * g⁻¹)` under `M ∈ G5R`, `2 < |tr M|`, `g ∈ G5R` — the
  print's "some — hence of every — representative" (l. 2239–2240), of a hyperbolic class of the group; the
  second lift −g M g⁻¹ of the PSL representative is carried by axis(−M) = axis(M), the declared sign
  convention, true by the defining equation. Trap clear: no hypothesis on involutions or normal forms; the CP
  name `G5.g5_u7_nf` appears only as L's pointer; no other Atlas unit is leaned on (§6 names RA-081b only to
  exclude the systole half). RC-07 (`CANDIDATES-root-atlas-2026-11-23.md` l. 20) read: the print gives no
  argument, but the statement is true — Step 3 (l. 2261–2275) uses only that the inverting element is an
  isometry of ℍ in the group, and in G(5) ≅ ℤ/2 ∗ ℤ/5 every order-2 element is conjugate to S — so no V1-CC.
  Header equals the block row (l. 92: A-local, beyond N, route O). Sampled agreement with Prop 7.10's table:
  (1,4) and (2,3) have a symmetric conjugate and thread within a word ball of length 7; (2), (3) do not in that
  ball (a sample, not a proof — the leg does not rest on it).
- **Definitions used by RA-N5, re-read against the paper:** `RMat`, `S`, `T` ((5.2) l. 1411–1415, (5.15)),
  `G5R` (the closure of S and T in GL(2,ℝ), −1 = S² inside: the preimage of the paper's G(5)), `axis`
  ((7.4) l. 2227; semicircle on the roots for c ≠ 0, vertical line for c = 0), `Threads` (l. 2210–2211 at
  G(5)), `Reciprocal` (l. 2531–2532 with the PSL sign of l. 2223–2225), `HasSymmRep` (l. 2244),
  `InvertedOnAxis` (l. 2246–2247; j² = −1 ⇔ order 2 in PSL for det 1). Each **V1-GREEN** — I agree with the
  first V₁'s table on these nine; none drifts, none assumes a hard step.

### Checks run

- **Widths** (`scratch/V1-2/widths.out`): RA-048b.md, RA-N5.md, _UNIT-RA-Golden.md — each `0 Lean line(s) over
  100 code points`.
- **Names** (`scratch/V1-2/names.out`, classifier of record re-run): Set.ncard, Finset.Icc, Finset.prod,
  List.TFAE, UpperHalfPlane, UpperHalfPlane.I, UpperHalfPlane.glAction, Matrix.IsSymm, Subgroup.closure FOUND;
  Finset.sum NOT FOUND as the `@[to_additive]` image of Finset.prod (Defs.lean:68), as the spec says.
- **Quotes** (`scratch/V1-2/quotes.out`): every quoted run of both specs' §2 and §3, and the two locus quotes of
  RA-N5, reads `1` by `/usr/bin/grep -c -F` on B1-PUB.md.
- **Loci:** l. 1595–1596, l. 2490–2491, l. 2590–2591, l. 2236–2247, l. 2210–2211, l. 2227, l. 2531–2532,
  l. 2273–2274, l. 280–283, l. 2616–2618 each print what the specs say they print. **pdf pages**
  (`scratch/V1-2/pdf.txt`, `pages.out`): 5,592,404 on pp. 39 and 92; l. 2490 p. 60; l. 2590–2591 p. 62 — the
  specs' pages agree.
- **Arithmetic** (`scratch/V1-2/v1_2_checks.py` → `v1_2_checks.out`): ∑₁¹¹ 4ᵏ = 5,592,404; sequence counts 4ᵏ at
  k ≤ 7 by enumeration; the axis equation against the circle on the roots of (7.4) (sympy, residual 0);
  axis(−M) = axis(M); b = c ⇒ i on the axis; conjugation-equivariance of the axis on 200 random samples
  (max residual 5.5e−48 at 50 digits). All PASS.

### Files written (repeat 2)

- one `V1:` line appended to `lean-papers/specs/RA-048b.md` and to `lean-papers/specs/RA-N5.md` (below each
  `SPEC-REPAIRED` line; each file's prior bytes are its unchanged prefix, `cmp` against `scratch/V1-2/*.prefix`)
- this section, appended to `lean-papers/specs/_V1-RA-Golden.md`
- scratch: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Golden/scratch/V1-2/`

*Once more between the paper and the theorem: RA-N5 goes on; RA-048b goes back to M for one sentence of its
reading, the theorem itself standing. Let's cook.*

## V1 — repeat 3 (2026-11-23T12:55:02Z)

edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T12:54:47Z (both equal the brief's digests and the spec's header)

One leg, RA-048b, ruled afresh on the whole spec as it stands after `SPEC-REPAIRED 12:53:48Z`. (Head written first; body follows below.)

| leg | verdict | clock | widths |
|:--|:--|:--|:--|
| RA-048b | `V1-GREEN` | 2026-11-23T12:55:52Z | 0 Lean line(s) over 100 code points |

- **Read first, the paper:** l. 1595–1611 (Thm 5.5's *Verification*), l. 3850 (App. A, Table A.5 row), l. 1529–1560
  (§5.3: (5.16), the words (5.17) at l. 1545, `a_i \in \{1,\dots,q-1\}`, so at q = 5 a word of syllable count k
  is a sequence in {1, …, 4}ᵏ and there are 4ᵏ of them). Both loci print the same identity: 4ᵏ words at each
  k = 1, …, 11, 5,592,404 in all.
- **Then the spec, whole:** §5 states `∀ k ∈ Finset.Icc 1 11, Set.ncard {w : List ℕ | w.length = k ∧ ∀ a ∈ w,
  1 ≤ a ∧ a ≤ 4} = 4 ^ k` and `∑ k ∈ Finset.Icc 1 11, 4 ^ k = 5592404` — the printed range, the printed count, the
  printed total; nothing beyond (k = 0 and k ≥ 12 unstated, as §3 says); `beyond: false` honoured. The set is
  finite, so `Set.ncard` reads its true size. The trap: no hypothesis. Grade A: one theorem, no new declaration,
  the notion of a word written inline as its sequence, which is how the paper itself writes the class
  ("we write the class as the cyclic word $(a_1,\dots,a_k)$", l. 1547). Sign convention: none (a count).
- **The repaired sentence (§3):** it now reads that the count is printed in `B1-PUB.md` twice, l. 1595–1596
  (pdf p. 39) and App. A l. 3850 (pdf p. 92), with the grep, its root and "7 hits, 2 of them in `B1-PUB.md`,
  l. 1596 and l. 3850" — my own run agrees hit for hit. Its gloss on the App. A row (same words, range and total;
  the kind and cross-check columns speak only of the computation, left to the computed leg by §6) is a fair reading
  of the row.
- **Print-only grep** (`scratch/V1-3/grep.out`): `/usr/bin/grep -rn -F '5{,}592{,}404' Orchestrator/Papers/B1/`,
  root `<projects>/`: **7 hits** — `B1-PUB.md` l. 1596 and l. 3850 (2); the other five
  in unserved drafts (`appendix-A.md` l. 151, `B1-FULL.md` l. 1572 and l. 3768, `section-5.md` l. 213 and l. 456).
  No served hit the spec does not name. A wider sweep of `B1-PUB.md` for `4^k` / the total finds only l. 1595 and
  l. 3850.
- **Header against the block** (`UNITS-tier-ii.md`, sha256 `deaba8bf…5ec5d9`, row l. 81): A · `beyond` N ·
  `route` P — the spec's header reads grade A, `beyond: false`, `route: printed`; equal.
- **Quotes** (`scratch/V1-3/checks.out`): both §2 lines, the §3 run "all $4^k$ cyclically reduced words with
  syllable count", the l. 1596 run and the l. 3850 run each read `1` by `/usr/bin/grep -c -F` on `B1-PUB.md`.
- **pdf pages** (`pdftotext -layout`, `scratch/V1-3/pdf.txt`): 5,592,404 on pp. 39 and 92 — the spec's pages agree.
- **Arithmetic** (`scratch/V1-3/checks.out`): ∑₁¹¹ 4ᵏ = 5,592,404 PASS; sequence counts in {1, …, 4}ᵏ equal 4ᵏ by
  enumeration at k = 0, …, 7, PASS.
- **Names:** not re-run — `Set.ncard`, `Finset.Icc`, `Finset.sum` (the `@[to_additive]` image of `Finset.prod`)
  are the names repeat 2 already re-ran; no name doubted.

### Files written (repeat 3)

- one `V1:` line appended to `lean-papers/specs/RA-048b.md` (below `SPEC-REPAIRED 12:53:48Z`; the file's prior
  bytes are its unchanged prefix, `cmp` against `scratch/V1-3/RA-048b.md.prefix`)
- this section, appended to `lean-papers/specs/_V1-RA-Golden.md`
- scratch: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Golden/scratch/V1-3/`

*A third pair of eyes on one leg: the paper and the theorem say the same thing, and RA-048b goes on. Let's cook.*
