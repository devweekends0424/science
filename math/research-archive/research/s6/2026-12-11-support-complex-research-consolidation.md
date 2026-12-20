# S⁶ support complex：局所・境界・三重点の研究経過
2026-12-11  / conversation-derived consolidation

本記録は現在のチャットで提示された研究報告・監査・次手を保存する。原論文・原本保管先のexact certificates・実行ログ・Leanソースの複製や全会話逐語エクスポートではない。過去の証明状態は当時の報告として保存し、固定モデルへの適用・独立検証・形式化は分離する。S6 research remains OPEN. Hodge-S2 and Dickson Half-Spin are independent lanes. 既存ファイル・Goalは変更しない。

既存正本・参照:
- [S6 research note](s6-research-note-v0.1.md)
- [S6-REDUCTIONS-100](S6-REDUCTIONS-100.md)
- [S6-KENSAN-B4-100](S6-KENSAN-B4-100.md)
- [Half-Spin records](dickson-half-spin/README.md)
- [今回の横断照会](dickson-half-spin/records/2026-12-11-s6-cross-lane-consultation.md)
- public conditional note: [非公開の参照先は省略]
- public supplement: [非公開の参照先は省略]
- middle exterior note: [非公開の参照先は省略]
- research run COMPUTE SAFETY PROTOCOL: theory gate / certificate reuse / unknowns only / quotient-first.

## A. Fixed setting and dependency boundary

Fixed smooth projective minimal model of y²=x³+x+1+(x+2)D₇(t), D₇(t)=t⁷−7t⁵+14t³−7t. Work under the separately recorded assumptions: ρ=4, E=Q(ζ₇+ζ₇⁻¹)=End_HS(T), dim_Q T=18, dim_E T=6, algebraic E-action where needed. Hodge group Res SO. Determinant subspace W=Res_{E/Q}∧⁶_E T, rank_Q=3, Hodge type (6,6). One nonzero algebraic W-element and algebraic E-action suffice by known generation theorem; not established by the support analysis. Separate frozen-model / Picard / end-field evidence gates remain in force.

The public conditional reduction uses the signed six-slot projector P=A₆π_T^⊗6. For a codim-6 cycle Γ, I(Γ)=deg(Γ·P_*Γ)≥0, equality iff projected class is zero, under hypotheses. Pairwise diagonal negative control; synthetic elementary tensor positive control is NOT a geometric cycle. Support dimension ≤7, rank via pullback W and divisor pushforward, strict partial-projection bounds, common-curve Leray obstruction, signed contraction 720→4→2 are in existing public note. Do not rerun or equate them with actual cycle existence.

## B. Reconstruction from the ambient germ

### SUPPORT-INTRINSIC-RECONSTRUCTION-001 — CORRECTION_TRIANGLE_PROVED

Closed tubular p:N→F, section s, p∘s=id, G=Rj_*V, B=Rj_{F*}V_F. Let K_F=Fib(Rp_*G→B), K_F^intr=Fib(s⁻¹G→B). Restriction ρ:Rp_*G→s⁻¹G; original map γρ required. For ℓ:N∖F→N, localization triangle ℓ_!ℓ⁻¹G→G→s_*s⁻¹G→+1 gives:

D_p:=Rp_*ℓ_!ℓ⁻¹G → K_F → K_F^intr → D_p[1].

Natural comparison is an isomorphism iff D_p=0. Proper p yields (D_p)_x≃RΓ(N_x,(ℓ_!ℓ⁻¹G)|N_x). No replacement of ambient direct-image restriction by the direct image of the deleted normal fiber. Fixed closed model conic along all radial fibers suffices for vanishing; not verified for actual fixed radius. Earlier normal fiber exchange defect 24/8 projection dependent, separate from intrinsic complex. Open tubular p not automatically proper.

### SUPPORT-CORRECTION-VANISHING-001 — GERM_CORRECTION_VANISHED

For coherently shrinking tubular N_ε, sets N_ε∩p⁻¹(O), O neighborhoods of x, cofinal as neighborhoods (open and closed radius models interleave). Exact filtered colimits over Q give:
hocolim_ε Rp_{ε*}G ≃ s⁻¹G,
hocolim_ε D_{pε}≃0,
hocolim_ε K_{F,ε}≃K_F^intr.
These are germ statements, not vanishing at fixed radius or a global hypercohomology exchange. Requires coherent restrictions and common B.

### SUPPORT-INTRINSIC-STALK-BINDING-001 — INTRINSIC_STALK_BOUND

