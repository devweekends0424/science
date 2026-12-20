# DICKSON-HALF-SPIN / high-irregularity divisor gate for Galois triple covers

Status: numerical necessary condition derived for a smooth Galois triple-cover producer; no admissible branch data are constructed.

## Proposition

Let (S=S_0) be the fixed smooth projective K3 surface and let (f:X\to S) be a smooth Galois triple cover determined by line bundles (L,M), with smooth branch data as in Garbagnati–Penegini, §2.10. Suppose (X) also admits a dominant generically finite morphism to (C_+\times C_-), where both curves have genus at least 12.

Then
\[
q(X)\ge24,\qquad q(X)=h^1(S,L)+h^1(S,M).
\]
Therefore at least one (N\in\{L,M\}) has (h^1(S,N)\ge12). For any such (N), the K3 divisor-cohomology alternatives in Lemma 4.14 force one of:

1. (N^2\le -26);
2. (N^2=0) and (N=nE), where (E) is a nef genus-one fiber class and (n\ge13);
3. (N) is not nef, with a fixed part (F\ne0) in (|N|) satisfying
   \[
   F\cdot(F-2N)=2h^1(S,N)\ge24.
   \]

These are necessary numerical screens, not sufficient conditions for a cover or a half-spin correspondence.

## Proof

The trace identity for the generically finite map (X\to C_+\times C_-) injects (H^1(C_+\times C_-,\mathbb Q)) into (H^1(X,\mathbb Q)), so (q(X)\ge g(C_+)+g(C_-)\ge24).

For the smooth Galois triple cover, the source formula (2.9) is
\[
q(X)=q(S)+h^1(S,K_S\otimes L)+h^1(S,K_S\otimes M).
\]
Since (S) is K3, (q(S)=0) and (K_S\cong\mathcal O_S); the displayed formula reduces to (q(X)=h^1(S,L)+h^1(S,M)). Thus one of the two dimensions is at least 12.

Apply Lemma 4.14 of the cited paper to that (N); here (-N) is not effective because (N) is a nonzero rational combination of the effective branch classes, and the zero class has (h^1=0).

- If (N^2<0), the lemma gives (h^0(N)\le1), while (h^0(-N)=0). K3 Riemann–Roch gives (\chi(N)=2+N^2/2), hence (h^1(N)=h^0(N)-\chi(N)\le -1-N^2/2). Therefore (h^1(N)\ge12) implies (N^2\le-26).
- If (N^2=0) and (N) is nef, the lemma gives (N=nE) for a genus-one curve (E) and (h^1(N)=n-1), so (n\ge13).
- In the remaining (N^2\ge0) cases with (h^1(N)>0), Lemma 4.14 says (N) is not nef and writes (N=M_0+F), with (F) the fixed part. The same Riemann–Roch calculation in the lemma yields (2h^1(N)=F\cdot(F-2N)), giving the stated bound.

## Fixed-target interpretation and scope

The vertical case with both building classes in the same elliptic pencil is already excluded as a two-carrier producer: the normalized cover retains genus-one generic fibers, so it cannot dominate a product with a second genus-at-least-12 curve. If only one of (L,M) is vertical or if the other has a large non-nef fixed part, this certificate does not decide whether the resulting cover has the two required curve maps.

For the stipulated (\rho(S_0)=4), the first and third cases require an explicit calculation in the actual Neron–Severi lattice and effective cone of the fixed model. No such branch classes are currently exhibited or excluded. The necessary next test is to find effective branch divisors (B\in|2L-M|), (C\in|2M-L|) satisfying the triple-cover divisibility and smoothness conditions, while meeting one of these high-(h^1) cases; then construct both carrier maps and evaluate the fixed projected trace.

## Source

Alice Garbagnati and Matteo Penegini, “Triple covers of K3 surfaces,” *Nagoya Mathematical Journal* 248 (2022), §2.10 equation (2.9), Lemma 4.14, and §4.15. [Cambridge Core article](https://www.cambridge.org/core/journals/nagoya-mathematical-journal/article/triple-covers-of-k3-surfaces/503DD5B819E0D2DB94AF8CA7156BBDC6).

internal workspace review remains FAILED_UNCONFIRMED; this persistent-task attempt was consumed earlier and not retried. No large computation or Lean run was performed. Fixed (S_0), S6 support-complex, Hodge-S2, and the active Goal were not changed.
