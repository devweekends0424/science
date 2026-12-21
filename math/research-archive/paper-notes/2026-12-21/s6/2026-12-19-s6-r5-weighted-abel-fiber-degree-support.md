# S6 R5 — multidegree forces more support in the weighted Abel fiber

Date: 2026-12-19 UTC\
Scope: the fixed genus-five weighted-Abel test fiber already under review,
`Φₐ⁻¹(O_C(3H))`, for `a=(−5,−3,−1,2,5,8)`. This is a paper-level
cohomological calculation, not a scan or a fixed-`S₀⁶` witness.

## Refined fiber class and its six coordinate degrees

Let `C` be a smooth genus-five curve with Jacobian `J`, hyperelliptic pencil
`H`, and weighted Abel morphism

```text
Φₐ : C⁶ → J,
(p₁,…,p₆) ↦ O_C(Σ aᵢpᵢ − 3H).
```

The target is degree zero since `Σaᵢ=6=deg(3H)`. Let `F^!∈A₁(Φₐ⁻¹(0))`
be the refined pullback of the origin class. This is defined even if the
special fiber has excess components.

For each slot `j`, let `ξ_j` be the pullback of a point divisor from the
`j`th copy of `C`. Intersecting the refined class with `ξ_j` is the
topological degree of the restricted five-variable sum map. For five
nonzero weights `b_i` on a genus-five curve this degree is
`5!∏ b_i²`: the unweighted Abel map `C⁵→J` has degree `5!`, and the
factorwise multiplication maps scale its top degree by `∏b_i²`. Therefore

```text
∫ F^!·ξ_j = 5! ∏_{i≠j} a_i².
```

In slot order these six exact values are

```text
(6,912,000, 19,200,000, 172,800,000,
 43,200,000, 6,912,000, 2,700,000).
```

They are not all equal.

The weighted sum map is dominant because at five points with distinct
canonical images its differential columns are the five independent
canonical evaluations, each multiplied by a nonzero `b_i`. Properness then
makes it generically finite. Its degree formula is the corresponding
topological-degree identity, so it applies to every target translate,
including the special class `3H`.

## The only one-base curve

If all six points lie over one hyperelliptic base value `x`, choose a sheet
point `q` and let `S` be the slots equal to `q`; the other slots equal
`ι(q)`. The relation to `3H` is equivalent to

```text
(Σ_{i∈S}a_i − 3)·(q−ι(q)) = 0 in J.
```

For a one-dimensional family as `q` varies, the coefficient sum must be
`Σ_{i∈S}a_i=3`, since `q↦q−ι(q)` is nonconstant and the kernel of a
nonzero multiplication map on `J` is finite. Direct subset-sum comparison
for the fixed six weights gives exactly

```text
S={1,6}       or       S={2,3,4,5},
```

which are complements and parameterize the same curve
`D(q)=(q,ι(q),ι(q),ι(q),ι(q),q)` up to reparameterization. Other one-base
solutions, if any, are isolated points and do not support a 1-cycle.
Each coordinate projection `D→C` has degree one, so any 1-cycle supported
only on this curve has equal intersections with all six `ξ_j`.

## Consequence

The refined fiber class has unequal intersections with the six coordinate
divisors, while any 1-cycle supported only on the known one-base curve has
equal intersections. Hence `F^!` cannot be supported only on that curve.
The special weighted Abel fiber has positive-dimensional support outside the
known one-base control. This does not show that the extra support has five
distinct base values: it may still lie in rank-deficient strata or arise
from an excess component. It also does not evaluate the alternating or
fixed `P_W` projection.

Nearest record: `2026-12-14-s6-r5-weighted-abel-rank5-paper-check.md`, which
proved nonemptiness and exhibited the one-base rank-deficient control;
`2026-12-19-s6-r5-weighted-abel-one-base-local-rigidity.md` shows that this
control is locally isolated in reduced support. The present degree vector
proves that the refined special fiber has additional support elsewhere.
Literature-wide novelty is unverified.

- `NEW=1` for this exact multidegree support reduction relative to the
  targeted local S6 records.
- Rank-five point in the target fiber: still open.
- Fixed `S₀⁶` positive `W` cycle: `R5=0/1`.
- No scan, CAS, Lean, external call, or computation was used. The secondary review system
  secondary-review allowance remains consumed as `FAILED_UNCONFIRMED` and
  was not retried.
