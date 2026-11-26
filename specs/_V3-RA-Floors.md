edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T17:51:47Z

Challenge.lean: sha256 4e7c5e5ba8ca54736b529d6283d4132cac12c4126aa6cb70c0de6a2c503662d9 — equal to the brief's frozen V₂ signature (read 2026-11-23T17:51:47Z).
Solution.lean: sha256 52db79e06634fd601713a4a6ae39a5b100d317efe1591845e52bf9a18936a072 (read 2026-11-23T17:51:47Z).

# V₃ — row-independent pass, unit RA-Floors (`RootAtlas/Floors`)

Seat: general-purpose, Opus, effort high, leaf; brief `atlas-lean/units/Floors/SEAT-V3.md` (sha256 299b41c1a817cffbd5b6812a1d84f5cdd10ec61c72689191fdf23b9568c30b43).

## Part 1 — reading from the paper and the two Lean files only

Opened before this part closed: `B1-PUB.md` (by line range), `RootAtlas/Floors/Challenge.lean`,
`RootAtlas/Floors/Solution.lean`; and, for the meaning of two notations the statements use, the
mathlib sources `LinearAlgebra/Matrix/ProjectiveSpecialLinearGroup.lean` (PSL(2, ℝ) = SL(2, ℝ) ⧸
center, the `MatrixGroups` notation) and `Analysis/SpecialFunctions/Arcosh.lean` (arcosh x =
log(x + √(x² − 1))). The served pdf was not needed (no page read; no dump made).

### 1.1 Sections read whole (served source `B1-PUB.md`)

The Challenge's loci name §1.1, §2.4, §3.1, §3.2, §4.1, §4.2, §5.2, §5.5, §6.1, §6.4 and lean on
§1.4, §1.5, §5.1. Read whole:

- §1.1 l. 11–76 ((1.1)–(1.3), Table 1.1)
- §1.4 l. 248–277 (the decimal convention, l. 253–256)
- §1.5 l. 278–318 (traces up to sign l. 280–282; length l. 283–285; ε_D, Reg l. 286–287; fixed-point form l. 287–289)
- §2.4 l. 555–635 (Tables 2.6–2.7, Proposition 2.8 l. 593–607, Proposition 2.9 l. 619–630)
- §3 head l. 712–722; §3.1 l. 724–779 ((3.1)–(3.7), Proposition 3.1, Remark 3.2); §3.2 l. 780–850 (Theorem 3.3, Remark 3.4, Corollary 3.5)
- §4 head l. 1135–1145; §4.1 l. 1147–1189 ((4.1)–(4.5), Proposition 4.1, Remark 4.2); §4.2 l. 1190–1270 (Proposition 4.3, (4.6), Theorems 4.4–4.5, Remarks 4.6–4.7)
- §5 head l. 1379–1393; §5.1 l. 1395–1441 ((5.1)–(5.4), Remark 5.1); §5.2 l. 1442–1528 (Lemma 5.2, Theorem 5.3, Remark 5.4)
- §5.5 l. 1654–1740 (Proposition 5.8, Corollary 5.9, Proposition 5.10, Remark 5.11)
- §6 head l. 1810–1823; §6.1 l. 1825–1908 ((6.1)–(6.7), Propositions 6.1–6.2, Remark 6.3)
- §6.4 l. 2129–2187 (Remark 6.9, Proposition 6.10, (6.22)–(6.27), Remark 6.11)

### 1.2 Definitions against the page

