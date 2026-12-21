# Fixed-critical cyclic curve as a first half-spin carrier candidate

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Status:** `ONE_FIXED_GEOMETRY_CARRIER_TYPE_MATCH / PERIOD_IDENTIFICATION_OPEN / G3_OPEN`\
**Fixed target:** frozen `S0`, unchanged.\
**Test-pair status:** this is a fixed-geometry-derived candidate, not an
identified fixed period carrier.

## Candidate from the fixed branch divisor

Use the six exact critical points `c_k=2 cos(k*pi/7)` of the fixed
`D7(t)` already bound to `S0` by
`[internal reference omitted]`.
Take the explicit asymmetric cyclic cover from
`[internal reference omitted]`:

```text
C : Y^14 = (T-c1)(T-c2)^5(T-c3)^5(T-c4)(T-c5)(T-c6).
```

Its six exponents are units modulo 14 and sum to 14. The smooth projective
normalization is connected, fully ramified at the six finite points,
unramified at infinity, and has genus 26. For the deck transformation
`delta(T,Y)=(T,zeta_14 Y)`, the algebraic `Phi_14` projector cuts out a
rational Hodge substructure `V` of `H^1(C,Q)` with `F=Q(zeta_7)`-rank four.
Use the fixed real-place labeling from the RM action on `S0`, namely
`zeta_7 -> delta^6`; the distinguished pair is `{5,9}`.

For the convention `delta(T,Y)=(T,zeta_14 Y)`, the Chevalley--Weil formula
on these primitive characters is

```text
h^(1,0)_j = -1 + sum_(i=1)^6 frac(j e_i / 14),
```

where `e=(1,5,5,1,1,1)` and `frac` denotes the fractional part. Directly,

| `j` | residues `j e_i mod 14` (multiplicities shown) | sum of fractions | `h^(1,0)_j` |
|---:|---|---:|---:|
| 1 | `1 x 4, 5 x 2` | `1` | `0` |
| 3 | `3 x 4, 1 x 2` | `1` | `0` |
| 5 | `5 x 4, 11 x 2` | `3` | `2` |
| 9 | `9 x 4, 3 x 2` | `3` | `2` |
| 11 | `11 x 4, 13 x 2` | `5` | `4` |
| 13 | `13 x 4, 9 x 2` | `5` | `4` |

Thus the primitive-character vector is

```text
h_V(j) = (0,0,2,2,4,4),  j=(1,3,5,9,11,13).
```

Thus `V` has type `(2,2)` at the distinguished real place and pure types
`(0,4)` and `(4,0)` at the two compact places. These are exactly the
placewise dimensions required of one period-defined half-spin factor in
`[internal reference omitted]`.
This is a numerical Hodge-type match only.

## Complementary second type without a second branch tuple

Construct `chi` explicitly as follows. Take eight rank-one-over-`F`
weight-one Hodge structures `M_r=H^1(B_r,Q)` from CM abelian threefolds
with field `F`. For every `r`, choose the CM embeddings `j=1` and `j=3`;
for `r=1,2,3,4` also choose `j=5`, and for `r=5,6,7,8` choose `j=9`.
The conjugate embedding is selected automatically in the `(0,1)` part.
Set

```text
chi = (M_1 tensor_F ... tensor_F M_8) tensor_Q Q(4).
```

Here the eightfold tensor has weight eight and `Q(4)` has weight minus
eight, so `chi` has weight zero and is rank one over `F`. Its type vector
in the same character order is

```text
p_chi(j) = (4,4,0,0,-4,-4).
```

The entries at conjugate characters sum to zero, as is also immediate from
the CM-type construction. Tensoring gives the complementary vector

```text
h_(V tensor chi)(j) = h_V(j) + p_chi(j) = (4,4,2,2,0,0).
```

At the distinguished pair the type remains `(2,2)`; at each compact place
the pure orientation is reversed. Tensor products and Tate twists preserve
polarizability, so `chi` and `V tensor_F chi` are polarizable. The latter is
therefore realized by a complex abelian variety up to isogeny. This
constructs a candidate second Hodge carrier without choosing a second
six-point branch tuple.

At the level of the underlying Spin representation, the alternating map is
`T tensor_E F ~= Lambda^2_F U -> U tensor_F U`. Give the two target copies
the complementary Hodge structures `V` and `V tensor_F chi`. Their scalar
characters cancel at the compact real places, while `chi` is neutral at the
distinguished place. Therefore the Spin-equivariant map has the required
K3 bidegrees place by place **provided** the primitive curve summand `V`
identifies with the actual half-spin module `U` as an `F`-Hodge structure
for the chosen first-factor character. This is a conditional Hodge-map
construction; it is not a map from `T(S0)` until that period identification
is proved. In particular, `Lambda^2 V` with the weight-one Hodge structure
on `V` is not being asserted to have the K3 Hodge type at the compact
places; the relevant Hodge structure is on the two-factor tensor with
opposite characters.

## Algebraic pieces and the exact remaining interfaces

The curve `C`, its `Phi_14` projector, and the `F`-action are algebraic.
The twisted second Hodge structure is polarizable and admits an abelian
realization; this alone does not give an algebraic correspondence between
the two carriers. More importantly, neither these facts nor the abstract
Spin exterior-square identity produce a cycle

```text
Gamma in CH^2(S0 x C x C2)_Q
```

with nonzero mixed action. The fixed VGS correspondence acts inside
`H^2(S0)` and supplies the `E`-action; its source and target do not include
`C` or `C2`. It can act on a G3 cycle after one exists, but cannot by itself
create that external correspondence.

| Obligation | State | Evidence boundary |
|---|---|---|
| Branch divisor and field labeling from fixed `S0` | `PROVED` | Fixed `D7'` critical divisor and integral RM action |
| Algebraic curve and rank-four `F` summand | `PROVED` | Explicit cyclic cover, deck action, `Phi_14` projector |
| Required first-factor Hodge numbers | `PROVED` | Chevalley--Weil vector above |
| Complementary weight-one type via `chi` | `PROVED` | Explicit type vector; polarizable Hodge realization |
| Period Hodge isomorphism `V ~= U` | `OPEN` | Hodge numbers do not identify periods |
| Nonzero algebraic `S0`-to-carrier cycle | `OPEN` | No class in the stated Chow group constructed |
| Same-cycle algebraic equalizer nonvanishing | `OPEN` | Depends on an actual G3 cycle |

## Next minimal obligation

For this one fixed-geometry-derived candidate, the next test is a
period-level `F`-Hodge isomorphism between the primitive `H^1(C)` summand
`V` and the fixed Clifford half-spin module `U` (with the exact fixed
embedding labeling). If that fails, this candidate does not identify the
fixed carrier. If it holds, the independent G3 obligation remains an
explicit algebraic cycle from `S0` to the carrier product; the Hodge
isomorphism itself cannot be promoted to that cycle.

No large computation, Lean/CAS, Goal mutation, secondary review system retry, or external
publication was performed. secondary review system remains `FAILED_UNCONFIRMED` with the
persistent Goal's one attempt consumed. S6-MAIN, support-complex,
HODGE-0A, QUARTA, and fixed `S0` are unchanged.
