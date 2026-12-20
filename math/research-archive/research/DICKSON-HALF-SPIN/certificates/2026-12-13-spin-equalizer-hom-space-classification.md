# DICKSON-HALF-SPIN / equalizer Hodge-map classification

**Track:** `DICKSON-HALF-SPIN / CONSTRUCTION-FIRST-001`  
**Status:** under the stated half-spin and fixed-endomorphism hypotheses, every eligible Hodge map lies in one `F`-line `F^× i_spin`; this classifies Hodge maps but does not prove that the line is algebraic.  
**internal workspace:** the single local-review allowance for this persistent Goal was consumed as `FAILED_UNCONFIRMED`; not rerun.

## Hypotheses and target

Let

`E=Q(zeta_7+zeta_7^{-1})`, `F=Q(zeta_7)`, `[F:E]=2`,

and let `T=T(S0)` be the fixed rank-six `E`-Hodge structure with
`End_HS(T)=E`. Its K3-type Hodge structure has a unique real place
`sigma_0:E->R` with a `(2,0)` part; the other two real places are of type
`(1,1)`. Let `W,W'` be the rank-four `F`-pieces on curves in Theorem I.4 of
external reference #112, and let

`M = W tensor_F overline(W')`

denote the specified equalizer. Assume the Hodge isomorphism
`gamma: overline(W')->W tensor_F chi` and the half-spin representation
identification. Put

`B = (1 tensor gamma)^(-1)(wedge^2_F W tensor_F chi) subset M`.

Thus, as an `F`-Hodge structure, `B` has rank six and is identified with
`T tensor_E F`. The complementary symmetric-square summand is denoted
`B_sym`.

An **eligible map** here means a nonzero Hodge morphism `i:T->M` with
`E`-stable image, as in Theorem I.4(b). This note does not assume `i` is
algebraic.

## First, every eligible map lands in the wedge-square summand

Project `i` to `B_sym`. At the distinguished real place, the half-spin
representation is the four-dimensional standard representation `rho` of
`Spin(2,4) ~= SU(2,2)`. Its symmetric square is an irreducible
ten-dimensional representation and contains no six-dimensional vector
representation. Therefore the projection of `i` to `B_sym` is zero at
`sigma_0`. Galois conjugation permutes the three real embeddings of the
cyclic cubic field `E`; the same vanishing holds at all embeddings and hence
the projection vanishes as a rational Hodge morphism. So `i(T) subset B`.

This is the rank-six case of the representation argument in external reference #112,
Theorem I.4, proof Step 1. It is a representation-theoretic statement, not
an algebraicity assertion.

## The induced action of `E` is the fixed one

Because `i` is injective and its image is `E`-stable, every `e in E` induces
an endomorphism

`alpha_i(e) = i^(-1) (e|_{i(T)}) i in End_HS(T)=E`.

The map `alpha_i:E->E` is a unital field embedding, hence an automorphism.
The `F`-Hodge structure `B ~= T tensor_E F` has its unique `(2,0)` place at
the same `sigma_0` as `T`. Compatibility of `i` with the Hodge decomposition
forces `sigma_0 o alpha_i = sigma_0`; since an embedding is injective,
`alpha_i=id_E`. (Equivalently, the only automorphism of the cyclic cubic
field fixing its distinguished real place is the identity.) Hence every
eligible `i` is `E`-linear.

## Compute the Hom space

As `E`-Hodge structures,

`B ~= T tensor_E F ~= T direct_sum T`,

using any `E`-basis of `F`; the splitting is Hodge because multiplication
by `F` acts by Hodge endomorphisms. Therefore

`Hom_HS,E(T,B) ~= End_HS,E(T) direct_sum End_HS,E(T) ~= E^2`.

Equivalently this Hom space is one-dimensional over `F`. Fix any nonzero
eligible map `i_spin:T->B`. Multiplication on the target defines an
injective `E`-linear map

`F -> Hom_HS,E(T,B)`, `lambda |-> lambda i_spin`;

it is injective because every nonzero `lambda in F` acts invertibly on `B`.
Both sides have `E`-dimension two, so it is surjective. Thus every eligible
Hodge map is exactly

`i = lambda i_spin` for a unique `lambda in F^×`.

There is no eligible map outside this `F^×`-orbit under the hypotheses
above. The conclusion depends on the half-spin identification, the
fixed `End_HS(T)=E`, and `E`-stability of the image; it is not a statement
about arbitrary Hodge maps into an arbitrary curve product.

## Algebraicity is constant along the `F^×`-orbit

The `F`-action on `W,W'` is assumed to be induced by algebraic
correspondences. Hence each `lambda in F^×` and `lambda^(-1)` acts
algebraically on the equalizer. Consequently

`lambda i_spin is algebraic iff i_spin is algebraic`.

The classification therefore reduces the algebraicity question to one
representative. It does not establish that representative's algebraicity,
construct a cycle in `CH^2(S0 x C x C')_Q`, or prove a nonzero half-spin
projection. Those remain the actual G3 obligation.

## Source and status

external reference #112 v1, Theorem I.4(b), proof Steps 0–1 and §I.8; it explicitly
separates the algebraic correspondence hypothesis from the Hodge
representation calculation: [非公開の参照先は省略]

**Goal:** `ACTIVE / OPEN`. The fixed surface and other research lanes are
unchanged. No heavy computation or Lean/CAS was used. internal workspace remains
`FAILED_UNCONFIRMED` and was not rerun.
