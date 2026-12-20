# Exact square-class gate for product-curve base changes of the fixed K3

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** any split product-curve base change has even degree at least
four, and divisor-parity checks must also test the residual 2-torsion line
bundle. For finite morphisms the stronger existing result gives degree
divisible by four, and degree at least eight for the high-genus carriers.
For rational maps from the high-genus carriers, degree four is also
obstructed, so degree six is the first remaining possibility; its Galois
cyclic lift is separately excluded. No split cover is constructed. G3
remains OPEN.  
**Fixed target:** `S0: y²=x³+x+1+(x+2)D7(t)`.

## Function-field criterion

Put `X=P¹_x×P¹_t`, `K=C(x,t)`, and

`P=F(x,D7(t))`, `F(x,u)=x³+x+1+(x+2)u`.

The fixed surface has function field `K(S0)=K(√P)`. Let
`Y=C1×C2` be a smooth projective product of connected curves and let
`g:Y-->X` be a dominant generically finite rational map of degree `d`. Set
`L=C(Y)`. Then the normalized generic base change is reducible over `Y`
exactly when

`g*P ∈ L×²`.

Indeed, the generic fiber has algebra `L[z]/(z²-g*P)`. If it splits,
`√P∈L`, hence `K(√P)⊂L`; conversely this field inclusion makes the
quadratic algebra split. In the split case the inclusion defines a dominant
rational lift `π:Y-->S0` over `X` and the tower law gives

`d = [L:K] = 2 [L:K(S0)] = 2 deg(π)`.

Thus `d` is even.

## Degree-two lift is impossible

If `d=2`, then `deg(π)=1`, so the smooth projective surfaces `Y` and the
minimal K3 model `S0` would be birational. This cannot happen. If either
curve has positive genus, then `q(Y)=g(C1)+g(C2)>0`, whereas `q(S0)=0`.
If both curves have genus zero, `Y` is rational and has Kodaira dimension
`−∞`, whereas a K3 surface has Kodaira dimension zero. Irregularity and
Kodaira dimension are birational invariants. Consequently every split
product-curve base change has

`d≥4` and `deg(π)≥2`.

The tower argument alone does not show divisibility by four. The existing
certificate `2026-12-13-split-basechange-degree-divisible-by-four.md` proves
`4|d` when `g` is a finite morphism, using the two odd pole valuations of
`P` on the coordinate boundary. Combining that result with this degree-two
obstruction gives `d≥8` for finite morphisms from the high-genus carrier
products. Its divisibility proof does not automatically extend to rational
maps whose resolution introduces exceptional divisors.

For a rational map from carriers with `g(C1),g(C2)≥2`, the same degree-two
product-to-K3 obstruction applies directly to the induced lift `π`. Thus
`d=4` (which would give `deg(π)=2`) is impossible even when the base map is
not finite. At `d=6`, the lift has degree three. The existing certificate
`2026-12-13-product-curves-no-galois-degree3-k3-map.md` excludes its Galois
cyclic case when both genera are at least four. It does not exclude
non-Galois degree-three lifts. Therefore, for the conditional high-genus
half-spin carriers, the only remaining rational split degree below eight
is `d=6` with a non-Galois degree-three lift.

## Divisor parity is necessary but not sufficient

Work on the smooth projective `Y` and include every prime divisor, including
those over the projective boundary of `X`. A square has even valuation at
every prime divisor. Therefore splitting requires

`div_Y(g*P)=2D`

for an integral divisor `D`. In particular, along every affine
squarefree branch component `B` of `P=0` with valuation one, every
divisorial valuation `w` of `L` extending `v_B` must have even ramification
index:

`w(g*P)=e(w/v_B)·v_B(P)=e(w/v_B) ≡0 (mod 2)`.

However, these parity conditions alone do not imply that `g*P` is a square.
From `div_Y(g*P)=2D`, the divisor class `[D]` is a 2-torsion element of
`Pic(Y)`. Since the constant field is `C`,

`g*P∈L×²  iff  div_Y(g*P)=2D for some D and [D]=0 in Pic(Y)`.

For the reverse implication, if `[D]=0`, write `D=div(h)`; then
`g*P=c h²` for a constant `c∈C×`, and `c` has a square root. A nontrivial
class `[D]∈Pic(Y)[2]` instead records a residual connected unramified
double cover after divisorial ramification has become even. Therefore an
even-valuation report by itself is not a split-cover certificate.

## Combined necessary conditions for a graph producer

Any graph construction obtained by lifting a product map `g:Y->X` to the
fixed `S0` must satisfy all of the following:

1. `d` is even and at least four.
2. The pulled-back elliptic base coordinate `t` depends on both curve
   variables; the factor-through-one-curve case is excluded by
   `2026-12-13-product-dominance-mixed-base-obstruction.md`.
3. Every odd branch valuation, including projective boundary divisors, is
   killed by even ramification.
4. The half-divisor class `[D]` vanishes in `Pic(C1×C2)[2]`; parity alone
   is insufficient.
5. The resulting graph action has nonzero projection to the specified
   algebraic `F`-equalizer.

Conversely, if the exact square-class condition holds, the field inclusion
constructs the rational lift and the graph gives a nonzero action on
`H^{2,0}(S0)` by the product-curve dominance criterion. The last equalizer
condition remains separate.

## Status and scope

- Any rational split degree even and at least four: necessary conditions
  proved.
- Finite split degree divisible by four; finite high-genus carrier-product
  split degree at least eight: proved in the cited finite-morphism
  certificate.
- For high-genus carriers, rational split degree four is obstructed; at
  degree six only the non-Galois degree-three lift remains open.
- Divisorial parity: necessary, but not sufficient.
- Residual 2-torsion class: identified as a separate exact square test.
- Split product-curve lift of degree two: obstructed; any lift has degree
  at least two and its coordinate base change degree at least four.
- A specific even-degree, genuinely two-variable map satisfying the full
  square-class test: `OPEN`.
- Fixed-target G3/G4 and persistent Goal: `ACTIVE / OPEN`.
- Fixed `S0`, S6 research, support-complex, Hodge-S2, a separate project: unchanged.
- No computation, curve search, Lean/CAS, or withdrawn OpenAI result was
  used. internal workspace remains `FAILED_UNCONFIRMED`; the persistent Goal's one review
  attempt was already consumed and was not repeated.

This is a function-field and Picard-group criterion, not a construction of
the desired cycle and not a general impossibility result.

