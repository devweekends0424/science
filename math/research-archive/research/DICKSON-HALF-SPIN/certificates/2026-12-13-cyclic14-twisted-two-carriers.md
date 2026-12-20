# Cyclic-14 two-carrier signature for the cubic Dickson half-spin target

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `TWO_CARRIERS_AND_EQUALIZER_PROJECTORS_CONSTRUCTED / EXPLICIT_GAMMA_AND_G3_OPEN`. Two explicit cyclic-14 curves realize the required rank-four `F`-Hodge-number pattern after a rank-one weight-zero twist. Their matching Hodge numbers do not prove an isomorphism of the actual Hodge structures. An abstract second carrier can be defined to force that Hodge isomorphism, but neither version supplies the required algebraic correspondence from the fixed `S0`.

## Fixed fields and the plus carrier

Put `F=Q(zeta_7)` and `E=Q(zeta_7+zeta_7^{-1})`. Let `C+` be the smooth projective normalization of

`y_+^14 = (x-a_1)(x-a_2)(x-a_3)(x-a_4)(x-a_5)^5(x-a_6)^5`,

with distinct branch points. Its exponent vector is `e+=(1,1,1,1,5,5)`. All exponents are units modulo 14 and sum to 14, so infinity is unbranched and the six finite points are fully ramified. Riemann--Hurwitz gives `g(C+)=26`.

Let `sigma+` be the order-14 deck automorphism and `W+=e_14 H^1(C+,Q)`, where `e_14` is the rational `Phi_14` group-algebra idempotent. The action `zeta_7 -> sigma+^2` makes `W+` an algebraic `F`-module of rank four. Chevalley--Weil gives

| `j` | 1 | 3 | 5 | 9 | 11 | 13 |
|---|---:|---:|---:|---:|---:|---:|
| `h^{1,0}(W+_j)` | 0 | 0 | 2 | 2 | 4 | 4 |

## A second explicit cyclic-14 signature

Use the same six branch points to define `C-` by

`y_-^14 = (x-a_1)^13(x-a_2)^13(x-a_3)^13(x-a_4)^9(x-a_5)^3(x-a_6)^5`.

Its exponent vector `e-=(13,13,13,9,3,5)` consists of units modulo 14 and has sum 56. Thus infinity is unbranched, the six finite branch points are fully ramified, and again `g(C-)=26`. The primitive projector gives an algebraic `F`-module `W-=e_14 H^1(C-,Q)` of rank four. The residue sums in the same Chevalley--Weil formula are respectively `56,56,42,42,28,28`, so

| `j` | 1 | 3 | 5 | 9 | 11 | 13 |
|---|---:|---:|---:|---:|---:|---:|
| `h^{1,0}(W-_j)` | 3 | 3 | 2 | 2 | 1 | 1 |

## Rank-one twist and the exact signature comparison

Define a rank-one `F`-Hodge structure `chi` of weight zero by its types

`chi_j=(p_j,-p_j)`, with `(p_1,p_3,p_5,p_9,p_11,p_13)=(1,1,0,0,-1,-1)`.

The conjugation condition `p_{-j}=-p_j` holds, so these data are compatible with an `F`-Hodge structure; a polarization can be chosen by selecting its real-place signs. Tensoring shifts the `h^{1,0}` dimensions of `W+` to

`h^{1,0}(W+ tensor_F chi)=(1,1,2,2,3,3)`.

For the conjugate `F`-action, the embedding `j` on `overline(W-)` reads the `-j` component of `W-`. Thus

`h^{1,0}(overline(W-)_j)=(h^-_{13},h^-_{11},h^-_9,h^-_5,h^-_3,h^-_1)=(1,1,2,2,3,3)`.

This proves equality of the Hodge-number signatures required for a candidate `gamma: overline(W-) -> W+ tensor_F chi`. It does **not** prove `gamma` exists: equality of Hodge numbers does not identify the period subspaces or yield an isomorphism of the two particular Hodge structures. In particular, the common branch-point choice alone is not a period-matching proof.

