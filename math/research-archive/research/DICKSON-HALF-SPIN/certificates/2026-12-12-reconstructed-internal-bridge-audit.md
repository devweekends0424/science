# DICKSON-HALF-SPIN / reconstructed internal bridge audit

Status: PARTIAL CERTIFICATE. The model binding and generic curve-cover identities below follow from the displayed equations. The claimed cohomological splitting and the transfer/inverse remain OPEN. This is not a Hodge-conjecture result.

Input: `research/DICKSON-HALF-SPIN/README.md`, pinned commit
`[内部の識別子は省略]`.
That README explicitly labels its formulas reconstructed candidates, not accepted certificates.

## 1. Fixed-model binding

Write
[
F(X,u)=X^3+X+1+(X+2)u,qquad
D_7(t)=t^7-7t^5+14t^3-7t.
]
The fixed target is
[
S_0: y^2=x^3+x+1+(x+2)D_7(t).
]
The candidate README equation (H^2=F(X,D_7(t))) is exactly this affine equation under the variable renaming ((x,y)=(X,H)). Thus the displayed open models are identical, not merely birational. This statement alone does not identify choices of smooth projective compactification; for smooth projective K3 models, a birational map would extend to an isomorphism, but that compactification comparison is not needed for equality of the affine equations.

## 2. Common cover and maps

On the open set (V
e0), define
[
Y: H^2=F(X,V^7+V^{-7}),qquad t=V+V^{-1}.
]
The Dickson/Chebyshev identity (D_7(V+V^{-1})=V^7+V^{-7}) gives maps
[
p:Ydashrightarrow S_0,quad (X,V,H)mapsto(X,t,H),
]
and
[
q:Ydashrightarrow S^{tw},quad
(X,V,H)mapsto (X,t,J=(V-V^{-1})H),
]
where (S^{tw}:J^2=(t^2-4)F(X,D_7(t))). The second equation follows from
((V-V^{-1})^2=t^2-4).

Over the generic point of either target open model, (V) satisfies
(V^2-tV+1=0). The two roots are generically distinct, and the displayed (H) (for (p)) or (J) (for (q)) is then fixed. Hence both maps are dominant and generically degree two. They are rational maps on the displayed open models; after choosing smooth projective resolutions, graph closures give algebraic correspondences. No claim is made that the unresolved rational maps are morphisms everywhere.

The automorphism (r(V)=zeta_7V), (Hmapsto H), preserves (Y), since (V^7+V^{-7}) is invariant. Therefore (A=r^*-(r^{-1})^*) is an algebraic correspondence on a smooth projective resolution of (Y). Composing graph correspondences for (p,r,q) defines an algebraic codimension-two correspondence from (S_0) to (S^{tw}) whose induced cohomology map is (q_* (r^*-(r^{-1})^*)p^*), with the usual resolution/graph convention. This proves algebraicity of the candidate operation after resolution. It does **not** prove that it is nonzero on (T(S_0)), lands in the asserted Prym component, or gives an isomorphism/splitting there.

## 3. Degree-seven curve cover and Prym dimension

For generic (X), let
[
C_X: J^2=(t^2-4)F(X,D_7(t)),qquad
C'_X: W^2=(u^2-4)F(X,u),
]
and set (U(t)=t^6-5t^4+6t^2-1). The identity
[
D_7(t)^2-4=(t^2-4)U(t)^2
]
follows by substituting (t=V+V^{-1}), where
(U(t)=(V^7-V^{-7})/(V-V^{-1})). Thus
[
k_X:C_X	o C'_X,quad (t,J)mapsto(D_7(t),,U(t)J)
]
respects the equations. For generic (X), the degree-seven polynomial (D_7(t)-u) is separable, and (J=W/U(t)) is determined over the generic point, so (k_X) has degree seven.

Let (u_0=-(X^3+X+1)/(X+2)). On the nonempty open set where (X
e-2), (u_0
epm2), and (D_7(t)-u_0) has distinct roots, the source and target hyperelliptic polynomials are squarefree of degrees nine and three. Their smooth projective models have genera four and one: the source polynomial has degree nine, and the target polynomial `((u^2-4)F(X,u))` has degree three. Therefore `dim ker(Nm_{k_X})^0=4-1=3`, and the generic Prym fiber has dimension three.

The norm is defined on Jacobians of the smooth projective curve models; its connected kernel is an abelian subvariety. The formula ((7I-k_X^*mathrm{Nm}_{k_X})[z-infty]) lies in this kernel because (mathrm{Nm}circ k^*=[7]). For a squarefree odd-degree model, the point at infinity gives a section over a possibly smaller open subset of the (X)-line. These statements construct the fiberwise Abel-to-Prym map on that open set; they do not provide a smooth projective total compactification or a global cycle on it.

## 4. Definite type obstruction in the proposed transfer

For the displayed curve cover, (g(C_X)=4), (g(C'_X)=1), so the Prym fiber has dimension three. The triple fiber product (C_X^3) has dimension three, and its triple Abel sum to the Prym has source and target dimensions both three. A dominant such map could be generically finite, but dominance and its degree are not supplied by the README and do not follow merely from the definition. More seriously, the proposed expression
[
L=(3/d_sigma),sigma_*,mathrm{pr}_1^*
quad	ext{“on }H^2	ext{”}
]
has no specified source class, source/target varieties, or map to/from the (S_0) transcendental space. A proper map (C_X^3	omathrm{Prym}_X) between threefolds preserves cohomological degree under pushforward, but (mathrm{pr}_1^*) starts from (H^2(C_X)), not from the stated (T(S_0)). The relative total spaces also change dimensions by the base dimension and still require an explicit typed input. Consequently (L), (I=LGamma_{m alt}), and (RI) are not yet well-typed from the candidate data. No identity (RI=mathrm{id}_{T(S_0)}) can be checked until those maps and carriers are defined.

## 5. Remaining obligations

1. Specify the actual global relative Prym carrier, its smooth projective compactification (or a resolution sufficient for the cycles), and all maps with source/target.
2. Give the precise triple Abel-sum morphism and prove dominance/generic finiteness if a degree (d_\sigma) is to be used.
3. Define (L) as a correspondence with correct codimension and state its exact action on (H^2); the present (mathrm{pr}_1^*) formula does not bind to (T(S_0)).
4. Define (C), the adjoint (Gamma_{\rm alt}^\dagger), and the carrier of (Psi); prove the claimed cohomological scalar identity with the polarization and Tate twists fixed.
5. Prove that the correspondence action on the transcendental part is nonzero and has the asserted image. Algebraicity of the graph composition alone does not imply this.
6. Only after these are resolved, test (RI=mathrm{id}_{T(S_0)}) in cohomology. No Chow-level identity is asserted.

No S6, Hodge-S2, or a separate project artifacts were changed. No heavy computation was run. The persistent Goal remains ACTIVE/OPEN. The previously consumed internal workspace review remains `FAILED_UNCONFIRMED`; it was not repeated.
