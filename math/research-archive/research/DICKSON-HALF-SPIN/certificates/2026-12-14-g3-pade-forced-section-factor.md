# A forced section factor in a Padé norm is not a G3 component

**Date:** 2026-12-14   
**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `REDUCIBLE-NORM-CONSTRUCTED / SECTION-FACTOR-NONDOMINANT`  
**Fixed target:** the unchanged Dickson surface
\(S_0:y^2=x^3+x+1+(x+2)D_7(t)\).  
**Carrier scope:** test pair \((0,1,2,3,4,5)\) only; no fixed-carrier binding.

## Construction

Let \(a,b\) be the degree-14 quotient functions on the test curves,
\(K=\mathbf C(C_+\times C_-)\),

\[
F_z=(a+z)^3+(a+z)+1+(a+z+2)D_7(b+z),
\qquad S=\sqrt{F_z}\in K((z^{-1})),
\]

with leading term \(z^4\). Write \(S_+=P_+(S)\) and let \(s_{-1}\) be
the coefficient of \(z^{-1}\) in \(S\). The fixed target has the rational
section \(P=(-2,3i)\), because substitution gives \(y^2=-9\).
Correspondingly set \(z_0=-a-2\); then

\[
a+z_0=-2,\qquad F_{z_0}=-9=(3i)^2.
\]

Define the following explicit element of \(\mathbf C(a,b)\):

\[
c=-z_0-\frac{s_{-1}}{S_+(z_0)-3i},\qquad B(z)=z+c,
\]

and set

\[
A=P_+(BS)=(z+c)S_++s_{-1},\qquad Q=A^2-F_zB^2.
\]

The denominator in \(c\) is not identically zero and \(s_{-1}\ne0\): at
the exact specialization \(a=b=0\),

\[
S_+=z^4+z^3-4z^2-3z+2,\quad s_{-1}=\tfrac12,\quad z_0=-2,
\]
so \(S_+(z_0)-3i=-3i\), \(c=2-i/6\), and \(B(z_0)=-i/6\).
Thus these expressions are well-defined over the actual test function
field on a dense open.

By construction,

\[
B(z_0)(S_+(z_0)-3i)=-s_{-1},\qquad
A(z_0)=3iB(z_0),
\]

and consequently \(Q(z_0)=0\). Therefore

\[
z-z_0=z+a+2\quad\text{divides }Q\text{ in }K[z].
\]

This is a genuine reducible norm polynomial, not just a reducible
specialization. At \(a=b=0\), differentiating the displayed formulas gives

\[
Q_z(z_0)=\frac{11}{36}-\frac{11}{6}i\ne0.
\]

Hence the factor \(z+a+2\) is simple over the generic function field.
Moreover the strictly negative part of \(BS\) has leading term
\((\tfrac12-\tfrac1{12}i)z^{-1}\) at this specialization, so the general
polynomial-denominator degree formula gives \(\deg_zQ=4\) generically.
The residual quotient \(Q/(z+a+2)\) therefore has degree three. Its
separability and factorization over \(K\) are not determined here.

## First failure: the component does not dominate \(S_0\)

The simple factor defines the graph component

\[
(a,b)\longmapsto
(x,t,y)=(-2,\ b-a-2,\ 3i).
\]

Its closure in \(S_0\times(C_+\times C_-)\) is an actual codimension-two
cycle: the component is a surface and projects generically isomorphically
to the carrier product. But its projection to \(S_0\) lies in the single
section curve \(x=-2,y=3i\), so it is not dominant over \(S_0\). The
pullback of the K3 holomorphic two-form \(dx\wedge dt/y\) is zero because
\(x\) is constant. This component cannot be a G3 witness.

The component-specific trace formula from
`2026-12-14-g3-selected-factor-trace-formula.md` also applies to this simple
factor; it gives the same zero. The fact that \(Q\) is now reducible does
not by itself provide a useful selected component.

## Remaining question for this one denominator

The only remaining component-level possibility in this constructed norm is
the residual cubic. One must determine its factorization over the actual
test-carrier field \(K\), then check the trace formula for each factor and
require that any proposed component dominate \(S_0\) as well as the
carrier product. If the cubic is irreducible, its trace is the complement
of the section trace in the full trace and is zero whenever the full norm
is separable. No result about that cubic is claimed here.

Even a successful test-pair component would remain test-only until the
external fixed carriers and their period-level Hodge identification are
bound. Rank-four projector and \(F\)-equalizer nonvanishing would still be
separate requirements.

## Gate accounting and provenance

- Explicit factor \(z+a+2\) over \(K\), simple generically: `PROVED`.
- Its closure as a codimension-two graph cycle: `CONSTRUCTED`.
- Dominance over \(S_0\): `FAILS` (image is a section curve).
- Residual cubic factorization and trace: `OPEN`.
- Fixed-carrier binding: `UNKNOWN`; the tuple is test-only.
- G3/G4 positive witnesses remain `0/2`; reduction percentage is
  `UNKNOWN`.

The specialization is a paper calculation using the previously recorded
formal-series coefficients; no CAS, Lean, or broad denominator search was
run. internal workspace's one persistent-Goal attempt remains consumed as
`FAILED_UNCONFIRMED`. The Goal stays active. Fixed \(S_0\), S6 research,
support-complex, Hodge-S2, and a separate project are unchanged. No withdrawn OpenAI
result is used.
