# DICKSON-HALF-SPIN / curve projectors and algebraic F-equalizer

**Status:** conditional on the fixed polarized half-spin package, the two
rank-four `F`-modules can be embedded as algebraic projector summands in
curve cohomology, and the rational `F`-equalizer is an algebraic direct
factor. This constructs the carrier-side projectors only. It does not
construct the map from `T(S0)` or a cycle with nonzero half-spin component.

## 1. Conditional abelian carriers

Assume the fixed-object half-spin package supplies polarizable effective
weight-one rational Hodge structures `U_+`, `U_-` with `F=Q(zeta_7)`-rank
four and the required algebraic `F`-actions. Since `[F:Q]=6`, each has
rational dimension 24 and is `H^1(A_±,Q)` for a polarized complex abelian
variety `A_±` of dimension twelve (using the dual convention if required).
This step is conditional on that Hodge package; the ranks of `T(S0)` alone
do not construct `U_±`.

## 2. Algebraic curve projector for each factor

Fix either polarized carrier `A`. Let `L` be ample. The bundle `L^3` is
very ample; eleven general divisors in `|L^3|` cut out a smooth connected
curve `C subset A` by Bertini. Weak Lefschetz gives an injection

`j^*:H^1(A,Q) -> H^1(C,Q)`.

The induced homomorphism of Jacobians `phi:J(C)->A` is therefore surjective.
Let `phi^dagger:A->J(C)` be its adjoint for the chosen polarizations. The
positive endomorphism `phi phi^dagger` is an isogeny, hence invertible in
`Hom(A,A)⊗Q`. Set

`s=phi^dagger (phi phi^dagger)^(-1)`, `e=s phi`.

Then `phi s=id_A` and `e^2=e`. The endomorphism `e` of `J(C)` is represented
by a rational divisor correspondence on `C x C`; its action on `H^1(C)` is
an algebraic idempotent with image `W=j^*H^1(A,Q)`, an `F`-rank-four Hodge
substructure. Apply this construction separately to `A_+` and `A_-` to get
`C_±`, `W_±`, and algebraic projectors `pi_±`.

For every `f in F`, the endomorphism

`s f_A phi in End(J(C))⊗Q`

represents an algebraic divisor correspondence on `C x C`, and restricts
to the prescribed `f`-action on `W`. Thus the two `F`-actions required on
the curve factors are algebraic. The construction does not give explicit
equations for `A_±` or `C_±`; it is an existence construction conditional on
the half-spin Hodge modules.

## 3. The rational equalizer is algebraically projectable

The product projectors `pi_+ x pi_-` give the algebraic summand
`W_+⊗_Q overline(W_-)` in `H^1(C_+)⊗H^1(C_-)`. The commuting algebraic
actions make this a module over `F⊗_Q F`. Since `F/Q` is Galois,

`F⊗_Q F ~= product_{sigma in Gal(F/Q)} F`.

The primitive idempotent for the factor in which the two scalar actions
agree gives the `Q`-linear direct summand

`W_+⊗_F overline(W_-)`.

This idempotent is a rational linear combination of the algebraic `F`-action
correspondences on the two curve factors. It therefore defines an algebraic
projector on the corresponding `H^2(C_+ x C_-)` summand. No `gamma` is
needed to define this full `F`-equalizer.

## 4. Crucial boundary: the wedge identification is not an algebraic projector

The half-spin argument also supplies an `F`-linear Hodge isomorphism of the
form

`gamma: overline(W_-) -> W_+⊗_F chi`,

where `chi` is the specified rank-one weight-zero Hodge structure. In
external reference #112, Theorem I.4(c), `gamma` is a Hodge isomorphism and is **not
assumed algebraic**. Consequently the identification of the equalizer with
`wedge^2_F W_+⊗chi` is Hodge-theoretic. This certificate does not claim that
the induced wedge-square projector on `C_+ x C_-` is algebraic. Nor does it
replace the required algebraic map from `T(S0)` by this abstract
identification.

Under the additional fixed hypotheses recorded in the equalizer
classification, every eligible nonzero Hodge map `T(S0)->W_+⊗_F
overline(W_-)` lands in that wedge-square Hodge summand and lies on the
single `F^× i_spin` line. The unresolved question is whether this line is
induced by an algebraic cycle in

`CH^2(S0 x C_+ x C_-)_Q`.

The algebraic curve projectors and equalizer projector can post-compose a
cycle once one exists; they do not create its missing K3-to-carrier
correspondence.

## Status and next obligation

- `W_±` curve projectors and their algebraic `F`-actions: `CONDITIONAL_PASS`
  on the fixed polarized half-spin modules.
- Full rational `F`-equalizer projector: `ALGEBRAIC` under those same
  conditions.
- `gamma`-defined wedge-square projector: `NOT_ASSERTED ALGEBRAIC`.
- Nonzero algebraic map from fixed `T(S0)` into the equalizer: `OPEN`.
- Required curve-level G3 cycle and its half-spin projection: `OPEN`.

The next minimal construction must supply a non-divisor-generated cycle
whose projected cohomological action is a nonzero eligible map. The above
projectors are exact target filters for such a cycle, not substitutes for
it. No curve search, large computation, Lean/CAS, or other research-lane
mutation was performed. internal workspace remains consumed as `FAILED_UNCONFIRMED` and
was not rerun.

## Provenance

- external reference #112 v1, Theorem I.4(b)-(c), proof I.8 Steps 0-1 (unrefereed
  preprint): [非公開の参照先は省略]
- `math/hodge/dickson-half-spin/certificates/2026-12-13-spin-equalizer-hom-space-classification.md`.
- `math/hodge/dickson-half-spin/reports/2026-12-12-dickson-half-spin-lane-a-construction-checkpoint.md`.
- Cross-lane source used only for the conditional curve-interface statements:
  `math/hodge/s6/reports/2026-12-10-alt-ag-001-curve-interface-audit.md`.
  No file or Goal in S6 was changed.
