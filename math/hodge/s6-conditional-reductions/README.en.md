# Hodge classes on powers of a fixed K3 surface: conditional reductions and intersection detectors

**Research note v0.2 (English edition, 2026-12-07). Not a proof of the Hodge conjecture.** [Japanese v0.1](README.md) is retained. See [assumptions](ASSUMPTIONS.en.md), [dependencies](DEPENDENCIES.en.md), and the [supplement with proofs](SUPPLEMENT.en.md).

Let S be a smooth complex projective K3 surface, T its rational transcendental Hodge structure, and X = S^6. The identification of a particular Dickson model, its Picard number, its Hodge endomorphism field, and the algebraicity of real multiplication are separate obligations.

## Conditional reduction and attribution

Assume rho(S) = 4 and E = End_HS(T) is a totally real cubic field. Then dim_Q T = 18 and dim_E T = 6. The Hodge group is the restriction of scalars of the special orthogonal group of the E-valued form (Zarhin's theorem, as used in Varesco). The rational determinant subspace W in T^tensor6 has dimension three over Q and dimension one over E.

[Varesco, *The Hodge conjecture for powers of K3 surfaces of Picard number 16*, arXiv:2203.09778v3, Theorem 2.16](https://arxiv.org/html/2203.09778v3) gives the generation by degree-two tensors and exceptional determinant classes in tensor degree dim_E T for totally real endomorphism fields. If E acts by algebraic correspondences and one nonzero element of W is algebraic, the E-action generates all of W; the degree-two classes and these determinant classes then suffice for all self-powers. This is an application of prior work, not a new generation theorem.

## Intersection detector

Let pi_T be the orthogonal transcendental projector. It has an algebraic representative obtained from the diagonal by subtracting the degree-zero, degree-four and Neron–Severi projectors. Let A_6 be the signed average over the permutations of the six slots (all 6! = 720 elements of S_6), and P = A_6 pi_T^tensor6. P is idempotent and self-adjoint on cohomology. Under the group model its image on rational Hodge classes in H^12(X) is W, not its image on all cohomology.

For a rational codimension-six cycle Gamma, write w = P cl(Gamma). Every factor of its transcendental tensor is orthogonal to the ample class of S; hence w is primitive for the sum of the six pulled-back ample classes. The Hodge–Riemann bilinear relations are positive on real primitive (6,6) classes. Consequently

$$I(\Gamma)=\deg(\Gamma\cdot P_*\Gamma)=\int_X w^2\geq0,\qquad I(\Gamma)>0\iff w\ne0.$$

The detector itself does not require algebraicity of E.

## Reproducible controls

The negative control is the product of three pairwise diagonals Delta_12 x Delta_34 x Delta_56. The odd transposition (12) preserves this cycle, so its antisymmetrization is zero. In the abstract matching computation, the even and odd counts at component counts 1, 2, 3 are each 192, 144, 24. At r=18, the two sums equal 190080 and cancel.

The positive control is an elementary tensor of six distinct orthonormal basis vectors: its antisymmetrization has squared norm 1/720. This is a synthetic tensor, not a geometric cycle exhibiting a nonzero exceptional Hodge class.

Run:

    python3 verify_controls.py

Expected output: [CONTROLS.txt](CONTROLS.txt). These are finite exact combinatorial controls, not a computation of geometric intersections on the fixed Dickson surface or a Lean kernel certificate.

## New in v0.2

The supplement gives proofs of the intersection Gram criterion, support invariance and monotonicity, partial-projection dimension obstructions, independence of pulled-back transcendental Hodge structures, conditional Hodge-number bounds, the common-curve Leray obstruction and the 720-to-4-to-2 contraction formula. It distinguishes mathematical proofs under stated hypotheses from untested candidates.

The [middle-exterior trace note](../middle-exterior-trace.md) is a separate conditional research direction with additional hypotheses. No algebraic exceptional cycle, fixed-model identification, Lean certificate or priority claim is made here.

Provenance: the existing Japanese note and AI-assisted research exchanges (including dots and ChatGPT); standard Hodge theory and invariant theory are external mathematical inputs. The supplement is a consolidation and audit, not a claim of independent discovery or literature novelty.
