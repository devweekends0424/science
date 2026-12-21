# Correction: the fixed real cubic action does not exclude a CM end field

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Status:** `CM_ROUTE_APPLICABILITY_UNKNOWN / FIXED_END_FIELD_UNKNOWN`\
**Fixed target:** unchanged `S0: y^2=x^3+x+1+(x+2)D7(t)`.

## Correction to the prior shortcut audit

`[internal reference omitted]` says the
CM self-power theorem is inapplicable because the frozen field is real
cubic. That inference is not justified: the fixed evidence establishes an
internal self-adjoint real cubic action

```text
E=Q(zeta_7+zeta_7^(-1)) subset End_HS(T(S0)),
```

but does not establish that this is the *full* endomorphism field. A larger
CM field can contain this real cubic field. The prior report is retained;
this append-only correction supersedes only that applicability row.

## Exact conditional route

Write `K=End_HS(T(S0))`. The fixed rank and internal action give
`[K:Q] | 18` and `3 | [K:Q]`. If `K` is CM, its degree is even, so the only
possibilities from these divisibilities are

```text
[K:Q] = 6 or 18.
```

The exact field `K` has not been determined for this fixed fiber. Varesco,
*The Hodge conjecture for powers of K3 surfaces of Picard number 16*,
Corollary 2.3, states that a complex projective K3 whose endomorphism field
is CM satisfies the Hodge conjecture for all powers. Its hypothesis is the
full endomorphism field, not a chosen subfield; the paper separates CM and
totally-real endomorphism fields in §2 (Theorem 2.2, Corollary 2.3, and the
discussion of the two cases).

Consequently, if a fixed-fiber proof established that `K` is CM, every
Hodge class on `S0^6` would be algebraic. The target
`W=Lambda^6_E T(S0)` can be cut out inside `H^12(S0^6,Q)` by algebraic
projectors as follows.

1. Choose a rational basis `D_i` of `NS(S0)_Q` and its invertible
   intersection matrix `M=(D_i.D_j)`. The correspondence
   `pi_N = sum_{i,j}(M^{-1})_{ij} D_i x D_j` projects `H^2(S0)` onto
   `NS(S0)_Q`; hence `pi_T=Delta_S0-pi_N` is an algebraic projector onto
   `T(S0)`.
2. Apply `pi_T` on all six factors. Next use the rational diagonal
   idempotent in `E^{tensor_Q 6}`: after splitting `E` it is
   `sum_sigma e_sigma^{tensor 6}`, selecting the terms with the same
   embedding of `E` in all six factors. It is Galois invariant, so descends
   to Q. Since the `E` action on `T` is induced by an algebraic
   correspondence, this is an algebraic projector.
3. Apply the alternating projector
   `1/6! sum_{tau in S6} sign(tau) tau_*`, where `tau` permutes the six
   copies of `S0`. The image of the composite is precisely
   `Lambda^6_E T`, viewed as a three-dimensional Q-subspace of
   `H^12(S0^6,Q)`.

At each real embedding the determinant line has Hodge type `(6,6)`: at the
distinguished embedding the sum of the six `p`-indices is
`2+4*1+0=6`, and at each compact embedding it is `6*1=6`. Therefore the
projector image lies in `Hdg^6(S0^6)`. Under the CM hypothesis Varesco's
theorem supplies algebraic representatives of all these Hodge classes;
applying the same algebraic projectors to their cycle representatives
gives representatives in the image `W`. This proves the conditional
algebraicity of the stated `W` component, not just its Hodge type.

This conditional self-power conclusion does **not** construct the required
G3 cycle in `CH^2(S0 x A1 x A2)_Q` or
`CH^2(S0 x C1 x C2)_Q`. The Kuga--Satake map and the half-spin map remain
Hodge maps unless their algebraicity is separately proved. Nor does the
fixed internal `E` action decide whether `K` is CM or totally real.

## Gate accounting and next obligation

| Item | State |
|---|---|
| Internal fixed `E` action and its algebraicity | `SUPPORTED / FIXED-MODEL-BOUND` by the integral action certificate |
| Exact `K=End_HS(T(S0))` | `UNKNOWN` |
| CM self-power theorem applicability | `UNKNOWN`, conditional on `K` being CM |
| If `K` is CM: algebraicity of `W` in `S0^6` | `CONDITIONAL` by Varesco Cor. 2.3 and the algebraic `E`-alternating projector |
| Algebraic transfer from that self-power result to fixed half-spin carriers | `OPEN` |
| Actual fixed-carrier G3 cycle and G4 projection | `OPEN` |

The next minimal mathematical obligation for this branch is to determine the
full Hodge endomorphism field of this exact `S0` (or exhibit enough of it to
establish the CM condition). Until then, do not label the CM shortcut
applicable or inapplicable. Even if the CM branch succeeds for `W`, the
separate G3 carrier transfer remains required by the active Goal.

Roadmap accounting is unchanged: unconditional baseline `G0=1/6`; conditional
G2 is reported separately; G3/G4 positive witnesses remain `0/2`; reduction
percentage `UNKNOWN`. No fixed model, Goal, S6-MAIN, support-complex,
HODGE-0A, or QUARTA state was changed. No withdrawn OpenAI theorem is used.

## Sources and provenance

- M. Varesco, *The Hodge conjecture for powers of K3 surfaces of Picard
  number 16*, arXiv:2203.09778, §2, especially Theorem 2.2 and Corollary
  2.3: <https://arxiv.org/abs/2203.09778>.
- Fixed internal `E` action and its boundary:
  `[internal reference omitted]`.
- Corrected fixed-fiber End-field status:
  `[internal reference omitted]`.
- Superseded applicability sentence:
  `[internal reference omitted]`.

This is a source-scoped correction and conditional deduction, not a proof
that the fixed `S0` has CM endomorphism field, not a G3 construction, and
not a completion of the Goal. No computation, Lean/CAS, Goal mutation,
external publication, or secondary review system retry was performed.
