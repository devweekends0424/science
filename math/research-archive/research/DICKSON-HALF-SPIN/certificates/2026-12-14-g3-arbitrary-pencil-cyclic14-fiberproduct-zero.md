# Arbitrary fiberwise rational pencils still give one zero cyclic-14 base-change cycle

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `THIS_RATIONAL_PENCIL_FIBERPRODUCT_ROUTE_ZERO / GENERAL_G3_OPEN`  
**Test carrier:** the explicit cyclic-14 curve `C-` in
`reports/2026-12-14-g3-cyclic14-test-pair.md`; no fixed-carrier binding is
claimed.

## Setup

Keep the fixed genus-three `x`-fibration of

```text
S0: y^2=x^3+x+1+(x+2)D7(t)
```

and any nonconstant finite base change of its `x`-line by a curve `C+`.
The geometric generic fiber is `D_q: w^2=D7(t)+q`, genus three, with
nonconstant parameter `q=q(x)`. On that generic fiber, choose **any**
nonconstant rational function

```text
r:D_q --> P1.
```

Use the canonical cyclic map `b:C- -> P1`, of degree 14, from the displayed
cyclic-14 cover equation. Form the fiber product of the pulled-back
genus-three fibration with `C-` over these two maps to `P1`.

## No selected component

Let `K` be the function field of the parameter base, enlarged finitely if
needed to define `r`, and put `k=Kbar`. Work over the geometric generic fiber
`D_q/k`. The cover `C-_k -> P1_k` is still cyclic Galois of degree 14. Its
intermediate curves are exactly the subgroup quotients, with genera `0, 2,
12, 26` (the quotient models and Riemann--Hurwitz calculations are in
`2026-12-14-g3-all-cyclic14-quotient-routes-ruled-out.md`).

The rational function `r` embeds `k(P1)` into `k(D_q)`. If `k(D_q)` and
`k(C-)` had a nontrivial intersection over `k(P1)`, it would be a proper
intermediate field of the cyclic-14 Galois extension `k(C-)/k(P1)`. Its
smooth projective curve would have genus 0, 2, 12, or 26. A genus-2, 12, or
26 intersection would give a map from the geometric generic `D_q` to a
fixed positive-genus quotient of `C-`, ruled out by
`2026-12-14-g3-no-fixed-positive-genus-common-curve.md`. The only genus-zero
quotient is the quotient by the whole group, which is the base field
`k(P1)` itself; there is no proper genus-zero intermediate field. Thus

```text
k(D_q) intersect_{k(P1)} k(C-) = k(P1).
```

Because `k(C-)/k(P1)` is Galois, this trivial intersection implies linear
disjointness. The fiber product over the algebraically closed field `k` is
integral. In particular, this construction has no selected component that
could escape the full trace.

## The unique cycle factors through an algebraic-H2 surface

Let `A=C+ x P1`. After resolving the rational map `r` on the
base-changed surface `Z0`, the maps

```text
p:Z0 --> S0,
rho:Z0 --> A,   rho=(base point in C+, r on the fiber),
```

are generically finite. If `r` is defined only after a finite base change
`C+' -> C+`, use `A'=C+' x P1` and push forward afterward; the vanishing
below holds already over `A'`. The maps define a codimension-two correspondence
`Gamma_r in CH^2(S0 x A)_Q`. The target has

```text
H^2(A,Q)=H^2(C+,Q) tensor H^0(P1,Q)
          + H^0(C+,Q) tensor H^2(P1,Q),
```

so every class in `H^2(A,Q)` is algebraic of type `(1,1)`. Since the
fixed transcendental Hodge structure `T(S0)` is simple and has
`h^{2,0}=1`, the Hodge morphism induced by `Gamma_r` satisfies

```text
Gamma_{r,*}|T(S0)=0.
```

The full fiber-product cycle on `S0 x (C+ x C-)` is the composition of
`Gamma_r` with the transpose graph of
`beta=id_{C+} x b:C+ x C- -> A` (or the finite-base-change version).
The map `beta` is finite. Over the generic point of `Z0`, the fiber product
is integral and generically reduced by the field calculation above, so its
closure is the unique two-dimensional component of the composed
correspondence, with generic multiplicity one. Indeed, the projection
`Z0 x_A (C+ x C-) -> Z0` is finite because `beta` is finite. Every
two-dimensional component therefore dominates the surface `Z0`; the
geometric generic fiber calculation gives exactly one such component and
generic multiplicity one. Components supported over the boundary cannot
be additional surface components. This is a statement about this resolved
proper model, not a claim that the open fiber product itself is already
proper.

Consequently the action of the full cycle on `T(S0)` factors as
`T(S0) -> H^2(A,Q) -> H^2(C+ x C-,Q)`. Its first arrow is zero by the
preceding algebraic-H2 argument. All subsequent mixed Kunneth,
curve-projector, and equalizer projections of this full cycle are therefore
zero as well. The conclusion remains valid after finite base change
`C+'->C+`: apply the same argument to `A'=C+' x P1` and then compose with
the proper pushforward induced by `C+'x C-->C+x C-`.

## Scope

This closes the fiber-product construction using the fixed genus-three
`x`-fibration, an arbitrary nonconstant rational pencil on its generic
fiber, and the canonical cyclic-14 map `C- -> P1`. It does not exclude a
different map from a common surface to `S0` and `C+ x C-`, a different
fibration of `S0`, a different map on `C-`, a cycle not obtained by this
fiber product, or any fixed-carrier route. G3 remains open.

## Provenance

- Cyclic-14 intermediate-quotient genera:
  `2026-12-14-g3-all-cyclic14-quotient-routes-ruled-out.md`.
- No fixed positive-genus target map from generic `D_q`:
  `2026-12-14-g3-no-fixed-positive-genus-common-curve.md`.
- Fixed-target Hodge simplicity:
  `certificates/2026-12-14-k3-transcendental-hodge-simplicity.md`.
- The canonical `P1_x x P1_t` full-push-pull zero is separately recorded
  in `reports/2026-12-14-g3-test-pair-next-obligation.md`; the current
  factorization is through `C+ x P1` and uses the same algebraic-H2
  principle, not that narrower factorization.

No computation, Lean/CAS, broad search, Goal mutation, external publication,
or internal workspace retry was performed. The persistent internal workspace allowance remains
consumed as `FAILED_UNCONFIRMED`. S0, S6 research, support-complex, Hodge-S2,
and a separate project are unchanged. No withdrawn OpenAI theorem is used.
