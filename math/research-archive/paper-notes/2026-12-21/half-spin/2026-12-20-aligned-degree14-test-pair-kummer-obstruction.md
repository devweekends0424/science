# Aligned degree-14 test pair remains Kummer-independent

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Status:** `TEST_ONLY / NUMERIC_TYPE_MATCH / TOTAL_CYCLE_ZERO / G3_OPEN`\
**Fixed target:** frozen `S0`, unchanged.\
**Fixed-carrier binding:** `OPEN`; this is not a period-carrier identification.

## Candidate from the fixed equation

Use the six critical points `c_i=2 cos(i*pi/7)` of `D7`, and set

```text
U6(t)=D7'(t)/7=product_(i=1)^6 (t-c_i),
s=t+U6(t)*x^7,
e+=(1,5,5,1,1,1),
e^vee=14-e+=(13,9,9,13,13,13),
C_s: Z_s^14=product_(i=1)^6 (S-c_i)^(e^vee_i).
```

The map `s` agrees with `t` at each `c_i`. On a generic elliptic fiber of
`t:S0->P1`, the function `x` has degree two, so `s=t+U6(t)x^7` has degree
14. The branch points of `C_s` are the six distinct `c_i`; all exponents
are units modulo 14 and sum to 70. Thus its smooth projective normalization
is connected, fully ramified at those six points, unramified at infinity,
and has genus 26 by Riemann--Hurwitz. If `h_j(e)` is its primitive
Chevalley--Weil multiplicity, then for every odd `j` and each unit `e_i`,
`frac(j(14-e_i)/14)=1-frac(je_i/14)`. Since there are six branch points,
`h_j(e^vee)=4-h_j(e+)`. The known vector for `e+` is
`(0,0,2,2,4,4)`, so `C_s` has vector `(4,4,2,2,0,0)` for characters
`(1,3,5,9,11,13)`. Under the fixed labeling `zeta_7 -> delta^6`, the
distinguished pair `{5,9}` has type `(2,2)` on each curve, and the two
compact pairs `{1,13}` and `{3,11}` have complementary pure types: `C_t`
has `(0,4)` at both, while `C_s` has `(4,0)` at both. Thus this pair passes
the necessary place-labelled Hodge-signature test. This is still not a
period isomorphism with the fixed carriers.

## Total-cycle obstruction: the Kummer classes stay independent

In `K=C(S0)`, define

```text
f_t=product_i (t-c_i)^(e+_i),   e+=(1,5,5,1,1,1),
f_s=product_i (s-c_i)^(e^vee_i).
```

For each `i`, write

```text
s-c_i=(t-c_i)R_i,
R_i=1+U_i(t)*x^7,
U_i(t)=U6(t)/(t-c_i).
```

The polynomial `R_i` is irreducible in `C(t)[x]`: the element `-1/U_i(t)`
has valuation `-1` at each `c_j` with `j!=i`, hence is not a seventh
power, and the prime-degree binomial criterion applies. On the affine
`(t,x)` base, the fixed double cover has function field

```text
C(t,x)(y),   y^2=(x+2)D7(t)+x^3+x+1.
```

Its branch divisor is not `R_i=0`: the displayed radicand has degree three
in `x`, whereas the irreducible `R_i` has degree seven. Therefore the
double cover is unramified at the generic point of `R_i`; its pullback is
reduced (it may split, which does not affect the valuation). The `R_i` are
distinct because the rational functions `U_i` are distinct. On every
generic component above `R_i`, only `s-c_i` vanishes among the six factors
of `f_s`, so `ord(f_s)=e^vee_i`, a unit modulo 14, while `ord(f_t)=0`.
On a generic component above `t=c_i`, `R_i` is generically nonzero and
`ord(f_t)=e+_i`, also a unit modulo 14. Applying these valuations to any
relation `f_t^a f_s^b in K^{*14}` first forces `b=0 mod 14` and then
`a=0 mod 14`. Hence `[f_t]` and `[f_s]` are independent in
`K^*/K^{*14}`.

