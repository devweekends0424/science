# Conditional Hodge square and sixth-power reductions

**Status: CONDITIONAL / OPEN.** This is a research map, not a completed proof.

Let S be a smooth projective complex K3 surface associated with the affine Dickson equation in this archive. Suppose its transcendental rational Hodge structure T has dimension 18, admits self-adjoint real multiplication by the cyclic cubic field $K=\mathbb Q(c)$, $c^3+c^2-2c-1=0$, and write $E=\operatorname{End}_{\rm Hdg}(T)$.

## Square

A proposed algebraic correspondence is the closure of the locus with equal x,y and
$$t^2+t'^2-ctt'+c^2-4=0.$$
Its extension to the smooth proper model, induced action on T, and precise relation with the reduction need verification. If $E=K$ and the correspondence realizes multiplication by c, its powers span E over Q. Under the standard K3 Kunneth and divisor-class decompositions this supplies the transcendental Hodge endomorphism classes on the square. It does not prove $E=K$.

A separate possible approach is to treat larger totally real and CM endomorphism fields by known theorems under their exact hypotheses. The research discussion identified Charles's Picard-number bound and Varesco's work on powers of K3 surfaces as relevant; the applicable statements and geometric hypotheses must be checked against original publications before claiming closure. Irreducibility of the computed sextic alone is insufficient to exclude CM.

## Sixth power and determinant classes

If $E=K$, the Hodge group has the expected restriction-of-scalars orthogonal description, and the K-valued polarization is nondegenerate, the determinant line $W=\bigwedge_K^6 T(6)$ is a one-dimensional K-space (three-dimensional over Q). Over an algebraic closure the orthogonal invariant tensors include pairwise contractions and the three determinant tensors from the three embeddings of K. Under this description, algebraicity of the determinant classes is an additional obligation not supplied by the square.

If K acts through algebraic correspondences and one nonzero rational algebraic class is found in W, its K-multiples span W. This follows simply from W being one-dimensional over the field K. It is a conditional reduction, not existence of such a class.

For an invertible skew-adjoint K-linear map B on a six-dimensional symmetric K-space with Gram matrix h, the matrix hB is alternating, so
$$\det(h)\det(B)=\operatorname{Pf}(hB)^2.$$
This general algebraic identity can constrain determinant square classes. Applying it to a particular Frobenius endomorphism requires an identified compatible polarization and determinant class. The arithmetic square identity in the companion note is consistent with the proposed application, but is not a proof of the required geometry.

## Outstanding obligations

- Identify the same smooth proper model in characteristic zero and good reduction.
- Verify Picard ranks, transcendental complement, and the trace relation.
- Verify the algebraic real-multiplication correspondence and its field action.
- Resolve the endomorphism-field alternatives with correct theorem hypotheses.
- In the orthogonal determinant branch, construct or prove algebraicity of a nonzero class in W.
- Audit specialization and all dependencies; no Lean kernel verification is included here.

Hodge-Square (square): OPEN. Hodge-Sixth-Power (sixth power): OPEN. The general Hodge conjecture is not claimed solved.

Provenance: distilled from ChatGPT/Hydrogen/Codex research discussions, with independent arithmetic reproduction reported from Claude. These notes are deliberately limited to stated conditional reductions and do not assert priority or novelty.
