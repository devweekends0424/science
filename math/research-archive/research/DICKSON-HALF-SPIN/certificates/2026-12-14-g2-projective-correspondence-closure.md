# G2 projective correspondence closure and fixed-transcendental identity

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `RECONSTRUCTED_G2_COHOMOLOGY_CLOSED_ON_CHOSEN_MODELS / G3_OPEN`  
**Fixed target:** `S0: y^2=x^3+x+1+(x+2)D7(t)`.

## Claim and scope

For the explicitly reconstructed curve families over the smooth affine base
`U` in `2026-12-14-g2-smooth-open-and-cover-map-audit.md`, the internal
correspondence composite `R I` is the identity on `T(S0)_Q`. All maps and
operators below are algebraic correspondences on chosen projective models;
their identity is an identity of rational cohomological actions. It is not an
identity in a Chow group and does not identify the chosen Prym compactification
with any separately named historical carrier.

## Projective models and proper correspondences

The source and twist curve families over `U` are smooth and proper, and the
relative Prym `P -> U` is an abelian scheme. The maps `p,q`, the order-seven
automorphism `r`, the degree-seven map `k`, and the Abel map `j` are morphisms
on these smooth families. The relative triple-sum map
`sigma:Ctw_U^3 -> P` is proper: its source is proper over `U`, and its target
is separated over `U`. The map `(pr1,sigma)` is proper and generically finite
onto its image. Thus its source fundamental cycle has a proper pushforward;
the multiplicity-corrected cycle

`Lambda_L=(3/d_sigma) (pr1,sigma)_*[Ctw_U^3]`

has the action `L=(3/d_sigma) sigma_* pr1^*` on the relative cohomology in
question. The factor uses the source cycle, so it is valid without knowing the
generic degree onto the reduced image.

Compactify `U` to `P1`. Take projective closures of the smooth total spaces
and of the graphs/cycles just described. In characteristic zero, resolve
these projective closures by resolutions that are isomorphisms over their
already smooth loci; equivariant resolution is available for the finite
dihedral action on the common cover. This gives smooth projective models
containing the original families over `U`, and proper algebraic cycles
extending each correspondence. The closures can add components only over the
omitted base points. Their action on the open relative local system is
therefore unchanged. This existence argument chooses models for this
reconstruction; it asserts no uniqueness or historical-model identification.

## Fiberwise typed identities

Write `C0_X` for the genus-three source fiber, `Ctw_X` for the genus-four
twist fiber, `Y_X` for the genus-seven common cover, and `P_X` for the
three-dimensional Prym. The maps have types

`p_X:Y_X -> C0_X`, `q_X:Y_X -> Ctw_X`, `k_X:Ctw_X -> C'_X`,
`j_X:Ctw_X -> P_X`.

On `H^1(C0_X,Q)`, set

`Gamma_X=(q_X)_* (r^*-r^{-1*}) p_X^*`.

The corrected quotient push-pull identities are
`q_X^*q_{X*}=I+b^*` on `H^1(Y_X)` and
`q_{X*}q_X^*=2I` on `H^1(Ctw_X)`. With the curve polarizations,
`A^dagger=-A`. Put
`C_X=(1/2)(p_X)_*(r^*+r^{-1*})p_X^*` on `H^1(C0_X)`.
The absent trivial rotation character and the three remaining real
cyclotomic characters give
`m(C_X)=C_X^3+C_X^2-2C_X-I=0`. Direct push-pull then gives

`Gamma_X^dagger Gamma_X=4(4I-C_X^2)`.

For `P(T)=2+T-T^2`, reduction modulo `m(T)` gives
`P(T)^2(4-T^2)=7`. Hence

`Psi_X=P(C_X)^2 Gamma_X^dagger/28`

satisfies `Psi_X Gamma_X=I` on `H^1(C0_X,Q)`.

The norm `Nm_k:Jac(Ctw_X)->Jac(C'_X)` is surjective because
`Nm_k k_X^*=[7]`; thus `P_X=ker(Nm_k)^0` has dimension three. The map
`j_X` is induced by `7I-k_X^*Nm_k`, which restricts to `[7]` on the Prym.
The triple sum `sigma_X:Ctw_X^3->P_X` is dominant and generically finite:
the Abel image generates the Prym, its tangent directions span the
three-dimensional Lie algebra, and three independent generic tangent
directions give a dominant map. If its generic degree is `d_sigma`, then
addition and permutation symmetry give