At x on open triple-active stratum S°, δ_i=t_i−x_i, z_i=δ_{i+3}, w₁=δ₁+2δ₂+3δ₃+δ₄+δ₅+δ₆, w₂=δ₂, w₃=δ₃. Inverse δ₁=w₁−2w₂−3w₃−z₁−z₂−z₃. Deletion z₁z₂z₃=0, F: w₁=0, z₁+θz₂+θ²z₃=0. Positive contraction (z,w)→(z,(1−τ)w) preserves both ambient and section, including inclusion and meridians, in sufficiently small neighborhoods (θ≠0). Thus intrinsic stalk is identified with ambient/section relative pair A=(C*)³, B=plane minus three distinct central lines, not normal fiber. Active coefficient E_local (three rank-2 factors), passive coefficient P_x of rank8. Reported prior certificate H²(A,B;E_local)=H³(A,B;E_local)=Q³, other degrees 0, under actual local unipotent/outer product hypotheses. Therefore H²,H³ of intrinsic stalk each rank24, others zero; χ=0. Certificate transfer conditional, original coefficient certificate not independently retrieved by chat.

### SUPPORT-STRATUM-MONODROMY-001 — STRATUM_DERIVED_SPLIT

a=t₂,b=t₃,z_i=t_{i+3}−α_{i+3},
w=t₁+2a+3b+z₁+z₂+z₃−c.
Inverse t₁=c−2a−3b+w−Σz_i, t₂=a,t₃=b,t_{i+3}=α_{i+3}+z_i.
F: w=0, z₁+θz₂+θ²z₃=0 independent of (a,b).
On S° choose continuous positive variable radius less than distance from c−2a−3b to deleted roots divided by 4, and small enough to avoid other active roots. Contraction keeps nondegenerate passive coordinates in smooth locus. Product germ with fixed active pair and passive local system P=M₁⊗M₂⊗M₃ of rank8:
K_F^intr|S° ≃ P⊗^L C, C=RΓ(A,B;E_local).
C splits over Q into Q³[-2]⊕Q³[-3]; hence conditional noncanonical derived splitting P^⊕3[-2]⊕P^⊕3[-3]. Not inferred from cohomology sheaf ranks alone. P may have nontrivial monodromy.

## C. Finite boundaries

Root set R of 21 distinct deleted roots. S°=C² minus 63 affine lines, three parallel families L₁,r:2a+3b=c−r, L₂,r:a=r, L₃,r:b=r. T=# {(r₁,r₂,r₃)∈R³:r₁+2r₂+3r₃=c}; N₂=3·21²−3T=1323−3T; χ(S°)=1−63+N₂+2T=1261−T. χ_c(S°,K_F^intr)=0 under derived split. No implication of hypercohomology vanishing.

### SUPPORT-BOUNDARY-GENERIZATION-001 — GENERIC_BOUNDARY_BOUND

One passive degeneration, remaining nondegenerate coordinate solves first equation preserving q=t_i−r. Product of active pair with punctured disk. Let D_i=[M_i→^{T_i−I} M_i] degrees 0,1. For nontrivial rank-2 unipotent T_i, ker and coker each dimension1. Boundary stalk C⊗P₄⊗D_i (P₄ rank4), ranks H²,H³,H⁴=(12,24,12). Restriction D_i→M_i on a chosen nearby point: H⁰ is invariant inclusion, H¹ zero; path changes act by monodromy. To open stratum ranks (12,12,0), kernels (0,12,12). Not canonical arbitrary stalk-to-stalk morphism.

### SUPPORT-DOUBLE-BOUNDARY-001 — DOUBLE_BOUNDARY_BOUND

Two independent passive degenerations, third nondegenerate coordinate solves first equation. Stalk C⊗M₃⊗D₁⊗D₂. H²…H⁵=(6,18,18,6). Rank polynomial to general boundary 6t²(1+t)²; to open 6t²(1+t). Respectively ranks (6,12,6,0), (6,6,0,0); kernels (0,6,12,6), (0,12,18,6). Independent factors' restrictions commute along same product path.
Unified P_k(t)=3·2^(3−k)t²(1+t)^(k+1), k=0,1,2, P_k(1)=48. Do not extend to k=3: no nondegenerate passive coordinate remains.

### SUPPORT-TRIPLE-BOUNDARY-001 — TRIPLE_PROJECTIVE_REDUCTION