- `gamma0R` — mathlib's Γ0(p) ⊂ SL(2, ℤ) mapped into SL(2, ℝ). The page's Γ0(p) sits in PSL(2, ℤ) (l. 36: "for squarefree $p$ the Hecke congruence subgroup $\Gamma_0(p)$ has finite index in"). The SL form contains −I, so every PSL statement reads through `QuotientGroup.mk` and every trace statement through |·| or the disjunction tr = t ∨ tr = −t. The paper's object, in the SL lift. Clean.
- `wMat` — (3.1), l. 729: "$$w_p \;=\; \frac{1}{\sqrt p}\begin{pmatrix} 0 & -1 \\ p & 0\end{pmatrix} \tag{3.1}$$". Byte for byte the page's formula; at p = 1 it gives S, which (3.7) contradicts (see the finding on `ra_035_order_level_one`). Clean as a definition of (3.1).
- `gamma0Plus` — the subgroup generated, (3.2) l. 733. The page's object (lifted). Clean.
- `frickeCoset` — Γ0(p) w_p, l. 735 ("We call $\Gamma_0(p)\,w_p$ the *Fricke coset*"). The page's object. (1.2)'s coset is written w_p Γ0(p); `ra_002a_two_cosets` uses that order, and the two sets agree since w_p normalises Γ0(p).
- `floorN` — (3.5) l. 755, the page's matrix. Clean.
- `len` — (5.1) / §1.5, 2 arcosh(|t|/2) on the trace. Clean (junk below |t| = 2, used only on hyperbolic elements).
- `IsGamma0Trace` — t is a trace of Γ0(p), up to sign per l. 280: "Traces are taken up to sign throughout (the census counts reported in §5 and Appendix A are". The sign-distinguished exception is census counts only; none is stated here. Clean.
- `n0` — (4.3) / (6.22). Clean. `tMin` — (6.23) and l. 1179: "least integer trace exceeding $2$ realised in $\Gamma_0(p)$." Clean; the set is never empty for p ≥ 1 ([[1, 1], [p, p + 1]] has trace p + 2 ≥ 3).
- `hypTraces` — |tr g| > 2 over Γ0(p)⁺; the systolic trace is its least element, as §5.1 defines it (l. 1401: "which is strictly increasing in $|t|$ [12]. We accordingly call the least $|t| > 2$ realized by a"). Clean.
- `realFixedPts` — roots of C r² + (D − A) r − B, the fixed-point form (3.3). Correct for C ≠ 0, which is every use (C = √p or np). Clean.
- `IsFundDisc` — the positive fundamental-discriminant test. It admits D = 1 (1 ≡ 1 mod 4, squarefree), which is not the discriminant of a real quadratic field; the page's object (l. 787: "> **Theorem 3.3 (the level law).** *Let $D$ be a fundamental discriminant whose fundamental") excludes it. Every use in this unit is concrete (D = 40, 8) or carries `hD1 : 1 < D` (`ra_024_two_floor`), so no statement here changes. A neighbour by one point, guarded at every use: recorded, not a finding.
- `IsUnitPair`, `IsFundUnit` — x² − D y² = ±4; ε > 1 generating the units up to sign. For D ≡ 0, 1 mod 4 these are exactly the units (x + y√D)/2 of the maximal order. The page's ε_D. Clean.
- `IsLargerEigenvalue` — the larger real eigenvalue. Clean.

### 1.3 Theorems against the page

