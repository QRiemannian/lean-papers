# RA-050a-attr-ce — Remark 5.7, the attribution the corrected edition added: ±2 are the traces of the parabolic constant words (1^k), (4^k); 0 is the trace of the elliptic S

## 1. Header

- `leg:` L:RA-050a-attr-ce
- `unit:` RootAtlas/CorrectedRemarks
- `paper:` *The Root Atlas of the Modular Neighborhood*
- `source_sha256:` 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 (`shasum -a 256` at 2026-11-24T13:01:14Z, again at 13:07:51Z and 13:10:44Z; path `Orchestrator/Papers/B1/draft/B1-PUB.md`, the corrected edition's served source, read live by digest — no frozen copy of this edition exists yet)
- `pdf_sha256:` cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a (same clock; `qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, 102 pages)
- `locus:` §5.3, Remark 5.7; corrected `B1-PUB.md` l. 1642–1647 (the remark l. 1642–1649; the attribution l. 1645–1646); served pdf physical page 41. Defining loci: the word model (5.16)–(5.17) l. 1547–1552, the cyclic word and syllable count l. 1554–1555; λ₅ = φ, (5.15) l. 1540; S, T, (5.2) l. 1416–1420; the trichotomy (elliptic / parabolic / hyperbolic) l. 1159–1160; the census convention, sign-distinguished, l. 1634–1636 and §1.5 l. 282–283; Theorem 5.5's proof, Step 2 ("the parabolic $T^{\pm k}$, of trace $\pm 2$"), l. 1591–1592.
- `grade:` A-local
- `route:` printed
- `beyond:` false
- `answers:` `specs/RA-050a.md` `ra_050a_printed` — the corrected edition's added clause (the attribution of the integer traces: 0 to the elliptic S, ±2 to the parabolic constant words)
- `spec_clock:` 2026-11-24T13:11:49Z

## 2. Printed statement, verbatim

Corrected `B1-PUB.md` l. 1642–1649 (sha256 `4d107d33…`); the leg's lines are l. 1642–1647:

> **Remark 5.7 (the integer traces).** Corollary 5.6 excludes $3$ but says nothing about integer traces
> above $2\varphi$. Over all cyclically reduced words of syllable length $\le 12$ —
> exhaustive over conjugacy classes at that depth, $22{,}369{,}620$ words visited, $182{,}474$
> distinct traces — the realized integer traces of $G(5)$ are $0$, the trace of the elliptic $S$,
> and $\pm 2$, the traces of the parabolic constant words $(1^k)$ and $(4^k)$: no hyperbolic class
> at that depth has an integer trace, and at every depth none has
> [18, Corollary 3.4] — a consequence of published work that [18, §3.1] credits, with an elementary
> proof there; §11.1 states why no census could show it.

The served edition (`4467dd95…`, l. 1633–1637) read "The realized integer traces of $G(5)$ are $\{0, \pm 2\}$ over all cyclically reduced words of syllable length $\le 12$ … and no more than that is claimed here". `diff` of served l. 1633–1637 against corrected l. 1642–1649 (run 2026-11-24T13:07:51Z; whole diff `Orchestrator/…/units/CorrectedRemarks/scratch/M/served-vs-corrected.diff`): the set {0, ±2} is now attributed — "0, the trace of the elliptic $S$" and "±2, the traces of the parabolic constant words $(1^k)$ and $(4^k)$" — and two clauses follow the colon ("no hyperbolic class at that depth has an integer trace", and the cited "at every depth none has").

## 3. Formal reading

- **What the sentence adds, and what this leg states.** Two attributions. (a) "$\pm 2$, the traces of the parabolic constant words $(1^k)$ and $(4^k)$" (l. 1646) — the leg's row. (b) "$0$, the trace of the elliptic $S$" (l. 1645) — the same sentence's other attribution; the value half (tr S = 0) is the neighbour's `ra_050a_printed` (`S.trace = 0`), and the added word is *elliptic*, stated here as its own small theorem so that the whole added sentence is either stated or named. V₁ may rule (b) out of the row's scope; the leg's ±2 theorem stands without it.
- **The words, in `Golden`'s word model.** A cyclic word (a₁, …, a_k) is the matrix `word [a₁, …, a_k] = R^{a₁}S ⋯ R^{a_k}S` (5.17), R = TS, `T = [[1, φ], [0, 1]]`, `S = [[0, −1], [1, 0]]` (l. 1552; "we write the class as the cyclic word $(a_1,\dots,a_k)$ and" "call $k$ its syllable count", l. 1554–1555). The constant word (a^k) is the list of k copies of a: `word (List.replicate k a)`, a ∈ {1, 4}. In the model, R¹S = −T and R⁴S = −[[1, 0], [φ, 1]] (`checks.out`: R⁵ = −1, R⁴S printed), so `word (List.replicate k 1) = (−T)^k` and `word (List.replicate k 4) = (−[[1, 0], [φ, 1]])^k` — the page's "the parabolic $T^{\pm k}$, of trace $\pm 2$" (Step 2, l. 1592), up to conjugacy and sign.
- **The range of k.** Read from the page: k is a syllable count, k ≥ 1 (5.17); the sentence is stated "Over all cyclically reduced words of syllable length $\le 12$" (l. 1643), and its own next clause says "at that depth" (l. 1647). So the attribution is read at the census depth, 1 ≤ k ≤ 12 (`Finset.Icc 1 12`). That the constant words are parabolic of trace ±2 at every k ≥ 1 is Step 2 of Theorem 5.5's proof (l. 1591–1592) and §11's "two whole families" (l. 3509); it is not this sentence's claim and is not stated (beyond: false).
- **"±2, the traces of …" — the reading.** The census is sign-distinguished (Remark 5.7 is the convention: "sign-distinguished, with the five rotation traces … the convention of" Remark 5.7, l. 1635–1636; §1.5 l. 282–283). So "±2" is the two values 2 and −2, and the appositive identifies them as the traces of the constant words: **the set of traces of the constant words (a^k), a ∈ {1, 4}, 1 ≤ k ≤ 12, equals {2, −2}.** The ⊆ half says every constant word has trace 2 or −2; the ⊇ half says both signs occur among them — the "±" of a sign-distinguished census, which a statement "each has |tr| = 2" would drop.
- **Which sign at which k.** In `Golden`'s model, exactly: tr word(a^k) = 2·(−1)^k for a = 1 and a = 4 — −2 at odd k, +2 at even k, the same sign for (1^k) and (4^k) at each k (`checks.out`, every k = 1, …, 24). The page prints "±2" for the two families and does not print a sign per k; the sign of a word's trace is a property of the SL(2,ℝ) lift `word` chooses (the paper's PSL class has trace ±2 either way). So the per-k pattern is recorded here and is not stated: stating it would say more than the page prints. The set form is what the page prints: which words (the constant words in 1 and 4), which values (2 and −2, both).
- **"parabolic".** The trichotomy: "A non-identity element of $\mathrm{PSL}(2,\mathbb R)$ is elliptic, parabolic or hyperbolic according as" |t| < 2, = 2, > 2 (l. 1159–1160). In the matrix model the identity of PSL is ±1, so parabolic reads `|tr W| = 2 ∧ W ≠ 1 ∧ W ≠ −1`, and elliptic reads `|tr W| < 2 ∧ W ≠ 1 ∧ W ≠ −1`. Both are stated as claims (the non-identity halves are not free: they need k ≥ 1 and φ ≠ 0).
- **Exclusivity is not read in.** The appositive names whose traces ±2 are; it does not say that no other word of syllable length ≤ 12 has trace ±2. (That is true — the words with trace ±2 to syllable count 8 are exactly the constant words in 1 and 4, `checks.out`, information only — and it follows from the colon clause "no hyperbolic class at that depth has an integer trace" together with Theorem 5.5's proof, which shows every word is hyperbolic or constant in {1, 4}.) Not stated.
- **Sign convention, per clause.** The ±2 attribution: sign-distinguished (the census convention, above), stated as a set of signed matrix traces, listing both signs. "parabolic", "elliptic": on |tr| and ±1, so sign-free. G(5) contains −1 = S², so the sign-distinguished set of all realized traces equals the up-to-sign one; for a fixed family of words it does not, which is why the set is stated over the words themselves.
- **The trap.** No hypothesis: the statement names the words and asserts their traces; no membership, trace or parity hypothesis enters.
- **smallest level: k = 1 — holds.** The attribution is quantified over the exponent k, 1 ≤ k ≤ 12. Tested with an exact script over ℤ[φ] (integer pairs, φ² = φ + 1): at k = 1, word [1] has trace −2 and word [4] has trace −2, both ≠ ±1 (parabolic); at k = 2, both have trace +2, parabolic; every k = 1, …, 12 (and to 24) gives 2·(−1)^k, parabolic; the set over 1 ≤ k ≤ 12 is {2, −2} (`Orchestrator/…/units/CorrectedRemarks/scratch/M/checks.py`, output `checks.out`, run 2026-11-24T13:05:30Z).

**Restated definitions (five), bodies byte-identical to `RootAtlas/Golden/Challenge.lean` (`diff` outputs in the unit summary), with the `open scoped` line carried as `Golden` writes it (Golden l. 42):**

```lean
open scoped goldenRatio MatrixGroups UpperHalfPlane

abbrev RMat := Matrix (Fin 2) (Fin 2) ℝ
noncomputable def S : RMat := !![0, -1; 1, 0]
noncomputable def T : RMat := !![1, φ; 0, 1]
noncomputable def R : RMat := T * S
noncomputable def word (w : List ℕ) : RMat := (w.map fun a => R ^ a * S).prod
```

| definition | Golden line | defining locus, corrected source | the paper's object, or a neighbour that makes the theorem easier? |
|---|---|---|---|
| `RMat` | 47 | the real 2 × 2 matrices of (5.2), l. 1416–1420 | the ambient of the paper's matrices; an abbreviation, no content |
| `S` | 50 | (5.2), S = [[0, −1], [1, 0]], l. 1416–1420 | the paper's S, entry for entry |
| `T` | 53 | (5.2) with λ₅ = φ, (5.15) l. 1540 | the paper's T at q = 5 |
| `R` | 56 | (5.16), "R = TS", l. 1548 | the paper's R |
| `word` | 69 | (5.17), W = R^{a₁}S ⋯ R^{a_k}S, l. 1552; the cyclic word l. 1554–1555 | the paper's W for the list (a₁, …, a_k); a list is a representative of its cyclic class, and the constant words are rotation-invariant, so no class choice enters |

None is a neighbour that makes the theorem easier: each is the page's matrix, and the sign of `word`'s trace is exactly the paper's word W's (the matrix product as printed, with no sign normalization — the normalized blocks M_a = ±R^aS of Theorem 5.5's proof, l. 1564–1569, are not used). `G5R` and `IsWord` are not restated: the statement names the words directly and needs neither.

- **print_read:** sha256:4d107d33 at 2026-11-24T13:10:44Z (and 13:08:06Z). Quoted runs, each `1` by `/usr/bin/grep -c -F` on the corrected source in those acts: "and $\pm 2$, the traces of the parabolic constant words $(1^k)$ and $(4^k)$" (l. 1646); "the realized integer traces of $G(5)$ are $0$, the trace of the elliptic $S$," (l. 1645); "Over all cyclically reduced words of syllable length $\le 12$" (l. 1643); "at that depth has an integer trace, and at every depth none has" (l. 1647); "A non-identity element of $\mathrm{PSL}(2,\mathbb R)$ is elliptic, parabolic or hyperbolic according as" (l. 1159); "the parabolic $T^{\pm k}$, of trace $\pm 2$" (l. 1592); "we write the class as the cyclic word $(a_1,\dots,a_k)$ and" (l. 1554); "call $k$ its syllable count" (l. 1555); "sign-distinguished, with the five rotation traces" (l. 1635); "of the parabolic constant words $(1^k)$, $(4^k)$, two whole families and not three words" (l. 3509).

## 4. Target mathlib declarations

Classifier of record, `tools/ledger_names.py` on `.lake/packages/mathlib` (mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`, Lean `v4.33.0`), run 2026-11-24T13:06:16Z, output `Orchestrator/…/units/CorrectedRemarks/scratch/M/names.out`:

```
Real.goldenRatio	FOUND Real Mathlib/NumberTheory/Real/GoldenRatio.lean:37
Matrix.trace	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Trace.lean:45
Matrix.trace_fin_two	FOUND Matrix Mathlib/LinearAlgebra/Matrix/Trace.lean:220
List.replicate	NOT FOUND
List.prod_replicate	FOUND List Mathlib/Algebra/BigOperators/Group/List/Defs.lean:90
Finset.Icc	FOUND Finset Mathlib/Order/Interval/Finset/Defs.lean:280
```

`List.replicate` reads NOT FOUND because it is not a mathlib declaration: it is defined in Lean core, `Init/Data/List/Basic.lean:706` of the `v4.33.0` toolchain (`def replicate : (n : Nat) → (a : α) → List α`), present at the pin. The proof route: `List.map_replicate`, then `List.prod_replicate` turns `word (List.replicate k a)` into `(R ^ a * S) ^ k`; R¹S = −T and R⁴S = −[[1, 0], [φ, 1]] by `decide`-free matrix arithmetic (`Matrix.trace_fin_two`, `φ² = φ + 1`); the k-th powers of a unipotent matrix are explicit; `Finset.Icc 1 12` is a finite case split if L prefers.

## 5. Intended Lean statement

**Prose.** (i) The set of traces of the words (1^k) and (4^k), 1 ≤ k ≤ 12, is exactly {2, −2}; and each of these words is parabolic: |tr| = 2 and it is neither 1 nor −1. (ii) S is elliptic: |tr S| < 2 and S is neither 1 nor −1.

```lean
/-- RA-050a-attr-ce — Rem 5.7, corrected B1-PUB l. 1646: `±2` are the traces of the parabolic
constant words `(1^k)`, `(4^k)` at the census depth `1 ≤ k ≤ 12` — the set of their traces is
`{2, −2}`, sign-distinguished — and each is parabolic (`|tr| = 2`, not `±1`; l. 1159–1160). -/
theorem ra_050a_attr_ce_constant_words :
    {t : ℝ | ∃ a ∈ ({1, 4} : Finset ℕ), ∃ k ∈ Finset.Icc 1 12,
        (word (List.replicate k a)).trace = t} = {2, -2} ∧
      ∀ a ∈ ({1, 4} : Finset ℕ), ∀ k ∈ Finset.Icc 1 12,
        |(word (List.replicate k a)).trace| = 2 ∧
          word (List.replicate k a) ≠ 1 ∧ word (List.replicate k a) ≠ -1 := by
  sorry

/-- RA-050a-attr-ce — Rem 5.7, corrected B1-PUB l. 1645: `S`, of trace `0`, is elliptic
(`|tr| < 2`, not `±1`; l. 1159–1160). -/
theorem ra_050a_attr_ce_elliptic_S : |S.trace| < 2 ∧ S ≠ 1 ∧ S ≠ -1 := by
  sorry
```

Why this form is the sentence's: the sentence attributes values to sources, so each theorem names a source (the constant words; S) and asserts what the sentence says of it (its traces; parabolic / elliptic). The set equation is the sign-distinguished "±2" exactly — both values, and nothing else from these words. Overlap with the neighbour: none — `ra_050a_printed` states that integer traces of words of syllable count ≤ 12 lie in {0, 2, −2}, that S has trace 0, and that some word has trace 2 and some −2; it names no word and says nothing parabolic or elliptic. `|(word …).trace| = 2` in (i) is implied by the set equation and is kept beside the non-identity halves so that "parabolic" reads as the trichotomy defines it. Line check (the brief's script): `0 Lean line(s) over 100 code points`.

