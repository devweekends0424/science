# DICKSON-HALF-SPIN / full rank-one A2 branch-orientation exclusion

Status: CLOSED for the branch orientation B=G+P, C=Theta on the fixed rank-four elliptic K3 lattice: every smooth positive-square branch curve G satisfying the cover divisibility yields q(X')=0. Hence this entire orientation cannot dominate the prescribed product of two high-genus half-spin carriers. Other branch orientations and all non-Galois/general producer routes remain OPEN.

## Fixed geometric input

Use the fixed elliptic K3 fibration and numerical basis (O,F,Theta,P), with
```
O²=Theta²=P²=-2, F²=0,
O.F=P.F=1, P.Theta=1,
O.Theta=O.P=F.Theta=0.
```
The section P meets the nonidentity component Theta of the type-III fiber; the other reducible-fiber component meets O. The fixed rank-four lattice is assumed to be spanned by these classes, as in the fixed-model Picard audit. Set
[
V=3F+Theta+2P.
]
Then V is nef and big, with V²=6, V.P=V.Theta=0, V.O=3, V.F=2. Nefness follows because V is an effective positive sum and intersects P,Theta trivially; every other irreducible curve has nonnegative intersection with each summand.

## The second section Q=2P

The elliptic Mordell–Weil group supplies the section Q=2P. Shioda's height pairing is bilinear. From <P,P>=7/2 one gets <Q,Q>=14 and <P,Q>=7. Since the type-III component group has order 2, Q meets the identity component, so its local correction is zero. The section-height formula on a K3 (χ=2) gives
[
14=4+2(Q.O),
]
hence Q.O=5. The bilinear height formula gives
[
7=2+P.O+Q.O-P.Q-operatorname{contr}(P,Q)
  =2+0+5-P.Q,
]
so P.Q=0. Also Q.F=1 and Q.Theta=0. Solving these four intersection equations in the fixed basis gives
[
[Q]=-O+3F+Theta+2P=V-O.
]
In particular Q²=-2 and Q is an effective irreducible section.

Height-pairing source: Schütt–Shioda, *Elliptic Surfaces*, §§8 and 11, [arXiv:0907.0298](https://arxiv.org/abs/0907.0298). The input <P,P>=7/2 and the type-III component met by P are recorded in the fixed-model local section audit.

## Branch divisibility and residual line bundles

Consider this orientation only:
[
B=G+P,quad C=Theta,quad
3L=2B+C,quad 3M=B+2C,
]
where G is smooth, irreducible, has positive square, and is disjoint from P and Theta. Orthogonality to P and Theta gives [G]=aO+zV. Integrality of L,M forces a=3k and z=3n+1. Thus
[
[G]=3kO+zV,quad z=3n+1,
]
[
L=2kO+2zF+(2n+1)Theta+(4n+2)P,
]
[
M=kO+zF+(n+1)Theta+(2n+1)P.
]
The intersections L.P=-1, (L-P).Theta=-1, M.Theta=-1, and (M-Theta).P=-1 force P,Theta as fixed components. The degree -1 restriction sequences therefore yield
[
h^1(L)=h^1(N_L),quad h^1(M)=h^1(N_M),
]
where
[
N_M=M-P-Theta=nV+kO+F,qquad
N_L=L-P-Theta=2N_M+P.
]
Direct intersection arithmetic gives
[
G^2equiv6pmod {18},quad G^2ge6,quad
N_M^2=(G^2-6)/9ge0,quad N_M.P=1,quad
N_L^2=4N_M^2+2>0.
]

## Nefness for every integer k

If k>=0, G.O=3(z-2k)>=0, so z-2k>=0 and z=3n+1 implies n>=0. For any irreducible curve R other than O,
[
N_M.R=nV.R+kO.R+F.Rge0.
]
For R=O, N_M.O=z-2k>=0. Thus N_M is nef.

If k<0, put ell=-k>0. Since G and the section Q are distinct effective irreducible curves,
[
0le G.Q=(-3ell O+zV).(V-O)=3(z-5ell),
]
so z>=5ell. As z=3n+1, this implies n-ell>=0. The residual divisor can be rewritten as
[
N_M=ell Q+(n-ell)V+F.
]
For every irreducible curve R other than Q, each summand has nonnegative intersection with R because Q is effective and V,F are nef. On Q itself,
[
N_M.Q=ell Q^2+(n-ell)V.Q+F.Q=z-5ellge0.
]
Hence N_M is nef also for k<0.

For either sign of k, if N_M²>0 then Kawamata–Viehweg vanishing gives h¹(N_M)=0. If N_M²=0, the nonzero nef isotropic class is mE for a genus-one fiber E; N_M.P=1 forces m=1, so h¹(N_M)=h¹(E)=0. The class N_L=2N_M+P is nef: it has nonnegative intersection with every curve other than P, and N_L.P=0. Since N_L²>0, Kawamata–Viehweg gives h¹(N_L)=0. Therefore h¹(L)=h¹(M)=0.

The unique transverse intersection P∩Theta has ordinary local branch equation xy=0, whose Galois triple-cover singularity is negligible. Garbagnati–Penegini's resolution formula consequently gives
[
q(X')=h^1(L)+h^1(M)=0.
]
This contradicts the necessary q>=g(C_+)+g(C_-)>=24 for a generically finite dominant map to the prescribed carrier product. Thus this whole branch orientation is eliminated, not just its k>=0 part.

## Scope and sources

The singularity type and resolution formula are Garbagnati–Penegini, *Triple covers of K3 surfaces*, Propositions 3.5 and 3.12 and Definition 2.15/Proposition 2.16: [Cambridge Core article](https://www.cambridge.org/core/journals/nagoya-mathematical-journal/article/triple-covers-of-k3-surfaces/503DD5B819E0D2DB94AF8CA7156BBDC6). The carrier irregularity bound is recorded in the fixed-carrier certificate.

This result treats only the rank-one positive branch plus one A2 block with the specified distribution of P and Theta between B and C. It does not exclude the opposite orientation, other allowed branch ranks, non-Galois covers, arbitrary producer surfaces, or the required nonzero half-spin correspondence. The main Goal remains OPEN.

internal workspace review remains FAILED_UNCONFIRMED; the persistent-task attempt was consumed earlier and not retried. No computation or Lean run was performed. Fixed S0, S6 support-complex, Hodge-S2, and the active Goal are unchanged.
