# DICKSON-HALF-SPIN / exact holomorphic-trace detector for a producer surface

Status: exact nonvanishing criterion for any proposed dominant surface D. It does not construct D.

## Setup

Let S=S0 be the fixed projective K3 surface, let Y=C_+×C_-, and suppose a smooth projective surface D has dominant generically finite morphisms
\[
p:D\to S,\qquad g=(f_+,f_-):D\to Y.
\]
Let \omega\in H^0(S,K_S) be a nonzero holomorphic 2-form. Let \Pi_{spin} denote the fixed algebraic half-spin mixed projector on H²(Y,Q), restricted to H^{2,0}(Y).

## Proposition: the action is the trace of a canonical form

The correspondence \Gamma_D=(p,g)_*[D]\in CH^2(S×Y)_Q acts on the holomorphic 2-form by
\[
(\Gamma_D)_*\omega=g_*p^*\omega
=\operatorname{Tr}_g(p^*\omega)\in H^0(Y,K_Y).
\]
Consequently its projected action is nonzero exactly when
\[
\Pi_{spin}\operatorname{Tr}_g(p^*\omega)\ne0.
\]
Equivalently, by the Serre/Poincare pairing on H²(Y), this holds exactly when there exists a dual half-spin test class \eta in the complementary H^{0,2} summand for which
\[
\int_D p^*\omega\smile g^*\eta
=\int_Y \operatorname{Tr}_g(p^*\omega)\smile\eta
\ne0.
\]
The fixed Hodge structure T(S) is simple, so a nonzero projected Hodge map is detected already on its one-dimensional H^{2,0} line. Thus this criterion is both necessary and sufficient for nonzero projected cohomological action of this component.

## Proof

A generically finite proper morphism between smooth projective surfaces has a cohomological pushforward preserving Hodge bidegree in degree two. On top holomorphic forms this is the trace map for the finite extension of function fields; it extends holomorphically across the branch locus. Therefore the action of the correspondence (p,g)_*[D] on \omega is exactly g_*p^*\omega. The projection formula gives the displayed integral identity. Applying the fixed projector \Pi_{spin} proves the equivalence. Simplicity of T(S) implies that a nonzero Hodge morphism out of T(S) has zero kernel; since H^{2,0}(S) is a nonzero subspace, the map is nonzero iff it is nonzero on \omega.

## Immediate cancellation test

If g is Galois with deck group G, then
\[
\operatorname{Tr}_g(p^*\omega)=\sum_{\sigma\in G}\sigma^*p^*\omega.
\]
If p^*\omega lies in a nontrivial character space of G, this trace is zero, so that full Galois correspondence has zero half-spin projection. This recovers the deck-trace obstruction for the product-base-change candidate. For a reducible base change, the criterion applies to the selected irreducible component using its own induced finite map; vanishing of the sum over components alone does not decide each component.

## Concrete finite matrix test

Choose bases \{\xi_i\} of H^{1,0}(C_+) and \{\upsilon_j\} of H^{1,0}(C_-). Expand
\[
\operatorname{Tr}_g(p^*\omega)=\sum_{i,j}c_{ij}(\xi_i\boxtimes\upsilon_j)
\]
in H^{2,0}(Y)=H^{1,0}(C_+)\otimes H^{1,0}(C_-). The exact test is whether the fixed projector \Pi_{spin} sends this tensor to a nonzero vector. For dual classes \eta_{ij} in H^{0,2}(Y), the coefficients are
\[
c_{ij}=\int_D p^*\omega\smile g^*\eta_{ij}.
\]
Thus the required nonvanishing reduces to the corresponding fixed projected block of this finite pairing matrix; any one projected coordinate proved nonzero suffices.

## Scope and next obligation

This turns the final verification for a proposed D into an exact trace/pairing computation. It does not supply a surface with the required maps, does not guarantee the trace is nonzero, and does not infer algebraicity from a Hodge morphism. The carrier-dependent bounds q(D)≥24 and p_g(D)≥144 remain necessary when the rank-24 half-spin subspaces lie in the fixed curves.

internal workspace review remains FAILED_UNCONFIRMED; the persistent-task allowance was already consumed and was not retried.
