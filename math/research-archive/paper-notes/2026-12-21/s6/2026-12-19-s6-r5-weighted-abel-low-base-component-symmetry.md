# S6 R5 — low-base components of the weighted Abel fiber have odd stabilizers

Date: 2026-12-19 UTC\
Scope: the fixed genus-five hyperelliptic fiber
`Φₐ⁻¹(O_C(3H))`, `a=(−5,−3,−1,2,5,8)`. Paper proof for its positive-dimensional
components; no computation or coefficient variation.

## Claim

Let `Y` be a positive-dimensional irreducible component of the reduced
support of this fiber, and suppose its generic tuple uses at most five
distinct values of the hyperelliptic base `P¹`. Then there are distinct
slots `i,j` such that `p_i=p_j` identically on `Y`. Consequently the odd
transposition `(i j)` fixes `Y` pointwise and annihilates its class under the
full alternating projector.

Thus any component of this fixed-curve incidence with a potentially
nonzero alternating class must generically use all six distinct
hyperelliptic base values. This is a necessary condition, not an existence
claim.

## Proof

Work at a generic smooth point of `Y`, away from branch values, and fix the
partition of slots according to their equal base values. For each block `B`
choose one sheet `p(x)` above its base coordinate; the slots in that block
are locally either `p(x)` or `ι(p(x))`. Define its signed coefficient

```text
c_B = Σ_{i∈B, p_i=p(x)} a_i − Σ_{i∈B, p_i=ι(p(x))} a_i.
```

The derivative of the Abel map along the block's base coordinate is
`c_B·v(x)`, where `v(x)` is the canonical evaluation vector. Since the
canonical map of a genus-five hyperelliptic curve is the rational normal
quartic, evaluation vectors at any `k≤5` distinct base values are linearly
independent. If all `c_B` were nonzero, the restricted Abel map on this
`k`-dimensional base stratum would have differential rank `k`; its level
set would be locally zero-dimensional. That contradicts positive
dimensionality of `Y`. Hence some block `B` has `c_B=0`.

Every `a_i` is nonzero, so `|B|≥2`. If `|B|≥3`, at least two slots in
`B` lie on the same sheet. Those two surface points are equal throughout
the generic stratum and hence on its closure `Y`; their transposition fixes
`Y` pointwise.

If `|B|=2`, cancellation requires `|a_i|=|a_j|`. In the fixed vector the
only such pair is slots `{1,5}`, with weights `−5,+5`. Their signed sum
vanishes only when they lie on the same sheet, so `p₁=p₅`; `(1 5)` fixes
`Y` pointwise. This proves the claim.

## Consequence and limit

Any positive-dimensional fiber component with at most five base values is
individually killed by the alternating projector, even if it has exactly
five distinct base values and hence rank-five Abel differential at a
special point. A potentially useful alternating contribution from this
incidence must come from a component whose generic point has six distinct
base values and whose component cycle has no odd slot stabilizer.

Nearest records: the rank-five paper check leaves a five-base point
unconstructed; the local one-base rigidity and multidegree-support notes
concern the known special-fiber loci. This lemma classifies the stabilizer
of every positive-dimensional component with at most five base values.
It does not prove the existence of a six-base component or a nonzero
alternating class. Literature-wide novelty is unverified.

- `NEW=1` for this fixed-weight component reduction relative to the targeted
  local S6 records.
- Fixed `S₀⁶` positive `W` witness: `R5=0/1`.
- No scan, CAS, Lean, external call, or model invocation. secondary review system review for
  the persistent task remains consumed as `FAILED_UNCONFIRMED`.
