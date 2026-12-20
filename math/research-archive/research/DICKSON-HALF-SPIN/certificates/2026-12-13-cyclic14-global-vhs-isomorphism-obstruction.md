# The cyclic-14 carriers are not isomorphic as variations over branch configuration

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `GLOBAL-FLAT-GAMMA-OBSTRUCTED / FIBERWISE-GAMMA-OPEN`.

For the two displayed exponent vectors, one pure braid monodromy already
prevents a global flat isomorphism between the rank-four primitive
variations `W_+ tensor_F chi` and `overline(W_-)` over the ordered
six-branch-point configuration space. This rules out a family-level
horizontal `gamma`; it does not rule out a Hodge isomorphism on an individual
fiber or on a special locus.

## Local monodromy test

For a cyclic cover `y^m=product_i (x-a_i)^{e_i}`, on the eigenspace indexed
by a character `k`, the local monodromy scalar at `a_i` is
`alpha_i=exp(2 pi i k e_i/m)` (using the dual convention inverts all these
scalars). For the Dehn twist moving one branch point around another, the
standard monodromy matrix on the eigenspace has all but one eigenvalue equal
to `1`; its remaining eigenvalue is `alpha_i alpha_l`. The same formula for
any chosen pair follows by choosing an arc between that pair, or by
relabeling the ordered branch points.

Take the primitive character whose `F` embedding is `j=1`, and the pair
`(a_1,a_4)`. On the `C_+` side,

`e_1^+ + e_4^+ = 1+1=2`,

so this Dehn twist has spectrum
`{1,1,1,zeta_14^2}` on the rank-four eigenspace of `W_+`.
The weight-zero twist `chi` is constant over the configuration base and has
trivial monodromy, so this spectrum is unchanged on `W_+ tensor_F chi`.

On `overline(W_-)`, the same `F` embedding reads the conjugate character
`k=-1`. Since

`e_1^- + e_4^- = 13+9=22`,

the nontrivial eigenvalue is
`zeta_14^(-22)=zeta_14^6`. The spectrum is therefore
`{1,1,1,zeta_14^6}`. These spectra differ because
`zeta_14^2 != zeta_14^6` and neither is `1`.

An isomorphism of local systems must conjugate the monodromy operator and
preserve its characteristic polynomial. Hence no isomorphism of these
rank-four local systems can intertwine the full branch-configuration
monodromy. In particular, there is no global flat `F`-Hodge isomorphism
`gamma: overline(W_-) -> W_+ tensor_F chi` on the full ordered
configuration space.

If the homology/cohomology convention replaces both local monodromies by
their inverses, the two nontrivial eigenvalues are simultaneously inverted
and remain distinct; the obstruction is convention-independent.

## What remains open

- A Hodge isomorphism at a particular six-point configuration: `OPEN`.
- A Hodge isomorphism on a proper special locus: `OPEN`.
- Nonzero, possibly noninvertible Hodge maps between the fibers: `OPEN`;
  this eigenvalue comparison only excludes a global local-system isomorphism.
- The algebraic correspondence from fixed `T(S0)` with nonzero compatible
  half-spin projection: `OPEN`.

No generic-fiber or very-general-fiber nonexistence claim is made here.
Fixed `S0` and the other research lanes are unchanged. internal workspace remains
`FAILED_UNCONFIRMED`; its allowance was already consumed.

## Provenance

- J. C. Rohde, *Cyclic coverings, Calabi--Yau manifolds and complex
  multiplication*, arXiv:0711.2195v4, Chapter 3, Proposition 3.3.5 and
  Remark 3.3.6: the Dehn-twist monodromy matrix and the passage between
  homology and cohomology eigenspaces:
  https://arxiv.org/abs/0711.2195
- Exponent vectors and the constant twist are recorded in
  `2026-12-13-cyclic14-twisted-two-carriers.md`.
