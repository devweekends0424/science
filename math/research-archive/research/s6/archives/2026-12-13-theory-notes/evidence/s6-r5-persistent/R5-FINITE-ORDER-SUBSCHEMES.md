# R5: smooth codimension-six subschemes at each finite order

Conditional paper consequence of the formal K₀ result on the same
projective smooth 12-dimensional product Y. This strengthens the
finite-order part, not the fixed u=1 cycle. It does not assume a
compatible family of subschemes.

Use the rational pro-K₀ class of R5-FORMAL-LIFT. There is one positive
integer k clearing its denominator in (lim K₀)⊗Q. At order n represent
the resulting integral class η_n as a difference of vector bundles of
equal rank r, since the rank of ξ₀ is zero. (Y_n is projective, so it has
the resolution property.) Add common trivial summands if r<12. After
an adequately negative twist of a trivial source, generic maps of an
(r−12)-rank source into each r-rank bundle are subbundle embeddings:
rank-drop codimension is 13, larger than spatial dimension 12. Sections
can be chosen on the special fiber over Q (infinite field) and lifted
after a sufficient twist by relative Serre vanishing. The rank condition
persists over nilpotent thickenings. Quotient by these two common-type
sources, obtaining Fₙ⁺ and Fₙ⁻ of rank 12 and with the same difference.

Similarly embed Fₙ⁻ into O(aₙ)^24 (rank-drop again codimension 13) and
write Qₙ for the rank-12 quotient. Choose bₙ sufficiently large to
generate Bₙ=(Fₙ⁺⊕Qₙ)(bₙ), with vₙ=aₙ+bₙ>0. In K₀,
[Bₙ]=η_n·[O(bₙ)]+24[O(vₙ)]. Choose 19 general sections over the residue
field and lift them, after increasing bₙ if necessary. The rank≤18
locus is smooth of codimension 6 on the special fiber by transversality
to the rank-18 stratum of the matrix bundle. It has no rank≤17 points
(the corresponding expected codimension is 14). At each rank-18 point
eliminate an invertible minor; the remaining six equations have
independent relative differentials. The same equations give a smooth
proper flat subscheme of relative dimension 6 over the Artinian base.
This works at any n with choices depending on n.

Let h denote the Chern class of the product polarization, w the
nonzero projected start class. By Thom–Porteous and the Chern character
calculation, the degree-12 special class of this degeneracy locus is
c₆(Bₙ)=binom(24,6)vₙ⁶ h⁶ − 120 k w. Here η₀ has only ch₆=k w,
a twist does not change its ch through codimension 6, and the logarithmic
Chern polynomial produces the factor (−1)^5·5!=−120. The first term
has zero W projection. The six-dimensional degree is consequently
binom(24,6)vₙ⁶∫h¹², since ∫w h⁶=0 by orthogonality to divisors on each
marked transcendental factor. In particular these are honest smooth
subschemes with nonzero projected class on the special fiber.

## Boundedness is the remaining gap

If such witnesses have bounded vₙ (equivalently bounded degrees) for
unbounded n, there are finitely many Hilbert polynomials in this
construction: Eagon–Northcott and Riemann–Roch express the polynomial
using the above K-class, fixed k, ch(ξ₀), and finitely many vₙ.
On the smooth open of the resulting finite-type relative Hilbert schemes,
nonzero projected cycle class is locally constant under the cohomological
comparison, component by component (use the horizontal projector and
proper smooth comparison). If every component meeting this nonzero
locus were vertical over u=0 in the local base, some uniform power of u
would annihilate that finite-type locus. Arbitrarily long maps modulo uⁿ
over the given base contradict this, so a dominating component carrying
nonzero projected class exists. Spread its generic cycle and specialize
at u=1 by a proper Hilbert/Chow construction, as in R5-FORMAL-LIFT.

There is no bound on aₙ,bₙ from the pro-K₀ theorem: the representing
bundles can vary with n even when their special K-class is fixed.
One cannot assume that fixed K-class means fixed regularity or that all
the constructed subschemes are reductions of a single compatible family.
No such uniform bound or direct algebraization is proved here. This
is a sufficient concrete target for the next construction, not R5 closure.

An alternative sufficient boundedness test is to normalize the rank-24
bundle Aₙ=Bₙ(−vₙ). On the special fiber ch(Aₙ)=24+k w because h·w=0
(the pullback of a divisor from any factor kills that factor's
transcendental cohomology in top degree). Thus the Hilbert polynomial
is fixed. A uniform upper bound for the maximal Harder–Narasimhan slope
of these Aₙ for arbitrarily high n would give boundedness of that family
and uniform Serre regularity (the fixed-Hilbert-polynomial boundedness
criterion). This is sufficient, not necessary for an unrelated
isolated-fiber witness. Fixed Hilbert polynomial by itself is
insufficient even on this product: if F is an elliptic fiber divisor on
one factor, F²=0 and ch(O(mF)⊕O(−mF))=2 for every m, but the maximal
slope with a product ample polarization grows with m. This illustrates
the missing bound, not the impossibility of choosing bounded
representatives for the particular Gauss class.
