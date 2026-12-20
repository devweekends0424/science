# Relative divisors over the fixed elliptic fibration have zero G3 action

**Date:** 2026-12-14   
**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `ELLIPTIC-RELATIVE-DIVISOR-CLASS_ZERO / GENERAL_G3_OPEN`  
**Fixed target:** the unchanged smooth projective Dickson K3 surface
\(S_0:y^2=x^3+x+1+(x+2)D_7(t)\).

## Statement

Let \(h:C_+\to\mathbf P^1_t\) be any nonconstant finite map from a smooth
projective connected curve, and let \(C_-\) be any fixed smooth projective
connected curve. Resolve the base change of the fixed elliptic fibration
\(S_0\to\mathbf P^1_t\) along \(h\), obtaining a smooth projective surface
\(Z\), a generically finite morphism \(p:Z\to S_0\), and an elliptic
fibration \(f:Z\to C_+\). Put \(B=C_+\times C_-\) and \(Y=Z\times C_-\).

For every divisor \(D\) on \(Y\), the correspondence

\[
\Gamma_D=(p, f,\mathrm{pr}_{C_-})_*[D]
   \in \mathrm{CH}^2(S_0\times B)_{\mathbf Q}
\]

acts as zero on \(T(S_0)\). In particular, taking a general very ample
divisor on \(Y\) gives an actual common-support cycle dominating both
\(S_0\) and \(B\), but its required mixed G3 action is zero. This excludes
this relative-divisor construction for every such \(h\) and fixed \(C_-\);
it is not a nonexistence result for arbitrary cycles in
\(\mathrm{CH}^2(S_0\times B)_{\mathbf Q}\).

## Proof

Write \(u=D_7(t)\). The smooth generic fiber of the fixed fibration is

\[
E_u: y^2=x^3+(u+1)x+(2u+1),\qquad
j(E_u)=1728\,\frac{4(u+1)^3}{4(u+1)^3+27(2u+1)^2}.
\]

The rational function on the right is nonconstant: it vanishes at \(u=-1\)
and has limit \(1728\) at infinity. Since both \(D_7\) and \(h\) are
nonconstant, the elliptic family over the smooth open of \(C_+\) has
nonconstant \(j\).

For a general \(c\in C_+\), the restriction of a horizontal divisor on
\(Z\times C_-\) to the fiber \(E_{h(c)}\times C_-\) has a mixed Künneth
component in \(H^1(E_{h(c)},\mathbf Q)\otimes H^1(C_-,\mathbf Q)\). Such a
component is equivalent to a homomorphism
\(J(E_{h(c)})\to J(C_-)\). No relative divisor can give a nonzero such
homomorphism generically. Indeed, the elliptic quotients of the fixed
abelian variety \(J(C_-)\) form a countable set: they arise from rational
Hodge subspaces of its finite-dimensional rational \(H^1\). The isogeny
classes of those quotients also form a countable set, since complex
elliptic curves isogenous to any fixed elliptic curve are parametrized by
finite-index sublattices of its rank-two period lattice. A nonzero
homomorphism from \(J(E_{h(c)})=E_{h(c)}\) to \(J(C_-)\) would put
\(j(E_{h(c)})\) in this countable set. A nonconstant algebraic \(j\)-map
from a complex curve has uncountable image on every nonempty open subset.

If the correspondence induced a nonzero homomorphism at the geometric generic point, spreading it out would give nonzero homomorphisms on a nonempty open subset of `C_+`, contradicting the countable-set argument. Thus the mixed component is zero for general `c`, and the induced map
from the relative \(R^1 f_*\mathbf Q\) to the constant \(H^1(C_-,\mathbf Q)\)
local system is zero.

After shrinking to a smooth open \(U_+\subset C_+\) where the horizontal
divisor is flat, its Leray-graded action therefore vanishes on

\[
H^1(U_+,R^1f_*\mathbf Q)\longrightarrow
H^1(U_+,H^1(C_-,\mathbf Q)\otimes\mathbf Q).
\]

The holomorphic two-form of \(Z\) lies in this term: the fibers are curves,
so \(R^0\) and \(R^2\) contribute no \((2,0)\) classes. The target
\(B=C_+\times C_-\) has \(H^{2,0}(B)=
H^{1,0}(C_+)\otimes H^{1,0}(C_-)\), its mixed Künneth component. Hence
the correspondence kills the \((2,0)\) line of \(S_0\) after pullback to
\(Z\). Components supported over the omitted finite set of base points
have image of dimension at most one in \(B\); their action on \(T(S_0)\)
is zero by the dominant-support criterion recorded in
`2026-12-14-g3-dominant-support-mixed-projection-correction.md`. 

The rational Hodge structure \(T(S_0)\) is simple. A rational Hodge
morphism from it that kills its \((2,0)\) line must be zero: otherwise its
kernel is zero, and strict Hodge compatibility forces the image of that
line to be nonzero. Therefore \((\Gamma_D)_*|_{T(S_0)}=0\).

For a general very ample divisor \(D\subset Y\), the maps \(D\to S_0\)
and \(D\to B\) are generically finite and dominant, so its image gives a
genuine codimension-two common-support cycle. The preceding vanishing
shows that geometric existence alone does not supply the required G3
class.

## Scope and gate accounting

- Relative divisors in \(Z\times C_-\) for every nonconstant finite
  \(C_+\to\mathbf P^1_t\): `ZERO_ON_T`.
- Fixed-carrier branch tuple or a particular cyclic-14 fiber: not required
  for this uniform vanishing, and not identified by it.
- Other fibrations, supports not arising from these relative divisors, and
  arbitrary cycles in \(\mathrm{CH}^2(S_0\times B)_{\mathbf Q}\): `OPEN`.
- G3/G4 positive witnesses: unchanged at `0/2`; unconditional G0 baseline
  remains `1/6`, with any conditional G2 counted separately.
- No denominator is assigned to the reductions; reduction percentage is
  `UNKNOWN`.

## Dependencies and provenance

- Frozen equation and elliptic fibration: the unchanged fixed \(S_0\).
- Smooth projective elliptic K3 model and nonconstant \(j\):
  `math/dickson-theory/013-projective-k3-model-of-fixed-equation.md`.
- Simplicity of \(T(S_0)\):
  `math/hodge/dickson-half-spin/certificates/2026-12-14-k3-transcendental-hodge-simplicity.md`.
- Lower-dimensional support criterion:
  `math/hodge/dickson-half-spin/certificates/2026-12-14-g3-dominant-support-mixed-projection-correction.md`.
- Standard divisor-class/Jacobian correspondence and the countability of
  rational Hodge subspaces of a finite-dimensional rational Hodge structure.

No computation, Lean/CAS, broad curve search, Goal mutation, or internal workspace retry
was performed. The persistent Goal remains active; S6 research, support-complex,
Hodge-S2, and a separate project are unchanged. No withdrawn OpenAI theorem is used.