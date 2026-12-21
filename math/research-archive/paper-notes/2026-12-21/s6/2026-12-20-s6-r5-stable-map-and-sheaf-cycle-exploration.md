# S6-MAIN / R5 — stable-map and sheaf-moduli construction leads

Date: 2026-12-20\
Scope: one local Construct / Break / Splice exploration pass for fixed Dickson `S₀⁶`. No Goal mutation, external call, Lean/CAS run, coefficient scan, or large computation. The persistent task's secondary review system review allowance was previously consumed as `FAILED_UNCONFIRMED`; it was not retried. Construct and Break are sequential frames of one model, not independent reviews.

## Statement lock

Target: an actual `Γ∈CH⁶(S₀⁶)_Q` with nonzero pinned `P_W[Γ]`. The two cards below only propose rational codimension-six cycles on the fixed target. A cycle formula alone does not establish a nonzero `W` component. The fixed-model sign-projector identification remains an explicit dependency.

## Candidate A — reduced genus-one stable-map evaluation cycle

Let `F∈NS(S₀)` be the recorded elliptic-fiber class and let
`M=\overline M_{1,6}(S₀,F)` be the proper moduli stack of genus-one stable maps with six markings. Use the reduced K3 obstruction theory and the Hodge line bundle `𝔈`; set

```text
Γ_F := ev_* ( c₁(𝔈) ∩ [M]^{red} ) ∈ CH₆(S₀⁶)_Q = CH⁶(S₀⁶)_Q.
```

The reduced virtual dimension is `g+n=7`; `c₁(𝔈)` lowers it to six, so proper pushforward has the required codimension (and is zero if the evaluation image has smaller dimension). This is a concrete fixed-fiber cycle source from stable maps, distinct as a cycle construction from ordinary incidence loci and Hilbert universal correspondences.

### Break — first falsifiable condition

Under the standard lattice-polarized deformation hypotheses for the fixed `NS(S₀)`, the family of reduced stable-map moduli, `c₁(𝔈)`, and the evaluation map are parallel-transport compatible. The monodromy on `T(S₀)` is Zariski dense in `SO(T)` (rank at least 18 in the recorded fixed-model setup). Hence the `T^{⊗6}` component of the cohomology class of `Γ_F` is an `SO(T)`-invariant tensor of degree six. Since `6<dim(T)`, orthogonal invariant theory generates such tensors by pair contractions; their full six-slot alternation is zero. Equivalently, `(Λ⁶T)^{SO(T)}=0`. Therefore, conditional on (i) the relative reduced virtual class and marking classes spreading over that lattice-polarized family, (ii) the dense monodromy premise, and (iii) the pinned `P_W` factoring through the alternating `T^{⊗6}` summand, this deformation-invariant GW source has `P_W[Γ_F]=0`.

This is a candidate-scoped obstruction, not a Chow-group vanishing theorem and not a statement about cycles lacking such a deformation-invariant construction. The proof does not depend on the value of the GW invariant or on the evaluation map being generically finite.

## Candidate B — rank-two Mukai-moduli universal-cycle package

Use the section class `O` with `O²=−2` and Mukai vector `v=(2,[O],−3)`, so `v²=10` and the moduli `M_H(v)` has dimension 12 when nonempty and `v` is primitive. Since `gcd(2,O·H,−3)=1`, a fine moduli space and normalized universal sheaf `𝒰` are plausible after fixing a suitable generic polarization `H`. Define on `S₀⁶×M_H(v)`

```text
Γ_v := p_*( ∏_{i=1}^6 ch₃(𝒰_i) ) ∈ CH⁶(S₀⁶)_Q.
```

The codimension count is `6·3−12=6`. The formula uses a rank-two sheaf moduli carrier rather than the Hilbert-scheme universal ideal. It is an unverified lead: existence and normalization of the exact fine moduli object on this fixed model, proper behavior of the universal sheaf under the required deformation, and its `W` component are not checked. No claim of novelty beyond the targeted local ledger is made.

## Splice — one changed input after the monodromy break

The Break condition was that a candidate class remain invariant under full orthogonal monodromy on `T`. The changed retry replaces the stable-map carrier by the rank-two Mukai moduli carrier above, while keeping a six-factor universal-class formula. This changes the geometric source, but it does **not** supply a mechanism that breaks the same monodromy invariance; if the normalized universal sheaf and cycle spread over the same `NS(S₀)`-polarized family, the identical invariant-tensor obstruction applies. Thus Candidate B is not promoted and the splice has not defeated the failure condition. No third retry was made.

## Nearest records and exact difference

- Nearest prior source for Candidate A: `2026-12-20-s6-r5-rm-ch3-hilb6-candidate-vanishing.md`, which applies monodromy invariant theory to a universal `ch₃` correspondence on `S₀^[6]`. Candidate A instead uses a reduced genus-one stable-map space in the fixed fiber class `F`, with a Hodge-class insertion and evaluation pushforward. The new conditional conclusion is the same type of obstruction for this different source mechanism.
- Nearest prior source for Candidate B: `2026-12-20-s6-r5-rm-twisted-ch3-hilb6-candidate.md` and its vanishing addendum. Candidate B replaces the Hilbert space by the proposed rank-two Mukai moduli space; the sixfold universal-Chern-character mechanism remains close, and no proved difference in the resulting `W` class is known.
- The apparently natural elliptic-fiber group-law alternative was not counted or rechecked: it is already excluded on the smooth open by `2026-12-12-s6-fiberwise-addition-cycle-obstruction.md`.

## Decision

- **Explored leads:** 2 concrete fixed-product cycle formulas (stable maps; rank-two sheaf moduli).
- **Proof delta:** conditional monodromy obstruction for the reduced genus-one stable-map evaluation source, subject to the three listed family/projector hypotheses. This extends the application of the invariant-tensor argument beyond the Hilbert `ch₃` source within the local ledger; literature-wide novelty is unverified.
- **NEW:** 1 conditional local reduction, not a positive witness.
- **R5:** 0/1. Neither candidate supplies a verified nonzero `W` component.
- **Goal:** remains active; no status change.
- **One reopen trigger:** exhibit a fixed-`S₀⁶` algebraic cycle source whose class is not forced to be invariant under the dense `SO(T)` monodromy while still giving a typed nonzero alternating component.

## Separate WA-DIAGONAL status

The currently requested WA inequality remains impossible on its recorded limit component: `T_L+4A_L+6C_L+2D_L=deg(p|L)≤24`, whereas `36+6n_L≥36`. This exploration does not claim a fivefold endpoint, branch assignment, or `S₁₀` connection. The WA residual incidence/parity question remains open.
