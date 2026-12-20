# Scope audit: generic simplicity does not yet apply to the cyclic-14 pair

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `LITERATURE-TRANSFER-NOT-JUSTIFIED / SPECIFIC-HOM-OPEN`.

The cyclic-14 audit cannot replace the required Hodge-Hom test by an
isogeny test unless the two primitive `F`-pieces are proved simple. Two
nearby generic-simplicity results were checked for a possible shortcut; their
hypotheses do not cover the displayed pair.

## Xue--Yu superelliptic Jacobian theorem

Xue--Yu's main Theorem 1.1 assumes a prime-power covering exponent `q=p^r`
and a squarefree polynomial `f` of degree three. The stronger Theorem 1.2
adds an `S_3` Galois hypothesis. Their separate Proposition 3.7 gives
simplicity if the equivariant endomorphism algebra is already the cyclotomic
field and the multiplication type is primitive; neither premise is proved
for these candidates.

Here the covering exponent is `14`, and the branch equations have exponent
vectors `(1,1,1,1,5,5)` and `(13,13,13,9,3,5)`, so the defining polynomials
are not squarefree degree-three polynomials. Those theorems cannot be
transferred directly.

## Alexandrou generic Prym theorem

Alexandrou's Theorem 1.1 concerns a cyclic cover of smooth projective
surfaces with smooth ample branch divisor, restricted to general curve
sections in a very ample linear system. The present objects are cyclic
covers of `P1` with six moving branch points and are not supplied as those
surface-section families. The theorem therefore gives no simplicity result
for these particular `F`-pieces.

## Consequence and next exact obligation

No literature-based simplicity conclusion is established for `W+` or
`W-`. For the explicit pair, keep the direct question

`Hom_HS,F(overline(W-), W+ tensor_F chi) != 0`.

To settle it, either compute/prove the relevant Hom using the period data, or
prove simplicity (or the simple decompositions) by an argument whose
hypotheses bind to these exact cyclic-14 variations and branch parameters.
Generic simplicity alone would not settle a specially chosen parameter
without an additional specialization argument. Neither route constructs the
separate required algebraic map from fixed `T(S0)`.

## Sources

- J. Xue and C.-F. Yu, “Endomorphism algebras of Jacobians,” Transactions of
  the AMS 367 (2015), Theorems 1.1--1.2 and Proposition 3.7:
  https://www.ams.org/tran/2015-367-11/S0002-9947-2015-06330-2/S0002-9947-2015-06330-2.pdf
- T. Alexandrou, “The generic isogeny decomposition of the Prym Variety of
  a cyclic branched covering,” Geometriae Dedicata 216 (2022), Theorem 1.1:
  https://doi.org/10.1007/s10711-021-00671-6

No theorem from either paper is applied to the cyclic-14 candidates. No
large computation, Lean/CAS, or change to fixed `S0` or any other research
lane was made. internal workspace remains `FAILED_UNCONFIRMED`; its allowance was already
consumed.
