# No global cyclic-14 gamma appears after finite étale base change

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `FINITE-BASECHANGE-GLOBAL-GAMMA-OBSTRUCTED / FIBERWISE-GAMMA-OPEN`.

The previous global-monodromy audit used a semisimple eigenvalue mismatch,
which could disappear after taking a finite power. A different collision
loop gives a stronger obstruction: its monodromy is nontrivially unipotent
on `overline(W_-)` and semisimple on `W_+ tensor_F chi`. This distinction
survives every positive power and rules out a family-wide flat `gamma` even
after any finite étale cover of the six-point configuration space.

## Collision of `a_4` and `a_6`

Use the primitive character at the `F` embedding `j=1`. For a cyclic cover
with exponent vector `e`, the local character scalars are
`alpha_i=zeta_14^(j e_i)`; on the conjugate system the character is `-j`.
Rohde's Proposition 3.3.5 gives this matrix for adjacent branch points in
the chosen distinguished-path basis. The pair `(a_4,a_6)` is not adjacent in
the displayed ordering. Choose a braid path in the ordered configuration
space that brings these two labeled points to adjacent positions, apply
the proposition there, and conjugate the resulting local loop back. Its
monodromy on each eigenspace is conjugate to the adjacent-pair matrix, so
its Jordan type is unchanged. The matrix has eigenvalue
`alpha_i alpha_l` on the vanishing direction and eigenvalue `1` on the
complement. When `alpha_i alpha_l=1`, its off-diagonal terms include
`1-alpha_i` and `alpha_i(1-alpha_l)`. If each local scalar is nontrivial,
these terms show the matrix is a nonidentity unipotent. When
`alpha_i alpha_l != 1`, the eigenvalues `1` and `alpha_i alpha_l` are
distinct, so the matrix is semisimple.

For `C_+`, the exponents at `(a_4,a_6)` are `(1,5)`. Thus

`alpha_4 alpha_6 = zeta_14^(1+5)=zeta_14^6 != 1`,

and the rank-four monodromy is semisimple. The constant weight-zero twist
`chi` does not change monodromy.

For `overline(W_-)`, the character is conjugate and the exponents are
`(9,5)`. Thus

`alpha_4 alpha_6 = zeta_14^(-(9+5))=1`.

Both `zeta_14^(-9)` and `zeta_14^(-5)` are nontrivial, so the collision
monodromy is a nonidentity unipotent. Its inverse, under the dual
homology/cohomology convention, is again nonidentity unipotent.

## Persistence under finite étale base change

Any connected finite étale cover of the configuration locus corresponds to
a finite-index subgroup `H` of its fundamental group. For the collision
loop `T`, some positive power `T^n` belongs to `H`. On the plus side,
`rho_+(T)^n` remains semisimple. On the conjugate minus side, if
`rho_-(T)=I+N` with `N != 0` and `N^2=0`, then

`rho_-(T)^n=I+nN != I`,

which remains nontrivially unipotent over characteristic zero. These two
operators cannot be conjugate. Therefore the restricted local systems are
not isomorphic on any such finite étale cover, and no global flat
`F`-isomorphism `overline(W_-) -> W_+ tensor_F chi` exists there.

## Scope

- Global flat `gamma` over the full six-point configuration locus:
  `OBSTRUCTED`.
- Global flat `gamma` after finite étale base change of that locus:
  `OBSTRUCTED`.
- Hodge isomorphism on an individual fiber or a special parameter locus:
  `OPEN`.
- Nonzero noninvertible Hodge maps on individual fibers: `OPEN`.
- Algebraic map from fixed `T(S0)` and its nonzero half-spin projection:
  `OPEN`.

The result does not exclude the abstract carrier `W_-^{abs}` or any
fiber-specific construction; it only excludes realizing this explicit
pair's twist isomorphism as a global flat family isomorphism, even after
finite étale base change. Fixed `S0` and other research lanes are unchanged.
internal workspace remains `FAILED_UNCONFIRMED`; its allowance was already consumed.

## Provenance

- J. C. Rohde, *Cyclic coverings, Calabi--Yau manifolds and complex
  multiplication*, arXiv:0711.2195v4, Chapter 3, Proposition 3.3.5 and
  Remark 3.3.6: Dehn-twist monodromy matrices and the homology/cohomology
  convention: https://arxiv.org/abs/0711.2195
- Exponent vectors and the constant twist are in
  `2026-12-13-cyclic14-twisted-two-carriers.md`.
