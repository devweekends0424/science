# DICKSON-HALF-SPIN / rank-one A2 residual-square addendum

Status: for the same branch orientation B=G+P, C=Theta, the residual divisors after removing the forced P,Theta components have nonnegative square for every integral branch class satisfying the triple-cover divisibility. This holds also for k<0. The remaining cohomology issue is nefness/fixed parts, not a negative-square branch in Lemma 4.14.

## Setup

Use the fixed lattice and V=3F+Theta+2P from [the nonnegative-coefficient screen](2026-12-12-rank-one-a2-nonnegative-coefficient-screen.md). Let G be a smooth irreducible positive-square curve disjoint from P,Theta, and suppose B=G+P, C=Theta with
[
3L=2B+C,qquad 3M=B+2C.
]
As before, the orthogonality and divisibility conditions give
[
[G]=3kO+zV,qquad z=3n+1
]
for integers k,n. Set
[
N_M=M-P-Theta,qquad N_L=L-P-Theta.
]
The intersections L.P=-1, (L-P).Theta=-1, M.Theta=-1, and (M-Theta).P=-1 force these subtractions; the degree -1 restriction exact sequences identify h^1(L)=h^1(N_L), h^1(M)=h^1(N_M).

## Residual squares

Directly from the fixed Gram matrix,
[
G^2=-18k^2+18kz+6z^2.
]
Since z≡1 mod 3, this gives G²≡6 mod 18. The hypotheses G²>0 and integrality therefore imply G²≥6. The residual divisor identities are
[
N_M=(G-2P-Theta)/3,qquad
N_L=(2G-P-2Theta)/3=2N_M+P.
]
Using G.P=G.Theta=0 and P²=Theta²=-2, P.Theta=1, one obtains
[
N_M^2=(G^2-6)/9ge0,qquad
N_L^2=4N_M^2+2>0.
]
Also N_M.P=1.

## Cohomological consequence and exact remaining issue

If N_M is nef and N_M²>0, Kawamata–Viehweg gives h^1(N_M)=0. If N_M is nef and N_M²=0, it is mE for a genus-one fiber class E; N_M.P=1 forces m=1, so h^1(N_M)=h^1(E)=0. If N_L is nef, its positive square similarly gives h^1(N_L)=0.

Consequently this branch orientation can have q(X')=h^1(L)+h^1(M)>0 only if N_M or N_L is not nef. The K3 divisor lemma of Garbagnati–Penegini then reduces any nonzero h^1 for these nonnegative-square classes to a nonzero fixed part F with F·(F−2N)>0 (for N=N_M or N_L, under the lemma's non-effectivity hypothesis for −N). The earlier screen proves nefness and q=0 when k>=0. For k<0, nefness of both residual classes is still UNKNOWN; no exclusion or surviving producer is claimed.

## Source and scope

The triple-cover resolution formula is q(X')=h^1(L)+h^1(M) for this negligible transverse branch singularity. The applicable divisor alternatives are Garbagnati–Penegini, *Triple covers of K3 surfaces*, Lemma 4.14 and Proposition 3.12: [Cambridge Core article](https://www.cambridge.org/core/journals/nagoya-mathematical-journal/article/triple-covers-of-k3-surfaces/503DD5B819E0D2DB94AF8CA7156BBDC6).

This only refines one Galois triple-cover branch orientation on the fixed rank-four lattice. Other branch patterns, non-Galois covers, arbitrary producer surfaces, the fixed projected trace, and the half-spin algebraic cycle remain OPEN.

internal workspace review remains FAILED_UNCONFIRMED; the continuing-task attempt was consumed earlier and is not retried. No computation or Lean run was performed. The fixed S0, S6 support-complex, Hodge-S2, and active Goal are unchanged.
