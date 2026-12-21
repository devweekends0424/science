# Local monodromy check for the fixed elliptic-period system

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Fixed target:** `S0: y^2=x^3+x+1+(x+2)D7(t)`, unchanged.\
**Test candidates:** not used.\
**Status:** `PICARD_FUCHS_LOCAL_MONODROMY_BOUND / GLOBAL_MARKED_PERIODS_OPEN`.

## Connection data

Use the exact period system from
`[internal reference omitted]`:

```text
dY/du = N(u)/g(u) Y,
g(u)=4u^3+120u^2+120u+31,
N(u)=[ -A(u)                 3(2u-1)/2
       (u+1)(2u-1)/2          A(u)             ],
A(u)=u^2+20u+10.
```

## Finite discriminant roots

An exact determinant simplification is

```text
trace N(u)=0,
det N(u)=-(u+13)g(u)/4.
```

Let `u0` be a root of `g`. It is simple by the fixed-fibration certificate.
The residue of the `u`-connection is

```text
R_u0=N(u0)/g'(u0).
```

It has trace zero and determinant zero. It is nonzero: if its upper-right
entry vanished then `u0=1/2`, but `g(1/2)=243/2 != 0`. Thus `R_u0` is
rank-one nilpotent. At every root `u0`, the seven inverse images under
`D7` are unramified because `u0` is not `+-2`; the pullback residue in `t`
is the same matrix `R_u0`. The local monodromy is therefore unipotent, in
agreement with the 21 geometrically verified `I1` fibers. Nontriviality
also follows from the `I1` vanishing-cycle monodromy.

## Critical points of `D7`

At `t=c_k=2cos(k*pi/7)`, `D7(c_k)=+-2` and `g(+-2)!=0`. The pulled-back
connection coefficient is `D7'(t)N(D7(t))/g(D7(t))`, which is holomorphic
at `c_k` and vanishes there. Thus these six critical points of the
degree-seven base map are not singularities of the elliptic local system;
they add no local monodromy to the K3 period system.

## Infinity

Set `s=1/u`. From `dY/du=M(u)Y`,

```text
dY/ds = -s^(-2) M(1/s)Y,
Res_(s=0) = [ 1/4   0
              -1/4 -1/4 ].
```

The residue eigenvalues are `1/4,-1/4`, so the local monodromy eigenvalues
are `i,-i`. The map `u=D7(t)` has ramification index seven at infinity;
the pulled-back monodromy is the seventh power and still has eigenvalues
`i,-i`. This matches the type-III fiber of the minimal fixed K3 model.

## Consequence for the period calculation

The pulled-back rank-two system has precisely the finite unipotent loci
over `g^{-1}(0)` and the order-four local monodromy at infinity. The
critical divisor used to define the separate cyclic-14 test curve lies over
smooth points of this elliptic local system. This confirms that branch-point
alignment alone does not give a shared local monodromy system or a period
identification between the test curve and the K3 half-spin carrier.

| Item | State | Evidence boundary |
|---|---|---|
| Finite residues rank-one nilpotent | `PROVED` | Determinant identity and simple roots of `g` |
| Finite local monodromy type | `PROVED` | Unipotent from residues; nontrivial from `I1` geometry |
| No added singularity at `D7` critical points | `PROVED` | `g(+-2)!=0` and pullback coefficient vanishes |
| Infinity monodromy eigenvalues | `PROVED` | Residue eigenvalues `+-1/4`, raised to power seven |
| Marked global monodromy representation and cycle basis | `OPEN` | Local conjugacy classes do not determine a marking |
| Exact half-spin/cyclic-14 period isomorphism | `OPEN` | Still needs global marked periods and polarization |
| Algebraic G3 cycle and nonzero equalizer action | `OPEN` | Not implied by this local-system calculation |

## Provenance and controls

- Exact Gauss--Manin matrix:
  `[internal reference omitted]`.
- Fixed fiber types and discriminant:
  `[internal reference omitted]`.

All residue simplifications are exact rational algebra. No numerical
integration, large computation, Lean/CAS, Goal mutation, publication, or
secondary review system retry was performed. The persistent Goal remains active and other
lanes and fixed `S0` are unchanged.
