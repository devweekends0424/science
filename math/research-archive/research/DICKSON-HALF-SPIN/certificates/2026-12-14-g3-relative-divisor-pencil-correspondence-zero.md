# Relative divisors over the genus-three pencil have zero G3 action

**Date:** 2026-12-14   
**Track:** DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001  
**Status:** RELATIVE-DIVISOR-SUPPORTS-CONSTRUCTED_AND_ZERO / GENERAL_G3_OPEN  
**Fixed target:** the unchanged smooth projective Dickson K3 S0.

## Statement

Let S~ -> P1_x be a resolution of the fixed x-pencil on S0, and let
a:C+ -> P1_x be any nonconstant finite map from a smooth projective curve.
Let Z be a smooth projective resolution of the base change, with induced
generically finite map p:Z -> S0 and fibration f:Z -> C+. Its geometric
generic fiber is the genus-three Dickson curve D_q. Fix any smooth
projective curve C- over C, and put

    Y = Z x C-,       q=(f,pr_C-):Y -> B=C+ x C-.

For a general very ample divisor W on Y, both maps

    p o pr_Z|W : W -> S0,       q|W : W -> B

are dominant and generically finite. Its proper image defines an actual
codimension-two cycle

    Gamma_W = (p o pr_Z, q)_*[W] in CH^2(S0 x B)_Q.

Nevertheless, Gamma_W acts as zero on T(S0). More generally, every
divisor correspondence on Y has zero action from T(S0) to H^2(B,Q) after
pushforward to S0 x B. The conclusion is uniform in the fixed curve C-;
in particular it applies to each fixed fiber of the displayed cyclic-14
carrier family, without selecting its branch tuple.

## Construction of the common support

Choose a nonempty smooth open U+ in C+ over which f is smooth and
projective, with genus-three fibers D_c. The threefold Y is smooth and
projective. A general member W of a very ample linear system is a smooth
irreducible surface. Its intersection with a general fiber of Y -> Z is
finite and nonempty, so W -> Z is dominant and generically finite. Its
intersection with a general fiber of q:Y -> B is likewise finite and
nonempty, so W -> B is dominant and generically finite. Since Z -> S0
is generically finite, W -> S0 is also generically finite. The map
(W -> S0, W -> B) therefore has a two-dimensional image in S0 x B; proper
pushforward gives the displayed codimension-two cycle, with its generic
degree as multiplicity.

This constructs a genuine non-graph support of the necessary dimension.
It is not merely a Hodge map or a formal incidence family.

## Vanishing of its fiberwise correspondence

The relative Jacobian monodromy of

    D_q: w^2=D7(t)+q,       q=q(x)=x^2-2x+5-9/(x+2)

has no nonzero invariant vector in H^1(D_q,Q). The local monodromy
logarithms at q=2 and q=-2 have kernels with zero intersection; after any
nonconstant finite base change their positive ramification multiples have
the same kernels. This remains true after base change by C+ -> P1_x and
any further finite cover of its parameter curve.

In the symplectic vanishing-cycle coordinates A=(delta_1,delta_3,delta_5)
and B=(delta_2,delta_4,delta_6), the matrices are

    N_+ = [[0,M],[0,0]],   N_- = [[0,0],[-M^T,0]],
    M = [[1,0,0],[1,1,0],[0,1,1]],   det(M)=1.

Thus ker(N_+) consists of (a,0), ker(N_-) consists of (0,b), and their
intersection is zero. Positive ramification multiples preserve both
kernels.

It follows that for every fixed abelian variety A,

    Hom(J(D_q),A)=0

on the geometric generic fiber: a nonzero homomorphism would induce a
nonzero map from the constant local system H^1(A,Q) into the varying
R^1, whose image would consist of monodromy-invariant vectors.

