# Generic separability of the forced-section residual cubic

**Date:** 2026-12-14   
**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `RESIDUAL_CUBIC_SEPARABLE_OVER_F0 / FACTORIZATION_OPEN`  
**Scope:** forced-section Padé norm for the explicit test-only pair `(0,1,2,3,4,5)`.

## Specialization point and regularity

At `a=b=0`, the previously recorded exact Laurent calculation gives

```
P=S+=z^4+z^3-4z^2-3z+2,
s=s_-1=1/2,
z0=-2,
P(z0)-3i=-3i,
c=2-i/6.
```

The denominator in `c` is nonzero at this point. Hence the coefficients of the forced norm and its residual cubic are regular at `(a,b)=(0,0)`. Also `lc(G3)=lc(Q)=1-c=-1+i/6 !=0` there, so the specialization preserves degree three.

## Exact specialization

Direct polynomial multiplication gives

```
F_z=z^8+2z^7-7z^6-14z^5+14z^4+29z^3-7z^2-13z+1,
P^2-F_z=-z^3+z+3.
```

Using

```
Q=((z+c)P+s)^2-F_z(z+c)^2
  =(z+c)^2(P^2-F_z)+2s(z+c)P+s^2,
```

its coefficients in ascending degree are

```
Q0=97/6-(7/3)i,
Q1=431/36-(7/6)i,
Q2=-4+(1/3)i,
Q3=-179/36+(1/2)i,
Q4=-1+(1/6)i.
```

The higher coefficients cancel, and `Q(-2)=0`. Division by `z+2=z-z0` gives

```
G3(z)=(-1+i/6)z^3+(-107/36+i/6)z^2+(35/18)z+(97/12-7i/6).
```

For a cubic `az^3+bz^2+cz+d`, use

```
Disc=b^2c^2-4ac^3-4b^3d-27a^2d^2+18abcd.
```

Substitution yields the exact value

```
Disc(G3)|_(a=b=0) = 75319189/419904 + (34340597/69984)i != 0.
```

## Generic consequence

Because the coefficient functions are regular at the specialization and the specialized discriminant is nonzero, the rational function `Delta3 in C(a,b)` is not identically zero. Thus `G3` is generically separable over `F0=C(a,b)`. Separability persists after extension to the test-carrier field `K`.

This closes only the repeated-root gate. It does not determine whether `G3` is irreducible, linear times irreducible quadratic, or split over `F0`, and it does not determine the discriminant square class or any component trace.

## Evidence and status

The calculation is a finite exact arithmetic check using rational complex coefficients, with all polynomial inputs and outputs displayed above. No CAS, package installation, large computation, Lean, or broad search was used.

- Residual cubic degree three at the specialization: `PROVED`.
- Generic separability over `F0` and `K`: `PROVED`.
- Factorization over `F0`: `OPEN`.
- Discriminant class among `[1],[f+],[f-],[f+f-]`: `OPEN`.
- Dominant component and nonzero selected trace: `OPEN`.
- Fixed-carrier binding and positive G3/G4 witnesses: `UNKNOWN` / `OPEN`.

The persistent Goal, fixed `S0`, and unrelated lanes are unchanged. internal workspace remains `FAILED_UNCONFIRMED` with its review attempt consumed.
