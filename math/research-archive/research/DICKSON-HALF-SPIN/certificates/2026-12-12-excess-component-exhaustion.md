# DICKSON-HALF-SPIN / exhaustion of excess-dimensional incidence components

This uses the explicit tangent map and generic injectivity established in [the explicit excess-class certificate](2026-12-12-explicit-excess-class.md). It classifies every component of the generic-fiber incidence with dimension at least two. It does not classify the remaining one-dimensional components.

Fix generic X, C=C_X, A=P_X, and
Phi:C^4 -> A,
Phi(z0,z1,z2,z3)=j(z0)-j(z1)-j(z2)-j(z3).
Let Z=Phi^(-1)(0). The tangent map gamma:C->P^2 is the composite of the degree-two t-map and
g([T:Z])=[T Z^2:T^3:(T^2-2Z^2)Z].
The three cubic forms are independent and basepoint-free, so g has nondegenerate plane-cubic image: its image degree times its generic degree is three, and the image is not a line. Thus g is birational onto that cubic. A generic gamma-value has exactly two preimages on C, z and iota(z). The only additional equal-direction pairs come from the finite node fiber over t=+sqrt(2), -sqrt(2).

The map j is generically injective. If two general points have the same j-image, then over a smooth point of the image curve their tangent directions agree, so gamma(z)=gamma(w). For general z this forces w=z or w=iota(z). The latter would imply 2j(z)=0 and occurs only finitely often because j is nonconstant.

## Rank criterion

Let Z0 be an irreducible component of Z of dimension at least two and take a smooth general point. Since Phi is constant on Z0, rank(dPhi) <= 4-dim(Z0) <= 2. Each of the four differential columns is nonzero because j is an immersion. Their projective directions gamma(zi) therefore lie on a projective line in P^2. A line meets the plane cubic gamma(C) in at most three distinct points, so some pair of the four directions is equal.

At a general point of a positive-dimensional component, this pair is not one of the finite node pairs. Its coordinates then satisfy z_j=z_i or z_j=iota(z_i). We inspect the signs in Phi.

## Pair cases

### Two right-hand coordinates

Suppose i,j are among {1,2,3}.

- If z_j=iota(z_i), their terms cancel. The equation reduces to j(z0)=j(zk), where k is the remaining right-hand index. Generic injectivity gives z0=zk. These are exactly the three cancellation surfaces B_ij.
- If z_j=z_i, the equation reduces to j(z0)-2j(z_i)-j(zk)=0 on the threefold with coordinates (z0,z_i,zk). A two-dimensional component would force the differential rank of this restricted map to be at most one. Its three nonzero columns would then have the same projective direction gamma. Since gamma is generically finite onto a curve, triples with all three directions equal have dimension at most one. This case cannot produce a surface.

### One left-hand and one right-hand coordinate

Suppose i=0 and j is among {1,2,3}.

- If z_j=z0, the terms cancel. The remaining equation is j(zk)+j(zl)=0. Since j(iota(z))=-j(z) and j is generically injective, this forces zl=iota(zk) generically. Again this is one of B_12, B_13, B_23.
- If z_j=iota(z0), the relation becomes 2j(z0)-j(zk)-j(zl)=0 on a threefold. A surface component would force all three tangent directions gamma(z0), gamma(zk), gamma(zl) to agree generically. This locus has dimension at most one, so it cannot be a surface.

The exceptional equal-direction pairs over t=+sqrt(2), -sqrt(2) fix two coordinates to finite sets. The remaining equation is a fiber of a nonconstant map C x C -> A; such a fiber cannot have dimension two. Thus these pairs also cannot support an excess surface.

## Conclusion

Every component of Z of dimension at least two is one of the three cancellation surfaces already identified. There are no further excess-dimensional components on the generic fiber. Their generic excess rank is one, and their combined clean excess contribution on H^1(C) is the previously computed (12/d_sigma)I.

The remaining refined-incidence terms have expected dimension one. Their induced correspondences, plus degeneration and compactification-boundary terms, remain to be computed. No conclusion about the full j^*L or R I=id follows; the Goal remains OPEN.
