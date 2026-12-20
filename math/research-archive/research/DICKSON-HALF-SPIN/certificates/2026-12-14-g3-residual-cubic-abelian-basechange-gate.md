# Residual cubic factorization gate over the test carrier

**Date:** 2026-12-14   
**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `FIELD-DESCENT-OBLIGATION-REDUCED / CUBIC-UNFACTORED`  
**Fixed target:** the unchanged Dickson surface \(S_0\).  
**Scope:** residual cubic of the explicitly forced-section Padé norm on the
test pair \((0,1,2,3,4,5)\); no fixed-carrier binding.

## Setup

Use the denominator and quartic norm from
`2026-12-14-g3-pade-forced-section-factor.md`. Its simple factor is
\(z+a+2\); write

\[
Q=(z+a+2)G_3,\qquad F_0=\mathbf C(a,b),\qquad
K=\mathbf C(C_+\times C_-).
\]

The coefficients of \(Q\), hence of \(G_3\), lie in \(F_0\). The carrier
function field is Galois over \(F_0\) with

\[
\operatorname{Gal}(K/F_0)\cong C_{14}\times C_{14},
\qquad [K:F_0]=196.
\]

This follows from the two independent cyclic degree-14 quotient maps to
the \(a\)- and \(b\)-lines.

## Cubic descent lemma

Assume first that \(G_3\) is separable and irreducible over \(F_0\). Its
splitting-field Galois group is a transitive subgroup of \(S_3\), hence
either \(C_3\) or \(S_3\). Let \(L/F_0\) be that splitting field. Since
both \(K/F_0\) and \(L/F_0\) are Galois, \(L\cap K\) is Galois over
\(F_0\); it is abelian because it is contained in the abelian extension
\(K/F_0\).

- If \(\operatorname{Gal}(L/F_0)=C_3\), then \([L\cap K:F_0]\) divides
  both 3 and 196, so the intersection is \(F_0\).
- If \(\operatorname{Gal}(L/F_0)=S_3\), its only possible nontrivial
  abelian quotient is \(C_2\). Thus \(L\cap K\) is either \(F_0\) or
  the quadratic fixed field of \(A_3\). The residual Galois group over
  \(K\) is then \(S_3\) or \(A_3=C_3\), respectively; both act
  transitively on the three roots.

Therefore an irreducible separable \(G_3\) over \(F_0\) remains
irreducible over the actual test-carrier field \(K\). Its single component
is preserved by the deck group \(C_{14}\times C_{14}\), whose quotient
curves are both \(\mathbf P^1\); its mixed \(H^{2,0}(C_+\times C_-)\)
action is zero.

## Reducible cubic cases

If \(G_3\) is reducible over \(F_0\), it has an \(F_0\)-rational root.
Any such root with \(B\ne0\) gives a rational map
\(\mathbf P^1_a\times\mathbf P^1_b\dashrightarrow S_0\). It cannot be
dominant: resolving it would give a generically finite morphism from a
rational surface to the K3 surface, forcing a nonzero pullback of a
holomorphic two-form to a rational surface, whose \(H^0(\Omega^2)\) is
zero. A root with \(B=0\) does not define a graph point and is not a
candidate component.

If \(G_3\) has an irreducible quadratic factor \(q_2\) over \(F_0\),
then it stays irreducible over \(K\) unless

\[
\operatorname{disc}(q_2)\in K^{\times 2}.
\]

When it stays irreducible, that factor is defined over \(F_0\), so its
cycle is deck-invariant and has zero mixed action. The only residual
component pattern that can still break the deck-invariant zero argument is
therefore an irreducible quadratic over \(F_0\) whose discriminant becomes
a square in \(K\), producing two \(K\)-rational roots. Each resulting
graph must then be checked separately for dominance over \(S_0\), its
component trace, and the later carrier projectors/equalizer.

## Exact next obligation and scope

For this one constructed denominator, the next calculation is not a
factorization over the full genus-26 product from scratch. First verify
that \(G_3\) is squarefree, then determine its factorization over
\(F_0=\mathbf C(a,b)\). If it is irreducible, the test-pair
selected-component route is closed for this denominator. If it splits
completely, all roots are already over \(F_0\) and their graph maps are
non-dominant by the rational-source argument. If it is reducible as linear
times irreducible quadratic, the remaining component question is the
single square-class test
\([\operatorname{disc}(q_2)]\in K^{\times2}\), followed by the exact
component trace formula. Neither result is established here.

- Residual cubic squarefreeness and factorization over \(F_0\): `UNKNOWN`.
- Residual factors over \(K\): `UNKNOWN`, with the cases above proved.
- A dominant component with nonzero raw trace: `NOT CONSTRUCTED`.
- Fixed external carrier binding: `UNKNOWN`.
- G3/G4 positive witnesses remain `0/2`; reduction percentage remains
  `UNKNOWN`.

No denominator search, CAS, Lean, or large computation was run. The
persistent Goal remains active; its internal workspace attempt is consumed as
`FAILED_UNCONFIRMED`. The frozen \(S_0\), S6 research, support-complex,
Hodge-S2, and a separate project are unchanged. No withdrawn OpenAI result is used.
