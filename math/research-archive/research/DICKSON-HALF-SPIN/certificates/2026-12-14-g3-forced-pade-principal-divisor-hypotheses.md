# Principal-divisor hypotheses for the forced-section Padé norm

**Date:** 2026-12-14   
**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `GENERIC_INTEGRALITY_AND_COPRIMALITY_PROVED / FACTORIZATION_CONDITIONAL`  
**Scope:** forced-section norm on the explicit test pair `(0,1,2,3,4,5)`.

## Setup retained from the forced-section certificate

Use its notation

```
F_z=(a+z)^3+(a+z)+1+(a+z+2)D7(b+z),
S=sqrt(F_z),
S+=P_+(S),
s_-1=[z^-1]S,
z0=-a-2,
c=-z0-s_-1/(S+(z0)-3i),
B=z+c,
A=(z+c)S+ + s_-1.
```

The existing exact specialization `a=b=0` gives `s_-1=1/2`. Therefore `s_-1` is a nonzero element of the actual coefficient field `F0=C(a,b)`; a single exact specialization suffices to show a rational function is not identically zero.

## Generic curve integrality

The polynomial `F_z` is monic of degree eight. If it were a square in `F0(z)`, unique factorization in `F0[z]` would imply it is the square of a polynomial in `F0[z]` (the leading coefficient is 1). Its Laurent square root with leading term `z^4` would then be a polynomial and have no negative-power coefficient. This contradicts `s_-1 != 0`. Thus `F_z` is not a square in `F0(z)`, and `y^2-F_z` is irreducible there. The generic curve used by the principal-divisor argument is integral.

## Coprimality of the graph numerator and denominator

Since `B=z+c` is linear,

```
A(-c)=s_-1 != 0.
```

Hence `gcd(A,B)=1` in `F0[z]`. In particular no finite root of the norm polynomial can lie on `B=0`: if `B(alpha)=0` and `Q(alpha)=A(alpha)^2-F_alpha B(alpha)^2=0`, then `A(alpha)=0`, contradicting coprimality. This verifies the finite-graph denominator condition at every generic root.

## Proper resolution and the conditional component sum

Take a projective compactification of the integral generic curve over the projective carrier base and resolve the rational map to the projective target `S0 x (C+ x C-)`. In characteristic zero, resolution of indeterminacy yields a smooth proper model and a proper morphism. This supplies the properness input in the principal-divisor certificate; it does not assert that the resulting map is generically finite on every component.

Now impose the conditional factorization from `2026-12-14-g3-antiinvariant-pair-trace-reduction.md`:

```
Q=(z-z0)(z-r)q2,
```

with `r in F0`, `q2` irreducible over `F0` and split over `K`, and all four finite roots distinct. Then there are exactly four finite horizontal graph components, each with multiplicity one. Any horizontal contribution at `z=infinity` or over excluded base divisors is supported on the boundary described in the principal-divisor certificate and has zero mixed action there. Therefore the principal-divisor identity applies to the sum of these four finite components for its mixed trace, and the pair relation `tau+ + tau-=0` follows once the section and rational-root components are discarded by their non-dominant `S0` images.

The factorization, separability, splitting, and any dominance of the two `q2` components remain unproved. The result here only checks the generic-curve integrality and numerator/denominator coprimality inputs and makes the conditional trace-sum interface explicit.

## Status

- `F_z` nonsquare and generic double cover integral: `PROVED` using the already recorded `s_-1=1/2` specialization.
- `gcd(A,B)=1`: `PROVED` from `A(-c)=s_-1`.
- Proper resolution in characteristic zero: `AVAILABLE` for a projective compactification; not an explicit resolution calculation.
- Four-component trace identity: `CONDITIONAL` on the stated residual factorization and separability.
- Residual factorization, discriminant class, dominant component, and nonzero trace: `OPEN`.
- Fixed-carrier binding and positive G3/G4 witnesses: `UNKNOWN` / `OPEN`.

No CAS, Lean, heavy computation, Goal mutation, or internal workspace retry was performed. Fixed `S0` and all other lanes remain unchanged.
