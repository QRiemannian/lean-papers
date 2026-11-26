# RA-044 · implementation A (method 1)

**Paper.** *The Root Atlas of the Modular Neighborhood* — served source `Orchestrator/Papers/B1/draft/B1-PUB.md`,
sha256 `4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5`; served pdf
`qriemannian-site/public/pdfs/root-atlas-modular-neighborhood.pdf`, sha256
`e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f` (both checked before this program was written).
Brief: `atlas-lean/computations/BRIEF-2026-11-23-computed-legs.md` (sha256 `e2e79a6b…ffa59e`), seat c2a (family C2, side a).

## The printed claim (quoted exactly from `B1-PUB.md`)

Lines 1431–1434:

    *Verification.* Every trace of $G(4)$ was found to be an integer or an integer multiple of $\sqrt2$
    over all cyclically reduced words of syllable length $\le 8$ — exhaustive at that depth, $335$
    distinct traces — and likewise for $G(6)$ with $\sqrt3$ at syllable length $\le 7$, $2{,}125$
    distinct traces [App. A].

## The quantities, and where they were pinned

- **Words.** G(q) = ⟨S⟩ ∗ ⟨R⟩, R = TS of order q (5.16); a cyclically reduced word of syllable count k is
  (R^a₁S)(R^a₂S)…(R^a_kS), a_i ∈ {1, …, q−1} (5.17). All (q−1)^k such words for k = 1 … K are enumerated
  (9,840 at q = 4, K = 8; 97,655 at q = 6, K = 7).
- **"Distinct traces".** Sign-distinguished, by §1.5 (l. 280–281: "the census counts reported in §5 and Appendix A are
  … sign-distinguished"). The words alone give **332** and **2,120**; the printed 335 and 2,125 are reached exactly
  when the trace values of the elliptic rotation classes R^a (a = 1 … q−1) are counted too — the convention the paper
  states at Cor 5.6's Verification (l. 1625–1627: "sign-distinguished, with the five rotation traces 0, ±φ, ±φ⁻¹, the
  convention of Remark 5.7") and cites for this very G(6) census at §8.4 (l. 2850–2851, "sign-distinguished as in
  Remark 5.7"). That convention is the pin; the output prints both counts so the pin is visible. (Adding the identity
  class, trace 2, changes nothing: ±2 already occur among the words.)
- **"An integer or an integer multiple of √p"** = the trace a + b√p has ab = 0.

## Method (method 1: words over ℤ[√2], ℤ[√3])

Exact arithmetic: every matrix entry is an integer pair (x, y) = x + y√m (m = 2 at q = 4, m = 3 at q = 6), S, T with
λ = √m, R = TS (asserted R^q = −I). A depth-first product enumerates every word; for each, the determinant is checked
to be exactly 1 and the trace pair recorded. Up-to-sign classes use the exact sign of x + y√m.

**Internal cross-check (named):** each word is also multiplied in floating point alongside the exact product and the two
traces compared (max relative deviation 6.3·10⁻¹⁶ and 5.5·10⁻¹⁶). Second check: the re-run of the reused `run_census.py`
(numpy, int64) gives the same words-only counts, 332 and 2,120.

## Reuse

- `census.py` (sha256 `278a3df45cd7b2e39b8085a370db7512578c366fe75902f7544c6b3c7f8175f4`) and `run_census.py` (sha256 `56447f27e82b4fcd5afa0f08c5eb04e0939ef3033f70bf1584018786b8adeeea`) — read whole, copied to
  `reused/`, re-run (`reused/run_census.out.txt`). `run_census.py`'s first line inserted a path to a scratch folder that
  no longer exists; in the copy that one line is replaced by an insert of the file's own folder (copy sha256 `9e7153d98504430a8c428b5764a4361616801b5142e90cfd92600b64936543cc`); no
  other change. Its G4 / G6 words-only counts (332, 2,120 signed; 294, 1,928 up to sign) match `compute.py`. Its G5
  line is outside this leg. `compute.py` is written fresh and does not import them.

## What a reader should not take from this program

- The census is a control on (5.3)/(5.4), which the paper proves for the whole group (Remark 5.1); this program
  checks the census, not the theorem.
- The match of 335 / 2,125 depends on the rotation-class convention named above; under the words-only reading the
  counts are 332 / 2,120.
- No correction candidate bears on these lines.

## How to run

```
cd <repo>/computations/RA-044/impl-a
nice -n 10 /opt/homebrew/bin/python3 -I compute.py
```

No input, no network. Python 3.14.4; mpmath 1.3.0 where imported; standard library otherwise.
Pinned run: `output.txt` (first line `Mon Nov 23 10:44:33 UTC 2026`); **measured wall-clock 0.18 s**.

## Verdict per printed value (from `output.txt`)

| printed value | printed | computed | verdict |
|---|---|---|---|
| every trace in Z u sqrt2.Z (syllable <= 8) | yes | yes | REPRODUCES |
| distinct traces | 335 | 335 (words only 332) | REPRODUCES |
| every trace in Z u sqrt3.Z (syllable <= 7) | yes | yes | REPRODUCES |
| distinct traces | 2,125 | 2,125 (words only 2,120) | REPRODUCES |

**Summary line:** `RA-044 impl-a: 4 values · 4 reproduce · 0 differ · 0 undetermined`