- `ra_002a_two_cosets` — (1.2) and l. 43 as a union; the page's word "disjoint" is RA-002b (false at p = 1), not stated. Clean.
- `ra_002a_trace_grading` — (1.3); both containments are sign-invariant. Clean.
- `ra_015a_trace_set`, `ra_015a_first_rung`, `ra_015a_second_rung` — Proposition 2.8's trace set, first rung (√2 = 2cos(π/4), elliptic, PSL order 4) and second rung ((2.16)–(2.17), all four lengths and both decimals as truncation ∨ rounding intervals per l. 253–256). The ∀-forms quantify over every coset element of the given trace, which is what the page's definite article (the first rung, the second rung) means up to the trace. Decimals checked by hand: 2 log(1 + √2) = 1.76274717…, 4 log(1 + √2) = 3.52549434…; both inside their truncation intervals. Clean (the clause G(4) = Γ0(2)⁺ of l. 594 is uncarried, below).
- `ra_020_factorisation` — (3.4) with uniqueness. Clean.
- `ra_020_fricke_square_root` — (3.5)–(3.6) and every clause of Proposition 3.1's conclusion; hypotheses are (3.4) exactly. Clean.
- `ra_024_kernel_forty` — (3.19): 40 = 10·2², kernel(40) = 10 (existence + uniqueness of the squarefree k), 10 composite. It also states IsFundDisc 40, IsFundUnit 40 6 1 and norm −1 — more than l. 835–839 print, but what l. 835 ("> **Remark 3.4 (the kernel does real work).** The law is not a prime-level law:") presupposes for D = 40 to be an instance of the law, and the docstring says so. Not a finding; recorded. The clause l. 838 ("> $\Gamma_0(10)^{+}$ with the full Fricke involution $w_{10}$, not a partial Atkin–Lehner") is uncarried (below).
- `ra_024_two_floor` — Corollary 3.5 under Theorem 3.3's hypotheses with Proposition 3.1's (p, n): one axis (equal real fixed-point sets), eigenvalues ε and ε², lengths 2 Reg and 4 Reg with Reg = log ε. `hD1` restores the page's object (see `IsFundDisc`); no hypothesis carries a conclusion (p, n are any squarefree factorisation of t + 2, which (3.4)'s uniqueness makes the page's). Clean.
- `ra_035_rungs` — (4.1)–(4.2). Clean.
- `ra_035_threshold` — Proposition 4.1's threshold and both n₀ values. Clean.
- `ra_035_order` — (4.4) and the orders 4 and 6. Clean.
- `ra_035_order_level_one` — see V3-FINDING 1 below.
- `ra_035_hyperbolic_case` — l. 1171: "elliptic trace in the Fricke coset is $0$, of order $2$". Lean gives elliptic ⇒ trace 0, and trace 0 ⇒ order 2; that 0 is attained is `ra_035_rungs` at k = 0. Clean.
- `ra_036_two_progressions` — see V3-FINDING 2 below.
- `ra_037_level_two`, `ra_037_level_three`, `ra_037_level_five` — Proposition 4.3 clause by clause, orders in PSL(2, ℝ), elliptic as |t| < 2. At p = 3 the page's absorption clause (l. 1201: "> absorbing an order-$2$ and an order-$3$ element at the same fixed point. At $p = 5$, $\Gamma_0(5)$") is carried as: g³ has order 2 and g² has order 3; powers of g fix g's fixed point, so this is the page's content in group form. Clean.
- `ra_045_odd_prime` — Lemma 5.2(a), l. 1449: "> *(a) If $p$ is odd, then $\Gamma_0(p)$ contains an element of trace $t$ if and only if $t^2 - 4$". Lean reads trace t as trace t or −t — the page's §1.5 convention, and equivalent here since −I ∈ Γ0(p). Clean.
- `ra_045_level_two` — Lemma 5.2(b). Clean.
- `ra_052b_floor_systole` — Corollary 5.9's floor clause: systolic trace √5, systole 2 log φ as IsLeast over hyperbolic lengths, Reg ℚ(√5) = log ε₅ with ε₅ = (1 + √5)/2 = φ, and (5.31)'s decimal (2 ln φ = 0.96242365011…, inside both intervals). Clean.
- `ra_058_setup` — (6.1)–(6.3): every equality of (6.1), n = v√(D/p) as 2 = 1·√(8/2), the two eigenvalues, both decimals (1 + √2 = 2.41421356237…, truncation interval; 3 + 2√2 = 5.82842712474…, rounding interval — the disjunction is what makes the printed 5.828427125… true). p = 2 as kernel(8) is delivered by 8 = 2·2², Squarefree 2 and `ra_020_factorisation`'s uniqueness. Clean.
- `ra_058_doubling_law` — Proposition 6.1: the trace-6 class (every integer det-1 matrix of trace ±6), (6.4)–(6.6), both decimals. ℓ(N) is stated for N = `floorN 2 2`; the page's l. 1845 ("> *while the Fricke-coset element $N$ of trace $2\sqrt 2$ on $\Gamma_0(2)^{+}$ has*") means any coset element of that trace, and that form is delivered by `ra_015a_second_rung`. Clean.
- `ra_066a_floor_systole` — (6.24) for every squarefree p, p = 1 included, and the effectiveness sentence as n₀√p < t_min ⟺ no t ∈ {3, …, ⌊n₀√p⌋} is a trace — a faithful formal reading of l. 2158 ("> *The criterion is effective: only the traces $t \in \{3,\ldots,\lfloor n_0\sqrt p\rfloor\}$ need"). (6.25)'s iff is RA-066b, not stated. Clean.

**The trap.** No theorem takes its own hard step as a hypothesis: the hypotheses are, theorem by theorem, (3.4) (`ra_020_*`), Theorem 3.3's (`ra_024_two_floor`, with `hD1` the object guard), squarefree / prime / odd / p ≥ 5 / p > 1 as printed or as discussed in FINDING 2.

**The sign convention.** Every trace statement is either sign-invariant (containment in ℤ or √p·ℤ, evenness, |·| > 2, |·| < 2) or written as the disjunction tr = t ∨ tr = −t (`IsGamma0Trace`, `ra_045_odd_prime`, the trace-6 class); statements fixing a positive trace (√2, √3, 1, 2√2) name a rung, and −I ∈ Γ0(p) makes the opposite sign the same PSL element. Orders are PSL orders throughout. The page's convention, clause by clause.

### 1.4 Findings

V3-FINDING 1 `ra_035_order_level_one` — the page, l. 1169: "> $w_1 = \mathrm{id}$ by (3.7), the coset is the whole group, and $1 = 2\cos(\pi/3)$ is the trace of" (and l. 773: "> $$\Gamma_0(1)^{+} \;=\; \mathrm{PSL}(2,\mathbb Z), \qquad w_1 \;=\; \mathrm{id}, \tag{3.7}$$") vs the Lean's first conjunct `wMat 1 = !![0, -1; 1, 0]` (w₁ = S, which is (3.1) at p = 1). A statement built to a wording other than the page's, outside the one sanctioned deviation (RC-11). It is declared in the docstring (`count_held: RC-02 (route other)`), the page is self-inconsistent between (3.1) and (3.7), and the rest of the clause does not depend on the reading: with w₁ = id or w₁ = S the coset Γ0(1)w₁ is all of PSL(2, ℤ), and the trace-1 elements are elliptic of order 3 either way. So the deviation lives in the one conjunct; the theorem otherwise says what the page says.

