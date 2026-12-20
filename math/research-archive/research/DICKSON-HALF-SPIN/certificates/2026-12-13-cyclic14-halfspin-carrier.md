# A cyclic-14 curve carrier with the cubic Dickson half-spin signature

**Status:** `CARRIER_CONSTRUCTED / FIXED_TARGET_BINDING_OPEN`. A six-branch
cyclic-14 cover with exponents `(1,1,1,1,5,5)` has an algebraic primitive
rank-four `F=Q(zeta_7)` piece with the necessary half-spin Hodge-number
pattern for `E=Q(zeta_7+zeta_7^{-1})`. This constructs a carrier candidate,
not the required correspondence from fixed `S0`.

## The curve and its cyclotomic projector

Take six distinct complex numbers `a_1,...,a_6` and the smooth projective
normalization of

`C: y^14 = (x-a_1)(x-a_2)(x-a_3)(x-a_4)(x-a_5)^5(x-a_6)^5`.

The six branch exponents are all coprime to 14 and sum to 14, so infinity is
unbranched and each finite branch point is fully ramified. Riemann--Hurwitz
gives

`2g(C)-2 = -28 + 6(14-1) = 50`, hence `g(C)=26`.

Let `sigma(x,y)=(x,zeta_14 y)`. The rational group algebra projector onto the
`Phi_14`-isotypic summand is an idempotent
`e_14 in Q[<sigma>]`, obtained by the Chinese remainder idempotent for the
factor `Phi_14` of `X^14-1`. It is algebraic because it is a rational linear
combination of graphs of powers of `sigma`. Set

`W=e_14 H^1(C,Q)`.

Since `Q(zeta_14)=Q(zeta_7)=F` and `[F:Q]=6`, the six primitive character
eigenspaces each have total complex dimension four; consequently
`dim_Q W=24` and `dim_F W=4`. The projector is self-adjoint for the curve
polarization (Rosati sends `sigma` to `sigma^{-1}` and preserves the
`Phi_14` factor), so the restricted polarization is nondegenerate and the
`F`-action is algebraic.

## Exact Hodge signature

For a primitive character indexed by a unit `j mod 14`, the
Chevalley--Weil formula gives

`h_j = (sum_i (j e_i mod 14)_{1..13})/14 - 1`.

For the six units this yields

| `j` | `1` | `3` | `5` | `9` | `11` | `13` |
|---|---:|---:|---:|---:|---:|---:|
| `h_j` | 0 | 0 | 2 | 2 | 4 | 4 |

Complex-conjugate character pairs are `{1,13}`, `{3,11}`, `{5,9}`. Their
unordered Hodge dimensions are therefore

`(0,4), (0,4), (2,2)`.

This is the required signature pattern: the distinguished real place of the
cubic `E` has the `(2,2)` half-spin piece, and the two compact real places
have pure conjugate pairs. A weight-zero rank-one twist can set the
orientations at the pure pairs. The calculation is independent of the
positions of the distinct branch points.

## Infinitesimal period map and fixed-target limitation

The ordered six-point configuration space modulo `PGL_2` has dimension three.
For the two central eigenspaces, bases of holomorphic one-forms can be taken
(up to interchanging a character with its inverse) as

`omega_{5,m}=x^m (x-a_5)(x-a_6) dx/y^5`,
`omega_{9,m}=x^m (x-a_5)^3(x-a_6)^3 dx/y^9`, `m=0,1`.

Their products satisfy

`omega_{5,m} omega_{9,m'} = x^(m+m') dx^2 / product_i(x-a_i)`.

As `m+m'` ranges over `0,1,2`, these span
`H^0(P1, Omega^2(a_1+...+a_6))`, a three-dimensional space. The standard
infinitesimal period-map formula for cyclic covers identifies this
multiplication map with the codifferential to the cotangent of the branch
configuration space. It is surjective. Therefore the period map of the
rank-four `F` piece has differential rank three at every smooth
configuration where the six branch points remain distinct. Via the local
`U(2,2)` / `SO(2,4)` half-spin isomorphism, the twisted wedge-square K3-type
period map has the same rank.

The noncompact K3-type period domain for the fixed rank-six-over-`E` object
has dimension `6-2=4` at its unique indefinite real place. This cyclic-14
family thus sweeps a three-dimensional period locus, not the full domain.
That dimension deficit does **not** prove that the specific period of
`T(S0)` is outside the locus; an explicit Hodge isomorphism at a parameter
point remains unproved. It does mean generic dimension or matching Hodge
numbers alone cannot establish the fixed-target binding.

## What this does and does not supply

- An explicit smooth curve family and an algebraic rank-four `F`-projector:
  `PROVED`.
- The required half-spin Hodge-number signature on that projector: `PROVED`.
- Infinitesimal period-map rank of this three-parameter family: `PROVED`.
- A second curve piece `W'` together with an `F`-linear Hodge isomorphism
  `overline(W') ~= W tensor_F chi` for the required rank-one twist: not
  constructed from this curve alone.
- An isomorphism between `T(S0) tensor_E F` and the corresponding
  twisted wedge-square Hodge structure at any parameter point: `OPEN`.
- An algebraic correspondence
  `Gamma in CH^2(S0 x C_+ x C_-)_Q` with nonzero compatible projection:
  `OPEN`.

In particular, the rank-four projectors and matching Hodge numbers do not
provide an algebraic map from `T(S0)`. external reference #112, Theorem I.4(b), assumes
such a nonzero **algebraic** correspondence; it cannot be used to infer one
from this carrier construction. The fixed-target Hodge matching and the
algebraicity of the resulting Hodge class remain separate obligations. No
Hodge conjecture resolution or novelty claim is made. The withdrawn OpenAI
paper is not used; S6 research, support-complex, Hodge-S2, and a separate project remain
unchanged. internal workspace remains `FAILED_UNCONFIRMED` and was not retried.

## Provenance

- The curve, Riemann--Hurwitz genus, cyclotomic projector, and signature are
  explicit derivations for this report.
- Chevalley--Weil cyclic-cover eigenspace formula; compare external reference #112,
  Theorem II.1, which uses this formula for primitive cyclic-cover pieces:
  [非公開の参照先は省略]
- A finite exact enumeration of the six residues checked the displayed
  Hodge-number table; all entries are also verified directly from the
  formula above.
