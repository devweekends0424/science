# Fixed-S0 half-spin period comparison: elliptic-fiber integral reduction

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Fixed target:** `S0: y^2=x^3+x+1+(x+2)D7(t)`, unchanged.\
**Test candidates:** kept separate; the cyclic-14 curve is not identified with a fixed carrier here.\
**Status:** `PERIOD_INTEGRAL_REPRESENTATION_DERIVED / PERIOD_IDENTIFICATION_OPEN`.

## Elliptic-fibration form

Write the fixed fibration as

```text
pi:S0 -> P1_t,
E_u: y^2=x^3+(u+1)x+(2u+1),  u=D7(t).
```

Its fiber discriminant is `Delta(u)=-16 g(u)`, with

```text
g(u)=4u^3+120u^2+120u+31.
```

The three roots of `g` are simple and are not the critical values `+-2` of
`D7`. Each has seven distinct inverse images, yielding 21 finite `I1`
fibers. The fiber at infinity is type `III`. Thus the smooth elliptic
local system is defined on

```text
U_t=P1_t minus (D7^{-1}(roots(g)) union {infinity}).
```

Let `L=R^1(pi|_{U_t})_* Q`, a rank-two local system. The holomorphic
two-form on the smooth locus is

```text
Omega = dt wedge dx/y.
```

## Exact tube-period formula

For a simply connected open subset of `U_t`, let `gamma_t` be a flat family
of one-cycles in the elliptic fibers and put

```text
P_gamma(t)= integral_(gamma_t) dx/y.
```

If `delta` is a closed path in the base over which the transported cycle
closes, the associated tube is a two-cycle and Fubini's theorem gives

```text
integral_(Tube(delta,gamma)) Omega
   = integral_delta P_gamma(t) dt
   = integral_delta P_gamma^ell(D7(t)) dt.
```

For paths ending at singular fibers, the same formula applies to relative
chains completed by the corresponding vanishing thimbles. The local-system
description places the varying part of `H^2(S0,Q)` in the parabolic
cohomology `H^1(P1,j_*L)`; tube cycles and vanishing thimbles are the
geometric representatives for this part. From `b2(S0)=22`, the two
base/fiber classes and the single `A1` root class leave
`dim H^1(P1,j_*L)=19`. The Mordell--Weil section contributes one algebraic
class there, so its orthogonal complement is `T(S0)` of rank 18, consistent
with the frozen specification.

This gives an exact integral representation for the fixed period plane:
its holomorphic line is evaluated by integrating elliptic-period solutions
of `E_u` pulled back along `u=D7(t)`, and then restricting to the
transcendental orthogonal complement of the Mordell--Weil class. It does not
yet give a marked integral basis of that complement or a numerical/exact
period matrix.

## Interface to the cyclic-14 candidate

For the fixed-critical candidate

```text
C+ : Y^14 = product_(i=1)^6 (T-c_i)^(e_i),
c_i=2cos(i*pi/7), e=(1,5,5,1,1,1),
```

the primitive `F`-module has explicit distinguished holomorphic forms

```text
(T-c2)(T-c3)dT/Y^5,  T(T-c2)(T-c3)dT/Y^5,
(T-c2)^3(T-c3)^3dT/Y^9,  T(T-c2)^3(T-c3)^3dT/Y^9.
```

Their integrals over a symplectic Betti basis give the candidate period
plane. To prove equality with the fixed half-spin period, one still needs
marked Betti bases and a rational `F`-linear map carrying the resulting
candidate filtration to the half-spin filtration, together with the
required polarization comparison. Equality of Hodge numbers, and the
appearance of the same cyclotomic field, are insufficient.

Even a successful period identification would only identify this test
candidate with one fixed carrier. G3 still requires an actual algebraic
cycle on `S0 x C+ x C-` (or `S0 x A1 x A2`) with nonzero mixed action. The
period integral formula is not such a cycle.

## What is established and what remains

| Item | State | Evidence boundary |
|---|---|---|
| Fixed elliptic fibration `E_(D7(t))` and holomorphic two-form | `PROVED` by equation rewrite | Exact fixed model |
| 21 finite `I1` fibers and type `III` at infinity | `PROVED` in the fixed-fibration certificate | This note reuses its local minimal model calculation |
| Tube-period integral formula | `PROVED` on the smooth open | Fiber integration of `dt wedge dx/y` |
| Transcendental period subspace dimension | `PROVED` from the elliptic-surface decomposition and frozen rank | Rank 18; one Mordell--Weil direction in the rank-19 parabolic part |
| Marked basis/period matrix of `T(S0)` | `OPEN` | Not supplied by the lattice/discriminant certificate |
| Exact candidate-to-half-spin period isomorphism | `OPEN` | Requires compatible marked period data and polarization |
| Fixed-target algebraic G3 cycle and nonzero equalizer action | `OPEN` | Independent Chow-level obligation |

## Provenance and controls

- Fixed elliptic fibration, fiber types, and `T` discriminant:
  `[internal reference omitted]`.
- Smooth-open equations and degree-seven double-cover family:
  `[internal reference omitted]`.
- Fixed-critical cyclic-14 curve and distinguished eigendifferentials:
  `[internal reference omitted]`.
- Period-defined half-spin carriers:
  `[internal reference omitted]`.

This is an integral representation and interface reduction, not an evaluated
period comparison or positive G3 certificate. No numerical integration,
large computation, Lean/CAS, Goal mutation, external publication, or secondary review system
retry was performed. The persistent Goal remains active; its secondary review system attempt
is consumed as `FAILED_UNCONFIRMED`. Other lanes and the fixed surface are
unchanged.
