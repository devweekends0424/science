# Fixed-surface two-divisor incidence product has zero mixed action

**Track:** DICKSON-HALF-SPIN / CONSTRUCTION-FIRST-001  
**Status:** one natural incidence construction is eliminated; the G3 cycle remains OPEN.  
**Scope:** fixed smooth projective K3 surface `S0`, and any smooth projective curves `C+`, `C-`. The argument concerns the full refined intersection of two universal divisor families, not selected components.

## Construction tested

Let `D+` be an effective Cartier divisor on `S0×C+` and `D-` an effective Cartier divisor on `S0×C-`. Pull them back to

`X = S0×C+×C-`

by the projections `pr_{S0,+}` and `pr_{S0,-}`. Form their refined intersection class

`z = pr_{S0,+}^*[D+] · pr_{S0,-}^*[D-] ∈ CH²(X)_Q`.

When the two pulled-back divisors meet properly, this is the fundamental cycle of their full intersection, with its intersection multiplicities. In particular it describes the natural surface incidence in which a point of `S0` lies on one member of each of two curve-parameterized divisor families.

## Cohomological calculation

A K3 surface has `H¹(S0,Q)=0`. By Künneth, every divisor class on `S0×C+` therefore has the form

`[D+] = a+⊗1 + 1⊗b+`,

with `a+∈H²(S0,Q)` and `b+∈H²(C+,Q)`; likewise

`[D-] = a-⊗1 + 1⊗b-`.

This also applies to nontrivial parameter maps into a linear system: their tautological incidence divisors still have no `H¹(S0)⊗H¹(C±)` Künneth term. Pulling back and multiplying gives

`cl(z) = a+∪a- + a+⊗b- + a-⊗b+ + 1⊗(b+∪b-)`,

under the natural Künneth identifications. None of these terms lies in

`H²(S0,Q) ⊗ H¹(C+,Q) ⊗ H¹(C-,Q)`.

For a codimension-two correspondence from `S0` to `C+×C-`, the action on `H²(S0)` with output in the required mixed `H¹(C+)⊗H¹(C-)` summand is determined exactly by that Künneth component. Consequently

`pr_{H¹(C+)⊗H¹(C-)}(z_*|_{H²(S0)}) = 0`,

and in particular its compatible half-spin/equalizer projection is zero on `T(S0)`.

## Limits

This calculation rules out the full refined intersection class of two divisor-incidence families, including families parameterized by nonconstant maps from the prescribed curves into linear systems. It does **not** show that every irreducible component of a reducible/nonproper intersection separately has zero action: components may cancel in the total refined class. A separately selected component, a higher-codimension universal family, a genuinely non-product moduli incidence, or a different cycle class is not covered.

The candidate also does not meet the required nonzero mixed pairing, regardless of whether its support dominates `S0` and both curves. Thus the remaining construction must introduce a cohomology class not expressible as this product of two divisor-incidence classes.

## Status

- Full two-divisor refined-incidence class: `PROJECTED_ACTION_ZERO`.
- Selected irreducible components of a reducible incidence: `OPEN`.
- Arbitrary `CH²(S0×C+×C-)_Q` cycle: `OPEN`.
- G3/G4 and the persistent Goal: `ACTIVE / OPEN`.
- Fixed `S0`, S6 research, support-complex, Hodge-S2, a separate project: unchanged.
- internal workspace review: `FAILED_UNCONFIRMED`; persistent-task attempt already consumed, not repeated.

No computation, Lean/CAS run, or certificate rerun was used. This is a Künneth calculation from `H¹(S0,Q)=0` and the correspondence action formula.
