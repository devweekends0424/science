# S6 Lean batch: support and transfer identities at paper scope

Paper-only memo for abstract skipped items in the saved S6 batch. No checker,
AutoFA, Lean, CAS, or scan was run; no ledger or source was edited. The claims
below do not assert that a particular S6 boundary satisfies the hypotheses.

## B1-042 — restriction injectivity after removing a smooth divisor

Let `M` be a manifold, `D⊂M` a closed smooth submanifold of real codimension
2, `U=M\\D`, and `L` a local system on `M`. The Thom isomorphism identifies
cohomology with support in `D` by
`H_D^i(M,L)≅H^{i-2}(D,L|_D⊗or(ν_D))`. In degree 1 this is
`H^{-1}(D,...) = 0`. The localization exact sequence contains
`H_D^1(M,L)→H^1(M,L)→H^1(U,L)`, so the restriction map is injective.

Status: `EXACT_PROVED` on paper using the stated Thom/localization hypotheses;
not Lean-verified. The argument depends on the actual closed support being a
smooth real-codimension-two submanifold.

## B1-044 — disjoint smooth supports split

Let `D_1,…,D_n` be finitely many pairwise disjoint closed smooth submanifolds
of `M`. Choose pairwise disjoint tubular neighborhoods. Excision identifies
the cohomology with support in each `D_i` with the corresponding neighborhood
pair, and the disjoint union of these pairs is their finite disjoint union.
The cochain complex is therefore the finite direct sum, yielding
`H^*_{{∪D_i}}(M,L)≅⊕_i H^*_{D_i}(M,L)`.

Status: `EXACT_PROVED` on paper for finite pairwise disjoint closed smooth
supports; not Lean-verified. It does not apply to intersecting divisors.

## B1-049 — Mayer–Vietoris for cohomology with support

For closed supports `A,B⊂M` and a sheaf of coefficients `L`, the support
functors give the Mayer–Vietoris long exact sequence

`…→H^n_{A∩B}(M,L)→H^n_A(M,L)⊕H^n_B(M,L)`
` →H^n_{A∪B}(M,L)→H^{n+1}_{A∩B}(M,L)→…`.

Thus the overlap contributes an explicit neighboring term; one cannot replace
the support in a union by a direct sum when the intersection term is nonzero.

Status: `EXACT_PROVED` on paper at the sheaf-cohomology-with-support scope;
not Lean-verified.

## B2-004 — removing a deeper complex stratum preserves `H^0` of a local system

Let `Y` be a connected complex manifold and `Z⊂Y` a proper closed complex
analytic subset of positive complex codimension. General position for paths
and loops relative to the finite smooth-stratum decomposition of `Z` makes
`Y\\Z` path connected and makes `π_1(Y\\Z)→π_1(Y)` surjective: a loop has
real dimension one, while each stratum of `Z` has real codimension at least
two, so the loop can be perturbed off every stratum. For a local system `L`
on `Y`, a global section is a vector in one fiber fixed by the monodromy
image. Surjectivity makes the monodromy images on `Y\\Z` and `Y` equal, so
restriction induces `H^0(Y,L)≅H^0(Y\\Z,L)`.

Status: `EXACT_PROVED` on paper under the connected-manifold and analytic
positive-codimension hypotheses; not Lean-verified. It does not apply if the
removed set contains a component of `Y` or if the inclusion is not the stated
complement.

## B2-076 — Gysin degree and Tate-twist composition

For composable proper smooth closed embeddings `D --i→ X --j→ Y` of complex
codimensions `c` and `d`, the Gysin maps have types

`i_*:H^k(D,Q)(-c)→H^{k+2c}(X,Q)`,
`j_*:H^ℓ(X,Q)(-d)→H^{ℓ+2d}(Y,Q)`.

The composite map, with twists displayed so the types compose, is

`H^k(D,Q)(-(c+d)) --i_*⊗id_{Q(-d)}→ H^{k+2c}(X,Q)(-d)`
` →^{j_*} H^{k+2(c+d)}(Y,Q)`.

It equals the Gysin map for `j∘i`. The shift follows from the Thom-class
degree of each normal bundle; the Thom classes multiply under the normal
bundle exact sequence, giving functorial composition. Any use must still bind
these types to the actual embeddings, coefficient convention, and twists.

Status: `EXACT_PROVED` on paper for the stated smooth embeddings and standard
Gysin convention; not Lean-verified.

## Remaining interface

These results are abstract mathematical closures only. The saved batch rows
remain `未着手`, and these arguments do not close downstream geometric claims
until the named supports, local systems, maps, and normal bundles are
identified with the intended objects. In particular, no S6 fixed-product
cycle or nonzero `W` projection has been constructed here.
