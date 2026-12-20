# DICKSON-HALF-SPIN / explicit tangent system and cancellation excess class

This certificate computes the Prym tangent system directly from the displayed degree-seven cover and evaluates the codimension-one excess contribution of the three cancellation surfaces on a generic fiber. It does not compute the remaining incidence components or the full operator j^*L.

## 1. Trace-zero canonical system

Fix generic X. Write
C: J^2=(t^2-4)F(X,D7(t)),
Cprime: W^2=(u^2-4)F(X,u),
k(t,J)=(u=D7(t), W=U(t)J),
where U(t)=t^6-5t^4+6t^2-1.
Both curves are smooth on the open X-locus already specified. Their genera are four and one.

The identities
D7'(t)=7U(t)
and
D7(t)^2-4=(t^2-4)U(t)^2
follow from t=V+V^(-1), D7(t)=V^7+V^(-7), and U(t)=(V^7-V^(-7))/(V-V^(-1)). Let omega=du/W, a nonzero holomorphic differential on the genus-one target. Then
k^*omega=7 dt/J.

A basis of H^0(C,K_C) is
dt/J, t dt/J, t^2 dt/J, t^3 dt/J.
The field trace on differentials satisfies
Tr_k(t^i dt/J)=(1/7)Tr_{C/Cprime}(t^i) omega.
The polynomial D7(T)-u is
T^7-7T^5+14T^3-7T-u.
Newton sums give Tr(1)=7, Tr(t)=0, Tr(t^2)=14, Tr(t^3)=0. Therefore the trace map H^0(C,K_C)->H^0(Cprime,K_Cprime) has kernel
W=span{t dt/J, t^3 dt/J, (t^2-2)dt/J}.
This is the cotangent subspace of the Prym A=ker(Nm_k)^0: it is the annihilator of the tangent line k^*Jac(Cprime) in Jac(C).

The three displayed sections have no common zero. At finite t, dt/J is nonzero as a local canonical frame, including at branch points, and the polynomials t, t^3, t^2-2 have no common root. At the unique point at infinity, ord(dt/J)=6 and ord(t^3 dt/J)=0. Thus W is basepoint-free and the Abel-to-Prym map j:C->A is an immersion everywhere.

## 2. Explicit tangent-direction map and degeneracy divisor

In the basis of W above, the tangent-direction map is
gamma:C->P^2,  z |-> [t(z):t(z)^3:t(z)^2-2].
It factors as C --t--> P^1 --g--> P^2, where
g([T:Z])=[T Z^2:T^3:(T^2-2Z^2)Z].
The three cubic forms have no common zero. For finite t,s, direct comparison of
[t:t^3:t^2-2]=[s:s^3:s^2-2]
shows either s=t or {s,t}={sqrt(2),-sqrt(2)}. The point at infinity has no additional preimage. Hence, for generic X, the divisorial part of the equal-tangent locus on C x C is exactly
Delta_C + Graph(iota),
where iota(t,J)=(t,-J). There are also finitely many pairs over the identified values t=±sqrt(2), but they have codimension two and do not affect the first Chern class on the surface C x C.

The two divisors occur with multiplicity one: away from the branch points of t and the finite singular fiber of g, the corresponding maps are unramified in the transverse direction. Generic X makes the four points over t=±sqrt(2) distinct from branch points.

## 3. Saturated excess quotient on a cancellation surface

On any one of the surfaces B_ij, identified with C_z x C_a, the normal differential to Phi^{-1}(0) is generically the map
E = pr_z^* T_C direct-sum pr_a^* T_C -> O^(3),
whose two line images are the tangent directions gamma(z) and gamma(a). It has rank two away from Delta_C union Graph(iota). Let S be its saturated rank-two image in O^(3). The determinant map det(E)->det(S) vanishes along those two divisors with multiplicity one, so
c1(S)=c1(E)+[Delta_C]+[Graph(iota)].
The rank-one torsion-free excess quotient Q=O^(3)/S consequently has
c1(Q)=6 eta_z + 6 eta_a - [Delta_C] - [Graph(iota)],
where eta_z=[point] x C and eta_a=C x [point], because deg(T_C)=2-2g=-6. Possible zero-dimensional singularities of Q do not change this divisor class.

## 4. Push to the input/output curve pair

For B23, the projection to (z1,z0)=(z,z) forgets a. Pushing c1(Q) cap [B23] gives
(6-1-1)[Delta_C]=4[Delta_C]:
eta_z is contracted and pushes to zero as a one-cycle; eta_a maps with degree one to the diagonal; Delta_C and Graph(iota) each map with degree one to the diagonal.

For B12 and B13, the projection (z1,z0) is the factor swap (a,z). The two eta terms push to product cycles, which act trivially on H^1(C). The remaining cycle is -Delta_C-Graph(iota). The hyperelliptic involution acts as -I on H^1(C), since its quotient is P^1 and H^1(P^1)=0. Thus these two displayed excess contributions act as zero on H^1(C).

Therefore the three clean excess surfaces contribute 4I on H^1(C) before the normalization in L, and contribute (12/d_sigma)I after multiplying by 3/d_sigma.

## 5. Scope

This is only the contribution of the three identified cancellation surfaces on a generic fiber. It is not the full refined incidence class: residual expected-dimension components of Phi^{-1}(0), intersections of excess strata, and compactification boundary terms may add further correspondences on H^1(C). Consequently this calculation does not establish that 3/d_sigma is the correct total normalization, does not determine d_sigma, and does not prove R I=id on T(S0).

The next decisive task is to rule out or classify any other excess-dimensional components of Phi^{-1}(0), then classify its residual expected-dimension components and compute all their induced correspondences. Goal status remains OPEN.
