# Reconstructed G2 internal split on the fixed Dickson K3

**Track:** DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001  
**Status:** `R I = id_T` is proved on rational transcendental cohomology for the explicitly reconstructed smooth-projective models and stated equivariant resolutions. This is not a Chow identity and does not supply G3.  
**Fixed target:** `S0: y²=x³+x+1+(x+2)D7(t)`, with `D7(t)=t⁷−7t⁵+14t³−7t`.

## 1. Fixed-model binding and common cover

Put `F(X,u)=X³+X+1+(X+2)u`. The target equation is exactly

`S0: y²=F(x,D7(t))`.

For the auxiliary variable `V`, set `t=V+V⁻¹`. The Dickson identity
`D7(V+V⁻¹)=V⁷+V⁻⁷` defines the common-cover surface

`Y: H²=F(X,V⁷+V⁻⁷)`.

The maps

`p:Y⇢S0, (X,V,H)↦(X,V+V⁻¹,H)`,

`q:Y⇢Stw, (X,V,H)↦(X,t=V+V⁻¹,J=(V−V⁻¹)H)`,

land on `Stw: J²=(t²−4)F(X,D7(t))`, since
`(V−V⁻¹)²=t²−4`. Both maps have generic degree two, with deck involutions
`a(V,H)=(V⁻¹,H)` and `b(V,H)=(V⁻¹,−H)`, respectively. The order-seven automorphism
`r(V,H)=(ζ7 V,H)` commutes with the defining equation and satisfies
`ara=r⁻¹=brb`.

On the open locus where the displayed curve fibers are smooth, these maps are finite morphisms of degree two. Resolve the induced rational maps on smooth projective surface models, equivariantly for the finite group actions. Their graph correspondences and their compositions are algebraic. Define

`A=r^*−(r⁻¹)^*`, `Γalt=q_* A p^*`.

This is a codimension-two correspondence from the fixed `S0` model to the chosen smooth model of `Stw`. No equality with an unrecovered historical certificate is asserted.

## 2. Relative Prym and Abel transfer

Write `a(X)=X³+X+1`, `b(X)=X+2`. Remove from the `X`-line the zeros of `b`, `a+2b`, and `a−2b`, obtaining a nonempty open `U`. For `X∈U`, let

`CX: J²=(t²−4)(a(X)+b(X)D7(t))`,

`C'X: W²=(u²−4)(a(X)+b(X)u)`.

The first right side has nine finite simple roots and odd degree, hence ten branch points and genus four; the second has three distinct finite roots and odd degree, hence four branch points and genus one. With `U7(t)=t⁶−5t⁴+6t²−1`, the identity
`D7(t)²−4=(t²−4)U7(t)²` gives a degree-seven map

`kX:CX→C'X, (t,J)↦(u=D7(t), W=U7(t)J)`.

The norm `Nm_k:Jac(C/U)→Jac(C'/U)` is surjective because
`Nm_k k*=[7]`. Thus `P=ker(Nm_k)^0` is an abelian scheme of relative dimension `4−1=3`; its total space over `U` has dimension four. The endomorphism `e=7I−k*Nm_k` maps into `P`, restricts to `[7]` on `P`, and is surjective onto it. The marked Abel map
`jX(z)=e([z−∞])` therefore has image generating `PX`.

The triple sum `σX:CX³→PX` is dominant: the tangent lines to `jX(CX)` span `Lie(PX)` because the Abel-induced Jacobian homomorphism onto `PX` is surjective in characteristic zero; three generic tangent directions can be chosen independent. Source and target both have dimension three, so `σX` is generically finite of positive degree `dσ`. After shrinking `U`, the relative map has the same generic degree. The map `(pr1,σ)` is generically finite onto its four-dimensional image in `Stw×Pbar`, so its reduced image closure is codimension two. Let `δ` be this map's generic degree onto that image; swapping the second and third curve factors shows `2|δ`. The correspondence realizing the operator below is the source-multiplicity pushforward `(3/dσ)(pr1,σ)_*[C_U³]`, equivalently `(3δ/dσ)` times the reduced image cycle after projective closure/resolution. It is not the unweighted reduced image. Its cohomological action on the common smooth open is

`L=(3/dσ) σ_* pr1^* : H²(Stw)→H²(Pbar)`.

With only `(3/dσ)` times the reduced image cycle, the action would instead be `(1/δ)L`; the multiplicity correction is recorded in `2026-12-14-g2-triple-abel-correspondence-multiplicity-correction.md`. The exact value of `δ` is unnecessary when using the source pushforward cycle.

For a smooth fiber, addition gives `σX*=Σ_i pr_i* jX*` on `H¹(PX)`. The projection formula gives `σX*σX*=dσ I`; symmetry under permutations of `CX³` makes the three summands equal. Hence

`3(σX* pr1*)jX*=dσ I`, and therefore `LX jX*=I` on `H¹(PX)`.

The map `kX qX` has coordinates
`u=V⁷+V⁻⁷`, `W=(V⁷−V⁻⁷)H`; it is invariant under `r`. Consequently
`(kX)＊(Γalt)X=(kX qX)＊ A pX*=0`, so `Γalt` lands in the Prym summand. It follows that

`j* L Γalt = Γalt`

