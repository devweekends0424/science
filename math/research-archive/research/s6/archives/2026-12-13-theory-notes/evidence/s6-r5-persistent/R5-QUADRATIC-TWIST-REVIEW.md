# S6 research R5: one-slot quadratic twist and field-of-definition gate

Paper result under the fixed rank-four algebraic block, the actual
algebraic VGS cubic action with its Galois action, and the determinant
interpretation of W for the selected fixed model. No positive witness.

## Arithmetic and deformation verification

For parameter u take a family S_u of the fixed Weierstrass surfaces with
D_7(t,u)=t^7−7ut^5+14u²t³−7u³t. Under the marked model, F,O,C and the
constant section P are algebraic on the family (P over Q(i)); the rational
span is Galois-stable, even if P is not pointwise fixed. Work with the
orthogonal complement M of this block in H²(1), not with the determinant
of full H². At infinity the near-center shape has the leading coefficients
A∞=s+…, B∞=2s^5+…, independent of u. The three center blow-up charts have
exceptional equations v²−w, v²−w and 1−vw, each smooth along the
exceptional part. Thus infinity furnishes the same resolved type III
model; no finite-parameter determinant signs are attributed to that chart.

The base discriminant factor is
D(v)=4(v+1)^3+27(2v+1)^2=4v³+120v²+120v+31.
It has no repeated root: D′/12=v²+20v+10 and D modulo the latter is
−720v−369. The only candidate −41/80 has D′/12=81/6400.
D has no zero root and no pair of opposite roots: the latter require
v²=−30 by the odd part, which fails the even part.
Set R(u)=Res_v(D(v),v²−4u⁷). There are 21 distinct simple zeros. For
u≠0 the change t=√u x gives the usual degree-seven Chebyshev critical
points: three nondegenerate critical points over each of the two distinct
critical values. At each zero of R exactly one of these values meets
one simple root of D(v), giving three disjoint A₁ singularities in the
surface. In local coordinates this follows from the nodal elliptic
model xy=v−v₀ (up to a unit and local changes of coordinate) and the
nondegenerate quadratic contact in t. The critical value moves with
derivative 7v/(2u)≠0, so each node is smoothed transversally in u.
The marked divisor block extends locally with trivial geometric
monodromy; the constant section is away from the nodes. Therefore
Picard–Lefschetz gives geometric determinant (−1)^3=−1 on M once
around each zero of R and no sign elsewhere on the smooth finite base.
Consequently det(M) is the character of cR(u) for one constant square
class c over Q (quotient by the Kummer character of R is geometrically
trivial). Determine c at u=0, which is in the smooth base.

At u=0, t↦ζ₇t acts on the resolved K3. Its fixed locus lies above
0 or ∞. The smooth elliptic fiber at 0 is fixed pointwise and has
Euler characteristic 0. At infinity both components of the III fiber
are stable and their unique intersection fixed; on either rational
component the fixed Euler characteristic is 2 (whether or not the
automorphism acts trivially), so their union contributes 3. Topological
Lefschetz gives trace 1 on H². Its rational representation has four
invariants and multiplicity three for each of the six nontrivial
characters. The four marked classes are invariant under this order-7
automorphism, so M is exactly the nontrivial-character part. In splitting
coefficients its ζ eigenspaces are paired nondegenerately with their
inverses by the cup product after twisting. A Galois element centralizing
the cyclotomic characters contributes determinant 1, since the
determinants of its two actions in each paired block are reciprocals.
Conjugation/inversion exchanges each of three paired three-dimensional
spaces, hence determinant −1 (a swap of a 3×3 pair contributes −1).
The quotient character of (Z/7)× is therefore its unique quadratic
character, the field Q(√−7). In particular c=−7 since R(0)=31².
Note that the independent Gaussian P-line can change the determinant of
full H²; it is not included in M.

At u=1, R(1)=D(2)D(−2)=783·239=187137=9·20793, and −7R(1)=−9·145551, with
145551=3·7·29·239. Thus M at the fixed surface has determinant field
L=Q(√−145551). Distinguish it from the imaginary quadratic subfield
of Q(ζ₇) and from Q(i).

## Consequence for possible R5 cycles

Let E=Q(ζ₇+ζ₇⁻¹), and use a coefficient prime ℓ inert in E (e.g. 5).
With the fixed-model comparison of W to the three oriented volume lines,
W_ℓ is a one-dimensional E_ℓ module. G_E acts E_ℓ-linearly via the
determinant of M over E_ℓ; it preserves the E_ℓ-valued form obtained from
the cup product and trace, and therefore that determinant is ±1. Since
[E_ℓ:Q_ℓ]=3, its norm equals itself, which is the quadratic sign χ_L.
All G_Q acts semilinearly in E_ℓ via the cubic Galois action; for every g,
g³ is in G_E. Consequently an element g with χ_L(g)=−1 satisfies
g³=-1 on W_ℓ and cannot fix any nonzero vector there. A number field of
definition K of a positive untwisted R5 witness must contain L (and
neither Q(i) nor Q(ζ₇) alone suffices). This requires the projection to be
Galois-equivariant, as given by the fixed determinant interpretation.

Over Q take the quadratic twist S^(d), d=−145551, with equation
d y²=x³+(D_7(t)+1)x+2D_7(t)+1 and its smooth model. The twisting
involution y↦−y acts by −1 on T: its +1-eigenspace would be rational
Hodge type (1,1), hence algebraic and perpendicular to T. This twist
changes the Galois action on the transferred W in S₀^5×S^(d) by χ_L.
Then G_E acts trivially and the cubic quotient acts by one cycling
permutation of three lines with multiplier product 1. The Q_ℓ-defined
invariant subspace has dimension 1 (compute after splitting coefficients).

Under these premises the positive existence test over C is equivalent
to a positive Q-defined Chow cycle on this one-slot twist. For the
nontrivial direction, a C-defined algebraic cycle spreads to a finitely
generated parameter scheme over Qbar; after shrinking to a connected
algebraic family, specialization at a Qbar point preserves its
cohomology class on the constant target. Thus choose a witness over a
number field and twist it. Enlarge the field to a finite Galois extension
containing the cycle, L, E and the RM correspondences. If w is its
nonzero projected class, multiply slot 1 by one of 1,α,α² with α
a generator of E. The three multiples span W_ℓ over Q_ℓ, since E_ℓ is
a field. Trace (average) onto the invariant line cannot kill all three.
The corresponding transfer of the rational Chow cycle along the finite
field extension is Q-defined and has nonzero projected class. The reverse
direction is base change to C and undoing the twist. Working with
rational Chow coefficients suffices for this averaging.

Boundary: algebraicity of the single twisted rational line is OPEN.
This reduction does not supply an algebraic cycle and does not close R5.
Base change, cohomology and projector bindings must use the actual fixed
model and the same marked algebraic block; no arithmetic S9 rerun.