User-reported Mac exact-root-and-pair-count and exact-count-audit (Dec 9): c=α₁+2α₂+3α₃, so designated triple exists. Reported Kummer root relation theorem: any nonzero rational relation has support ≥7 roots. Difference between two candidate triples has support ≤6, so formal coefficients cancel; designated roots distinct implies weighted tuple unique. Thus conditionally T=1, N₂=1320, χ(S°)=1260. Original Kummer certificate not independently retrieved.
At triple:
A₆=(C*)⁶, B₄=A₆∩L_lin,
q₁+2q₂+3q₃+z₁+z₂+z₃=0,
z₁+θz₂+θ²z₃=0.
Intrinsic relative complex RΓ(A₆,B₄;V_local). Divide all coordinates by z₃: pair is C*×(X,Y), X=(C*)⁵, Y defined at z₃=1 by q₁+2q₂+3q₃+z₁+z₂+1=0 and z₁+θz₂+θ²=0. Y complex dim3 affine arrangement complement. Central monodromy T_cen=ΠT_i, rank64 coefficient. With all six nontrivial rank-2 unipotents, log T_cen=N=ΣN_i. sl₂ decomposition of U^⊗6:
Sym⁶U⊕5Sym⁴U⊕9Sym²U⊕5Sym⁰U.
Jordan blocks (7¹,5⁵,3⁹,1⁵), rank44, ker/coker each20. Two-row spectral sequence E₂^{p,0}=H^p(X,Y;K), E₂^{p,1}=H^p(X,Y;Q), E₃=E∞; do not assume d₂=0.

## D. Three-point coefficient algebra and differential reductions

### SUPPORT-TRIPLE-D2-REDUCTION-001 — TWO_D2_MAPS_REMAIN

R_alg=Q[x₁,…,x₆]/(x₁²,…,x₆²), L=x₁+…+x₆.
K=ann(L), Q=R_alg/LR_alg, each rank20. Remaining meridians i=1,…,5 act by 1+x_i. Central monodromy minus identity differs from L by invertible polynomial. Two-term complex D=[R_alg→^L R_alg] and extension 0→K→R_alg→^L R_alg→Q→0 represent κ∈Ext²(Q,K); induced connecting map gives d₂.
π₁(Y)→π₁(X)=Z⁵ surjective from distinct deleted hyperplane meridians; for pulled-back local systems H⁰ restriction iso, H¹ injective; relative H⁰,H¹=0. CW dimensions 5 and 3, relative H^p=0 for p>5.
Only two relative d₂ candidates:
H²(X,Y;Q)→H⁴(X,Y;K)
H³(X,Y;Q)→H⁵(X,Y;K).
Ranks OPEN at this report.

### SUPPORT-TRIPLE-GRADED-DUALITY-001 — DUAL_COEFFICIENTS_BOUND

H_Q(t)=1+5t+9t²+5t³, H_K(t)=5t³+9t⁴+5t⁵+t⁶. H_R=(1+t)^6, Lefschetz operator L has full possible rank in adjacent degrees; injective for d≤2, surjective for d≥3. σ(x_i)=−x_i. Correct invariant perfect pairing B(a,b)=x₁…x₆（参照ファイルは未収録）); (1+x_i)(1−x_i)=1. (LR_alg)^⊥=K. K≃Q^∨ as local systems; K_d≃(Q_{6−d})^∨ as graded vector spaces. κ increases internal filtration by at least1 according to reported lifts; this alone gives no vanishing. Coefficient duality alone does not equate the relative d₂ ranks.
H⁵(X,Y;K)≃H⁵(X;K) because Y CW dim3. Second relative d₂ factors through ker[H³(X;Q)→H³(Y;Q)] then ambient d₂. Boundary-derived source classes map to zero. H⁵(X;K)=K/(Σ_{i=1}^5 x_iK)≃H⁰(X;Q)^∨. First d₂ still has boundary target component.

### SUPPORT-TRIPLE-AMBIENT-KOSZUL-001 — AMBIENT_D2_SURJECTIVE

Koszul cochains on X for actions x₁…x₅. R_alg is tensor of six dual-number algebras. H^p(X;R_alg)=2·C(5,p) in dimension. x_i=dι_i+ι_i d for i≤5; L_*=(x₆)_* on cohomology, rank C(5,p), kernel/coker dimensions C(5,p).
Total complex D on X is Koszul on (x₁,…,x₅,L), basis change replaces L by x₆. Six independent two-term complexes; H^p_total dim C(6,p), homogeneous internal degree 6−p. Differential raises internal and cohomological degrees by 1; preserved difference is internal minus cohomological (earlier wording “sum” corrected). K concentrated internal degree≥3, so map H⁵(X;K)→H⁵_total degree1 vanishes. Therefore ambient d₂^{3,1} is surjective. Analogously ambient d₂^{0,1} injective by grading; when using Q-row at total degree1, account for vertical degree shift. Ambient and relative ranks are different.
a_p=dim H^p(X;K), b_p=dim H^p(X;Q), r_p=rank ambient d₂^{p,1}; a_p=b_{5−p}, a_p+b_{p−1}−r_{p−2}−r_{p−1}=C(6,p).

