# DICKSON-HALF-SPIN / reconstructed antisymmetric correspondence

Status: the README's candidate `Gamma_alt` is a well-defined algebraic
correspondence after equivariant resolution of the rational maps, and its
action on `H^{2,0}(S0)` is nonzero. This verifies the first internal arrow for
the reconstructed models. It does not establish the Prym transfer `L`, the
inverse identity `R I = id_T`, or the external half-spin cycle.

## Fixed model and common cover

Use the frozen surface

`S0: H^2 = F(X,D7(t))`,

where `F(X,u)=X^3+X+1+(X+2)u` and
`D7(t)=t^7-7t^5+14t^3-7t`. This is exactly the fixed Dickson equation after
renaming `(x,y)` as `(X,H)`.

On the common-cover model

`Y: H^2=F(X,V^7+V^-7)`,

put `t=V+V^-1`. The identity `D7(t)=V^7+V^-7` gives rational maps

`p:Y -> S0, (X,V,H) |-> (X,t,H)`,

`q:Y -> Stw, (X,V,H) |-> (X,t,J=(V-V^-1)H)`,

where `Stw: J^2=(t^2-4)F(X,D7(t))`. The equations follow from
`(V-V^-1)^2=t^2-4`. On the dense open where the coordinates are finite and
the displayed denominators do not vanish, each map has degree two.

The two involutions relevant to these maps are different:

`a(V,H)=(V^-1,H)` is the deck involution of `p`,

`b(V,H)=(V^-1,-H)` is the deck involution of `q`.

In particular, treating `a` and `b` as one involution would give an incorrect
trace-cancellation argument. They satisfy `b r b=r^-1` for
`r(V,H)=(zeta_7 V,H)`.

## Algebraic correspondence and its nonzero action

Resolve the rational maps equivariantly on smooth projective models. Their
graph correspondences, the graph difference `A=Gamma_r-Gamma_{r^-1}`, and
composition define

`Gamma_alt = q_* A p^* in CH^2(S0 x Stw)_Q`.

The correspondence codimension is two because both source and target are
surfaces. Let

`omega = dt wedge dX/H in H^{2,0}(S0)`.

On the common-cover dense open,

`p^*omega=(1-V^-2)dV wedge dX/H`.

With pullback convention `r^*f=f o r`,

`A p^*omega = (zeta_7-zeta_7^-1)(1+V^-2)dV wedge dX/H`,

which is not the zero rational two-form. Since `b^*p^*omega=-p^*omega` and
`b^*A=-A b^*`, the form `A p^*omega` is `b`-invariant. On the smooth finite degree-two locus, `q` is the quotient by `b`; hence the
trace-pullback identity on holomorphic two-forms is

`q^* q_* (A p^*omega)=(1+b^*)(A p^*omega)=2 A p^*omega`.

Therefore `q_* A p^*omega` is nonzero. Equivalently, the induced Hodge map
`Gamma_alt*:H^{2,0}(S0)->H^{2,0}(Stw)` is nonzero. Algebraic correspondences
between smooth projective surfaces preserve the transcendental orthogonal
complements, so this gives a nonzero algebraic map on the transcendental
Hodge structures as well.

## Evidence boundary

- Fixed-model equation binding for `S0`: `PROVED` by direct coefficient match.
- Common-cover identities and generic degrees of `p,q`: `PROVED` on the
  stated dense open; graph correspondences are defined after resolution.
- Algebraicity and codimension of this reconstructed `Gamma_alt`: `PROVED`.
- Nonzero action on `H^{2,0}` and hence on the transcendental part:
  `PROVED` under the stated smooth projective resolutions.
- Equality with any separately named historical certificate:
  `UNKNOWN`; the README explicitly says these formulas were reconstructed
  from conversation and are not recovered accepted certificates.
- Prym transfer `L`, its normalization, `Psi`, and `R I=id_T`: `OPEN`.
- External cycle on `Pbar x B` with nonzero half-spin projection: `OPEN`.

No S6 research, support-complex, Hodge-S2, or a separate project Goal or file was changed.
No heavy computation or Lean run was performed. The persistent-task internal workspace
review allowance had already been consumed before this report; a later
duplicate wrapper invocation returned `FAILED_UNCONFIRMED` with request ID
`internal workspace-2b203cbf950a4a8991254b0031ee5922`. It was not retried.
