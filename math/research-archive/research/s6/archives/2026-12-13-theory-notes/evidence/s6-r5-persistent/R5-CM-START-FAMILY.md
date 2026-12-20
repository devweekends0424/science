# Positive continuation candidate: a CM start point, not an algebraic transport proof

Keep the actual fixed target u=1. Use the single Weierstrass family of the
twist note and θ=ζ₇+ζ₇⁻¹. There is an explicit candidate cycle family:
take the closure in the relative product of the correspondence
x₁=x₂, y₁=y₂,
t₁²−θt₁t₂+t₂²=(4−θ²)u
over the smooth finite affine locus. Indeed put A=v, B=u/v,
t₁=A+B, t₂=ζ₇A+ζ₇⁻¹B; D₇ both times is A⁷+B⁷, and substitution gives
the displayed quadratic. Conversely the invertible two-by-two
linear change from (t₁,t₂) to (A,B) identifies the conic equation with
AB=u. At u=0 it is the two lines t₂=ζ₇t₁ and t₂=ζ₇⁻¹t₁. Thus the
affine correspondence specializes to the two rotation graphs. Checking
the closure and any exceptional terms on the same marked complement
is a concrete way to keep the algebraic E-action typed in the family,
not a proof that an arbitrary model has that action.

At u=0 the order-seven automorphism has only the four marked classes
in its invariant H², as verified in the twist note. Thus no
transcendental invariants occur: Q(ζ₇) acts on the transcendental
Hodge structure, so its endomorphism field is CM by Zarhin's
dichotomy. Under the smooth K3 and marked-model premises, Ramón-Marí's
CM theorem implies algebraicity of rational Hodge classes on all
powers of this START fiber (even if its Picard rank jumps there).
The one-factor twist does not change the complex fiber. This is not
a CM argument for the fixed target u=1.

After the fixed E-action and determinant identifications are bound
along the family, the one-factor twist by d(u)=−7R(u) cancels the
orientation sign. On the smooth complex base the flat determinant
classes in the marked rank-six E-module are Hodge of type (6,6).
The start fiber therefore supplies an algebraic representative there.
But neither a flat Hodge class nor one algebraic special fiber
gives a relative Chow cycle. The missing positive producer is an
explicit relative cycle (or a relative Hilbert/Chow component
dominating the base, plus a specialization to u=1 that preserves
the projected class). One cannot assume this variational step or
replace the fixed cycle by the CM fiber. This route supplies an exact
family and algebraic start, not R5 closure.

## Explicit nonzero start cycle without the CM theorem

On the u=0 complex fiber let ρ:t↦ζ₇t and
B=Σ_{a=1}^6 (a|7) Γ_{ρᵃ}, with the quadratic character modulo 7.
As correspondences on the marked complement, B is skew-adjoint:
transpose changes a to −a and (−1|7)=−1. In the group algebra the
quadratic character convolution gives B²=−7 I+Σ_{a=0}^6 ρᵃ, so B²=−7 I
on the primitive characters (the norm sum is zero there). It commutes
with E and its skew bilinear form is nondegenerate on each six-dimensional
E-embedding block. Take the exterior product of three copies of B and
apply the six-slot signed alternator and the marked/E-diagonal algebraic
projectors. The result in the volume line of each block is the cube of
its alternating two-form, which is nonzero (3! times its Pfaffian).
This gives an actual rational Chow codimension-six cycle with nonzero
projected class on the START fiber, over a number field.
The Galois conjugates of B differ by χ_{−7}; its cube has the same sign.
Twisting one factor by d(0)=−7·31² cancels that sign on the volume class:
average the twisted class over a finite Galois extension to obtain a
Q-defined positive start cycle. One may average at the Chow level with
rational coefficients; only the projected cohomological invariance is
needed to ensure it survives. The finite group-algebra and resultant
checks are in verify_small_identities.py / SMALL-IDENTITIES.json.

## A concrete failed transport, not a general no-go

The affine RM family above has AB=u. At u≠0 it is geometrically
irreducible, even after any finite change of the parameter field.
At u=0 the two reduced components occur with multiplicity one. Therefore a
single branch graph, or the difference of the two start graphs, cannot
be obtained by specializing a relative divisor of full relative support
dimension on that conic alone: its generic support would be the entire
irreducible conic and would specialize to the sum. For the relative
surface correspondence the same dominance statement on the smooth affine
open applies, since its generic double cover in the independent
x-variable has odd-degree cubic and is geometrically irreducible over the
conic function field. Intersection with the boundary does not supply a
second generic branch. This excludes splitting the already-known RM
correspondence by just a base change in u. It does not exclude a genuinely
mixed six-factor relative cycle on other support. The fixed u=1 R5 is OPEN.
