# The m=1 square-root graph does not dominate the fixed K3

**Track:** `DICKSON-HALF-SPIN-MAIN` / `CERTIFICATE-RECONSTRUCTION-001`  
**Date:** 2026-12-13   
**Status:** `M1_GRAPH_NONDOMINANT_TO_S0 / THIS_CANDIDATE_EXCLUDED`

## Setup

Use the `m=1` construction from
`2026-12-14-g3-mixed-square-root-graph-m1-zero.md`. For nonconstant separate
carrier functions `a` and `b`, let

```
G=F(a+z,D7(b+z))
```

and let `Y` be the monic degree-four polynomial obtained by matching the
coefficients of `z^7,z^6,z^5,z^4` in `Y^2` and `G`. Its coefficients are
polynomials in `a,b`: the coefficient recursion is triangular and divides
only by the nonzero constant `2`. Put `P=Y^2-G`, so `deg_z(P)<=3`.

The prior certificate proves `delta(Y)=0` for
`delta=partial_z-partial_a-partial_b`.

## Factorization through a curve

Make the invertible coordinate change

```
X=a+z,       T=b+z.
```

In the polynomial ring `C[a,b,z]=C[X,T,z]`, the derivation `delta` becomes
the ordinary derivative `partial_z` with `X,T` fixed. In characteristic
zero, its kernel on this polynomial ring is exactly `C[X,T]`. Hence

```
Y=H(X,T)
```

for a polynomial `H in C[X,T]`. It follows that

```
P=Q(X,T),       Q(X,T)=H(X,T)^2-F(X,D7(T)) in C[X,T].
```

There are two cases. If `Q=0`, then `P` is the zero polynomial in `z`, so
the equation `P=0` does not define a generically finite multisection of the
carrier product and supplies no surface support of the required type. If
`Q` is nonzero, each component of `P=0` maps under

```
(x,t,y)=(a+z,b+z,Y)=(X,T,H(X,T))
```

into the algebraic subset

```
{(X,T,H(X,T)) in S0 : Q(X,T)=0}.
```

This subset has dimension at most one (or is empty). Thus no two-dimensional
component of this `m=1` support dominates `S0`.

By the fixed-target dominant-support criterion, a component whose image in
`S0` is a curve acts trivially on `T(S0)`. Therefore this candidate cannot
supply the G3 cycle, independently of the equalizer or any simplicity
hypothesis on `T(S0)`.

## Scope and accounting

This excludes only the polynomial-part square-root construction with
`x=a+z`, `t=b+z`. It does not extend to odd `m>=3`, selected components in
those constructions, other coordinate maps, or arbitrary cycles.

| Item | State |
|---|---|
| This `m=1` support dominates `S0` | `NO` |
| This candidate's G3 action on `T(S0)` | `ZERO` |
| Unconditional positive gates | G0 only: `1/6` |
| Conditional G2 | Separate, unchanged |
| Positive projected G3/G4 witnesses | `0/2` |
| Candidate reduction percentage | `UNKNOWN` |
| Full Goal | `ACTIVE` |

This is candidate exclusion, not a positive gate or a general impossibility
claim. No computation, Lean/CAS, Goal mutation, or other-lane change was
made. The persistent internal workspace review remains consumed as `FAILED_UNCONFIRMED`.

## Dependencies

- `2026-12-14-g3-mixed-square-root-graph-m1-zero.md` — proves `delta(Y)=0`.
- `2026-12-14-g3-dominant-support-correspondence-criterion.md` — a component
  not dominating `S0` cannot act nontrivially on `T(S0)`.
