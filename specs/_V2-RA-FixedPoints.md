edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · pdf e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f · 2026-11-23T18:20:31Z

# V2 — statement fidelity, unit RootAtlas.FixedPoints (leg RA-095a-fp)

Brief: Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/FixedPoints/SEAT-V2.md (sha256 6ab589fe63954697…, checked at 2026-11-23T18:20:26Z). Opened 2026-11-23T18:20:31Z.

## Reading notes

- V1 text reached me at 2026-11-23T18:21:23Z: reading `RootAtlas/FixedPoints/BUILD-LOG.md` (the L seat's log, opened for build state), its line "`specs/RA-095a-fp.md`, last `V1:` line at l. 150 … its verdict word is green". Seen BEFORE my judgment formed (I had read the page, the spec prefix, Challenge.lean and the yaml; no V1 reasoning was seen, only that one word). Logged here as the brief asks.
- `Solution.lean`: does not exist at 2026-11-23T18:21:23Z (`ls` → No such file or directory); not opened.
- Neighbour read first (18:20:41Z): `RootAtlas/Cyclotomic/Challenge.lean` l. 262–305 and `specs/_V3-RA-Cyclotomic.md` §1.4 (finding at l. 80). Its signature taken as no evidence; this unit is read against the page.
- Verdict-token count before reading the unit's files whole (18:20:41Z): `Challenge.lean:0`, `formalization.yaml:0`.
- Spec read only through `awk '/^V1:/{exit} {print}'`; `_V1-RA-FixedPoints.md` not opened.
- Brief-header check: the body names no unit, module, file or digest outside the header's set and the dispatch prompt — `Cyclotomic` is named in the seat line and §"What this unit is" as the reopened neighbour, the same as the spec's `reopens:` header. No mismatch.

## The page (frozen copy `4467dd95…`, read by `sed -n`)

- l. 3018: ∂ℍ = ℝ ∪ {∞}, "a set on which the group acts".
- l. 3022–3024, (9.3): T = (1 1; 0 1), A = (2 1; 1 1), T⁻¹AT = (1 1; 1 2).
- l. 3026–3032: "the two matrices of (9.3) lie in one conjugacy class of PSL(2, ℤ) and both / have trace 3, while their fixed-point pairs are" (9.4) {φ, −φ⁻¹} and {½(−1+√5), ½(−1−√5)} "respectively."
- §1.5 l. 280–282: traces up to sign, PSL(2, ℝ); l. 291–292: φ = ½(1 + √5).
- Served pdf p. 72 holds (9.3), the class/trace sentence, (9.4) and "respectively" (render: `scratch/V2/served-pdf-render.txt`, a render of the served pdf, rebuilt by `pdftotext -layout qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf <out>`, pdf sha256 `e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f`; not for any commit).
- By hand: A acts by z ↦ (2z + 1)/(z + 1); a finite fixed point solves z² − z − 1 = 0 (z = −1 goes to ∞), roots φ and ψ = ½(1 − √5) = −φ⁻¹; ∞ ↦ 2. T⁻¹ = (1 −1; 0 1), T⁻¹AT = (1 1; 1 2) acts by z ↦ (z + 1)/(z + 2); fixed ⇔ z² + z − 1 = 0, roots ½(−1 ± √5); ∞ ↦ 1. The printed clause is true as printed.

## Probe (scratch only, `scratch/V2/probe.lean`, `probe3.lean`, importing the built `RootAtlas.FixedPoints.Challenge`)

- `probe.lean` (18:21:52Z–18:22:14Z): by `rfl` — the instance `MulAction (GL (Fin 2) ℝ) (OnePoint ℝ)` found by inference IS `OnePoint.instGLAction`; `(A : Matrix (Fin 2) (Fin 2) ℤ) = !![2, 1; 1, 1]`; `(T : Matrix …) = !![1, 1; 0, 1]`; the coercion ℝ → `OnePoint ℝ` is `OnePoint.some`; `-Real.goldenRatio⁻¹` is `-(Real.goldenRatio⁻¹)`. `#print ra_095a_fp_A` under `pp.explicit` shows the instance term `@OnePoint.instGLAction Real Real.instField Real.decidableEq` and `MulAction.fixedBy` read on the type `OnePoint Real`. (The file's later examples failed on tactic form only and were redone in `probe3.lean`.)
- `probe3.lean` (18:23:44Z–18:23:48Z, `lake env lean`, exit 0, no message): the GL entries of `mapGL ℝ A` are (2 1; 1 1); `T⁻¹ * A * T` has the integer entries (1 1; 1 2) (the first conjunct of `ra_095a_fp_conj`) and `mapGL ℝ` of it the real entries (1 1; 1 2); `mapGL ℝ A • ∞ = 2` and `mapGL ℝ (T⁻¹ * A * T) • ∞ = 1` (∞ fixed by neither); φ and −φ⁻¹ are fixed by `mapGL ℝ A`; ½(−1 ± √5) are fixed by `mapGL ℝ (T⁻¹ * A * T)`; negative control: φ is NOT fixed by `mapGL ℝ (T⁻¹ * A * T)` — the two right-hand sides are not interchangeable, so each theorem sees which matrix it is about. `tools/waitlean.sh` cleared with no wait before each run.
- Statement text vs spec §5: comment- and docstring-stripped comparison (`scratch/V2/cmp.py`) — 16 code lines each, equal `True`. Challenge has no `axiom`, `native_decide`, `set_option` (count 0).

## Per-theorem and per-definition table

| Declaration | Page (l.) | Lean | Hypotheses / domain / convention | Definitional accident? | Verdict |
|---|---|---|---|---|---|
| `RootAtlas.FixedPoints.A` (def) | (9.3) l. 3023: A = (2 1; 1 1) | `⟨!![2, 1; 1, 1], det proof⟩ : SL(2, ℤ)` | Printed entries, read at the pin by `rfl`; the subtype adds det = 1 only, which the page's PSL(2, ℤ) (l. 3026) requires. Carries nothing about fixed points. | None: the paper's object, not a neighbour that eases the theorem. | V2-GREEN |
| `ra_095a_fp_A` | l. 3018, 3026–3032: the fixed-point pair of A on ℝ ∪ {∞} is {φ, −φ⁻¹} (first of "respectively") | `MulAction.fixedBy (OnePoint ℝ) (mapGL ℝ A) = {↑φ, ↑(−φ⁻¹)}` | No hypothesis. Domain ∂ℍ = `OnePoint ℝ`, ∞ included. Action: mathlib's `OnePoint.instGLAction` (via `equivProjectivization`, `t ↦ [t, 1]`, `∞ ↦ [1, 0]`; `smul_some_eq_ite` / `smul_infty_eq_ite` are z ↦ (az + b)/(cz + d) and ∞ ↦ a/c), read at `ProjectiveLine.lean:128` at mathlib `db584cd6`; `mapGL ℝ` = `toGL ∘ map (algebraMap ℤ ℝ)` (entrywise cast, `GeneralLinearGroup/Defs.lean:284`). The whole fixed set is equated with the printed pair, so ∞ ∉ fixed set is stated. φ = `Real.goldenRatio` = (1 + √5)/2. | None: A is a term; the action is the Möbius action; the coercion is `OnePoint.some`; `fixedBy` is read on `OnePoint ℝ`. The hard step (fixed-point equation, ∞ excluded) is the proof's, not a hypothesis. | V2-GREEN |
| `ra_095a_fp_conj` | (9.3) l. 3024 and l. 3026–3032: T⁻¹AT = (1 1; 1 2); its pair is {½(−1+√5), ½(−1−√5)} (second of "respectively") | `↑(T⁻¹ * A * T) = !![1, 1; 1, 2] ∧ fixedBy (OnePoint ℝ) (mapGL ℝ (T⁻¹ * A * T)) = {↑((−1 + √5)/2), ↑((−1 − √5)/2)}` | No hypothesis. T = mathlib's `ModularGroup.T`, `coe_T = !![1, 1; 0, 1]` read at the pin (`SpecialLinearGroup.lean:829–841`); T⁻¹ the group inverse in SL(2, ℤ). The second matrix is the product as the page names it, with the printed entries as a conjunct (printed in (9.3), so not stronger than the page). Same action, domain and whole-set reading as above. | None (negative control: φ is not fixed by this matrix). | V2-GREEN |

**Sign convention.** The page's group is PSL(2, ℤ) with traces up to sign (§1.5 l. 280–282; l. 3026). The statement stands on SL(2, ℤ) lifts mapped to GL(2, ℝ). The fixed set stated is the PSL object: `mapGL ℝ (−M) = (−1)·mapGL ℝ M`, and the action is through `ℙ¹(ℝ)` (`instGLAction` is `(equivProjectivization K).mulAction`), on which the scalar −1 acts trivially — so `fixedBy` of the two lifts of one PSL element agree, and the printed lifts lose nothing. Not a clause of the page, not stated, correctly so.

**Respectively.** First pair ↔ A, second ↔ T⁻¹AT: the theorems carry them in the page's order.

## Level reading

`not quantified over the level` — the clause names two fixed integer matrices; no q, p or level ranges in l. 3018–3032 (the q ≥ 3 of (9.1) is not in this clause).

## Rules carried

- "Not specced, by the record": the spec prefix makes no such claim — `/usr/bin/grep -c -i -E 'print-only|not in the record|not specced'` on the spec prefix reads 0; grep over the record roots not triggered.
- Moved draft: the spec cites the frozen copy by digest `4467dd95…`, unchanged; its quotes stand at l. 3027 ("have trace $3$, while their fixed-point pairs are") and l. 3032 ("respectively. So “the endpoint is …", source quote marks straight) by `/usr/bin/grep -n -F`.
- Docstrings: the module docstring names the spec by path (`specs/RA-095a-fp.md §5`); no verdict token (counts 0 above); theorem locus lines l. 3026–3032 and l. 3022–3032, def locus l. 3023, pdf p. 72 — each matches the page.

## Drift

None.

## Verdict

**V2-GREEN** — `RootAtlas.FixedPoints.A`, `ra_095a_fp_A`, `ra_095a_fp_conj`.

## Signature

Recomputed at 2026-11-23T18:25:06Z: `shasum -a 256 Challenge.lean` = `4876a19a163732fad02238d03e772c881d7ec6de77b23656008a4520b83c7830`, equal to `statement_sha256_draft`. Appended to `formalization.yaml` after `statement_sha256_draft:`:

```
statement_sha256: "4876a19a163732fad02238d03e772c881d7ec6de77b23656008a4520b83c7830"
v2_signed: "2026-11-23T18:25:06Z"
```

## Scan (2026-11-23T18:25:09Z, the brief's self-scan on the three written files)

```
<repo>/specs/_V2-RA-FixedPoints.md:0
<repo>/RootAtlas/FixedPoints/formalization.yaml:0
<repo>/specs/RA-095a-fp.md:0
```
(exit 1, clean.)

## Files written

- `lean-papers/specs/_V2-RA-FixedPoints.md` (this file)
- `lean-papers/RootAtlas/FixedPoints/formalization.yaml` — two lines appended (`statement_sha256`, `v2_signed`)
- `lean-papers/specs/RA-095a-fp.md` — one `V2:` line appended as the last line
- scratch (not for commit): `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/FixedPoints/scratch/V2/` — `probe.lean`, `probe1.log`, `probe2.lean`, `probe2.log`, `probe3.lean`, `probe3.log`, `cmp.py`, `spec-prefix.txt` (the spec above its first `V1:` line), `served-pdf-render.txt` (render of the served pdf, see above)

Closed 2026-11-23T18:25:16Z.

Erratum (2026-11-23T18:25:25Z): the V1 exposure note's clock 18:21:23Z is the clock of writing the note; the BUILD-LOG line was printed at 2026-11-23T18:21:17Z (the `date -u` of that same command). Order unchanged: before my judgment formed.
