# S6 R5 — local rigidity at the one-base control of the weighted Abel fiber

Date: 2026-12-19 UTC\
Scope: one local analytic germ in the already frozen genus-five weighted-Abel
candidate. No weights, target, points, or coefficients were varied. Paper
argument only; no scan, CAS, Lean, or model call.

## Claim

Let `C` be a smooth hyperelliptic curve of genus five with hyperelliptic
involution `ι` and pencil class `H`. Use the fixed weights

```text
a = (−5, −3, −1, 2, 5, 8),   Σaᵢ=6,
Φₐ(p₁,…,p₆) = O_C(Σaᵢpᵢ) ∈ Pic⁶(C).
```

For the known target-fiber control

```text
p₁=p₆=q,  p₂=p₃=p₄=p₅=ι(q),  q+ι(q)∼H,
```

the reduced analytic germ of `Φₐ⁻¹(O_C(3H))` at any non-Weierstrass `q`
has support only on the one-base locus where all six hyperelliptic base
coordinates agree. In particular no point with five distinct base values
can approach this control inside the specified fiber.

This is local to this control curve. It does not show that the full special
fiber has no rank-five point elsewhere.

## Proof

For the slot assignment above, let `S={1,6}`. The sum of weights in `S` is
`3`, and the sum in its complement is also `3`. On a small disk in the
hyperelliptic base around `x₀=π(q)`, choose one sheet `p(x)` and use
`ι(p(x))` for the other sheet. Since `p+ι(p)∼H`, the target condition is
locally equivalent in the Jacobian to

```text
Σᵢ cᵢ A(xᵢ) = 0,
c = (−5, 3, 1, −2, −5, 8),
```

where `A(x)` is a local Abel lift of `p(x)`. The order of the entries is
the original slot order. The coefficients satisfy `Σcᵢ=0`, so the diagonal
`x₁=⋯=x₆` is an exact curve in the fiber.

The coefficient vector has no proper nonempty zero-sum subcollection. Its
positive entries are `8,3,1`, with subset sums
`0,1,3,4,8,9,11,12`; the absolute values of its negative entries are
`5,5,2`, with subset sums `0,2,5,7,10,12` (including multiplicities).
The only common sums are `0` and `12`, corresponding to the empty and full
subcollections.

Use a basis of holomorphic differentials `x^j dx/y`, `0≤j≤4`. Then
`A'(x)` is a nonzero scalar multiple of `(1,x,x²,x³,x⁴)`. At the
non-branch value `x₀`, the five vectors
`A'(x₀),…,A⁽⁵⁾(x₀)` are linearly independent: after removing the nonzero
scalar and lower-jet terms, their determinant is the confluent Vandermonde
determinant of the rational normal quartic.

Suppose an analytic arc in the fiber through the control has base coordinates
`xᵢ(t)`, and set `z(t)=x₁(t)`, `δᵢ(t)=xᵢ(t)−z(t)`. If the arc is not on the
diagonal, let `r>0` be the smallest order of the nonzero `δᵢ`, and write
`δᵢ(t)=tʳ λᵢ+O(tʳ⁺¹)`. Then `λ₁=0` and not all `λᵢ` vanish. Taylor expansion
at the moving center `z(t)` gives

```text
0 = Σ_{k=1}^5 A⁽ᵏ⁾(z(t)) M_k(t)/k! + O(t^{6r}),
M_k(t)=Σᵢ cᵢ δᵢ(t)^k.
```

The five Abel jets form a basis, so each `M_k(t)=O(t^{6r})`. Since `kr<6r`
for `k=1,…,5`, the leading coefficients satisfy the moment equations

```text
Σᵢ cᵢ λᵢᵏ = 0,   k=1,…,5.
```

Also `Σcᵢ=0`, the `k=0` equation.

Group equal values among the `λᵢ` as `α₁,…,α_m` and let `C_j` be the sum of
the corresponding `cᵢ`. Here `m≤6`. The equations for `k=0,…,m−1` form a
Vandermonde system, so each `C_j=0`. If the `λᵢ` had at least two distinct
values, each group would be a proper nonempty subset of the weights, which
is impossible by the subset-sum check. Thus all `λᵢ` are equal; since
`λ₁=0`, all are zero, contradicting the choice of `r`.

No non-diagonal analytic arc exists. By complex analytic curve selection,
there is no other local support through the control. This proves the claim.

## Effect on the open rank-five obligation

The earlier nonempty-fiber point is locally rigid in support, so a rank-five
point cannot be obtained by a small deformation of that point. The exact
remaining question is still whether the same target fiber has a point outside
the union of these one-base control curves with at least five distinct
hyperelliptic base values. The local argument neither proves nor excludes
such points elsewhere.

Nearest record: `2026-12-14-s6-r5-weighted-abel-rank5-paper-check.md`, which
gave the same control as a rank-deficient witness and left rank-five existence
open. This note adds a local support-rigidity result at that control. The
local target and candidate are unchanged; literature-wide novelty is not
claimed.

- `NEW=1` for this candidate-specific local lemma relative to the targeted
  S6 report search; literature-wide priority is unverified.
- No fixed `S₀⁶` cycle or nonzero `P_W` class is produced. `R5=0/1`.
secondary review system secondary review for this persistent task was previously consumed as
`FAILED_UNCONFIRMED`; it was not retried.
