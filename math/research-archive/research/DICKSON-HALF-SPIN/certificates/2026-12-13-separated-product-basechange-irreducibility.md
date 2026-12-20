# DICKSON-HALF-SPIN / separated product-base-change irreducibility

**Status:** the reducible-fiber-product escape is excluded for separated maps
from the two carrier curves to the two fixed rational coordinates. This does
not exclude non-product maps from `C+ x C-` to `P1 x P1`, nor arbitrary
dominant-surface correspondences; the G3 cycle remains OPEN.

## Setup

Work over `C` with the fixed affine model
```
S0: y^2 = F(x,D7(t)),
F(x,u)=x^3+x+1+(x+2)u,
D7(t)=t^7-7t^5+14t^3-7t.
```
Its coordinate projection has generic degree two over `X=P1_x x P1_t`.
Let `a:C+ -> P1_x` and `b:C- -> P1_t` be nonconstant finite morphisms of
smooth projective curves. Set `Y=C+ x C-` and let `g=a x b:Y -> X` be their
product map. Consider the normalization of the dominant fiber product
`S0 x_X Y`.

## A mixed branch component has odd valuation

Write `P(x,t)=F(x,D7(t))`. It is squarefree in `C[x,t]`. Indeed,
```
partial P/partial t = (x+2) D7'(t).
```
The factor `x+2` is coprime to `P`, since `P(-2,t)=-9`. Also `D7'` is a
polynomial in `t` with constant complex roots; at every root `alpha`,
`P(x,alpha)` is a monic cubic in `x`, hence is not the zero polynomial.
Therefore `gcd(P,partial P/partial t)=1`.

No irreducible component of `P=0` is vertical or horizontal. A vertical
component `x=a` would require `P(a,t)` to vanish identically; its leading
coefficient in `t` forces `a=-2`, but then `P(-2,t)=-9`. A horizontal
component `t=b` would require `P(x,b)` to vanish identically, impossible
because it is monic cubic in `x`. Since `P` is nonconstant, it has an
irreducible component `B` in its zero divisor; squarefreeness gives
`v_B(P)=1`, and the preceding argument makes `B` mixed (neither vertical nor
horizontal).

## Product base change does not split the quadratic cover

The extension `C(C+)/C(x)` pulled to `Y` can ramify only over vertical
divisors, and `C(C-)/C(t)` only over horizontal divisors. Consequently the
product map `g` is unramified at the generic point of the mixed divisor `B`.
For every prime divisor `B'` of `Y` above `B`, the ramification index is one,
so
```
v_{B'}(F(x,D7(t))) = v_B(F) = 1.
```
An element which is a square in `C(Y)` has even valuation at every prime
divisor. Therefore `F(x,D7(t))` is not a square in `C(Y)`, and
`C(Y)(sqrt(F))` is a field. Equivalently, the normalized generic fiber
product has exactly one component dominating `Y` (and hence exactly one
component dominating `S0` in the correspondence construction); it cannot
produce two or more dominant components whose separate actions might evade
the full-trace cancellation.

The same argument is unchanged by resolving the rational map or taking
projective closures: such modifications do not alter the generic function
field or the irreducibility just proved.

## Consequence and boundary

The multiple-dominant-component escape named in the product-pencil incidence
gate cannot occur when the map from `C+ x C-` is a product of separate maps
`C+ -> P1_x` and `C- -> P1_t`. Combined with the full-trace result in that
gate, this rules out this entire separated product-base-change construction
as a source of the required half-spin correspondence (under the same
fixed-target and simplicity hypotheses stated there).

This does not treat a general generically finite map
`C+ x C- -> P1 x P1` whose coordinate functions genuinely depend on both
curve variables. It also does not rule out a dominant surface not obtained
by base change from `S0 -> P1 x P1`, a selected component of some other
reducible construction, or an arbitrary cycle in
`CH^2(S0 x C+ x C-)_Q`.

## Provenance

- Fixed equation and notation: an internal research reference,
  `research/DICKSON-HALF-SPIN/README.md` (current default-branch readback).
- Full product-pencil trace gate:
  `math/hodge/dickson-half-spin/reports/2026-12-13-dickson-product-pencil-incidence-trace-gate.md`.
- Proof type: function-field irreducibility and divisorial valuation parity;
  no CAS, Lean, or large computation.
- internal workspace review for this persistent Goal was already consumed as
  `FAILED_UNCONFIRMED`; it was not repeated.
- S6 research, support-complex, Hodge-S2, a separate project, fixed `S0`, and the live Goal
  are unchanged. No withdrawn OpenAI result is used.
