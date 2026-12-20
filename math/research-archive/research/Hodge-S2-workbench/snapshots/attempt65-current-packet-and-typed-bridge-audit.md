# Attempt65 packet and specialization-interface audit

Date: 2026-12-09 10:42:17   
Method: read-only current-file, packet and saved-receipt inspection. No Lean, Lake, test, computation, external write, Goal mutation, or status promotion.

## Live Goal

The current Goal remains `ACTIVE`: identify the fixed `S₀` common-model `F₅` special fiber with the N1–N9 model; inspect Attempt65 Z first, then Y, chart gluing and base change. S⁶ remains outside scope. No Goal or Hodge-S2 state was changed.

## Attempt64 → Attempt65

- Attempt64 runner-status SHA-256: `[原本のハッシュは省略]`; ten commands are recorded, with the first nine dependency commands exit 0 and the theorem command exit 1. `theorem_olean_exists=false`.
- Attempt64 theorem log SHA-256: `[原本のハッシュは省略]`. It records an unsolved goal at source line 88 and `sorryAx` in the printed axioms.
- Attempt65 candidate theorem SHA-256: `[原本のハッシュは省略]`. Its statement is `finiteZChartRingEquiv_baseScalar (r : Base)` with `Base = Polynomial (ZMod 5) = 𝔽₅[T]`; it targets coefficient-map naturality for an existing finite affine-quotient / projective-Z-chart ring equivalence inside that characteristic-five family. It does not itself compare a `ℤ_(5)` quotient with its `𝔽₅` special fiber.

## Current packet and authorization state

Metadata-only `lstat` inventory covered `attempt65`, `attempt65-run1`, `attempt65-run2`, and `attempt65-run3`; all entries were regular files/directories, no symlinks or special files.

- `attempt65` and `attempt65-run1` contain frozen source/setup material but no `command.json`, output, authorization receipt, RUN-CLAIM, execution record, compile log, or theorem OLean.
- `attempt65-run2/command.json` SHA-256: `[原本のハッシュは省略]`.
- `attempt65-run3/command.json` SHA-256: `[原本のハッシュは省略]`.

Both command files describe the same nominal cut and 180-second / 65,536-byte limits but bind distinct outer runtime/driver plans and frozen hashes. Each lists ten nested Lean commands. Neither directory contains `AUTHORIZATION-RECEIPT.json`, `RUN-CLAIM.json`, an execution record, or an `output/` directory. The two command files are not interchangeable approvals. The inspected interaction history contains approvals for other attempt ordinals, which do not transfer to either Attempt65 packet. No same-item exact Attempt65 challenge reply is established here; execution remains unauthorized and unstarted.

## Typed link to the mixed-characteristic chart result

The Attempt87 source is `results/2026-11-08-f730-monic-quadratic-relation/attempt87/source/F730Attempt87LocalRingChartEquations.lean`, SHA-256 `[原本のハッシュは省略]`. It defines `attempt87_R = ℤ_(5)`, a reduction hom `attempt87_reduction : attempt87_R →+* ZMod 5`, and proves polynomial-generator equalities for the S, X and Y strict transforms after applying `MvPolynomial.map attempt87_reduction`.

That is equation-level evidence. The exact next local carrier target, not yet proved or compiled, is for each chart `i ∈ {S,X,Y}`:

```lean
((MvPolynomial (Fin 3) R ⧸ Ideal.span {fᵢᴿ}) ⊗[R] ZMod 5)
  ≃ₐ[ZMod 5]
(MvPolynomial (Fin 3) (ZMod 5) ⧸
  Ideal.span {MvPolynomial.map ρ fᵢᴿ})
```

where `R = ℤ_(5)`, `ρ = attempt87_reduction`, and `fᵢᴿ` is the corresponding strict-transform polynomial. Then the induced `Spec` isomorphism must be compared to the exact S/X/Y quotient-chart map and shown equal to the restriction of the actual global relative-Proj chart. Attempt65's `𝔽₅[T]` scalar square does not fill this tensor-specialization field.

The existing local Follow-up 988 chart `Spec` equivalences and finite/infinity overlap `Proj` equivalence remain on their declared carriers. Equality with restrictions of one global `W/Z` relative Rees/Proj and identification with selected `S₀`/N1–N9 remain separate open obligations owned by their existing lanes; this handoff does not reimplement them.

## Next safe action

Continue read-only API/type checking for the quotient-tensor specialization and induced `Spec` map, keeping it distinct from Attempt65's current `𝔽₅[T]` theorem. Do not execute either Attempt65 packet without a fresh same-item challenge approval for the exact packet and command. Hodge-S2 remains `OPEN`.

## 2026-12-09 continuation — pinned Mathlib quotient/tensor API

Read-only source inspection confirms the typed construction has existing algebraic ingredients, but no accepted assembled chart theorem was found in this check:

- Pinned `Mathlib/RingTheory/TensorProduct/Quotient.lean` SHA-256 `[原本のハッシュは省略]` defines `Algebra.TensorProduct.quotientTensorEquiv`. For an `S`-algebra `A`, it gives `(A ⧸ I) ⊗[R] T ≃ₐ[S] (A ⊗[R] T) ⧸ I.map (algebraMap A (A ⊗[R] T))`; its `apply_tmul` formula sends `a ⊗ₜ t` to `a ⊗ₜ[R] t`. Its declared algebra structure is over `S` (the common scalar base in this API), so this declaration alone does not assert compatibility with the right-factor `T = 𝔽₅` scalar structure.
- Pinned `Mathlib/RingTheory/TensorProduct/MvPolynomial.lean` SHA-256 `[原本のハッシュは省略]` defines `MvPolynomial.algebraTensorAlgEquiv` and the `tmul` formula identifying a polynomial after scalar extension. The tensor orientation must be composed with the commutation equivalence for `A ⊗[R] 𝔽₅`.
- Pinned `Mathlib/RingTheory/Ideal/Maps.lean` SHA-256 `[原本のハッシュは省略]` proves `Ideal.map_span`; it supplies the singleton-generator ideal transport once the generator image under the tensor/polynomial equivalence is established.

Thus the proposed per-chart target remains

```lean
((MvPolynomial (Fin 3) R ⧸ Ideal.span {fR}) ⊗[R] ZMod 5)
  ≃ₐ[ZMod 5]
(MvPolynomial (Fin 3) (ZMod 5) ⧸
  Ideal.span {MvPolynomial.map ρ fR})
```

with `R = ℤ_(5)`, `ρ : R →+* ZMod 5`, and chart-specific strict-transform equation `fR`. The smallest missing algebraic adapter after the ring equivalence/ideal-generator transport is to prove that the composite ring equivalence commutes with the `ZMod 5` algebra maps induced by the right tensor factor. Then the induced `Spec` isomorphism still needs equality with the named S/X/Y quotient-chart map and its actual restriction from the same global relative Proj. This was static API/type inspection only; no Lean build or declaration acceptance was performed.

## Exact comparison target from accepted Follow-up 988 snapshot

Read-only inspection of frozen `accepted-stage2-source.lean` (SHA-256 `[原本のハッシュは省略]`) refines the next equality. It defines `attempt271_v8ToAttempt90ChartIso i` from the V8 Proj standard open to the matching Attempt90 special-fiber Proj standard open, then defines `attempt271_v8GlobalProjChartToFollowup988 i` as that isomorphism composed with `attempt91_specialFiberFollowupChartSchemeIso i` and the S/X/Y-specific `followup*ChartSpecIso`.

Therefore, after constructing the mixed-characteristic chart's special-fiber Spec isomorphism, the immediate interface is a typed equality on the exact Attempt90 chart carrier:

```lean
newAttempt90SpecialFiberChartToFollowupSpec i =
  attempt91_specialFiberFollowupChartSchemeIso i ≪≫ followupChartSpecIso i
```

Equivalently, on the V8 chart, compare its composite with `attempt271_v8GlobalProjChartToFollowup988 i` after precomposing by `attempt271_v8ToAttempt90ChartIso i`. This is stronger and more precise than matching endpoints: it compares the actual chart morphism. The accepted frozen snapshot establishes the right-hand route for its V8/Attempt90 carriers; it does not identify the new tensor-specialized Attempt87 chart with that carrier, and it does not establish the selected-`S₀` global model.

Notation clarification: `newAttempt90SpecialFiberChartToFollowupSpec` and the indexed placeholder `followupChartSpecIso i` in the display above are schematic names, not declarations found in the source. The actual right-hand declarations are `attempt91_specialFiberFollowupChartSchemeIso i` and the case-specific `followupSChartSpecIso`, `followupXChartSpecIso`, or `followupYChartSpecIso`, exactly as selected in `attempt271_v8GlobalProjChartToFollowup988`.

## Per-chart equation adapters already available

The saved Attempt87 reduction equalities and accepted frozen Follow-up 988 equations give a chart-specific adapter after the mixed-characteristic quotient-tensor equivalence is built:

- S: Attempt87 reduces to `sChartEquation`. The existing `sChartRingEquiv` is induced by `renameEquiv F5 sCoordinateSwap`; its `sChartRingEquiv_mk` states the representative formula. The variable swap must be applied explicitly when comparing quotient maps.
- X: Attempt87 reduces to `CandidateP7XChartModelBridge.xChartStrictTransform`; the accepted Follow-up 988 snapshot proves `xChartEquation_is_followup`, transports the principal ideal with `xChartIdeal_eq_followup`, and defines `xChartRingEquiv` / `attempt240XChartToFollowup`.
- Y: Attempt87 reduces to `CandidateP7YChartModelBridge.yChartStrictTransform`; the accepted snapshot proves `yChartEquation_is_followup`, transports its principal ideal with `yChartIdeal_eq_followup`, and defines `yChartRingEquiv` / `attempt240YChartToFollowup`.