An abstract alternative is to define the polarizable weight-one `F`-Hodge structure `W-_abs:=overline(W+ tensor_F chi)`; then the desired `gamma` exists by definition. The Riemann construction realizes `W-_abs` as `H^1(A-,Q)` for a polarized abelian variety, and a smooth complete-intersection curve in `A-` realizes it as an algebraic projector summand of a curve's `H^1`. This is an existence construction, not an explicit equation for `C-`, and it does not create a map from `T(S0)`.

## Algebraic projectors versus the missing cycle

For both explicit curves, `e_14` and every `F`-action operator are rational combinations of deck-automorphism graphs. Therefore the two rank-four summands and their actions are algebraic. The separability idempotent of `F tensor_Q F` also gives an algebraic projector onto the rational `F`-equalizer in `H^1(C+) tensor_Q H^1(C-)`, inside the relevant `H^2(C+ x C-)` Kunneth block.

The finer half-spin subspace

`(1 tensor gamma)^(-1)(wedge^2_F W+ tensor_F chi)`

has not been shown to be algebraically projectable on `C+ x C-`: the signature calculation does not make `gamma` algebraic, and the equalizer projector alone does not identify the wedge summand. This is **not** an additional prerequisite once a suitable cycle is found. external reference #112, Theorem I.4, Step 1 proves by representation theory that any nonzero algebraic map `i:T(S0)->W+ tensor_F overline(W-)` with `E`-stable image lands in the gamma-defined wedge summand. Thus the cycle itself need only give that eligible map; an algebraic projector onto the wedge summand need not be inserted. Theorem I.4(b) requires `i` to come from an algebraic correspondence, while hypothesis (c) requires `gamma` only as a Hodge isomorphism.

No cycle

`Gamma in CH^2(S0 x C+ x C-)_Q`

with nonzero compatible half-spin projection is constructed. The abstract carrier construction only fixes the target Hodge structure; producing that cycle is the unresolved algebraicity problem itself.

## Status and next obligation

- Explicit cyclic-14 `C+`, `C-`, genus 26 and rank-four algebraic `F`-projectors: `PROVED`.
- Weight-zero `chi` with required compact-place shifts: `PROVED AS A POLARIZABLE F-HODGE STRUCTURE`.
- Signature equality `overline(W-)_j` and `(W+ tensor chi)_j`: `PROVED`.
- Hodge isomorphism `gamma` for these two explicit curves: `OPEN`.
- Algebraic `F`-equalizer projector: `PROVED`.
- Algebraic projector onto the gamma-defined wedge summand: `OPEN`, but not needed if an eligible algebraic `i` is constructed.
- Fixed `S0` binding and a nonzero cycle in `CH^2(S0 x C+ x C-)_Q`: `OPEN`.

The next exact test for the explicit pair is a period-level construction of `gamma` (or a proof it cannot exist for this pair). Regardless of that result, G3 still requires an actual algebraic correspondence from fixed `S0` with nonzero projection. No general impossibility is claimed.

## Provenance

- Cyclic cover eigenspace formula, external reference #112 v1, Theorem II.1; its Part II cyclic-cover lists concern quartic cyclotomic fields, so the displayed degree-14/cubic-`E` pair is a separate direct Chevalley--Weil calculation, not an application of that list: [非公開の参照先は省略]
- Theorem I.4(b)-(c) of the same preprint separates the algebraic map hypothesis from the Hodge-only isomorphism `gamma`.
- Every residue sum above is displayed explicitly; no broad exponent search, CAS, Lean run, or withdrawn OpenAI result is used. internal workspace remains `FAILED_UNCONFIRMED` and its review allowance for the persistent Goal was already consumed. Fixed `S0`, S6 research, support-complex, Hodge-S2, a separate project, and the active Goal are unchanged.
