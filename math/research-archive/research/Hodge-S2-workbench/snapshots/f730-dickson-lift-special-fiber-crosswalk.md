# F730 Dickson lift and special-fiber chart crosswalk

Date: 2026-11-19   
Scope: read-only source/receipt audit of the coefficient-model boundary; no Lean run or source mutation.

## Finding

The apparent mismatch between the fixed integral Dickson polynomial
`D₇(t)=t^7-7t^5+14t^3-7t` and the finite-field counting expression
`P₇(t)=t^7-2t^5+4t^3-2t` disappears after reduction modulo 5:

`-7 ≡ -2 (mod 5)` and `14 ≡ 4 (mod 5)`.

This is more than a hand calculation in the local chart lane. Attempt87 defines
`attempt87_G` over `attempt87_R = ℤ_(5)` using the integral coefficients
`-7,14,-7`, proves its coefficient map to the recorded `PadicInt 5`
Weierstrass equation, proves the three blow-up pullback factorizations, and
proves that the S/X/Y strict-transform equations reduce to the respective
`F₅` candidate chart equations. Follow-up988 Attempts271/273 identify those
finite-field candidate chart Specs with the displayed S/X/Y equation-chart
Specs. Thus the coefficient-polynomial objection is resolved at the
**equation/chart level** for this local chain.

## Evidence checked

- `results/2026-11-08-f730-monic-quadratic-relation/attempt87/source/F730Attempt87LocalRingChartEquations.lean` defines the localized lift and contains the nine listed `#print axioms` declarations for coefficient, factorization, reduction, and Padic-map identities.
- Its saved `logs/compile.exit` is `0`; its report says Lean 4.35.0 and lists standard axioms only. All six entries in its `SHA256SUMS` verified when run from the packet directory.
- `results/2026-11-17-followup988-cross-atlas-equations-attempt1/source/Followup988CrossAtlasEquations.lean` defines the displayed chart equations over `F₅` with coefficients `-7,14,-7` (their residue classes), proves the equation identifications, and maps the named V8/Attempt90 Rees-Proj chart Specs to those displayed equation-chart Specs. Its report limits the conclusion to those local chart carriers.

## Exact boundary

This closes neither the global-family obligation nor the full Goal. Attempt87's
source has no single global scheme `𝓧_R`, no proof that its three local charts
glue to the canonical Follow-up 947/988 `W`, no identified global section `Z`
or center ideal sheaf and powers, and no global relative Rees/Proj comparison.
The two coefficient maps into `PadicInt 5` and `F₅`, together with local chart
equations, do not themselves supply that global gluing or a smooth proper
family with identified geometric and special fibers. The selection and
identification of `S₀`, common `H²_et`, geometric Frobenius, and four cycle
classes are further separate obligations.

## Next typed model-side obligation

The useful next model-side statement is not another polynomial equality. It
must identify one `R=ℤ_(5)`-scheme `𝓧_R` (or the exact global `W` followed by
the required blow-up) whose named affine opens have coordinate rings and
restriction maps equal to the three Attempt87 localized strict-transform
charts; prove their overlap transition maps satisfy the cocycle condition;
identify the center section and its ideal-sheaf powers on those same opens;
then identify its special-fiber charts with the accepted Follow-up988 chart
Specs. The generic fiber still needs an explicit identification with the
selected `S₀` model. Until these typed maps and receipts exist, the global
model-supply requirement remains `OPEN` and Hodge-S2 remains `OPEN`.

## Follow-up: precise local quotient-base-change interface

A bounded name search in the inspected source trees found no consumer of
`attempt87_R`, `attempt87_ChartAmbient`, or the three `attempt87_*StrictTransform`
equations that constructs the corresponding chart quotient after tensoring
with `ZMod 5`. Attempt87's reduction lemmas are polynomial-ring equalities;
they do not alone establish the special fiber of a chart `Spec`.

For each `i ∈ {s,x,y}`, the precise next local statement is a ring equivalence
of the form

```lean
((MvPolynomial (Fin 3) attempt87_R ⧸ Ideal.span {fᵢᴿ}) ⊗[attempt87_R] ZMod 5)
  ≃+*
(MvPolynomial (Fin 3) (ZMod 5) ⧸ Ideal.span {fᵢ⁵})
```

where `fᵢᴿ` is the corresponding Attempt87 strict-transform equation and
`fᵢ⁵` is the exact `followupSChartEquation`, `followupXChartEquation`, or
`followupYChartEquation`. Its proof must compose the quotient-tensor
equivalence, the multivariate-polynomial scalar-extension equivalence, and
the exact generator/ideal identity supplied by Attempt87's reduction lemma.
It should also state where each coordinate class maps, so the induced `Spec`
equivalence can be compared with Attempt271's displayed chart equivalence.

Attempt82 contains a useful construction pattern for tensoring a displayed
surface quotient, identifying the ambient polynomial scalar extension and
transporting its equation ideal. It is over `F730Base = PadicInt 5` for the
global surface equation, however, and has not been identified with the
Attempt87 `Z_(5)` chart quotients. It is therefore a proof-pattern reference,
not a substitute for the three exact chart-carrier statements above. Even
those local statements would leave overlap cocycles, global `W/Z`, and the
generic-fiber `S₀` identification open.

The source names the actual `ℤ_(5) → F₅` coefficient map as
`attempt87_reduction := attempt86_localizedIntToF5`; Attempt86 defines the
source ring as `Localization.AtPrime attempt86_pFive`. By contrast, the
`F730Base` consumed by Attempt82 is `PadicInt 5` (defined in the imported
F730 initial-equation source). The quotient-base-change adapter must therefore
use Attempt87's own reduction algebra map and cannot obtain its carrier
identity by reusing Attempt82's `F730Base` declarations.

The endpoints can be fixed without guessing chart aliases. After the
base-change equivalence, the S chart first lands in
`ChartAmbient ⧸ Ideal.span {sChartEquation}` and then composes with
`sChartRingEquiv : ChartRing ≃+* FollowupSChartRing` (the S coordinates use
the recorded coordinate swap). The X and Y equations reduce to
`CandidateP7XChartModelBridge.xChartStrictTransform` and
`CandidateP7YChartModelBridge.yChartStrictTransform`; their quotient maps
compose with `xChartRingEquiv` and `yChartRingEquiv`, respectively. These
three ring equivalences induce `Spec` isomorphisms and can then be compared
with Attempt271's `attempt271_v8GlobalProjChartToFollowup988` endpoints. The
Attempt87 reduction lemmas prove only the polynomial part of this chain; the
three quotient-tensor equivalences, map-on-coordinate checks, and comparison
with the Proj restrictions remain unconstructed in an accepted source.

## Provenance

This is a Documents-tree peer audit note, not a canonical status update. No
Lean execution, Goal mutation, shared-sink write, or mathematical status
change occurred. The Goal remains `ACTIVE`; Hodge-S2 remains `OPEN`.
