# Strong canonical-form bound for a common G3 support

**Date:** 2026-12-14   
**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `p_g_LOWER_BOUND_STRENGTHENED_TO_676 / G3_OPEN`

## Statement

Let (C_+,C_-) be smooth projective curves over \(\mathbb C\) of genera
\(g_+,g_-\ge 1\), let \(B=C_+\times C_-\), and let
\(g:Z\to B\) be a dominant generically finite morphism from a smooth
projective surface. Then

```text
p_g(Z) >= p_g(B) = g_+ g_-.
```

For the explicit cyclic-14 carrier family with \(g_+=g_-=26\), this gives
\(p_g(Z)\ge676\). This strengthens the weaker \(p_g\ge51\) consequence
recorded in `2026-12-14-g3-common-support-geometric-genus-bound.md`.

## Proof

The canonical bundle of the product is
\(K_B\simeq p_+^*K_{C_+}\otimes p_-^*K_{C_-}\), so Kunneth gives

```text
H^0(B,K_B) = H^0(C_+,K_C+) tensor H^0(C_-,K_C-),
dim H^0(B,K_B) = g_+ g_-.
```

Because \(g\) is dominant and generically finite over a field of
characteristic zero, it is generically etale. On the dense etale locus,
pullback of a nonzero top differential is nonzero. Thus
\(g^*:H^0(B,K_B)\to H^0(Z,K_Z)\) is injective: if a pulled-back form
vanished on \(Z\), it would vanish on the dense etale locus and hence the
original form would vanish on a dense open subset of \(B\). Taking
dimensions proves the bound.

The argument does not require the maximal-Albanese-dimension
generic-vanishing theorem used for the weaker bound.

## Relevance and limits

The dominant-support criterion says a nonzero G3 mixed action requires a
surface component whose normalization maps generically finitely to the
fixed carrier product \(B\). This certificate therefore gives that same
component the stronger necessary bound above, under the specified smooth
projective carrier and support hypotheses.

This is not an obstruction for arbitrary common supports: \(B\) itself
has \(p_g(B)=676\), though this does not assert a map \(B\to S_0\) or a
G3 cycle. It does not construct a support, prove nonzero mixed action, bind
the symbolic carrier family to an unspecified fixed fiber, or establish
G4. G3/G4 remain open and the positive-gate count is unchanged.

## Dependencies

- `2026-12-14-g3-dominant-support-correspondence-criterion.md` (necessary
  support dominates both factors; use its corrected companion for the
  mixed-projection argument).
- `2026-12-13-cyclic14-twisted-two-carriers.md` (explicit carrier genus 26).
- Kunneth for global sections of an exterior tensor product and generic
  separability in characteristic zero.

No computation, Lean/CAS, Goal mutation, or internal workspace retry was performed. This
certificate is saved locally and indexed in the an internal research reference
repository. The persistent Goal remains active. Fixed \(S_0\), S6 research,
support-complex, Hodge-S2, and a separate project are unchanged. No withdrawn OpenAI
theorem is used.