on the relevant relative `H¹` local-system component.

## 3. Reverse operator and exact composition

On `H¹(CX)`, define

`C=(1/2)(p_X)_* (r^*+(r⁻¹)^*)p_X^*`,

equivalently by `(r^*+(r⁻¹)^*)p_X^*=p_X^* C`. The quotient by `r` has coordinates `(z=V⁷,H)` and equation `H²=F(X,z+z⁻¹)`; the further quotient by the induced involution `z↦z⁻¹` is rational. Thus the trivial `r`-character is absent on `p_X^*H¹(CX)`. The remaining eigenvalues of `C` are `ζ7^i+ζ7⁻i`, `i=1,2,3`, and satisfy

`m(C)=C³+C²−2C−I=0`.

With adjoints for the curve polarizations, `A†=−A`,
`(q_X)_* q_X^*=I+b^*`, and `b^* p_X^*=−p_X^*`. The dihedral relations yield

`Γ_X^†Γ_X = (p_X)_* (−A)(I+b^*)A p_X^* = −2(p_X)_* A²p_X^* = 4(4I−C²)`.

Set `P(C)=2I+C−C²`. Reduction modulo `m(C)` gives
`P(C)²=2C²−C+I` and `P(C)²(4I−C²)=7I`. Therefore

`Ψ=P(C)² Γalt†/28`

satisfies `ΨΓalt=I` on the smooth-fiber `H¹` local systems. Together with the Prym projection identity this gives

`R I = Ψ j* L Γalt = Ψ Γalt = I`

on the relative component.

## 4. Passage to the fixed transcendental part

All maps and correspondences above are relative over the same smooth `X`-open after the stated resolutions. Their fiberwise identities give the identity morphism on the induced `R¹` local-system composition on the source `S0` fibration. Here the Leray argument is applied only to this source surface fibration: the base `U` is an affine open curve, so `H²(U,R⁰)=0`; `H⁰(U,R²)` is generated by the algebraic fiber class; and the remaining degree-two Leray term is `H¹(U,R¹)`. A class in `T(S0)` is orthogonal to the algebraic fiber divisor, so its restriction has zero image in `H⁰(U,R²)` and lies in the `H¹(U,R¹)` term. The identity of local-system morphisms therefore gives `(RI−I)|_{T(S0)|_U}=0`.

No assertion is needed that all of `H²(Pbar)` lies in an `H¹(U,R¹)` term: `Pbar` has relative dimension three, and its `R²` can contain nonalgebraic classes. The argument uses only the composition's action on the source `S0` local system.

For the smooth projective source surface `S0`, the kernel of restriction to this open is supported on the omitted fibers and is generated in degree two by algebraic component classes. Since `RI−I` is algebraic, it preserves the transcendental part. A class in `T(S0)` in that kernel would be both algebraic and orthogonal to `NS(S0)`, hence zero. Therefore

`R I = id_{T(S0)}`

on rational transcendental cohomology for the fixed equation-defined K3 and the reconstructed models above.

## 5. Scope, dependencies, and supersession

- The identity is in cohomology, not in Chow groups.
- `Pbar` means the chosen smooth projective resolution of a compactification of the explicitly constructed relative Prym. Its identity with any separately named historical `Pbar` is not claimed.
- The proof uses the fixed equation/model identification, the characteristic-zero smooth-open construction, and equivariant resolution of the finite-group rational maps. It does not use a withdrawn OpenAI theorem.
- The earlier triple-Abel report's statement that `ΨΓalt` and `RI=id_T` remained open is superseded by the explicit adjoint/minimal-polynomial computation and Leray passage recorded in `2026-12-12-dickson-half-spin-reconstructed-ri-identity.md` and consolidated here.
- This closes the reconstructed **cohomological G2 internal split** only. It does not identify these formulas with an unrecovered historical certificate.
- G3 remains OPEN: no algebraic cycle on `S0×C+×C−` inducing the specified nonzero half-spin Hodge map has been constructed. G4 is therefore OPEN for algebraic cycles; a Hodge map's nonzero projection is not a cycle.
- Fixed `S0`, S6 research, support-complex, Hodge-S2, a separate project, and the persistent Goal status are unchanged.
- internal workspace review: `FAILED_UNCONFIRMED`, consumed earlier for this persistent Goal and not repeated.

## Source records

- `math/hodge/dickson-half-spin/reports/2026-12-12-dickson-half-spin-vgs-fixed-model-binding.md`
- `math/hodge/dickson-half-spin/reports/2026-12-12-dickson-half-spin-relative-prym-family-construction.md`
- `math/hodge/dickson-half-spin/reports/2026-12-12-dickson-half-spin-triple-abel-transfer-prym-projection.md`
- `math/hodge/dickson-half-spin/reports/2026-12-12-dickson-half-spin-reconstructed-antisymmetric-correspondence.md`
- `math/hodge/dickson-half-spin/reports/2026-12-12-dickson-half-spin-reconstructed-ri-identity.md`

Primary model source: van Geemen–Schütt, “On families of K3 surfaces with real multiplication,” *Forum of Mathematics, Sigma* 13 (2025), e2, §§4.5–4.8, https://arxiv.org/abs/2310.05196.
