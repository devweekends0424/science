# DICKSON-HALF-SPIN / split product base-change component criterion

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** if a generically finite map from a product of curves makes the fixed double-cover branch function a square, the base change splits into two dominating components. Each component gives a nonzero correspondence on `T(S0)`; the pair cancels under the full trace. This is a conditional producer criterion, not an actual construction of the required half-spin cycle.

## Fixed quadratic function field

Let `X=P¹_x×P¹_t` and write the frozen surface's function field as

`C(S0)=C(X)(√F)`, `F(x,t)=x³+x+1+(x+2)D7(t)`.

Let `C,D` be smooth projective curves and let
`g:Y=C×D→X` be a dominant generically finite morphism of degree `n`.
Assume the explicit square condition

`F(g(c,d))=h(c,d)^2` in `C(Y)^×`.

Then `n` is even and `C(S0)` embeds into `C(Y)` in two ways, sending
`√F` to `h` and `−h`. Consequently

`C(S0)⊗_{C(X)}C(Y) ≅ C(Y)×C(Y)`.

The normalization of the fiber product has exactly two irreducible
components `Y_+` and `Y_-`, each dominating `Y` and `S0`. The induced
rational maps `φ_±:Y⇢S0` are generically finite of degree `n/2`, and
`φ_-=ι∘φ_+`, where `ι` is the deck involution of `S0→X`.

## Component correspondences and nonzero action

Resolve `φ_±` and take the transposed graph cycles

`Γ_±={}^{t}Γ_{φ_±} ∈ CH²(S0×Y)_Q`.

They act on `H²(S0)` by `φ_±^*`. Since each `φ_±` is generically finite
and separable in characteristic zero, pullback of a nonzero holomorphic
two-form is nonzero. Thus `Γ_±` act nontrivially on `H^{2,0}(S0)` and on
`T(S0)`.

The quotient `X` is rational, so the invariant part of `H²(S0)` under `ι`
is algebraic (including resolution components); hence `ι^*=-I` on
`T(S0)`. Therefore

`Γ_-|_{T(S0)} = −Γ_+|_{T(S0)}`,

and the full fiber-product graph `Γ_++Γ_-` has zero action on `T(S0)`, in
agreement with the trace calculation for the nonsplit/full graph.

This explains exactly how a selected component could evade the full-trace
vanishing: it needs an actual square identity and one must retain a single
component instead of summing the two conjugates.

## Remaining half-spin condition

The argument gives a nonzero algebraic map

`T(S0) → H¹(C,Q)⊗H¹(D,Q)`

from the mixed Künneth component of `H²(Y)`. It does **not** show that
curves `C,D` realize the fixed rank-four `F` carriers, or that the
specified algebraic equalizer/half-spin projector is nonzero on this map.
Those are separate necessary checks. For a G3 construction, an explicit
solution must provide `C,D`, `g`, and `h`, and then verify both carrier
binding and the exact projected nonvanishing.

## Exact unresolved construction

The remaining geometric equation is to find smooth projective `C,D`,
nonconstant rational functions `x(c,d),t(c,d)`, and `h(c,d)` such that
`(x,t):C×D→P¹×P¹` is dominant generically finite and

`h(c,d)^2=x(c,d)^3+x(c,d)+1+(x(c,d)+2)D7(t(c,d))`.

No such tuple is constructed here. Independent coordinate covers cannot
satisfy it because the fixed mixed branch divisor has odd valuation after
those covers, as proved in
`2026-12-13-dickson-half-spin-separated-basechange-trace-zero.md`; the
present criterion allows non-separated `g` and mixed ramification.

## Provenance and limits

The splitting is the elementary tensor-product decomposition for a
quadratic function-field extension that becomes split after adjoining a
square root. Nonvanishing follows from separability and dominance of
`φ_±`; cancellation follows from the deck involution. The statement is
conditional and proves neither existence of `g` nor the half-spin
projection. No computation, CAS, Lean, curve search, or other-lane change
was performed. internal workspace remains `FAILED_UNCONFIRMED`, consumed for the
persistent Goal and not retried. Fixed `S0`, S6 research, support-complex,
Hodge-S2, a separate project, and the live Goal remain unchanged.
