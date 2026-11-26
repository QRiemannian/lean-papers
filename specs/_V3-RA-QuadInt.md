edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T17:46:46Z
challenge_sha256: fbd02bc0a4f43c4e5c5019926934c633903ec1d929260d2dd90ba0cc4e66546f (2026-11-23T17:46:46Z) — equal to the brief's V₂ signature digest
solution_sha256: 4aa049ed2ce775c726bc400d33dd670d98f9c6717d5e80b69603885f0505b4b5 (2026-11-23T17:46:46Z)

# V₃ — row-independent pass, unit RA-QuadInt (`RootAtlas/QuadInt`)

Both edition digests equal the brief's.

## Part 1 — own reading (paper + the two Lean files only)

### 1.1 Sections read (served source `B1-PUB.md`, whole)

The docstrings of `Challenge.lean` locate the unit at Proposition 7.8 (a), (b), (7.19)–(7.21), l. 2419–2437, i.e. inside §7.3. Read whole:

- §1.5 Notation and conventions, l. 278–316 (traces up to sign, l. 280–285; fundamental units indexed by field discriminant, l. 286–287).
- §7 opening, l. 2188–2200.
- §7.1 Reciprocity on the modular surface, l. 2202–2305 (S at (7.1); the definition of a reciprocal class, l. 2209–2211; (7.2)–(7.3); the PSL reading of (7.3), l. 2223–2225; Theorem 7.1; Proposition 7.2; Example 7.3).
- §7.2 The one criterion, l. 2307–2411 ((7.12); Theorem 7.4, l. 2320–2335; Theorem 7.5; Proposition 7.6; Example 7.7, the t = 15 witness (s, b) = (11, 5)).
- §7.3 Reciprocity and the norm of the fundamental unit, l. 2413–2441 — the unit's own section, every line.
- §7.4 opening, l. 2443–2460 (the section boundary only).
- Served pdf (`pdftotext -layout`, scratch dump): Proposition 7.8 at dump lines 2616–2640 reads as the source, clause by clause; no divergence seen.

### 1.2 The definitions

- `IsReciprocalTrace` — the paper defines reciprocity on hyperbolic classes, l. 2209: "A hyperbolic class $[M]$ is called *reciprocal*", l. 2210: "when $[M] = [M^{-1}]$". Proposition 7.8 speaks of "trace $t$ is reciprocal" (l. 2422) without a separate definition; the existential reading (some class of trace t) is the one Theorem 7.4 uses, l. 2320: "Some class of trace". The Lean: some `M : SL(2, ℤ)` of trace `t` or `-t` whose image in `PSL(2, ℤ)` is conjugate to its own inverse. **Sign convention, clause by clause:** trace ±t is the paper's l. 280 "Traces are taken up to sign throughout"; conjugacy is read in `PSL(2, ℤ)`, which absorbs the l. 2223 case "one must also allow $S M S^{-1} = -M^{-1}$". No hyperbolicity clause is carried, and none is needed: every use has `3 ≤ t` or t ∈ {15, 39, 43}, so |tr| ≥ 3 and the class is hyperbolic. The paper's object.
- `IsUnitPair` — x² − d y² = ±4. For squarefree d > 1 the pairs with x² − d y² = ±4 are exactly the units (x + y√d)/2 of the maximal order: for d ≡ 1 (mod 4) the congruence forces x ≡ y (mod 2), the maximal-order condition; for d ≡ 2, 3 (mod 4) it forces x, y both even, i.e. units of ℤ[√d]. Every use has d squarefree and d > 0 (t² − 4 = f²d > 0), and d ≠ 1 (t² − 4 is never a square for t ≥ 3). The paper's object (units of the maximal order of the field, l. 286: "Fundamental units are indexed by field discriminant").
- `IsFundUnit` — a unit pair with ε > 1 such that every unit is ±ε^k, k ∈ ℤ: the fundamental unit, and it pins (u, v) uniquely (√d irrational). N(ε) is then (u² − d v²)/4. The paper's object, l. 2420: "let $\varepsilon$ be the fundamental unit of $\mathbb Q\bigl(\sqrt{t^2-4}\bigr)$.*" — ℚ(√(t² − 4)) = ℚ(√d) with d the squarefree part. Not vacuous: `IsFundUnit 221 15 1` is proved in `Solution.lean`, and (1, 1) at d = 5 (t = 3) is a norm −1 instance of the hypothesis of `ra_078_a`.

### 1.3 The theorems

