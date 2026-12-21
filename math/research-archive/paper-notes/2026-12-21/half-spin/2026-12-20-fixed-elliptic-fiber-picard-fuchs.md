# Picard--Fuchs connection for the fixed Dickson elliptic fiber

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Fixed target:** `S0: y^2=x^3+x+1+(x+2)D7(t)`, unchanged.\
**Test candidates:** not used.\
**Status:** `ELLIPTIC_GAUSS_MANIN_SYSTEM_DERIVED / K3_PERIOD_MATRIX_OPEN`.

## Fiber family and de Rham basis

Use the elliptic family

```text
E_u: y^2=P(x,u)=x^3+a(u)x+b(u),
a(u)=u+1, b(u)=2u+1,
g(u)=4a(u)^3+27b(u)^2.
```

On `g(u)!=0`, let `omega=dx/y` and `eta=x dx/y`. These give a basis of
the first algebraic de Rham cohomology. The fiber discriminant is
`Delta=-16g`.

## Reduction modulo exact differentials

For a polynomial `Q(x)`,

```text
d(Q/y) = (Q'P - Q P'/2) dx/y^3.
```

Direct coefficient comparison, using `a'=1` and `b'=2`, gives

```text
(x+2) dx/y^3
  = 2(a^2+9b)/g * omega
    + 3(4a-3b)/g * eta + d(Q_omega/y),
Q_omega = [6(3b-4a)x^2 + 4(a^2+9b)x + 4a(3b-4a)]/g;

(x^2+2x) dx/y^3
  = a(4a-3b)/g * omega
    - 2(a^2+9b)/g * eta + d(Q_eta/y),
Q_eta = [4(a^2+9b)x^2 + 2a(4a-3b)x + 6b(4a-3b)]/g.
```

Since `partial_u omega=-(x+2)dx/(2y^3)` and
`partial_u eta=-(x^2+2x)dx/(2y^3)`, integration over locally flat fiber
cycles removes the exact terms. For the period vector
`Y(u)=(integral omega, integral eta)^T`, the Gauss--Manin system is

```text
dY/du = M(u)Y,
M(u) = 1/g(u) * [ -(u^2+20u+10)       3(2u-1)/2
                    (u+1)(2u-1)/2       u^2+20u+10 ].
```

The trace is zero, as expected from the symplectic pairing. This is a
Fuchsian first-order system away from the three simple roots of `g` and
infinity. It is an exact symbolic derivation from the displayed Weierstrass
equation; no period values were numerically evaluated.

## Pullback to the fixed K3 and its two-form periods

The fixed surface is the base change `u=D7(t)`. Therefore on the smooth
base the elliptic period vector satisfies

```text
dY/dt = D7'(t) M(D7(t)) Y.
```

The K3 holomorphic form is `Omega=dt wedge omega`. For a flat fiber cycle
whose transport closes along a base loop `delta`, its tube period is

```text
integral_(Tube(delta,gamma)) Omega
  = integral_delta (Y_omega(D7(t))) dt.
```

At a finite critical point of `D7`, the pulled-back system has no new pole:
the critical values are `+-2`, and `g(+-2)!=0`. The 21 poles from
`D7^{-1}(g^{-1}(0))` are simple-pullback nodal degenerations; infinity is
handled in the minimal type-III model already recorded. This describes the
local differential system whose parabolic cohomology contains the rank-19
varying K3 summand; removing the Mordell--Weil direction leaves `T(S0)`.

## What this advances and what remains

This replaces the unspecified elliptic-period function in the previous
tube-integral reduction by a concrete rational Gauss--Manin matrix. It
provides an exact route to analytic continuation and period-integral
identities without starting a large numerical period computation.

It still does not provide a marked integral basis of `T(S0)`, the exact
linear combination of tube/vanishing cycles representing the K3 period
plane in that basis, or the induced Clifford half-spin period matrix. The
cyclic-14 candidate's explicit eigendifferentials therefore cannot yet be
compared by a rational `F`-basis change. No period equality or G3 cycle is
claimed.

| Item | State | Evidence boundary |
|---|---|---|
| Fiber Gauss--Manin connection | `PROVED` by exact reduction modulo `d(Q/y)` | Equations above |
| Pullback system along `D7(t)` | `PROVED` by chain rule | Fixed base-change equation |
| Tube-period formula for `Omega` | `PROVED` on the smooth open | Fiber integration |
| Marked `T(S0)` cycles and period coordinates | `OPEN` | Not contained in lattice/discriminant data |
| Comparison with the fixed-critical curve period plane | `OPEN` | Requires marked periods and an `F`-rational polarization-compatible map |
| Fixed-target algebraic G3 cycle and nonzero equalizer action | `OPEN` | Independent Chow-level obligation |

## Reproducibility and dependencies

- Fixed Weierstrass coefficients, discriminant, and fiber types:
  `[internal reference omitted]`.
- Previous tube-period reduction:
  `[internal reference omitted]`.
- Fixed-critical cyclic-14 eigendifferentials:
  `[internal reference omitted]`.

The displayed reductions can be checked by expanding the right-hand sides
and substituting `P=x^3+ax+b`; exact forms integrate to zero on closed fiber
cycles. No numerical integration, large computation, Lean/CAS, Goal
mutation, external publication, or secondary review system retry was performed. Other lanes
and the fixed `S0` are unchanged.
