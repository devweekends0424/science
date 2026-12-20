# The t-y cyclic-14 base change is an irreducible dominant support with zero T-action

**Track:** `DICKSON-HALF-SPIN-MAIN` / `CERTIFICATE-RECONSTRUCTION-001`  
**Date:** 2026-12-13   
**Status:** `EXPLICIT_DOMINANT_SUPPORT / ZERO_VIA_RATIONAL_BASE / THIS_CANDIDATE_EXCLUDED`

## Construction on the fixed carriers

Use the fixed degree-14 maps on the cyclic carriers `C+` and `C-`, sending
their displayed affine coordinates respectively to the `t`-line and the
`y`-line. Set

```
R=P1_t x P1_y,        B=C+ x C-.
```

The product map `g:B -> R` is finite of degree `14^2=196`. The fixed surface
has a generically finite degree-three map

```
f:S0 -> R,       (x,t,y) |-> (t,y),
```

because its generic fiber equation over `C(t,y)` is

```
P(X)=X^3+(D7(t)+1)X + (2D7(t)+1-y^2)=0.
```

This cubic is irreducible over `C(t,y)`. Indeed, since it is monic, a root
in `C(t,y)` is integral over `C[t,y]`, hence lies in `C[t,y]`. If such a
polynomial root `h(t,y)` has positive `y`-degree `n`, then `h^3` has
`y`-degree `3n`, strictly greater than the degrees of the other terms
`(D7(t)+1)h` and `2D7(t)+1-y^2`; if `n=0`, the term `-y^2` cannot cancel.
Both cases contradict `P(h)=0`. Thus `deg(f)=3`.

The field extension `C(B)/C(t,y)` is Galois of degree `196`, with group
`C14 x C14`: each cyclic cover is Galois and the two covers use independent
variables. Since `3` and `196` are coprime, the cubic function-field
extension of `S0/R` is linearly disjoint from `C(B)/C(t,y)`. Consequently
the normalized fiber product

```
Z = Norm(S0 x_R B)
```

is integral. Its two projections are generically finite of degrees `196`
to `S0` and `3` to `B`. The image of `(p,q):Z -> S0 x B` is therefore an
actual irreducible surface cycle in `CH^2(S0 x B)_Q` whose support dominates
both fixed factors.

## Its correspondence action is zero

The full fiber-product correspondence factors through the rational
intermediate surface `R`:

```
H^2(S0,Q) --f_*--> H^2(R,Q) --g^*--> H^2(B,Q),
```

with the generic multiplicities supplied by the finite maps. Since
`H^2(R,Q)=NS(R)_Q` is algebraic, every Hodge morphism
`T(S0)->H^2(R,Q)` is zero. Therefore the full cycle of `Z` acts as zero on
`T(S0)`, and in particular its mixed `H^1(C+) x H^1(C-)` and half-spin
projections vanish.

Here the fiber product has only one dominant component, as proved above;
there is no component selection that can evade this rational-base
factorization within this candidate. This is an explicit instance where
dominance over both factors is necessary but insufficient for G3.

## Scope and roadmap accounting

- This excludes the stated coordinate assignment `C+ -> t`, `C- -> y` and
  its full normalized fiber-product cycle.
- It does not exclude even-degree base changes that split, selected
  components of other fiber products, non-rational intermediates, or
  arbitrary cycles in `CH^2(S0 x C+ x C-)_Q`.
- Unconditional positive gates remain G0 `1/6`; conditional G2 remains
  separate; positive G3/G4 witnesses remain `0/2`; reduction percentage is
  `UNKNOWN` because the candidate universe has no fixed denominator.
- The full Goal remains `ACTIVE`.

## Dependencies

- `2026-12-13-cyclic14-twisted-two-carriers.md` — equations and degree-14
  Galois maps for the fixed curves.
- `2026-12-14-rational-base-factorization-zero.md` — rational intermediate
  surfaces kill the full correspondence on `T(S0)`.
- Frozen equation `S0: y^2=x^3+x+1+(x+2)D7(t)`.

No computation, Lean/CAS, Goal mutation, or change to S6 research,
support-complex, Hodge-S2, a separate project, or frozen `S0` was made. The persistent
internal workspace review allowance remains consumed as `FAILED_UNCONFIRMED` and was not
retried. No withdrawn OpenAI theorem is used.
