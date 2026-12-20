# The explicit cyclic-14 pair is not isomorphic over its branch line

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `BRANCH-LINE-COVER-ISOMORPHISM-OBSTRUCTED / GENERAL-HODGE-MAP-OPEN`. The two explicit covers used for the twisted signature have no isomorphism over their common `P1` after any Mobius reparameterization. This excludes the direct graph-from-cover-isomorphism route for this pair only. It does not exclude an abstract Hodge isomorphism, an isogeny of primitive Jacobian factors, or an arbitrary correspondence.

## The two Kummer extensions

Over `K=C(x)`, take

`L+=K(y+),  y+^14=f+(x)`, with exponent multiset `e+=(1,1,1,1,5,5)`,

`L-=K(y-),  y-^14=f-(x)`, with exponent multiset `e-=(13,13,13,9,3,5)`.

The six branch points are distinct, all exponents are units modulo 14, and both exponent sums are divisible by 14. Thus both covers are connected cyclic degree-14 covers, fully ramified at the six finite branch points, with infinity unramified.

## Necessary condition for an isomorphism over `P1`

Suppose a `K`-isomorphism `L+ -> L-` exists. It conjugates a generator of the cyclic Galois group of `L+ / K` to a generator of that of `L- / K`. Since the eigenvectors of the deck generator in `L-` are `K`-multiples of powers of `y-`, the image of `y+` must be `g(x)y-^a` for some `g(x) in K^×` and `a in (Z/14)^×`. Taking valuations modulo 14 at the six branch points gives

`e+_i = a e-_pi(i) mod 14`

for a permutation `pi` of the branch points. A Mobius change of the base only changes this permutation. Therefore a necessary condition is equality of the multiset `e+` with `a e- mod 14` for some unit `a`.

The six possible multisets are:

| `a` | multiset `a e- mod 14` |
|---:|---|
| 1 | `{13,13,13,9,3,5}` |
| 3 | `{11,11,11,13,9,1}` |
| 5 | `{9,9,9,3,1,11}` |
| 9 | `{5,5,5,11,13,3}` |
| 11 | `{3,3,3,1,5,13}` |
| 13 | `{1,1,1,5,11,9}` |

None is `{1,1,1,1,5,5}`. Thus the two covers are not isomorphic over their branch `P1`, even allowing an arbitrary re-labeling of the six branch points and a Mobius change of coordinate.

## What this does not rule out

This calculation excludes only an isomorphism of the two cyclic covers over their displayed rational bases. It does not show that the abstract curves are nonisomorphic, because an abstract isomorphism need not preserve the displayed degree-14 map without an additional automorphism-group proof. It also does not rule out a non-graph algebraic correspondence between the curves or an isogeny between their primitive `F`-parts.

For the half-spin route, the Hodge-number match after twisting is still only a necessary signature condition. The period-level isomorphism `gamma: overline(W-) -> W+ tensor_F chi` is not established for this explicit pair, and no algebraic map from the fixed `T(S0)` into the equalizer is supplied. The abstract carrier `W-_abs` from the preceding certificate avoids the period-matching issue by definition, but its use still leaves the fixed-target algebraic cycle problem untouched.

## Exact status and next obligation

- Branch-line isomorphism of the two displayed degree-14 covers: `DISPROVED`.
- Direct graph correspondence obtained from such an isomorphism: `EXCLUDED` for this pair.
- Abstract isomorphism of the curves: `OPEN`.
- Nonzero algebraic correspondence between their primitive Jacobian factors: `OPEN`.
- Period-level `gamma` for the explicit pair: `OPEN`.
- Fixed `S0` G3 cycle with nonzero equalizer/half-spin map: `OPEN`.

The next decisive test for this pair is whether the primitive Jacobian factors are isogenous (equivalently, whether a nonzero `F`-linear Hodge correspondence exists) after applying the stated twist. The current exponent-multiset obstruction is insufficient for that question. No general nonexistence claim is made.

## Provenance

- Direct Kummer-theoretic valuation argument from `y^14=f(x)`.
- Exponent vectors and Hodge-number signatures are in `2026-12-13-cyclic14-twisted-two-carriers.md`.
- No general curve search, heavy computation, Lean/CAS, or withdrawn OpenAI result is used. internal workspace remains `FAILED_UNCONFIRMED` and its allowance for this persistent Goal was already consumed. Fixed `S0`, S6 research, support-complex, Hodge-S2, a separate project, and the active Goal are unchanged.