Restrict a horizontal divisor on Y to the geometric generic fiber over C+.
Each resulting curve component is a divisor in D_q x C- and hence defines
a correspondence between the two curves. Its mixed Kunneth class in
H^1(D_q,Q) tensor H^1(C-,Q) corresponds to a homomorphism between their
Jacobians. The preceding vanishing, with A=J(C-), makes this mixed class
zero. Therefore the induced map of local systems

    R^1 f_* Q -> H^1(C-,Q) tensor Q

is zero on the generic smooth open, and the correspondence has zero
projection to H^1(C+,Q) tensor H^1(C-,Q). Divisor components vertical over
C+ have image of dimension at most one in B; by the corrected
dominant-support criterion they act trivially on T(S0) as well.

More explicitly, shrink U+ so that the horizontal divisor is flat over U+.
The relative codimension-one correspondence over U+ induces degree-preserving
maps on the fiber cohomology local systems. Its map on R^1 is the zero map
just proved. The Leray-graded map on

    H^1(U+,R^1 f_*Q) -> H^1(U+,H^1(C-,Q) tensor Q)

is consequently zero. The (2,0) class of S0, pulled to the resolved
base-change surface, lies in this H^1(base,R^1) term: a smooth genus-three
curve has no H^{2,0} in its fiber, and the base is a curve. On the target
surface B, H^{2,0}(B) is exactly the mixed term. Thus the horizontal
correspondence kills H^{2,0}(S0). Components omitted by shrinking U+ are
vertical; their images in B have dimension at most one and are handled by
the cited corrected support criterion.

The only H^{2,0} of B is its mixed Kunneth line
H^{1,0}(C+) tensor H^{1,0}(C-). Thus Gamma_W kills H^{2,0}(S0). The
rational Hodge structure T(S0) is simple, so a rational Hodge morphism
from T(S0) that kills its (2,0) line is zero. This proves the assertion
on all of T(S0), before applying the algebraic curve projectors or the
rational F-equalizer.

## Scope and next boundary

- A concrete common support dominating both S0 and B is constructed for
  this entire relative-divisor class.
- Its first failure is the required nonzero mixed action: the generic
  fiberwise Jacobian correspondence is zero by monodromy.
- This includes general ample divisors in Z x C-, and is broader than
  selecting the full fiber-product cycle from one rational pencil.
- It does not exclude surfaces not contained in this relative product,
  divisors over a different fibration of S0, arbitrary cycles in
  CH^2(S0 x B)_Q, or a different common-support construction.
- The fixed carrier parameter remains unspecified in the source family;
  the vanishing result is uniform for each fixed C- and does not bind a
  particular fiber to the live target.
- G3/G4 positive witnesses remain 0/2; no Hodge-conjecture or novelty
  claim is made.

## Dependencies and provenance

- reports/2026-12-12-dickson-half-spin-relative-jacobian-albanese-obstruction.md:
  the exact Picard-Lefschetz matrices, zero common-invariant calculation,
  and constancy of maps from the relative Jacobian to fixed abelian
  varieties after finite base change.
- certificates/2026-12-13-g2-pencil-resolution-fixed-transcendental-binding.md:
  resolution of the fixed x-pencil and its genus-three smooth open.
- certificates/2026-12-14-g3-dominant-support-mixed-projection-correction.md:
  vanishing for components not dominant over B, including vertical
  components.
- certificates/2026-12-14-k3-transcendental-hodge-simplicity.md:
  simplicity of T(S0) without an End-field assumption.
- Standard correspondence between divisor classes in
  H^1(D_q) tensor H^1(C-) and homomorphisms of Jacobians.

No computation, Lean/CAS, broad curve search, Goal mutation, or internal workspace
retry was performed. This certificate is saved locally and indexed in the
an internal research reference repository. The persistent Goal remains active
and its single internal workspace attempt remains consumed as
FAILED_UNCONFIRMED. Fixed S0, S6 research, support-complex, Hodge-S2, and a separate project
are unchanged. No withdrawn OpenAI theorem is used.
