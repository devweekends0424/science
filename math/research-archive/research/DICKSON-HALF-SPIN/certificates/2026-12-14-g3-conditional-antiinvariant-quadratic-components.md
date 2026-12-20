# Conditional anti-invariant components from the residual quadratic

**Date:** 2026-12-14   
**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `CONDITIONAL_COMPONENT_FORMULA / QUADRATIC_FACTOR_UNKNOWN`  
**Scope:** forced-section Padé residual cubic for the test-only pair `(0,1,2,3,4,5)`.

## Conditional construction

Assume the residual cubic over `F0=C(a,b)` has a factorization

```
G3(z)=(z-r)q2(z),       q2(z)=z^2+u z+v,
```

where `q2` is irreducible. Let `Delta=u^2-4v`. If its square class is one of the three nontrivial classes killed by base change to `K=C(C+ x C-)`, there is an `h in F0*` with one of

```
Delta = h^2 f+(a),
Delta = h^2 f-(b),
Delta = h^2 f+(a)f-(b).
```

The class `[1]` cannot occur here, since it would make the irreducible quadratic split already over `F0`.

The three square roots in `K` are respectively

```
delta = h y+^7,
           h y-^7,
           h y+^7 y-^7,
```

using `y+^14=f+` and `y-^14=f-`. Thus the two roots and their graph components are explicitly

```
z±=(-u ± delta)/2,
Gamma± = closure of the graph (a,b) |-> (x=a+z±, t=b+z±, y=A(z±)/B(z±)).
```

The maps are rational on the carrier product wherever the original graph denominator is nonzero. Resolving indeterminacies and taking graph closures gives algebraic surface cycles in `S0 x (C+ x C-)`; proper projection defines their correspondence actions. This is conditional on the quadratic factor and square-class identity above, and also requires checking that neither graph is a degenerate denominator component.

## Deck anti-invariant candidate

For the three cases, the involution exchanging the two roots is respectively

```
g+ = sigma+^7,   g- = sigma-^7,   g+- = sigma+^7 sigma-^7,
```

where `sigma±(x,y±)=(x,zeta14 y±)`. It acts on the graph components by exchanging `Gamma+` and `Gamma-`. Hence

```
Gamma_anti = Gamma+ - Gamma-
```

is an algebraic cycle anti-invariant under the indicated involution. On the primitive `Phi14` eigenspace of the affected curve factor, this involution acts by `-1`; that observation only identifies the possible character channel. It does not show that the cycle has nonzero projection to the required rank-four mixed Hodge summand.

Let `tau±` be the component trace coefficients computed by the selected-factor residue formula for the corresponding linear roots. The anti-invariant cycle has raw holomorphic-form coefficient `tau+ - tau-` after fixing the same trace normalization. The decisive remaining test is that this difference is nonzero and that both graph closures dominate `S0` and the carrier product. Even this raw nonvanishing would precede, and would not replace, the fixed-carrier binding and the algebraic rank-four/equalizer projection.

## Status and exact next obligation

- Residual cubic factorization and `Delta`: `UNKNOWN`.
- Any of the three square-class identities: `UNKNOWN`.
- Conditional component and anti-invariant cycle formulas: `DERIVED`.
- Graph dominance, denominator validity, and `tau+ - tau- != 0`: `OPEN`.
- Fixed-carrier binding and G3/G4 positive witnesses: `UNKNOWN` / `OPEN`, unchanged.

The next exact obligation remains to factor the actual residual cubic over `F0` and, only if it has an irreducible quadratic factor, compare its discriminant class with `[f+]`, `[f-]`, and `[f+f-]`. No component or nonvanishing is claimed before those identities are established. No CAS, Lean, large computation, or broad search was run. The persistent Goal and unrelated lanes are unchanged; internal workspace remains `FAILED_UNCONFIRMED` with its review allowance consumed.
