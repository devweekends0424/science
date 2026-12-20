# Exact trace formula for a selected factor of the Padé norm

**Date:** 2026-12-14   
**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `SELECTED-FACTOR-CRITERION-DERIVED / NO_FACTOR_WITNESS`  
**Fixed target:** the unchanged Dickson surface \(S_0\).  
**Carrier scope:** the same explicit test pair and linear graph ansatz as in
`2026-12-14-g3-polynomial-denominator-full-trace-zero.md`; not bound to the
fixed external carriers.

## Setup

Let \(K=\mathbf C(C_+\times C_-)\), let \(Q(z)\in K[z]\) be a nonzero
separable Padé norm polynomial, and let \(R(z)\in K[z]\) be its rational-
graph differential numerator. Write

\[
\ell=\operatorname{lc}_z(Q),\qquad
\widehat Q=Q/\ell=\prod_{i=1}^s Q_i,
\]

where the \(Q_i\) are distinct monic irreducible factors over \(K\), of
degrees \(d_i\). Put \(Q_i^\#=\widehat Q/Q_i\). The factors are pairwise
coprime, so \(Q_i^\#\) is invertible modulo \(Q_i\).

## Component trace

Let \(\alpha_i\) be the class of \(z\) in \(K_i=K[z]/(Q_i)\). For the
proper graph cycle of this component, the coefficient of the pulled-back
holomorphic two-form, traced from \(K_i\) to \(K\), is

\[
\tau_i=\frac{2}{\ell}\operatorname{Tr}_{K_i/K}
       \left(\frac{R(\alpha_i)}{\widehat Q'(\alpha_i)}\right)
 =\frac{2}{\ell}[z^{d_i-1}]\left(
       R\,(Q_i^\#)^{-1}\bmod Q_i\right).
\]

Here \((Q_i^\#)^{-1}\bmod Q_i\) is the unique inverse in \(K[z]/(Q_i)\),
and the bracket means the coefficient of \(z^{d_i-1}\) in the degree-
less-than-\(d_i\) remainder. This is an exact finite-extension-of-function-fields
criterion for the component's raw mixed action on \(H^{2,0}(S_0)\); a
nonzero rational two-form coefficient is necessary before the carrier projectors and
\(F\)-equalizer can be considered.

### Derivation

On the graph component \(Q_i=0\), implicit differentiation of the full
equation \(Q=0\) gives the two-form coefficient \(2R/Q_z\). Since
\(Q_z=\ell\widehat Q_z\) and
\(\widehat Q'(\alpha_i)=Q_i'(\alpha_i)Q_i^\#(\alpha_i)\), this coefficient
at \(\alpha_i\) equals

\[
\frac{2}{\ell}\,
\frac{R(\alpha_i)(Q_i^\#(\alpha_i))^{-1}}{Q_i'(\alpha_i)}.
\]

For a monic separable polynomial \(Q_i\), Lagrange interpolation gives
\(\operatorname{Tr}_{K_i/K}(g(\alpha_i)/Q_i'(\alpha_i))
= [z^{d_i-1}](g\bmod Q_i)\), proving the formula. The normalization by
\(\ell\) is necessary when the original \(Q\) is not monic.

Summing over all factors recovers the full trace. In particular, when
\(\deg R<n-1\), \(n=\deg Q\), the full sum is zero, but that fact alone
does not force each \(\tau_i\) to vanish: reduction modulo a proper
factor includes the inverse \((Q_i^\#)^{-1}\), which can raise the
remainder's degree.

## Consequence for the current polynomial-denominator route

The preceding Laurent-degree certificate makes the full trace zero for
every nondegenerate separable polynomial denominator in the stated linear
coordinate ansatz. Therefore an escape within that family must provide all
of the following:

1. a denominator whose \(Q\) is reducible over the actual test-carrier
   function field \(K\);
2. a factor \(Q_i\) defining a component whose graph is proper and
   dominant over both surface factors;
3. a proved nonzero coefficient \(\tau_i\) using the displayed formula;
4. after binding to the fixed carriers, a nonzero projection of that same
   cycle under the algebraic rank-four projectors and rational
   \(F\)-equalizer.

No such factor or component is constructed here. The explicit linear
denominator \(z+a+b\) is irreducible over the test-pair field by
`2026-12-14-g3-linear-denominator-s4-irreducibility.md`, so its individual
component is the full trace-zero cycle. This closes only that denominator.

## Status and limits

- Exact selected-factor trace formula: `PROVED` under separability.
- Full polynomial-denominator norm trace: `ZERO` by the preceding
  Laurent-degree certificate.
- A reducible polynomial denominator with nonzero component trace:
  `NOT CONSTRUCTED`.
- Fixed-carrier binding: `UNKNOWN`.
- Positive G3/G4 witnesses: unchanged at `0/2`; reduction percentage is
  `UNKNOWN`.

No denominator search, CAS, Lean, or other heavy computation was run. The
persistent Goal remains active; its internal workspace attempt remains consumed as
`FAILED_UNCONFIRMED`. Fixed \(S_0\), S6 research, support-complex, Hodge-S2, and
a separate project are unchanged. No withdrawn OpenAI result is used.
