# DICKSON-HALF-SPIN / antisymmetric bridge lands in the relative Prym

Status: proved on the common smooth open of the displayed curve families; the compactified total-space Leray comparison remains OPEN.

## Models and maps

Let
[
Y: H^2=F(X,V^7+V^{-7}),\
S^{tw}: J^2=(t^2-4)F(X,D_7(t)),\
S': W^2=(u^2-4)F(X,u),
]
with
[
q(X,V,H)=(X,t=V+V^{-1},J=(V-V^{-1})H)
]
and the degree-seven family map
[
k(X,t,J)=(X,u=D_7(t),W=U(t)J),qquad U(t)=t^6-5t^4+6t^2-1.
]
These maps are defined on the smooth affine opens and extend as algebraic correspondences after resolving graph closures. The identities
[
D_7(V+V^{-1})=V^7+V^{-7},qquad
U(V+V^{-1})(V-V^{-1})=V^7-V^{-7}
]
give
[
(k\circ q)(X,V,H)
=(X,V^7+V^{-7},(V^7-V^{-7})H).
]

Let (r(X,V,H)=(X,\zeta_7V,H)), (A=r^*-(r^{-1})^*), and
[
\Gamma_{alt}=q_* A p^*
]
as in the common-cover construction.

## Norm-kernel calculation

Since (zeta_7^7=1), both (V^7+V^{-7}) and (V^7-V^{-7}) are invariant under (r). Hence
[
k\circ q\circ r=k\circ q
\quad\text{and}\quad
(k\circ q)_*r^*=(k\circ q)_*(r^{-1})^*.
]
Therefore, by functoriality of graph correspondences,
[
k_*\Gamma_{alt}
=(k\circ q)_*A p^*=0.
]
This is an exact vanishing of the composite correspondence on the common smooth open; graph-resolution boundary terms do not change the equality of the induced maps on the generic fiber cohomology.

For each smooth generic (X), the map (k_X:C_X\to C'_X) has degree seven, with (g(C_X)=4), (g(C'_X)=1). The rational kernel of the norm on (H^1) is the six-dimensional Prym subspace:
[
\ker(k_{X,*}:H^1(C_X,\mathbb Q)\to H^1(C'_X,\mathbb Q))
=H^1(P_X,\mathbb Q).
]
Consequently, on each smooth generic fiber the induced map from the genus-three source-fiber local system (R^1\pi_{0,*}\mathbb Q) lands in
[
\ker k_{X,*}=H^1(P_X,\mathbb Q).
]
This is the fiberwise Prym-image statement; it does not yet identify the relevant global (H^2) Leray summand of the compactified surfaces.

## Scope

- The calculation proves the norm-kernel condition by an explicit geometric invariance; it does not infer it from representation labels.
- It is a statement on smooth generic fibers / the common smooth open. It does not identify the full (H^2) of projective total spaces with (H^1) of the Prym local system.
- Boundary-supported classes, Leray extensions, and the fixed-model comparison needed to conclude (RI=I) on all of (T(S_0)) remain OPEN.
- It does not assert a Chow-level splitting or solve the Hodge conjecture.

internal workspace review status for the persistent task: FAILED_UNCONFIRMED; no retry was made.
