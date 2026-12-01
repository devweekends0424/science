# Picard-rank and parity reductions (LV.17–19)

**Status:** algebraic identities with paper arguments; geometric and cohomological applications are conditional. No Lean verification in this release. HODGE-0A remains OPEN.

## Dickson and discriminant identities

Let $D_7(t)=t^7-7t^5+14t^3-7t$ and
$$H(t,x)=x^3+x+1+(x+2)D_7(t).$$
Then
$$(t^2-4)D_7'(t)^2=49(D_7(t)^2-4).$$
Both sides agree by expansion. Put
$$\delta(u)=4(u+1)^3+27(2u+1)^2=4u^3+120u^2+120u+31.$$
Its discriminant is $-2834352$, and $\delta(2)=783,\ \delta(-2)=239$. These are nonzero in characteristics zero and five. If $\delta(D_7(t))$ has a repeated root, then either $\delta$ has a repeated root or $D_7'(t)=0$ at that point. The latter implies $D_7(t)=\pm2$, a contradiction. Thus the composite is squarefree in both characteristics. These identities and constants were independently recalculated with SymPy during this publication pass.

## Sparse character sums without real multiplication

For $q=5^n$ let $\chi$ be the quadratic character, extended by zero, and $S_n=\sum_{t,x}\chi(H(t,x))$.
The standard Dickson permutation criterion gives bijectivity of $D_7$ on $\mathbb F_q$ when $\gcd(7,q^2-1)=1$, equivalently $3\nmid n$. This can also be seen from $D_7(v+v^{-1})=v^7+v^{-7}$, with $v$ in $\mathbb F_q^\times$ or in the norm-one group in $\mathbb F_{q^2}^\times$: exponentiation by 7 is bijective on both groups under this condition and respects inversion.
Changing variables to $u=D_7(t)$, every $x\ne-2$ contributes zero by character orthogonality; $x=-2$ contributes $q$ because $-9=1$ in characteristic five. Hence
$$S_n=q\quad(3\nmid n).$$

## Four divisor classes and the residual space (conditional geometry)

For the specified smooth elliptic K3 model, the proposed intersection matrix of the fiber, zero section, exceptional component and section $(-2,3i)$ is
$$M=\begin{pmatrix}0&1&0&1\\1&-2&0&0\\0&0&-2&1\\1&0&1&-2\end{pmatrix},\qquad \det M=-7.$$
The determinant was checked exactly. If these are the actual divisor classes on the common smooth proper model and are defined over $\mathbb F_5$ after reduction, their orthogonal complement in degree two has dimension 18, without assuming Picard rank four. If the fiber count is $\#X(\mathbb F_q)=q^2+3q+1+S_n$, its Frobenius traces are $s_n=S_n-q$. The common-model construction, intersection identification and point-count comparison are required geometric inputs, not established by the determinant computation.

## Parity alone excludes cyclotomic factors

Assume the residual traces above, $s_3=225,\ s_6=35625$, and $s_9$ odd. Newton identities yield $e_3=75,\ e_6=-3125,\ 9e_9=s_9-3375000$ and the other elementary coefficients through degree nine vanish. Thus $e_9$ is odd and nonzero. Assume the usual weight-two Poincare reciprocity on the nondegenerate 18-dimensional complement. Its sign is positive by the nonzero middle coefficient. The normalized sextic is
$$G(Z)=Z^6-\frac35 Z^5-\frac15 Z^4-\frac{e_9}{5^9}Z^3-\frac15 Z^2-\frac35 Z+1.$$
Modulo two this is $\Phi_7(Z)=(Z^3+Z+1)(Z^3+Z^2+1)$. All its roots have order seven. A cyclotomic factor over Q must reduce modulo two to a polynomial whose roots have order equal to the odd part of its index (the coefficients here are 2-integral; monic division preserves integrality). Thus its index has odd part seven. The degree bound six leaves only indices seven and fourteen. Either would force equality of monic sextics, contradicted by the $Z^5$ coefficient $-3/5$. Hence no root of unity occurs.
If the Frobenius polynomial is the corresponding polynomial in $X^3$, no eigenvalue divided by five is a root of unity. Together with specialization injectivity and the four divisor classes this would imply Picard rank four in both fibers. This application remains conditional.

## Local geometry and explicit RM candidate

At infinity use $s=t^{-1}, X=s^4x,Y=s^6y$ and write $Y^2=X^3+sU(s)X+s^5V(s)$, where
$$U=1-7s^2+14s^4-7s^6+s^7,\quad V=2-14s^2+28s^4-14s^6+s^7.$$
The strict-transform chart equations for the blowup at $(s,X,Y)$ are:
- $X=sa,Y=sb$: $b^2=sa^3+U(s)a+s^3V(s)$.
- $s=Xa,Y=Xb$: $b^2=X+aU(Xa)+X^3a^5V(Xa)$.
- $X=Ya,s=Yb$: $1=Ya^3+abU(Yb)+Y^3b^5V(Yb)$.

The exceptional equations are respectively $b^2=a,b^2=a,ab=1$; their indicated partial derivatives are nonzero. Global smooth proper model identification and the K3 cohomology assertions must still be audited. With $c^3+c^2-2c-1=0$, the proposed correspondence has equal $x,y$ and $t^2+t'^2-ctt'+c^2-4=0$. The two generic roots have sum $ct$, so the generic differential trace has the expected scalar $c$ on $dt\wedge dx/y$. Its global action and closure must be checked before invoking Hodge simplicity.

Provenance: GANITA research discussions directed by the maintainer, with Hydrogen proposals and ChatGPT derivations/critique. This is a curated, non-peer-reviewed formula note; no claim of novelty or a completed Hodge-conjecture proof.
