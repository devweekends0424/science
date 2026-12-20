# Odd-shift polynomial square-root graphs have zero full trace

**Track:** `DICKSON-HALF-SPIN-MAIN` / `CERTIFICATE-RECONSTRUCTION-001`  
**Date:** 2026-12-13   
**Status:** `ODD_SHIFT_FULL_TRACE_ZERO / SELECTED_COMPONENTS_OPEN / GENERAL G3 OPEN`  
**Fixed target:** `S0: y^2=F(x,D7(t))`, where `F(x,u)=x^3+x+1+(x+2)u`

## Setup

Let `B=C+ x C-` be the fixed carrier product, choose nonconstant rational
functions `a` on `C+` and `b` on `C-`, and put `K=C(B)`. The maps to
`P1` are finite, so `K/C(a,b)` is finite separable in characteristic zero;
the derivations `partial_a, partial_b` extend to `K`.

Fix any odd integer `m>=1`, put `r=(7m+1)/2`, and define

```
G_m=F(a+z,D7(b+z^m)) in K[z].
```

It is monic of degree `7m+1=2r`. Let `Y_m` be the unique monic degree-`r`
polynomial for which the coefficients of `z^(2r-1),...,z^r` in
`Y_m^2-G_m` vanish. Set

```
P_m=Y_m^2-G_m,       N=deg_z(P_m).
```

The asserted trace statement applies whenever `P_m` is nonzero and
separable, with `N>=1`. Its degree is at most `r-1` by construction.

## Theorem: the total field trace is zero

Define

```
delta_m=partial_z-partial_a-m z^(m-1) partial_b.
```

This derivation fixes `a+z` and `b+z^m`, hence fixes `G_m`. Therefore

```
delta_m(P_m)=2Y_m delta_m(Y_m).
```

Since `deg_z(P_m)=N`, the operator `delta_m` gives
`deg_z(delta_m(P_m))<=N+m-1`. If `delta_m(Y_m)` is nonzero, comparison with
`deg_z(Y_m)=r` yields

```
deg_z(delta_m(Y_m)) <= N+m-1-r.
```

For every `m>=1`,

```
r-m=(5m+1)/2 > 1,
```

so `N+m-1-r < N-1`. Thus the trace numerator
`R_m=2 delta_m(Y_m)` has degree strictly less than `N-1`; if the bound is
negative, the same argument forces `R_m=0`.

On the separable finite algebra defined by `P_m`, the trace formula for its
distinct roots `z_i` is

```
sum_i R_m(z_i)/(P_m)'(z_i)
  = (1/lc(P_m)) [z^(N-1)] (R_m mod P_m)
  = 0.
```

Implicit differentiation of `P_m=0`, with
`(x,t,y)=(a+z,b+z^m,Y_m)`, gives

```
pullback(dx wedge dt/y)
  = 2(Y_z-Y_a-m z^(m-1)Y_b)/(P_m)'(z) da wedge db
  = R_m/(P_m)'(z) da wedge db.
```

Hence the push-trace of the pulled-back holomorphic two-form to `B` is zero
for the **full** finite algebra in this square-root polynomial-part family.
No coefficient expansion, irreducibility calculation, or computer algebra
is needed for this conclusion.

## Scope limits

- If `P_m` is irreducible, this is the field trace of the proposed support.
- If `P_m` is reducible, the result is the sum over all separable components
  with their full-algebra trace weights. It does not prove that each selected
  component has zero trace; component selection and its exact multiplicity
  require a separate calculation.
- If `P_m` is not separable, this trace formula does not apply; the reduced
  component extensions must be analyzed separately.
- This result covers the specified `x=a+z`, `t=b+z^m`, and the square-root
  polynomial-part choice of `Y_m`. It does not cover other graph maps,
  arbitrary mixed supports, or arbitrary cycles in
  `CH^2(S0 x C+ x C-)_Q`.
- Holomorphic-form trace zero implies vanishing on all `T(S0)` only when the
  relevant rational Hodge structure is simple. That fixed-target premise is
  not supplied by this computation.

## Roadmap accounting and next obligation

| Measure | State |
|---|---|
| Unconditional positive gates | G0 only: `1/6` |
| Conditional cohomological G2 | Separate and unchanged |
| Positive projected G3/G4 witnesses | `0/2` |
| Candidate reduction percentage | `UNKNOWN`; no fixed denominator |
| Full Goal | `ACTIVE`; unchanged |

The full trace candidate class above is excluded, but no positive fixed-target
cycle is constructed. The next minimal obligation is either an exact selected
component trace for one irreducible factor of a specific `P_m`, or a changed
support/map ansatz with a nonzero mixed trace; it must then pass the algebraic
curve projectors and rational `F`-equalizer on that same cycle.

No heavy computation, Lean/CAS, Goal mutation, or change to S6 research,
support-complex, Hodge-S2, a separate project, or the frozen `S0` was made. The persistent
internal workspace review remains consumed as `FAILED_UNCONFIRMED` and was not retried.

## Dependencies

- `2026-12-14-g3-polynomial-graph-trace-filter.md` — general trace numerator
  for this graph pattern.
- `2026-12-14-g3-mixed-square-root-graph-m1-zero.md` — the `m=1` instance;
  this theorem generalizes it without using the exploratory `m=3` calculation
  recorded in the scope-disputed report.