- `ra_078_a` — l. 2422: "(a) If $N(\varepsilon) = -1$ then trace $t$ is reciprocal." with l. 2423: "forces every prime factor of the squarefree part of $t^2-4$ to be $2$ or $\equiv 1 \pmod 4$," and l. 2424: "hence a sum of two squares, hence so is $t^2-4$.*". Lean: `3 ≤ t`, t² − 4 = f²d, d squarefree (d is the squarefree part), `IsFundUnit d u v`, u² − d v² = −4 (N(ε) = −1) ⟹ (every prime p ∣ d is 2 or ≡ 1 mod 4) ∧ (every prime p ∣ d is a sum of two squares) ∧ (t² − 4 a sum of two squares) ∧ `IsReciprocalTrace t`. Every clause of the print is a conjunct; the hypotheses are the print's (t ≥ 3, ε the fundamental unit, N(ε) = −1) with `f`, `d` naming the squarefree part. "hence a sum of two squares" is read as each prime factor (the grammatical subject); the squarefree part itself being a sum of two squares is not a named conjunct, and the print does not state it separately. No hypothesis assumes the hard step. Matches.
- `ra_078_b_converse_fails` — l. 2426: "(b) The converse fails." Lean: ¬ (∀ t ≥ 3, `IsReciprocalTrace t` → for the fundamental unit of ℚ(√d), d the squarefree part, N(ε) = −1). That is the converse of (a), negated. Because `IsFundUnit` pins ε uniquely, no junk counterexample exists; the negation can only be met by a genuine trace. Matches.
- `ra_078_b_fifteen` — (7.19) l. 2429: "221 \;=\; 13\cdot 17 \;=\; 5^2 + 14^2 \;=\; 11^2 + 10^2" — conjunct 1, exact. l. 2430: "so reciprocity holds and is realised, through the second representation, by" with (7.20) l. 2431: "M \;=\; \begin{pmatrix} 2 & 5 \\ 5 & 13\end{pmatrix}, \qquad \det M \;=\; 26-25 \;=\; 1," — Lean: `IsReciprocalTrace 15` ∧ (2·2 − 15)² + (2·5)² = 221 (the (7.12) form of the second representation 11² + 10², a = 2, b = 5) ∧ ∃ M : SL(2, ℤ) with entries !![2, 5; 5, 13] (det 1 carried by membership in SL) and S M S⁻¹ = M⁻¹ (the (7.3) identity, which the realisation clause relies on). (7.21) l. 2433: "\varepsilon_{221} \;=\; \frac{15+\sqrt{221}}{2}, \qquad" and l. 2434: "N(\varepsilon_{221}) \;=\; \frac{225-221}{4} \;=\; +1, \tag{7.21}" — Lean: 15² − 4 = 1²·221 ∧ `Squarefree 221` ∧ `IsFundUnit 221 15 1` ∧ 15² − 221·1² = 4. l. 2435: "so $x^2 - 221\,y^2 = -1$ is not solvable. Both prime factors of $221$ are $\equiv 1 \pmod 4$," — Lean: ¬∃ x y, x² − 221y² = −1 ∧ every prime p ∣ 221 has p % 4 = 1. "not sufficient" (l. 2436–2437) is the conjunction of this last clause with N(ε₂₂₁) = +1, both carried. Matches; the inversion identity is a true addition the print's "realised" relies on, not a change of meaning.
- `ra_078_b_fails` — l. 2427: "holds with $0$ failures, while the equivalence with the solvability of the negative Pell" and l. 2428: "equation fails at $t = 15$, $t = 39$ and $t = 43$. At the first of these,*". Lean: at each of t = 15, 39, 43: `IsReciprocalTrace t` ∧ t² − 4 = f²d (f, d) = (1, 221), (1, 1517), (3, 205) ∧ d squarefree ∧ ¬∃ x y, x² − d y² = −4. With (a), "the equivalence fails" can only fail as reciprocal ∧ no unit of norm −1, which is what is carried. The page names "the negative Pell equation" without fixing its form at 39 and 43 (at 15 it prints the −1 form, l. 2435); the Lean carries "no unit of norm −1 in the maximal order" (the −4 form on the squarefree part), which is the proposition's own object N(ε) and implies the −1 form on d and on t² − 4 (substitute (2x, 2y), resp. (x, 3y) at t = 43) as immediate corollaries; at t = 15 the −1 form is delivered by name in `ra_078_b_fifteen`. Not a change of meaning.

### 1.4 Solution.lean

Import lines, pasted:

```
import Mathlib
```

