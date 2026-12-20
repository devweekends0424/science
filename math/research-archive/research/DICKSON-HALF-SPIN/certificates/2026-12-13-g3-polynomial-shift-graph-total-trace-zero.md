# Every polynomial y-graph in the fixed shift ansatz has zero total trace

**Track:** `DICKSON-HALF-SPIN-MAIN` / `CERTIFICATE-RECONSTRUCTION-001`  
**Date:** 2026-12-13   
**Status:** `POLYNOMIAL_SHIFT_CLASS_TOTAL_TRACE_ZERO / SELECTED_COMPONENTS_OPEN`

## Setup

Let `B=C+ x C-` be the fixed carrier product. Choose nonconstant rational
functions `a` and `b` on its two curve factors. They are algebraically
independent, and `K=C(B)` is finite separable over `C(a,b)`, so the
derivations `partial_a,partial_b` extend to `K`.

For any integer `m>=1`, set

```
x=a+z,       t=b+z^m,
G_m=F(a+z,D7(b+z^m)),
F(X,u)=X^3+X+1+(X+2)u.
```

The polynomial `G_m` is monic of degree `7m+1` in `z`. Let
`Y(a,b,z) in K[z]` be **any** polynomial, with degree `d>=0`, and put

```
P=Y^2-G_m,       N=deg_z(P).
```

The trace statement below applies whenever `P` is nonzero, separable, and
`N>=1`.

## Trace numerator

Define

```
delta_m=partial_z-partial_a-m z^(m-1) partial_b.
```

It fixes `x=a+z` and `t=b+z^m`, hence fixes `G_m`; therefore
`delta_m(P)=2Y delta_m(Y)`. Implicit differentiation of `P=0` gives

```
pullback(dx wedge dt/y)
  = 2 delta_m(Y)/P_z da wedge db.
```

Write `R=2 delta_m(Y)`. The full finite-algebra trace is

```
sum_{P(z_i)=0} R(z_i)/P_z(z_i)
  = (1/lc(P)) [z^(N-1)] (R mod P).
```

It suffices to prove `deg_z(R)<N-1`.

## Degree argument

There are two cases.

### Case 1: `d>m`

The operator `delta_m` raises `z`-degree by at most `m-1`, so
`deg_z(delta_m(P))<=N+m-1`. If `delta_m(Y)` is nonzero, comparison in
`delta_m(P)=2Y delta_m(Y)` yields

```
deg_z(R)=deg_z(delta_m(Y))<=N+m-1-d<=N-2,
```

since `d>=m+1`. If it is zero, the trace is already zero.

### Case 2: `d<=m`

Here `deg(Y^2)<=2m<7m+1=deg(G_m)`, so `N=7m+1`. Directly,

```
deg_z(delta_m(Y))<=max(d-1,d,d+m-1)<=2m-1<7m=N-1.
```

Thus in both cases `deg_z(R)<N-1`, and the full trace vanishes.

Consequently the full incidence cycle of this polynomial shift graph has
zero action on `H^{2,0}(S0)` after push-trace to `B`. If `P` is irreducible,
this is the trace of its unique support component. If `P` is reducible,
only the sum over all separable components is shown to vanish; individual
component traces may cancel and are not decided here. Promotion from
holomorphic-form vanishing to the whole `T(S0)` also requires the separate
fixed-target simplicity hypothesis.

## Scope and next obligation

- Covered: every `m>=1`, every pair of nonconstant separate carrier
  functions `a,b`, and every polynomial `Y in K[z]` in the exact form
  `x=a+z`, `t=b+z^m`.
- Not covered: rational functions `Y`, other coordinate maps, mixed
  non-graph supports, or selected factors of a reducible `P`.
- This excludes a broad full-trace graph family; it does not construct a
  positive G3 cycle and does not prove general nonexistence.
- The next minimal obligation within this ansatz is to prove irreducibility
  over the actual fixed carrier field for one specified `P`, or isolate a
  specific factor and compute its individual trace. Alternatively change
  the support/map data outside this family and test the same fixed-target
  mixed projection.

## Roadmap accounting

| Measure | State |
|---|---|
| Unconditional positive gates | G0 only: `1/6` |
| Conditional cohomological G2 | Separate; unchanged |
| Positive projected G3/G4 witnesses | `0/2` |
| Candidate reduction percentage | `UNKNOWN`; no fixed denominator |
| Full Goal | `ACTIVE`; unchanged |

No computation, Lean/CAS, Goal mutation, or change to S6 research,
support-complex, Hodge-S2, a separate project, or fixed `S0` was made. The persistent
internal workspace review remains consumed as `FAILED_UNCONFIRMED` and was not retried.

## Dependencies

- `2026-12-14-g3-polynomial-graph-trace-filter.md` — trace formula for this
  graph ansatz; the present degree split extends its zero criterion to all
  polynomial, base-dependent `Y`.
- `2026-12-14-g3-odd-shift-square-root-full-trace-zero.md` — a narrower
  square-root-polynomial-part case subsumed by this result.
