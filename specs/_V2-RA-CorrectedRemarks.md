edition_read: 4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741 · pdf cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a · 2026-11-24T13:35:18Z

# V₂ — statement fidelity, unit RootAtlas.CorrectedRemarks (RA-046-rem-ce · RA-050a-attr-ce · RA-085a-exact-ce)

- Seat: V₂ reader, fresh context, a leaf; brief `atlas-lean/units/CorrectedRemarks/SEAT-V2.md`, sha256 `f8c4579ed0be47cbcd3e5281ffdd2b655a3680f9acfed5dfb899d4c649d8fc41` (checked at 13:35Z, prefix as given).
- Opened 2026-11-24T13:35:18Z. `Solution.lean` absent from `lean-papers/RootAtlas/CorrectedRemarks/` at 13:35:18Z and again at 13:36:58Z and 13:38:59Z (the directory holds `BUILD-LOG.md`, `Challenge.lean`, `comparator.json`, `formalization.yaml`); not opened.
- Second source reading (before the return), 2026-11-24T13:40:58Z: `B1-PUB.md` `4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741` · pdf `cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a` · `Challenge.lean` `bc9a3c8d42cec16b0d314b0e1c7603d35451a01e30b6debf3c6d122989563f69` — all unchanged; `Solution.lean` still absent.
- Statement file read: `RootAtlas/CorrectedRemarks/Challenge.lean`, sha256 `bc9a3c8d42cec16b0d314b0e1c7603d35451a01e30b6debf3c6d122989563f69` at 13:35:18Z and 13:38:59Z — equal to `statement_sha256_draft:`.

## Order of reading

The served passages first (corrected source l. 1440–1545, 1544–1575, 1615–1660, 2545–2612; defining loci l. 278–286, 1150–1162, 1408–1422, 1586–1594), with the served-vs-corrected `diff` of the three loci (corrected against `editions/B1-PUB-served-source-4467dd95.md`) to see what each sentence added; then the three specs, each by `awk '/^V1:/{exit} {print}'`; then the unit summary; then `Challenge.lean` and the neighbours' theorems (`EvenStages` l. 185, `Golden` l. 255, l. 350).

What the corrected edition added, by my own `diff` (13:35Z): Remark 5.4 — "every integer trace above $2$ is at least $3 > 2\sqrt2$" (l. 1521) and the parity, which "only widens the" (l. 1522) margin "from $3 - 2\sqrt2$ to" (l. 1523) (5.14), at p = 2; "an obstruction is needed, since $3 < 2\sqrt3$" (l. 1525) at p = 3; the closing "One comparison is settled by size and the other by an obstruction" (l. 1527). Remark 5.7 — the attributions "$0$, the trace of the elliptic $S$" (l. 1645) and "$\pm 2$, the traces of the parabolic constant words $(1^k)$ and $(4^k)$" (l. 1646), then the clause that no hyperbolic class at the census depth has an integer trace (l. 1646–1647, paraphrased) and the cited "at every depth none has" (l. 1647). §7 — the exact value t^σ = 2 − 2√5 before the decimal (l. 2606), which gains an ellipsis.

## Per-theorem verdicts

