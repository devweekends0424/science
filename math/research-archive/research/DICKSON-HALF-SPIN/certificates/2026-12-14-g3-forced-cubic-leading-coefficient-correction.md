# Correction: normalize the forced-section residual cubic before factoring

**Date:** 2026-12-14   
**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `LEADING-COEFFICIENT-NORMALIZATION-CORRECTED`  
**Scope:** notation in the finite square-class and conditional pair-trace certificates for the forced-section Padé norm.

## Correction

The exact coefficient certificate defines

```
G3=Q/(z-z0)=g3 z^3+g2 z^2+g1 z+g0,
```

and does not assert `g3=1`. The forced-section norm has degree four generically, so `g3=lc(Q)` is nonzero in `F0=C(a,b)`, but it need not equal one. Consequently any phrase “monic residual cubic” and factorization written without its leading scalar must be read after normalization.

Set

```
H=G3/g3,
```

so `H` is monic. The relevant conditional pattern is

```
H=(z-r)q2(z),
```

where `r in F0` and `q2` is monic irreducible quadratic. Equivalently,

```
Q=g3 (z-z0)(z-r)q2(z).
```

No root or component changes under this normalization.

## Discriminant classes are unchanged

For a cubic and scalar `g3`,

```
Disc(G3)=g3^4 Disc(H).
```

Since `g3^4` is a square in `F0*`, their square classes agree. Also the product formula gives

```
Disc(H)=Disc(q2) q2(r)^2,
```

so `[Disc(G3)]=[Disc(H)]=[Disc(q2)]` in `F0*/F0*^2`. Thus the four-class square-base-change criterion remains valid when applied to the exact nonmonic coefficient expression `Delta3` in the coefficient-reduction certificate.

The component trace formula must retain the leading coefficient of the full quartic, which is `lc(Q)=g3`. Its common factor `2/g3` does not affect the zero-sum relation, the vanishing of the section and rational-root component, or whether the anti-invariant trace difference is nonzero.

## Status

- Correct factorization notation: `H=G3/g3=(z-r)q2`.
- Equality of discriminant square classes: `PROVED` by degree-three scaling and the discriminant product formula.
- Four candidate base-change square classes: unchanged.
- Actual factorization, discriminant class, and selected-component nonvanishing: `OPEN`.

This is a notation correction and does not promote any candidate. The earlier certificates are preserved; this addendum governs their interpretation. No computation, Goal mutation, lane change, or internal workspace retry was performed.
