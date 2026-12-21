# S6-MAIN / R5 — degree profile forced for a Hilbert-six factorized source

Date: 2026-12-20 UTC\
Scope: a paper-level necessary-condition reduction for factorized cycles
through the fixed carrier `M=S₀^[6]`. No computation, external call, Lean,
or Goal mutation.

## Statement

Let `M=S₀^[6]` (complex dimension 12) and let `K_i∈CH^{c_i}(S₀×M)_Q`
be homogeneous correspondences. Pull each `K_i` back from the `i`th surface
factor to `S₀⁶×M`, and set

```text
Γ = p_*(K₁⋯K₆),     p:S₀⁶×M→S₀⁶.
```

Then `codim Γ=Σc_i−12`. For `Γ` to be a codimension-six cycle one must have
`Σc_i=18`. The induced factor map on the transcendental input is

```text
φ_i:T(S₀)→H^{2c_i−2}(M),
φ_i(x)=(p_M)_*(cl(K_i)·p_S^*x).
```

Assume the fixed-model premise that `T(S₀)` is simple and non-Tate. If
`c_i=0`, the target degree is negative; if `c_i=1`, the target is `H⁰(M)`,
a Tate Hodge structure. In either case the factor map is zero. Thus a nonzero
`T(S₀)^{⊗6}` component requires `c_i≥2` for every `i`. Combining this with
`Σc_i=18` gives the necessary condition

```text
Σᵢ(c_i−2)=6,
```

so at least one factor must have correspondence codimension at least three.
Six codimension-two correspondences cannot produce the required cycle on
`S₀^[6]`: their pushforward has codimension zero.

## Screen of divisor-decorated codimension-three factors

The most direct profile is `c_i=3` for all six factors. If each
`K_i=Θ·q_i`, with `Θ=ch₂(I)` and `q_i∈NS(M)`, the induced maps are
`x↦ι(x)·q_i`. The polarized Fujiki pairing on `M` shows their top product
has zero full alternation: any Beauville pairing joining a transcendental
`ι(x)` to an algebraic `q_i` vanishes; the remaining terms pair the six
`ι(x)` entries among themselves and are symmetric within each pair. This
recovers the candidate-specific exclusion in
`2026-12-20-s6-r5-hilb6-divisor-decorated-obstruction.md`.

The first untwisted higher Chern-character attempt is also explicit:
`K_i=ch₃(I)` for all six factors has `c_i=3`, so its pushforward has the
right codimension. But the six correspondences are identical. The resulting
cycle is fixed by every factor permutation, and its sign projection vanishes
before any intersection calculation. Thus simply replacing `ch₂(I)` by
`ch₃(I)` does not supply the ordered higher-codimension package.

The reduction does **not** rule out arbitrary codimension-three or higher
correspondences. A possible factorized route now needs explicit
`K_i∈CH^{c_i}(S₀×S₀^[6])_Q` with `Σc_i=18`, each inducing a nonzero map on
`T(S₀)`, and a nonzero alternating top intersection of the six resulting
classes on `M`. The existence and nonvanishing of such a package are open;
the typed condition is a reformulation of the remaining interface, not a
construction.

## Relation to the nearest prior result

`2026-12-13-s6-r5-hilbert-correspondence-family-alternation-lemma.md`
handles six codimension-two correspondences on a six-dimensional carrier
`S₀^[3]` (and natural length-three variants), under its stated Hodge and
Fujiki assumptions. Here the carrier is twelve-dimensional, and the
codimension equation forces an excess-degree profile. The result is a
necessary degree reduction plus a screen of the `Θ·NS(M)` subfamily; it is
not a positive witness or a global no-go.

## Status

- Local degree-profile reduction: proved on paper, conditional only on the
  stated fixed-model simplicity premise for the `c_i=1` exclusion.
- Coverage: factorized six-correspondence cycles through `S₀^[6]` only.
- Novelty: new relative to the targeted local S6 records; literature-wide
  novelty unverified.
- Positive fixed-`S₀⁶` witness: none; `R5=0/1`.
- Next concrete obligation: construct one explicit higher-codimension
  correspondence package of total codimension 18 and evaluate its
  alternating `T(S₀)^{⊗6}` intersection exactly.
- The persistent task's secondary review system review attempt remains consumed as
  `FAILED_UNCONFIRMED`; it was not repeated.