The normalization defined by `Y^14=f_t, Z_s^14=f_s` is consequently
connected with deck group `mu_14 x mu_14`. Resolve the rational map from
this normalization to `S0 x C_t x C_s` and take its graph image closure;
the normalization is a surface finite of degree 196 over `S0`, and its
graph image has dimension two in the fourfold `S0 x C_t x C_s`, hence
codimension two. The two deck factors act over `S0` and as the two
independent deck transformations on the curve coordinates, so the full
graph cycle is invariant under both. Since each quotient curve is `P1`,
each `H^1` has no invariant vectors under its full deck group; the primitive mixed
`H^1(C_t) tensor H^1(C_s)` projection of this total cycle is zero. Thus
branch alignment and matching Hodge type do not rescue this particular
total-cycle construction. The period identification with the actual fixed
carriers remains a separate open gate and is not settled by this numerical
match or this zero-action result.

This is a candidate-specific exclusion. It does not rule out a proper
non-total component, another pair of maps, or a different construction.

## Uniformity for exponent changes on this same map

The valuation argument did not use the particular complementary vector
`e^vee`, except that its entries are units modulo 14. Keep
`s=t+U6(t)x^7` and the same branch set `c_i`, and let
`a=(a_i)` and `b=(b_i)` be any exponent vectors with every `a_i,b_i`
coprime to 14. Set `f_t(a)=product_i(t-c_i)^(a_i)` and
`f_s(b)=product_i(s-c_i)^(b_i)`. Along a component above `R_i`, the
valuation pair is `(0,b_i)` modulo 14; along `t=c_i`, its first coordinate
is `a_i`, a unit. Therefore any relation
`f_t(a)^m f_s(b)^n in K^{*14}` forces `n=0` and then `m=0` modulo 14.
Thus exponent changes alone cannot create Kummer coupling for this map.
This excludes only full-base-change graph cycles built from this fixed `s`
and these branch points; it says nothing about selected proper components
or alternative rational functions `s`.

## Monomial perturbations all have zero total action

For a fixed-branch screen, put `s_(N,lambda)=t+lambda U6(t)x^N`, with
integer `N>=1` and `lambda in C`. If `lambda != 0`, then
`s_(N,lambda)-c_i=(t-c_i)(1+lambda U_i(t)x^N)`. Over `C(t)`, the residual
binomial is irreducible: its Kummer element `-1/(lambda U_i)` has valuation
`-1` at each `c_j` with `j!=i`, so it is not a `p`-th power for any prime
`p|N`; when `4|N`, it is also not `-4` times a fourth power by the same
valuation. Capelli's binomial criterion applies. Its divisor is not a
branch component of the fixed double cover: degree in `x` differs from
three except when `N=3`, and in that case the branch radicand has a nonzero
linear coefficient `D7(t)+1`, unlike the residual binomial. Therefore the
same valuation argument gives independent Kummer classes for all unit
exponent vectors. The full graph cycle has zero primitive mixed action.

This also rules out selecting a proper surface component while keeping
these same base maps. Let `Z` be any irreducible surface in
`S0 x C_t x C_s` dominant over `S0`, with its curve projections compatible
with `T=t` and `S=s_(N,lambda)`. In `C(Z)`, the Kummer roots `Y,Z_s`
therefore generate the compositum of the two cyclic extensions of
`K=C(S0)`. For `lambda != 0`, the independent classes force this compositum
to have degree 196 over `K`. The function field of the image of `Z` in the
product is exactly `K(Y,Z_s)`, so its image is the same integral graph
closure as the full normalization; a further finite cover of that graph
changes multiplicity, not support. Hence there is no proper selected
dominant support component within this fixed-base-map ansatz. This statement
does not cover surfaces whose curve base coordinates are different rational
functions on `S0` or genuinely non-graph incidence cycles.

At `lambda=0`, the exponent complement gives
`f_s(t)=P(t)^14/f_t(t)`, where `P(t)=product_i(t-c_i)`. Thus the two cyclic
curve coordinates satisfy `Z_s=P(t)/Y`; this identifies `C_s` with `C_t`
while reversing the deck action, and the map to `C_t x C_s` factors through
the graph of that curve isomorphism. After resolving the graph, the
cohomological action from `T(S0)` factors through `H^0(C_t)(-1)`: the map
from the covering surface to `C_t` has relative dimension one. The fixed
K3 transcendental Hodge structure is simple, so
`Hom_HS(T(S0),Q(-1))=0`; the induced action is zero. Therefore no `N>=1`
and no value of `lambda` in this monomial family gives a positive total
graph cycle.