| theorem (Challenge l.) | page (corrected l., `4d107d33`) | hypotheses · domain · sign · quantifiers · trap · added-content | verdict |
|---|---|---|---|
| `ra_046_rem_ce_int_side_ge_three` (91) | "every integer trace above $2$ is at least $3 > 2\sqrt2$" (l. 1521), the p = 2 integer side = Γ0(2) (Step 1, l. 1493) | closed, no hypothesis. Domain: Θ of mathlib's `Gamma0 2` mapped into SL(2,ℝ) — the paper's Γ0(2) (lower-left ≡ 0 mod 2, §3.1); probe: (5.10) `[[1,1],[2,3]]` lies in it and 4 lies in the mapped Θ, so the clause is about a populated set and the right group. Sign: up to sign (l. 282), `2 < t` on the symmetric set — Γ0(2) contains −1, so no value is gained or lost by the choice. Trap: no parity hypothesis; the bound rests on integrality, which is exactly the page's "no obstruction is needed". Added content: the size clause, no more. | **V2-GREEN** |
| `ra_046_rem_ce_p2_reals` (100) | "$3 > 2\sqrt2$" (l. 1521); "from $3 - 2\sqrt2$ to" (l. 1523) $4 - 2\sqrt2$ | real numbers, no sign. 2√2 < 3 is the printed inequality; 0 < 3 − 2√2 is the from-end being a margin (positive); 3 − 2√2 < 4 − 2√2 is "widens". Elaborated types all ℝ (`pp.numericTypes`). Trivial arithmetic, as the page's real content is; not a definitional accident. Nothing beyond the sentence; the decimal 1.1716… stays the neighbour's. | **V2-GREEN** |
| `ra_046_rem_ce_parity_margin` (109) | the parity of Lemma 5.2(b) "only widens the" (l. 1522) margin "from $3 - 2\sqrt2$ to" (l. 1523) $4 - 2\sqrt2$ (5.14) | closed; same domain and sign as above. Reading: the parity's contribution is the certified bound — no odd trace, so every trace above 2 is ≥ 4 — and the sentence's from-end 3 − 2√2 is itself a certified margin (3 is not a trace of Γ0(2)), so the to-end is read the same way. That 4 is realized is printed in Step 1 ("is at least $4$; and $4$ is realized, by", l. 1494), not in this sentence, and a parity cannot certify it; the statement states the bound and no realization — no stronger than the sentence, and no weaker than what the parity is credited with. Trap: the parity is the proof's, not a hypothesis. | **V2-GREEN** |
| `ra_046_rem_ce_p3_real` (117) | "At $p = 3$ an obstruction is needed, since $3 < 2\sqrt3$" (l. 1525) | real, no sign: `(3 : ℝ) < 2 * √3`. The modal word needed has this inequality as its formal residue; the non-residue exclusion of 3 is unchanged text (RA-045) and is not restated. | **V2-GREEN** |
| `ra_050a_attr_ce_constant_words` (127) | "and $\pm 2$, the traces of the parabolic constant words $(1^k)$ and $(4^k)$" (l. 1646), within "Over all cyclically reduced words of syllable length $\le 12$" (l. 1643) | closed. Domain: `word (List.replicate k a)`, a ∈ {1, 4}, k ∈ [1, 12] — the constant cyclic words (a^k) of (5.17) at the census depth; k ≥ 1 is the syllable count's range (k = 0 would be the identity, trace 2, not parabolic — correctly excluded). Sign: the census is sign-distinguished (l. 282–283, l. 1635–1636), so ±2 is both values: set equality `= {2, −2}` (⊆ each is ±2; ⊇ both signs occur). Probe: R·S = −T and tr word [1] = −2 in this model; the ⊇ half rests on `word` being the printed unnormalized product W = R^{a₁}S⋯ (5.17), which it is. "parabolic" = `|tr| = 2 ∧ ≠ 1 ∧ ≠ −1`, the trichotomy for non-identity elements of PSL (l. 1159–1160), PSL's identity being ±1. Not read in: exclusivity, the per-k sign, any k > 12 — none printed. The colon clause (no hyperbolic class at the census depth has an integer trace, l. 1646–1647) follows at once from the neighbour's `ra_050a_printed` (integer traces of such words lie in {0, ±2}), so leaving it unstated drops no new content. | **V2-GREEN** |
| `ra_050a_attr_ce_elliptic_S` (139) | "the realized integer traces of $G(5)$ are $0$, the trace of the elliptic $S$," (l. 1645) | closed; `|S.trace| < 2 ∧ S ≠ 1 ∧ S ≠ −1` — the added word elliptic read by the trichotomy (l. 1159); the value tr S = 0 is the neighbour's and is not restated. It belongs to the row: it is the same added sentence's other attribution. | **V2-GREEN** |
| `ra_085a_exact_ce_four_phi` (149) | "one has $t^\sigma = 2 - 2\sqrt5 = -2.472135955\ldots$" (l. 2606); t^σ: "let $t^\sigma$ denote the trace read at the second real place of $K$" (l. 2587); K = ℚ(√5), "let $\sigma$ be its nontrivial automorphism" (l. 2560); t ∈ ℤ[φ] (l. 2560–2561) | σ read on ℤ-coordinates: x + yφ ↦ x + yψ — the second real place of K on ℤ[φ] (σ sends √5 ↦ −√5, so φ ↦ ψ = (1 − √5)/2; probe: `ψ = Real.goldenConj` and `ψ = (1 - √5)/2` by `rfl`). The existence conjunct makes the universal clause a claim about a value rather than a vacuous one; it is what the printed equality for t^σ presupposes and adds no new claim. Hypothesis `x + yφ = 4φ` is the coordinate reading of the printed t = 4φ (l. 2606), not an assumption of the hard step: uniqueness of (x, y) = (0, 4) is the proof's (irrationality of φ), and 4ψ = 2 − 2√5 is the conclusion. Sign: the printed t = +4φ. Decimal, |t^σ| > 2, L totally real stay the neighbour's. | **V2-GREEN** |

