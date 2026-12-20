# DICKSON-HALF-SPIN / smooth-branch Galois triple covers cannot produce two carriers

Status: the entire smooth-branch Galois triple-cover class on the fixed K3 is excluded as a two-high-genus-carrier producer. Singular-branch and non-Galois covers remain open.

## Proposition

Let (S=S_0) be a smooth projective K3 surface. Let
\[
f:X\to S
\]
be a connected smooth cyclic Galois triple cover with smooth branch divisor (B+C), in the standard notation of Garbagnati–Penegini:
\[
B\in|2L-M|,\qquad C\in|2M-L|,
\]
so
\[
3L\equiv2B+C,\qquad3M\equiv B+2C.
\]
Then either (q(X)=0), or the branch is vertical over a genus-one pencil and (X) has an elliptic fibration. In the latter case no morphism (X\to C_+\times C_-) can be dominant if both target curves have genus at least two. Thus (X) cannot be a G3 producer for the fixed half-spin carriers.

## Proof

Because the branch divisor (B+C) is smooth, (B) and (C) are reduced smooth divisors with disjoint supports. Each connected component is a smooth curve.

No irreducible component (R\subset B) can be rational. If (R) were rational, adjunction on the K3 gives (R^2=-2). Since (B,C) are disjoint,
\[
3L\cdot R=(2B+C)\cdot R=2R^2=-4,
\]
which is impossible because (L\cdot R\in\mathbb Z). Similarly, if (R\subset C) were rational, then
\[
3L\cdot R=(2B+C)\cdot R=C\cdot R=-2,
\]
also impossible. Hence every component of (B) and (C) has genus at least one and self-intersection (2g(R)-2\ge0).

It follows that (B) and (C) are nef: each has nonnegative intersection with its own components, and intersections with all other irreducible curves are nonnegative. The relations above show that (L) and (M) are nef rational combinations, hence nef integral divisor classes.

For a nef line bundle (N) on a K3, Kawamata–Viehweg vanishing gives (h^1(N)=0) if (N^2>0). The triple-cover formula (2.9) therefore implies
\[
q(X)=h^1(L)+h^1(M)>0
\]
only if (L^2=0) or (M^2=0). Since (B\cdot C=0),
\[
L^2=\frac{4B^2+C^2}{9},\qquad M^2=\frac{B^2+4C^2}{9},
\]
and (B^2,C^2\ge0). If either square is zero, then both (B^2=C^2=0); consequently both (L^2=M^2=0).

Every nonzero effective nef isotropic divisor on a K3 is a positive multiple of an elliptic-pencil fiber class. Since (B,C) are effective, nef, isotropic, and disjoint, their nonzero classes lie on the same isotropic ray (the intersection form has signature ((1,\rho-1)), and two nonzero isotropic vectors in the same nef cone cannot be orthogonal unless proportional). If one divisor is zero, the other alone gives the same conclusion. Thus the branch is supported on fibers of one genus-one pencil.

After normalizing the base of that pencil, the cover (X\to S) induces a fibration of (X) whose generic fiber is finite étale over a smooth elliptic fiber of (S). Each connected component of a finite étale cover of an elliptic curve is again genus one. Any morphism from such a fiber to a curve of genus at least two is constant by Riemann–Hurwitz. Therefore both projections of a proposed map (X\to C_+\times C_-) are constant on the generic fiber, and the product map has image dimension at most one.

If (q(X)=0), a dominant generically finite map to the positive-genus curve product is independently impossible because trace injects (H^1(C_+\times C_-,\mathbb Q)) into (H^1(X,\mathbb Q)).

## Scope and boundary

This proves a no-go for connected smooth cyclic Galois triple covers with smooth branch divisor on the fixed K3, including both the (q=0) and vertical (q>0) cases. It does not cover singular branch loci (such as the published irregular examples), non-Galois covers, or arbitrary generically finite surfaces (D\to S_0). The high-irregularity divisor gate for singular-branch triple-cover models remains relevant.

## Source

Alice Garbagnati and Matteo Penegini, “Triple covers of K3 surfaces,” *Nagoya Mathematical Journal* 248 (2022), §2.10 equations (2.7)–(2.10), including the Galois branch relations and (q)-formula; Lemma 4.14 for K3 divisor cohomology. [Cambridge Core article](https://www.cambridge.org/core/journals/nagoya-mathematical-journal/article/triple-covers-of-k3-surfaces/503DD5B819E0D2DB94AF8CA7156BBDC6).

internal workspace review remains FAILED_UNCONFIRMED; this persistent-task attempt was consumed earlier and not retried. No computation or Lean run was performed. (S_0), S6 support-complex, Hodge-S2, and the active Goal were not changed.
