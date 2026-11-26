# RA-048a-min — Theorem 5.5's Verification, the minimizer list (split from RA-048a) — STOPPED

**CC-CANDIDATE** — the printed minimizer list "minimizers are $(2)$ at $k = 1$, $(1,4)$ at $k = 2$, and" … omits the minimizer (3) at k = 1 and the inverse class (3, 4ᵏ⁻¹) at 3 ≤ k ≤ 11; read as the list of minimizers it is false as served. Filed wording: **W-F4**, `correction-wave/CC-A1-root-atlas-table-11-1-density-2026-10-29.md` l. 69. Not repaired; the sub-leg stays OPEN and uncounted.

## 1. Header

- `row:` L:RA-048a-min
- `unit:` RootAtlas/Golden
- `paper:` *The Root Atlas of the Modular Neighborhood*
- `source_sha256:` 4467dd959a8a030d1a840fa751ebdba450048ac1cbf45767f4cb07e09daa1dc5 (`shasum -a 256` at 2026-11-23T12:01:07Z)
- `pdf_sha256:` e08954fc5b5970ffdab42bd9ebd48fde40cab7ec418052230e9ffc07a3e2e00f (same clock)
- `locus:` §5.3, Theorem 5.5, *Verification*, l. 1597–1599 inside the leg range l. 1595–1611; pdf p. 39.
- `grade:` A-local [G5]
- `route:` other
- `beyond:` true (as the parent row; the sub-leg is stopped)
- `count_held:` none
- `spec_clock:` 2026-11-23T12:26:30Z

## 2. Printed statement, verbatim

l. 1595–1599:

> *Verification.* Exhaustively over all $4^k$ cyclically reduced words with syllable count
> $k = 1,\dots,11$ — $5{,}592{,}404$ words visited — the minimal hyperbolic $|\text{trace}|$ at
> syllable count $k$ is exactly $(k+1)\varphi$ at $k = 1$ and at $3 \le k \le 11$, and $3 + \varphi$ at $k = 2$, strictly increasing in $k$ over that range; the
> minimizers are $(2)$ at $k = 1$, $(1,4)$ at $k = 2$, and $(1^{k-1},2)$ for $3 \le k \le 11$
> [App. A]. **The minimality is proved above and not searched, and it rests on a single channel**: a

## 3. Formal reading

- **The defect, exactly.** At k = 1 the printed list names (2) only; Theorem 5.5 itself prints "attained exactly by the cyclic words $(2)$ and $(3)$" (l. 1555), and `checks.out` (exact, `scratch/M/checks.py`)
  finds the k = 1 minimizers {(2), (3)}, the k = 2 minimizer (1, 4), and at k = 3, 4 the two cyclic words
  (1ᵏ⁻¹, 2) and (3, 4ᵏ⁻¹). The (3, 4ᵏ⁻¹) word is the inverse class of (1ᵏ⁻¹, 2) under the reverse-and-
  complement map of Prop 7.10 (l. 2496), of the same |trace|.
- **The filed wording (W-F4), not applied:** "the minimizers are (2) and (3) at k = 1, (1,4) at k = 2,
  and (1^{k−1},2) with its inverse class (3,4^{k−1}) for 3 ≤ k ≤ 11 [App. A]."
- Read as "the minimizers include" the clause would be true and weaker than its words; the spec does not
  choose that reading (it would be a neighbour that makes the clause easier).

## 4. Target declarations

Classifier of record, `tools/ledger_names.py` on `.lake/packages/mathlib` (mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`), runs of 2026-11-23T12:10:50Z, 12:16:54Z and 12:25:49Z, output `Orchestrator/…/units/Golden/scratch/M/names.out`:

```
IsLeast	FOUND _root_ Mathlib/Order/Bounds/Defs.lean:45
```

No Lean target: the sub-leg is stopped. CP's `G5.g5_u5_lad_b_one` (:100) and `G5.g5_u5_lad_b_ge3` (:111) state the corrected list.

## 5. Intended Lean statement

None — CC-CANDIDATE. The parent leg RA-048a carries the ladder's true clauses.

## 6. What the leg does not claim

Everything: the sub-leg is stopped as CC-CANDIDATE (W-F4).

## 7. Status

CC-CANDIDATE — OPEN, uncounted; split from RA-048a for V₁'s sign-off.

V1: V1-CC 2026-11-23T12:39:40Z — and V1-SPLIT-OK. My own reading of l. 1597–1599: the "minimizers are $(2)$ at $k = 1$, $(1,4)$ at $k = 2$, and $(1^{k-1},2)$" is a list of the minimizers, and the paper's cyclic words are oriented classes (Theorem 5.5 itself, l. 1555, names (2) and (3) as two minimizers; Prop 7.10 lists SU² and SU³ as two classes). Independent exact enumeration (`scratch/V1/v1_checks.out`, k ≤ 9): the minimizing necklaces are {(2), (3)} at k = 1, {(1,4)} at k = 2, and {(1ᵏ⁻¹,2), (3,4ᵏ⁻¹)} at every 3 ≤ k ≤ 9. The printed list omits (3) and (3,4ᵏ⁻¹): false as served. Agree with M's CC-CANDIDATE and with the filed wording W-F4 (CC-A1 l. 69). The include-reading is rightly refused. Goes to the correction track, uncounted. Lean widths: 0 Lean line(s) over 100 code points.