Mathlib only. Restated declarations: the three `def`s (`IsReciprocalTrace`, `IsUnitPair`, `IsFundUnit`) extracted from each file (from `def` to the next blank line) and diffed — `diff` output empty, rc=0; the four theorem statements extracted (from `theorem` to `:= by`) and diffed — empty, rc=0; the header lines 1–45 (imports, module docstring, `open`, `namespace`, the three defs) diffed — empty, rc=0. The rest of `Solution.lean` is `private lemma ra_aux_*` helpers (no `def`, no `instance`, no `notation`, no `local`, no `attribute`, no `set_option`, by a line-head grep) and the proofs. No helper redefines a paper object; `ra_aux_recip` reaches `IsReciprocalTrace` through the symmetric-matrix construction of (7.12)–(7.13) and S, the paper's own (7.3) route.

### 1.5 Findings

V3-CLEAN — no statement or definition of `Challenge.lean` says other than the page; the sign convention is the paper's clause by clause; no statement assumes its own hard step; `Solution.lean` imports Mathlib only and restates every non-theorem declaration byte-identically.

### 1.6 Printed formal statements the unit does not carry (report only)

- V3-UNCARRIED §7.3, Proposition 7.8 (b) — l. 2426: "(b) The converse fails. Over the machine scan $3 \le t \le 60$ the criterion of Theorem 7.4" with l. 2427: "holds with $0$ failures, while the equivalence with the solvability of the negative Pell" — the range statement that Theorem 7.4's criterion holds at every 3 ≤ t ≤ 60 is not carried by any theorem of this unit (it is a scan of Theorem 7.4, whose own unit may carry the general statement).
- V3-UNCARRIED §7.3, Proposition 7.8 (b), completeness reading — l. 2428: "equation fails at $t = 15$, $t = 39$ and $t = 43$. At the first of these,*" — the unit carries the failure AT 15, 39, 43; that these are the only failures over 3 ≤ t ≤ 60 (the natural reading of a scan report) is not carried.
- V3-UNCARRIED §7.3, closing prose — l. 2440: "than norm $-1$. The trace $t = 15$ of Example 7.7 is the trace at which the two conditions first" — that for 3 ≤ t ≤ 14 reciprocity and N(ε) = −1 agree is not carried.

PART-1-CLOSED 2026-11-23T17:50:04Z

## Part 2 — the marks and the notes

PART-2-OPENED 2026-11-23T17:50:09Z

V3-NOTES.md sha256: e4678c3b8ce518961e03c70f8659d154d129e2ea44108a84c0369cc136d87413 (brief: e4678c3b8ce518961e03c70f8659d154d129e2ea44108a84c0369cc136d87413)

