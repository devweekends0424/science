# Product-curve dominance criterion for the fixed Dickson K3

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** a sufficient geometric producer for a nonzero mixed cycle is proved conditionally on a dominant morphism from a product of curves. Existence for the fixed `S0` and the required equalizer projection remain OPEN.  
**Fixed target:** `S0: y²=x³+x+1+(x+2)D7(t)`.

## Proposition

Let `C+`, `C-` be smooth projective curves and let

`π:C+×C- -> S0`

be a dominant generically finite morphism of degree `d>0`. Write
`D=C+×C-` and let `Γπ⊂S0×D` be the graph with its fundamental-cycle
multiplicity. Then

`Γπ ∈ CH²(S0×C+×C-)_Q`

and its correspondence action is `π* : H²(S0,Q)->H²(D,Q)`. In particular,
for every nonzero `ω∈H^{2,0}(S0)`,

`(Γπ)_*(ω)=π*ω ≠ 0`,

and this class lies in

`H^{1,0}(C+)⊗H^{1,0}(C-) ⊂ H^{2,0}(D)`.

Thus a dominant product-of-curves parametrization would give a concrete
nonzero mixed Hodge map before applying the specified curve projectors and
`F`-equalizer projector.

## Proof

The graph is isomorphic to `D`, hence has dimension two. The ambient product
`S0×D` has dimension four, so its graph class has codimension two. Under the
correspondence convention

`(Γπ)_*(α)=pr_D*(pr_S0*α ∪ cl(Γπ))`,

the graph identity gives `(Γπ)_*=π*` by the projection formula.

Since `π` is dominant and generically finite in characteristic zero, it is
generically étale. On a dense open subset, its differential is an
isomorphism. A nonzero holomorphic two-form on the smooth surface `S0` is
nonzero on a dense open; its pullback is therefore nonzero on that open and
so is nonzero globally. Finally, Künneth and the curve dimensions give

`H^{2,0}(C+×C-)=H^{1,0}(C+)⊗H^{1,0}(C-)`.

This proves nonvanishing in the full mixed block. It does **not** prove that
the projection of this class to the prescribed `F`-equalizer is nonzero.

## Why this is a distinct candidate class

This graph cycle is not the full intersection of two pulled-back Cartier
divisors on `S0×C+×C-`; those divisor-product classes have zero action on
`H^{2,0}(S0)` because `H¹(S0)=0`. Nor is it the full graph cycle obtained
from the fixed rational map `S0 --> P¹_x×P¹_t` after independent covers of
the two coordinate lines: that specific base-change trace has a separate
zero theorem. Here the needed input is a dominant morphism in the opposite
direction, from a product of positive-genus curves to the fixed `S0`.

If such a `π` is found and its graph action survives the algebraic curve
projectors and the specified equalizer, the graph itself is the required
`CH²` cycle; no independent construction of an abstract Hodge class is then
needed. Conversely, the argument supplies no such `π`, and does not claim
that every useful cycle must be a graph.

## Exact remaining obligations

1. Construct smooth projective curves `C+`, `C-` and a dominant generically
   finite morphism `π:C_+ × C_- → S0` for the unchanged fixed equation.
2. Equip `H¹(C±)` with the required algebraic rank-four `F`-projectors and
   verify that the induced `π*|T(S0)` has nonzero projection to the specified
   equalizer (and hence to the half-spin wedge-square line).
3. If the map is initially rational, resolve its indeterminacies and check
   that the resulting graph correspondence has the same nonzero action on
   `H^{2,0}` and the required projected action.

The previously audited coordinate-separated double-base-change family is
not a realization of item 1: its mixed branch divisor keeps that cover
connected and the full trace is zero. This certificate does not exclude
other product-curve dominations, nor any non-graph cycle.

## Status and provenance

- Conditional graph construction and nonzero full mixed `H^{1,0}⊗H^{1,0}`
  action: `PROVED`.
- Existence of a product-curve dominant cover of this exact `S0`:
  `OPEN`.
- Nonzero prescribed equalizer projection: `OPEN`.
- Fixed-target G3/G4 and persistent Goal: `ACTIVE / OPEN`.
- Fixed `S0`, S6 research, support-complex, Hodge-S2, a separate project: unchanged.
- No computation, Lean/CAS, curve search, or withdrawn OpenAI theorem was
  used. internal workspace remains `FAILED_UNCONFIRMED`; the one review allowance for
  this persistent Goal was already consumed and was not repeated.

This is an elementary conditional correspondence criterion, not a claim of
novelty or a solution of the Hodge conjecture.

