# DICKSON-HALF-SPIN / excess component in the transfer composition

This is a follow-up to the relative-transfer type correction. It identifies a concrete reason why the generic degree d_sigma alone does not verify the normalization 3/d_sigma or the desired composite R I.

## Hyperelliptic involution on the Prym curve

For generic X, C_X has equation
J^2=(t^2-4)F(X,D7(t)),
whose right side is squarefree of odd degree nine. Its smooth projective model is hyperelliptic of genus four, with unique point infinity and involution
iota(t,J)=(t,-J).

For every point z, the divisor of t-t(z) gives z+iota(z) equivalent to 2 infinity (with the usual doubled-point interpretation at a branch point). Therefore the Abel map based at infinity satisfies
a(iota(z))=-a(z).
Since j is obtained by applying the homomorphism phi=7I-k_X^*Nm_k to the Abel map,
j(iota(z))=-j(z).

## Excess locus

On a fixed generic fiber, consider the incidence locus
Z_X={(z0,z1,z2,z3) in C_X^4 : j(z0)=j(z1)+j(z2)+j(z3)}.
For every pair (z,a) in C_X x C_X, the tuple
(z0,z1,z2,z3)=(z,z,a,iota(a))
belongs to Z_X, because j(a)+j(iota(a))=0. The resulting family has dimension two: j is nonconstant on the curve, and the tuple records independently z and a.

The expected dimension of the inverse image of j(C_X) under sigma, if sigma were quasi-finite along that curve, is one (a curve inside a threefold has codimension two). Generic finiteness only guarantees zero-dimensional fibers over a dense open of P_X; it does not imply quasi-finiteness along this special curve. The exhibited C_X x C_X locus has dimension two and maps into j(C_X). Thus sigma is not finite along j(C_X), and the pullback/composition over that curve has excess dimension at least one. The same excess occurs in the relative total spaces over the generic point of the base.

## Consequence for the proposed coefficient

The integer d_sigma is the generic degree over a general point of P_X. It does not record the multiplicity or refined-Gysin contribution of the positive-dimensional locus above j(C_X). Therefore the expression
L=(3/d_sigma) sigma_* pr1^*
is type-correct on the open relative total spaces, but the value of j^*L cannot be inferred from d_sigma and symmetry alone. One must compute the refined intersection/correspondence composition, including this excess component and any boundary contributions in the chosen compactification.

In particular, this argument neither proves nor disproves that 3/d_sigma is the correct coefficient on the relevant transcendental summand. It shows exactly why a generic-degree calculation is insufficient. To verify R I=id on T(S0), the next obligation is to construct the compactified self-correspondence induced by j^*L, compute its action on the specific relevant H^2 subspace, and then compose with Gamma_alt and Psi.

No nonvanishing or Hodge-conjecture claim is made. The Goal remains OPEN.
