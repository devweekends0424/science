# DICKSON-HALF-SPIN / G3 Prym-cycle Kunneth type gate

**Status:** the degree-preserving Kunneth block required of a proposed
`CH^4(Pbar x B)` cycle is identified exactly. Any producer statement that
specifies only an `H^2(Pbar) x H^1(A+) x H^1(A-)` component is under-typed for
the requested action unless it also supplies the additional degree-four
Prym factor. This is a type gate, not a construction or nonvanishing proof.

## Typed setup

Let `Pbar` be the reconstructed smooth projective fourfold and
`B=A+ x A-` the fixed product of half-spin carriers. The requested cycle has

`Lambda in CH^4(Pbar x B)_Q`,

so its cohomology class has total degree eight. Use the correspondence action

`Lambda_*(alpha) = pr_B*(pr_Pbar^* alpha cup cl(Lambda))`.

For `alpha in H^2(Pbar)`, integration over the fourfold requires degree eight
on the `Pbar` factor. Thus the only Kunneth block that contributes to the
degree-two output is

`cl(Lambda)_(6,2) in H^6(Pbar,Q) x H^2(B,Q)`.

If the desired output is the mixed block
`H^1(A+,Q) x H^1(A-,Q) subset H^2(B,Q)`, the relevant piece is the projection
of this `(6,2)` block to that mixed summand and then to the exact equalizer.
For `omega in H^{2,0}(S0)` and the internal map `I`, the scalar/output is
therefore determined by the contraction

`(I omega, cl(Lambda)_(6,2)^(mixed,equalizer))_Pbar`.

In particular, a class in
`H^2(Pbar) x H^1(A+) x H^1(A-)` has total degree four and cannot by itself be
the required component of a codimension-four cycle. A construction based on
such a class must specify how it is multiplied or otherwise paired with an
additional degree-four Prym class, and must check that the resulting
`H^6(Pbar) x H^2(B)` component has the required Hodge type and nonzero
equalizer projection.

## Check against the recorded Poincare template

For an actual morphism `phi:Pbar -> B^vee`, let `M` be the pulled-back
Poincare bundle and `h in CH^1(Pbar)_Q`. The proposed formula

`Lambda_(phi,h) = (1/2) pr_Pbar^*(h^2) cup c1(M)^2`

has codimension four: `h^2` contributes codimension two on `Pbar`, and
`c1(M)^2` contributes total codimension two. Its mixed `B`-degree-two term
does lie in the required `(6,2)` Kunneth block, because the mixed part of
`c1(M)^2` has Prym degree two and the factor `h^2` adds Prym degree four.
The exact scalar remains

`integral_Pbar I(omega) cup h^2 cup (eta+ eta-)`,

followed by the specified equalizer projection. Thus the formula passes this
degree/type gate, while the existing independent failures remain: the
natural reconstructed Prym has no nonconstant morphism to the conditionally
simple twelve-dimensional carriers, and no value of the required scalar has
been exhibited. The gate does not revive that Poincare candidate.

## Lane D correction and scope

A moduli or universal-sheaf proposal must identify a codimension-four
algebraic class (or an explicit product/pushforward yielding one) and exhibit
its `H^6(Pbar) x H^2(B)` Kunneth component. Naming a Chern-character component
in `H^2(Pbar) x H^1(A+) x H^1(A-)` alone does not meet that interface. This
refines the construction interface in
`2026-12-12-dickson-half-spin-lane-d-evidence-check.md`; it does not rule out
moduli constructions that supply the missing Prym degree.

For the original fixed-surface target, composition with the algebraic G2
maps preserves codimension two between `S0` and `B`. The Kunneth type above
is specifically the intermediate `Pbar x B` interface and must not be
confused with the fixed-surface correspondence type.

## Status

- Required `Pbar x B` input type: `H^6(Pbar) x H^2(B)`, projected to the
  mixed `H^1(A+) x H^1(A-)` equalizer block.
- Poincare formula codimension/type: `PASS` conditionally on the specified
  morphism and line bundle; this says nothing about its nonzero action.
- Fixed `S0` external cycle and nonzero half-spin projection: `OPEN`.
- No formal Hodge class has been treated as an algebraic cycle. No Chow
  identity is inferred from G2. No withdrawn OpenAI theorem is used.
- internal workspace review remains consumed as `FAILED_UNCONFIRMED` for this persistent
  Goal; no retry, Lean, CAS, or heavy computation was performed.

## Provenance

This is a typed-interface correction to the Poincare template and Lane D
evidence records. It leaves those historical artifacts unchanged. The
dimension and codimension convention is checked directly from the
correspondence action formula above.
