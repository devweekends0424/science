# Exact coefficient recipe for the forced-section residual cubic

**Date:** 2026-12-14   
**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `RESIDUAL_CUBIC_EXPLICIT / FACTORIZATION_AND_SQUARECLASS_OPEN`  
**Scope:** the forced-section Padé norm for the explicit test pair `(0,1,2,3,4,5)`.

This note gives an exact finite formula for the residual cubic coefficients without expanding large rational functions. It does not assert a factorization or a square-class value.

## Coefficients of the branch polynomial

Write

```
F_z=(a+z)^3+(a+z)+1+(z+a+2)D7(z+b)
    = sum_{k=0}^8 f_k z^k,
D7(w)=w^7-7w^5+14w^3-7w.
```

Set `d_7=1`, `d_5=-7`, `d_3=14`, `d_1=-7`, with all other `d_j=0`. Interpret binomial coefficients outside `0 <= k <= j` as zero. For `0<=k<=8`, the coefficients are given exactly by

```
f_k = 1_{k=3} + 3a 1_{k=2} + (3a^2+1)1_{k=1} + (a^3+a+1)1_{k=0}
      + sum_{j in {1,3,5,7}} d_j * ( binom(j,k-1)b^(j-k+1)
                                      +(a+2)binom(j,k)b^(j-k) ).
```

Here a term with a zero binomial coefficient is taken as zero, so no negative power of `b` is used.

## Laurent square-root data

The positive part of `S=sqrt(F_z)` is

```
P=z^4+p1 z^3+p2 z^2+p3 z+p4,
```

where coefficient comparison in `S^2=F_z` gives

```
p1 = f7/2,
p2 = (f6-p1^2)/2,
p3 = (f5-2p1p2)/2,
p4 = (f4-2p1p3-p2^2)/2,
s = [z^-1]S = (f3-2p1p4-2p2p3)/2.
```

Thus `s` is exactly the previously denoted `s_-1`. Let

```
z0=-a-2,
c=-z0-s/(P(z0)-3i),
A=(z+c)P+s,
B=z+c.
```

The forced-section construction proves `Q=A^2-F_z B^2` is divisible by `z-z0` and has degree four generically.

## Four coefficients of Q and the residual cubic

Use ascending coefficients `A=sum_{i=0}^5 A_i z^i`:

```
A0=c p4+s,  A1=p4+c p3,  A2=p3+c p2,
A3=p2+c p1,  A4=p1+c,    A5=1.
```

Set `f_k=0` for `k<0`. For `0<=k<=4`, define

```
q_k = sum_{i=0}^k A_i A_(k-i) - (c^2 f_k + 2c f_(k-1) + f_(k-2)).
```

These are precisely the coefficients of `z^k` in `Q`, since `B^2=z^2+2cz+c^2`. As `Q=(z-z0)G3` with `G3=g3 z^3+g2 z^2+g1 z+g0`, synthetic division gives

```
g3=q4,
g2=q3+z0 q4,
g1=q2+z0 q3+z0^2 q4,
g0=q1+z0 q2+z0^2 q3+z0^3 q4.
```

The remainder identity is `q0+z0 q1+z0^2 q2+z0^3 q3+z0^4 q4=0`, already guaranteed by the forced-section construction.

The exact residual discriminant is therefore the following element of `F0=C(a,b)`:

```
Delta3 = g2^2 g1^2 - 4g3 g1^3 - 4g2^3 g0
         - 27g3^2 g0^2 + 18g3 g2 g1 g0.
```

This is a compact exact expression, not its factorization or valuation divisor. If `G3` has a linear-times-irreducible-quadratic factorization, `[Delta3]` is the discriminant class of that quadratic modulo `F0*^2`.

## Gate status

- Exact coefficient extraction for `F_z`, `S+`, `s_-1`, `c`, and `G3`: `DERIVED`.
- `G3` separability and factorization over `F0`: `UNKNOWN`.
- Square class of `Delta3` versus `[1],[f+],[f-],[f+f-]`: `UNKNOWN`.
- A dominant component with nonzero selected trace: `OPEN`.
- Fixed-carrier binding and G3/G4 positive witnesses: `UNKNOWN` / `OPEN`.

No polynomial factorization engine, CAS, Lean, broad search, or heavy computation was run. This formula makes the next discriminant/divisor calculation explicit but does not perform it. The persistent Goal and all other lanes remain unchanged; internal workspace stays `FAILED_UNCONFIRMED` with its attempt consumed.