## Per-definition lines (each `diff`ed by me, 2026-11-24T13:36Z, against the neighbour's `Challenge.lean` line; each exits 0, prints nothing)

- `realizedTraceSet` (l. 50–52) vs `EvenStages` l. 50–52: identical. **Paper's object, or a neighbour that makes the theorem easier?** The paper's: "Traces are taken up to sign throughout" (l. 282) and Θ(G) "the set of traces realized by a group" (l. 284) — exactly {t | some g ∈ G has tr g = ±t}, adding and dropping nothing. **V2-GREEN.**
- `RMat` (l. 58) vs `Golden` l. 47: identical. The ambient real 2 × 2 matrices of (5.2) (l. 1416–1420); an abbreviation with no content. **V2-GREEN.**
- `S` (l. 64) vs `Golden` l. 50: identical, `!![0, -1; 1, 0]`. The paper's S of (5.2), entry for entry. **V2-GREEN.**
- `T` (l. 70) vs `Golden` l. 53: identical, `!![1, φ; 0, 1]`. The paper's T of (5.2) at q = 5 with λ₅ = φ ((5.15), l. 1540); probe: `φ = Real.goldenRatio` by `rfl`. **V2-GREEN.**
- `R` (l. 76) vs `Golden` l. 56: identical, `T * S`. The paper's R = TS of (5.16) (l. 1548). **V2-GREEN.**
- `word` (l. 83) vs `Golden` l. 69: identical, `(w.map fun a => R ^ a * S).prod`. The paper's W = R^{a₁}S R^{a₂}S ⋯ R^{a_k}S (5.17) (l. 1552), in printed order and unnormalized — not the sign-normalized blocks M_a = ±R^aS of Theorem 5.5's proof, which would make every constant word's trace +2 and is not used. A list is a representative of its cyclic class; the constant words are rotation-invariant, so no class choice enters. **V2-GREEN.**
- `open scoped goldenRatio MatrixGroups UpperHalfPlane` (l. 40) vs `Golden` l. 42: identical. Supplies φ and ψ as mathlib's golden ratio and its conjugate (probe, `rfl`). **V2-GREEN.**

Also by me: each of the five Golden names occurs exactly once as a declaration in each file (`/usr/bin/grep -c`, 1/1), and `Challenge.lean` declares nothing else (no `variable`, `axiom`, `instance`, `notation`, `local`, `attribute`, `set_option`): the six definitions, the `open scoped` line, the namespace and the seven theorems.

## Drift

None. Every theorem and every definition reads `V2-GREEN`. No `V2-CC`: each added sentence is true and none is vacuous (the trace-set clauses range over a populated set, by the probe; the §7 clause carries its existence conjunct).

## Signature

`shasum -a 256 RootAtlas/CorrectedRemarks/Challenge.lean` at 2026-11-24T13:39:08Z = `bc9a3c8d42cec16b0d314b0e1c7603d35451a01e30b6debf3c6d122989563f69` = `statement_sha256_draft:`. Appended after that line of `formalization.yaml`:

```
statement_sha256: "bc9a3c8d42cec16b0d314b0e1c7603d35451a01e30b6debf3c6d122989563f69"
v2_signed: "2026-11-24T13:39:08Z"
```

Each of the three specs gained one `V2: V2-GREEN 2026-11-24T13:39:08Z — …` line as its last line.

## Elaboration (scratch)

`Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/CorrectedRemarks/scratch/V2/probe.lean` (sha256 `c746acc7bdd31f86a0043741af0657d3cede41f6bddbdce63217860e97b4ce82`): the six definitions and seven statements copied, plus probes — `φ = Real.goldenRatio`, `ψ = Real.goldenConj`, `ψ = (1 - √5)/2` (all `rfl`); `M510 = [[1,1],[2,3]] ∈ Gamma0 2`; `(4 : ℝ) ∈ realizedTraceSet ((Gamma0 2).map …)`; `R * S = -T`; `(word [1]).trace = -2`; `#check` with `pp.numericTypes` of three statements. `pgrep -f 'check[.]sh'` and `pgrep -f 'k-run[.]sh'` printed nothing at 13:36:58Z, 13:37:44Z and 13:38:00Z; `tools/waitlean.sh` logged no wait (`scratch/V2/waits.log` not created). Third run 13:38:00Z–13:38:05Z: exit 0, no error, 7 warnings "declaration uses `sorry`" (one per statement). Output `scratch/V2/probe.out`. The first two runs (13:37:18Z, 13:37:44Z) failed only inside my own probe of the 4 ∈ Θ example (a tactic of mine, not a statement); the statements elaborated in every run.

