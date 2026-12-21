# Fixed-S0 half-spin type check and the remaining G3 boundary

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Fixed target:** unchanged `S0: y^2=x^3+x+1+(x+2)D7(t)`.\
**Status:** `PERIOD_CARRIERS_CONDITIONAL / HODGE_MAP_TYPE_CHECKED / G3_OPEN`.

## Scope

This records a focused source-level mathematical audit of the fixed-period
carrier construction and its first algebraic boundary. It does not use a test
branch tuple, identify a test pair with the fixed carriers, recompute G2, or
claim a new positive cycle.

## Hodge-type check

Use the fixed quadratic-space and Clifford inputs in the cited certificates:
over `E=Q(zeta_7+zeta_7^(-1))`, `T(S0)` has rank six, with real signatures
`(2,4),(0,6),(0,6)`, and the split half-spin module `W` has `F`-rank four,
where `F=Q(zeta_7)`. At the distinguished real place, choose both weight-one
structures `W1,W2` with type `(2,2)` and the same lifted spin-circle action.
At each compact real place choose complementary pure types `(4,0)` and
`(0,4)` for `W1,W2`.

| Place | `T(S0)` after scalar extension | `W1` | `W2` | Target tensor type |
|---|---|---|---|---|
| Distinguished `E` place | `(2,0):1, (1,1):4, (0,2):1` | `(1,0):2, (0,1):2` | `(1,0):2, (0,1):2` | Alternating `wedge^2 W` has `(2,0):1, (1,1):4, (0,2):1` |
| Either compact `E` place | `(1,1):6` | pure `(4,0)` or `(0,4)` | complementary pure type | `W1 tensor_F W2` is pure `(1,1)` |

For the equalizer convention, take `W_-=W2` with the conjugated `F`-action;
then the second equalizer factor `overline(W_-)` identifies with `W2` with
the displayed action. The representation inclusion
`wedge^2_F W -> W1 tensor_F W2` is compatible with the K3 Hodge types at the
distinguished place and with the type `(1,1)` K3 component at the compact
places. This verifies the Hodge-type part of the stated nonzero rational
map, conditional on the fixed Clifford identification and stipulated
`F`-actions. Polarizability and curve realization are handled separately in
the cited supplement.

This check supplies a Hodge class in the mixed Kunneth component of
`H^4(S0 x A1 x A2,Q)`, of type `(2,2)`. It does **not** show that the class
lies in the image of the algebraic cycle-class map. In particular, the
alternating representation inclusion is not itself an algebraic
correspondence from `S0`.

## First missing algebraic obligation

The positive G3 target remains an actual
`Gamma in CH^2(S0 x A1 x A2)_Q` (or its transfer to the period-derived
curves) whose induced map from the fixed `T(S0)` has nonzero mixed action
after the algebraic rational `F`-equalizer. A period Hodge map, a carrier
projector, the fixed algebraic `E`-action, or a dominant auxiliary family
does not provide this cycle.

The general Kuga-Satake route does not fill the gap: Charles--Schnell,
Theorem 55, establishes that the standard Kuga-Satake correspondence for a
polarized complex K3 is absolute Hodge; their discussion notes that known
algebraicity cases are few. The absolute-Hodge conclusion is not an
algebraicity conclusion. The cited Kummer example does not apply to this
fixed target under `rank T=18` (`rho=4`). This only rules out that shortcut;
it is not a non-algebraicity proof for the required class.

The standard Kuga-Satake Hodge structure built from the rational rank-18
`T(S0)` is `C^+(T_Q)` and has rational dimension `2^(18-1)=131072`, while
each period half-spin carrier has `dim_Q H^1(A_i)=4[F:Q]=24`. This size
comparison alone does not rule out a direct summand: dimensions of direct
summands need not divide the ambient dimension. The reviewed Kuga-Satake
source supplies no identification or algebraic projector from its standard
Clifford module to these exact period carriers. Whether a Hodge-theoretic
identification exists would require a separate representation comparison;
whether an algebraic transfer exists would require still more. No negative
claim about that route is made here.

## Route-specific controls

