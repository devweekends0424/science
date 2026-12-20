# ALT-AG-001: fixed Dickson half-spin initial audit

Status: OPEN. This is a partial source and necessary-condition audit, not a complete proof of applicability or obstruction. No Lean, CAS, rank computation, or curve search was run. The support-complex lane and Hodge-S2 were not modified. This note is local and does not mutate a Goal or claim registry. Full-scope lane/claim card and ownership: UNKNOWN.

## Fixed object and evidence

The user's present primary specification defines S₀ by y²=x³+x+1+(x+2)D₇(t), with D₇(z+z⁻¹)=z⁷+z⁻⁷, and asks about its smooth projective complex K3 model. E=Q(ζ₇+ζ₇⁻¹), dim_Q T=18, dim_E T=6 are stipulated inputs, not newly proved here. The later local reconciliation `2026-12-10-s6-endhs-current-branch-status-reconciliation.md` binds the equation to the user's S₀, correcting the earlier incomplete source-history state. It treats End_Hdg(T)=E as conditional on specified p=5 and lattice inputs. In particular an E-action and an E-dimension do not alone establish that E is the *full* Hodge endomorphism field required by #112 I.4.

Source gate incomplete: exact S-rank registry and separate research run COMPUTE SAFETY PROTOCOL have not been located in the searched S6 reports; `2026-12-09-s6-close-001-second-d2-target-dimension.md` records the same limited absence. Search failure does not establish nonexistence. No claim of exhaustive review of certificates or supersession is made.

## Primary preprint #112, Theorem I.4

