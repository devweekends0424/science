# Mixed-base necessity for product-curve dominance of the fixed Dickson K3

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** any dominant rational map from a product of curves to the fixed
elliptic K3 must have its elliptic-base coordinate depend on both curve
variables. Maps whose base coordinate factors through one curve are
obstructed. The G3 cycle remains OPEN.  
**Fixed target:** `S0: y²=x³+(D7(t)+1)x+2D7(t)+1`.

## Proposition

Let `C1,C2` be smooth projective connected curves and let

`π:C1×C2 -->> S0`

be a dominant rational map. Let `f:S0 -> P¹_t` be the elliptic fibration
defined by the displayed coordinate on the smooth minimal model. Then
`f∘π` cannot factor through either projection `C1×C2 -> C_i`.

Equivalently, in any rational expression for the base function induced by
`π`, the function `t` must genuinely depend on both curve variables.

## Proof

Assume, for example, that `f∘π` factors through a nonconstant morphism
`g:C2->P¹`. Resolve the indeterminacies of `π`, preserving the dense open
where it is defined. For general `c2∈C2`, restriction to the fiber
`C1×{c2}` gives a rational map from `C1` into the smooth elliptic fiber
`E_{g(c2)}`. It is nonconstant for general `c2`: otherwise the dominant
map `π` would be constant along the general fibers of `C1×C2->C2` and could
not be dominant onto the surface. A rational map between smooth projective
curves extends to a morphism, so each such `C1` maps nontrivially and
surjectively to `E_{g(c2)}`.

After choosing base points, every nonconstant map `C1->E_u` induces a
surjective homomorphism `J(C1)->E_u`. The set of isomorphism classes of
elliptic quotients of a fixed complex abelian variety `J(C1)` is countable:
the connected kernels are abelian subvarieties, and these correspond to
rational Hodge subspaces of the finite-dimensional rational Hodge structure
`H¹(J(C1),Q)`, of which there are countably many. Therefore all general
fibers `E_{g(c2)}` would lie in a countable set of elliptic isomorphism
classes.

But for the fixed Weierstrass model, putting `u=D7(t)`,

`j(E_t)=1728·4(u+1)^3/[4(u+1)^3+27(2u+1)^2]`.

This is a nonconstant rational function of `u`: it is zero at `u=-1` and
tends to `1728` as `u→∞`. Since `D7(t)` is nonconstant, `j(E_t)` is
nonconstant on the smooth-fiber open. The nonconstant morphism `g` takes
uncountably many complex values, and a nonconstant rational `j`-map takes
uncountably many distinct values on them. Thus the fibers `E_{g(c2)}` have
uncountably many isomorphism classes, contradiction. The argument is
symmetric if the base coordinate factors through `C1` instead.

## Scope and consequence

This excludes every product-curve dominance candidate for which the
elliptic-base function `t` depends on only one factor. It is stronger than
the previously audited separated coordinate-base-change obstruction with
respect to the choice of the other coordinate: the `x` coordinate may mix
the two curve variables here.

It does not rule out a dominant map whose `t=t(c1,c2)` genuinely depends on
both variables, and does not rule out non-graph cycles. It also does not
construct the rank-four `F` projectors or verify a nonzero equalizer
projection for any map. By the product-curve dominance criterion, a
successful such map would give a nonzero mixed graph correspondence before
the final equalizer test.

- Base-coordinate factorization through one curve: `OBSTRUCTED`.
- Genuinely two-variable base function and compatible product-cover map:
  `OPEN`.
- Fixed-target G3/G4 and persistent Goal: `ACTIVE / OPEN`.
- Fixed `S0`, S6 research, support-complex, Hodge-S2, a separate project: unchanged.
- No computation, curve search, Lean/CAS, or withdrawn OpenAI result was
  used. internal workspace remains `FAILED_UNCONFIRMED`; the persistent Goal's single
  review attempt was already consumed and was not repeated.

This is a candidate-specific necessary condition, not a general
nonexistence theorem for product-curve domination or algebraic cycles.

