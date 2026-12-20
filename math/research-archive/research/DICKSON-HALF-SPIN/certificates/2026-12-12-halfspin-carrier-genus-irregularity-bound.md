# DICKSON-HALF-SPIN / half-spin carrier genus and irregularity bound

Status: conditional quantitative necessary condition for G3.

## Hypothesis on the fixed curve carriers

Assume each fixed smooth projective curve C_± carries the prescribed weight-one half-spin sub-Hodge structure U_± of rational dimension 24. This is the dimension forced by an F=Q(ζ₇)-module of F-rank four, since [F:Q]=6. In the Lane A construction this hypothesis is realized conditionally by taking C_± as complete-intersection curves in abelian varieties A_± with H¹(A_±,Q)=U_± and applying weak Lefschetz.

## Proposition

Under this carrier hypothesis,
\[
g(C_+)\ge 12,\qquad g(C_-)\ge 12.
\]
Consequently, any smooth projective surface D with dominant generically finite maps
\[
D\to S_0,\qquad D\to C_+\times C_-
\]
must satisfy
\[
q(D)\ge 24,\qquad p_g(D)\ge 144.
\]

## Proof

For a smooth projective curve, dim_Q H¹(C,Q)=2g(C). Since H¹(C_±,Q) contains U_± of dimension 24, 2g(C_±)≥24, hence g(C_±)≥12. The trace identity g_*g^*=deg(g)·id makes g^*:H¹(Y,Q)→H¹(D,Q) injective, giving q(D)≥g(C_+)+g(C_-)≥24. The same trace identity on H^{2,0} makes g^*:H^{2,0}(Y)→H^{2,0}(D) injective. Since p_g(Y)=g(C_+)g(C_-), this gives p_g(D)≥g(C_+)g(C_-)≥144.

## Scope

This is conditional on the specified rank-four F half-spin subspaces actually being present in the fixed curve carriers. It is a necessary condition only: it does not construct a q≥24 cover of S0, does not show that such a cover has the required nonzero projected cup pairing, and does not obstruct all such covers. It must not be read as proving that every arbitrary genus-three curve candidate has genus at least 12; the bound concerns C_±, the target carriers, not the genus-three fibers in the fibration.

internal workspace review remains FAILED_UNCONFIRMED; the persistent-task allowance was already consumed and was not retried.
