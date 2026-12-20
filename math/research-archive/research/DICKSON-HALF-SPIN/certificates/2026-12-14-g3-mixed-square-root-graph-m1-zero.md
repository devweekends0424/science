# The mixed square-root polynomial graph with shift exponent one has zero trace

**Track:** `DICKSON-HALF-SPIN-MAIN` / `CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `THIS_EXPLICIT_ANSATZ_ZERO / GENERAL G3 OPEN`  
**Fixed target:** `S0: y^2=F(x,D7(t))`, with `F(x,u)=x^3+x+1+(x+2)u`

## Candidate and function fields

Let `B=C+ x C-` be the fixed carrier product, and let `a` and `b` be nonconstant rational functions on the two separate curve factors. They are algebraically independent in `K=C(B)`. Extend the derivations `partial_a` and `partial_b` from `C(a,b)` to the finite separable extension `K/C(a,b)`; characteristic zero guarantees the extensions.

In `K[z]`, set

```
G(a,b,z)=F(a+z,D7(b+z)).
```

This is monic of degree eight in `z`. There is a unique monic degree-four polynomial

```
Y=z^4+c1(a,b)z^3+c2(a,b)z^2+c3(a,b)z+c4(a,b)
```

obtained by matching the coefficients of `z^7,z^6,z^5,z^4` in `Y^2` and `G`. Consequently

```
P=Y^2-G
```

has degree at most three in `z`. This is the polynomial-part square-root graph candidate: when `P` is nonconstant, a component of `P=0` gives a generically finite graph over `B`, with proposed map to `S0` given by `(x,t,y)=(a+z,b+z,Y)`.

## Exact trace-zero calculation

On `K(z)`, define the derivation

```
delta = partial_z - partial_a - partial_b.
```

It fixes both `a+z` and `b+z`, hence `delta(G)=0`. Applying it to `P=Y^2-G` gives

```
delta(P)=2Y delta(Y).
```

Since `deg_z(P)<=3` and `delta` has coefficients independent of `z`, `deg_z(delta(P))<=3`. If `delta(Y)` were nonzero, it would be a polynomial in `z` of nonnegative degree, and therefore

```
deg_z(2Y delta(Y)) = 4 + deg_z(delta(Y)) >= 4,
```

a contradiction. Thus `delta(Y)=0` identically.

For the fixed holomorphic two-form `omega=dx wedge dt/y`, implicit differentiation on any smooth separable component of `P=0` gives

```
pullback(omega) = 2 (Y_z-Y_a-Y_b)/P_z da wedge db
                = 2 delta(Y)/P_z da wedge db
                = 0.
```

Therefore the trace of the holomorphic two-form from this graph support to `B` is zero. If its induced correspondence is a rational Hodge morphism and `T(S0)` is simple, the whole restriction to `T(S0)` is zero. Without that simplicity premise, only the holomorphic-form trace vanishing is asserted here.

The proof does not require expanding the coefficients `c_i`, and it applies to every pair of nonconstant separate functions `a,b` on the fixed carriers. Irreducibility of `P` is not needed for the zero-form conclusion on each smooth separable component.

## Scope and next obligation

- This excludes the specific `m=1` construction obtained as the polynomial part of the square root of `F(a+z,D7(b+z))`.
- It does not cover other choices of `x,t`, other graph parameters, higher shift exponents, arbitrary mixed supports, or arbitrary cycles in `CH^2(S0 x C+ x C-)_Q`.
- It constructs no positive G3 witness and proves no general nonexistence statement.
- Next work must change the support/map data so that the fixed-base derivation applied to the defining relation does not force the pulled-back two-form to vanish, then verify a nonzero trace and the actual algebraic projectors/equalizer on that same cycle.

## Roadmap accounting

| Measure | State |
|---|---|
| Unconditional positive gates | G0 only: `1/6` |
| Conditional cohomological G2 | Separate; unchanged |
| Positive projected G3/G4 witnesses | `0/2` |
| Candidate reduction percentage | `UNKNOWN`; no common candidate denominator |
| Full Goal | `ACTIVE`; unchanged |

This is a candidate-family exclusion, not a positive gate. It makes no Chow-group identity claim and does not use the withdrawn OpenAI paper. No heavy computation, Lean, CAS, Goal mutation, or changes to S6 research, support-complex, Hodge-S2, or a separate project were made. The persistent internal workspace review allowance remains consumed as `FAILED_UNCONFIRMED` and was not retried.

## Dependency

- `2026-12-14-g3-polynomial-graph-trace-filter.md` — general trace numerator for the polynomial graph ansatz with base-dependent `Y`; this note proves it vanishes for the displayed square-root polynomial-part choice when `m=1`.
