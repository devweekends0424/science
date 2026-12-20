# Poincare-pullback candidate obstruction from carrier dimensions

**Track:** DICKSON-HALF-SPIN / CONSTRUCTION-FIRST-001  
**Gate:** G3 candidate-specific obstruction only; the main Goal remains OPEN.  
**Prior lane:** This refines the conditional Poincare-class candidate in `2026-12-12-dickson-half-spin-poincare-cycle-candidate.md`.  
**internal workspace:** The single local-review allowance for this persistent Goal was consumed earlier (`FAILED_UNCONFIRMED`); no retry was made.

## Candidate being tested

The prior Lane A template assumes a morphism

`φ=(φ₊,φ₋): P̄ → B∨=A₊∨×A₋∨`,

where `P̄` is a smooth projective compactification of the relative Prym and `B=A₊×A₋`. Pulling back the normalized Poincare bundle `P` gives `M=(φ×id_B)^*P`; the proposed class is

`Λ_(φ,h)=(1/2) p_P̄^*(h²)·c₁(M)² ∈ CH⁴(P̄×B)_Q`.

The reconstructed relative Prym has base an open subset of `P¹` and fiber dimension three, hence `dim P̄=4`. The conditional half-spin carriers have `dim A₊=dim A₋=12`, since `dim_F W₊=dim_F W₋=4` and `[F:Q]=6`.

## Conditional simplicity input

Assume the fixed-target half-spin package required by #112 I.4: `End_HS(T)=E`, Zarhin's Hodge group is `Res_{E/Q} SO(T,φ_E)`, and `U₊,U₋` are the corresponding rank-four half-spin representations over `F=Q(ζ₇)`, viewed as rational weight-one Hodge structures. The standard four-dimensional representation of each split `Spin₆≅SL₄` factor is irreducible. Its six conjugates under the transitive Galois action on the embeddings of `F/Q` form one Galois orbit. Consequently each rational half-spin Hodge structure `U₊` and `U₋` is simple; equivalently, the associated abelian varieties `A₊,A₋` are simple. This conclusion is conditional on the stated fixed-target Hodge-group and half-spin identifications; the stipulated ranks alone do not prove it.

## Obstruction lemma

Let `X` be a connected smooth projective variety of dimension at most four and let `A` be a simple abelian variety of dimension twelve. Every morphism `f:X→A` is constant.

Indeed, after choosing base points, `f` factors through the Albanese morphism `X→Alb(X)` and a homomorphism `Alb(X)→A`, up to translation. The image of the homomorphism is an abelian subvariety of `A`. Simplicity makes it either zero or all of `A`; the latter is impossible because `dim f(X)≤4<12`.

Applying the lemma to both simple dual carriers shows that every `φ:P̄→A₊∨×A₋∨` is constant under the conditional simplicity input. For a constant point `b∨`, the restriction of the normalized Poincare bundle to `{b∨}×B` is topologically trivial. Therefore

`c₁((φ×id_B)^*P)=0 in H²(P̄×B,Q)`,

and the proposed class `Λ_(φ,h)` has zero cohomology class. In particular,

`P_eq Λ_(φ,h)_* I(ω)=0`

for every `ω`; this candidate cannot satisfy the required nonvanishing.

## Scope and route change

This rules out only the displayed Poincare-pullback construction using a morphism from the four-dimensional `P̄` to the simple twelve-dimensional half-spin carriers. It does **not** rule out arbitrary classes in `CH⁴(P̄×B)_Q`, correspondences not arising from a morphism to `B∨`, nonsimple alternative carriers, or the existence of the requested fixed curve-level cycle. It does not prove the simplicity premise from rank data alone.

**LANE A DECISION:** `Poincare-pullback via φ: P̄→B∨` is obstructed conditionally by dimension and simplicity; discard this specific template under those hypotheses.  
**NEXT_MINIMAL_OBLIGATION:** construct a G3 class by a mechanism not induced from a morphism `P̄→B∨` (for example, an explicit incidence/support cycle or a concrete sheaf/moduli class), or first produce an independently verified nonsimple half-spin carrier that changes the dimension argument.  
**G3:** `OPEN` overall. **G4:** `OPEN` overall. **Goal:** `ACTIVE / OPEN`.

## Provenance and verification boundary

- Relative-Prym dimension and compactification input: `2026-12-12-dickson-half-spin-relative-prym-family-construction.md` (reconstructed family; identification with any historical named `P̄` remains UNKNOWN).
- Half-spin carrier dimension and conditional representation package: `2026-12-12-dickson-half-spin-lane-a-construction-checkpoint.md`; primary criterion source is external reference #112 v1, Theorem I.4 and §I.4 (unrefereed preprint): [非公開の参照先は省略]
- Candidate formula: `2026-12-12-dickson-half-spin-poincare-cycle-candidate.md`.

This is a theory-level conditional argument. No Lean, CAS, heavy computation, source-certificate rerun, or Goal mutation was performed. No Hodge-S2, S6 research, support-complex, or a separate project files were changed.
