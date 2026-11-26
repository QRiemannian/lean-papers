# V₂ — statement fidelity, unit RA-Reciprocity (RootAtlas/Reciprocity)

edition_read: 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 · e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f 2026-11-23T11:57:03Z

Both digests equal the brief's. `Challenge.lean` read at sha256 `885736c73f2e6d0258b71b141b37dc15af85b0afb3b062194eed44bf2e0bfdb0` (11:57:03Z), recomputed 11:59:43Z with the same value. Inputs read: `B1-PUB.md` l. 2186–2420 (§7 opening, §7.1, §7.2 through Example 7.7), l. 276–286 (§1.5, traces up to sign), l. 1150–1158 (§4.1, elliptic/parabolic/hyperbolic by |t|); the specs RA-069, RA-070, RA-072, RA-073, RA-074, RA-077, items 1–6; `Challenge.lean` in full; `formalization.yaml`. Not read: `_V1-RA-Reciprocity.md`, `BUILD-LOG.md`, any other seat's scratch, `Solution.lean` (absent). One incidental exposure is written down here: a `grep` of RA-069.md's headings printed that file's `V1:` line whole, reasoning included (11:57Z, before any judgment was formed). No other `V1:` line was read.

Seat: V₂, fresh context, Opus. Scratch: `Orchestrator/Chat-Design/cc-handoff/projects/reputation-play/atlas-lean/units/Reciprocity/scratch/V2/` — `probe.lean` (= `Challenge.lean` with `pp.numericTypes`/`pp.coercions` `#check`/`#print` lines added before `end`), `probe.out`.

## Elaboration probe
Waited first: `pgrep -f 'check[.]sh --allow-dirty'` printed nothing (exit 1, 11:59:11Z); `tools/waitlean.sh` exited 0 at 11:59:15Z (it left no `waits.log`; no wait took place). `lake env lean probe.lean` under `perl alarm 600`: exit 0, 11:59:15Z → 11:59:33Z. Counted with `grep -c`: 26 `declaration uses 'sorry'` warnings (26 theorems), 0 `error` lines. The printed elaborations settled the coercions that could hide junk values:
- `ra_073_criterion`: `(↑M).trace = ↑t ∨ (↑M).trace = -↑t` — the negation is in ℤ, so ℕ has no say in the trace sign; (7.13) is `↑t ^ 2 - 4 = s ^ 2 + (2 * b) ^ 2` in ℤ.
- `ra_074_trace_eta`: `hN` elaborates as `u ^ 2 - ↑D * v ^ 2 = -4` in ℤ (no truncated ℕ subtraction); the conclusions are in ℝ with `√↑D`.
- `ra_077_fifteen`: `13 % 4 = 1` sits in ℕ, the decompositions and products in ℤ, as intended.
- `ra_073_even_leg`: `%` is `Int.emod` on ℤ (non-negative remainder for divisor 4).
- `#print axis` / `#print Threads` match the source text (no hidden argument).

