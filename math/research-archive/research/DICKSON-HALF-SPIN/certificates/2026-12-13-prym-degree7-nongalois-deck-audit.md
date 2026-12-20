# DICKSON-HALF-SPIN / degree-seven Prym map is not a cyclic deck quotient

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** the common-cover group calculation shows the degree-seven map from the twist curve to its elliptic quotient is non-Galois (with dihedral normal closure); the order-seven automorphism on the common cover does not descend to the twist curve. This removes the apparent CM-rigidity conflict with the varying genus-three fibers. It does not construct G3.

## Fiberwise group action

On a smooth fiber over the fixed `X`-open, let `Y_X` be the common-cover
curve with

`r(V,H)=(ζ7 V,H)`, `b(V,H)=(V^{-1},−H)`.

They satisfy

`r^7=b^2=1`, `b r b=r^{-1}`,

so they generate the dihedral group `D14`. The twist curve `C_tw,X` is the
quotient `Y_X/<b>`, and the genus-one curve `C'_X` is the quotient by the
full dihedral group. The composite `k_X q_X:Y_X→C'_X` is invariant under
both `r` and `b`; because `q_X` has degree two, it induces the degree-seven
map `k_X:C_tw,X→C'_X`.

## Why the C7 action does not descend

An automorphism of `Y_X` descends to `Y_X/<b>` only if it normalizes the
subgroup `<b>`. In `D14`,

`r b r^{-1}=b r^{-2} ≠ b`,

so `r` does not normalize `<b>` and does not define an automorphism of
`C_tw,X`. The quotient map `k_X` is therefore not the quotient by a
cyclic order-seven deck group. Its degree-seven function-field extension
has normal closure `C(Y_X)/C(C'_X)` with dihedral group `D14` (on the
generic smooth fiber).

Accordingly, the degree-seven Prym `ker(Nm_k)^0` is not shown by this
construction to carry an order-seven automorphism, and one cannot infer
that it has a full `Q(ζ7)` CM action or is isotrivial. The absence of that
inference is consistent with the nontrivial Picard–Lefschetz variation
recorded for the genus-three family.

## Relation to the reconstructed G2 certificate

The G2 argument uses only that `k_X q_X` is invariant under `r` to show
that the `Gamma_alt` image has zero norm to `C'_X`. This invariance holds
on `Y_X` and does not require `r` to descend to `C_tw,X`; thus this group
audit does not invalidate that Prym-projection step. It also does not
independently verify the other G2 identities.

## Provenance and limits

This is a direct group-theoretic derivation from the displayed maps and
relations. The normal-closure assertion is for the generic connected
degree-seven quotient extension on a smooth fiber. No computation,
Lean/CAS, curve search, or other-lane change was made. internal workspace's review
allowance remains consumed for the persistent Goal and was not repeated.
The fixed `S0`, S6 research, support-complex, Hodge-S2, a separate project, and live Goal are
unchanged. G3 remains OPEN.
