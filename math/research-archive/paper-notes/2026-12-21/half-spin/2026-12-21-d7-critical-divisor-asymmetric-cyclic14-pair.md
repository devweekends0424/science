# Explicit asymmetric cyclic-14 pair on the fixed D7 critical divisor

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Status:** `FIXED_BRANCH_SUPPORT_AND_SIGNATURES_EXPLICIT / PERIOD_GAMMA_OPEN / G3_OPEN`\
**Fixed target:** frozen `S0`, unchanged. **Test pair:** none.

## Branch data fixed by S0

Let `c_k=2 cos(k*pi/7)`, `k=1,...,6`. These are the simple roots of the
fixed Dickson derivative `U6=D7'/7`; `c2` is the critical point whose value
is the distinguished RM embedding `theta -> 2 cos(2*pi/7)` as derived in
`2026-12-21-d7-critical-branch-cyclic14-candidate-audit.md`.
The six branch points below are now exact and require no external tuple.

Use the asymmetric exponent vector

```text
e+ = (1,5,5,1,1,1),
e- = (13,13,13,9,3,5),
```

in the ordered critical points `(c1,...,c6)`, and define the smooth
projective normalizations

```text
C+ : Y+^14 = (T-c1)(T-c2)^5(T-c3)^5(T-c4)(T-c5)(T-c6),
C- : Y-^14 = (T-c1)^13(T-c2)^13(T-c3)^13(T-c4)^9(T-c5)^3(T-c6)^5.
```

All exponents are units modulo 14, the points are distinct, and the sums
are `14` and `56`. Thus both covers are connected, fully ramified at the
six finite branch points, unramified at infinity, and have genus 26 by
Riemann--Hurwitz. The `Phi_14` group-algebra idempotent on each curve is an
algebraic projector; its image `W+` or `W-` has `F=Q(zeta_7)`-rank four.
Choose the algebraic `F` action `zeta_7 -> delta^6` on each primitive
summand, with `delta(T,Y)=(T,zeta_14 Y)`. This labels the fixed distinguished
real embedding by the character pair `{5,9}`.

## Signature and the involution test

The Chevalley--Weil calculation depends on the exponent multisets, not the
locations of the branch points. For `C+`, the primitive-character
`h^(1,0)` vector indexed by `j=(1,3,5,9,11,13)` is

```text
h+(j)=(0,0,2,2,4,4).
```

Under the fixed `F`-embedding choice, `{5,9}` is the distinguished pair and
has type `(2,2)`; `{1,13}` and `{3,11}` are the two compact pairs and are
pure. The anti-symmetry `e+_2=5`, `e+_5=1` breaks `T -> -T`, so the specific
involution that split the preceding symmetric candidate does not lift to
this `C+`. No claim is made here that the full automorphism group has no
other involution or that `W+` is Hodge-irreducible.

For `C-`, the same primitive-character vector as the existing
cyclic-14 calculation is

```text
h-(j)=(3,3,2,2,1,1).
```

The conjugated action has vector `(1,1,2,2,3,3)`. A rank-one `F`-Hodge
twist with type vector
`(1,1,0,0,-1,-1)` in the displayed character order shifts `h+` to exactly
this vector. Thus the necessary numerical signature for a candidate Hodge
isomorphism `gamma: overline(W-) -> W+ tensor_F chi` matches embedding by
embedding. The twist is trivial at the distinguished pair and changes the
pure orientations at the two compact pairs as required. It does not prove
that `gamma` exists for these exact periods.

## What the fixed support does and does not prove

The construction replaces the unspecified six-point branch support by the
actual ramification divisor of the fixed `D7(t)` and fixes the real-place
label through the algebraic RM action. The asymmetric `C+` avoids the
specific involution obstruction of the natural `D7`-symmetric assignment.
The order-14 automorphism graphs still give algebraic `F` actions and
projectors on both curves, and the rational `F`-equalizer remains
algebraically projectable.

The following are still independent obligations:

1. Prove a period-level `F`-Hodge isomorphism `gamma` for these two exact
   curves, rather than infer it from matching Hodge numbers.
2. Construct an actual cycle
   `Gamma in CH^2(S0 x C+ x C-)_Q` whose induced mixed action is nonzero in
   the prescribed equalizer.

No algebraic wedge projector is inferred from `gamma`; rStation #112,
Theorem I.4(b) still requires the nonzero algebraic map itself. No
correspondence or Hodge-conjecture conclusion is claimed.

## Gate update

| Gate | State |
|---|---|
| Branch support from fixed `S0` geometry | `PROVED`: six roots of `D7'` |
| Distinguished real-place label | `PROVED`: `A` acts on `H^(2,0)` by `theta`, matched to `{5,9}` via `zeta_7 -> delta^6` |
| Two explicit smooth cyclic-14 curves and algebraic `F` projectors | `PROVED` |
| Necessary Hodge signatures and weight-zero twist | `PROVED` |
| Exact `gamma` for this pair | `OPEN` |
| Nonzero algebraic correspondence from fixed `S0` | `OPEN` |
| G4 same-cycle equalizer nonvanishing | `OPEN` |

Dependencies: the fixed RM action in
`[internal reference omitted]`,
the cyclic-14 Chevalley--Weil calculation in
`[internal reference omitted]`, and the
conditional half-spin type calculation in
`[internal reference omitted]`.
No computation, Lean/CAS, Goal mutation, secondary review system retry, or external
publication was performed. The fixed target and other lanes are unchanged.
