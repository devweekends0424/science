# Specialization monodromy bridge for the Padé quartic

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `SPECIALIZATION_BRIDGE_PROVED / ONE_PARAMETER_GROUP_OPEN`  
**Fixed target:** `S0: y^2=x^3+x+1+(x+2)D7(t)`.

## Setup

Let `Q(a,b,z)` be the degree-four Padé norm polynomial defined in
`2026-12-13-g3-quotient-invariant-padé-norm-zero.md`, with coefficients in
`Q[a,b]`. Let `Q0(a,z)=Q(a,0,z)` be the displayed quartic in
`2026-12-13-g3-pade-component-factorization-gate.md`. Its leading
coefficient `q4(a)` is not zero in `Q(a)` (indeed `q4(0)=1`). The exact
specialization at `(a,b)=(1,0)` has nonzero quartic discriminant, recorded in
the norm certificate. Consequently the discriminant `disc_z Q0` is not the
zero polynomial in `Q[a]`.

Write `k=C(a,b)`, `k0=C(a)`, and let `G` be the geometric Galois group of
`Q` over `k`, acting on its four roots. Let `G0` be the geometric Galois
group of `Q0` over `k0`.

## Specialization lemma in this instance

Use the discrete valuation ring `R=k0[[b]]` with fraction field
`k0((b))`. The leading coefficient of `Q` is a unit in `R`, because its
reduction is the nonzero element `q4(a)` of `k0`. Divide by that leading
coefficient to obtain a monic quartic over `R`. Its discriminant is a unit:
its reduction is `disc_z(Q0)`, which is nonzero in `k0` by the exact
specialization above. Thus the quartic defines a finite etale degree-four
algebra over `R`.

The splitting algebra is likewise etale after adjoining all roots. The
decomposition group at a place above `(b)` maps onto the Galois group of the
residue splitting field, with inertia trivial because of etaleness. Hence
the splitting group of `Q0` embeds, in its four-root permutation action,
into the generic splitting group of `Q`. Therefore

`G0 <= G <= S4`.

In particular, if `G0` contains `A4`, then `G` is `A4` or `S4`.

## Consequence after the actual carrier base change

Let `K=C(C+ x C-)` be the actual fixed carrier field from
`2026-12-13-cyclic14-twisted-two-carriers.md`. It is Galois abelian over
`k=C(a,b)` with group `(Z/14)^2`. If `G0` contains `A4`, then the generic
group `G` is `A4` or `S4`. For either group, its commutator subgroup is
transitive in the natural action on four letters:

- `[A4,A4]=V4`, which acts transitively on four letters;
- `[S4,S4]=A4`, which also acts transitively.

The intersection of the generic splitting field with the abelian extension
`K/k` corresponds to an abelian quotient of `G`. The Galois group remaining
after base change contains `[G,G]`, so it remains transitive. Thus `Q` is
irreducible over the actual `K` whenever `G0` contains `A4`. In that case the
Padé norm has only its full carrier component, and the prior deck-invariance
certificate proves that component has zero action on `T(S0)`.

This is a conditional exclusion of this candidate family. It does not rule
out other G3 cycles or selected components from other norm constructions.

## Exact remaining obligation

The bridge from the special fiber to the generic two-parameter polynomial
is now proved under the displayed good-reduction conditions. The unresolved
mathematical question is whether the one-variable quartic `Q0(a,z)` has
geometric Galois group containing `A4` over `C(a)`. The prior certificate's
coefficient list alone does not settle this. A correct exact route is to
prove geometric irreducibility of `Q0` and irreducibility of its cubic
resolvent over `C(a)`; then its transitive quartic group is `A4` or `S4`.
Alternatively, directly certify its geometric monodromy contains `A4`.
No discriminant polynomial or group computation is claimed in this note.

## Evidence ledger

| Item | Evidence | State |
|---|---|---|
| Generic leading coefficient remains nonzero at `b=0` | `q4(0)=1` in the exact coefficient list | `PROVED` |
| Specialized discriminant is not identically zero | Exact nonzero discriminant at `(a,b)=(1,0)` | `PROVED` |
| Good-reduction specialization embeds `G0` into `G` | Finite-etale splitting algebra over `C(a)[[b]]` | `PROVED` |
| `G0 contains A4` | No geometric group certificate yet | `OPEN` |
| Selected-component escape for this Padé norm | Requires a reducible norm over `K`; ruled out conditionally if `G0 contains A4` | `OPEN` pending group certificate |
| Positive G3/G4 witnesses | No external cycle with nonzero projected action | `0/2` |

The reduction percentage remains `UNKNOWN`; there is no fixed candidate-set
denominator. Candidate exclusion is not counted as a positive gate.

## Sources and provenance

- Exact Padé norm definition and specialization witness:
  `2026-12-13-g3-quotient-invariant-padé-norm-zero.md`.
- Exact coefficients of `Q0`:
  `2026-12-13-g3-pade-component-factorization-gate.md`.
- Actual carrier field:
  `2026-12-13-cyclic14-twisted-two-carriers.md`.
- Full-norm deck-invariance zero:
  `2026-12-13-g3-quotient-invariant-padé-norm-zero.md`.
- The specialization step is the finite-etale/decomposition-group argument
  over the DVR at `b=0`; no withdrawn OpenAI theorem or external unpublished
  claim is used.

The local internal workspace review for this persistent Goal remains consumed as
`FAILED_UNCONFIRMED` and was not retried. No heavy computation, Lean, CAS,
Goal mutation, or changes to S6 research, support-complex, Hodge-S2, a separate project, or
the fixed target were made.