## 6. What the leg does not claim

- Not that the realized integer traces of the census are 0, ±2, nor that S has trace 0: `ra_050a_printed`; nor the whole-group set {0, 2, −2}: `ra_050a_int_traces` (signed, beyond).
- Not the census numbers 22,369,620 and 182,474 (l. 1644–1645): computed (RA-050b).
- Not "no hyperbolic class at that depth has an integer trace" (l. 1646–1647): immediate from `ra_050a_printed` (an integer trace of such a word lies in {0, ±2}, so it is not above 2 in absolute value), and carried there.
- Not "at every depth none has [18, Corollary 3.4]", nor "a consequence of published work that [18, §3.1] credits, with an elementary proof there" (l. 1647–1649): a cited result; its formal counterpart is the neighbour's beyond theorem `ra_050a_int_traces`, which this leg does not restate.
- Not "§11.1 states why no census could show it" (l. 1649): pointer prose.
- Not the per-k sign pattern tr = 2·(−1)^k (recorded in §3, not printed), nor that the constant words are the only words with trace ±2 (§3), nor any k > 12.

## 7. Status

SPEC-DRAFT 2026-11-24T13:11:49Z

V1: V1-GREEN 2026-11-24T13:22:28Z — the set of traces of `word (List.replicate k a)`, a ∈ {1, 4}, 1 ≤ k ≤ 12, equals {2, −2} and each is parabolic: the page's l. 1646 attribution, sign-distinguished as the census convention (l. 282–283, l. 1635–1636) prints ±2, range k at the census depth (l. 1643, l. 1647), per-k sign and exclusivity rightly not stated; `elliptic_S` is the added word elliptic of l. 1645, printed content of the same corrected sentence; parabolic/elliptic as the trichotomy l. 1159–1160 with PSL identity = ±1; five definitions + the open line byte-identical to Golden l. 42, 47, 50, 53, 56, 69 and each the paper's object ((5.2), (5.16), (5.17)); no hypothesis; locus right; smallest level k = 1 holds (both −2, parabolic), k = 2 holds (both +2), all k ≤ 12 hold; parse: 0 Lean line(s) over 100 code points. Reasoning: `_V1-RA-CorrectedRemarks.md`.
V2: V2-GREEN 2026-11-24T13:39:08Z — ra_050a_attr_ce_constant_words, ra_050a_attr_ce_elliptic_S and the definitions RMat, S, T, R, word with the open scoped line (byte-identical to Golden l. 42, 47, 50, 53, 56, 69) each say what corrected Remark 5.7 added at l. 1645–1646 (sha256 4d107d33), no stronger, no weaker; signed with the unit, statement_sha256 bc9a3c8d…3f69, report specs/_V2-RA-CorrectedRemarks.md
