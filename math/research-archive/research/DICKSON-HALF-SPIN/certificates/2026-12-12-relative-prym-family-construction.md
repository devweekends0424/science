# DICKSON-HALF-SPIN / reconstructed relative Prym family

Status: the README's degree-seven curve map defines a smooth genus-four to
genus-one cover over an explicit nonempty open of the fixed base, and its
relative Prym identity component has relative dimension three. The Abel map
formula lands surjectively in that Prym. This does not prove that the proposed
triple Abel sum is generically finite, construct the transfer `L`, or prove
`R I=id_T`.

## Explicit open family over the fixed `X`-line

Write `a(X)=X^3+X+1`, `b(X)=X+2`, and
`F(X,u)=a(X)+b(X)u`. Let `U` be the complement in `A^1_X` of the zero sets
of `b(X)`, `a(X)+2b(X)`, and `a(X)-2b(X)`. This is nonempty because these are
nonzero polynomials. For each `X in U`, define smooth projective curve
models from

`C_X: J^2=(t^2-4)(a(X)+b(X)D7(t))`,

`C'_X: W^2=(u^2-4)(a(X)+b(X)u)`.

The degree-nine polynomial on the right for `C_X` has seven simple roots from
`D7(t)=-a/b`, the distinct roots `t=±2`, and odd degree, so infinity is the
tenth branch point. Simplicity follows because the critical values of `D7`
are `±2`, while `-a/b` avoids those values on `U`; the two roots `±2` are not
roots of the other factor because `a±2b` do not vanish. Thus `C_X` is
hyperelliptic of genus four. The cubic on the right for `C'_X` has the three
distinct roots `u=±2,-a/b` and branch at infinity, so `C'_X` has genus one.

Set `U7(t)=t^6-5t^4+6t^2-1`. The Dickson identity

`D7(t)^2-4=(t^2-4)U7(t)^2`

gives a morphism on the smooth projective models

`k_X:C_X -> C'_X, (t,J) |-> (u=D7(t), W=U7(t)J)`.

The function-field degree is seven, since `u=D7(t)` has degree seven and
`J=W/U7(t)` generically recovers `J` after choosing `t`. Riemann–Hurwitz gives
total ramification `2g(C_X)-2-7(2g(C'_X)-2)=6`.

## Relative Prym and Abel map

Over `U`, the smooth curve families have relative Jacobians and the norm
homomorphism

`Nm_k:Jac(C/U)->Jac(C'/U)`.

Define `P=ker(Nm_k)^0`, the identity component. The norm is surjective (the
curve map has a section on Jacobians up to multiplication by seven, since
`Nm_k k^*=[7]`), so `P` is an abelian scheme of relative dimension
`g(C_X)-g(C'_X)=3`. Its total space has dimension `1+3=4` over `U`.

The homomorphism

`e=7I-k^*Nm_k:Jac(C/U)->Jac(C/U)`

lands in `ker(Nm_k)`, because `Nm_k k^*=[7]`. Since its image is connected,
it lands in `P`. For `z in P`, `e(z)=7z`; multiplication by seven is
surjective on every Prym fiber, so `e` is surjective onto `P`. With the
section at infinity, the displayed Abel map `j_X(p)=e([p-infinity])` is
therefore a concrete algebraic map from `C_X` into `P_X` whose generated
subgroup is all of `P_X`.

## Compactification and remaining interface

The relative Prym over `U` is an algebraic variety of dimension four. In
characteristic zero it admits a projective compactification and a smooth
projective resolution; call one such resolution `Pbar`. This establishes a
candidate compactification, not a canonical compactification or an
identification with a separately specified historical `Pbar`.

Still open: prove the triple relative Abel-sum map to `Pbar` is dominant and
generically finite; compute its degree with the precise source/target models;
define the induced codimension-two correspondence from `Stw` to `Pbar`; and
verify the proposed transfer normalization and inverse on `T(S0)`. No
cohomological identity is promoted to a Chow identity.

## Status

- Explicit smooth open family and genus calculation: `PROVED`.
- Degree-seven map, norm, relative Prym dimension, and Abel map landing and
  surjectivity: `PROVED` for the reconstructed family over `U`.
- A smooth projective compactification exists: `PROVED` in characteristic
  zero; its identification with the Goal's `Pbar`: `UNKNOWN`.
- Triple Abel sum degree, `L`, `Psi`, and `R I=id_T`: `OPEN`.
- External half-spin cycle and its projected nonvanishing: `OPEN`.

No Hodge-S2, S6 research, support-complex, or a separate project work was changed. No
heavy computation or Lean run was performed. internal workspace review remains consumed
for this persistent task and was not rerun in this continuation.
