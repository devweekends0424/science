# Middle exterior powers and Frobenius trace detectors (LV.20–21)

**Status: CONDITIONAL.** The linear algebra is separate from existence of an algebraic cycle. No Lean verification; Hodge-Sixth-Power remains OPEN.

Assume the cyclic cubic field $K=\mathbb Q(c)$, $c^3+c^2-2c-1=0$, acts algebraically and self-adjointly on a K3 transcendental Hodge structure $T$ of K-dimension six. Assume $E=K$, the Hodge group is $\operatorname{Res}_{K/\mathbb Q}\operatorname{SO}(h)$, and the determinant of the symmetric K-form $h$ has square class seven. These hypotheses are not proved here.

## Middle exterior power and order seven

Set $M=\bigwedge_K^3 T(3)$, of dimension 20 over K and 60 over Q. Choose a basis of T with $\det h=7$ and corresponding volume element $\Omega$. For the induced form $h_3$, define
$$h_3(J\alpha,\beta)=7(\alpha\wedge\beta)/\Omega.$$
Complementary exterior basis vectors give $J^2=-7I$ and $J^\dagger=-J$ (equivalently, diagonalize the form and multiply complementary diagonal products). In particular $J$ commutes with the special orthogonal group.
Let $d=2+c-c^2$. Polynomial reduction gives
$$d^2(4-c^2)=7,\qquad d^{-1}=(6+c-2c^2)/7.$$
These two field identities were checked exactly at publication. Put
$$R=(cI+d^{-1}J)/2.$$
Then $R^2-cR+I=0$, $R^\dagger R=I$, $\Phi_7(R)=0$, and $R^7=I$ with $R\ne I$. Conversely $J=d(2R-cI)$.

Over an algebraic closure each embedding of K gives two nonisomorphic ten-dimensional irreducible constituents of the middle exterior power of the six-dimensional special orthogonal representation. Under the stated Hodge group hypothesis this gives $\operatorname{End}_{\rm Hdg}(M)=K[J]=K\oplus KJ$, not just $KJ$. Its skew-adjoint subspace is $KJ$.
Assuming the middle exterior projector is algebraic, a projected algebraic correspondence acting by $a+bJ$ with $b\ne0$ suffices for algebraicity of J by subtracting the transpose and composing with the algebraic K-action $(2b)^{-1}$. The wedge pairing identifies J with the determinant tensor up to nonzero normalization. This is a conditional reformulation of the missing determinant class, not its construction. Buskin's theorem for K3 Hodge isometries does not directly apply to M.

## Exact conditional Frobenius trace

Assume a compatible comparison and K-linear normalized Frobenius $U=125^{-1}\varphi_5^3\in\operatorname{SO}(h)$ over $K_\ell$, with K-linear characteristic polynomial
$$G(Z)=Z^6-\frac35 Z^5-\frac15 Z^4+Z^3-\frac15 Z^2-\frac35 Z+1.$$
This is a stronger identification than knowing the rational characteristic polynomial alone.
For reciprocal eigenvalue pairs $z_i,z_i^{-1}$, diagonalization in hyperbolic pairs gives
$$\tau=\operatorname{Tr}_{K_\ell}(J\bigwedge^3_K U)=\pm\sqrt{-7}\prod_{i=1}^3(z_i-z_i^{-1}),\qquad
\tau^2=7G(1)G(-1).$$
For semisimple U the formula follows from the eight exterior basis vectors selecting one vector per pair; the squared polynomial identity extends by density. Here $G(1)=7/5,\ G(-1)=9/5$, hence $\tau^2=441/25$ (exact rational evaluation checked at publication). At $\ell=2$, K is inert, so $K_2$ is a field and $\tau=\pm21/5$. The sign depends on orientation.

## Three complete linear tests

Write $U_3=\bigwedge_K^3U$, $A=a+bJ$, and
$$L_j=\operatorname{Tr}_{\mathbb Q_2}(c^j A(U_3-U_3^{-1})),\qquad j=0,1,2.$$
Adjoint invariance of trace and $J^\dagger=-J$ give
$$L_j=2\tau\operatorname{Tr}_{K/\mathbb Q}(c^jb).$$
In the basis $(1,c,c^2)$ the trace matrix is
$$\begin{pmatrix}3&-1&5\\-1&5&-4\\5&-4&13\end{pmatrix}$$
with determinant 49. Consequently all three tests vanish iff $b=0$. A single unweighted trace can miss $b=1+3c\ne0$.
If, additionally, $5^{-1}\varphi_5$ is a semilinear isometry inducing a generator of $\operatorname{Gal}(K/\mathbb Q)$ and its cube has determinant one, its semilinear determinant in the chosen basis is $+1$ (the sign cubes to itself). It then fixes J under conjugation. For an endomorphism descended to $\mathbb F_5$ and commuting with this action, $a,b\in\mathbb Q$ and $L_0=\pm126b/5$.

An intersection-theoretic implementation must use the projected Frobenius graphs and the correct Tate normalization. A mod-five cycle need not lift to characteristic zero. No nonzero algebraic candidate, actual intersection number, comparison isomorphism or descent certificate is asserted in this note.

Provenance: Hydrogen / ChatGPT research exchange; standard orthogonal representation theory is an input, not a claim of new representation theory. The equations are supplied for independent checking, not as a novelty or proof-of-Hodge claim.
