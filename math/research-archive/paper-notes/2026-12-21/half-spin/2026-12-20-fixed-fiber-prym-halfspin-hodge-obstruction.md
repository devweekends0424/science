# Fixed-fiber cyclic-seven Prym product cannot be a fixed half-spin carrier

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Status:** `CANDIDATE_HODGE_ISOMORPHISM_OBSTRUCTED / GENERAL_G3_OPEN`\
**Fixed target:** unchanged `S0`.\
**Scope:** only `A_S0=P_(1/2) x P_1` from the two fixed x-fibers in the
named certificate. No test-pair or other carrier is identified.

## Input Hodge types

For each `q in {1/2,1}`, the fixed-fiber certificate constructs the degree-7
Prym `P_q` with `F=Q(zeta_7)`-rank two and, at every complex embedding of
`F`,

```text
h^(1,0)(H^1(P_q)) = h^(0,1)(H^1(P_q)) = 1.
```

Therefore `A_S0=P_(1/2) x P_1` has `F`-rank four and at each complex
embedding has multiplicities `(h^(1,0),h^(0,1))=(2,2)`.

The fixed-period half-spin certificate constructs `W1,W2`, each of `F`-rank
four. At the distinguished real place both have `(2,2)`. At each compact
real place their types are complementary pure types `(4,0)` and `(0,4)`:
for either chosen half-spin factor, one embedding of the conjugate pair has
`(4,0)` and the other has `(0,4)`.

## First obstruction: embeddingwise multiplicity

An `F`-linear Hodge isomorphism must preserve the Hodge multiplicities at
each embedding `tau:F->C`. At a compact real place, the candidate has
`h^(1,0)_tau=2` at both conjugate embeddings, while a fixed half-spin factor
has the pair `4,0` (or `0,4` for the complementary factor). Thus the
embeddingwise multiplicities disagree. No `F`-linear Hodge isomorphism

```text
H^1(A_S0,Q) ~= W1    or    H^1(A_S0,Q) ~= W2
```

exists with the stated `F` actions. The agreement `(2,2)` at the distinguished
place does not remove this compact-place obstruction.

An algebraic `F`-linear projector cannot repair the mismatch: after scalar
extension to a fixed embedding it selects a Hodge subspace and cannot
increase the candidate's `(1,0)` multiplicity from two to four. A weight-zero
rank-one Hodge twist cannot repair it while keeping the result an effective
weight-one Hodge structure either. If the twist has type `(r,-r)` at that
embedding, a candidate vector of type `(1,0)` becomes `(1+r,-r)` and one of
type `(0,1)` becomes `(r,1-r)`; both types are effective only when `r=0`.

This proves a candidate-specific obstruction before attempting a cycle from
`S0`. It does not exclude different fixed-S0 geometric carriers or an
unrelated G3 cycle.

## Gate update

| Requirement | State |
|---|---|
| Two fixed fibers and their Prym product | `CONSTRUCTED` in the source certificate |
| Candidate `F`-rank four | `PROVED` in the source certificate |
| Candidate distinguished-place type | `MATCHES (2,2)` |
| Candidate compact-place type | `(2,2)` at both embeddings |
| Fixed half-spin compact-place type | complementary pure `(4,0)/(0,4)` |
| F-linear Hodge identification with either fixed half-spin factor | `OBSTRUCTED` by multiplicities |
| Algebraic G3 cycle on this or another fixed carrier | `OPEN` |
| G4 nonzero equalizer projection of a G3 cycle | `OPEN` |
| Fixed-carrier binding of any unrelated test pair | `UNKNOWN` unless separately sourced |

## Sources and controls

- Candidate types: `[internal reference omitted]`.
- Fixed-period half-spin types: `[internal reference omitted]` and `[internal reference omitted]`.
- This is an embeddingwise Hodge-dimension argument; no period integral,
  endomorphism-field equality, or genericity claim is used.
- No Goal update, computation, Lean/CAS, external publication, or secondary review system
  retry. S6-MAIN, support-complex, HODGE-0A, QUARTA, and `S0` are unchanged.
  No withdrawn OpenAI theorem is used.
