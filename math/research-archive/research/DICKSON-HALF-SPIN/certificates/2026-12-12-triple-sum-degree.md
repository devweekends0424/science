# DICKSON-HALF-SPIN / exact generic degree of the triple Prym sum

This computes the generic degree d_sigma in the candidate relative transfer for a generic smooth fiber X. The result uses only Jacobian, norm, and theta-divisor geometry; it does not compute the full transfer action.

Let C=C_X have genus four, let E=Cprime_X have genus one, let J=Jac(C), and write
i=k^*:E->J, n=Nm_k:J->E.
Then n i=[7]. The Prym A=ker(n)^0 has dimension three, and
phi=7I-i n:J->A
satisfies phi|A=[7] and ker(phi)^0=i(E).

## 1. Injectivity of i and connectedness of the norm kernel

If i had nontrivial kernel, n i=[7] shows that it would contain a nontrivial line bundle of order seven on E. The associated connected étale cyclic cover E'->E has degree seven. Triviality of its pullback to C means k lifts to E'. Since deg(k)=7, that lift would have degree one, forcing C to have genus one, contrary to g(C)=4. Thus i is injective.

The duality between norm and pullback implies that ker(n) is connected when i is injective (equivalently, the component group of ker(n) is dual to ker(i)). Hence ker(n)=A. Therefore
A intersect i(E)=i(E[7]),
which has order 7^2=49.

## 2. Number of connected components in ker(phi)

Let q:J->J/i(E) be the quotient. Since phi kills i(E), it factors as
J --q--> J/i(E) --phibar--> A.
The restriction q|A:A->J/i(E) is an isogeny with kernel A intersect i(E), so deg(q|A)=49. Since phi|A=[7]_A and dim(A)=3,
phibar composed with q|A=[7]_A,
deg([7]_A)=7^6,
and consequently deg(phibar)=7^6/49=7^4.
Thus every fiber of phi is a union of exactly 7^4 translates of the connected elliptic kernel i(E).

## 3. Theta intersection

The image W_3 of C^(3) in J is a theta divisor up to translation. Its restriction to i(E) has degree seven. Indeed, under the principal polarizations the dual of i=k^* is n=Nm_k, so the induced polarization on E is
i^* lambda_J i = lambda_E n i = [7] lambda_E.
A generic translate of i(E) therefore meets W_3 in seven points, counted with multiplicity. For a generic point of A, its phi-fiber consists of 7^4 such elliptic translates, none contained in W_3. Hence
deg(phi|W_3)=7^4*7=7^5.

## 4. Degree of sigma

The Abel addition map
a_3:C^3 -> W_3,  (z1,z2,z3) |-> [z1+z2+z3-3infinity]
has generic degree 3!=6: the quotient C^3->C^(3) has degree six on distinct triples, and C^(3)->W_3 is generically one-to-one because a generic degree-three divisor on a genus-four curve has h^0=1.

The candidate triple sum is exactly
sigma=phi composed with a_3.
Both factors are generically finite, so
d_sigma=deg(sigma)=6*7^5=100842.
Consequently the proposed scalar is
3/d_sigma = 1/(2*7^5),
and the previously computed contribution of the three cancellation surfaces is
12/d_sigma = 2/7^5 times I on H^1(C).

## 5. Scope

This fixes the generic degree and normalization numerically, conditional only on the stated generic smooth-fiber setup. It does not show that the full j^*L operator equals the cancellation-surface contribution: the expected-dimension incidence curves may add nonzero H^1 correspondences. It also does not prove compactified boundary compatibility or R I=id on T(S0).
