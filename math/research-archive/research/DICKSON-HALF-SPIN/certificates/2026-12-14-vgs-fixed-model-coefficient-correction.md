# Correction: exact coefficient binding to the VGS degree-seven family

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `FIXED_MODEL_BINDING_CORRECTED / INTERNAL_E_ACTION_ONLY`. This corrects the coefficient tuple in the historical binding note. It does not change the fixed surface, establish its full endomorphism field, or construct G3.

## Fixed equation and exact comparison

Keep the frozen target unchanged:

`S0: y^2 = x^3 + x + 1 + (x+2)D7(t)`,

where `D7(t)=t^7-7t^5+14t^3-7t`.

Expanding the right side gives

`y^2 = x^3 + (1+D7(t))x + (1+2D7(t))`.

The published §5.4 equation of van Geemen--Schütt is

`y^2 = x^3 + (b1 t^7+b0)x + (c1 t^7+c0)`,

followed by replacing `t^7` by `p_{7,a}(t)`. Since `p_{7,1}=D7`, the exact coefficient choice for the frozen target is

`(b1,b0,c1,c0)=(1,1,2,1)`.

Then the substituted equation is exactly the frozen equation, with the identity coordinate change. Equivalently, before the Dickson substitution the rational elliptic surface is

`y^2 = x^3 + (u+1)x + (2u+1)`.

## Historical correction

The earlier note `2026-12-12-dickson-half-spin-vgs-fixed-model-binding.md` wrote the expanded equation as

`x^3 + D7(t)x + (1+2D7(t))`

and recorded `(b1,b0,c1,c0)=(1,0,2,1)`. Those two expressions omit the fixed target's `+x` term and are not equal to the frozen equation. The family membership conclusion is repaired by changing only the coefficient tuple to `(1,1,2,1)` and using the correct expanded coefficient `1+D7(t)`. The old file is retained as historical evidence; this addendum is the corrected binding.

## Exact scope of the cited result

Van Geemen--Schütt, Proposition 4.6, applies for `n=7`, nonzero Dickson parameter `a=1`, when the resulting model is a K3. It gives the cubic real field `E=Q(ζ7+ζ7^{-1})` as a Hodge endomorphism subfield for the constructed transcendental Hodge structure. Their §§4.7--4.8 realize the generator by the order-seven graph sum on the auxiliary dihedral cover and descend the corresponding algebraic self-correspondence to the K3 model.

This establishes an algebraic internal `E`-action for this member under the cited smooth/projective-model hypotheses. It does not prove `End_HS(T(S0))=E` for the fixed member, does not supply the rank-four `F=Q(ζ7)` curve factors, and does not construct the external cycle `CH^2(S0×C+×C-)_Q` or its prescribed nonzero equalizer projection. The VGS self-correspondence is not a substitute for G3.

## Roadmap classification

- Exact equation-to-family coefficient match: `PROVED` by coefficient identity with tuple `(1,1,2,1)`.
- Internal cubic real multiplication by an algebraic self-correspondence: `SUPPORTED` by VGS Proposition 4.6 and §§4.7--4.8, subject to the fixed smooth-projective model identification.
- Full fixed-fiber endomorphism field, polarization/half-spin package: not upgraded by this note.
- G3 external algebraic cycle and G4 nonzero equalizer projection: `OPEN`.
- No S6 research, support-complex, Hodge-S2, or a separate project Goal or artifact is changed. No withdrawn OpenAI theorem is used. The persistent Goal's internal workspace review remains consumed as `FAILED_UNCONFIRMED`; no retry, Lean, or CAS was run.

## Primary source

B. van Geemen and M. Schütt, “On families of K3 surfaces with real multiplication,” *Forum of Mathematics, Sigma* 13 (2025), e2, DOI `10.1017/fms.2024.146`, arXiv:2310.05196. The general coefficient form and Dickson substitution are in §5.4, Eq. (5.2) and its following paragraph; Proposition 4.6 and §§4.7--4.8 give the RM action and its algebraic graph-cycle realization: https://www.cambridge.org/core/services/aop-cambridge-core/content/view/26D90B781A518CB95969B4473C8852C8/S2050509424001464a.pdf
