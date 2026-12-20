# DICKSON-HALF-SPIN / genus-three fibration base-change cannot dominate the curve product

Status: candidate-specific G3 obstruction. Every finite base change of the fixed genus-three fibration fails the necessary dominance to C+×C-. This does not rule out other generically finite surfaces over S0.

## Setup

Rewrite the fixed surface on x≠−2 as
\[
S_0:\quad y^2=(x+2)(D_7(t)+q(x)),\qquad
q(x)=x^2-2x+5-\frac9{x+2}.
\]
The map q:P1_x→P1_q is nonconstant and finite. After the finite double base change z²=x+2, setting w=y/z gives the genus-three family
\[
C_{q(z^2-2)}:\quad w^2=D_7(t)+q(z^2-2).
\]

Take any finite cover h:C_+\to P1_x from the fixed positive-genus curve carrier, and let D_h be a smooth projective resolution of the base change of S0 along h. The projection gives a fibration D_h→C_+ whose smooth generic fiber is the corresponding genus-three curve.

## Monodromy has no fixed vectors after any finite base change

For C_q:w²=D7(t)+q, at q=0 the seven finite branch points are β_i=2cos((2i−1)π/14), i=1,…,7, and the critical points c_k=2cos(kπ/7) satisfy D7(c_k)=2(−1)^k. Since c_k lies between β_k and β_{k+1} and D7''(c_k)=−49(−1)^k/(2sin²(kπ/7))≠0, q=2 and q=−2 give simple collisions of the alternating adjacent pairs (β1,β2),(β3,β4),(β5,β6) and (β2,β3),(β4,β5),(β6,β7), respectively. Their vanishing cycles δ1,…,δ6 form the standard hyperelliptic chain basis. The odd/even cross-intersection block is
\[
M=\begin{pmatrix}1&0&0\\1&1&0\\0&1&1\end{pmatrix},\qquad \det M=1,
\]
and in the (A,B) coordinates the logarithms are
\[
N_+=\begin{pmatrix}0&M\\0&0\end{pmatrix},\qquad
N_-=\begin{pmatrix}0&0\\-M^T&0\end{pmatrix}.
\]
Thus ker(N_+)={(a,0)} and ker(N_−)={(0,b)}. Pullback by a finite map multiplies each local logarithm by its positive ramification index and leaves these kernels unchanged.

For any further finite cover of C_+, the composite map to the q-line remains nonconstant and surjective, hence the pulled-back family still has monodromies above both q=2 and q=−2. Its H¹ local system therefore has no nonzero global invariant vector. If the initial cover does not contain z=√(x+2), pass to that finite double cover first; invariant vectors for the original monodromy would remain invariant after restriction to a finite-index subgroup, so the same vanishing holds before that auxiliary base change as well.

The local fixed-equation report 2026-12-12-dickson-half-spin-relative-jacobian-albanese-obstruction.md contains the same collision audit; no S6 detector or conclusion is imported.

## No second map to a fixed positive-genus curve

Suppose a morphism f:D_h→C_- restricts nonconstantly to the generic genus-three fiber. Each such restriction induces an injective pullback
\[
H^1(C_-,Q)\longrightarrow H^1(C_{q(z^2-2)},Q).
\]
Because f is defined on the total family, these maps form a morphism from a constant local system. Their image consists of monodromy-invariant vectors, contradicting the vanishing above. Thus every f:D_h→C_- is constant on the generic fiber.

The generic fibers of D_h→C_+ are connected, so a morphism constant on them factors through the base curve C_+. Consequently the combined map
\[
D_h\longrightarrow C_+\times C_-
\]
has image of dimension at most one and is not dominant. By the dominant-surface reduction, D_h cannot support a successful half-spin cycle.

## Scope / next obligation

- Every surface obtained only by finite base change of this genus-three fibration is excluded as the required D.
- This is independent of the product-base-change trace-zero calculation: here the obstruction is the absence of any fiberwise map to the second fixed positive-genus curve.
- Other generically finite covers of S0, and correspondences not arising from this fibration base change, remain OPEN. No universal nonexistence claim is made.
- The next geometric search must produce a surface whose maps to the two fixed curves do not both arise from the obvious base/product constructions already screened.

internal workspace review remains FAILED_UNCONFIRMED; the persistent-task allowance was already consumed and was not retried.
