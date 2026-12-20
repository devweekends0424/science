# DICKSON-HALF-SPIN / finite split base changes have degree divisible by four

**Status:** any finite dominant base change of the fixed coordinate double
cover from a smooth projective surface that splits its quadratic
function-field extension has degree divisible by four. This excludes degree
six for finite morphisms. For finite morphisms from the high-genus carrier
product, degree four is also excluded by the degree-two product-to-K3
obstruction, so the first possible finite split degree is eight. Rational
base changes requiring resolution, and degrees eight and above, remain OPEN.

## Fixed function and its two odd poles

Let `X=P1_x x P1_t`, `K=C(x,t)`, and
```
P(x,t)=x^3+x+1+(x+2)(t^7-7t^5+14t^3-7t).
```
At the generic point of the divisor `A={x=infinity}`, with `t` finite,
the leading term is `x^3`, hence
```
v_A(P)=-3.
```
At the generic point of `B={t=infinity}`, with `x` finite and `x+2 != 0`,
the leading term is `(x+2)t^7`, hence
```
v_B(P)=-7.
```
Both valuations are odd. The special intersection point `(infinity,infinity)`
does not alter either generic divisorial valuation.

## Divisibility lemma

Let `g:Y -> X` be a finite dominant morphism of degree `d` from a smooth
projective surface, and let `L=C(Y)`. Suppose `P` is a square in `L`. For
every prime divisor `D` of `Y` above `A`, valuation restriction
gives
```
v_D(P)=e(D/A) v_A(P)=-3 e(D/A).
```
This must be even, so every ramification index `e(D/A)` is even. Therefore
the pulled-back Cartier divisor is even:
```
g^*A=2A'
```
for an integral divisor `A'` on `Y`. The same argument at `B`, using
`v_B(P)=-7`, gives `g^*B=2B'`.

The two ruling fibers meet once on `X`, so the projection formula yields
```
d=(g^*A . g^*B)=4(A' . B').
```
The intersection number on the right is an integer. Hence `4 | d`.

Finiteness is used to ensure that the pullbacks of `A` and `B` have no
additional divisorial components contracted to their intersection point.
For a rational map, resolving indeterminacies can introduce exceptional
divisors whose coefficients are not controlled separately by the two
generic pole valuations. The argument therefore does not assert divisibility
by four for arbitrary rational maps.

## Consequences for the recorded candidates

- Every odd degree is already excluded by linear disjointness.
- The intersection argument excludes degree six for finite morphisms with
  no genus assumption.
  Thus the necessary index-two/degree-three branch pattern recorded in
  `2026-12-13-degree6-split-branch-pattern.md` cannot be realized; that
  certificate remains a valid conditional local calculation but its
  degree-six candidate is superseded by this obstruction.
- If `Y=C+ x C-` with `g(C±)>=2` and the base-change morphism is finite,
  degree four would induce a degree-two
  rational map `Y --> S0`, excluded by
  `2026-12-13-product-curves-no-degree2-k3-map.md`.
- Therefore a finite split base change from the high-genus carrier product,
  if one exists, has degree at least eight and divisible by four.
- Nonfinite morphisms and rational maps from the carrier product are not
  covered by this divisibility argument.
- This does not construct a degree-eight base change or its induced
  half-spin/equalizer cycle. Non-base-change surfaces and arbitrary cycles
  remain open.

## Provenance

- Fixed equation and quadratic function field:
  an internal research reference, `research/DICKSON-HALF-SPIN/README.md`.
- Degree-two product-to-K3 obstruction:
  `2026-12-13-product-curves-no-degree2-k3-map.md`.
- Degree-six local branch-pattern calculation (now superseded as a candidate):
  `2026-12-13-degree6-split-branch-pattern.md`.
- Proof uses divisorial valuations, pullback intersection, and the projection
  formula; no computation or Lean run.
- internal workspace review for this persistent Goal was consumed earlier as
  `FAILED_UNCONFIRMED`; it was not repeated. Fixed `S0`, G2, S6 research,
  support-complex, Hodge-S2, a separate project, and the active Goal are unchanged. No
  withdrawn OpenAI result is used.
