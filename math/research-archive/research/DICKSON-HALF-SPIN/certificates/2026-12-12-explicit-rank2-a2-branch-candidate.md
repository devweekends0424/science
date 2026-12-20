# DICKSON-HALF-SPIN / explicit rank-two plus A2 branch candidate

Status: one concrete rank-two indefinite branch block plus the fixed A2 block is constructed on the fixed rank-four lattice and excluded as a two-carrier producer. Other rank-two blocks and other A2 configurations remain OPEN.

## Geometric construction of the positive block

Use the fixed basis (O,F,Theta,P) and intersection data from the Picard certificate, and set
[
V=3F+Theta+2P.
]
As previously checked, V is nef and big, with V²=6, V.O=3, and V.P=V.Theta=0. Define
[
D=O+V.
]
Then D²=10. D is nef: for every irreducible curve R distinct from O, O.R>=0 and V.R>=0, while D.O=1.

We verify that |D| contains a smooth irreducible member, rather than assuming one. Huybrechts, *Lectures on K3 surfaces*, Corollary 3.15, states that if a big nef line bundle on a complex K3 is not base-point-free, then its divisor has the form mE+Gamma, with E a smooth elliptic curve, Gamma a smooth rational curve, E.Gamma=1, and m>=2. If this occurred for D, then 10=D²=2m-2, so m=6 and D.E=1. Since D=O+V, with O effective and V nef, O.E and V.E are nonnegative integers. Hodge index and V²>0 rule out V.E=0 for nonzero isotropic E, so V.E=1 and O.E=0. But
[
V.E=3F.E+Theta.E+2P.E=1
]
forces F.E=0, P.E=0, Theta.E=1. This is impossible in the recorded fixed elliptic fibration: its only reducible fiber is type III with components Theta and F-Theta; all other fibers are irreducible. The full fiber class F meets P once and Theta zero; Theta meets P once and itself -2; F-Theta meets P zero and Theta twice. None has (P.E,Theta.E)=(0,1). Hence |D| is base-point-free. Bertini gives a smooth general member G; since a big nef divisor on a K3 is 1-connected, a smooth member is irreducible. It satisfies
[
G^2=10,quad G.O=1,quad G.P=G.Theta=0.
]
Thus O+G is a connected rank-two branch block with intersection matrix [[-2,1],[1,10]], of signature (1,1). The disjoint pair P+Theta is the A2(-1) block. Together these realize the rank pattern r=2,k=1 within rho=4.

## Divisible Galois branch data

Choose
[
B=G+P,qquad C=O+Theta.
]
The total branch support has connected components G∪O and P∪Theta; the only singularities are transverse nodes G∩O and P∩Theta. Using G=O+V, the triple-cover divisibility equations
[
3L=2B+C,qquad 3M=B+2C
]
give integral classes
[
L=O+2F+Theta+2P,qquad
M=O+F+Theta+P.
]
Indeed both equations follow by substituting V=3F+Theta+2P. The branch divisors have no common components, so these are valid normal Galois triple-cover data; the two ordinary transverse branch nodes give negligible quotient singularities of type 1/3(1,2).

## Irregularity calculation

For L, L.P=-1, so P is fixed. Then (L-P).Theta=-1, so Theta is fixed. Removing them yields
[
N_L=L-P-Theta=O+2F+P.
]
This class has square 4 and is nef: its intersections with O and P are both 0; for every other irreducible curve all three effective summands have nonnegative intersection. The degree -1 restriction sequences preserve H¹, and Kawamata–Viehweg gives h¹(L)=h¹(N_L)=0.

For M, M.Theta=-1, so Theta is fixed. Then (M-Theta).P=-1, so P is fixed. The residual is O+F, which has intersection -1 with O, so O is fixed as well; the final residual class is F. Each subtraction is by a rational curve on which the preceding line bundle has degree -1, hence preserves H¹. For the elliptic fiber class F, Riemann–Roch gives h¹(F)=0. Therefore h¹(M)=0.

The negligible-singularity formula of Garbagnati–Penegini gives
[
q(X')=h^1(L)+h^1(M)=0.
]
A smooth surface generically finite and dominant over C_+×C_- with g(C_±)>=12 must have q>=24. Thus this explicit rank-two plus A2 branch candidate cannot be the required producer.

## Scope and sources

The fixed fibration type and Picard lattice are imported from the fixed-model local certificates; no new rank or fiber computation is claimed. The base-point-free criterion is Huybrechts, *Lectures on K3 surfaces*, Corollary 3.15, [author-hosted PDF](https://www.math.uni-bonn.de/people/huybrech/K3Global.pdf). The Galois triple-cover divisibility, negligible node resolution, and irregularity formula are Garbagnati–Penegini, §2.10, Propositions 3.5 and 3.12, [Cambridge Core article](https://www.cambridge.org/core/journals/nagoya-mathematical-journal/article/triple-covers-of-k3-surfaces/503DD5B819E0D2DB94AF8CA7156BBDC6).

This excludes only the displayed rank-two branch system and its B↔C swap. It does not classify every rank-two indefinite sublattice or every A2 configuration on the fixed K3. Rank-three/four positive blocks, other singular branch systems, non-Galois covers, arbitrary producer surfaces, and the fixed nonzero W projection remain OPEN. The main Goal remains OPEN.

internal workspace review remains FAILED_UNCONFIRMED; its continuing-task allowance was consumed earlier and was not retried. No computation or Lean run was performed. Fixed S0, S6 support-complex, Hodge-S2, and the active Goal are unchanged.
