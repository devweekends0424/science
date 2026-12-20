# ALT-AG-001 correction: the auxiliary-field restriction was overclaimed

This note corrects the application claim in this file. The norm/discriminant argument proves the restriction K=Q(√−7) only under the stronger hypothesis that the fixed E-valued form b_F itself is similar to a literal untwisted wedge pairing on ∧²_F U. It does not follow from external reference 112 Theorem I.4 as stated without an additional compatibility theorem.

## Superseding correction (2026-12-10)

The caveat above is itself superseded after reading the full proof of #112 I.8. For `m=6`, I.8 Steps 1–2 give `H=B` and identify the transported wedge pairing with `λ φ_F`; the determinant line `det_F(W)⊗χ²` is one-dimensional and can be trivialized. Hence the fixed form over F is indeed similar to the natural hyperbolic wedge form in any actual application of I.4. Under the fixed-model assumptions recorded in `2026-12-10-alt-ag-001-clifford-exact-gate.md`, the necessary restriction `det_E φ_E≡7 mod E×²` follows. This does not compute the Clifford invariant or prove that the criterion applies. See the current controlling synthesis in `2026-12-10-alt-ag-001-curve-interface-audit.md`; status remains OPEN.

In I.4(c), γ identifies the second rank-four Hodge piece with W⊗_Fχ, and I.8 Step 2 transports the wedge pairing to a line-valued form with target det_F(W)⊗χ². It then compares that transported form with the polarization up to scalar. A bare Spin(6)≅SL₄ representation identification does not provide this line-valued similitude, trivialization, or algebraic correspondence. The previous discriminant argument silently replaced that transported form by the fixed b_F itself. The inference is therefore unsupported.

The algebraic conditional calculation may still be valid for its literal untwisted hypothesis, but it does not exclude any K for the full twisted criterion until the exact form comparison is proved. Treat the earlier status sentence claiming all other K are obstructed for I.4 as superseded. Current overall status remains OPEN.

The next mathematical audit is the precise pairing in I.4/I.8: determine the Hodge type and F-structure of det_F(W)⊗χ², the isomorphism γ and its effect on the polarization, and whether the resulting b_F is forced to be hyperbolic or only a similitude to another form. Separately, the fixed S₀ still lacks the required pair of rank-four curve summands, γ, and nonzero algebraic correspondence.

No new computation was run. This correction does not change the fixed surface or other lanes. The internal workspace local review allowance was previously consumed as FAILED_UNCONFIRMED and was not retried.
