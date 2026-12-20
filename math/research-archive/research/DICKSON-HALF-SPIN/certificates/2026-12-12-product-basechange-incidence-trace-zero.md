# DICKSON-HALF-SPIN / product-base-change incidence cycle has zero T action

Status: an explicit natural surface candidate is constructed, but its correspondence action on T(S0) vanishes. This eliminates the full product-base-change incidence cycle only.

## Construction of the candidate surface

Use the fixed affine equation
\[
S_0:\quad y^2=F(x,D_7(t)),\qquad
F(x,u)=x^3+x+1+(x+2)u,\quad
D_7(t)=t^7-7t^5+14t^3-7t.
\]
The projection to (x,t) is generically a double cover with deck involution
\[
\iota(x,t,y)=(x,t,-y).
\]
On the smooth K3 model its holomorphic two-form is represented on this affine open by
\[
\omega=\frac{dx\wedge dt}{y},
\]
so \(\iota^*\omega=-\omega\).

Let \(a:C_+\to\mathbb P^1_x\) and \(b:C_-\to\mathbb P^1_t\) be any nonconstant finite maps from the fixed smooth projective curve carriers. Put \(B=C_+\times C_-\). Form the base-change surface
\[
D=\operatorname{Norm}\bigl(S_0\times_{\mathbb P^1_x\times\mathbb P^1_t} B\bigr),
\]
and resolve it to a smooth projective surface \(\widetilde D\). It has generically finite maps
\[
[ローカルパス省略] D\to S_0,\qquad [ローカルパス省略] D\to B.
\]
On the common dense open, its equation is
\[
w^2=F(a(s),D_7(b(r))).
\]

This is a codimension-two cycle candidate
\[
Z=(p,g)_*[\widetilde D]\in CH^2(S_0\times B)_{\mathbb Q},
\]
with the usual rational multiplicity if the map to its image is not birational.

## Connectedness of the base-change cover

The affine branch curve \(F(x,D_7(t))=0\) is reduced: as a cubic in \(x\) over \(\mathbb C(t)\), its discriminant
\[
-4(1+D_7(t))^3-27(1+2D_7(t))^2
\]
is not identically zero. It has a component dominating both \(\mathbb P^1_x\) and \(\mathbb P^1_t\). Otherwise all its components would be vertical or horizontal and the polynomial would factor as \(A(x)B(t)\); that contradicts its \(x^3\)-coefficient being 1 together with its nonconstant \(t\)-dependence.

The branch locus of \(a\times b:B\to\mathbb P^1_x\times\mathbb P^1_t\) is a union of vertical and horizontal fibers. At the generic point of a mixed branch component the product map is étale, so its pullback still has odd multiplicity one. Therefore \(F(a(s),D_7(b(r)))\) is not a square in \(\mathbb C(B)\), and the double cover \(D\to B\) is connected. Its deck involution \(\delta\) satisfies
\[
g\circ\delta=g,\qquad p\circ\delta=\iota\circ p.
\]

## Trace cancellation

The action of \(Z\) on cohomology is, up to its nonzero rational cycle multiplicity,
\[
Z_*(\alpha)=g_*p^*\alpha.
\]
Using functoriality of proper pushforward, \(g_*\delta_*=g_*\), and the anti-invariance of \(\omega\), we obtain
\[
g_*p^*\omega
=g_*\delta_*\delta^*p^*\omega
=g_*\delta_*p^*\iota^*\omega
=-g_*p^*\omega.
\]
Over \(\mathbb Q\), this gives \(Z_*(\omega)=0\). Thus \(Z_*\) has zero \(H^{2,0}\)-component. Since \(T(S_0)\) is a simple rational Hodge structure, any nonzero Hodge morphism out of it is injective and cannot kill its nonzero \(H^{2,0}\) line. Consequently
\[
Z_*|_{T(S_0)}=0.
\]
In particular its projection to the required half-spin mixed summand is zero, regardless of the chosen projectors on the two curve factors.

## Scope and next obligation

- The full incidence surface obtained by pulling the double cover \(S_0\to\mathbb P^1_x\times\mathbb P^1_t\) back along a product of curve covers is an explicit G3 candidate, but its half-spin action vanishes by deck-trace cancellation.
- Every cycle supported on this same connected fiber product is a rational multiple of its fundamental surface, so changing its scalar or resolving it cannot fix the vanishing.
- This does not rule out other surfaces \(D\) with generically finite maps to \(S_0\) and \(C_+\times C_-\). A successful producer must avoid being the full pullback incidence cycle for this double-cover quotient, or supply a genuinely different geometric correspondence.
- The fixed carriers and fixed \(S_0\) were not changed. No general impossibility claim is made.

The cited model is the fixed Dickson equation; the G2 common-cover certificate is not used in this calculation. internal workspace review remains FAILED_UNCONFIRMED; the persistent-task allowance was already consumed and was not retried.