This is a complete screen of the displayed monomial family only. It does
not screen other rational functions or selected proper components.

## Kummer dependence over the `t` base still cannot give a positive graph

There is also a geometric obstruction at the dependent endpoint. Suppose a
degree-14 Kummer cover of `S0` is just the base change
`V -> S0` along `C_t -> P1_t`, and a second map `r:V-->C_s` is proposed,
where `g(C_s)>1`. The induced map `pi:V-->C_t` has smooth generic fiber
equal to an elliptic fiber of `S0->P1_t`. After resolving indeterminacies,
the restriction of `r` to a general such fiber is a morphism from a smooth
genus-one curve to `C_s`. Riemann--Hurwitz makes every such morphism
constant. Hence `r` is constant on the generic fiber of `pi` and factors
rationally through `C_t` (equivalently, the induced function-field map
comes from the base after Stein factorization). The image in
`C_t x C_s` is at most a curve, not a dominant surface.

For the graph correspondence action, the factorization sends
`H^2(V)` first to `H^0(C_t)(-1)` and then by the curve-graph Gysin map into
`H^2(C_t x C_s)`. Its restriction from `T(S0)` is zero because
`Hom_HS(T(S0),Q(-1))=0` by simplicity. Consequently, even if a proposed
Kummer relation makes the joint root field collapse to this single
`t`-base-change, the resulting graph cycle cannot be a positive G3
witness. A successful support must change the generic fiber geometry or
must not be this graph of maps from the `t`-base-change.

This dependent-endpoint argument is an application of the broader existing
certificate `[internal reference omitted]`:
the graph of `r` is a divisor in `V x C_s`, and that certificate proves
zero action for every such relative divisor after finite base change of
`S0 -> P1_t`. It is recorded here only to bind the present test maps to
that accepted scope, not as a new independent theorem. The independent
Kummer case likewise instantiates the reusable deck-invariant gate in
`[internal reference omitted]`.

## Gate record

| Requirement | State | Evidence |
|---|---|---|
| Explicit test pair and branch data | `MET` | `C_t` and `C_s` use the six exact critical values `c_i`; exponent vectors displayed above |
| Smooth projective models and primitive Hodge type | `MET` | cyclic-cover Riemann--Hurwitz and complementary Chevalley--Weil vectors |
| Necessary place-labelled half-spin type | `PASS` for this test pair | distinguished pair `(2,2)`; opposite pure types at the compact pairs |
| Fixed-carrier period identification | `OPEN` | Hodge-type agreement is not period equality |
| Kummer coupling for the full normalization | `OBSTRUCTED` | residual divisors `R_i` force independent classes |
| Exponent-only escape on this fixed `s` | `OBSTRUCTED` | unit exponents retain the same independent valuations |
| Total-cycle escape in `s_(N,lambda)=t+lambda U6x^N` | `OBSTRUCTED` | `lambda=0` factors through a curve; every `N>=1, lambda!=0` has independent Kummer classes |
| Proper support component with the same base maps, `lambda!=0` | `OBSTRUCTED` | any such support has the full degree-196 graph image |
| Positive graph from a degree-14 dependent `t`-base-change | `OBSTRUCTED` | maps to genus-26 `C_s` are constant on the elliptic generic fibers |
| Total graph cycle primitive mixed action | `ZERO` | independent full deck invariance |
| Positive G3 correspondence on the fixed carriers | `OPEN` | this total-cycle candidate has zero mixed action |
| G4 same-cycle equalizer nonvanishing | `OPEN` | requires a positive G3 cycle first |

## Provenance and boundary

- Fixed surface equation and branch data: `[internal reference omitted]`.
- Fixed-period caveat and first-factor type: `[internal reference omitted]`.
- Simplicity and `Hom_HS(T(S0),Q(-1))=0` input:
  `[internal reference omitted]`.
- General relative-divisor and deck-invariance results applied here:
  `[internal reference omitted]` and
  `[internal reference omitted]`.
- This file is an append-only candidate-specific report. No Goal, S6-MAIN,
  support-complex, HODGE-0A, or QUARTA status was changed. No Lean, CAS,
  broad search, external publication, or secondary review system retry was run.