V3-FINDING 2 `ra_036_two_progressions` — the page, l. 1183: "> rungs, and no tie between them is possible, $k\sqrt p$ being irrational for squarefree $p > 1$." vs the Lean's hypothesis `hp1 : 1 < p` on all five clauses. The page attaches p > 1 to the no-tie clause alone; the union clause (l. 1181–1183) and (4.5) are printed for every squarefree p ≥ 1 (Proposition 4.1's l. 1163: "> **Proposition 4.1 (the threshold).** *Let $p \ge 1$ be squarefree. The first rung of"). Consequences: (4.5) at p = 1 is delivered by `ra_066a_floor_systole`; the union clause at p = 1 is delivered by no theorem (weaker than printed, small); and the rung clause, l. 1186: "> and rung $n$ is the floor's shortest closed geodesic exactly when $n = n_0(p)$ and", is FALSE at p = 1 under the unit's own definitions (n₀(1) = 3, t_min(1) = 3: rung 3 attains the systolic trace 3 while 3 < 3 fails) — the same defect the Challenge names for (6.25) as RA-066b, here in Remark 4.2's copy of the sentence, which the Challenge's `Not stated here` paragraph does not name. The Lean statement is right to need p > 1 for that clause; the finding is the scope note: Remark 4.2's rung sentence carries the p = 1 defect and has no correction-candidate entry of its own in this unit's header.

### 1.5 Uncarried (report only; scope is the wall's)

