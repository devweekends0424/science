# DICKSON-HALF-SPIN / pg-zero factorization kills the transcendental source

Status: proved obstruction for the full graph-composition correspondence factoring through a smooth projective surface B with p_g(B)=0. It does not exclude arbitrary cycles or selected components not equal to that composition.

## Setup

Let S be the fixed smooth projective K3 surface S0, let B be any smooth projective surface with p_g(B)=0, and let Y=C_+×C_- for the fixed smooth projective curves. Suppose dominant generically finite morphisms
\[
f:S\to B,\qquad h:Y\to B
\]
are given. No product assumption on h is needed for the transcendental-source vanishing. Define the correspondence by graph composition
\[
\Gamma={}^{t}\Gamma_h\circ\Gamma_f\in CH^2(S\times Y)_{\mathbb Q}.
\]
Its action is
\[
\Gamma_*=h^*\circ f_*:H^2(S,\mathbb Q)\to H^2(Y,\mathbb Q).
\]

If f is initially rational, resolve its graph and replace S by a smooth projective resolution. The pullback of T(S) identifies with the transcendental summand of the resolution; exceptional classes are algebraic.

## Proposition: the whole transcendental source is killed

Assume T(S) is the simple transcendental Hodge structure of the projective K3 surface. Then
\[
f_*|_{T(S)}=0,
\qquad
\Gamma_*|_{T(S)}=0.
\]
Consequently the projected map from T(S) to any half-spin mixed summand of H²(Y) is zero.

## Proof

The proper generically finite map f induces a rational Hodge morphism
\[
f_*:T(S)\to H^2(B,\mathbb Q).
\]
Since p_g(B)=0, H^{2,0}(B)=0, so f_* kills H^{2,0}(S). Its kernel on T(S) is a rational Hodge substructure containing the nonzero H^{2,0}(S) line. Simplicity of T(S) forces this kernel to be all of T(S). Therefore f_*|_{T(S)}=0, and composing with h^* gives Γ_*|_T=0.

For completeness, simplicity here follows from the K3 Hodge structure: a proper nonzero rational Hodge substructure of T either has no H^{2,0}, hence consists of rational (1,1)-classes and lies in NS(S)_Q by Lefschetz (1,1), or contains H^{2,0}, in which case its nonzero orthogonal complement in T has no H^{2,0} and is algebraic. Both contradict T(S)∩NS(S)_Q=0.

## Product-map strengthening

In the special case B=P¹×P¹, if h=h_+×h_- is the product of finite maps C_+→P¹ and C_-→P¹, then h^*H²(B) is spanned by
\[
h_+^*[\mathrm{pt}]\boxtimes 1,
\qquad
1\boxtimes h_-^*[\mathrm{pt}],
\]
so the full image of Γ_* has no component in H¹(C_+,Q)⊗H¹(C_-,Q), even on algebraic inputs. The conclusion on T(S) above is stronger for the desired source and does not require h to be a product map.

## Scope and construction consequence

This rules out using the graph-composition/base-change correspondence through P¹×P¹ as the required nonzero half-spin map. It is independent of deck groups, Galois averages, or branch behavior. The proof applies to every smooth projective surface B with p_g(B)=0, whether or not B is rational. Thus any successful factorization through a smooth projective surface requires p_g(B)>0.

The vanishing concerns the full composed graph correspondence. It does not show that every irreducible component of a reducible fiber product separately acts by zero, nor that every cycle in CH²(S×Y) factors through B. A successful construction must supply a cycle whose relevant correspondence does not reduce to this graph composition through a rational surface, or separately isolate a component and prove its projected action nonzero.

internal workspace review remains FAILED_UNCONFIRMED; the persistent-task allowance was already consumed and was not retried.
