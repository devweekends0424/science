# DICKSON-HALF-SPIN / graph morphisms to the Prym fourfold are zero

**Status:** conditionally on simplicity of the two half-spin carriers, every
morphism from their product `B=A+ x A-` to the reconstructed Prym fourfold
`Pbar` is constant. Its graph therefore acts trivially on `H^2(Pbar)`,
including when its image is a boundary point or boundary fiber. This closes
the graph-of-a-morphism template only; arbitrary cycles and graphs of
rational maps remain open.

## Typed setup

The reconstructed relative Prym has a smooth projective compactification
`Pbar` of dimension four. Under the conditional fixed half-spin package,
`A+` and `A-` are simple abelian varieties of dimension twelve, so
`B=A+ x A-` has dimension twenty-four. A morphism
`phi:B -> Pbar` would define a graph of dimension twenty-four in
`Pbar x B` (codimension four), with correspondence action

`[Graph(phi)]_* = phi^*: H^2(Pbar,Q) -> H^2(B,Q)`.

## Image-dimension lemma for `B`

For a morphism `f:B -> Y` to a projective variety, choose an ample line
bundle `H` on `Y` and put `L=f^*H`. If `r=dim f(B)`, then the numerical
dimension of the nef line bundle `L` is `r`: powers above `r` vanish, while
`L^r` has positive intersection against a complementary ample class on `B`.

For a nef line bundle on an abelian variety, its numerical dimension equals
the dimension of the quotient by the connected kernel of the associated
homomorphism `phi_L:B -> B^vee`. Thus `r` is the dimension of an abelian
quotient of `B`.

Every nonzero abelian quotient of `B` has dimension at least twelve. Indeed,
its simple isogeny factors must be among the two simple 12-dimensional factors
`A+` and `A-`; quotient dimensions are sums of dimensions of such factors,
including when `A+` and `A-` are isogenous. Therefore every nonconstant
morphism from `B` has image dimension at least twelve.

Since `dim(Pbar)=4`, any morphism `B -> Pbar` is constant. The argument
places no restriction on which fiber contains its image, so it covers
boundary fibers as well as the smooth Prym locus.

## Graph action and limits

For constant `phi`, pullback on positive-degree cohomology is zero:

`phi^*|H^2(Pbar)=0`.

Hence every graph cycle of a morphism `B -> Pbar` has zero action on
`I(T(S0))`; applying the algebraic equalizer or half-spin projector still
gives zero. This includes the previously separated boundary-fiber graph
case.

The conclusion is conditional on both carrier varieties being simple of
dimension twelve. That simplicity is conditional on the fixed half-spin
representation package; it is not implied by the stipulated ranks alone.
The argument does not cover graphs of rational maps `B -->> Pbar` after
resolving indeterminacies, nor general cycles in `CH^4(Pbar x B)_Q` whose
support is not a graph. Such cycles may carry the required
`H^6(Pbar) x H^2(B)` Kunneth component and remain the core open problem.

- Morphism graph `B -> Pbar`: `PROJECTED_ACTION_ZERO`, conditionally.
- Boundary-fiber graph: `PROJECTED_ACTION_ZERO`, under the same condition.
- Rational-map graph / arbitrary `CH^4(Pbar x B)_Q`: `OPEN`.
- Fixed-surface G3 cycle and nonzero `W` projection: `OPEN`.

## Correction and provenance

This report supersedes the narrower `2026-12-13-pbar-smooth-fiber-graph-zero.md`.
That earlier note correctly handled maps landing over the smooth open but used
an invalid general claim that maps from abelian varieties to `P1` are
constant. The present proof instead uses the dimensions of abelian quotients
and does not rely on that claim. Its conclusion covers all morphisms to the
fourfold, conditional on carrier simplicity.

The internal class `I(T)` and its Leray placement are recorded in
`math/hodge/dickson-half-spin/certificates/2026-12-13-reconstructed-g2-internal-split.md`.
The conditional simplicity of the carriers is analyzed in
`math/hodge/dickson-half-spin/reports/2026-12-13-dickson-half-spin-poincare-carrier-dimension-obstruction.md`.
No withdrawn OpenAI theorem, computation, Lean/CAS, or other research-lane
mutation is used. The persistent internal workspace review attempt remains consumed as
`FAILED_UNCONFIRMED` and was not repeated.