Record files opened in part 2: `formalization.yaml` (sha256 3a42d268bbb2950f…, equal to V3-NOTES' cut), `build/UNITS-tier-ii.md` (sha256 deaba8bff3cdac9e…, equal), `ERRATA-design-v0.3.md` l. 9, `computations/COMPARISON-2026-11-23.md` l. 41, and l. 203–206 of the served source (the l. 205 lean the notes cite). The source digest has not moved since the record files were written, so no quote needed re-locating.

### 2.1 The marks

- V3-MARK L:RA-078 — route: printed · beyond: false — agrees with the manifest (`formalization.yaml` l. 20–21: `route: "printed"`, `beyond: false`) and with the design's unit block (`UNITS-tier-ii.md` l. 145: beyond N, route P). Reading `Solution.lean` beside the print: `ra_078_a` runs the printed chain of l. 2422–2424 — −1 a square mod each odd prime of d (from u² + 4 ≡ 0), each such prime a sum of two squares, t² − 4 = f²d a sum of two squares, then the (7.12)–(7.13) symmetric matrix inverted by S ((7.3)); the hypotheses `hε` and `hd` are carried in the statement but not used by the proof (only the existence of a norm −1 pair is), which weakens nothing. `ra_078_b_converse_fails` and `ra_078_b_fifteen` use the printed witnesses — t = 15, M = !![2, 5; 5, 13], ε₂₂₁ = (15 + √221)/2. `ra_078_b_fails` uses at t = 39 the symmetric matrix !![34, 13; 13, 5], which is Example 7.7's printed witness (s, b) = (29, 13); at t = 43 (no printed witness) !![26, 21; 21, 17]. Two places where the Lean supplies an argument the print does not give, named here so the level above can weigh them: (i) the print asserts ε₂₂₁ is fundamental, and the t = 39, 43 failures, by value and machine scan only; the Lean proves fundamentality and the absence of norm −1 units by a descent through μ = (t + f√d)/2 with a parity lemma — an argument supplied where the print has none, not one that replaces a printed argument; (ii) l. 2435's "so $x^2 - 221\,y^2 = -1$ is not solvable" is printed as a consequence of N(ε₂₂₁) = +1, while the Lean reaches it by the same descent (no solution of the −4 equation, then (x, y) ↦ (2x, 2y)), and uses that to establish fundamentality — the order of the two steps is reversed against the print for this one sub-clause. Neither changes what any theorem says; I keep the mark at printed, with (ii) as the one sub-clause a stricter reading could call "other" — the level above's call. Beyond: no theorem states more than the print; the extra conjuncts (S M S⁻¹ = M⁻¹ at (7.20), the −4 form of the negative Pell equation) are the proposition's own objects, from (7.3) and from N(ε).

### 2.2 The notes of §(b)

- `_UNIT-RA-QuadInt.md:14` (not split; the scan sentence unstated and reported up as `RA-078b-scan`) — settled: the computed leg was opened as RA-078b (`ERRATA-design-v0.3.md` l. 9, 2026-11-23T12:27:12Z) and is REPRODUCED (`COMPARISON-2026-11-23.md` l. 41, 2026-11-23T12:35:45Z: impl-a 19 of 19, impl-b 20 of 20). My three part-1 V3-UNCARRIED items are exactly this sentence's two halves and the l. 2440 "first"; they are carried by that computed leg (grade C, uncounted) and by no Lean theorem — consistent with the record.
- `_UNIT-RA-QuadInt.md:44` (the split reported up, no spec file) — settled, as above.
- `_V1-RA-QuadInt.md:12` (V1-SPLIT-WRONG on the first draft) — settled: superseded by `_V1-RA-QuadInt.md:104` V1-SPLIT-OK on the redraft.
- `_V1-RA-QuadInt.md:104` ("opening the sub-leg is the orchestrator's act and is still outstanding") — settled since: opened 12:27:12Z, REPRODUCED 12:35:45Z.
- `_V1-RA-QuadInt.md:128` (the scan's first half is Theorem 7.4 on a window, its non-reciprocal half needing Theorem 7.1's hard direction) — agrees with my part-1 reading; settled by RA-078b; the general Theorem 7.4 is the Reciprocity unit's (RA-073), not this unit's.
- `_V1-RA-QuadInt.md:129` ("first", l. 2440 and l. 205) — settled as computed (RA-078b); no Lean theorem carries "first". I add that l. 205 ("the two first coming apart at $t = 15$ (Proposition 7.8)") is outside the sections this unit covers and leans on the same completeness; nothing further for this unit.
- `_V1-RA-QuadInt.md:131` (nothing formal inside l. 2419–2437 left out) — agrees, with the one difference of classing: I listed the scan sentence's two halves as V3-UNCARRIED (report only) where V₁ classes them as an instrument report; the substance is the same and the carrier is RA-078b.
- `_V1-RA-QuadInt.md:167` (RA-078b reported up and not yet opened) — settled since, as above.
- `_V2-RA-QuadInt.md:33` (the four theorems say what Prop 7.8 prints, no more, no less, save the scan sentence) — agrees with my part-1 reading.
- `BUILD-LOG.md:95–97` (no ROUTE-NOTE; (a) follows the printed argument, Mathlib's prime-factor criterion for sums of two squares in place of a prime-by-prime product) — agrees for (a) (the criterion is the two-squares theorem the print invokes); for (b) see 2.1 (ii): the build log names no route note for the descent that reaches l. 2435's "not solvable" ahead of fundamentality. The call on whether that warrants a route note is the level above's; it does not move the mark on my reading.

### 2.3 The line of §(c)

- `ERRATA-design-v0.3.md:9` (the design key QI names the order ℤ[(t + √(t² − 4))/2], where the paper's object is the maximal order of ℚ(√d); the design row's "fails exactly"; the missing computed leg) — for this unit settled: my part-1 reading reached the maximal order independently from l. 2420 and l. 286, and the Lean carries it (`IsUnitPair`, `IsFundUnit` on d squarefree); the computed leg is opened and reproduced. Still open, for the design's owner (the orchestrator's design text, v0.3 → its next edition): the QI key's wording and the row's "exactly" (`CLAIM-INVENTORY-root-atlas-v0.3.md` l. 208 still reads "fails exactly at t = 15, 39, 43 below 60").

### 2.4 Scan

- Unit scan over `lean-papers/RootAtlas/QuadInt/`: no output, exit 1 (clean).
- Self-scan on this file: `0`, exit 1 (clean) — run at 2026-11-23T17:51:12Z and again after this block was appended (below).
- Re-run at 2026-11-23T17:51:19Z: `0`, exit 1.

### 2.5 Erratum on this file's own clock

The `PART-1-CLOSED` line was first appended with a hand-typed clock (17:52:30Z, ahead of the command clock 17:49:56Z read right after the append); it was replaced by a `date -u` clock, 17:50:04Z, before `PART-2-OPENED` (17:50:09Z) was written. No other part-1 text changed.
