# DICKSON-HALF-SPIN / rank-one positive branch plus one A2 screen

Status: the orientation with branch data B=G+P, C=Theta is excluded as a two-carrier producer when the positive branch curve has nonnegative zero-section coefficient. The negative-coefficient subcase and other branch patterns remain OPEN.

## Fixed lattice input

Use the fixed rank-four lattice in the ordered basis (O,F,Theta,P):
```
O²=Theta²=P²=-2, F²=0,
O.F=P.F=1, P.Theta=1,
O.Theta=O.P=F.Theta=0.
```
In particular the effective curves P and Theta form an A2(-1) configuration. Put
[
V=3F+Theta+2P.
]
Then V.P=V.Theta=0, V²=6, V.O=3, and V.F=2. The class V is nef: it is the sum of effective curves with positive coefficients, and it has zero intersection with P,Theta; every other irreducible curve has nonnegative intersection with each summand. It is big since V²>0.

## Branch data and divisibility

Consider only the branch orientation
[
B=G+P,qquad C=Theta,
]
where G is a smooth irreducible positive-square curve disjoint from P and Theta. Since G is orthogonal to P and Theta, solving the two lattice equations shows
[
[G]=aO+zV,qquad a,zinmathbb Z.
]
The Galois triple-cover divisibility conditions are
[
3L=2B+C,qquad 3M=B+2C.
]
Substitution in the integral basis forces a=3k and z=3n+1 for integers k,n. Thus
[
[G]=3kO+(3n+1)V,
]
[
L=2kO+(3n+1)2F+(2n+1)Theta+(4n+2)P,
]
[
M=kO+(3n+1)F+(n+1)Theta+(2n+1)P.
]
These statements are conditional on existence of the specified smooth G; they do not assert that every such lattice class is effective or smooth.

## Fixed-component reduction

The intersections are L.P=-1, (L-P).Theta=-1, M.Theta=-1, and (M-Theta).P=-1. Hence P,Theta are fixed components in these linear systems. Restriction to either rational curve has degree -1 at each removal, so the exact sequences give
[
h^1(L)=h^1(N_L),quad h^1(M)=h^1(N_M),
]
where
[
N_M=M-P-Theta=nV+kO+F,qquad
N_L=L-P-Theta=2N_M+P.
]
The smoothness and disjointness assumptions imply G.O=3(3n+1-2k)ge0 and G.F=3k+2(3n+1)>0.

## Closed subcase k >= 0

For k>=0, N_M is nef. For any irreducible curve R other than O, each of V.R, O.R, F.R is nonnegative; for R=O,
[
N_M.O=3n+1-2k=G.O/3ge0.
]
Its square is
[
N_M^2=(G^2-6)/9ge0.
]
If N_M²>0, Kawamata–Viehweg vanishing on the K3 gives h¹(N_M)=0. If N_M²=0, a nonzero nef square-zero divisor is a multiple mE of a genus-one fiber; but N_M.P=1 forces m=1, and h¹(E)=0. Thus h¹(N_M)=0 in either case.

Also N_L=2N_M+P is nef: for R≠P it has nonnegative intersection, and N_L.P=2N_M.P+P²=0. Its square is
[
N_L^2=4N_M^2+2>0.
]
Therefore h¹(N_L)=0 by Kawamata–Viehweg. The negligible ordinary branch singularity at P∩Theta has resolution irregularity
[
q(X')=h^1(L)+h^1(M)=0.
]
This is incompatible with a generically finite dominant map to the prescribed product C_+×C_- when g(C_±)>=12, which requires q>=24.

## Open remainder and scope

For k<0, the term kO in N_M=nV+kO+F prevents the nef argument above. The inequalities G.O>=0 and G.F>0 do not by themselves settle nefness or h¹(N_M), and no conclusion is claimed for that subcase. Other A2 orientations, other branch-lattice ranks, non-Galois covers, and arbitrary producer surfaces are untouched.

Primary source for the Galois triple-cover data, the ordinary transverse branch singularity xy, and q(X')=h¹(L)+h¹(M): Garbagnati–Penegini, *Triple covers of K3 surfaces*, Proposition 3.5 and Proposition 3.12, plus Definition 2.15/Proposition 2.16 on negligible singularities: [Cambridge Core](https://www.cambridge.org/core/journals/nagoya-mathematical-journal/article/triple-covers-of-k3-surfaces/503DD5B819E0D2DB94AF8CA7156BBDC6). The q>=24 requirement is the trace-injectivity bound recorded in the carrier-bound certificate.

internal workspace review remains FAILED_UNCONFIRMED; the continuing-task reviewer attempt was consumed earlier and is not repeated. No computation or Lean run was made. Fixed S0, S6 support-complex, Hodge-S2, and the active Goal are unchanged.
