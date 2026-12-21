# S6-MAIN / R5 — divisor-decorated Hilbert-six correspondence screen

Date: 2026-12-20 UTC\
Scope: fixed Dickson `S₀⁶`; paper-only construction screen. No model,
external service, Lean, CAS, coefficient scan, or computation was used.

## Statement and nearest result

The nearest local result is
`2026-12-13-s6-r5-hilbert-correspondence-family-alternation-lemma.md`,
which treats six correspondences from `S₀×S₀^[3]` under its stated
`End_Hdg(T)=E` and Fujiki hypotheses; the identical universal-kernel source
was already screened in
`2026-12-13-s6-r5-hilbert-scheme-universal-cycle-screen.md`.
The present test changes the carrier to `M=S₀^[6]` (complex dimension 12)
and gives each factor a possibly different algebraic divisor decoration.
This is a candidate-specific screen, not a positive construction.

Fix the universal ideal correspondence
`Θ=ch₂(I) ∈ CH²(S₀×M)_Q`, and let `q₁,…,q₆∈NS(M)_Q`. On
`S₀⁶×M`, pull `Θ` back from the six surface/Hilbert pairs and `q_j` from
`M`; define

```text
Γ(q₁,…,q₆) = p_*( Θ₁ q₁ · Θ₂ q₂ · … · Θ₆ q₆ ) ∈ CH⁶(S₀⁶)_Q,
```

where `p:S₀⁶×M→S₀⁶`. The codimension is `6·(2+1)−12=6`, so this is an
actual cycle on the fixed product. The question tested was whether its full
alternating component can be nonzero.

## Break — exact obstruction for this family

Pair the cycle class with `x₁⊗…⊗x₆`, where `x_j∈T(S₀)` is transcendental.
The universal correspondence induces the standard inclusion
`T(S₀)→H²(M)`; write its image also as `x_j`. The resulting scalar is

```text
F(x₁,…,x₆) = ∫_M ∏_{j=1}⁶ (x_j·q_j).
```

For a manifold of `K3^[6]` type, the polarized Fujiki relation expresses
this degree-24 integral as a constant times a sum over pairings of the twelve
degree-two entries, with each summand a product of Beauville–Bogomolov pairings.
Each `q_j` is algebraic, hence orthogonal to `T(S₀)` under that form. Every
pairing term with an `x_i` paired to any `q_j` is therefore zero. In every
remaining term, the six `x` entries are paired among themselves. Such a term
is invariant under swapping the two `x` labels in any one of these pairs;
its full alternation in `x₁,…,x₆` is zero. Thus

```text
Alt₆ F = 0,
P_sign cl(Γ(q₁,…,q₆)) = 0.
```

This uses only the standard Fujiki formula and the orthogonality of the
transcendental lattice to algebraic divisor classes. Identifying `P_sign`
with the pinned `P_W` remains subject to the existing fixed-model hypothesis;
the displayed cycle is already zero under the sign projector regardless.

## Splice — one changed input, and its limit

The Break condition says that merely labelling the six factors with different
divisor classes cannot evade the contraction obstruction. The single
mathematical input changed for a retry is the Hilbert-side insertion: replace
the six divisor decorations by one algebraic class
`α∈CH⁶(M)_Q` and consider

```text
Γ_α = p_*( α · Θ₁ · … · Θ₆ ) ∈ CH⁶(S₀⁶)_Q.
```

This has the correct codimension, but the retry fails immediately: because
the six `Θ` factors are identical, `Γ_α` is invariant under every permutation
of the six surface factors, for every `α`. Its full alternating projection is
therefore zero. Changing only the insertion cannot repair the symmetry. The
first possible repair would have to change the six correspondences themselves
to an ordered, genuinely distinct algebraic package; existence of such a
package on this carrier is not established here. This splice is a failed
retry, not a candidate.

## Decision

- Explored candidate: divisor-decorated sixfold universal correspondence on
  `S₀^[6]`; actual fixed-target cycle, but its sign component is proved zero.
- Splice retry: common universal correspondence with a codimension-six
  insertion; rejected by factor symmetry for every insertion.
- Nearest prior result and precise difference: the earlier `S₀^[3]`
  factorized-correspondence screen versus this `S₀^[6]` divisor-decorated
  carrier. The obstruction is a Fujiki pairing argument in the larger carrier.
- Scope: only the displayed Hilbert-six correspondence family and the stated
  algebraic insertions; no general vanishing for `CH⁶(S₀⁶)` is claimed.
- Literature-wide novelty: unverified. Local record comparison only.
- `NEW=1` as a candidate-specific exact obstruction / reduction for this
  divisor-decorated `S₀^[6]` family; it is not positive evidence.
- `R5=0/1`; S6-MAIN remains open. The task's secondary review system secondary-review attempt
  was consumed earlier (`FAILED_UNCONFIRMED`) and was not repeated.
- Next useful input: six explicitly defined, genuinely distinct algebraic
  correspondences on `S₀×S₀^[6]`, with a proof that their induced
  six-linear transcendental pairing has nonzero alternation. Merely changing
  a common Hilbert-side insertion cannot meet this condition.
