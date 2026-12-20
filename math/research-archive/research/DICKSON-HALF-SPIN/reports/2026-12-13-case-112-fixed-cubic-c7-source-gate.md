# DICKSON-HALF-SPIN / external reference #112 fixed cubic-field source gate

Status: Theorem I.4 gives the intended conditional wedge-square criterion for the fixed target's rank-six-over-E structure, but the paper's explicit half-spin cyclic-cover construction does not include the required cubic real field E=Q(zeta_7+zeta_7^-1). It cannot supply the missing fixed-target algebraic correspondence by itself.

## Frozen target and required field data

The target remains

`S0: y^2=x^3+x+1+(x+2)D7(t)`,

with `rank_Q T=18`, `E=Q(zeta_7+zeta_7^-1)`, and `rank_E T=6`. The proposed curve route requires rank-four pieces over `F=Q(zeta_7)`, the CM quadratic extension of this cubic E, together with a nonzero algebraic map from the fixed `T(S0)` into the specified equalizer. The abstract Hodge isomorphism and the algebraic nature of projectors onto curve factors do not establish that map.

## Exact scope of external reference #112

Theorem I.4 applies abstractly to totally real E and `m=dim_E T` in `{5,6}`. Its hypothesis (b) separately assumes a nonzero algebraic correspondence `T(S)->W tensor_F overline(W')` with E-stable image. The criterion therefore does not construct the central map needed here.

The paper's explicit cyclic-cover construction, Theorem II.1, is narrower: it fixes `n in {5,8,10,12}` with `Q(zeta_n)` quartic, and lists ten half-spin-signature exponent vectors. The resulting real fields are `Q(sqrt(2))`, `Q(sqrt(5))`, and `Q(sqrt(3))`; `n=7` is not among these families. Thus these explicit covers do not furnish rank-four `Q(zeta_7)`-pieces for the fixed cubic-field target.

This is consistent with, but does not replace, the candidate-specific local obstructions already recorded for the natural primitive C7 curve and its paired-branch/double-base-change variants. No general impossibility for other curves or Pryms follows.

## Construction consequence

The G2 transfer remains an internal cohomological correspondence on the reconstructed models. To reach G3, the next object must be new geometric input not supplied by #112's cyclic-cover list: either (i) a concrete rank-four `F=Q(zeta_7)` curve factor with the required real-place signature plus a fixed-target algebraic correspondence into its equalizer, or (ii) a different explicit cycle on `S0 x C x C'` whose equalizer projection is nonzero. The existing Hodge-only half-spin isomorphism is not that cycle.

## Status and provenance

- `G2` reconstructed cohomological internal split: recorded separately; not promoted to a Chow identity.
- `#112` as an abstract criterion for the fixed `(E,m)`: applicable only conditional on its algebraic-map hypothesis.
- `#112` explicit cyclic-cover models as a direct source for fixed `E`: not applicable by field/index mismatch.
- Fixed-target G3 cycle and its nonzero equalizer projection: `OPEN`.
- No theorem from the withdrawn OpenAI paper is used. No S6 research, support-complex, Hodge-S2, or a separate project artifact or Goal was changed.
- internal workspace review remains `FAILED_UNCONFIRMED`; the persistent task's single attempt was consumed earlier and was not repeated.

## Source

external reference #112 v1, Theorem I.4 and Theorems II.1-II.4, inspected at [非公開の参照先は省略] It is an unrefereed preprint; this note records a scope audit and does not treat its conditional criterion as a proof of the fixed-target cycle.
