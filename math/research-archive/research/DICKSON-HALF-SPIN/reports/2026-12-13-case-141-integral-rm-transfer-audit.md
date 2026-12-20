# DICKSON-HALF-SPIN / external reference #141 integral RM transfer audit

Status: useful conditional transfer result. It concerns algebraicity of the internal real-multiplication action and lower powers of the K3. It does not construct the requested external half-spin correspondence or the determinant class on the sixth power.

## Source claims checked

The original external reference #141 text identifies
`F = Q(zeta_7 + zeta_7^{-1})`, `O_F = Z[theta]`, and states:

- Theorem B applies to a projective K3 with `F` in its Hodge endomorphism field and Picard number 13, 10, 7, or 4, subject to the listed local embedding condition for Picard numbers 10, 7, and 4.
- Corollary 4.5 removes that local-condition check when `rho=4`, provided there is an integral `O_F`-action with discriminant a power of 7.
- If additionally the full endomorphism field equals `F`, the cited Varesco/Saller consequences give the Hodge conjecture for powers `X^n` with `n < m = dim_F T(X)` and the stated Hilbert-scheme products.
- The paper explicitly leaves determinant classes, hence `Y^6` for its source family, open; it does not construct the required half-spin cycle.

The same paper states that its very-general source family has an integral self-adjoint correspondence `Z_1`, that `Z_1` acts on the integral transcendental lattice with minimal polynomial of `theta`, and that this gives a free `O_F`-module structure. It also computes `|disc T|=7` for that very-general source family. The paper explicitly says it does not determine whether this four-dimensional period locus equals the three-dimensional van Geemen--Schutt RM period locus.

## Fixed-target transfer

The local fixed-model binding report records the equation

`y^2 = x^3 + D_7(t)x + (1 + 2D_7(t))`

as the `n=7, a=1` Dickson-family member and records the algebraic graph-sum correspondence `Gamma_1 + Gamma_{-1}` inducing the cubic RM action on its transcendental cohomology. This supports an algebraic rational `F`-action for the fixed equation-defined model under that report's smooth-projective model identification.

It does **not**, by itself, discharge every hypothesis of external reference #141, Corollary 4.5 for the frozen fixed target. In particular, the current local fixed-model record does not bind the target's integral transcendental lattice discriminant to a 7-power or give the integral `O_F`-module/action statement for this exact special fiber. The fixed frozen rank `rank_Q T=18` supplies `rho=4`, but not the discriminant. Therefore the conclusion of Corollary 4.5 for fixed `S0` remains conditional until those integral-lattice data are established for this fiber.

Even if that condition is filled, the resulting theorem concerns the internal `F`-action and powers `n<6` (assuming `End_HS(T)=F`). It does not give an algebraic class in `H^4(S0 x A_+ x A_-, Q)` representing the half-spin equalizer, nor a nonzero projection to `W`.

## Status and next minimal obligation

- #141 source theorem and hypotheses: `SOURCE_CHECKED`.
- Fixed Dickson equation to vGS degree-seven family: `BOUND` by the local model-binding report.
- Fixed rational algebraic cubic RM action: `SUPPORTED` by that report.
- Fixed integral `O_F`-action and 7-power `disc(T_Z)`: `OPEN` at the exact frozen fiber.
- Corollary 4.5 transferred to fixed `S0`: `CONDITIONAL` on the preceding integral-lattice facts.
- Half-spin external algebraic correspondence and `W`-nonvanishing: `OPEN`; #141 does not discharge them.

Next minimal obligation for this literature route: bind the integral graph correspondence, its action on the exact primitive integral `T(S0)_Z`, and the discriminant of that lattice. This is separate from the still-missing G3 external half-spin cycle.

## Sources

- external reference #141, *Algebraic real multiplication by Q(zeta_7+zeta_7^{-1}) on K3 surfaces of Picard number 13, 10, 7 and 4*, version 1, 19 Nov 2026: [非公開の参照先は省略]
- van Geemen--Schuett fixed-model binding report: `research/DICKSON-HALF-SPIN/reports/2026-12-12-dickson-half-spin-vgs-fixed-model-binding.md`
- Primary family source: van Geemen and Schuett, *On families of K3 surfaces with real multiplication*, Forum of Mathematics, Sigma 13 (2025), e2, https://arxiv.org/abs/2310.05196

No withdrawn OpenAI theorem is used. No calculation, Lean run, Goal mutation, or edits to S6 research, Hodge-S2, support-complex, or a separate project were made. The persistent Goal's internal workspace review attempt was already consumed as `FAILED_UNCONFIRMED`; it was not retried.
