# DICKSON-HALF-SPIN / irregularity bound for a dominant surface

Status: proved necessary condition for the surface producer in G3. This does not construct such a surface.

## Setup

Let S be the fixed K3 surface S0, let Y=C_+×C_- with smooth projective curves of genera g_+,g_->0, and suppose a smooth projective surface D has dominant generically finite morphisms
\[
p:D\to S,\qquad g=(f_+,f_-):D\to Y.
\]
Write d_g>0 for the generic degree of g.

## Proposition

\[
q(D)\ge g_+ + g_-.
\]
In particular, D is not birational to S0 and cannot be a blow-up of S0.

## Proof

For a generically finite proper morphism between smooth projective surfaces, the cohomological trace satisfies
\[
g_*g^*=d_g\,\mathrm{id}_{H^1(Y,\mathbb Q)}.
\]
Since d_g is nonzero over Q, g^*:H^1(Y,Q)→H^1(D,Q) is injective. By Künneth,
\[
\dim_Q H^1(Y,Q)=2g_++2g_-.
\]
Hodge decomposition on D gives b_1(D)=2q(D), hence q(D)≥g_++g_-.

A smooth projective surface birational to the K3 surface S0 has q=0, since irregularity is a birational invariant and q(S0)=0. This contradicts g_++g_->0, so D cannot be birational to S0. The same applies to any sequence of blow-ups of S0.

## Consequence for the cycle search

The dominant-surface reduction for a successful codimension-two cycle already requires both p and g to be dominant and generically finite. This proposition adds that any such producer must be a genuinely irregular ramified cover of S0 (or a surface mapping generically finitely to S0 with the same lower bound on irregularity); it cannot be obtained by merely resolving a rational map on S0 or blowing up S0.

The bound is only necessary. It does not rule out finite covers of S0 with positive irregularity, does not produce the required mixed cup pairing, and does not prove non-algebraicity of the target Hodge class.

internal workspace review remains FAILED_UNCONFIRMED; the persistent-task review allowance was already consumed and was not retried.
