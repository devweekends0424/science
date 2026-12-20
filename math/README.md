# Mathematical research catalogue

Updated 2026-12-02. English-first Markdown and JSON, with small reproducible source files.

| ID | Result | Status |
|---|---|---|
| S26-N9-FFT-001 | [Character sum as additive convolution](hodge/n9-character-sum.md) | PAPER_PROOF |
| S26-N9-FIBER-001 | [Dickson fiber multiplicities and orbit counts](hodge/n9-character-sum.md#fiber-multiplicities) | PAPER_PROOF |
| S26-N9-EXACT-001 | [Exact N9 computation](hodge/n9-character-sum.md) | EXACT_COMPUTATION |
| S26-FROB-K-003 | [Frobenius polynomial reconstruction](hodge/frobenius-polynomial.md) | CONDITIONAL |
| S26-FROB-005 | [Irreducibility and root-of-unity exclusion](hodge/frobenius-polynomial.md) | EXACT_COMPUTATION + PAPER_PROOF |
| S26-BOTH | [Hodge square and sixth-power reductions](hodge/s2-s6-reductions.md) | CONDITIONAL |
| Hodge-Square / Hodge-Sixth-Power | Hodge conjecture for the specified powers | OPEN |

[JSON index](index.json) · [Hodge research overview](hodge/README.md) · [Existing P vs NP notes](../research/p-vs-np/README.md)

PAPER_PROOF means an ordinary mathematical argument is supplied, not peer reviewed or formally verified. EXACT_COMPUTATION means a finite algorithm was executed with exact arithmetic; its implementation and assumptions remain auditable. CONDITIONAL means the conclusion depends on explicitly stated hypotheses. OPEN means no proof is asserted.

Provenance: research directed by the archive maintainer; AI-assisted discussions with ChatGPT, Claude, Hydrogen and Codex. The present archive is a curated subset, not a claim of sole discovery or mathematical novelty. The N9 code was generated in ChatGPT and rerun on 2026-12-01. A separate Claude reproduction was reported by the maintainer; that source was not available for direct audit. No Lean execution is claimed for this release. No private repository or raw chat logs have been copied. Existing public P vs NP materials are linked, not re-audited here.

## Additional formula notes, 2026-12-02

| ID | Result | Status |
|---|---|---|
| S26-TRACE-002 | [Sparse Dickson character sums](hodge/picard-parity-reduction.md#sparse-character-sums-without-real-multiplication) | PAPER_PROOF |
| S26-GEO-003 | [Dickson differential and discriminant identities](hodge/picard-parity-reduction.md#dickson-and-discriminant-identities) | PAPER_PROOF |
| S26-NS-PARITY-001 | [Cyclotomic exclusion using parity](hodge/picard-parity-reduction.md#parity-alone-excludes-cyclotomic-factors) | CONDITIONAL |
| S26-NS-002 | [Residual Picard-rank reduction](hodge/picard-parity-reduction.md) | CONDITIONAL |
| S26-MID-004 | [Middle exterior star and order-seven map](hodge/middle-exterior-trace.md#middle-exterior-power-and-order-seven) | CONDITIONAL |
| S26-MID-DETECT-001 | [Projected trace detector](hodge/middle-exterior-trace.md#three-complete-linear-tests) | CONDITIONAL |
| S26-HERMITE-002 | [Hermite elimination for weighted divisors](hodge/pell-wronskian-obstruction.md#hermite-elimination) | PAPER_PROOF |
| S26-FILTER-22 | [Pell–Wronskian graph obstruction on distinct nonbranch locus](hodge/pell-wronskian-obstruction.md) | CONDITIONAL |
| S26-FILTER-23 | [Fixed-multiplicity singular graph obstruction on distinct nonbranch locus](hodge/singular-graph-obstruction.md) | CONDITIONAL |

All new notes are unreviewed and not Lean-verified. The two main Hodge targets remain OPEN.
