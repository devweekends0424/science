# Bounded candidate audit: branched double base change of the recorded cyclic 7-cover

**Track:** DICKSON-HALF-SPIN / CONSTRUCTION-FIRST-001  
**Status:** one candidate family rejected by its necessary Hodge signature; fixed-surface correspondence remains OPEN.  
**Review:** internal workspace attempt for this persistent Goal was already consumed; no second invocation.  
**Cross-lane import:** `math/hodge/s6/reports/2026-12-10-alt-ag-001-curve-interface-audit.md`, specifically the recorded curve `Ĉ_q`, its equation, cyclic order-seven action, elliptic quotient, and primitive rank/signature calculation. This imports only those data as a candidate input. No S6 conclusion or file is modified or promoted into the Dickson Goal.

## Candidate

Take the recorded connected cyclic degree-seven cover `C₀ → B`, where `B` is the genus-one quotient of

`Ĉ_q: V² = r²⁸ + q r¹⁴ + 1`,

with action `ρ(r,V)=(ζ₇r,V)`. The quotient coordinate is `s=r⁷`; its genus-one model is `V²=s⁴+q s²+1`. The four branch monodromies are `(1,1,6,6)`.

Choose a connected degree-two cover `B′→B` branched at two distinct points away from those four branch points, and form the fiber product `C′=C₀×_B B′`. This is the natural branched double-base-change candidate, with deck involution `τ` induced from `B′/B`.

## Genus and representation dimensions

The cover `C′→B′` is connected: the degree-seven Galois extension and the quadratic extension are linearly disjoint. The two original branch points each split into two points, so `C′→B′` has eight fully ramified branch points. Riemann–Hurwitz gives

`2g(C′)-2 = 7(2g(B′)-2) + 8(7-1) = 14+48=62`,

so `g(B′)=2` and `g(C′)=32`.

The invariant part of `H¹(C′,Q)` under `C₇` is `H¹(B′,Q)` of dimension 4. Thus its primitive `Φ₇` part has Q-dimension `64−4=60`, or F-rank 10 for `F=Q(ζ₇)`. The involution `τ` has invariant cohomology equal to the pullback of `H¹(C₀,Q)`. In the primitive part this invariant summand has F-rank 4, leaving a `τ`-anti-invariant primitive summand of F-rank 6.

## Hodge numbers of the anti-invariant summand

For any nontrivial character `j` of `C₇`, the cyclic-cover eigenspace formula on a genus-two base gives

`h¹⁰(C′)_j = g(B′)-1 + Σ_i ⟨−j e_i/7⟩.`

The eight local monodromies are the four monodromies `(1,1,6,6)` duplicated. The sum is therefore twice the old sum. The old cover has `h¹⁰=2` for every primitive character, as follows directly from its differential basis `r^k dr/V`, `0≤k≤12`. Hence `h¹⁰(C′)_j=1+2·2=5` for every primitive character. The invariant old summand contributes 2, so the `τ`-anti-invariant primitive part has `h¹⁰=3` at each embedding of F; conjugation gives `h⁰¹=3` as well.

Consequently, no F-linear Hodge subfactor of rank four inside this anti-invariant summand can have `h¹⁰=0` or `4` at any embedding: both its holomorphic and antiholomorphic dimensions are bounded above by 3. The fixed cubic real multiplication target requires precisely one of these pure signatures at each compact real place after the allowed weight-zero line twist. A line twist shifts bidegrees but cannot turn a Hodge structure with both `(1,0)` and `(0,1)` parts into a pure `(1,1)` structure. Thus this specific `τ`-anti-invariant rank-four-source route fails the necessary signature gate.

## Scope limits and next obligation

This does **not** rule out rank-four factors mixing the `τ`-invariant and anti-invariant summands of the full rank-ten primitive part; it does not rule out other covers or Pryms. It also does not construct a map from the fixed Dickson surface `S₀` to `C′` or to its Jacobian. Therefore no correspondence `Γ∈CH²(S₀×C₊×C₋)_Q`, no algebraic projector on the candidate factor, and no nonzero half-spin projection has been produced.

**NEXT_MINIMAL_OBLIGATION:** identify a concrete curve/Prym factor with the required compact-place signatures and an independently defined algebraic correspondence from the fixed `S₀` to the product of the two curve factors. The current candidate is closed only in its stated `τ`-anti-invariant isotypic form. The full Goal remains OPEN.

No heavy computation, exhaustive cover search, or Lean run was performed. The genus and signature counts are symbolic consequences of Riemann–Hurwitz, the cited cyclic eigenspace formula as recorded in the imported audit, and the explicit differential basis for `Ĉ_q`.
