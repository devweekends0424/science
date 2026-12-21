# Conditional fixed-S0 end-field bridge from the S6 peer audit

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Status:** `END_HS_EQUALS_E_CONDITIONAL_ON_P5_PEER_PACKAGE / F_ORBIT_CLASSIFICATION_CONDITIONAL / G3_OPEN`\
**Fixed target:** unchanged
`S0: y^2=x^3+x+1+(x+2)D7(t)`.

## Exact equation binding

Expanding the fixed equation gives

```text
y^2=x^3+(D7(t)+1)x+(2D7(t)+1),
```

which is term-for-term the equation called `S_D` in the S6 peer integration.
This is an identity of displayed equations, not a specialization or an
identification by a test pair. The peer report's conditional arithmetic
therefore concerns the same fixed complex K3 model, subject to its stated
smooth-proper and arithmetic hypotheses.

## Candidate-degree check

Write `K=End_HS(T(S0))`. The fixed-target certificates give the real cubic
field `E=Q(zeta_7+zeta_7^(-1))` inside `K` by an algebraic correspondence,
and `dim_Q T=18`. Conditional on Zarhin's theorem that `K` is a field which
is totally real or CM, `[K:Q]` divides 18 and is a multiple of 3. The possible
degrees are therefore `3,6,9,18`.

- Totally real degree 9 has `dim_K T=2`; it is excluded by Zarhin's
  `dim_K T>=3` bound for a nontrivial totally real endomorphism field.
- Totally real degree 18 has `dim_K T=1` and is excluded by the same bound.
- Totally real degree 6 has `dim_K T=3`; the cited Charles theorem and the
  peer report's conditional `rho_5=4` input force `rho_5>=rho+6=10`, a
  contradiction.
- A CM degree must be even, so only degrees 6 and 18 remain. The S6 peer
  report excludes these two branches using its determinant/jump-character
  argument, conditional on the stated `p=5` Frobenius and lattice inputs.

Thus the peer argument's candidate exhaustion has no missing degree-nine
case. If every cited arithmetic and theorem premise in that peer report is
accepted, its conclusion transfers to the identical fixed equation as
`End_HS(T(S0))=E`. This report does not independently rerun or certify the
historical finite-field packets and does not upgrade their conditional
status.

## Consequence for the user's F-multiple criterion

Under the additional fixed half-spin/equalizer hypotheses in
`[internal reference omitted]`,
including `End_HS(T)=E`, the eligible Hodge-map space is one-dimensional
over `F=Q(zeta_7)`. Hence every eligible map is `lambda*i_spin` for a unique
`lambda in F^×`; there is no eligible map outside that orbit under those
hypotheses. Since both `lambda` and its inverse act algebraically on the
carrier equalizer, algebraicity of one representative is equivalent to
algebraicity of every member of its `F^×` orbit.

This is conditional classification of Hodge maps. It neither constructs an
algebraic representative nor proves the existence of a cycle in
`CH^2(S0 x C+ x C-)_Q`. Rational descent and the algebraicity of the specific
cycle remain separate from the orbit calculation.

## Evidence ledger

| Item | State | Evidence boundary |
|---|---|---|
| Fixed equation equals peer `S_D` equation | `PROVED` | Direct coefficient identity above |
| Internal algebraic `E` action | `CONDITIONAL MET` | Fixed-target integral-action certificate and cited van Geemen--Schütt correspondence |
| Candidate degree 9 omission | `CLOSED` | Degree divisibility plus Zarhin lower bound |
| `End_HS(T)=E` | `CONDITIONAL` | S6 peer `p=5` integrated report; not independently recomputed here |
| All eligible Hodge maps are `F^× i_spin` | `CONDITIONAL` | Requires the fixed half-spin/equalizer and exact end-field premises |
| Algebraic cycle realizing the orbit | `OPEN` | No cycle supplied by end-field or representation theory |
| G3/G4 positive witnesses | `0/2` | No actual cycle with nonzero projected mixed class |

## Provenance and controls

- S6 peer integration, read-only: `[internal reference omitted]`.
- Fixed equation and internal action: `[internal reference omitted]`.
- Conditional orbit theorem: `[internal reference omitted]`.
- The candidate degree argument uses Zarhin's K3-type endomorphism theorem; a concise source statement is in Jahnel's lecture notes, https://app.icerm.brown.edu/materials/Slides/sp-f15-w2/K3_surfaces_with_real_multiplication_%5D_Joerg_Jahnel%2C_University_of_Siegen.pdf. The peer `p=5` branch uses Charles, Theorem 1(2), and Elsenhans--Jahnel, Theorem 7.7(b), as cited in the peer report.
- This append-only Half-Spin report does not modify S6 artifacts, the fixed target, or any Goal. No finite-field computation, Lean/CAS, or secondary review system retry was performed. The persistent Goal's review attempt remains consumed as `FAILED_UNCONFIRMED`.