## Per-definition table
| definition | the paper's object (locus) | reading | verdict |
|---|---|---|---|
| `IsHyp M` := `2 < \|tr M\|` | hyperbolic means \|t\| > 2 (l. 1155), with the trace taken up to sign (l. 280) | The paper's criterion as printed. It is sign-blind and the same for every conjugate. | V2-GREEN |
| `IsBdryFix M r` := `c r + d ≠ 0 ∧ (a r + b)/(c r + d) = r` (r : ℝ) | the fixed points of M (l. 2225), i.e. the endpoints of the axis | This is the Möbius fixed-point condition itself, not (7.4), so (7.4) stays a claim. For hyperbolic M ∈ SL(2,ℤ): c ≠ 0, because c = 0 forces a = d = ±1 and \|tr\| = 2. So ∞ is not fixed. At the pole r = −d/c the quadratic (7.4) evaluates to 1/c ≠ 0, so the guard `c r + d ≠ 0` drops no fixed point. For hyperbolic M the predicate therefore holds at exactly the two real endpoints. No `/`-by-zero accident: the guard excludes it. | V2-GREEN |
| `axis M` := points of ℍ with `(x − r₁)(x − r₂) + y² = 0` for some distinct fixed r₁ ≠ r₂ | the axis: the geodesic between the two real fixed points (l. 2209–2211, 2225–2234) | `(x − r₁)(x − r₂) + y² = 0` is the circle centred at (r₁+r₂)/2 with radius \|r₁−r₂\|/2. Restricted to ℍ it is the hyperbolic geodesic with endpoints r₁ and r₂. For hyperbolic M the existential ranges over the one unordered pair, so this is the axis. It is not empty (unlike the parabolic or elliptic case, where it is empty), and it is not "everything" (the M = ±1 case, where it is all of ℍ). Every use in the unit is under hyperbolicity: `IsHyp` in RA-069 and RA-070, trace ±t with t ≥ 3 in RA-073, trace ±(u²+2) ≥ 3 in RA-074, and conjugates of a hyperbolic M in `InvertedOnAxis`. So the degenerate values are never reached. | V2-GREEN |
| `Threads M` := `∃ γ : SL(2,ℤ), γ • i ∈ axis M` | threads the orbit of i: the axis meets PSL(2,ℤ)·i (l. 2210–2211; Thm 7.1 (i) l. 2239–2240) | Mathlib's Möbius action of SL(2,ℤ) on ℍ, on which −1 acts trivially, gives SL(2,ℤ)·i = PSL(2,ℤ)·i. This is any orbit point on the axis, not only i itself. It holds for no matrix by accident, since the axis is a single geodesic for hyperbolic M. It carries no hard step. | V2-GREEN |
| `Reciprocal M` := `∃ g, g M g⁻¹ = M⁻¹ ∨ g M g⁻¹ = −M⁻¹` | [M] = [M⁻¹] in PSL(2,ℤ) (l. 2209–2210; (ii) l. 2242) | Conjugacy in PSL(2,ℤ), lifted: ḡ M̄ ḡ⁻¹ = M̄⁻¹ holds exactly when g M g⁻¹ = ±M⁻¹ in SL(2,ℤ). The conjugator is in SL, not GL or PGL. | V2-GREEN |
| `HasSymmRep M` := `∃ g, (g M g⁻¹)ᵀ = g M g⁻¹` | [M] contains a symmetric matrix ((iii) l. 2244) | The PSL class lifts to {±g M g⁻¹}, and N is symmetric exactly when −N is, so leaving out the sign loses nothing. This is membership in the class, not symmetry of M itself. | V2-GREEN |
| `InvertedOnAxis M` := `∃ g J, J² = −1 ∧ J N J⁻¹ = ±N⁻¹ ∧ ∃ p : ℍ, J • p = p ∧ p ∈ axis N`, with N = g M g⁻¹ | some representative is inverted by an involution of the group whose fixed point lies on its axis ((iv) l. 2246–2247) | "Involution of the group" means order 2 in PSL(2,ℤ). In SL(2,ℤ), J² = 1 forces J = ±1 (otherwise the eigenvalues are 1 and −1 and det = −1), so J² = −1 is exactly order 2 in the quotient. Such a J has trace 0 and a single fixed point in ℍ, which matches the printed "whose fixed point". The fixed point must lie on the axis of the same representative it inverts ("its axis"). **The trap:** the definition does not say J is conjugate to S, and does not say p ∈ PSL(2,ℤ)·i. Both are the hard content of (iv) ⇒ (i) and (ii) ⇒ (i), and they stay conclusions. | V2-GREEN |

