# DICKSON-HALF-SPIN / branch-label exhaustion for the fixed A2 pair

Status: for the fixed effective A2 pair P+Theta and an irreducible smooth positive branch curve G orthogonal to it, all eight assignments of the three components to the Galois branch divisors B,C have been checked. Exactly four satisfy the 3-divisibility. They form two pairs under B↔C; both representatives give q=0, so none is a two-carrier producer. This does not classify other A2 pairs in NS(S0) or singular positive branch curves.

## Divisibility table

Use the fixed rank-four basis and V=3F+Theta+2P from the preceding full-orientation certificate. Orthogonality of G to P,Theta gives
[
[G]=3kO+zV
]
whenever the cover divisibility can hold; equivalently the O coefficient must be divisible by 3. Let (b_G,b_P,b_Thetain{0,1}) indicate whether G,P,Theta occur in B; the remaining components occur in C. Then
[
3L=2B+C=(G+P+Theta)+B.
]
The Theta and P coordinates of (3L), modulo 3, are respectively
[
(1+b_G)z+(1+b_Theta),qquad
2(1+b_G)z+(1+b_P).
]
Both must vanish modulo 3. Checking the eight binary triples gives exactly:
[
egin{array}{c|c}
B & 	ext{forced congruence}\hline
G+P & zequiv1\
G+Theta & zequiv2\
P & zequiv2\
Theta & zequiv1
end{array}
]
All other assignments fail at least one divisibility congruence. The last two rows are the B↔C swaps of the first two rows; swapping B,C swaps L,M and preserves q=h¹(L)+h¹(M).

## The z ≡ 1 representative

For B=G+P, C=Theta, z=3n+1. The full nefness and q=0 proof is in [the full orientation exclusion](2026-12-12-rank-one-a2-full-orientation-exclusion.md). Its B↔C swap B=Theta, C=G+P has the same q.

## The z ≡ 2 representative

Take B=G+Theta, C=P, with z=3n+2. The line bundles are
[
L=2kO+2zF+(2n+2)Theta+(4n+3)P,
]
[
M=kO+zF+(n+1)Theta+(2n+2)P.
]
Their intersections force Theta,P as fixed components, each removed by a degree -1 restriction exact sequence. Set
[
N_M=M-P-Theta=nV+kO+2F+P,qquad
N_L=L-P-Theta=2N_M+Theta.
]
One has (N_M.P=0), (N_M.Theta=1), (N_M^2=(G^2-6)/9ge0), and (N_L^2=4N_M^2+2>0).

If k>=0, the effective-curve inequality G.O=3(z-2k)>=0 gives n>=0 and z-2k>=0. For every irreducible curve R other than O, N_M.R is a sum of nonnegative intersections with nV+kO+2F+P; on O it equals z-2k. For P the intersection is (2F.P+P^2=0). Hence N_M is nef.

If k<0, set ell=-k. The effective section Q=2P has class V-O as proved in the preceding certificate. Since G and Q are distinct irreducible curves,
[
0le G.Q=3(z-5ell),
]
so z>=5ell and n-ell>=0. Then
[
N_M=ell Q+(n-ell)V+2F+P.
]
For curves other than Q,P, every summand has nonnegative intersection. On P, N_M.P=0; on Q, N_M.Q=z-5ell>=0. Thus N_M is nef.

For N_M²>0, Kawamata–Viehweg gives h¹(N_M)=0. If N_M²=0, nef isotropicity gives N_M=mE for a genus-one fiber E; N_M.Theta=1 forces m=1, hence h¹(N_M)=0. The class N_L=2N_M+Theta is nef, with N_L.Theta=0, and has positive square, so h¹(N_L)=0. Therefore h¹(L)=h¹(M)=0. The single transverse P∩Theta branch point is negligible of type 1/3(1,2), so the resolved cover has q=0 by the Galois triple-cover formula.

The swapped assignment B=P, C=G+Theta has the same q because it interchanges L and M.

## Scope

This closes all smooth assignments of the particular A2 pair P+Theta with G a smooth irreducible positive-square curve orthogonal to that pair. It does not show every A2 sublattice or every rational-curve pair on the fixed K3 is equivalent to P+Theta. It does not treat singular positive branch curves, rank-two or higher positive branch blocks, non-Galois covers, or arbitrary producer surfaces. The fixed half-spin cycle and its nonzero W projection remain OPEN.

## Sources

The lattice and section data are from the fixed-model Picard and section-height audits. The type-III section component group and Shioda height pairing use Schütt–Shioda, *Elliptic Surfaces*, [arXiv:0907.0298](https://arxiv.org/abs/0907.0298). The negligible branch singularity and (q=h^1(L)+h^1(M)) formula are Garbagnati–Penegini, Propositions 3.5 and 3.12, [Cambridge Core article](https://www.cambridge.org/core/journals/nagoya-mathematical-journal/article/triple-covers-of-k3-surfaces/503DD5B819E0D2DB94AF8CA7156BBDC6).

internal workspace review remains FAILED_UNCONFIRMED; its allowance was consumed earlier and not retried. No computation or Lean run was performed. Fixed S0, S6 support-complex, Hodge-S2, and the active Goal are unchanged.
