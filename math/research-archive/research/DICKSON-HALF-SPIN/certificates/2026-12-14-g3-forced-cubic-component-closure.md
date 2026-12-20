# Component closure for the forced-section residual cubic

**Date:** 2026-12-14   
**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `FORCED-SECTION-RESIDUAL-COMPONENTS-CLOSED-ZERO-MIXED`  
**Scope:** the one forced-section Padé norm on the explicit test pair `(0,1,2,3,4,5)`; no fixed-carrier binding and no claim about other cycles.

## Inputs already established

Let `F0=C(a,b)` and let `K/F0` be the test-carrier function-field extension with Galois group `C14 x C14`. The preceding certificates establish:

1. `G3=Q/(z-z0)` is a separable cubic over `F0`.
2. The kernel of `F0*/F0*^2 -> K*/K*^2` is exactly
   `[1], [f+], [f-], [f+f-]`, with
   ```
   f+(a)=a(a-1)(a-2)(a-3)(a-4)^5(a-5)^5,
   f-(b)=b^13(b-1)^13(b-2)^13(b-3)^9(b-4)^3(b-5)^5.
   ```
3. The exact specialization gives
   ```
   Delta3(0,0)=75319189/419904 + (34340597/69984)i != 0.
   ```
   All defining denominators are nonzero at `(0,0)`, so the rational function `Delta3` is a unit at that point.

Consequently, for the prime divisors `a=0` and `b=0` of `F0`,

```
v_(a=0)(Delta3)=0,       v_(b=0)(Delta3)=0.
```

Indeed, a rational function regular and nonzero at a point of each divisor has order zero along that divisor.

The square classes have valuation parities

| Class | `v_(a=0) mod 2` | `v_(b=0) mod 2` |
|---|---:|---:|
| `[1]` | 0 | 0 |
| `[f+]` | 1 | 0 |
| `[f-]` | 0 | 1 |
| `[f+f-]` | 1 | 1 |

Thus if `[Delta3]` belongs to the base-change kernel, it can only be `[1]`.

## Excluding a split quadratic factor

Suppose `G3` factors over `F0` as a linear factor times an irreducible quadratic `q2`. The discriminant product formula and the leading-coefficient normalization correction give

```
[Disc(q2)] = [Delta3] in F0*/F0*^2.
```

Since `q2` is irreducible, its discriminant is not a square in `F0`; hence `[Delta3] != [1]`. But the valuation-parity calculation shows that `[Delta3]` cannot equal any of `[f+]`, `[f-]`, or `[f+f-]`. Therefore `[Disc(q2)]` is not in the base-change kernel. The quadratic remains irreducible over `K`.

This rules out the only case in which a quadratic factor could split over `K` into a pair of deck-exchanged components.

## Exhaustion of the separable cubic cases

There are three factorization types over `F0`:

1. **Irreducible cubic.** Its splitting group is `C3` or `S3`. Since `K/F0` is abelian of degree 196, base change leaves a transitive group (`C3`, `S3`, or `A3`), so the cubic remains irreducible over `K`. The unique component is invariant under the full deck group.
2. **Linear times irreducible quadratic.** The quadratic remains irreducible over `K` by the discriminant argument above. Both factor supports are deck invariant. The linear-root graph factors through the rational quotient `P1_a x P1_b`; it cannot dominate the K3 `S0`, since a generically finite map from a rational surface would pull back a nonzero holomorphic two-form to a surface with `H0(Omega^2)=0`. Its action on `T(S0)` is zero.
3. **Three linear factors.** Every root lies in `F0` and gives the same rational-surface factorization. Each graph is non-dominant over `S0` and has zero action on `T(S0)`.

Any factor over `K` defined by a polynomial over `F0` is invariant under `Gal(K/F0)`. The invariant part of `H^2(C+ x C-,Q)` is the cohomology of the quotient `P1 x P1`; its mixed `H^1(C+) tensor H^1(C-)` block is zero because each full cyclic-14 quotient has genus zero. Therefore every deck-invariant component has zero mixed Kunneth projection. Combined with the non-dominance of all `F0`-rational roots, no finite root component of this forced-section norm contributes a nonzero mixed G3 class.

The separate factor `z-z0` is the fixed section component already proved non-dominant over `S0`. Boundary and full-cycle terms are covered by the principal-divisor certificate. This conclusion is specific to this one constructed norm.

## Gate result and remaining scope

- Residual cubic separability over `F0` and `K`: `PROVED`.
- Discriminant valuations at `a=0` and `b=0`: `PROVED`, both zero.
- Split-quadratic escape over `K`: `EXCLUDED` for this norm.
- All finite component mixed actions for this norm: `ZERO` (rational roots are non-dominant; other factors are deck invariant).
- This forced-section Padé norm as a positive G3 witness: `EXCLUDED`.
- Other G3 correspondences, fixed-carrier binding, and positive G3/G4 witnesses: `OPEN` / `UNKNOWN`.

The argument uses the exact finite arithmetic specialization from the separability certificate and the previously proved Kummer-kernel/cubic-descent lemmas. No factorization engine, CAS, heavy computation, Goal mutation, or internal workspace retry was used. The persistent Goal remains active, and the fixed `S0` and all unrelated lanes are unchanged.
