# DICKSON-HALF-SPIN / exact residual in the degree-six product-base-change route

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** the degree-six branch valuation pattern is proved for finite base morphisms; the conditional Galois-cubic obstruction also applies to rational lifts. The non-Galois cubic lift is not excluded or constructed. The fixed-target cycle remains `OPEN`.

## Fixed setting

Keep the frozen surface

`S0: y^2 = x^3 + x + 1 + (x+2)D7(t)`

and put `X=P1_x x P1_t`, `K=C(X)`, and

`K(S0)=K(sqrt(P))`, `P=x^3+x+1+(x+2)D7(t)`.

Let `Y=C+ x C-` be one of the stipulated high-genus product carriers, with
`g(C+),g(C-) >= 12`, and let `g:Y --> X` be a dominant generically finite
rational map of degree `d` for which `g*P` is a square in `C(Y)`. Then the
quadratic function-field extension embeds in `C(Y)` and gives a dominant
rational lift `pi:Y --> S0` with

`d=2 deg(pi)`.

The exact square-class condition includes both even divisorial valuations
and vanishing of the residual half-divisor class in `Pic(Y)[2]`; valuation
parity alone is not sufficient.

## What is closed in this route

1. `d` is even, and the degree-two product-to-K3 obstruction excludes
   `d=2` and `d=4` for these carriers.
2. For finite morphisms `g`, the boundary valuation argument gives `4|d`;
   consequently a finite split base change in this carrier range has
   `d>=8`.
3. If `d=6`, then `pi` has degree three. For a **finite morphism** `g`,
   the boundary divisibility already rules this out. The separate branch
   certificate's unique index-two/residue-degree-three pattern is therefore
   only a conditional local calculation, not a realizable finite candidate.
   For a rational map, the
   same conclusion is not currently justified: valuations centered at
   indeterminacy points can appear on a resolution, and their residue curves
   need not have genus at least twelve.
4. A Galois cyclic degree-three map from the product to a K3 is excluded for
   `g(C+),g(C-)>=4` by the invariant `p_g`/Chevalley--Weil argument in
   `2026-12-13-product-curves-no-galois-degree3-k3-map.md`.

Thus a finite degree-six split base map is impossible. Among rational
degree-six split base maps, the Galois cyclic degree-three lift is excluded
when the lift is a dominant rational map from the high-genus product. The
remaining rational degree-six case is a non-Galois degree-three lift. Its
branch pattern is not fully classified here because exceptional divisorial
valuations are an additional open obligation. No such lift is constructed
here.

## Why the remaining case is genuinely open here

The Galois proof uses an order-three deck automorphism of `C+ x C-` and the
resulting invariant subspaces in `H^1(O)` and `H^2(O)`. A non-Galois cubic
extension has no such deck involution/group action on the source. The
function-field normal closure acts on a different surface, so the same
quotient-invariant calculation cannot be applied to `Y` without additional
geometric input. For finite maps, the branch valuation equation constrains
the normalization of `g^{-1}(B)` but does not, by itself, contradict
Riemann--Hurwitz or construct the required map. For rational base maps, even
the complete branch-component count is open here because resolution
exceptional curves may dominate `B`.

In particular, the divisor `D -> B` of degree three has genus at least
twelve because it maps nontrivially to at least one high-genus factor. This
is compatible with a degree-three map to the genus-nine curve `B`; the
genus inequality points in the allowed direction and is not a contradiction.

## Scope boundary

This certificate does not exclude:

- non-Galois degree-three lifts in the degree-six split route;
- rational maps of degree at least four from the product to `S0`;
- non-finite rational base maps with exceptional divisors, beyond the
  established degree bounds;
- non-base-change product dominations or non-graph cycles on
  `S0 x C+ x C-`;
- cycles whose nonzero class is not represented by a product-curve graph.

It does not infer geometric equivariance or trace cancellation merely from
a nontrivial square class. Such a conclusion requires an actual source
automorphism and a verified commutative equivariance relation for the
specific cycle.

## Minimal next obligation

For the degree-six route only, either:

1. construct the non-Galois cubic rational map and verify the exact
   square-class conditions, then compute the specified algebraic
   `F`-equalizer projection of its graph; or
2. prove an obstruction to that non-Galois cubic map using a theorem whose
   hypotheses apply to this fixed product and fixed `S0`.

The finite degree-six case is already excluded. For rational base maps,
first extend the valuation count to include all exceptional divisorial
valuations, then construct or obstruct the non-Galois degree-three lift.

An independent route remains the direct construction of a dominant
generically finite morphism `C+ x C- --> S0`; its graph has nonzero full
mixed `H^{1,0}(C+) tensor H^{1,0}(C-)` action, but the prescribed equalizer
projection must still be checked. The full product-of-two-divisor
incidence class is already known to have zero mixed action and is not a
substitute.

## Provenance and status

- Fixed model and reconstructed internal G2 correspondence: local
  `2026-12-13-reconstructed-g2-internal-split.md` (cohomological identity
  on the stated reconstructed models, not a Chow identity or G3 cycle).
- Exact square-class and degree gate:
  `2026-12-13-even-basechange-exact-square-class-gate.md`.
- Degree-six branch pattern:
  `2026-12-13-degree6-split-branch-pattern.md`.
- Galois cubic obstruction:
  `2026-12-13-product-curves-no-galois-degree3-k3-map.md`.
- Conditional product-curve graph criterion:
  `2026-12-13-product-curve-dominance-cycle-criterion.md`.
- Full two-divisor incidence has zero mixed action:
  `2026-12-13-divisor-incidence-product-zero.md`.

No new mathematical computation, curve search, Lean/CAS run, Goal mutation,
or other-lane change was made. The required internal workspace review had already been
consumed for this persistent Goal, but an accidental extra wrapper call was
made during this continuation: request `internal workspace-88beadb02e7849bbaeb6b149c81b4e3a`,
result `FAILED_UNCONFIRMED` / `MODEL_CONTEXT_WINDOW_UNKNOWN`, no cloud call.
It is not treated as evidence and will not be retried. No withdrawn OpenAI
result is used. Fixed `S0`, S6 research, support-complex, Hodge-S2, a separate project, and
the active Goal are unchanged.
