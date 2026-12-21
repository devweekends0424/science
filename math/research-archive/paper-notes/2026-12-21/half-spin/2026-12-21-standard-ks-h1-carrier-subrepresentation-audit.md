# Standard Kuga--Satake H1 does not contain the period carrier as a subrepresentation

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Status:** `STANDARD_KS_H1_FACTOR_SHORTCUT_EXCLUDED_CONDITIONALLY / G3_OPEN`\
**Fixed target:** unchanged `S0`.\
**Test pair:** none.

## Exact conditional question

Can either period-derived carrier `W_i=H^1(A_i,Q)` be extracted as a Hodge
substructure or isogeny factor of the standard Kuga--Satake `H^1` built
from the rational rank-18 quadratic space `T(S0)_Q`?

For this audit assume the fixed Hodge group is the full
`Res_(E/Q) SO(T,q_E)`, with `E` the real cubic field. This is stronger than
the fixed rank and algebraic `E`-action alone; the report does not claim it
has been unconditionally established for this special fiber.

## Representation calculation

After extension to an algebraic closure, the group is a product
`Spin_6^(0) x Spin_6^(1) x Spin_6^(2)`, acting on the three six-dimensional
real-place summands of `T_E`. Each `Spin_6` has two four-dimensional
half-spin representations `S_j^+` and `S_j^-`.

The standard half-spin representation of `Spin_18` has dimension
`2^8=256`. Under the block inclusion `Spin_6^3 -> Spin_18`, its restriction
is the direct sum of the four tensor products

```text
S_0^(eps_0) tensor S_1^(eps_1) tensor S_2^(eps_2),
eps_j in {+,-}, with eps_0 eps_1 eps_2 fixed by the chosen parity.
```

Each constituent has dimension `4^3=64` and is nontrivial on all three
simple factors. The full standard Kuga--Satake `H^1`, the even Clifford
algebra of the 18-dimensional rational space, is a direct sum of 256 copies
of each chiral `Spin_18` half-spin module after scalar extension. The other
chirality has the opposite parity condition and also restricts to four
64-dimensional three-factor tensor modules. Its rational dimension is
`2^17=131072`, but that dimension count is not used as an obstruction.

In contrast, the period-derived rank-four `F` module `W_i` has, after
splitting `F` and `E`, six four-dimensional constituents. Each constituent
is a half-spin representation of exactly one `Spin_6^(j)` and is trivial
on the other two factors. This follows from the fixed `F`-center splitting
of the even Clifford algebra and the embedding-wise definition of `W_i`.
No irreducible constituent of `W_i` is isomorphic to one of the 64-dimensional
three-factor constituents in standard Kuga--Satake `H^1`.

Finite-dimensional representations of this reductive group are semisimple.
Therefore

```text
Hom_Hodge(W_i, H^1(KS(T_Q))) = 0
```

under the stated full-Hodge-group hypothesis. In particular, the period
carrier cannot be obtained by taking an isogeny factor or a Hodge summand
of the standard Kuga--Satake abelian variety.

By duality the reverse Hodge Hom also vanishes. Full faithfulness for
weight-one Hodge structures of abelian varieties then shows that there is
no nonzero homomorphism in the isogeny category between either `A_i` and
the standard Kuga--Satake abelian variety. Consequently a proposed
factorwise graph-correspondence transfer through that abelian variety
cannot connect the fixed carriers. This still leaves correspondences on
products such as `KS x KS` that do not factor through a homomorphism of
individual abelian varieties.

## Scope boundary

This excludes only the proposed **H1 factor extraction** shortcut. It does
not rule out a Hodge or algebraic correspondence involving
`H^1(KS) tensor H^1(KS)`, where a vector representation can occur in a
tensor product, and it does not obstruct a direct cycle on
`S0 x A1 x A2`. The standard Kuga--Satake correspondence is a Hodge class;
the standard source distinguishes absolute-Hodge status from algebraicity
and does not supply the required algebraic cycle. Thus G3 remains open.

The earlier rank-divisibility argument based on `131072` and `24` is not
used: a direct summand's dimension need not divide the ambient dimension.
The present conditional argument uses irreducible constituents instead.

## State and next obligation

| Item | State |
|---|---|
| Full `Res_E SO_6` Hodge group for this exact special fiber | `CONDITIONAL / not independently certified here` |
| Standard KS `H1` representation restriction | `PROVED under that group hypothesis` |
| `W_i` as a sub-Hodge structure of standard KS `H1` | `EXCLUDED under that hypothesis` |
| Tensor-level KS route to `W1 tensor_F W2` | `OPEN` |
| Actual fixed-target G3 cycle and nonzero mixed action | `OPEN` |

The next positive obligation remains to construct an actual cycle on
`S0 x A1 x A2` whose projected mixed action is nonzero. A tensor-level KS
route would need its own algebraic correspondence and exact algebraic
projectors; the Hodge representation comparison alone provides neither.

## Provenance and controls

- Fixed period carriers and their embedding-wise modules:
  `[internal reference omitted]`.
- Conditional end-field/Hodge-group context:
  `[internal reference omitted]`.
- Charles--Schnell, *Notes on Absolute Hodge Classes*, §4, especially the
  distinction between the standard Kuga--Satake Hodge class and an algebraic
  cycle: https://www.math.ens.psl.eu/~charles/AH.pdf.
- No withdrawn OpenAI paper or theorem is used. No computation, Lean/CAS,
  Goal mutation, external publication, or secondary review system retry was performed. The
  live Goal remains `active`; its secondary review system attempt is already consumed as
  `FAILED_UNCONFIRMED`. S6-MAIN, support-complex, HODGE-0A, QUARTA, and fixed
  `S0` are unchanged.
