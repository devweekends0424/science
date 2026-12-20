# DICKSON-HALF-SPIN / three cancellation loci in the transfer incidence

This refines the excess-locus audit by recording all three immediate cancellation subvarieties and their projections. It does not compute the refined Gysin class.

Fix a generic X and write C=C_X, A=P_X. The incidence locus governing the composition of the relative transfer with j^* is
Z={(z0,z1,z2,z3) in C^4 : j(z0)=j(z1)+j(z2)+j(z3)}.
The hyperelliptic involution iota satisfies j(iota(z))=-j(z).

There are at least three distinct two-dimensional subvarieties in Z:

1. B23={(z,z,a,iota(a)) : z,a in C}. Under the projection to the distinguished source/output pair (z1,z0), its image is the diagonal Delta_C; the parameter a is contracted.
2. B12={(z,z,a,iota(a)) with coordinates reordered as (z0,z1,z2,z3)=(z,a,iota(a),z) : z,a in C}. Its projection (z1,z0)=(a,z) is all of C x C.
3. B13={(z0,z1,z2,z3)=(z,a,z,iota(a)) : z,a in C}. Its projection (z1,z0)=(a,z) is also all of C x C.

Each satisfies the incidence equation directly. The parameterizations are injective on the displayed coordinates, so each has dimension two, while the expected dimension of Z is one.

The projection behavior means that no conclusion about the action on H^1(C) follows from support dimensions alone. B23 can contribute through the diagonal after its excess direction is intersected. B12 and B13 map onto C x C; their refined divisor classes could contain nontrivial correspondence components, and cannot be discarded as product classes without computing the excess bundle and its degeneracy corrections.

For a refined-intersection calculation, one must specify the compactified incidence morphism, the normal-cone/excess bundle on each B_ij, intersections among the B_ij, and boundary components. The current formulas do not supply these data. The generic degree d_sigma does not determine those classes.

This records support-level geometry only. It does not prove an H^1 action, a scalar, R I=id, or a nonzero transcendental split. The Goal remains OPEN.