- The fixed equation is the parameter choice `(b1,b0,c1,c0)=(1,1,2,1)` in
  the published `n=7` family
  `y^2=x^3+(b1 t^7+b0)x+(c1 t^7+c0)`, deformed by replacing `t^7` with
  `D7(t)=p_{7,1}(t)`. In §§4.7--4.8 the authors use the degree-two
  `v+v^(-1)` base cover and the order-seven deck transformation; the graph
  sum `Gamma_1+Gamma_(-1)` induces the real-multiplication operator on
  `T(S0)`. This is a concrete algebraic endomorphism of the fixed
  transcendental Hodge structure induced by a cycle on `S0 x S0`.
- That graph sum acts on `T(S0)` itself and supplies the known algebraic
  `E`-action. The source does not construct an algebraic map from `T(S0)` to
  a half-spin carrier, nor a cycle on `S0 x A1 x A2`; its RM correspondence
  cannot be promoted to either object without a further algebraic
  construction.

- The reconstructed relative Prym cannot supply the needed mixed block:
  its maps to fixed abelian targets are constant.
- The explicit cyclic-seven CM products are not identified with the fixed
  half-spin modules by matching Hodge numbers alone. Under the additional
  conditional `End_HS(T)=E` premise, the recorded CM-versus-Spin argument
  excludes that particular identification. They remain test constructions
  only.
- Conditional on `End_HS(T)=E` and the other equalizer hypotheses, eligible
  Hodge maps form the `F^× i_spin` orbit. This classifies maps, not cycles;
  it gives no route around the algebraicity boundary.

None of these candidate-specific exclusions proves that another fixed-target
cycle cannot exist.

## Evidence accounting and next obligation

| Item | State |
|---|---|
| Fixed-period half-spin carrier and curve realization | `CONDITIONAL_MET` on frozen lattice/Clifford inputs |
| Hodge-type compatibility of the alternating map | `CHECKED` under those inputs |
| Actual fixed-target G3 cycle | `OPEN` |
| Nonzero algebraic equalizer projection of that same cycle | `OPEN` |
| Positive G3/G4 witnesses | `0/2` |
| Unconditional baseline | `G0=1/6`; conditional G2 remains separate |
| Reduction percentage | `UNKNOWN` |
| secondary review system review | `FAILED_UNCONFIRMED`, already consumed for this persistent Goal |

Next, construct one non-divisor-generated algebraic support component on the
fixed product and compute its induced mixed action. If using the curve
carrier, the typed output must be a cycle on `S0 x C1 x C2`; if using the
abelian carrier, it must be a cycle on `S0 x A1 x A2`. In either case, show
the same cycle survives the algebraic `F`-equalizer. Do not resume branch
selection or promote a test pair.

## Provenance

- `[internal reference omitted]`.
- `[internal reference omitted]`.
- `[internal reference omitted]`.
- `[internal reference omitted]`.
- F. Charles and C. Schnell, *Notes on Absolute Hodge Classes*, Theorem 55
  and the construction in §§4.4--4.5 (standard Kuga-Satake `H^1` is the even
  Clifford algebra):
  <https://www.math.ens.psl.eu/~charles/AH.pdf>.
- M. Varesco and C. Voisin, *Hyper-Kahler Manifolds of Generalized Kummer
  Type and the Kuga-Satake Correspondence*, for the scope of established
  algebraicity cases:
  <https://link.springer.com/article/10.1007/s00032-022-00369-8>.
- B. van Geemen and M. Schuett, *On families of K3 surfaces with real
  multiplication*, published primary source, §§4.6--4.8 and §5.3:
  <https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/on-families-of-k3-surfaces-with-real-multiplication/26D90B781A518CB95969B4473C8852C8>.

No heavy computation, Lean/CAS, branch search, external publication, Goal
mutation, or secondary review system retry was performed. Fixed `S0`, S6-MAIN,
support-complex, HODGE-0A, and QUARTA were not changed.

## Same-day correction

An earlier saved version of this note inferred from `131072 mod 24 = 8` that
`H^1(A_i)` cannot be a direct summand of standard Kuga-Satake `H^1`. That
inference was invalid: a direct-summand dimension need not divide the ambient
dimension. The claim has been withdrawn above. The rank comparison is retained
only as a size fact; the existence or nonexistence of the relevant Hodge
substructure requires a representation-theoretic argument, and algebraic
transfer remains a separate question. This correction does not affect the
fixed-period carrier derivation or the open G3 status.
