# DICKSON-HALF-SPIN / fixed-carrier trace-detector gate

Status: exact conditional detector established; fixed-source interface and a producer surface remain OPEN.

## Evidence inputs

- The fixed-curve interface audit records the target of external reference #112 I.4: two algebraic projector images W,W' in curve H^1, each F-rank 4, an algebraic nonzero Hodge map i:T(S0)->W tensor_F overline(W') with E-stable image, and the polarizable weight-zero F-line and Hodge isomorphism data. It also records that the known genus-three Dickson Jacobian has only E-rank 2 and cannot fill either rank-four slot.
- The conditional map-classification audit shows, assuming the fixed half-spin package and End_HS(T)=E, that all eligible rational maps form F i_spin; the nonzero eligible maps are F^× i_spin. This is a classification conditional on a nonzero i_spin, not a construction or algebraicity proof for it.
- The producer-surface trace certificate proves the exact formula below for any smooth projective D with generically finite dominant maps p:D->S0 and g:D->Y=C_+ x C_-.

## Exact scalar test for a proposed D

Choose a nonzero holomorphic 2-form omega on S0. For a candidate D, define

    tau_D = Tr_g(p^* omega) in H^{2,0}(Y)
          = sum_{i,j} c_ij (xi_i tensor upsilon_j),

where xi_i and upsilon_j are bases of H^{1,0}(C_+) and H^{1,0}(C_-). By projection formula,

    c_ij = integral_D p^*omega cup g^*(eta_ij),

for dual H^{0,2}(Y) classes eta_ij.

Let P_spin be the fixed algebraic half-spin mixed projector, with its source and target bound to the exact W,W' projectors and equalizer. Then the proposed component has nonzero half-spin action exactly when

    P_spin(tau_D) != 0.

Equivalently, it suffices to exhibit one dual half-spin test class eta such that

    integral_D p^*omega cup g^*eta != 0

after projection to the specified equalizer. Since T(S0) is simple, testing its H^{2,0} line detects whether this projected Hodge map is zero.

The criterion separates two obligations:
1. Construct a smooth projective surface D and the specified dominant generically finite maps.
2. Evaluate one fixed projected trace coefficient and prove it is nonzero.

Neither obligation follows from the other.

## Conditional carrier bound

If the fixed target curves actually contain the prescribed rank-24 rational half-spin sub-Hodge structures, every such C_± has genus at least 12. Any D dominant generically finitely over both S0 and C_+ x C_- then has q(D)>=24 and p_g(D)>=144. This is a necessary condition on a producer surface, not an existence theorem.

## Current first obstruction and scope

The audited fixed genus-three Dickson Jacobian has Q-dimension 6 and E-rank 2, while I.4 needs F-rank 4. Therefore that particular Jacobian cannot supply W or W'. This excludes only that source. Larger covers, other curves, and other Pryms remain unexcluded.

No actual pair C_+,C_-, their algebraic rank-four F-projectors, or nonzero algebraic i_spin is currently bound to fixed S0 in the inspected evidence. No producer surface D and no projected scalar pairing have been constructed. The exact trace criterion is ready for such an input; it is not itself a nonvanishing result.

## Sources

- external reference #112, Theorem I.4 and proof §I.8（非公開の参照先は省略）, unrefereed source; exact fixed-target hypotheses are recorded in the local curve-interface audit.
- Local fixed-target curve-interface audit（参照ファイルは未収録）: theorem hypotheses and candidate-source dimensional obstruction.
- [Exact holomorphic-trace detector certificate](2026-12-12-dominant-surface-holomorphic-trace.md), [内部の識別子は省略].
- Conditional F-multiple map-classification correction（参照ファイルは未収録） in the local Science workspace; conditional premises only.
- [Conditional carrier genus and irregularity bound](2026-12-12-halfspin-carrier-genus-irregularity-bound.md), [内部の識別子は省略].

internal workspace review: FAILED_UNCONFIRMED; continuing-task attempt was already consumed and not retried. No computation or Lean run was performed. S6 support-complex, Hodge-S2, and live Goal status were not changed.