### SUPPORT-TRIPLE-RELATIVE-D2-DEFECT-001 — RELATIVE_D2_DEFECT_REDUCED

A=H³(X;Q), B=H³(Y;Q), C_target=H⁵(X;K), f=A→B restriction, g=A→C_target ambient d₂ surjective. Relative image g(ker f). Exact defect formula:
C_target/g(ker f)≃A/(ker f+ker g)≃im f/f(ker g).
δ=dim quotient=dim(im f^∨∩im g^∨)⊂A^∨. rank(relative second d₂)=dim C_target−δ.
A^∨≃H²(X;K), C_target^∨≃H⁰(X;Q) by torus Poincaré duality and coefficient duality.
No need to generate entire kernel of f. δ OPEN.

## E. Sequential closure plan supplied to Codex

CLOSE-001 / S6-TRIPLE-D2-TARGET-DIMENSION-001: Determine dim H⁵(X;K)=dim H⁰(X;Q)=dim Soc(Q), with x₆=−Σ_{i≤5}x_i in Q. Q₃ (dim5) lies in socle. Prediction Soc(Q)=Q₃; low-degree socle not assumed. Prove μ_d:Q_d→Q_{d+1}^{⊕5}, v↦(x₁v,…,x₅v) injective for d=0,1,2, or prove correct nullity if prediction fails. Candidate matrix sizes 25×1,45×5,25×9 only if theory insufficient. Exact rational certificate and independent checker, readback SHA256, no floating rank as proof. No blanket Lean status; no full 64-dimensional Koszul matrix. Stop after this single obligation.

Then in order, subject to source audit and dependencies: δ; relative second d₂ exact rank; first relative d₂ rank; triple relative cohomology; triple generization; finite-boundary integration; infinity; global hypercohomology; nonzero W pairing. No automatic claim of downstream closure. Latest accepted local Codex output not available in this chat; this is a record of the requested plan, not current live completion.

## F. Separate DICKSON THEORY direction and Half-Spin consultation

The user proposed fixed-object theory creation without requiring Hodge conjecture as immediate target. Proposed independent DICKSON THEORY lane: fixed S₀, correspondence algebras, covers/quotients, Chow motives, higher-product cycle algebras, intrinsic invariants and obstruction theorems. Preserve S6 research and Hodge-S2. Fixed Y: H²=F(X,V⁷+V⁻⁷), dihedral r,s, e=(1+s)/2, A_k=2er^ke; group algebra identity A_i A_j=A_{i+j}+A_{i−j}, A₂=A₁²−2e, A₃=A₁³−3A₁. Baseline known group algebra/dihedral RM, not novelty. Realization and extra relations in Chow correspondence algebra distinct from cohomology; kernels, motives, higher-product structure remain research topics. Source gate, theory-first, one theorem at a time, independent hostile audit, attribution, novelty independent of proof, reopen CLOSED if dependency retracted. No claim this new lane has been implemented.

Half-Spin-specific Γ remains OPEN; user requested one-time S6→Half-Spin cross-lane consultation for concrete reusable identities. The consultation has its own dated record linked above, with three candidates and the original square-class construction condition. Do not conflate an alternative nonzero map to a twisted quotient with an actual algebraic map to half-spin mixed equalizer.

## G. Provenance, limits, and compute status

The SUPPORT-... reports and local original-source readback claims were provided by the user from the external research thread; this chat checked formulas, linear coordinates, dimension/degree arguments, representation theory, exact sequences and proposed sequential prompts. No raw local files, independent Lean runs, CAS or new heavy ranks in these exchanges. Historical local certificate claims are not promoted to independently verified canonical statuses here.
Latest complete 原本保管先 S-rank registry and supersession/retraction ledger unavailable for this consolidation. Existing private and public research records retained. No exact certificate migration, public release, or source-history overwrite. Status COMPUTE_DEFERRED for historical stages, S6 research OPEN, Half-Spin Γ OPEN, Hodge-S2 not updated. This archive is a research navigation/continuity record, not mathematical proof of the Hodge conjecture.
