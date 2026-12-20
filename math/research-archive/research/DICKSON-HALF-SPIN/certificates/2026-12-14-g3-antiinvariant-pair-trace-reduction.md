# Trace reduction for a split quadratic pair in the forced-section norm

**Date:** 2026-12-14   
**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `CONDITIONAL_PAIR_TRACE_REDUCED / RESIDUAL_FACTOR_UNKNOWN`  
**Scope:** the forced-section quartic norm for the test-only cyclic-14 pair `(0,1,2,3,4,5)`.

## Hypotheses

Assume the forced-section norm is generically separable of degree four and factors over `F0=C(a,b)` as

```
Q(z)=(z-z0)(z-r)q2(z),
z0=-a-2,
q2(z)=z^2+u z+v,
```

where `r in F0`, `q2` is irreducible over `F0`, and `q2` splits over the carrier field `K`. Assume also that the rational graph denominators are nonzero at the generic roots. Write the two roots of `q2` as `z+` and `z-`, and let `tau0,tau_r,tau+,tau-` be their component trace coefficients for the pulled-back holomorphic two-form, using the selected-factor trace formula.

In addition, assume the forced-section instance satisfies the hypotheses of the principal-divisor certificate: the generic curve `y^2=F_z` is integral, the rational graph resolves to a proper map, and the full horizontal zero divisor is exactly the sum of these four distinct graph components with no additional horizontal components. Boundary components are assumed to have zero mixed action as in that certificate. These instance-specific hypotheses have not yet been verified here.

## Vanishing of the other two components

The factor `z-z0` is the already constructed section component with fixed image `(x,y)=(-2,3i)`; it is non-dominant over `S0`, so `tau0=0`.

The `F0`-rational root `r` defines a rational map from `P1_a x P1_b` to `S0` wherever its graph denominator is nonzero. It cannot be dominant: if it were, resolution would give a generically finite morphism from a rational surface to the K3 surface, forcing a nonzero pullback of the K3 holomorphic two-form to a surface with `H0(Omega^2)=0`. Thus this component is also non-dominant over `S0`, and `tau_r=0`.

## Consequence of the full-cycle trace identity

Under the added instance-specific hypotheses, the full zero-divisor cycle has zero action on `T(S0)` by the principal-divisor certificate `2026-12-14-g3-rational-graph-principal-divisor-zero.md` (equivalently, its generic holomorphic-form trace is zero under the separable polynomial-denominator trace identity). Additivity over the four distinct generic components gives

```
tau0 + tau_r + tau+ + tau- = 0.
```

Consequently

```
tau- = -tau+,
tau+ - tau- = 2 tau+.
```

Therefore the anti-invariant difference cycle `Gamma+ - Gamma-` from `2026-12-14-g3-conditional-antiinvariant-quadratic-components.md` has nonzero raw holomorphic-form coefficient exactly when the single selected-component coefficient `tau+` is nonzero. One does not need to evaluate both component traces independently.

## Limits and next obligation

This reduction is conditional on the stated factorization, separability, graph-denominator validity, splitting over `K`, and applicability of the principal-divisor certificate to this forced-section instance. It does not prove that the actual residual cubic has this pattern, that either quadratic root graph is dominant, or that `tau+` is nonzero. It also does not establish binding to the frozen external carriers or survival under the required rank-four projectors and rational `F`-equalizer.

- Residual cubic factorization and square-class identity: `UNKNOWN`.
- Pair-sum trace relation under all stated hypotheses: `PROVED` conditionally; the instance-specific principal-divisor hypotheses remain `UNKNOWN`.
- Single component trace `tau+ != 0`: `OPEN`.
- Graph dominance and denominator validity: `OPEN`.
- Fixed-carrier binding and G3/G4 positive witnesses: `UNKNOWN` / `OPEN`.

No CAS, Lean, broad search, or Goal mutation was performed. The result is a conditional reduction for this one test-pair norm; the persistent Goal, fixed `S0`, and unrelated lanes are unchanged. internal workspace remains `FAILED_UNCONFIRMED` with its review allowance consumed.
