# DICKSON-HALF-SPIN / Prym Poincare-cycle route is zero for the reconstructed carrier

Status: a candidate-specific G3 obstruction. The Poincare-line construction is zero for the relative Prym defined by the reconstructed degree-seven cover. Other algebraic cycles remain open.

## 1. Bind the relative Prym to the fixed Dickson family

The fixed equation is
[
S_0: y^2=F(X,D_7(t)),qquad
F(X,u)=X^3+X+1+(X+2)u.
]
Set
[
q(X)=X^2-2X+5-\frac9{X+2}.
]
A direct expansion gives
[
(X+2)q(X)=X^3+X+1,qquad
F(X,u)=(X+2)(u+q(X)).
]
Thus the smooth genus-three fiber of (S_0\to\mathbb P^1_X) over (X\ne-2) is
[
C_{0,X}: y^2=(X+2)(D_7(t)+q(X)).
]
After the finite base change (z^2=X+2) and (w=y/z), it is
[
C_{q(z^2-2)}: w^2=D_7(t)+q(z^2-2).
]

The G2 fiberwise certificate constructs an algebraic Hodge isomorphism
[
H^1(C_{0,X},\mathbb Q)\xrightarrow{\ \Gamma_X\ }H^1(P_X,\mathbb Q)
]
for the Prym (P_X) of the degree-seven map (k_X:C_X\to C'_X). Both sides have dimension six. Hence the Jacobian (J(C_{0,X})) and (P_X) are isogenous over the smooth open after clearing denominators. In families, the induced rational local systems are isomorphic after shrinking the open and making the stated finite base change. This is a binding for the reconstructed relative Prym; it does not identify a different, unspecified compactification from another source.

## 2. Monodromy of the genus-three family has no invariant vectors

For (C_q:w^2=D_7(t)+q), at (q=0) the seven finite branch points are
[
\beta_i=2\cos((2i-1)\pi/14),\qquad i=1,\dots,7,
]
and the six critical points are
[
c_k=2\cos(k\pi/7),\qquad D_7(c_k)=2(-1)^k.
]
At (q=2) the simple collisions are the adjacent pairs ((\beta_1,\beta_2),(\beta_3,\beta_4),(\beta_5,\beta_6)); at (q=-2) they are ((\beta_2,\beta_3),(\beta_4,\beta_5),(\beta_6,\beta_7)). Their vanishing cycles form the standard chain basis ((\delta_1,\ldots,\delta_6)) of the genus-three hyperelliptic curve.

With odd/even coordinates (A=(\delta_1,\delta_3,\delta_5)), (B=(\delta_2,\delta_4,\delta_6)), the cross-intersection matrix is
[
M=\begin{pmatrix}1&0&0\\1&1&0\\0&1&1\end{pmatrix},\qquad\det M=1.
]
The logarithms of the two local monodromies are
[
N_+=\begin{pmatrix}0&M\\0&0\end{pmatrix},\qquad
N_-=\begin{pmatrix}0&0\\-M^T&0\end{pmatrix}.
]
Their kernels are respectively ({(a,0)}) and ({(0,b)}), so
[
\ker N_+\cap\ker N_-=0.
]
The base map (q(z^2-2)) is nonconstant and reaches both (+2) and (-2). Pullback ramification multiplies these logarithms by positive integers and does not change their kernels. Therefore the pulled-back (H^1(C_q,\mathbb Q)) local system has no nonzero global monodromy-invariant vector. The isogenous relative Prym local system has the same property.

## 3. Consequence for maps to a fixed abelian variety

Suppose a smooth projective compactification \(\bar P\) of this relative Prym admits a morphism
[
\varph[ローカルパス省略] P\to B^\vee
]
to any fixed abelian variety. On each abelian fiber over the smooth base, \(\varphi\) is a translation of a homomorphism. Pullback on (H^1) has monodromy-invariant image in the Prym local system, which has no invariants. Thus every fiber restriction is constant.

It follows that \(\varphi\) factors over the smooth base curve. Since \(B^\vee\) is proper, the resulting map extends across the finitely many missing base points to \(\mathbb P^1\to B^\vee\); it is constant because an abelian variety contains no rational curves. Hence every such \(\varphi\) is constant.

For the normalized Poincare line bundle \(\mathcal P\) on \(B^\vee\times B\), the class
[
c_1((\varphi\times\mathrm{id}_B)^*\mathcal P)
]
has no mixed \(H^1(\bar P)\otimes H^1(B)\) component when \(\varphi\) is constant. Therefore every Poincare-polynomial cycle built from this class, including
[
\tfrac12 h^2c_1((\varphi\times\mathrm{id}_B)^*\mathcal P)^2,
]
has zero projected half-spin mixed component. This closes that specific G3 construction attempt.

## 4. Remaining G3 obligation

- The reconstructed relative Prym's Poincare-line route to \(B^\vee\): **OBSTRUCTED** (its map is constant, so the proposed mixed cycle is zero).
- An arbitrary cycle in \(CH^4(\bar P\times B)_{\mathbb Q}\), or a direct cycle in \(CH^2(S_0\times C_+\times C_-)_{\mathbb Q}\): **OPEN**.
- A universal sheaf / incidence-cycle construction not induced by a map to a fixed abelian variety: **OPEN**.
- No general nonexistence result for G3 is claimed, and no Hodge-conjecture conclusion follows.

The monodromy calculation is reproduced here so the candidate binding is checkable independently. It agrees with the local report on the genus-three family, while the new input is the G2 algebraic isogeny binding that family to this reconstructed Prym.

internal workspace review remains FAILED_UNCONFIRMED; the persistent-task allowance was already consumed and was not repeated.
