# S6-MAIN / R5 — RM-twisted universal `ch₃` candidate on `S₀^[6]`

Date: 2026-12-20 UTC\
Status: concrete exploratory candidate only; no nonvanishing claim.

## Candidate

Put `M=S₀^[6]` and let `I` be its universal ideal on `S₀×M`. Let
`R∈CH²(S₀×S₀)_Q` be the recorded algebraic correspondence inducing the
real-multiplication action on `T(S₀)` (its exact binding to the fixed model
and the algebra `E` remains a dependency). Define

```text
K = ch₃(I) ∈ CH³(S₀×M)_Q,
K_j = R^{j-1} ∘ K ∈ CH³(S₀×M)_Q,   j=1,…,6,
Γ_R = p_*(K₁⋯K₆) ∈ CH⁶(S₀⁶)_Q,
```

where composition is the usual Chow-correspondence composition and each
`K_j` is pulled back from the `j`th surface factor. The codimension is
`6·3−dim(M)=18−12=6`; hence this defines an actual rational cycle on the
fixed product, once the correspondence `R` is bound to this exact `S₀`.
Unlike six identical `ch₃(I)` factors, this ordered package is not forced to
be fixed by an odd factor permutation. It is not a product of six
surface-to-surface pair cycles, so the existing `C_pair` exclusion does not
by itself decide it.

## Exact reduction of the nonvanishing test

The correspondence `K` induces

```text
ψ:T(S₀)→H⁴(M),  ψ(x)=(p_M)_*(cl(K)·p_S^*x).
```

If `a_j` is the action of `R^{j-1}` on `T(S₀)`, then, under the
correspondence-composition convention above, the candidate's scalar on
`x₁⊗…⊗x₆` is

```text
∫_M ψ(a₁x₁)·ψ(a₂x₂)·…·ψ(a₆x₆).
```

Thus the first substantive test is whether `ψ` is nonzero and whether the
sixfold cup form on its image has a nonzero alternating part after the six
RM operators are inserted. Codimension counting alone proves neither.

## Break conditions

1. If the relevant `T(S₀)⊗H⁴(M)` Künneth component of `ch₃(I)` is zero, then
   every `K_j` kills `T(S₀)` and this candidate has zero target component.
2. If `ψ(T)` lies in a single copy of `T(S₀)` obtained as
   `ι(T)·d` for an algebraic divisor `d∈NS(M)`, its top intersections reduce
   to Beauville pair contractions. With the recorded totally-real,
   self-adjoint RM action, each pair form is symmetric, so full alternation
   vanishes by the same pairing argument as the `S₀^[3]` correspondence
   lemma. This condition must be proved for `ψ`; it is not assumed here.
3. Even a nonzero alternating functional on `H⁴(M)^6` only establishes the
   sign component. Identifying it with the pinned `P_W` still requires the
   fixed-target projector binding.

## Nearest result and delta

The nearest local results are the six-identical-universal-correspondence
screen and the conditional pair-contraction lemma for six codimension-two
correspondences through `S₀^[3]`. This proposal changes both the carrier to
`S₀^[6]` and the factor correspondence degree to three, and uses the recorded
algebraic RM action to label the six slots. It therefore meets the necessary
degree profile `Σ c_i=18`, `c_i=3`, from
`2026-12-20-s6-r5-hilb6-correspondence-degree-reduction.md`. Whether this is
mathematically new beyond the local ledger or literature is unverified.

## Decision

- Proposal: explicit fixed-product cycle formula `Γ_R` above.
- Evidence now: codimension and cycle type check; no `W` evaluation.
- First falsifiable obligation: compute/prove the exact Hodge component
  `ψ|_{T(S₀)}` of `ch₃(I)` and determine whether it lies in
  `ι(T)·NS(M)`.
- If it lies there (or is zero), reject this candidate by the recorded
  self-adjoint pair-contraction obstruction. If it has a primitive component,
  the next test is the one alternating sixfold cup integral displayed above.
- Positive fixed-`S₀⁶` witness: not established; `R5=0/1`.
- secondary review system review for this persistent task was already consumed as
  `FAILED_UNCONFIRMED`; it was not repeated.
