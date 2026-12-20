# DICKSON-HALF-SPIN / triple Abel transfer and Prym projection

Status: over the explicit smooth open family from the preceding relative-Prym
construction, the triple Abel-sum map is dominant and generically finite. Its
degree-normalized transfer is an algebraic correspondence and is a left
inverse to `j^*` on the Prym `H^1` local system. The reconstructed
`Gamma_alt` lands in that Prym local system. Consequently
`j^* L Gamma_alt = Gamma_alt` on the relative `H^1` component. This does not
prove the remaining `Psi Gamma_alt=id_T` identity or the external cycle.

## Triple Abel sum is generically finite

Retain the smooth family `k_X:C_X->C'_X` and abelian scheme
`P=ker(Nm_k)^0` over the nonempty open `U` of the `X`-line. The map
`j_X:C_X->P_X` is induced by the surjective homomorphism
`e_X=7I-k_X^*Nm_k` on `Jac(C_X)`, so its image generates `P_X`.

Let

`sigma_X:C_X^3 -> P_X`,
`(p1,p2,p3) |-> j_X(p1)+j_X(p2)+j_X(p3)`.

The tangent directions of `j_X(C_X)` span `Lie(P_X)`: otherwise the
differential of the Abel-induced homomorphism `Jac(C_X)->P_X` would have
proper image, contradicting its surjectivity in characteristic zero. Choose
three points whose tangent directions are independent. The differential of
`sigma_X` is surjective at that triple, so `sigma_X` is dominant. Both spaces
have dimension three, hence `sigma_X` is generically finite. After shrinking
`U` if needed, write its positive generic degree as `d_sigma`. The relative
map `sigma:C_U^3->P` is then dominant and generically finite between
four-dimensional varieties.

## Algebraic transfer and its Prym identity

Let `pr_i:C_U^3->C_U` be the projections and let
`sigma:C_U^3->P` be the relative sum map. The map
`(pr_1,sigma):C_U^3->C_U x_U P` is generically finite onto its image, since
`sigma` is generically finite. Its image closure in `S_tw x Pbar` has
dimension four and codimension two. It defines the algebraic correspondence
whose cohomological action is

`L=(3/d_sigma) sigma_* pr_1^* : H^2(S_tw)->H^2(Pbar)`.

On a smooth fiber, set `T_1= sigma_* pr_1^*:H^1(C_X)->H^1(P_X)`. Since
addition on an abelian variety pulls invariant one-forms back by summing the
three factors,

`sigma_X^* = sum_i pr_i^* j_X^*` on `H^1(P_X)`.

Push forward and use `sigma_{X*}sigma_X^*=d_sigma I` (projection formula).
Permuting the three factors commutes with `sigma_X`, so all three maps
`sigma_{X*}pr_i^*` equal `T_1`. Therefore

`3 T_1 j_X^* = d_sigma I_{H^1(P_X)}`,

and hence `L_X j_X^*=I` on `H^1(P_X)`. In particular `j_X^*L_X` is the
identity on the image of `j_X^*`, which is the Prym subspace of `H^1(C_X)`.

## The antisymmetric map lands in the Prym

On the common-cover curve over `X`, the maps `p,q` and the order-seven action
`r(V,H)=(zeta_7 V,H)` are as in the reconstructed-correspondence report. The
composition `k_X q_X` has coordinates

`u=V^7+V^-7`, `W=(V^7-V^-7)H`,

because `U7(t)(V-V^-1)=V^7-V^-7`. It is invariant under `r`. Thus for
`A=r^*-r^{-1*}` the trace through this quotient is zero:

`(k_X)_*(q_X)_* A p_X^* = (k_X q_X)_* A p_X^* = 0`.

The image of `Gamma_alt` is therefore in `ker(Nm_k)` on fiber `H^1`, and
specifically in its connected Prym subspace over `Q`. Combining with the
previous identity gives

`j_X^* L_X (Gamma_alt)_X = (Gamma_alt)_X`

on the relative `H^1` component over `U`. The same equality holds on the
corresponding relative Leray component of `H^2` for the surface families.
This is the typed interface needed before evaluating the proposed reverse
operator `Psi`.

## Remaining internal identity

The README's proposed
`Psi=(2I+C-C^2)^2 Gamma_alt^dagger/28` still requires an exact calculation of
`Psi Gamma_alt` on `T(S0)`, including the conventions for graph adjoints, the
operator `C`, and its minimal polynomial on the selected fixed-model
transcendental structure. The fiberwise transfer identity above does not
establish that calculation. Consequently `R I=id_T` remains `OPEN`.

External `Pbar x B` cycle construction and nonzero half-spin projection also
remain `OPEN`. No other research lane or Goal was changed. No heavy
computation or Lean run was performed; internal workspace review remains consumed and was
not rerun.
