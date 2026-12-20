# Polynomial Padé denominators have zero full trace in the linear graph ansatz

**Date:** 2026-12-14   
**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `POLYNOMIAL-DENOMINATOR-FULL-TRACE_ZERO / SELECTED_COMPONENTS_OPEN`  
**Fixed target:** the unchanged Dickson surface
\(S_0:y^2=x^3+x+1+(x+2)D_7(t)\).  
**Carrier scope:** the explicit test pair with branch tuple
\((0,1,2,3,4,5)\); it remains unbound to the fixed external carriers.

## Statement

Let \(a\) and \(b\) be the degree-14 quotient functions on the two test
curves, \(K=\mathbf C(C_+\times C_-)\), and use the linear graph coordinates

\[
x=a+z,\qquad t=b+z,
\qquad F_z=(a+z)^3+(a+z)+1+(a+z+2)D_7(b+z).
\]

Let \(B(z)\in K[z]\) be any monic polynomial of degree \(m\ge0\). In
\(K((z^{-1}))\), choose \(S=\sqrt{F_z}=z^4+O(z^3)\), and define

\[
A=P_+(BS),\qquad Q=A^2-F_zB^2,
\]

where \(P_+\) takes the nonnegative powers of \(z\). If \(Q\ne0\) is
separable, then the full norm correspondence obtained from all roots of
\(Q\), counted with their finite-algebra multiplicities, has zero trace
on \(H^{2,0}(S_0)\). Hence its rational correspondence action on
\(T(S_0)\) is zero. This covers every polynomial denominator in this
specific \((x,t)=(a+z,b+z)\) Padé graph ansatz. It does not rule out an
individual component of a reducible \(Q\), a non-polynomial denominator,
another coordinate map, or an arbitrary cycle.

## Proof

The field \(K\) is finite separable over \(\mathbf C(a,b)\), since each
quotient function is a finite map of its curve to \(\mathbf P^1\).
Characteristic zero extends \(\partial_a,\partial_b\) uniquely to \(K\).
On \(K(z)\), set

\[
\mathcal D=\partial_z-\partial_a-\partial_b.
\]

Then \(\mathcal D(a+z)=\mathcal D(b+z)=0\), so
\(\mathcal D(F_z)=0\) and \(\mathcal D(S)=0\). The derivation preserves
Laurent exponent filtrations: coefficient derivations preserve exponents,
and \(\partial_z\) lowers them. Thus \(P_+\) and the strictly negative
projection \(P_-\) commute with \(\mathcal D\).

Write \(H=P_-(BS)\). If \(H=0\), then \(A=BS\) and \(Q=0\), contrary to
the hypothesis. Let \(-r\), \(r\ge1\), be the highest Laurent exponent
occurring in \(H\). Since \(A=BS-H\),

\[
Q=-2BSH+H^2.
\]

The leading exponent of \(BS\) is \(m+4\), with nonzero coefficient,
while that of \(H\) is \(-r\). The highest exponent of \(-2BSH\) is
therefore \(n=m+4-r\), whereas every exponent in \(H^2\) is at most
\(-2r<n\). As \(Q\) is a nonzero polynomial, this proves
\(\deg_z Q=n\ge0\).

The rational-graph differential numerator for the trace formula is

\[
R=B\mathcal D(A)-A\mathcal D(B).
\]

Using \(A=BS-H\), \(\mathcal D(S)=0\), and the derivation rule gives

\[
R=H\mathcal D(B)-B\mathcal D(H).
\]

Because \(B\) is monic, \(\deg_z\mathcal D(B)\le m-1\); because \(H\)
has highest exponent \(-r\), \(\mathcal D(H)\) has highest exponent at
most \(-r\). Hence

\[
\deg_z R\le m-r<n-1=m+3-r.
\]

The exact trace formula for this graph ansatz extracts the coefficient of
\(z^{n-1}\) from \(R\) modulo the monic normalization of \(Q\). Since
\(\deg R<n-1<n\), no reduction by \(Q\) changes \(R\), and that
coefficient is zero. Separability makes the finite algebra étale at the
generic point, so the trace is the sum over its roots with precisely the
full finite-algebra multiplicities. The full norm cycle therefore kills
\(H^{2,0}(S_0)\). Simplicity of the rational Hodge structure \(T(S_0)\)
then forces its entire action on \(T(S_0)\) to be zero.

The argument says nothing about traces on individual factors of a
reducible \(Q\): their sum is zero, but the summands need not vanish.

## Consequence and scope boundary

- All monic polynomial denominators \(B(z)\) in the stated linear
  coordinate ansatz: full-norm trace `ZERO`, conditional on \(Q\ne0\) and
  separable.
- A reducible \(Q\) with a selected dominant component: `OPEN`; full-trace
  cancellation does not settle its component trace.
- Rational denominators, other maps \((x,t)\), and non-graph supports:
  `OPEN`.
- Fixed-carrier binding: `UNKNOWN`; the calculations are only over the
  explicit test pair.
- G3/G4 positive witnesses remain `0/2`; unconditional G0 stays `1/6`,
  with reconstructed-model G2 separately reported; reduction percentage is
  `UNKNOWN`.

## Dependencies and provenance

- Fixed equation, monic \(D_7\), quotient maps and test pair:
  `reports/2026-12-14-g3-cyclic14-test-pair.md`.
- Rational-graph trace formula and the instance \(B=z+a+b\):
  `certificates/2026-12-14-g3-linear-denominator-normalization-correction.md`.
- Simplicity of \(T(S_0)\):
  `certificates/2026-12-14-k3-transcendental-hodge-simplicity.md`.

The generalization above is a formal Laurent-series derivation from the
displayed definitions. No coefficient expansion, CAS, Lean, or broad
denominator search was used. internal workspace's one attempt for the persistent Goal
remains consumed as `FAILED_UNCONFIRMED`; it was not repeated. The Goal stays
active. Fixed \(S_0\), S6 research, support-complex, Hodge-S2, and a separate project are
unchanged. No withdrawn OpenAI theorem is used.