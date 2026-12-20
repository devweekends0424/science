# Supplement: support and projection obstructions

**v0.2 — conditional mathematical results, not a solution of the Hodge conjecture.** Throughout, use A0–A2 of [ASSUMPTIONS.en.md](ASSUMPTIONS.en.md) unless stated otherwise. Set X=S^6, and let P and W be as in [README.en.md](README.en.md). All cycle and cohomology groups have rational coefficients. For a closed support Z of dimension at most seven, let A_Z be the span in H^12(X) of classes of six-dimensional subvarieties contained in Z, and r(Z)=dim P(A_Z). In particular P(A_Z) need not equal W intersect A_Z.

## 1. Intersection Gram criterion

Given six-dimensional cycles Gamma_a supported on Z, set

$$K_{ab}=\deg(\Gamma_a\cdot P_*\Gamma_b).$$

By self-adjointness and idempotence, this is the Gram matrix of P cl(Gamma_a) for the positive definite form on primitive real (6,6) classes. Hence K is positive semidefinite and its rank is the dimension of the span of the projected classes. If the classes generate A_Z, its rank is r(Z). One strictly positive diagonal entry proves a nonzero projected algebraic class. Zero diagonal entries only eliminate the tested span unless generation is established.

## 2. Support invariance and a dual test

For irreducible seven-dimensional Z, let f:Y -> Z -> X be a smooth projective generically finite surjective model of dimension seven. Then

$$f_*NS(Y)_{\mathbb Q}=A_Z.$$

Indeed every divisor maps either to a six-dimensional subvariety with its mapping degree as coefficient, or to a lower-dimensional subset with zero proper pushforward. Conversely, over the generic point of any six-dimensional subvariety D of Z choose an irreducible component of f^{-1}(D) dominating D. It has dimension at least six and at most six (it is proper in irreducible Y); thus it is a divisor with positive generic degree. Dividing its pushforward by that degree yields [D]. Here proper pushforward is in the sense of the [Stacks Project, Tag 02R5](https://stacks.math.columbia.edu/tag/02R5).

Consequently changing the resolution or generically finite cover does not enlarge P(A_Z). For a generically finite map g:Y' -> Y of degree d between smooth projective sevenfolds, the projection formula gives g_*g^*=d id on NS_Q. Thus NS(Y')_Q=g^*NS(Y)_Q direct sum ker(g_*), and the second summand contributes zero to transfer through f g.

In the seven-dimensional case, Poincare duality, Hard Lefschetz and Lefschetz (1,1) also give

$$r(Z)=\operatorname{rank}(f^*|_W).$$

For w in W, if f^*w is nonzero, inverse Hard Lefschetz for an ample class h on Y gives a nonzero rational (1,1) class beta with h^5 beta=f^*w. The pairing on NS_Q, (D,beta) -> integral D beta h^5, is nondegenerate by the Hodge index theorem. Hence some divisor D pairs nontrivially with f^*w, equivalently its pushforward pairs nontrivially with w. The converse follows from the projection formula. The annihilator of P(A_Z) in W is therefore exactly ker(f^*|_W), proving the rank identity. For six-dimensional Z the same argument uses the fundamental class of a smooth resolution and its top cohomology. For reducible Z use the direct sum of the pullbacks on resolutions of components of dimension six or seven; lower-dimensional components give zero.

Inclusion Z_1 subset Z_2 implies r(Z_1)<=r(Z_2); finite unions of zero-rank supports have zero rank, since every irreducible cycle in a finite union belongs to one component. Factor permutations preserve r(Z). An odd permutation preserving a support alone does not prove zero rank: individual cycles can be exchanged. An invariant cycle class, however, is killed by the signed projector. If a support-preserving involution acts by minus one on W and lifts equivariantly to a smooth model, only its minus eigenspace on divisor classes can transfer.

## 3. Strict partial-projection dimension obstruction

For a nonempty I subset {1,...,6}, let d(I)=dim p_I(Z) and k=|I|. If r(Z)>0 then

$$d(I)\geq k+1\quad(1\leq k\leq5),\qquad d(\{1,\ldots,6\})\geq6.$$

Proof. A partial cup-product of k transcendental classes factors through the cohomology of the projected image, or a smooth projective resolution thereof after resolving the induced rational map. If d(I)<k its target in degree 2k is zero. If d(I)=k<6, top cohomology is a single Tate structure Q(-k). On W the k slots are alternating. Over an algebraic closure the group acts as SO(V_1)xSO(V_2)xSO(V_3), each V_i six-dimensional. No exterior power of a standard V_i of degree 1 through 5 has a fixed vector: in an orthonormal basis, simultaneous sign changes in one selected and one unselected basis direction force the coefficient of each exterior basis monomial to vanish. Expanding the exterior power of the direct sum shows that wedge^k_Q T has no trivial constituent for 1<=k<=5. Hence there is no Hodge morphism from this exterior power to Q(-k). The partial cup-product kills W. Pullback to a further smooth birational resolution is injective by the degree-one push-pull identity. Apply Section 2.

## 4. Independent transcendental copies and Hodge-number bounds

Assume the strict inequalities above. For a proper nonempty I of size k, let R be a smooth projective resolution of p_I(Z), with maps f_i:R -> S. Write alpha_i=f_i^*omega for a nonzero holomorphic two-form omega on S.

