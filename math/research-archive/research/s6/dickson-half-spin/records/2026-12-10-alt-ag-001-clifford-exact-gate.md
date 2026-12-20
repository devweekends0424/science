# ALT-AG-001: exact quadratic-form gate after the norm restriction

Status: SUPERSEDED AS AN APPLICATION CLAIM; OPEN. This calculation concerns only a literal untwisted wedge pairing over F. It is not the complete quadratic-form gate for #112 Theorem I.4, which permits a pairing valued in det_F(W)⊗χ² and compares it with the polarization only after transport through γ. The inference that the fixed b_F itself must be hyperbolic is unjustified without an additional compatible similitude statement. Thus the field restriction and equivalence below cannot be used as necessary conditions for every application of I.4. This correction supersedes broader application wording here and in the prior discriminant-field note. No computation or Lean was performed.

## Literal untwisted statement (not yet bound to I.4)

Let E=Q(ζ₇+ζ₇⁻¹), F=Q(ζ₇)=E(√−7), and let b be a nondegenerate symmetric form on a 6-dimensional E-vector space. Assume the determinant of Tr_{E/Q} b is 7 in Q×/Q×². If b_F itself is similar to the literal natural wedge pairing on ∧²_F U, after scalar trivialization of det_F U, then the two conditions below hold; conversely, these conditions imply that literal similarity.

This is an algebra exercise only; it is not asserted to characterize the twisted pairing in I.4.

## Proof

The first part of the previous note proves N_{E/Q}(det b)=7 in Q×/Q×². In rank 6 the literal wedge pairing is the orthogonal sum of three hyperbolic planes. For this literal pairing, similarity implies that b_F is hyperbolic. It follows that −det b is a square in F.

For a quadratic field extension E(√d)/E and a∈E×, if a=(u+v√d)²∈E then 2uv=0, so a∈E×² or a∈d E×². With d=−7, this says −det b belongs to E×² or −7 E×². The first case is impossible: N_{E/Q}(−det b) has rational square class −7, while the norm of a square is a rational square. Hence −det b∈−7 E×², i.e. det b∈7 E×². This proves the determinant part of (B). Hyperbolicity also makes the full Clifford algebra split, giving its zero Brauer class.

Conversely, if det b∈7 E×², the signed discriminant of the six-dimensional b_F is −det b, a square in F. If also [C(b_F)]=0, the six-dimensional theorem of Albert says a regular form with trivial signed discriminant and trivial Clifford invariant is hyperbolic. In the cited source this is Theorem 4.2.6, with c(q) the Clifford invariant; in characteristic zero the invariant is represented by the full Clifford algebra. Thus b_F is hyperbolic and isometric to the wedge pairing, proving (A).

Source and exact statement: https://cage.ugent.be/geometry/Theses/11/tdemedts.pdf, Theorem 4.2.6, p. 158: dimension six, regularity, trivial discriminant, c(q)=0 imply hyperbolicity. The converse used above follows from the standard explicit Clifford algebra of a hyperbolic space. The source is a mathematical thesis and its theorem has not been formally checked here.

## Clifford interpretation

Under det_E b=7, the signed discriminant is −7, not a square in the totally real field E. Therefore the center of C⁰(b) is the field E(√−7)=F. A half-spin module over F of dimension four requires this central simple even Clifford algebra to split; this is equivalent to split Clifford components after base change to F. The precise identification with [C(b_F)] and its local Brauer invariants can be checked in the chosen Clifford sign conventions; this note uses the full Clifford class in (B) to avoid a silent identification. A nonzero Brauer class at any place of F would obstruct (A). No such nonzero class has been computed for the actual fixed surface.

As a cross-check, at the three real E embeddings the K3 polarization has signatures (2,4) at the distinguished place and definite (0,6) at the others, up to overall sign convention; the determinant is totally positive. This is compatible with square class 7 but does not determine it. The restriction on the norm alone does not prove the E-square class: its norm has a potentially nontrivial square-class kernel.

## Why this does not yet test Theorem I.4

I.4(c) and I.8 Step 2 take the wedge form on ∧²_FW to values in det_FW⊗χ². Transport by γ compares that form to the polarization on T_F up to a scalar λ∈F×. This is a similitude of line-valued forms, not an asserted isometry to a previously trivialized split wedge form. The target line's Hodge type, γ, and the polarization normalization must be tracked together. The argument above only applies after proving that the transported line-valued form yields the literal hyperbolic quadratic space used here. This audit has not established that implication; consequently K=Q(√−7) and det_E b=7 are not valid exclusions for the full criterion at present.

