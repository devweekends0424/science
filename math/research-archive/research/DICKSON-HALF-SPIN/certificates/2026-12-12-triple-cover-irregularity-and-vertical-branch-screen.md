# DICKSON-HALF-SPIN / Galois triple-cover irregularity and vertical-branch screen

Status: one explicit route to large irregularity is identified and excluded as a two-carrier producer; nonvertical branch data remain open.

## Source formula

For a Galois triple cover (f:X\to S) determined by line bundles (L,M), Garbagnati–Penegini, *Triple covers of K3 surfaces*, equation (2.9), gives
\[
q(X)=q(S)+h^1(S,K_S\otimes L)+h^1(S,K_S\otimes M).
\]
For a K3 surface this is
\[
q(X)=h^1(S,L)+h^1(S,M).
\]
The same article's Lemma 4.14 records that if (E) is a nef genus-one curve on a K3, then (h^1(S,nE)=n-1) for (n>1). Thus unlike ample cyclic covers, vertical data along an elliptic pencil can yield arbitrarily large (q).

Primary source: [Garbagnati–Penegini, Nagoya Mathematical Journal 248 (2022)](https://www.cambridge.org/core/journals/nagoya-mathematical-journal/article/triple-covers-of-k3-surfaces/503DD5B819E0D2DB94AF8CA7156BBDC6).

## Candidate screen for the fixed surface

The fixed Weierstrass model has its elliptic fibration over the (t)-line: for fixed (t), the equation is cubic in (x). Let (E) denote a smooth fiber class. If the triple-cover building data are both vertical multiples of this class, (L=nE) and (M=mE), then their branch divisors (B=2L-M) and (C=2M-L), when effective, are supported on fibers of this elliptic fibration.

A finite cover branched only along vertical fibers induces, after normalizing the base, a fibration over a curve (C_+) whose generic fiber is finite étale over the original elliptic fiber; each connected generic fiber is again genus one. Any morphism from such a fiber to a fixed curve (C_-) with (g(C_-)\ge2) is constant by Riemann–Hurwitz. Hence a map from the covering surface to (C_-) factors through (C_+), so the combined map to (C_+\times C_-) has image dimension at most one. This vertical high-(q) route cannot give the required dominant map to both half-spin carriers.

## Scope

- The formula explains how a triple cover can evade the ample-branch (q=0) obstruction.
- The vertical branch class is screened out as a two-carrier producer, even if its irregularity is large.
- This does not exclude triple covers with nonvertical branch components, non-Galois covers, or other covers of (S_0).
- For nonvertical branch data, one must still compute (h^1(L)+h^1(M)), construct the two carrier maps, and evaluate the fixed projected trace. No such candidate is currently in evidence.

Theorem 4.16's (q=1) example on a rank-16 Neron–Severi K3 remains separately excluded by the previous literature-screen certificate; this note concerns the general formula and the vertical escape, not that example.

internal workspace review remains FAILED_UNCONFIRMED; the continuing-task attempt was consumed earlier and not retried. No large computation or Lean run was performed. The fixed (S_0), S6 support-complex, Hodge-S2, and active Goal are unchanged.