[非公開の参照先は省略] v1, unrefereed. Precise hypotheses are: complex projective K3 S, totally real *full* E=End_Hdg(T), m=5 or 6; imaginary quadratic K and F=EK; curve cohomology summands U,U' cut out by algebraic idempotents with algebraic F-actions, each F-rank 4, and adjoint f↦bar f for cup-product polarizations; nonzero algebraic Hodge correspondence i:T→U⊗_F overline(U') with E-stable image; polarizable F-line χ of weight 0 and F-linear Hodge isomorphism γ:overline(U')→U⊗_F χ, not required algebraic. Its additional h²⁰ condition (d) applies only for m=5. The stated conclusion is that every class in ∧⁶_E T is algebraic for m=6. This is a preprint claim whose full proof and cited dependencies have not been independently certified.

The proof claims that H=i(T)⊕θi(T) is the F-extension of T, that representation theory places H in B=(1⊗γ)⁻¹(∧²_F U⊗χ), and equality follows in rank six. The polarization supplies an algebraic Casimir; the interleaved alternation of its third power is claimed to be −2880 times the exterior generator in the paper's conventions. γ need not itself be algebraic: treating it as an algebraic cycle would be an unjustified strengthening. The passage back to T uses algebraic F-action, descent, and algebraic inverse/splitting; the exact projector/inverse construction and the interleaving coefficient remain to be independently checked. Simplicity of T makes a nonzero Hodge map injective, but does not itself prove an algebraic inverse. The original proof relies on additional prior results, including algebraicity statements for Hodge classes on the K3 square; those must be checked at their precise hypotheses before adoption.

## Quadratic, spin, Hodge and twist checks

Let q_E be the E-valued symmetric polarization with trace the rational K3 form. Its determinant square class and local Clifford invariants for this fixed T are UNKNOWN; dim_E T=6 does not determine them. Over a splitting field L, ∧² L⁴ has the wedge pairing valued in det L⁴ and Spin(6) has four-dimensional half-spin representations. This does not produce a rank-four F-object over the specific F, much less a curve or algebraic correspondence. For a literal untwisted scalar-valued ∧² model over F with a chosen determinant trivialization, the exterior pairing is hyperbolic of rank six (three hyperbolic planes), with signed discriminant 1 and split even Clifford components; applying that test requires first proving this is the correct form, scalar and determinant-line identification. Do not assume those extra requirements for all versions of I.4: γ and χ allow a determinant-valued and twisted pairing.

At the distinguished real E-place, K3 type has Hodge numbers (1,4,1), while the other two real components are type (1,1)^6. A compatible rank-four F-piece with distinguished embedding H¹ type (2,2) has ∧² Hodge numbers (1,4,1); a pure (4,0) embedding gives type (2,0)^6 before twisting. A weight-zero χ of embedding type (−1,1) changes that pure component to (1,1)^6, with conjugate type forced at the conjugate embedding. These are necessary Hodge-type bookkeeping examples, not a construction of χ or a proof of all admissible signatures. Twisting by (1) lowers both Hodge indices by one: #112 II.8 embeds its particular twisted wedge into H⁴(Y)(1), of weight two, using additional curve factors and algebraic projectors. A Tate twist cannot simply be omitted or identified with an arbitrary weight-zero χ.

#112 II.2 asserts a hermitian discriminant norm test for its specifically constructed cyclic-cover data; its converse requires End_{F-Hdg}(B)=F. Its abstract's unqualified iff is explicitly corrected in the page's later discussion. Its examples have real quadratic E and Q-rank 12, not this cubic E and Q-rank 18. No norm calculation or descent is transferred to S₀.

## Candidate fibration and bounded no-go

Algebraically, x³+x+1=(x+2)(x²−2x+5)−9, so the displayed factorization is exact on x≠−2. Over C(x), the original equation is a hyperelliptic double cover in t of degree seven with nonzero leading coefficient; its discriminant is not identically zero because D₇(t)+c is squarefree for generic c, and c=(x³+x+1)/(x+2) is nonconstant. The generic smooth projective fiber therefore has genus 3 by Riemann–Hurwitz. Resolving the total space and extending the fibration are separate geometric tasks. A single genus-3 fiber has dim_Q H¹=6; a rank-four F-module has Q-dimension 4·[F:Q]=24 and would require an abelian factor of dimension 12. Thus this single Jacobian, or any quotient/Prym of it, cannot by itself supply U in I.4. This dimension obstruction does not exclude products of fibers, larger covers, or other curves.

The existing `2026-12-09-s6-dickson-monodromy-absolute-simplicity-audit.md` concerns the named Dickson genus-3 family under explicit correspondence/monodromy identifications and rules out geometric Hom to an elliptic curve in its generic-family scope. To use it here one must first give the exact base change and identify its family, and respect its generic rather than all-special-fiber quantifier. The candidate route does not require such a Hom; no contradiction is established. No blanket Hom-vanishing claim is inferred.

## Other requested sources

#65 [非公開の参照先は省略] studies specified curve-product Dickson families, with F-rank-two pieces; its explicit models and determinant carriers must be matched by an actual map and compatible transcendental spaces. #111 [非公開の参照先は省略] unrefereed, claims transfer for E-rank 4 with listed quadratic invariants; those hypotheses do not match stipulated E-rank 6. In #111 the name S6 is a particular genus-one-target label, not an identification with this workspace's S6. No birational map or fixed-object Hodge isometry has been supplied. Neither source's result is imported to S₀. No withdrawn OpenAI theorem is used.

## Smallest interfaces and next work

1. Locate the exact named source-gate records and current ownership; check full theorem I.4 proof, corrections, and cited inputs, including algebraic splitting and descent.
2. Recover or derive the actual E-valued form q_E, discriminant, and even Clifford components of the fixed T with provenance; determine for which F=E K the needed half-spin module and polarization/twist exist. The stipulated ranks alone cannot decide this.
3. If a specific polarized Hodge realization is constructed and matched to this fixed T, the missing decisive geometric input is an algebraic cycle inducing the nonzero map i in I.4(b), with the F-actions, curve projectors and E-image verified. Before those objects exist it is premature to call this the unique remaining gap.

## Review and provenance

internal workspace local-only wrapper attempt consumed once: plan `internal workspace-plan-bc6326777c8f6ae250a0774f261658da`; execution `internal workspace-b938a23b8ba8497caf5f234438fceff1`; `FAILED_UNCONFIRMED`, `MODEL_CONTEXT_WINDOW_UNKNOWN`, no model opinion, no cloud calls. No retry. This note records paper-level reasoning; no MerLean grade is claimed and its research workflow has not been completed. Local source and theorem claims remain subject to full independent review.
