# The `(t,y)` cubic product-base-change correspondence has zero half-spin action

**Track:** DICKSON-HALF-SPIN / CONSTRUCTION-FIRST-001  
**Status:** the full correspondence kills `H^{2,0}` unconditionally; under the separately recorded conditional hypothesis `End_HS(T(S0))=E`, this candidate and its unique dominant component have zero transcendental/half-spin action. General G3 remains OPEN.  
**Scope:** fixed `S0: y²=x³+x+1+(x+2)D7(t)` and arbitrary finite maps `C+→P¹_t`, `C-→P¹_y`. These coordinate maps are part of the candidate being tested, not imposed on all possible curve sources.

## The fixed cubic cover

Set `D=D7(t)`, `A(t)=1+D`, and `B(t)=1+2D`. The rational map

`π=(t,y): S0 ⇢ B0:=P¹_t×P¹_y`

is generically finite of degree three, since its function-field equation for `x` is

`P(X)=X³+A(t)X+B(t)-y²=0`.

This cubic is irreducible over `K=C(t,y)`. Use the discrete valuation at `y=∞`, with residue field `C(t)` and `v(y)=-1`. If a root `r∈K` had `v(r)≥0`, the term `-y²` would have uniquely minimal valuation. If `v(r)<0`, the only possible minimal terms are `r³` and `-y²`; cancellation requires `3v(r)=-2`, impossible for integer `v(r)`. Thus there is no root, and a cubic without a root is irreducible.

Its discriminant is

`Δ(t,y)=-4A(t)³-27(B(t)-y²)²`.

As a polynomial in `y`, `∂Δ/∂y=108y(B-y²)`. The evaluations `Δ(t,0)=-4A³-27B²` and `Δ(t,y)` at `y²=B` equal to `-4A³` are nonzero in `C(t)` (the first has nonzero leading `-4D³` term), so `Δ` is squarefree over `C(t)`. Its coefficient of `y⁴` is `-27`, so no divisor `t=t₀` is a component; for every constant `y₀`, `Δ(t,y₀)` has nonzero leading `-4D(t)^3` term, so no divisor `y=y₀` is a component. Thus every irreducible component of the affine discriminant divisor dominates both coordinate lines. At each generic point its multiplicity is one; for a separable cubic cover this gives simple ramification (inertia a transposition), so the cubic function-field extension is ramified there.

## Product curve base changes cannot split the cubic

Let `α:C+→P¹_t` and `β:C-→P¹_y` be arbitrary finite maps of smooth projective curves, and put `Y=C+×C-`. The function-field extension `L=C(Y)/K` is unramified at the generic valuation of every mixed divisor of `B0`: the ramification locus of `α×β` is contained in vertical and horizontal fibers.

If `P` became reducible over `L`, it would have a root there, embedding the cubic field `C(S0)` into `L`. But every subextension of `L/K` is unramified at those mixed valuations, whereas `C(S0)/K` is ramified there by the discriminant calculation. Contradiction. So the base-changed cubic remains irreducible of degree three. The normalized fiber product has exactly one irreducible component dominating the open `Y`, and its closure is the unique component dominating `S0`.

## The full correspondence and its dominant component act trivially

Resolve `π` to a generically finite morphism `π':S'→B0`; `S'` is birational to `S0`, so its transcendental Hodge structure is the same. The full product-base-change correspondence is the composition

`Γ_full = {}^tΓ_{α×β} ∘ Γ_{π'} : S' ⇝ Y`.

Its action on `H²` factors as `(α×β)^* π'_*`. Since `H^{2,0}(B0)=0`, the trace `π'_*(H^{2,0}(S'))` is zero. Thus `Γ_full` kills the holomorphic two-form. If `T(S0)` is simple as a rational Hodge structure, the kernel of this Hodge map is a nonzero rational Hodge substructure, hence all of `T(S0)`, and its mixed `H¹(C+)⊗H¹(C-)` and half-spin projections vanish. The relevant simplicity follows from the recorded field condition `End_HS(T)=E`, but the fixed-target record derives that condition only conditionally from the p=5 Picard/Frobenius and cited theorem chain plus the smooth-projective model binding; the user-stipulated ranks alone do not prove it. Therefore the transcendental/half-spin vanishing here is conditional on that fixed-target package. Without it, this argument establishes only the `H^{2,0}` vanishing.

Every component of the cycle supported over a proper subset of `S0` acts trivially on `T(S0)` by `T(S0)=NS(S0)_Q^⊥`. As proved above, there is exactly one `S0`-dominating component. Under the same simplicity premise, subtracting the non-dominating components from the zero-action full correspondence shows that this unique dominant component also has zero action on `T(S0)`. Selecting that component cannot recover a nonzero half-spin class under the conditional fixed-target package.

## Decision and limits

- Full product-base-change correspondence on `H^{2,0}`: `ZERO` unconditionally.
- Full correspondence and unique dominant component on `T(S0)`/half-spin: `PROJECTED_ACTION_ZERO_CONDITIONAL_ON_SIMPLE_T`; the simplicity/end-field premise is not proved by the stipulated ranks alone.
- Other coordinate pairs, non-separated/non-base-change surfaces, and arbitrary cycles in `CH²(S0×C+×C-)_Q`: `OPEN`.
- G3/G4 and persistent Goal: `ACTIVE / OPEN`.
- Fixed `S0`, S6 research, support-complex, Hodge-S2, a separate project: unchanged.
- internal workspace review: `FAILED_UNCONFIRMED`; the persistent-task attempt is consumed and was not repeated.

The proof is a function-field, branch, and trace argument. It uses no heavy computation, Lean/CAS, or withdrawn OpenAI result. The one-unique-dominant-component deduction uses the earlier support-dominance certificate.