The controlling requirements of I.4 are: (a) two curve pieces of F-rank four with the stated cup-adjoint; (b) a nonzero algebraic correspondence from T with E-stable image; and (c) a polarizable weight-zero F-line χ and an F-linear Hodge isomorphism γ between the two curve pieces. For m=6 there is no extra condition (d).

## Fixed-object and paper dependencies

Independently verify the preprint's Steps I.8.1–2, especially the transported line-valued pairing and its relation to b_F. The full Hodge endomorphism field E and algebraic curve data remain conditional or open for S₀. The determinant square class of the rational trace form is recorded from the four-divisor Gram matrix and Picard-rank premise, not independently reproduced here. The pointwise cubic action has a separate source-bound audit in `2026-12-10-s6-vgs-pointwise-rm-specialization-audit.md`.

The actual quadratic gate remains open until the transported line-valued form is explicitly identified and compared with the fixed polarization. Determine det_E(b) and Clifford data if that comparison requires them. Failure of the literal untwisted conditions alone does not obstruct the twisted criterion without the missing interface. Even a passed quadratic gate would leave curve realization, Hodge twist, algebraic correspondence and descent to prove.

## Source binding and review

- Prior conditional field calculation SHA256: `[原本のハッシュは省略]`.
- Pointwise RM audit SHA256: `[原本のハッシュは省略]`.
- #112: [非公開の参照先は省略] theorem I.4 and proof I.8, unrefereed and not taken as fully independently certified.
- Local internal workspace wrapper allowance remains consumed, request `internal workspace-b938a23b8ba8497caf5f234438fceff1`, `FAILED_UNCONFIRMED`; no retry. The exact S-rank registry and research run protocol remain unlocated in the searched scope. No modifications to other lanes or live Goal.

## Correction after full I.8 proof readback (2026-12-10)

The preceding application caveat was too strong. In the `m=6` case, Theorem I.4 proof I.8 Step 1 states `H=B`; Step 2 states that, after transport by `γ`, the wedge pairing on `B` is `λ φ_F` for some `λ∈F×`. The fact that its values initially lie in `det_F(W)⊗χ²` does not evade the quadratic-form test: this is a one-dimensional F-line, hence can be trivialized over F, and the resulting scalar form is similar to the split natural wedge form on `∧²_F W`. That form is hyperbolic of rank six. Thus any actual I.4 application forces `φ_E⊗_E F` to be hyperbolic. This follows from the paper's stated comparison, rather than an additional identification conjecture.

Apply this conditionally to the fixed equation. Assume (i) the recorded four-divisor Gram determinant `−7` and Picard rank `4` inputs, so the rational transcendental determinant has square class `+7`; (ii) `E=Q(ζ₇+ζ₇⁻¹)` acts self-adjointly and `φ_Q=Tr_{E/Q}(φ_E)`; and (iii) I.4's full end-field hypothesis holds. Since `disc(E)=49`, `m=6`, and `det_Q(Tr φ_E)≡disc(E)^m N_{E/Q}(det_E φ_E)`, one gets `N_{E/Q}(det_E φ_E)≡7` in `Q×/Q×²`.

Now `F=Q(ζ₇)=E(√−7)`. Hyperbolicity of the six-dimensional `φ_E⊗F` implies its signed discriminant `−det_E φ_E` is a square in F. For any `a∈E×`, if `a` is a square in `E(√−7)`, writing `(u+v√−7)²∈E` gives `2uv=0`, so its class in E is either a square or `−7` times a square. Apply this to `a=−det_E φ_E`. The square case contradicts `N_{E/Q}(−det_E φ_E)≡−7`; therefore `det_E φ_E≡7` in `E×/E×²`. Also the even Clifford algebra over its center `F` must split (equivalently the hyperbolic form has trivial Clifford invariant). These are necessary conditions for I.4, conditional on the stated fixed-model inputs; they do not prove they hold.

This corrects the earlier statements here and in `2026-12-10-alt-ag-001-discriminant-field-obstruction.md` that the determinant restriction could not be inferred for the twisted criterion. The actual determinant and Clifford invariant have not been independently computed in E, so the gate remains OPEN rather than obstructed. It does not close the separate curve/projector/algebraic-correspondence gate. No computation was run.