These equations and quotient equivalences address the displayed chart presentations only. They do not prove that tensoring the localized integral Rees algebra commutes with the Rees construction, identify the Attempt87 tensor-specialized quotient with Attempt90's exact `strictTransformChartCommRing i`, or prove the induced scheme-map equality. The next local proof should factor through these existing chart adapters rather than rederive their equations.

## Erratum: accepted local Attempt89/90/96/271 chain

The preceding paragraph overstates the remaining local gap and is superseded by this correction. Read-only inspection of the current saved sources and receipts establishes that a local mixed-characteristic special-fiber Rees/Proj chain already exists:

- Attempt89 source SHA-256 `[原本のハッシュは省略]` imports Attempt87. It proves `attempt89_ambientToYPolynomial attempt87_G = attempt89_relation`, identifies the displayed quotient with the monic presentation over `R = Z_(5)`, constructs the special-fiber surface-ring equivalence, and transports the center and every power. Saved exit is `0`; its report SHA is `[原本のハッシュは省略]` and OLean SHA is `[原本のハッシュは省略]`.
- Attempt90 source SHA-256 `[原本のハッシュは省略]` proves the degreewise center-power tensor equivalences, graded Rees-ring equivalence, relative-Proj isomorphism and coordinate basic-open correspondence. Saved exit is `0`; report SHA `[原本のハッシュは省略]`, OLean SHA `[原本のハッシュは省略]`.
- Attempt96 source SHA-256 `[原本のハッシュは省略]` proves each Attempt90 coordinate standard open is isomorphic to `Spec (strictTransformChartCommRing i)`. Saved exit is `0`; report SHA `[原本のハッシュは省略]`, OLean SHA `[原本のハッシュは省略]`.
- The frozen Follow-up 988 stage-2 source (SHA `[原本のハッシュは省略]`) further records the V8 standard opens mapped through Attempt90 and Attempt91 into the S/X/Y Follow-up 988 chart Specs.

Accordingly, do not add a duplicate generic lemma asserting only local tensor/Rees base change or local Proj-to-strict-transform chart isomorphisms. Those local results are already recorded as accepted in their saved reports. The remaining boundary is their integration with the exact N1–N9 finite-family producer and point maps (including the separate Attempt65 `F₅[T]` coefficient-square cut), the finite/infinity transition as restrictions of the same global scheme, and the selected characteristic-zero `S₀`/good-reduction/global `W,Z` binding. Saved receipts were inspected, not independently rebuilt in this turn.

## Finite-family producer: exact point type and infinity-term separation

Read-only cross-check of the current N1–N9 count sources confirms the next interface is point-valued, not another character-sum identity. Attempt10's finite type is `Σ t : K, Σ x : K, {y // y^2 = thR4S2_curveRhs (thR4S2_dicksonD7 t) x}`; its pointed variant is `Σ t : K, Option (Σ x : K, {y // ...})`. The source explicitly describes `Option.none` as a combinatorial added point and does not identify it with a scheme fiber.

The exact fixed-parameter source type from the existing Proj design note is schematically

```lean
{ f : Spec K ⟶ Proj Q_R //
    f ≫ π = Spec.map (CommRingCat.ofHom (ev_t₀ : F₅[T] →+* K)) }
```

where `Q_R` is the actual homogeneous-equation quotient for the relative Weierstrass model and `π` its structure map. The required pointwise equivalence is with `Option (Σ x : K, {y : K // y^2 = thR4S2_curveRhs (thR4S2_dicksonD7 t₀) x})`; summing it over `t₀ : K` yields Attempt10's pointed total. The 2026-11-20 Proj-map design memo (SHA `[原本のハッシュは省略]`) gives the coordinate proof obligations: normalize nonzero `Z` to `(x,y,1)`; when `Z=0`, use the homogeneous equation and projective nonzero condition to obtain the unique `[0:1:0]`; then prove both scheme-map inverse laws on the exact chart rings.

The coefficient formulas are visibly compatible on source: `F5tFiniteModel.p7` is the reduction of `thR4S2_dicksonD7`, and its Weierstrass coefficients are `A=p7+1`, `B=2*p7+1`, matching Attempt10's RHS after evaluation at `t₀`. The separate Attempt65 theorem would certify the finite affine-to-`D₊(Z_h)` chart equivalence's naturality for coefficients in `F₅[T]`, but remains only a candidate source with no accepted execution. A fixed-`t₀` point equivalence and its compatibility with the evaluation map remain unproved.

Keep the two added point contributions separate: Attempt10's `Option.none` contributes one projective point for each finite parameter, giving `q²+q+S`; the resolved base-infinity fiber contributes `2q+1` once, as a separate geometric term. The latter is not supplied by the per-fiber `Option` constructor. The exact Attempt3 `infinityPoints x` producer remains open, as recorded in `coordination/handoffs/2026-11-28-infinity-attempt3-producer-type-crosswalk.md`.
