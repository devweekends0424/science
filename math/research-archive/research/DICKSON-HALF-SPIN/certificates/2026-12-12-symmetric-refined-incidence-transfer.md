# DICKSON-HALF-SPIN / symmetric refined-incidence transfer identity

Status: proved on each smooth geometric fiber; total-space compactification and the full G2 inverse remain open.

## Statement

Let (C) be a smooth projective curve, (A) an abelian variety, and (j:C\to A) a morphism. Let
(sigma:C^3\to A) be a proper dominant generically finite morphism of degree (d), invariant under permutations of its three factors. Form
[
Z=C\times_{A} C^3
=\{(z_0,z_1,z_2,z_3):j(z_0)=\sigma(z_1,z_2,z_3)\}
]
and let ([Z]^{\mathrm{ref}}\in CH_1(C^4)) be the refined pullback of the diagonal (equivalently, the refined zero-section intersection for (j(z_0)-\sigma(z_1,z_2,z_3))). This is a dimension-one cycle class even when the ordinary fiber product has excess components.

For (i=1,2,3), define the correspondence operator on (J(C))
[
T_i=(p_0)_*(p_i)^*,
]
with the cycle class ([Z]^{\mathrm{ref}}), componentwise on normalizations and extended linearly. Here (p_i) are the four projections of (C^4), and pullback/norm are the usual maps between Jacobians of smooth projective curves.

Suppose the equality in (A) holds on the incidence support:
[
j\circ p_0=j\circ p_1+j\circ p_2+j\circ p_3.
]
Then
[
T_i\circ j^\vee=\frac d3 j^\vee
\quad (i=1,2,3),
]
where (j_*:J(C)\to A) is induced by (j), (j^\vee:A^\vee\to J(C)) is its dual, and (d=\deg(\sigma)). In particular, after identifying the Prym subspace with (\operatorname{im}(j^\vee)), the normalized single-coordinate transfer
[
\frac3d\,T_1
]
is the identity on that subspace.

## Proof

The refined fiber-product class is invariant under (S_3) permuting (z_1,z_2,z_3): the defining map (j-\sigma), the diagonal Gysin class, and the refined pullback are all equivariant. Thus the three induced operators (T_i) are equal.

For any irreducible curve component of a representative of ([Z]^{\mathrm{ref}}), pass to its normalization (D). Write (f_i:D\to C) for the four projection maps. The equality of maps to (A) gives an equality of homomorphisms (J(D)\to A):
[
j_*\, (f_0)_* = j_*\,(f_1)_*+j_*\,(f_2)_*+j_*\,(f_3)_*.
]
Dualizing and then composing with ((f_0)_*) gives
[
\deg(f_0)\,j^\vee
=\sum_{i=1}^3 (f_0)_*(f_i)^*j^\vee.
]
The formula also holds for constant (f_0), with degree zero. Summing over components with their refined-cycle multiplicities yields
[
d\,j^\vee=\sum_{i=1}^3 T_i j^\vee.
]
Indeed, proper base change for refined Gysin and (sigma_*[C^3]=d[A]) give
[
(p_0)_*[Z]^{\mathrm{ref}}=j^!\sigma_*[C^3]
=d[C],
]
so the total weighted degree of the (f_0)'s is (d). Since (T_1=T_2=T_3), each is (d/3) on (operatorname{im}(j^\vee)). This proves the claim over rational coefficients.

## Application to the candidate Prym transfer

On a smooth fiber (X) of the Dickson family, take (C=C_X), (A=P_X), and
[
j(z)=(7I-k^*\operatorname{Nm}_k)[z-\infty],\qquad
\sigma=\phi\circ a_3,quad
\phi=7I-k^*\operatorname{Nm}_k.
]
The equality defining the incidence is exactly (j(z_0)=j(z_1)+j(z_2)+j(z_3)). The source and target are projective on this fiber, (sigma) is symmetric, and the recorded degree certificate gives (d=d_\sigma=6\cdot7^5=100842). Therefore the single-coordinate transfer normalized by (3/d_\sigma) is the identity on the Prym subspace of (H^1(C_X,\mathbb Q)). This argument includes the three excess cancellation loci and all residual incidence components in one refined class; it does not need a separate count of residual points.

## Scope and remaining obligations

- This proves the generic smooth-fiber (H^1) transfer identity, assuming the cited degree certificate's generic-smooth setup and the stated Prym identification.
- It does not by itself prove a global identity on (H^2) of smooth projective total-space compactifications. One must still bind the relative correspondence over a common smooth open, identify its Leray/parabolic (H^1) summand with the target transcendental subspace, and account for boundary-supported terms.
- It does not prove that the antisymmetric bridge (Gamma_{\rm alt}) has the required image or that the proposed (Psi) is its inverse on (T(S_0)). Thus (RI=\mathrm{id}_T), the G2 bridge, and the original Goal remain OPEN.
- No Chow-group identity is asserted. The identity here is an identity of induced Jacobian/Hodge operators on the Prym subspace of a smooth fiber.
- The argument is algebraic and uses no numerical computation.

## Dependencies

- [Exact generic degree of the triple Prym sum](2026-12-12-triple-sum-degree.md), which records (d_\sigma=100842).
- [Explicit excess class](2026-12-12-explicit-excess-class.md), for the candidate Prym tangent subspace and its geometric identification.
- [Excess-component exhaustion](2026-12-12-excess-component-exhaustion.md), retained as an independent geometric audit; it is not needed for the symmetric refined-cycle identity itself.

internal workspace review status for the persistent task: FAILED_UNCONFIRMED; no retry was made.