## Cordon disclosure

- The V₁ report `specs/_V1-RA-CorrectedRemarks.md` and the `atlas-lean/re-read/` record were not opened. No line below a spec's `V1:` line was read: specs were read only by `awk '/^V1:/{exit} {print}'`, and the `V2:` appends were written with `printf >>`, no read of the tails.
- What reached me anyway, at 2026-11-24T13:35–13:36Z, **before my judgment formed**: the RA-046-rem-ce spec's §3 and §5 (above its `V1:` line) and the unit summary `_UNIT-RA-CorrectedRemarks.md` (open to me) both state that V₁ ruled at 13:22:28Z for the bound reading of `ra_046_rem_ce_parity_margin` over the first draft's `IsLeast … 4` (with V₁'s gist: the widening is the parity's, a parity certifies the bound only, the from-end 3 − 2√2 is itself a certified margin), and that the leg was repaired at M-2. The unit summary also notes the open question whether `ra_050a_attr_ce_elliptic_S` belongs to the row. My reading of l. 1522–1524 agrees with the bound reading on the page's own words (above); I name the order because it preceded my judgment.

## Notes for the dispatching hand

- **The frozen copy now exists.** The brief (13:35Z) says no frozen copy of the corrected edition exists under `atlas-lean/editions/`; at 13:35Z the directory held `B1-PUB-served-source-4d107d33.md` (mtime Nov 24 13:19), sha256 `4d107d3373891121afc8f5eeeeaf55d674928aefb41732d579668986316ea741` — byte-identical to the live source by digest. I read the live path, as the brief says. The specs' headers ("no frozen copy of this edition exists yet") predate it.
- **Print-only greps move by one.** Because the frozen copy now sits under the editions root, each print-only count of the unit summary (13:12:18Z) grows by one hit at 13:38:23Z: "One comparison is settled by size" 2 (corrected source l. 1527 and its frozen copy l. 1527 — still the print as its only record); "Two computations reached this" 5; "neither case generalises to the other for free" 6; "a single sentence covering both cases" 5; "states why no census could show it" 3. Roots: `Orchestrator/Papers/B1/` and `…/atlas-lean/editions/`, binary `/usr/bin/grep -rn -F`. Each confirms the specs' §6 standing (prose carried by nothing formal).
- **Page dump:** `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/CorrectedRemarks/scratch/V2/pdf.txt` is a render of the served pdf (sha256 `cd949595e58ae4332828abff010b6f45c5867ebcedbcaa3d999d43cd2117f29a`), rebuilt by `pdftotext -layout qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf <scratch>/V2/pdf.txt` (run from `<projects>/`); it stays out of the commit. The three corrected sentences stand on its physical pages 38 (Remark 5.4), 41 (Remark 5.7) and 63 (§7, "𝑡𝜎 = 2 − 2√5 = −2.472135955 …").

## Quoted runs

Each `1` by `/usr/bin/grep -c -F` on the corrected source at 2026-11-24T13:38:17Z: l. 1521, l. 1523, l. 1525, l. 1645, l. 1646, l. 2606, l. 2587, l. 282, l. 1159, l. 1592, l. 1643, l. 2560, l. 1494 (the runs quoted in the table above). Every $-bearing quoted run in this report re-counted `1` at 2026-11-24T13:40:40Z (extracted from this file by `perl`, counted by `/usr/bin/grep -c -F`); runs that had failed that count (one spanning two physical lines, two not unique) were rewritten as paraphrase before the return.

## Scan

Self-scan, the brief's command over the five written files, 2026-11-24T13:40:58Z (a clean scan exits 1; it exited 1):

```
<repo>/specs/_V2-RA-CorrectedRemarks.md:0
<repo>/specs/RA-046-rem-ce.md:0
<repo>/specs/RA-050a-attr-ce.md:0
<repo>/specs/RA-085a-exact-ce.md:0
<repo>/RootAtlas/CorrectedRemarks/formalization.yaml:0
```

## Files written

- `lean-papers/specs/_V2-RA-CorrectedRemarks.md` (this report)
- `lean-papers/RootAtlas/CorrectedRemarks/formalization.yaml` (the two signature lines, appended)
- `lean-papers/specs/RA-046-rem-ce.md`, `lean-papers/specs/RA-050a-attr-ce.md`, `lean-papers/specs/RA-085a-exact-ce.md` (one `V2:` line each, appended)
- scratch, outside the commit's paths: `…/atlas-lean/units/CorrectedRemarks/scratch/V2/probe.lean`, `probe.out`, `pdf.txt` (render of the served pdf)
