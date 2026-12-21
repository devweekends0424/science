# Fixed-S0 geometric derivation of the half-spin Hodge carriers

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Status:** `FIXED_PERIOD_HALFSPIN_CARRIERS_DERIVED_CONDITIONALLY / G3_OPEN`\
**Fixed target:** unchanged
`S0: y^2=x^3+x+1+(x+2)D7(t)`.\
**Test pairs:** none used; any earlier cyclic-14 pair remains `TEST_ONLY`.

## Fixed geometric input

The fixed elliptic K3 carries the algebraic self-adjoint action of
`O_E`, where `E=Q(zeta_7+zeta_7^(-1))`, on its transcendental lattice
`T`. The frozen ranks are `dim_Q T=18` and `dim_E T=6`. The K3 period
plane lies at one real embedding `sigma_0:E->R`; the other two real
summands are negative definite. Thus the polarized E-quadratic space has
signatures `(2,4),(0,6),(0,6)`. The E-action is induced geometrically by
the degree-two cover `t=v+v^(-1)` and the order-seven correspondence on
that cover, as detailed in the fixed integral-action certificate.

These are data of the exact frozen surface, not a specialization chosen
from a branch family. The input certificate does not assert
`End_HS(T)=E`; that stronger end-field equality is not needed for the
representation construction below.

## Hodge-circle and half-spin calculation

At `sigma_0`, the K3 Hodge circle acts on the six-dimensional vector
representation with weights `z^2,1,1,1,1,zbar^2`: the first and last
lines are `H^(2,0)` and `H^(0,2)`, and the four middle directions are
of type `(1,1)`. At `sigma_1,sigma_2` the circle is trivial. Lift the
circle to the spin group. For the four-dimensional half-spin module `U`
at the distinguished place, the lifted weights are `z,z,zbar,zbar`.
Consequently `U` has weight-one Hodge numbers `(2,2)` there, and
`Lambda^2 U` has dimensions

```text
h^(2,0)=1, h^(1,1)=4, h^(0,2)=1.
```

The even Clifford algebra over its quadratic center `F=Q(zeta_7)` is
split under the Clifford-splitting input in
`fixed-period-halfspin-splitting-and-carriers.md`; hence a primitive
matrix idempotent gives a four-dimensional `F` half-spin module. To turn
it into a polarizable rational weight-one structure at the two compact
real places, choose opposite central weight characters on the two
conjugate `F` embeddings. Make the choices complementary for the two
copies `W1,W2`. At each compact place one copy then has pure type `(4,0)`
and the other `(0,4)`. This central character does not alter the Spin
representation; in `W1 tensor_F W2` the two central characters cancel.

It follows place by place that the alternating Spin-equivariant map

```text
T_F  ~= Lambda^2_F U  ---> W1 tensor_F W2
```

is a Hodge map: at `sigma_0` it has the K3 types `(2,0),(1,1),(0,2)`;
at `sigma_1,sigma_2` both sides are entirely `(1,1)`. The map is
nonzero (indeed injective) by the representation-theoretic
`Spin(6)=SL4` exterior-square identification. The separability idempotent
for `F/E` supplies the rational balanced-tensor realization. This is a
Hodge-theoretic construction, not an algebraic correspondence.

The alternating forms and positivity choices recorded in the carrier
certificate give polarizations on `W1,W2`. Riemann's criterion therefore
realizes them by complex abelian varieties `A1,A2` of dimension 12 up to
isogeny. Smooth ample complete-intersection curves in these varieties
then realize the same `H^1` summands with algebraic curve projectors.
Neither the abelian varieties nor the curves require a branch tuple.

## What this derives, and what it does not

| Obligation | State | Evidence boundary |
|---|---|---|
| Exact fixed model and algebraic `O_E` action | `MET` | Fixed-model and integral-action certificates |
| Real signatures and fixed period plane | `MET` | Fixed K3 polarization and Hodge index |
| Four-dimensional half-spin module | `CONDITIONAL` | Requires the recorded even-Clifford splitting input |
| Polarizable weight-one carriers `W1,W2` | `CONDITIONAL MET` | Requires the Clifford and rational-polarization arguments in the carrier certificate |
| Curve `H^1` realizations | `CONDITIONAL MET` | Bertini, weak Lefschetz, and algebraic Jacobian projectors |
| Hodge map `T -> W1 tensor_F W2` | `CONDITIONAL MET` | Rational descent and representation map as above |
| Algebraic cycle on `S0 x A1 x A2` or `S0 x C1 x C2` | `OPEN` | Hodge class is not thereby algebraic |
| Nonzero algebraic equalizer projection of that same cycle | `OPEN` | No G3 cycle exists yet to project |

The next mathematical obligation is not branch selection or a test-pair
identification. It is an actual class
`Gamma in CH^2(S0 x A1 x A2)_Q` whose action realizes a nonzero component
of the displayed Hodge map (or another cycle with the same required mixed
action). The standard Kuga--Satake absolute-Hodge class and the fixed
internal `E`-correspondence do not supply this external cycle. If a cycle
is constructed, rational `F`-descent and its algebraic equalizer projection
must still be checked on that same cycle.

## Scope and provenance

- Fixed lattice/action/signature: `[internal reference omitted]`.
- Spin module and period construction: `[internal reference omitted]`.
- Curve realization and typed cycle interface: `[internal reference omitted]`.
- Fixed-carrier Prym route exclusion: `[internal reference omitted]`.
- CM cyclic-seven test-product correction: `[internal reference omitted]`.
- Standard Kuga--Satake algebraicity boundary: `[internal reference omitted]`.

This note makes explicit the fixed-period representation derivation and
its conditions; it does not independently reprove the cited lattice or
Clifford certificates. No branch tuple, test-pair transfer, computation,
Lean/CAS, external publication, or Goal mutation was used. The live Goal
remains `active`. secondary review system is `FAILED_UNCONFIRMED` and its single attempt for
this persistent Goal was already consumed; no retry was made. S6-MAIN,
support-complex, HODGE-0A, QUARTA, and the fixed surface are unchanged.