- V3-UNCARRIED §1.1 l. 43 — the word disjoint, at p > 1 (true there; the p = 1 falsity is RA-002b), l. 43: "The group $\Gamma_0(p)^{+}$ is the disjoint union of the two cosets $\Gamma_0(p)$ and". Same claim again at §5.1 l. 1419: "$\Gamma_0(p)^{+} = \Gamma_0(p) \sqcup w_p\,\Gamma_0(p)$ grades the trace set by the coset [7],".
- V3-UNCARRIED §1.1 l. 36 — finite index of Γ0(p) in PSL(2, ℤ) (standard, stated in passing).
- V3-UNCARRIED §1.1 l. 32 and Table 1.1 (l. 60–75) — (1.1) and the table's rows (signatures, areas, cone orders, minimal hyperbolic traces, systoles); the caption sends them to §5 and §8.
- V3-UNCARRIED §2.4 l. 594 — "> *$G(4) = \Gamma_0(2)^{+}$, and the Fricke coset of $\Gamma_0(2)^{+}$ has trace set" — the identification G(4) = Γ0(2)⁺ (derived at §4.2 / §5.5, Theorem 4.5 and Proposition 5.8's tail).
- V3-UNCARRIED §2.4 l. 619 — Proposition 2.9 (the trichotomy; its R-1 row's claim that Γ0(5)⁺ is not a Hecke group). Tables 2.6–2.7 are catalogue entries, not statements.
- V3-UNCARRIED §3.1 l. 736 — "$Q \,\|\, N$ the Atkin–Lehner coset of $\Gamma_0(N)$ has trace set $\sqrt{Q}\cdot\mathbb Z$" (general exact divisor; only Q = N = p squarefree is carried, by `ra_035_rungs` / `ra_015a_trace_set`).
- V3-UNCARRIED §3.1 l. 773 — Remark 3.2's (3.7) (held: RA-021, RC-02, per the Challenge header).
- V3-UNCARRIED §3.2 l. 787 — Theorem 3.3 itself ((3.10)–(3.14)); its definitions are restated from `RootAtlas.LevelLaw` (Challenge header), so it is presumably carried there — not checked in part 1.
- V3-UNCARRIED §3.2 l. 838 — "> $\Gamma_0(10)^{+}$ with the full Fricke involution $w_{10}$, not a partial Atkin–Lehner" (descriptive; no formal content beyond kernel(40) = 10 composite).
- V3-UNCARRIED §4.2 l. 1212 — "$\Gamma_0(p)^{+}$ has one cusp; the areas are $\pi/2$, $2\pi/3$ and $\pi$ at $p = 2, 3, 5$."
- V3-UNCARRIED §4.2 l. 1214 — Theorem 4.4 (the signatures at p = 2, 3, 5).
- V3-UNCARRIED §4.2 l. 1236 — Theorem 4.5 ((4.8); Hecke precisely when p < 4; the Γ0(6)⁺ signature).
- V3-UNCARRIED §4.2 l. 1259 — Remark 4.6's (4.9).
- V3-UNCARRIED §5.1 l. 1401 — strict monotonicity of ℓ in |t| (standard; `ra_052b_floor_systole` states the trace and the length minima separately, so nothing leans on it).
- V3-UNCARRIED §5.1 l. 1426 — (5.4), Θ(G(4)) ⊆ ℤ ∪ √2ℤ and Θ(G(6)) ⊆ ℤ ∪ √3ℤ (needs the identifications).
- V3-UNCARRIED §5.2 l. 1480 — Theorem 5.3 (systoles of G(4), G(6); (5.9)–(5.13)) and Remark 5.4's (5.14).
- V3-UNCARRIED §5.5 l. 1659 — Proposition 5.8 (signatures of Γ0(5)⁺ and G(5); (5.26)–(5.29)).
- V3-UNCARRIED §5.5 l. 1708 — Corollary 5.9's G(5) clause, (5.30).
- V3-UNCARRIED §5.5 l. 1715 — Proposition 5.10 ((5.32)–(5.33)); Remark 5.11 ((5.34)–(5.35)).
- V3-UNCARRIED §6.1 l. 1880 — Proposition 6.2 ((6.8)–(6.12): the factorisation 32 = 2²·8, O₃₂ = ℤ[2√2], ε₈ ∉ O₃₂ ∋ ε₈², no unit of norm −1, fundamental unit ε₈²).
- V3-UNCARRIED §6.1 l. 1907 — Remark 6.3's companion instance ℓ_X(1) = 4 ln φ at t = 3.
- V3-UNCARRIED §6.4 l. 2135 — Remark 6.9's population claim (floor element is the systole exactly for D ∈ {5, 8, 13, 53}).
- V3-UNCARRIED §6.4 l. 2159 — the complexity clause "the test runs in $O(\sqrt p\,\cdot\omega(p)\cdot p)$".
- V3-UNCARRIED §6.4 l. 2181 — Remark 6.11's (6.27) (n²p − 4 = u² over the population; it is (3.18)).
- (6.25) at p > 1 is carried, by `ra_036_two_progressions`'s last clause; at p = 1 it is RA-066b.

### 1.6 `Solution.lean`

Import lines (pasted):

```
import Mathlib
```

Mathlib only. No `instance`, `notation`, `attribute`, `set_option`, `axiom`, `local`, `macro`, `@[...]` or `sorry` anywhere in the file (`/usr/bin/grep -n -E 'instance|notation|attribute|set_option|sorry|axiom|native_decide|implemented_by|extern|admit|local |unsafe|@\['` → no output). Helper definitions: `flW` (w_p packaged as an element of SL(2, ℝ), body `⟨wMat p, fl_wMat_det hp⟩`) and `flS` (the predicate: r = (x + y√D)/2 for a unit pair); neither redefines a paper object, and no theorem statement mentions either. (The Solution's header, `Solution.lean` l. 11, names `flW` as the one helper definition; there are two — a docstring slip, no effect on any statement.)

Restated declarations: the fifteen definitions with their docstrings, extracted from the first docstring to the first `## RA-002a` header (Challenge) and to `theorem fl_coe_map` (Solution), into `scratch/V3/challenge-decls.txt` and `scratch/V3/solution-decls.txt`; `diff challenge-decls.txt solution-decls.txt` output:

```
100a101,102
> /-! ## Helpers: Γ0(p) in SL(2, ℝ), the Fricke involution, the two cosets -/
> 
```

— the only difference is a section comment after the last definition; the fifteen definitions are byte-identical. The twenty-four `theorem ra_*` statements, extracted to `:= by` and sorted by name (`scratch/V3/challenge-thms-sorted.txt`, `scratch/V3/solution-thms-sorted.txt`), `diff` exit 0, both sha256 `9cda5163c12cf790830f955b6936eb84fc01526bb49f96c5562f3dfafbbb3baf`. Nothing in `Solution.lean` changes what a theorem means. V3-CLEAN for part 3.

PART-1-CLOSED 2026-11-23T17:58:56Z

## Part 2 — the marks and the notes

PART-2-OPENED 2026-11-23T17:58:59Z

Part 1 as closed: `_V3-RA-Floors.md` sha256 108eee5db443ff91f98bfbbf7cca2043299520744cb98c3f74e268528664b100 at PART-1-CLOSED; not edited after this line. `V3-NOTES.md` sha256 d0f61ed5b8b08fecd81db629880022d677688ab0cec20291127ca2aa2bc64d2e — equal to the brief's.

Record files opened in part 2: `V3-NOTES.md`; `specs/RA-024.md` and `specs/RA-036.md` (by `/usr/bin/grep`, for the beyond and scope readings); `Solution.lean` proof bodies (route shapes). The source's digest has not moved (4467dd95 at the cut and at this read), so no quote needed the moved-print line.

### 2.1 Marks — §(a), each leg against `formalization.yaml` (sha256 9ad80a3b… per V3-NOTES; the unit block's row in brackets)

V3-MARK RA-002a — route: printed · beyond: false — agrees with the manifest. The print proves neither the union nor (1.3) (it cites [7]); the Lean argues the union from w_p normalising Γ0(p) and w_p² = −I ∈ Γ0(p) (`fl_conj`, `fl_W_sq_mem`, `fl_cosets_SL`) and (1.3) by entry computation — the standard argument the citation stands for, nothing beyond it. [Unit block RA-002: P, N — agrees.]

V3-MARK RA-015a — route: printed · beyond: false — agrees with the manifest, route_note included. No proof paragraph is printed (a check count and [7]); the Lean computes the coset traces (`fl_trace_set`), the order 4 by the characteristic polynomial (trace² = 2 ⇒ g⁴ = −I, `fl_order_four`), N² ∈ Γ0(2) (`fl_coset_sq`), arcosh √2 = log(1 + √2); the decimals by series brackets, which the print states without derivation (the route_note). [P, N — agrees.]

V3-MARK RA-020 — route: printed · beyond: false — agrees. The print's proof is "direct computations"; the Lean's is the same computation (`fl_T_pow`, `fl_floorN_eq`, `fl_floorN_sq`), and the uniqueness the print asserts without proof is `fl_sqf_unique`. [P, N — agrees.]

V3-MARK RA-024 — route: printed · beyond: false — agrees, with one reading recorded. `ra_024_kernel_forty` states Theorem 3.3's hypotheses at D = 40 (IsFundDisc 40, IsFundUnit 40 6 1, norm −1), which l. 835–839 do not print but presuppose; `specs/RA-024.md` l. 33 records exactly that reading, and I agree it is the remark's content, so beyond: false. The print gives no derivation of ε₄₀; the Lean's is the finite certificate `fl_fund_of_check` (through `fl_fund_40`) — the spec's planned route (l. 106: Pell units of ℤ[√10]) differs from the Solution's, a spec-vs-Solution note, not a print-vs-Lean departure. Corollary 3.5: the eigenvalue by Theorem 3.3's Step 3, (3.17)–(3.18), as printed (`fl_eps_larger`: √(t + 2) = v√D, √(t − 2) = u); the shared axis by proportional fixed-point forms (no printed argument to depart from). [Unit block: P, N, "changed in the served edition: Y" — agrees.]

V3-MARK RA-035 — route: printed for `ra_035_rungs`, `ra_035_threshold`, `ra_035_order`, `ra_035_hyperbolic_case`; other for `ra_035_order_level_one` (count_held RC-02) · beyond: false — agrees with the manifest clause by clause. The print reads the orders off (4.4); the Lean computes the same order through the characteristic polynomial (M² = tM − I; `fl_order_two/three/four/six`) — the same fact by a different calculus of it, which I read as printed. Part 1's FINDING 1 is this declared route-other clause; the manifest and I agree on what it is. [Unit block RA-035 reads P for the whole leg and does not mark the p = 1 clause O — I agree with the manifest, not the unit block.]

V3-MARK RA-036 — route: printed · beyond: false — agrees with the manifest. The route is the remark's own (union by the coset grading, no tie by irrationality, IsLeast by `Nat.sInf_mem`/`Nat.sInf_le`). Part 1's FINDING 2 is not about the route: it is the scope reading of l. 1183, which the record (`specs/RA-036.md` l. 31, V1 l. 46, `_UNIT-` l. 165, RC-22) reads as the remark's scope and I read as attached to the no-tie clause; the Lean is the same under both readings. [P, N — agrees.]

V3-MARK RA-037 — route: printed · beyond: false — agrees. The print's reasons are, at p = 2, order 3 ⇒ trace ±1 and Lemma 5.2(b)'s parity (the Lean: `fl_trace_of_order_three` and `ra_045_level_two`, exactly that); at p = 3 and p = 5, the non-squares −4 ≡ 2 (mod 3) and −3 ≡ 2 (mod 5) (the Lean: `fl_gamma0_three_trace`, `fl_gamma0_five_trace`, the same congruence obstruction decided over the residues (a, d) with ad ≡ 1, rather than through Lemma 5.2(a)'s criterion). Same obstruction, read as printed. [P, N — agrees.]

V3-MARK RA-045 — route: printed · beyond: false — agrees. (a): forward through (a − d)² ≡ t² − 4, the discriminant of (5.6); converse by (5.7)'s lift, built as the matrix [[a, m], [p, t − a]] with pm = a(t − a) − 1 — the printed lift. (b): ad ≡ 1 (mod 2) ⇒ a + d ≡ 0, (5.8), decided over ZMod 2. [Unit block: P, N, grade A — agrees.]

V3-MARK RA-052b — route: printed · beyond: false — agrees, route_note included. The systolic trace by (4.5) (`fl_systole`) with n₀(5) = 1 and t_min(5) ≥ 3 > √5; the systole by the monotone arcosh and arcosh(√5/2) = log φ; the decimal by series brackets. [P, N — agrees.]

V3-MARK RA-058 — route: printed · beyond: false — agrees, route_note included. ℓ = 2 log λ (`fl_len_of`) and (6.7)'s 2 arcosh 3 = 4 log(1 + √2) (`fl_arcosh_three`) — the printed proof. [Unit block RA-058: P, N — agrees.]

V3-MARK RA-066a — route: printed · beyond: false — agrees. (6.24) by the remark's reasoning (`fl_systole`, via `fl_hyp_iff`); the effectiveness equivalence by the floor-range argument; the O(√p·ω(p)·p) clause not carried (both part 1 and `_UNIT-` l. 170). [Unit block RA-066 (the unsplit row): P, N, changed Y — agrees for the a-half.]

V3-MARK RA-021 — HELD: RC-02 (grade B; the print's w₁ = id at (3.7), l. 773). No theorem states (3.7); `ra_035_order_level_one` touches RC-02's fact (it states `wMat 1 = !![0, -1; 1, 0]`, the corrected value), and `wMat` itself evaluates to S at p = 1. Stopped legs: `/usr/bin/grep -nE '^theorem ra_(021|002b|066b)' RootAtlas/Floors/Challenge.lean` exit 1, 0 lines.

Correction candidates RA-002b, RA-066b — no theorem. `ra_002a_two_cosets` states the union only; `ra_066a_floor_systole` states (6.24) and not (6.25); (6.25)'s equivalence at p > 1 is delivered by `ra_036_two_progressions`'s last clause.

No V3-MARK differs from the manifest. One differs from the unit block: RA-035, where the unit block does not mark the p = 1 clause other; I agree with the manifest.

### 2.2 Notes — §(b), one line each

- `_UNIT-` l. 18 (RA-021 HELD, no spec) — still open: waits on RC-02 landing in the paper; for the correction track and the wall.
- `_UNIT-` l. 20 (RA-035 printed · other on p = 1; RC-02 the only count_held) — settled: the manifest carries it; agrees with part 1.
- `_UNIT-` l. 31 (RA-002 split) — settled by the split; RA-002b open as RC-20, for the correction track.
- `_UNIT-` l. 32 (RA-066 split; Rem 6.9 named in RA-066a §6, computed at RA-034/RA-067) — settled; RA-066b open as RC-22, for the correction track. Agrees with part 1's uncarried Rem 6.9 line.
- `_UNIT-` l. 34–36 (the two CC-CANDIDATEs) — open, for the correction track (RC-20, RC-22). On RA-066b's last sentence ("Rem 4.2 prints the same equivalence scoped …"): see part 1 FINDING 2 — the scope sits in the no-tie clause's own sentence; whether Remark 4.2's rung sentence needs its own explicit scope when RC-22 is applied is for the wall.
- `_UNIT-` l. 39 (p = 1 read in every leg) — settled; agrees, except the RA-036 reading difference (FINDING 2), which does not change the Lean.
- `_UNIT-` l. 165 (RA-036 scope taken from the remark's words) — open as a reading question only, for the wall: the record's reading and mine give the same theorem; the difference is whether the print's Remark 4.2 carries RC-22's p = 1 defect in its rung sentence (my reading) or excludes p = 1 itself (the record's). The union clause at p = 1 is carried nowhere under either reading (small; true there).
- `_UNIT-` l. 170 (RA-066a effectiveness read as the finite-range equivalence; the O bound not carried) — settled; agrees with part 1 (V3-UNCARRIED l. 2159).
- `_V1-` l. 43 (RA-002b) — open, RC-20, for the correction track.
- `_V1-` l. 44 (RA-066b) — open, RC-22, for the correction track.
- `_V1-` l. 45 (the §5.1 l. 1418–1419 echo, owner RA-043 / EvenStages) — open as RC-21, for EvenStages and the correction track; part 1 listed the same line as uncarried here.
- `_V1-` l. 46 (Rem 4.2 at p = 1 considered and not raised) — this pass raises it as FINDING 2, a reading difference, for the wall; the Lean stands under either reading.
- `_V1-` l. 53 (RA-021 held, no spec) — settled; still held.
- `_V1-` l. 54 (RA-035 count_held on the p = 1 clause only) — settled; agrees, and part 1 adds that the remainder of the clause holds under either value of w₁.
- `_V1-` l. 55 (no leg beyond; every other leg printed) — settled; agrees, with the RA-024 kernel-forty reading recorded in its mark.
- `_V2-` l. 28 (n₀(1) = 3 not claimed, not printed) — settled; agrees.
- `_V2-` l. 30 (`ra_035_order_level_one` stated with w₁ = S) — settled; agrees.
- `_V2-` l. 41 (RA-066a at every squarefree p; (6.25) is RA-066b; O bound not carried) — settled; agrees.
- `_V2-` l. 64 (no theorem for RA-021, RA-002b, RA-066b) — settled; re-read here, grep exit 1, 0 lines.
- `_V2-` l. 65 (RA-035 count_held on docstring and yaml) — settled; agrees.
- `BUILD-LOG.md` l. 81 (route_note for RA-015a, RA-052b, RA-058; no other leg departs) — agrees with §(a) and with every mark above; the characteristic-polynomial order computations and the residue enumerations at p = 2, 3, 5 are the printed facts by another calculus, which I read as printed. The call on that reading, if anyone wants it otherwise, is the wall's.

### 2.3 Errata and candidates — §(c), one line each

- `CANDIDATES-root-atlas-2026-11-23.md:15` (RC-02, CONFIRMED; RA-035 unaffected) — agrees: part 1 found the p = 1 clause reading-independent past its first conjunct. Still open: applying RC-02 to the paper — for the correction track and the wall; until then RA-021 stays B.
- `CANDIDATES-root-atlas-2026-11-23.md:31` (RC-02 should land before the rows freeze) — open, for the wall (timing).
- `ERRATA-design-v0.3.md:14` (the splits; three stopped halves) — settled for this unit (RA-002b, RA-066b stopped, no theorem); the ledger rows for the stopped ids are open for whoever flips the rows.
- `CANDIDATES-…-addendum-2-units.md:15` (repair in each place: "p > 1") — open, for the correction track.
- `…addendum-2-units.md:7` (RC-02's fact; three statements false at p = 1) — context; settled as the basis of RC-20/21/22.
- `…addendum-2-units.md:11` (RC-20) — open, correction track.
- `…addendum-2-units.md:12` (RC-21, §5.1 l. 1418–1419) — open, for EvenStages and the correction track.
- `…addendum-2-units.md:13` (RC-22) — open, correction track; its cell "Rem 4.2 (l. 1181–1183) prints the same equivalence WITH 'p > 1'" cites l. 1181–1183 for an equivalence printed at l. 1186–1187, and the "p > 1" it relies on is the no-tie clause's (FINDING 2) — for the correction track to word the repair so Remark 4.2's scope is explicit too.
- `…addendum-2-units.md:21` (RC-23, the identity at l. 1154–1155, in this unit's §4.1) — no Floors statement is affected: the unit reads elliptic as |t| < 2 and hyperbolic as |t| > 2 and never uses parabolic, so the identity (|t| = 2) is in neither class here; open for the Parabolic unit and the correction track. Part 1 did not list it, correctly for this unit's statements; it is in this unit's section all the same.
- `…addendum-2-units.md:36` (no unit repairs a statement) — settled; this unit agrees (FINDING 1 is a declared held clause, not a repair).

### 2.4 What part 2 changes in part 1's reading

Nothing in the findings' substance. FINDING 1 is the manifest's own declared route-other clause; it remains a finding only against the brief's rule that RC-11 is the one sanctioned deviation. FINDING 2 is a reading difference with the record, not an error in the Lean.

## Scan

Unit scan over `lean-papers/RootAtlas/Floors/` (2026-11-23T18:01:25Z): no output; exit 1.

Self-scan over this file (2026-11-23T18:01:25Z, before this section was appended): output `0`; exit 1.

## Summary

edition_read 4467dd95… · e08954fc… (both equal to the brief's); `Challenge.lean` 4e7c5e5b… equal to V₂'s signature. Two V3-FINDINGs (`ra_035_order_level_one`: the declared w₁ = S clause, RC-02, outside the one sanctioned deviation; `ra_036_two_progressions`: the p > 1 scope read from l. 1183's no-tie clause onto all five clauses — the Lean is right, the print's Remark 4.2 rung sentence carries RC-22's p = 1 defect under the syntactic reading). Twenty-four V3-UNCARRIED lines (report only). `Solution.lean`: Mathlib only, fifteen definitions byte-identical, twenty-four statements identical, nothing changes a meaning. Every V3-MARK agrees with the manifest; one disagrees with the unit block (RA-035's p = 1 clause), where the manifest is right.