`(3/d_sigma) (sigma_X)_* pr1^* j_X^*=I` on `H^1(P_X,Q)`.

The composite `k_X q_X` is invariant under `r`, so
`(k_X)_* Gamma_X=0`. Therefore `L Gamma_X` lies in the Prym summand and
`j_X^* L Gamma_X=Gamma_X`. Combining these formulas yields

`Psi_X j_X^* L_X Gamma_X=I` on `H^1(C0_X,Q)`.

The operator ordering, scalar normalization, and source-cycle multiplicity
are as stated in the corrected certificates listed below.

## Passage to the fixed surface

The algebraic closures define a degree-preserving correspondence
`K=R I` from the chosen smooth projective source model of `S0` to itself.
Over `U`, it is relative over the `X`-base and induces the identity on
`R^1 pi_* Q`, by the fiberwise calculation. The base `U` is a smooth affine
curve; the source fibration is smooth proper with connected fibers; and the
complement in `S0` is a finite union of vertical curves. For
`alpha in T(S0)_Q`, its degree on a fiber is zero, so its restriction lies
in the `H^1(U,R^1 pi_*Q)` Leray piece. The identity on the local system
therefore makes `(K-I)alpha` restrict to zero on the open. Localization
places `(K-I)alpha` in the span of boundary divisor classes. Since `K` and
its polarization adjoint are algebraic, `(K-I)alpha` is also in `T(S0)_Q`.
The intersection `T(S0)_Q intersect NS(S0)_Q` is zero. Thus

`R I = id_{T(S0)_Q}`.

This is the reconstructed internal G2 identity for the equation-defined
fixed surface. The boundary terms need not vanish as cycles; the argument
only proves that their cohomological contribution to the difference on
`T(S0)` is zero.

## Gate accounting and limits

| Gate | State | Evidence boundary |
|---|---|---|
| G0 fixed surface/model | `MET` | Equation identity under `H=y, X=x` |
| G1 full fixed-target `F`-action/polarization/signature interface | `OPEN` / only partly bound | This G2 identity does not prove End-field or signature hypotheses for the frozen external carrier; do not import those assumptions |
| G2 internal split | `MET` in rational cohomology on the chosen reconstructed models | `RI=id_T`; not a Chow identity |
| G3 fixed external algebraic cycle | `OPEN` | No cycle on `S0 x C+ x C-` established here |
| G4 algebraic equalizer projection/nonzero witness | `OPEN` | No such G3 cycle to project |
| G5 later transport | `OPEN` | Not reached |

The roadmap's unconditional count stays `1/6` because its G2 entry is
conditional on its fixed-model/carrier and signature interfaces; in the
separate reconstructed-model accounting, G0-G2 are established for the
objects explicitly defined here. No positive G3/G4 witness is added (`0/2`),
and no reduction percentage is inferred.

## Sources and dependency records

- Pinned input: `[redacted]/math`,
  `research/DICKSON-HALF-SPIN/README.md`, commit
  `[内部の識別子は省略]`, blob
  `[内部の識別子は省略]`.
- `2026-12-14-pinned-readme-g2-source-binding.md`.
- `2026-12-14-g2-smooth-open-and-cover-map-audit.md`.
- `2026-12-14-g2-correspondence-operator-order-correction.md`.
- `2026-12-14-g2-triple-abel-correspondence-multiplicity-correction.md`.
- `2026-12-14-g2-leray-transcendental-injectivity.md`.
- `2026-12-13-reconstructed-g2-internal-split.md` (consolidated proof source;
  corrected by the typed operator and multiplicity records above).

No Goal status, fixed target, S6 research, support-complex, Hodge-S2, or a separate project
state was changed. No compute, Lean, or CAS was run. The required internal workspace
review for this persistent Goal was already consumed as
`FAILED_UNCONFIRMED`; it was not retried. No withdrawn OpenAI theorem is used.
