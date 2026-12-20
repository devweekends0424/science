# DICKSON-HALF-SPIN / common-cover adjoint scalar

Status: conditional cohomological identity on the fixed transcendental lattice; the full G2 bridge remains OPEN until the image is bound to the relative Prym summand and the total-space comparison is proved.

## Setup

Use the reconstructed common cover
[
Y: H^2=F(X,V^7+V^{-7}),qquad
S_0: y^2=F(X,D_7(t)),qquad
S^{tw}: J^2=(t^2-4)F(X,D_7(t)),
]
with (t=V+V^{-1}), (D_7(V+V^{-1})=V^7+V^{-7}), and
[
p:Y\dashrightarrow S_0,quad (X,V,H)\mapsto(X,t,H),qquad
q:Y\dashrightarrow S^{tw},quad (X,V,H)\mapsto(X,t,(V-V^{-1})H).
]
Take equivariant smooth projective resolutions so the induced graph correspondences and automorphisms act on cohomology. The generic degree of each map is two. Their deck involutions on (Y) are
[
a(V,H)=(V^{-1},H),qquad
\tau(V,H)=(V^{-1},-H)=a h(V,H),
]
where (h(V,H)=(V,-H)). Let (r(V,H)=(\zeta_7V,H)), and write the pullback action of (r) by (r^*). Set
[
A=r^*-(r^{-1})^*,qquad
C=\tfrac12 p_*\bigl(r^*+(r^{-1})^*\bigr)p^*\quad\text{on }T(S_0),
]
and
[
\Gamma_{alt}=q_* A p^*,qquad
\Psi=\frac{(2I+C-C^2)^2}{28}\,\Gamma_{alt}^{\dagger}.
]
Adjoints are for the cup-product pairings; all identities below are on transcendental cohomology, so exceptional algebraic classes from resolutions are discarded.

## Conditional hypotheses

1. The fixed-model End condition is (operatorname{End}_{HS}(T(S_0))=E=\mathbb Q(\zeta_7+\zeta_7^{-1})).
2. The common-cover maps and deck transformations above bind to the selected smooth projective models; graph pull-push on (T) obeys the degree-two quotient identities.
3. The rational quotient by (h) implies (h=-I) on (T(Y)). Indeed, (Y/h) has function field (\mathbb C(X,V)), so a smooth resolution of the quotient is rational and has no transcendental (H^2).
4. The operators (C) and (\Gamma_{alt}) are the exact correspondences intended in the README candidate, with the stated adjoint convention.

These hypotheses separate the fixed-model input from what this calculation proves.

## Calculation

Because (a) is the deck involution of (p), (p^*T(S_0)subset T(Y)^a), and (p_*p^*=2I) on (T(S_0)). Since (h=-I) on (T(Y)), the other deck transformation satisfies
[
\tau^*=-I\quad\text{on }p^*T(S_0).
]
The (r+r^{-1}) sum commutes with (a), so it descends to (C) and
[
p^* C=(r^*+(r^{-1})^*)p^*
\quad\text{on }T(S_0).
]
Moreover, the pullback of the holomorphic two-form (dX\wedge dt/y) is ((1-V^{-2})dX\wedge dV/H); the (r+r^{-1}) sum acts on it by (\theta=\zeta_7+\zeta_7^{-1}). Thus (C) is non-rational in the cubic field (E) under hypothesis 1 and satisfies
[
C^3+C^2-2C-I=0
\quad\text{on }T(S_0).
]

For a degree-two quotient (q), (q^*q_*=I+\tau^*) on (T(Y)). Since (A^\dagger=-A) and (\tau^*A=-A\tau^*), we obtain
[
\begin{aligned}
\Gamma_{alt}^{\dagger}\Gamma_{alt}
&=p_*A^\dagger q^*q_*A p^*\\
&=p_*\bigl[-A^2(I-\tau^*)\bigr]p^*\\
&=4(4I-C^2)
\quad\text{on }T(S_0),
\end{aligned}
]
using (A^2=C^2-4I), (\tau^*=-I) on (p^*T(S_0)), and (p_*p^*=2I).

Reducing with (C^3+C^2-2C-I=0) gives
[
(2I+C-C^2)^2(4I-C^2)=7I.
]
Consequently
[
\boxed{\Psi\Gamma_{alt}=I_{T(S_0)}}.
]

This proves a left-inverse identity for the common-cover correspondence on the fixed transcendental lattice, under the listed hypotheses. It also proves (\Gamma_{alt}) is nonzero there.

## What this does not yet prove

- It does not identify (\Gamma_{alt}(T(S_0))) with the (H^1)-Prym summand of the relative genus-four curve family. That typed comparison is required to compose with the fiberwise transfer certificate.
- It does not extend the smooth-fiber transfer identity to (H^2) of the chosen smooth projective total spaces or rule out boundary-supported terms.
- It does not by itself prove the full formula (RI=I), where (I=L\Gamma_{alt}) and (R=\Psi j^*), because the required total-space Leray/Prym identification is still open.
- Hypothesis 1 is the fixed-target End input; this certificate does not re-prove that registry result.
- No Chow-level identity is asserted.

internal workspace review status for the persistent task: FAILED_UNCONFIRMED; no retry was made.