The alpha_i are linearly independent. Otherwise a relation sum_{j in J} c_j alpha_j=0 with every c_j nonzero would make the image of the generic differential into the direct sum of the tangent planes of the factors J isotropic for the nondegenerate form sum c_j omega_j. Its rank is d(J) and cannot exceed |J|, contradicting the strict inequality. Since T is simple and polarizable, the kernel of T^directsum k -> H^2(R) is semisimple, and any nonzero kernel would contain a copy of T with a nonzero (2,0) part. This contradicts independence. Thus the map is injective.

Now suppose d(I)=k+1 and r(Z)>0. Let U_k denote the rational restriction of scalars of wedge_E^k T. The partial cup-product restricted to U_k must be nonzero: over an algebraic closure each determinant tensor belongs to wedge^k V_i tensor wedge^(6-k) V_i, and if the partial map on U_k were zero all of W would be killed. For k=1,2,4,5, the individual exterior representations are irreducible. For k=3 the two ten-dimensional constituents are exchanged by complex conjugation: the normalized middle star squares to minus a positive determinant at each real place (the negative indices are 4,6,6). Thus the real representation at each place is irreducible. The Galois action permutes the three embeddings transitively, giving rational irreducibility of U_k in all these cases. A nonzero Hodge map from it is therefore injective.

By Hard Lefschetz this yields U_k(k-1) inside H^2(R). For k=2,3,4 it has no common simple constituent with T or the Tate line. Adding the independent copies of T and at least one ample class gives

$$b_2(R)\geq18k+3\binom{6}{k}+1,\qquad h^{2,0}(R)\geq k+\binom4{k-1}.$$

The last binomial counts exterior monomials using the unique (2,0) direction and k-1 of the four (1,1) directions in the distinguished real block. The other two blocks are of type (1,1).

| k | d(I) | lower b2 | lower h20 |
|---|---|---|---|
| 2 | 3 | 82 | 6 |
| 3 | 4 | 115 | 9 |
| 4 | 5 | 118 | 8 |

For k=5, U_5(4) can be isomorphic to T and cannot be counted again. The independent five copies of T and the ample class alone give b2>=91 and h20>=5. All are necessary, not sufficient, conditions.

Example: a smooth ample divisor in S x S has b2=44 and h20=2 by weak Lefschetz. A two-factor projection of that kind is excluded.

The usual exterior product of the pulled-back holomorphic forms has a separate exact rank test: the product over J is nonzero if and only if d(J)=2|J|, since it is the pullback of the nowhere-zero top form of the product. This concerns these particular products, not all holomorphic forms or the determinant class.

## 5. Common-curve Leray obstruction

Suppose at least three factors admit nonconstant rational maps S -> C to a common smooth projective curve such that their compositions with the maps from a smooth model Y agree. After resolving these maps simultaneously, write q:Y -> C for the common morphism. For each of the three factors, f_i^*T restricts to zero on every fiber of q: the image lies in a curve or finite union of curves and points in S, on which transcendental classes restrict to zero. On a proper curve, H^2 is detected on the normalizations of its irreducible curve components, and each integral is an intersection with an algebraic curve. Proper base change and the edge map therefore place f_i^*T in L^1 H^2(Y) for the ordinary Leray filtration of q. Since C has real dimension two, constructible sheaf cohomology vanishes above degree two, so L^3=0. Multiplicativity of the filtration makes the cup-product of the three classes zero. All six-slot transcendental products, including W, vanish. Section 2 then gives r(Z)=0.

In particular a nonconstant element common to three pulled-back function fields produces such a rational map to P^1 and excludes the support. A common local cotangent direction alone is not a proof of a common algebraic curve; no general triangle-exclusion theorem based on that implication is asserted here.

## 6. Signed average: 720 terms to four, then two

For a tensor v alternating separately in the first and last three slots, let c_r=<v,tau_r v>, where tau_r swaps r corresponding pairs across the blocks (r=0,1,2,3) and the pairing is permutation-invariant. The subgroup H=S_3 x S_3 has order 36. Its double cosets in S_6 are indexed by r, with sizes 36 binom(3,r)^2. To see the sizes, choose the r slots exchanged in each block, then choose the two bijections assigning the images within each block (3! choices per block). The signed matrix coefficient is constant on each double coset because v transforms by the sign under H. Hence

$$\langle v,A_6v\rangle=\frac{c_0-9c_1+9c_2-c_3}{20}.$$

If v is also anti-invariant under the simultaneous exchange of the two blocks, the complementary swaps satisfy c_{3-r}=-c_r, and

$$\langle v,A_6v\rangle=\frac{c_0-9c_1}{10}.$$

These formulas require the stated symmetries of the tensor being tested; they are not formulas for an arbitrary cycle before projection. The two-term formula is not a change in normalization of the same vector. Block-exchange invariance instead forces A_6v=0.

## 7. Scope and open obligations

These arguments consolidate the prior Japanese note and AI-assisted discussions (including dots and ChatGPT). Classical ingredients include the Hodge–Riemann and Lefschetz theorems, semisimplicity, orthogonal invariant theory, proper pushforward and the ordinary Leray spectral sequence. The finite-generation theorem is due to Varesco, cited in the English introduction. No claim of novelty or independent peer review is made. The specific Dickson K3 model, Picard number, endomorphism field and algebraicity of its action remain separate obligations. The nonzero geometric cycle remains open. No Lean kernel or concrete geometric intersection computation has been performed for this supplement. The speculative global algebraization of local common directions and CM constructions are not needed for any result above.
