# Lane C: separated base changes of the two rational coordinates have zero trace

**Track:** DICKSON-HALF-SPIN / CONSTRUCTION-FIRST-001  
**Status:** explicit product-of-curves graph candidate eliminated by deck trace; general G3 remains OPEN.  
**Scope:** fixed `S₀` and independent covers of its two rational coordinates only. No other research lane is imported or modified.

## Fixed double-cover presentation

On the affine chart write

`S₀: y²=F(x,t)=x³+x+1+(x+2)D₇(t)`.

The smooth K3 model has holomorphic two-form `ω=dx∧dt/y`. Let `X=P¹_x×P¹_t` be the rational base of this double-cover function field. The branch divisor has a mixed component: for generic `x`, `F(x,t)` has seven distinct roots in `t`, since the critical values of `D₇` are only `±2` and `-(x³+x+1)/(x+2)` is nonconstant. Thus the mixed branch component is reduced and dominates both factors. It is not a vertical or horizontal divisor.

Take arbitrary finite maps of smooth projective curves

`α:C₊→P¹_x`, `β:C₋→P¹_t`,

and put `Y=C₊×C₋`. The product map `Y→X` can ramify only over vertical and horizontal divisors. At the generic point of any reduced mixed component of `F=0`, it is therefore unramified, so the valuation of the pulled-back `F` remains odd. Consequently `F` is not a square in `C(Y)` and the normalized base change

`Z = S₀ ×_X Y`

is a connected degree-two cover `ρ:Z→Y`. Its deck involution is `ι(x,t,y)=(x,t,−y)`. Let `\tilde Z` be a smooth projective equivariant resolution of the normalization. The maps extend to generically finite morphisms `ρ:\tilde Z→Y` and `π:\tilde Z→S₀`, and `ι` lifts to `\tilde Z`.

## The graph correspondence and trace

The joint map `(π,ρ):\tilde Z→S₀×Y` defines a codimension-two algebraic cycle

`Γ_Z=(π,ρ)_*[\tilde Z] ∈ CH²(S₀×C₊×C₋)_Q`.

Its action is `Γ_{Z*}=ρ_*π^*` on cohomology. The projection `π` is equivariant for the deck involution: `π∘ι=ι_{S₀}∘π`, where `ι_{S₀}(x,t,y)=(x,t,−y)`. The fixed holomorphic form satisfies `ι_{S₀}^*ω=−ω`, hence

`ι^*π^*ω = −π^*ω`.

Because `ρ` is the quotient by `ι`, its trace satisfies `ρ_*ι^*=ρ_*`. Hence

`Γ_{Z*}(ω)=ρ_*π^*ω=ρ_*ι^*π^*ω=−ρ_*π^*ω=0`.

Thus the correspondence has zero action on `H^{2,0}(S₀)`. As a Hodge morphism from the irreducible transcendental Hodge structure `T(S₀)`, it is zero on `T(S₀)`; in particular its half-spin/equalizer projection is zero for every choice of curves obtained by independent covers of the two rational coordinates.

## Exact scope and consequence

This verifies the trace-zero barrier for the explicit construction class consisting of independent base changes `C₊→P¹_x`, `C₋→P¹_t` followed by the graph of the induced double cover. It does not rule out arbitrary curves, non-separated maps, alternative surfaces dominating `S₀`, or cycles whose support does not factor through this quadratic base change. It also does not rule out other cycles in `CH²(S₀×C₊×C₋)_Q` on the same product.

**LANE C DECISION:** the obvious graph from this separated product-base-change surface is `FAILED` by an exact quadratic deck trace.  
**NEXT_MINIMAL_OBLIGATION:** construct a surface correspondence to `S₀` whose map to `C₊×C₋` is not the quotient of this base-changed double cover, or introduce an explicit nontrivial incidence operation that changes the anti-invariant trace. It must still induce a nonzero map on `H^{2,0}`.

The fixed equation and holomorphic form are those of the frozen `S₀`; the irreducibility of `T(S₀)` is the standard K3 transcendental simplicity input already used by the fixed-target Hodge audit. The only geometric calculation here is that the branch divisor has reduced mixed components and product base changes ramify only vertically/horizontally. No exhaustive curve search, heavy computation, Lean/CAS, or Goal mutation was performed. internal workspace allowance remains consumed and was not repeated.
