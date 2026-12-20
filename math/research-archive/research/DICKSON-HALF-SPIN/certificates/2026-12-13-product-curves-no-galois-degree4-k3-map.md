# No Galois degree-four map from high-genus product curves to a K3

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `GALOIS_DEGREE_4_OBSTRUCTED / NON_GALOIS_DEGREE_4_OPEN`.

Let (C,D) be smooth projective complex curves with (g(C),g(D)\ge 12).
There is no dominant generically finite rational map

`f: C x D --> S`

of degree four to a smooth projective K3 surface for which the function
field extension is Galois. This excludes the Galois degree-four lift in the
first finite split-base-change degree-eight case for the stipulated
half-spin carrier genera. It does not exclude a non-Galois quartic map.

## Reduction to a group action

If the function-field extension is Galois, its deck group (G) has order
four and acts birationally on (C\times D). The product is a minimal
surface of general type with ample canonical bundle, so its birational
self-maps are regular. The quotient ((C\times D)/G) is birational to
(S). Finite quotient singularities in characteristic zero are rational;
after resolution and minimalization the quotient therefore has

`q=0, p_g=1`.

An automorphism of a product of curves of genus at least two preserves the
two curve factors or exchanges them; exchange is possible only when
(C\simeq D). We consider both cases.

## Factor-preserving actions

First suppose (G\subset\operatorname{Aut}(C)\times\operatorname{Aut}(D)).
The condition (q((C\times D)/G)=0) says that neither (H^{1,0}(C)) nor
(H^{1,0}(D)) has a (G)-invariant vector. The geometric genus of the
quotient is

`p_g = dim (H^{1,0}(C) tensor H^{1,0}(D))^G`.

### (G\simeq\mathbb Z/4)

The image of (G) on either factor cannot be trivial, since that would
leave invariant holomorphic one-forms. If both images have order two, the
action on the product has a nontrivial kernel. Thus the image orders are
((4,4)) or ((4,2)), up to interchange.

For a faithful cyclic-four action on a curve (X) with (X/G\simeq\mathbb
P^1), write its branch exponents as (e_i\in\{1,2,3\}), and let (r) be
the number of branch points. Riemann--Hurwitz gives

`2g(X)-2 = -8 + 3 r_odd + 2 r_even`,

so (g(X)\ge12) implies (r\ge10). Chevalley--Weil gives, for (j=1,3),

`dim H^{1,0}(X)_j = -1 + sum_i < -j e_i/4 > >= -1 + r/4 >= 3/2`.

These dimensions are integers, hence both are at least two. In the
((4,4)) case the invariant tensor space contains the two summands

`H^{1,0}(C)_1 tensor H^{1,0}(D)_3` and
`H^{1,0}(C)_3 tensor H^{1,0}(D)_1`,

so (p_g\ge 8), contradicting (p_g=1).

In the ((4,2)) case the order-two image on one curve contributes only
the nontrivial character (j=2), with multiplicity equal to that curve's
genus. The invariant tensor dimension is therefore either zero or at least
12, again not one.

### (G\simeq(\mathbb Z/2)^2)

If the image on a factor has order two, its (H^{1,0}) is a single
nontrivial character of (G), with multiplicity the genus. If both factor
images have order two, faithfulness forces their characters to be
different, giving (p_g=0), or equal, giving (p_g=g(C)g(D)>1). If just
one image has order two and the other is full, (p_g) is zero or at least
12.

It remains that both factor images are full. Let (n_a,n_b,n_c) count the
branch points of the (V_4)-cover of (\mathbb P^1) with the three
possible nontrivial inertia groups. Each count is even, at least two of
them are positive, and (r=n_a+n_b+n_c=g(X)+3\ge15), hence (r\ge16).
The multiplicity of the character whose kernel is the inertia group (a)
is

`m_a = (n_b+n_c)/2 - 1`,

and cyclically for the other two characters. If one multiplicity is zero, then the branch counts have the form
`(r-2,2,0)`, up to permutation, so the other two multiplicities are at
least six. Otherwise all three multiplicities are positive. Thus a full
`V_4`-action has either all three characters in its support, or exactly
two supported characters, both with multiplicity at least six. For two
such representations, if both supports have size three, the invariant
tensor dimension is at least three. If one support has size two and the
other size three, their intersection has two characters and each common
character contributes at least six. If both supports have size two, their
intersection is nonempty and each common character contributes at least
36. In every case the invariant dimension exceeds one, contradicting
`p_g=1`.

## Factor-exchanging actions

Now suppose an element of (G) exchanges the factors. Then (C\simeq D),
write their common genus as (g\ge12), and identify

`H^{1,0}(C x C) = V tensor V`, with `dim V=g`.

If (G=V_4), a factor-exchanging element has order two. Its action on
(H^1(C)\oplus H^1(C)) has a fixed subspace of dimension (2g), contrary
to (q=0).

If (G=\mathbb Z/4), let (\tau) be a generator that exchanges factors.
Its square acts factorwise by involutions (a,b). If either involution
had a (+1)-eigenspace on (H^1(C)), the corresponding two exchanged
subspaces would give a (+1)-eigenvector for (\tau), contradicting
(q=0). Hence both act as (-I) on (H^1(C)). On (V\otimes V),
(\tau^2=I), and the trace of a swap operator

`(A tensor B) swap`

is `tr(AB)=-g`. Therefore

`p_g = dim (V tensor V)^tau = (g^2-g)/2 > 1`,

again a contradiction.

This exhausts the groups of order four and proves the claim.

## Consequence and limits

For the product carriers with (g(C_\pm)\ge12), a finite split base change
of degree eight would induce a degree-four rational map to (S_0). This
certificate excludes that map only when the degree-four function-field
extension is Galois. It leaves open:

- non-Galois degree-four rational maps `C+ x C- --> S0`;
- finite split base changes of degree at least twelve (the degree is
  divisible by four, and degree eight is the first remaining candidate);
- non-base-change surfaces and arbitrary cycles in
  `CH^2(S0 x C+ x C-)_Q`;
- the required nonzero projection of any such cycle to the fixed
  half-spin component.

Thus this closes one group-theoretic branch only. It constructs no cycle,
does not establish a nonzero `W`-projection, and makes no claim about the
Hodge conjecture. The full Goal remains ACTIVE / OPEN.

## Provenance

- The fixed split-base-change degree divisibility and the degree-eight
  candidate are in
  `2026-12-13-split-basechange-degree-divisible-by-four.md`.
- The cyclic character multiplicities use the Chevalley--Weil formula; see
  J. C. Rohde, *Cyclic coverings, Calabi--Yau manifolds and Complex
  multiplication*, arXiv:0711.2195v4, §2.3.
- Factor permutations for automorphisms of products of hyperbolic curves
  are standard; see F. Catanese, *Fibred surfaces, varieties isogenous to
  a product and related moduli spaces*, Amer. J. Math. 122 (2000),
  DOI 10.1353/ajm.2000.0002.
- The standard fact that finite quotient singularities in characteristic
  zero are rational is used to identify (q,p_g) after quotient
  resolution.
- No computation, Lean/CAS, curve search, or withdrawn OpenAI theorem was
  used. internal workspace remains `FAILED_UNCONFIRMED`; its allowance for this
  persistent Goal was already consumed and was not repeated. The fixed
  (S_0), S6 research, support-complex, Hodge-S2, and a separate project are unchanged.
