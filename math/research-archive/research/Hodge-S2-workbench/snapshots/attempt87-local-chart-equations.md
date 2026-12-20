# Attempt 87: localized coefficient chart equations

Date: 2026-11-09   
Workspace: Science Hodge main tree (`[ローカルパス省略]`)  
Track: fixed Hodge-S2, mixed-characteristic Rees special-fiber bridge  
Ownership of this exact obligation in a shared index: UNKNOWN.

## Lean result

Lean 4.35.0 compiled `F730Attempt87LocalRingChartEquations.lean` with exit 0. The source defines the displayed equation over `attempt86_ZLocalized5`, proves its coefficient map to the existing `PadicInt 5` equation, and verifies the three blow-up chart pullback factorizations as exceptional-coordinate squares times their strict-transform equations. It also proves that each localized strict-transform equation maps to the existing Attempt 85 Padic equation and reduces directly via the localization residue map to the existing `F_5` candidate chart equation.

The ten declarations listed in the source's `#print axioms` audit show `[propext, Classical.choice, Quot.sound]`; no `sorryAx` appears. Imports bind to Attempt 86, Attempt 85, Attempt 82 and the existing X/Y candidate chart bridges. The compile script also includes the established Hodge Lean artifact paths.

## Boundary

These are equation-level and coefficient-map identities. They do not prove injectivity of `J^n ⊗ k → A ⊗ k` over `Z_(5)`, construct the Rees algebra/Proj over `Z_(5)`, prove saturation over the localized coefficient ring, or identify the global Follow-up 947/988 `W,Z` model and its gluing. Existing Attempt 82 Rees/Proj results are over `PadicInt 5`; Attempt 87 does not promote them to the stated localization model. No canonical research status changed.
