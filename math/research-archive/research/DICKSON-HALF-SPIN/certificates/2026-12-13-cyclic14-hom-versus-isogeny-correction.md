# Correction: nonzero Hodge Hom does not imply isogeny without simplicity

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `LOGICAL-EQUIVALENCE-CORRECTED / SPECIFIC-HOM-OPEN`.

The preceding cyclic-14 pair audit describes the next test as whether the
primitive Jacobian factors are isogenous, “equivalently” whether a nonzero
`F`-linear Hodge correspondence exists. That equivalence needs an additional
simplicity hypothesis which has not been established for the two displayed
primitive factors at the chosen branch points.

## Correct implication

For polarizable weight-one rational Hodge structures, a Hodge morphism
between `H^1` structures is a homomorphism of the associated abelian
varieties up to isogeny. A nonzero morphism need not be an isogeny: it can
have a proper positive-dimensional image and a nonzero kernel. Equality of
the total dimensions of source and target does not rule this out when the
objects are decomposable.

If both objects are simple in the relevant category of `F`-Hodge structures,
then any nonzero `F`-linear Hodge morphism has zero kernel and full image;
for equal `F`-dimension it is an isomorphism, hence gives an isogeny of the
associated abelian varieties. Without simplicity, only the implication

`F`-linear Hodge isomorphism  =>  isogeny

is immediate; a nonzero `F`-linear Hodge map is weaker.

The distinction is already visible in a semisimple category: for pairwise
nonisomorphic simple objects `U,V,V'`, the objects `U ⊕ V` and `U ⊕ V'`
have the same dimension when `dim(V)=dim(V')`, and admit a nonzero map
`U ⊕ V -> U ⊕ V'` via the identity on `U`, but need not be isomorphic. The
same kernel/image issue applies to polarizable `F`-Hodge structures.

## Corrected obligation

For the explicit cyclic-14 pair, the first precise question is whether

`Hom_HS,F(overline(W-), W+ tensor_F chi) != 0`.

The signature equality alone does not answer this. To replace this by an
isogeny test for the full rank-four pieces, first prove that both pieces are
simple as `F`-Hodge structures (or determine their simple decompositions and
test the relevant factors). The displayed branch-line exponent obstruction
proves neither simplicity nor vanishing of this Hom space.

No assertion is made here about the actual Hom space, any isogeny, or the
fixed-`S0` algebraic correspondence. The fixed target and active Goal remain
unchanged; internal workspace remains `FAILED_UNCONFIRMED` and was not rerun.

## Provenance

- Formal kernel/image criterion for a morphism between simple objects in a
  semisimple abelian category.
- Correction to the “Next decisive test” sentence in
  `2026-12-13-cyclic14-pair-no-cover-isomorphism.md`.