## Per-theorem table
| theorem | printed words (locus) | reading | verdict |
|---|---|---|---|
| `ra_069_S` | (7.1): S = (0 −1; 1 0), "the elliptic element of order 2 of PSL(2,ℤ) fixing the point i" (l. 2204–2209) | Exact matrix. Elliptic is \|tr\| < 2 (l. 1155). Order 2 in PSL is S² = −1, S ≠ ±1. Fixing i uses the Möbius action. "Projects to the order-2 cone point" is not claimed (spec §6). | V2-GREEN |
| `ra_069_conj_inv` | (7.2), for every M of determinant 1 (l. 2213–2217) | Exact entries (d −c; −b a) and (d −b; −c a), for every M ∈ SL(2,ℤ). Recomputed by hand: S M = (−c −d; a b), then S M S⁻¹ = (d −c; −b a). | V2-GREEN |
| `ra_069_symm_iff` | (7.3), "as an identity of matrices" (l. 2219–2221) | Exact equality in SL(2,ℤ) iff b = c, as printed. No sign. | V2-GREEN |
| `ra_069_neg_reading` | "that forces a = d = 0 and b = −c, hence M = ±S, which is elliptic" (l. 2223–2224) | The hypothesis is the second PSL reading itself. The conclusions are the printed four. Hand check: d = −d, a = −a, c = −b; det = b² = 1; so M = ±S with trace 0. | V2-GREEN |
| `ra_069_psl_reading` | "so for hyperbolic M the two readings of (7.3) coincide" (l. 2224–2225) | Under `IsHyp M`, the PSL disjunction holds iff b = c. That is "coincide" in its working form: both readings equal the b = c condition. | V2-GREEN |
| `ra_069_fixed_points` | "The fixed points of M solve (7.4)" (l. 2225–2227) | Stated in the printed direction (fixed point ⇒ root). It is stated for real fixed points, which for hyperbolic M (the section's object) are all of them. It is not stated for the complex fixed point of an elliptic M. The sentence sits inside the hyperbolic setting of the axis, so this is the printed domain, not a weakening of it. The converse is not claimed (spec §6). | V2-GREEN |
| `ra_069_root_product` | "whose root product is −b/c" (l. 2229) | Hyperbolic M with two distinct fixed points gives c ≠ 0 and r₁r₂ = −b/c. The hypotheses are satisfiable for every hyperbolic M, so the statement is not vacuous. c ≠ 0 is a conclusion, which guards the `/` on ℝ. | V2-GREEN |
| `ra_069_b_eq_c` | (7.5) b = c ⟺ z₊z₋ = −1 (l. 2229–2231) | Same hypotheses as the root product, and the printed equivalence. | V2-GREEN |
| `ra_069_through_i` | "z₊z₋ = −1 says precisely that the endpoint pair is preserved by z ↦ −1/z, that is, that the axis passes through i" (l. 2232–2234) | The set form {−1/r₁, −1/r₂} = {r₁, r₂}. I checked Lean's junk value −1/0 = 0: with r₁ = 0 (and r₂ ≠ 0) the set equality fails, as it should, because r₁r₂ = 0 ≠ −1. So the junk value never makes the iff true by accident. The axis clause: I has x = 0, y = 1, so membership reads r₁r₂ + 1 = 0 over the one pair of endpoints. | V2-GREEN |
| `ra_069_axis_i` | (7.3) with (7.5): b = c ⟺ the axis passes through i (l. 2219–2234; Step 1 l. 2251–2252) | Under `IsHyp M`, i ∈ axis M ⟺ b = c. Both sides are about the printed objects. | V2-GREEN |
| `ra_070_equivalences` | Thm 7.1 (i)⟺(ii)⟺(iii)⟺(iv) for a hyperbolic class (l. 2236–2247) | The domain is every hyperbolic M ∈ SL(2,ℤ), a lift of every hyperbolic PSL class. The only hypothesis is `IsHyp M`. Neither hard step (every order-2 element is conjugate to S; every inverter is an involution with its fixed point on the axis) appears as a hypothesis or inside a definition. `List.TFAE` over the four printed conditions. | V2-GREEN |
| `ra_070_threads_class` | (i) "of some — hence of every — representative" (l. 2239–2240) | The representatives of [M] are ±g M g⁻¹. The statement covers conjugation for every g, and negation. Composing the two (applied to the hyperbolic g M g⁻¹) gives every representative. | V2-GREEN |
| `ra_072_det` | (7.9): (5 2; 2 1) is a representative, so it has determinant 1 (l. 2296) | Exact. | V2-GREEN |
| `ra_072_half_turns` | (7.9)–(7.11) (l. 2295–2305) | `hM` and `hσ` name the printed matrix and the printed word T² S T⁻². They carry no step, and both are satisfiable (`ra_072_det`). Exact where the print gives a matrix: tr M = 6, M symmetric, σ₂ = (2 −5; 1 −2), trace 0, σ₂ S = (−5 −2; −2 −1) = −M. Hand check: T² S = (2 −1; 1 0), times T⁻² gives (2 −5; 1 −2). σ₂(2+i) = (−1+2i)/i = 2+i. The involutions are S² = σ₂² = −1, and the fixed points are i and 2+i. "= M in PSL(2,ℤ)" is the equality of images under `QuotientGroup.mk`. The inversions: S's is exact (printed (7.3) at b = c = 2), σ₂'s is up to sign. For this M the two forms are equivalent (σ₂ M σ₂⁻¹ = −M⁻¹ would have trace −6 ≠ 6), which is the paper's own "the two readings coincide" (l. 2224). So the asymmetry changes no content. | V2-GREEN |
| `ra_073_symmetric_core` | "A symmetric M = (a b; b d) of trace t and determinant 1 exists exactly when a(t−a) − b² = 1, that is, when (7.12)" (l. 2310–2314) | Pointwise in (t, a, b) with d = t − a. This gives the printed existence equivalence directly. Hand-expanded: (2a−t)² + 4b² = t² − 4 ⟺ at − a² − b² = 1. | V2-GREEN |
| `ra_073_even_leg` | "t² − 4 ≡ 0 or 1 (mod 4) … the even leg of any representation … may be taken to be 2b" (l. 2316–2318) | Remainder in {0, 1} (Int.emod), and every representation has an even leg. That is the content of "may be taken to be 2b". No range is set on t, as in the print. Small t is harmless: t = 0 is vacuous (−4), and t = ±1 gives −3 emod 4 = 1. | V2-GREEN |
| `ra_073_criterion` | Thm 7.4 (7.13): t ≥ 3 integer; some class of trace t threads ⟺ t² − 4 = s² + (2b)², b ≠ 0, solvable in integers (l. 2320–2323) | t : ℕ with 3 ≤ t is the printed domain. "Of trace t" is read up to sign (l. 280), in ℤ (see the probe). The left side is existence of a threading element. It is the claim, never assumed. | V2-GREEN |
| `ra_073_odd` | (7.14), t odd: t² − 4 a sum of two squares (l. 2323–2325) | The equivalence with (7.13) is the printed "equivalently". ℕ subtraction is exact since t² ≥ 9. | V2-GREEN |
| `ra_073_even` | (7.14), t even: ¼(t² − 4) a sum of two squares (l. 2323–2325) | Same as the odd case. ℕ division is exact since 4 ∣ t² − 4 for even t. | V2-GREEN |
| `ra_073_two_squares` | "no prime ≡ 3 (mod 4) divides the relevant quantity to an odd power" (l. 2326–2327) | At each parity, "the relevant quantity" is (7.14)'s. The statement quantifies over all primes q ≡ 3 mod 4 with even `padicValNat`, as printed. The quantity is positive in both branches (t ≥ 3; for even t ≥ 4 it is ≥ 3), so `padicValNat` takes no junk 0 argument. | V2-GREEN |
| `ra_074_witness` | (7.15) and the witness (s, b) = (u², u) = (t − 2, ·) (l. 2345–2350) | u ≥ 1 and t = u² + 2 are the printed hypotheses. The chain is stated link by link, then the witness: t² − 4 = (u²)² + (2u)², u ≠ 0, u² = t − 2. | V2-GREEN |
| `ra_074_trace_eta` | "t being the trace of η² for the unit η = ½(u + v√D) of norm −1"; b = Tr η (l. 2346–2349) | Norm −1 is u² − Dv² = −4 in ℤ (probe). η·η′ = −1, η + η′ = u (= Tr η = b), and η² + η′² = u² + 2 (= Tr η² = t). The hypotheses are satisfiable (u = v = 1, D = 5). "Containing the traces of Theorem 3.3" is not claimed (spec §6; RA-022). | V2-GREEN |
| `ra_074_threads` | "and every such trace threads" (l. 2350) | Some element of trace ±(u² + 2) with `Threads`. This is the same reading of "a trace threads" as Theorem 7.4's, through the unit's `Threads`. No new definition. | V2-GREEN |
| `ra_077_fifteen` | Example 7.7, row t = 15; (7.17) (l. 2400–2404, 2408) | Every printed cell: 13 and 17 are prime, ≡ 1 mod 4, not squares. 13 = 2² + 3² and 17 = 1² + 4². 221 = 13·17 = 11² + (2·5)², witness (11, 5). Rechecked by hand. | V2-GREEN |
| `ra_077_thirtynine` | Example 7.7, row t = 39 (l. 2400–2404) | Every printed cell: 37 = 1² + 6² and 41 = 4² + 5². 1517 = 37·41 = 29² + 26², witness (29, 13). Rechecked by hand. | V2-GREEN |
| `ra_077_gaussian` | (7.18) and "221 is odd, so exactly one coordinate is even in every representation" (l. 2409–2411) | (2+3i)(1−4i) = 2 + 12 − 5i = 14 − 5i in `GaussianInt`, and 14² + 5² = 221. "Exactly one even" is `Even x ↔ ¬ Even y`, over every integer representation. The table witness (11, 5) and the (7.18) representation 14² + 5² are both printed. The print does not say one produces the other, and the Lean does not link them. Faithful. | V2-GREEN |

Sign-convention placements, checked against the print:
- Exact in SL(2,ℤ) where the print gives a matrix identity: (7.2), (7.3), (7.9), (7.10), (7.11) "= −M", and S's inversion of the symmetric M.
- Up to sign where the print speaks in PSL(2,ℤ): `Reciprocal`, `InvertedOnAxis`, `ra_069_psl_reading`, σ₂'s inversion.
- Through `QuotientGroup.mk` for (7.11)'s "= M in PSL(2,ℤ)".
- Traces up to sign throughout, through \|·\| or `= t ∨ = −t`.

No placement is stronger or weaker than the printed words in content.

Cross-unit import: `Challenge.lean` line 1 is `import Mathlib` and nothing else.

## Drifts
None. No definition carries a hard step. No hypothesis is vacuous or carries a conclusion. No junk value of `/`, `-` or `%` makes a statement true by accident (each checked above, with the coercions read from the elaborator). No statement is printed-false. No V2-CC.

## Verdict
**V2-GREEN** for all 26 theorems and all 7 definitions, legs RA-069, RA-070, RA-072, RA-073, RA-074, RA-077.

## Signature
`shasum -a 256 RootAtlas/Reciprocity/Challenge.lean` = `885736c73f2e6d0258b71b141b37dc15af85b0afb3b062194eed44bf2e0bfdb0` (11:59:43Z) = `statement_sha256_draft:`. At 2026-11-23T12:01:52Z I re-read the digest in the same command as the act: still equal. Then I appended these two lines after it in `formalization.yaml`:
```
statement_sha256: "885736c73f2e6d0258b71b141b37dc15af85b0afb3b062194eed44bf2e0bfdb0"
v2_signed: "2026-11-23T12:01:52Z"
```
At the same clock, each of the six specs got its line: `V2: V2-GREEN 2026-11-23T12:01:52Z — …`.

## Files written
- `lean-papers/specs/_V2-RA-Reciprocity.md` (this file)
- `lean-papers/specs/RA-069.md`, `RA-070.md`, `RA-072.md`, `RA-073.md`, `RA-074.md`, `RA-077.md`: one `V2:` line appended to each
- `lean-papers/RootAtlas/Reciprocity/formalization.yaml`: `statement_sha256` and `v2_signed` appended
- scratch: `…/units/Reciprocity/scratch/V2/probe.lean`, `probe.out`

## Scan
Self-scan run 2026-11-23T12:01:59Z, after every write except this section (which adds no scan word):
```
_V2-RA-Reciprocity.md:0 · RA-069.md:0 · RA-070.md:0 · RA-072.md:0 · RA-073.md:0 · RA-074.md:0 · RA-077.md:0 · formalization.yaml:0 — exit 1 (clean)
```
