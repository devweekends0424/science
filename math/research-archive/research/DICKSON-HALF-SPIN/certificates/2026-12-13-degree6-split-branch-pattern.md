# DICKSON-HALF-SPIN / necessary branch pattern for a degree-six split

**Status:** conditional on `g(C+),g(C-) >= 12`, any degree-six generically
finite base change `C+ x C- --> P1_x x P1_t` which splits the fixed quadratic
cover must have exactly one divisor above the finite mixed branch curve,
with ramification index two and residue degree three. This necessary
configuration is not constructed or ruled out; G3 remains OPEN.

## The finite mixed branch curve

Write
```
P(x,t)=F(x,D7(t))
=x^3+x+1+(x+2)(t^7-7t^5+14t^3-7t).
```
Its closure in `P1_x x P1_t`, with coordinates `x=X/Z`, `t=T/S`, has
bidegree `(3,7)` and equation
```
Pbar=(X^3+XZ^2+Z^3)S^7
   +(XZ^2+2Z^3)(T^7-7T^5S^2+14T^3S^4-7TS^6)=0.
```
The arithmetic genus is `(3-1)(7-1)=12`.

On the affine chart, a singular point must satisfy
```
P_t=(x+2)D7'(t)=0,  P_x=3x^2+1+D7(t)=0,  P=0.
```
The case `x=-2` is impossible since `P(-2,t)=-9`. The six roots of `D7'`
have critical values `D7(t)=2` or `-2` (use `D7(2cos(theta))=2cos(7theta)`).
For these values the cubic `P(x,t)` has discriminant
`-4(u+1)^3-27(2u+1)^2`, respectively `-783` and `-239`, both nonzero.
Thus the affine curve is smooth.

At `t=infinity`, the only points are `(x,t)=(-2,infinity)` and
`(infinity,infinity)`. The first is smooth: in local coordinates
`z=x+2`, `s=1/t`, the equation has linear term `z-9s^7`. At the second,
put `u=1/x`, `s=1/t`; the local equation is
```
(1+u^2+u^3)s^7 +(u^2+2u^3)(1-7s^2+14s^4-7s^6)=0.
```
Its Newton principal part is `u^2+s^7`, nondegenerate and irreducible, so
there is one branch with delta invariant `(2-1)(7-1)/2=3`. There are no
points on `x=infinity` with finite `t`. There are also no vertical or
horizontal components: the finite-chart coefficient tests in the
separated-base-change certificate apply, and restrictions to either
coordinate infinity are not identically zero. Thus every component has
positive degree in both rulings, so any two distinct components would
intersect (`(a,b)·(c,d)=ad+bc>0`). The unique singular germ has one branch,
so the projective branch curve is irreducible with one `(2,7)` cusp, and its
normalization `B` has genus `12-3=9`.

## Degree-six valuation constraint

Let `g:Y=C+ x C- --> X=P1_x x P1_t` be a dominant generically finite map
of degree six and suppose `P` is a square in `C(Y)`. At every prime divisor
`D_i` of `Y` over `B`,
```
v_{D_i}(P)=e_i v_B(P)=e_i,
```
where `e_i` is the ramification index. Since a square has even valuation,
each `e_i` is even. Let `f_i` be the degree of the map from the normalization
of `D_i` to `B`; then
```
sum_i e_i f_i=6.
```

Each `D_i` is a curve in the product and has a nonconstant projection to at
least one factor. If both carrier genera are at least twelve, the
normalization of `D_i` has genus at least twelve by Riemann--Hurwitz for
that projection. Thus `f_i` cannot be one: a degree-one map to `B` would
give genus nine. Hence `f_i>=2`. The only way to write six as a sum of
positive terms `e_i f_i` with every `e_i` even and every `f_i>=2` is the
single term
```
one divisor D over B,   e(D/B)=2,   deg(D -> B)=3.
```

Therefore a degree-six split base change must ramify over the mixed branch
curve in precisely this way. This is compatible with the remaining
non-Galois cubic case at the level of valuations; the condition alone does
not construct the map or prove that it is impossible.

## Scope and next obligation

- Degree-six split base change: the stated branch pattern is necessary.
- Non-Galois degree-three map `C+ x C- --> S0`: still OPEN.
- The required half-spin/equalizer projection of its graph: still OPEN.
- Higher even-degree base changes and non-base-change surfaces: OPEN.

Next minimal obligation: construct or obstruct a generically finite degree-six
map from the fixed carrier product to `P1 x P1` with the unique
index-two, degree-three divisor above the normalized genus-nine branch curve,
and then test whether the induced cubic map to `S0` has nonzero prescribed
half-spin projection.

## Provenance

- Fixed equation and quadratic field: an internal research reference,
  `research/DICKSON-HALF-SPIN/README.md`.
- Odd valuation and split-field criterion:
  `2026-12-13-odd-degree-basechange-nonsplitting.md`.
- Product-carrier genus condition:
  `2026-12-12-halfspin-carrier-genus-irregularity-bound.md`.
- Newton polygon, adjunction, and Riemann--Hurwitz arguments are explicit
  above; no CAS or Lean run.
- internal workspace allowance for this persistent Goal was already consumed as
  `FAILED_UNCONFIRMED`; not repeated. No fixed model, S6 research,
  support-complex, Hodge-S2, a separate project, or live Goal was changed. No withdrawn
  OpenAI result is used.
