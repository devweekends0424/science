# Algebraicity of the gamma map for an abstractly realized carrier pair

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `ABSTRACT_GAMMA_AND_WEDGE_PROJECTOR_ALGEBRAIC / EXPLICIT_PAIR_AND_G3_OPEN`  
**Scope:** the abstract Hodge-realized carrier alternative only; no claim for the explicit cyclic-14 test pair or an unspecified fixed carrier pair.

## Statement

Let

```text
V = W+ tensor_F chi
```

be the polarizable rational weight-one `F`-Hodge structure used in the
abstract-carrier construction, and put

```text
V- = overline(V),     V+ = V.
```

The canonical double-conjugation map

```text
gamma: overline(V-) -> V+
```

is a Hodge isomorphism. If `V+` and `V-` are realized as algebraic
projector summands of the first cohomology of smooth projective curves, then
`gamma` is induced by a rational divisor correspondence between those
curves. Consequently, the projector onto the `gamma`-defined exterior-square
summand is algebraic for this abstract pair.

## Proof

By the Riemann construction, every polarizable rational Hodge structure of
weight one is the first cohomology of a polarized complex abelian variety.
Choose abelian varieties `A+`, `A-` with

```text
H^1(A+,Q) ~= V+,
H^1(A-,Q) ~= V-.
```

Choose smooth ample complete-intersection curves `C+ subset A+` and
`C- subset A-` when the dimensions exceed one; if a variety has dimension
one, use it as the curve. The induced homomorphism
`Jac(C±) -> A±` is surjective because an ample curve generates its ambient
abelian variety. By Poincare complete reducibility it splits up to isogeny.
Consequently `H^1(A±,Q)` is an algebraic direct summand of `H^1(C±,Q)`;
write `e±` for the corresponding rational algebraic projectors. This is a
direct-summand assertion, not an isomorphism of the full curve cohomology
with `H^1(A±)`. The `F`-actions on the selected summands and their rational
idempotents are Hodge endomorphisms.

Use the polarizations to identify `H^1(C+,Q)^*` with `H^1(C+,Q)(1)`.
The Hodge morphism `gamma` then determines a rational Hodge class of type
`(1,1)` in the mixed Kunneth component of `H^2(C+ x C-,Q)`, after including
the selected summands by the algebraic splittings. By the Lefschetz `(1,1)`
theorem, this class is the class of a rational divisor `D_gamma` on
`C+ x C-`. Composing its correspondence with `e+` and `e-` realizes `gamma`
on the specified summands.

The tensor operations defining the `gamma`-identified exterior-square
summand are also algebraic correspondences: the `F`-action is algebraic,
the tensor-factor interchange is induced by the graph of the permutation,
and the alternating projector is `(1 - tau)/2`. Composing these with
`D_gamma` and the carrier projectors gives an algebraic projector onto that
summand. This proves algebraicity of the projector for these newly realized
abstract carriers.

## Limits and relation to G3

- This construction uses the freedom to realize a designed Hodge structure
  by a new abelian variety and curve. It does not produce the specified
  branch equations or identify either curve with the explicit tuple
  `(0,1,2,3,4,5)`.
- It constructs neither a cycle in `CH^2(S0 x C+ x C-)_Q` nor a map from
  `T(S0)` to the mixed curve summand. In particular it does not algebraize
  the Kuga–Satake-type map from the fixed K3.
- Therefore the result closes only the auxiliary `gamma`/wedge-projector
  obligation for the abstract realization. Fixed-carrier binding, G3, and G4
  remain open; positive G3/G4 witnesses remain `0/2`.
- The unconditional roadmap baseline remains G0 `1/6`; conditional G2 is
  separate. No reduction fraction is defined without a fixed candidate
  denominator.
- internal workspace remains `FAILED_UNCONFIRMED`; the persistent Goal's single review
  attempt was already consumed and was not repeated.

## Dependencies

- The abstract alternative in `certificates/2026-12-13-cyclic14-twisted-two-carriers.md`.
- Riemann's realization of polarizable rational weight-one Hodge structures.
- The Jacobian map of a generating curve in an abelian variety and Poincare
  complete reducibility up to isogeny.
- The Lefschetz `(1,1)` theorem for divisors on `C+ x C-`.

No computation, Lean/CAS, broad curve search, or other-lane change was made.
No withdrawn OpenAI theorem is used.

