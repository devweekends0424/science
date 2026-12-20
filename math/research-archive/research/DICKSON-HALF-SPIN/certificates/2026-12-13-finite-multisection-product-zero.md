# Lane C: finite Prym multisections times divisor classes are zero on the spin input

**Track:** DICKSON-HALF-SPIN / CONSTRUCTION-FIRST-001  
**Decision:** the elementary finite-point/multisection product candidate is eliminated; a genuinely mixed incidence class remains necessary.  
**Goal:** active and OPEN. internal workspace review allowance remains consumed for the persistent Goal; no retry.

## Candidate class and degree check

Use the reconstructed smooth projective fourfold `P̄` and fixed abelian product `B=A₊×A₋`. Let `Z⊂P̄` be any algebraic curve (for example, the closure of a finite Prym point configuration transported along a finite cover of the base), and let `D⊂B` be a divisor. The external product

`Λ=[Z]×[D] ∈ CH⁴(P̄×B)_Q`

has the correct codimension for a degree-preserving correspondence `H²(P̄)→H²(B)`: `[Z]` has codimension three on the fourfold and `[D]` codimension one on `B`.

## Vanishing on the required Hodge input

For `ω∈H^{2,0}(S₀)`, the internal correspondence gives `I(ω)∈H^{2,0}(P̄)` if it is a nonzero Hodge morphism as required by G2. The external-product correspondence acts by

`Λ_* I(ω) = (∫_{P̄} I(ω)∪[Z]) [D]`.

Since `[Z]` is an algebraic cycle class of Hodge type `(3,3)`, the integrand has type `(5,3)`, so its integral on the fourfold is zero. Equivalently, any algebraic correspondence preserves Hodge type, while this product correspondence can only return a multiple of the divisor class `[D]`, which is type `(1,1)` and has no `(2,0)` component. Therefore

`P_eq Λ_* I(ω)=0`.

The same conclusion holds for every rational linear combination of such products, regardless of the chosen finite point configuration, curve, or divisor on `B`.

## Construction consequence

This closes the product-only realization of Lane C. A successful class in `CH⁴(P̄×B)_Q` must have a non-product Künneth component in

`H²(P̄,Q)⊗H²(B,Q)`

that couples `H^{2,0}(P̄)` to the required `(2,0)` part of the mixed equalizer in `H²(B)`. A finite multisection by itself, or multiplied by a divisor on `B`, cannot supply that component. A viable support must carry genuinely varying incidence over `B`, or arise from a higher Chern class of a concrete family on `P̄×B`; neither is currently constructed.

This is narrower than the full Lane C in the objective: it does not exclude non-product finite correspondences, nontrivial incidence loci, or arbitrary cycles in `CH⁴(P̄×B)`. It also does not alter the fixed curve-level target `Γ∈CH²(S₀×C₊×C₋)_Q`.

## Status and provenance

- Candidate formula and codimension: `PROVED` by the product Chow-class calculation above.
- Projected nonvanishing for this class: `FAILED` by Hodge type.
- Arbitrary Lane C cycle / G3: `OPEN`.
- Next minimum: produce one explicit non-product incidence/support cycle or a specified perfect complex on the fixed `P̄×B`, then compute its mixed Künneth component and the prescribed scalar pairing.

The dimension-four Prym model is the one in `2026-12-12-dickson-half-spin-relative-prym-family-construction.md`; its identification with any separately named historical `P̄` remains UNKNOWN. No computation, Lean/CAS, or Goal mutation was performed. No other research Goal or lane was changed.
