# G2 smooth-open and degree-two cover audit

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `SMOOTH_OPEN_AND_FIBER_MAPS_BOUND / COHOMOLOGICAL_G2_ONLY`. This verifies the open base and the curve-level cover maps used by the reconstructed G2 argument. It does not assert a Chow identity or construct G3.

## Explicit open base

Keep the fixed model

`S0: H^2=F(X,D7(t))`,

where

`F(X,u)=X^3+X+1+(X+2)u`,

`a(X)=X^3+X+1`, and `b(X)=X+2`. Set

`U = A^1_X minus {b(X)(a(X)+2b(X))(a(X)-2b(X))=0}`.

Here

`a+2b=X^3+3X+5`, and `a-2b=X^3-X-3`.

These are nonzero polynomials, so only finitely many points are removed and `U` is nonempty.

The Dickson identity

`D7(t)^2-4=(t^2-4)U7(t)^2`,  `U7(t)=t^6-5t^4+6t^2-1`,

shows that every critical value of `D7` is `2` or `-2`. Since `b!=0` and `a±2b!=0` on `U`, the equation `a+bD7(t)=0` has seven simple finite roots, none equal to `t=±2`.

## Fiber genera and smoothness

For each `X∈U`, define

- `C0_X: H^2=a+bD7(t)`;
- `Ctw_X: J^2=(t^2-4)(a+bD7(t))`;
- `Y_X: H^2=a+b(V^7+V^-7)`.

The branch divisor of `C0_X→P1_t` consists of seven simple roots and infinity, giving eight branch points and genus three. The branch divisor of `Ctw_X→P1_t` consists of the seven roots, `t=±2`, and infinity, giving ten branch points and genus four.

For `Y_X→P1_V`, write the right side as

`(bV^14+aV^7+b)/V^7`.

The quadratic `bz^2+az+b` has two distinct nonzero roots because `b!=0` and `a^2-4b^2=(a+2b)(a-2b)!=0`. Each root gives seven simple zeros in `V`; there are also odd poles of order seven at `V=0` and `V=∞`. Thus there are sixteen branch points and `g(Y_X)=7`.

These branch divisors remain reduced and disjoint on `U`. Their normalized double covers therefore give smooth proper curve families over `U`.

## Degree-two maps and deck involutions

Put `t=V+V^-1`. The identity `D7(t)=V^7+V^-7` gives

`p_X:Y_X→C0_X`, `(V,H)↦(t,H)`.

The involution `a:(V,H)↦(V^-1,H)` fixes its target. The extension is nontrivial: `t^2-4` has simple zeros above `t=±2` on `C0_X`, because these values are not branch points there. Hence `p_X` has degree two.

Set `J=(V-V^-1)H`. Then

`J^2=(t^2-4)F(X,D7(t))`,

so there is a map

`q_X:Y_X→Ctw_X`, `(V,H)↦(t,J)`.

The involution `b:(V,H)↦(V^-1,-H)` fixes `(t,J)`. It is nontrivial, and `H=J/(V-V^-1)` recovers `H` after adjoining either root of `V+V^-1=t`; thus this extension also has degree two. The two deck involutions are distinct and satisfy

`a r a=r^-1=b r b`,  `r(V,H)=(ζ7V,H)`.

As nonconstant morphisms between smooth proper curves, `p_X` and `q_X` are finite and extend across the omitted affine coordinates. Their relative graph cycles are algebraic over `U`. Compactifying the total spaces and resolving the finitely many boundary indeterminacies equivariantly for the finite dihedral action produces the projective correspondence models used in the cohomological G2 construction.

## Scope and remaining G2/G3 obligations

- Nonempty smooth open and fiber genera `(3,4,7)`: `PROVED` by the displayed branch calculation.
- Degree-two maps, distinct deck groups, and dihedral relation: `PROVED` on each smooth fiber and algebraic over `U`.
- Equivariant projective resolutions: available in characteristic zero; the resulting graph correspondences are algebraic.
- Combined with the separate transfer-normalization and rotation-adjoint calculations, this closes the geometric-domain premise for the reconstructed rational-cohomology identity `RI=id_T` on the stated models. No Chow identity is inferred.
- Fixed-target external cycle and nonzero equalizer projection (G3/G4): `OPEN`.
- Fixed `S0`, support-complex, S6 research, Hodge-S2, a separate project, and all Goal scopes are unchanged. No computation, Lean, CAS, or withdrawn OpenAI theorem is used. internal workspace remains consumed as `FAILED_UNCONFIRMED`; no retry was made.

## Provenance

The equations are the pinned README formulas, bound to the fixed model in `2026-12-14-pinned-readme-g2-source-binding.md`. The cohomological transfer and reverse operator are recorded in `2026-12-13-reconstructed-g2-internal-split.md` and corrected for source-image multiplicity in `2026-12-14-g2-triple-abel-correspondence-multiplicity-correction.md`. This certificate checks only the smooth-open and degree-two-cover inputs to those arguments.
