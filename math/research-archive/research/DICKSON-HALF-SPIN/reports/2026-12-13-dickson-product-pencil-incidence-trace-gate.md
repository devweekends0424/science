# DICKSON-HALF-SPIN / product-pencil incidence trace gate

Status: the full graph correspondence from a product-of-curves base change
of a generically finite rational map `S0 --> P1 x P1` has zero action on
`H^{2,0}(S0)`. If the normalized fiber product has a unique component
dominating `S0`, that component also acts as zero on `T(S0)` under the
standard simplicity condition. This excludes that graph construction class,
not arbitrary cycles in `CH^2(S0 x C+ x C-)_Q`.

## Statement

Let `S` be a smooth projective K3 surface, let
`X=P1 x P1`, and let `f:S --> X` be a dominant generically finite rational
map. Resolve its indeterminacies. Let `Y=C+ x C-` be a product of smooth
projective curves equipped with any dominant generically finite morphism
`g:Y -> X`; this map need not split as a product of two curve maps.

Form the normalized fiber product over `X0`, take closures and smooth
projective resolutions of its irreducible components, and let
`p_j:D_j -> S`, `q_j:D_j -> Y` be the induced maps. The full graph cycle is

`Gamma = sum_j (p_j,q_j)_*[D_j] in CH^2(S x Y)_Q`,

with the natural generic multiplicities. Its action on `H^{2,0}(S)` is zero.
Consequently the sum of the actions of all components dominating `S` is
zero on `T(S)`; components whose image in `S` is a curve or point act
trivially on `T(S)`. If exactly one component dominates `S` and
`T(S)` is simple as a rational Hodge structure, that component has zero
action on `T(S)`.

## Proof

Resolve `f` without changing `H^{2,0}` and restrict to a dense open locus
where `f` and `g` are finite flat. The correspondence action of the full
fiber product is the trace along the base-changed finite map. Proper
pushforward for `f` is a Hodge map

`f_*: H^{2,0}(S) -> H^{2,0}(P1 x P1)`.

The target is zero, so `f_*omega=0` for every holomorphic two-form `omega`.
Finite flat base change commutes with this trace on the common open locus;
therefore `sum_j q_{j*}p_j^*omega=0` there. The result is a holomorphic
two-form on `Y`; vanishing on a dense open implies it vanishes globally.
Resolving or closing the correspondences changes only classes supported
over curves or points of `S`, which have zero action on `T(S)` by
orthogonality to `NS(S)`.

For an individual component whose image in `S` is a curve or point, the
same support-factorization argument shows its action on `T(S)` is zero. Thus
only components dominating `S` can contribute to the total, and their sum
acts by zero. If there is exactly one such component, its action on `T(S)`
kills `H^{2,0}(S)`. Since a projective K3's rational transcendental Hodge
structure is simple, that Hodge morphism is zero on all of `T(S)`.

## Consequence for the fixed Dickson target

The fixed-coordinate construction with `S0 -> P1_x x P1_t` is a special
case. Its quadratic cover has a reduced mixed branch component; independent
curve covers of the two factors ramify only along vertical and horizontal
divisors, so the normalized base change is connected. The existing
`2026-12-13-dickson-half-spin-separated-basechange-trace-zero.md` already
proves its deck-involution trace directly. The theorem here shows that the
same full-graph trace obstruction applies to any generically finite map from
a product of curves to the rational base, provided the support is the full
fiber-product graph for a generically finite rational map from the fixed
surface.

This does not rule out a selected component when the product base change is
reducible and has at least two components dominating `S0`. It also does not
rule out a surface correspondence not obtained by base-changing one
generically finite map `S0 --> P1 x P1`, or any other cycle in the full
Chow group.

## Status and next minimal obligation

- Full product-pencil base-change graph cycle: `H20_ACTION_ZERO`.
- Unique `S0`-dominating component: `T_ACTION_ZERO` under simplicity of
  `T(S0)`.
- Multiple `S0`-dominating components in a reducible fiber product:
  `OPEN`; individual actions may cancel in the total trace.
- Non-base-change dominant surface correspondence: `OPEN`.
- Required G3 cycle and nonzero half-spin projection: `OPEN`.

Next minimal obligation: either construct an explicit reducible product-pencil
base change with at least two `S0`-dominating components and prove one
component has nonzero half-spin action, or construct a dominant surface
correspondence that does not arise from this full fiber-product graph.

## Provenance

- Fixed equation and specific coordinate trace calculation:
  `math/hodge/dickson-half-spin/reports/2026-12-13-dickson-half-spin-separated-basechange-trace-zero.md`.
- Support criterion for components not dominating `S0`:
  `math/hodge/dickson-half-spin/reports/2026-12-12-dickson-half-spin-support-dominance-gate.md`.
- This extension is a characteristic-zero trace/base-change argument. No
  Lean, CAS, heavy computation, or curve search was run.
- No withdrawn OpenAI theorem is used. internal workspace review remains consumed as
  `FAILED_UNCONFIRMED` for the persistent Goal and was not retried. The
  fixed target, G2 interface, Hodge-S2, S6 research, support-complex, a separate project, and
  live Goal status are unchanged.
