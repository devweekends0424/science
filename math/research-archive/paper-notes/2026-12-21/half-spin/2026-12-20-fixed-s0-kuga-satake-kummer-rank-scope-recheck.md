# Fixed-S0 Kuga-Satake algebraicity: generalized-Kummer rank gate recheck

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Status:** `KNOWN_KUMMER_SHORTCUT_OUT_OF_SCOPE / FIXED_S0_G3_OPEN`\
**Fixed target:** unchanged `S0: y^2=x^3+x+1+(x+2)D7(t)`.\
**Test pairs:** not used; no carrier identification is inferred.

## Question checked

Can the fixed-S0 half-spin algebraicity obligation be closed by transferring
to a K3 surface associated with a generalized-Kummer variety, using Floccari's
Theorem 5.11?

## Primary-source check

Floccari, *K3 Surfaces Associated with Varieties of Generalized Kummer Type*,
Theorem 5.11 states its Kuga-Satake algebraicity result under an isometric
embedding

```text
T(S)_Q -> (U_Q^3 + <-m>_Q),
```

whose target has rational dimension seven. The same source states in §3.3
that Kuga-Satake algebraicity is widely open outside the listed cases. The
source was read at the author's university PDF, lines 130-134 and 613-625:
<https://amor.cms.hu-berlin.de/~floccars/K3s.pdf>.

For the frozen target, the accepted input is `rank_Q T(S0)=18`. An injective
linear map from this 18-dimensional space into a 7-dimensional rational
quadratic space cannot exist. Therefore Theorem 5.11 does not apply. The
generalized-Kummer route cannot supply the missing algebraic lift

```text
alpha_spin in Hdg^2(S0 x A1 x A2)
```

from the current hypotheses. This is a scope exclusion for this theorem, not
a non-algebraicity result for `alpha_spin` and not a general obstruction to
other geometric constructions.

## Consequence for the active route

The fixed-geometry half-spin carriers remain conditionally constructed from
the fixed period and Clifford data. The first positive G3 obligation remains
an actual cycle in `CH^2(S0 x A1 x A2)_Q` with nonzero prescribed mixed
`F`-equalizer projection, or a different fixed-target algebraic cycle with
the same nonzero projected action. No test pair is substituted for `A1,A2`.

The generalized-Kummer transfer is closed as an unavailable shortcut under
the rank input. The overall Goal remains `ACTIVE`; G3/G4 remain open. No
cycle, proof of non-algebraicity, or Hodge-conjecture result is claimed.

## Provenance and controls

- Frozen rank and fixed-model data: `[internal reference omitted]`.
- Fixed-period carriers and exact remaining lift: `[internal reference omitted]` and `[internal reference omitted]`.
- Conditional curve transfer: `[internal reference omitted]`.
- Independent primary source: Floccari, Theorem 5.11 and §3.3, linked above.

No computation, Lean/CAS, Goal mutation, external publication, or secondary review system
retry was performed. S6-MAIN, support-complex, HODGE-0A, QUARTA, and the
fixed surface are unchanged. No withdrawn OpenAI theorem is used.
