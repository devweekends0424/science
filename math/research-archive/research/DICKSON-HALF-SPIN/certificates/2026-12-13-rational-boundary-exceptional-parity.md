# DICKSON-HALF-SPIN / exceptional boundary valuations do not force degree divisible by four

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** the finite-morphism proof of `4|d` does not extend by the same parity argument to rational maps. A local exceptional valuation over the corner `(x,t)=(infinity,infinity)` can have odd orders on both boundary coordinates while the fixed function `P` has even valuation. This does not construct a global degree-six split map.

## Fixed local data

Keep

`P=x^3+x+1+(x+2)D7(t)`,

where `D7(t)=t^7-7t^5+14t^3-7t`. Near the corner at infinity set
`u=1/x`, `v=1/t`. Since `D7(1/v)=v^-7(1-7v^2+14v^4-7v^6)`, we have

`P = u^-3 + u^-1 v^-7(1-7v^2+14v^4-7v^6) + lower-u-pole terms`.

For a divisorial valuation `w` with `w(u)=w(v)=1` (the order valuation of
the first blow-up of the smooth corner), the two displayed leading pole
orders are `-3` and `-8`. The `-8` term is uniquely lowest, so

`w(P)=-8`,

which is even. Thus square-class parity of `P` does **not** force either
`w(u)` or `w(v)` to be even. In particular, it does not force the
coefficients contributed by this exceptional valuation to both pulled-back
boundary divisors to be even.

This valuation is a legitimate divisorial valuation of `C(x,t)` centered at
the corner. It can occur among exceptional valuations when resolving a
rational map to `P1_x x P1_t`. Its occurrence in the resolution of a
particular map is not asserted here.

## Monomial valuation screen at the corner

Set `Q=u^3 v^7 P`. The exact regular local expression is

`Q=v^7(1+u^2+u^3)+(u^2+2u^3)(1-7v^2+14v^4-7v^6)`.

For a monomial divisorial valuation with positive integer weights
`w(u)=a`, `w(v)=b`, and `2a != 7b`, the initial term of `Q` is unique, so
there is no cancellation at its lowest weight. Hence

`w(P) = -a-7b` if `2a<7b`, and `w(P)=-3a` if `2a>7b`.

If `P` becomes a square in a field containing this valuation, its extended
valuation must be even. Consequently, for the actual integral weights of a
divisorial valuation on the resolving source:

- in the cone `2a<7b`, one needs `a+7b` even;
- in the cone `2a>7b`, one needs `a` even.

In particular, if both boundary coefficients `a,b` are odd, the second
cone is impossible and the first cone satisfies the parity condition. This
recovers `(a,b)=(1,1)` and also permits other weight pairs such as `(3,1)`.
The calculation does not assert that any such valuation occurs for a
specific global map.

### Newton wall and its special branch point

On the primitive wall `2a=7b`, the weights are `(a,b)=(7,2)`. At the
generic point of the weighted exceptional divisor, the initial form
`u^2+v^7` is nonzero in its residue field, so `w(Q)=14` and
`w(P)=14-3·7-7·2=-21`, which is odd. Any extension valuation in a
square-splitting field must therefore have even ramification index over
this generic wall valuation; its pulled-back `(u,v)` orders are then both
even.

There is a special point of this weighted exceptional divisor where the
initial form vanishes, namely the point `u^2/v^7=-1`. The strict transform
of `Q=0` meets the exceptional divisor transversely there: locally its
equation has a nonzero linear term in the ratio coordinate
`z=u^2/v^7`. Blow up this intersection point. For the resulting divisorial
valuation `w1`, the radial parameter still gives
`w1(u)=7`, `w1(v)=2`, while the strict-transform factor contributes one
additional order to `Q`, so `w1(Q)=15` and

`w1(P)=15-3·7-7·2=-20`,

which is even. Thus a special infinitely-near valuation on the Newton wall
can have an odd `u`-order without violating square parity. More generally,
if the radial order is `m` and the branch-factor order is `n`, the local
orders are `w(u)=7m`, `w(v)=2m`, `w(Q)=14m+n`, and
`w(P)=n-21m`; square parity requires `n≡m (mod 2)`.

This handles the generic wall and its first branch intersection, but it
does not classify every subsequent infinitely-near valuation or the
exceptional intersection matrix of a global resolving map. Combined with
the off-wall screen above, it still does not prove a degree congruence for
rational maps.

## Consequence for the degree argument

Let `g:Y --> X` be a dominant rational map, resolve it by a birational
morphism `r:Y' -> Y`, and write `h=g∘r:Y' -> X`. For every prime divisor
`D` on `Y'` whose image is dense in `A={x=infinity}`, the coordinate `t` is
finite at the generic point of `D`, while `x` has a pole of order
`e=ord_D(x^{-1})`. The leading term of `P` there is `x^3`, so

`ord_D(P)=-3e`.

If `g*P` is a square in `C(Y)=C(Y')`, this valuation is even and hence `e`
is even. Similarly, for every divisor mapping densely onto
`B={t=infinity}`, the coordinate `x` is finite and generically avoids
`-2`, so `ord_D(P)=-7 ord_D(t^{-1})`; its coefficient in `h^*B` is even.
This proves the precise generic-component statement needed: all components
of `h^*A` and `h^*B` that dominate their respective boundary curves have
even coefficients. It does not constrain components contracted by `h` to
points of the boundary.

Moreover, an odd-coefficient component of `h^*A` and one of `h^*B` can
intersect only over `A∩B`, the corner `(infinity,infinity)`. Thus the
exceptional correction `EA·EB` below is supported over that one corner.

For a finite morphism, the pullbacks of the two boundary fibers have no
exceptional components over their intersection. The odd generic pole orders
`-3` and `-7` then force both full pullback divisors even, and their
intersection gives `4|d`.

For a rational map resolved by blow-ups, exceptional divisors over the
boundary corner can occur in both pullbacks. The example valuation above
shows that the square condition permits odd coefficients in both at once.
Consequently the finite-morphism proof's step
`g* A=2A'`, `g* B=2B'` is unavailable without a separate analysis of all
exceptional valuations and their intersection contributions. No conclusion
that `4|d` for rational maps follows from the present argument.

More precisely, on a chosen resolution suppose the total transforms can be
written

`h^*A=2A0+EA`, `h^*B=2B0+EB`,

where `A0,B0` are integral divisors and `EA,EB` collect exceptional
components with odd residual coefficients (even exceptional coefficients
may be absorbed into `2A0,2B0`). Then

`d=(h^*A . h^*B) = 4(A0 . B0) + 2(A0 . EB + EA . B0) + (EA . EB)`.

Thus the degree modulo four is governed by `EA . EB`. The order valuation
`(w(u),w(v))=(1,1)` allows a common exceptional component with odd
coefficient in each total transform while `w(P)=-8` is even. The parity
conditions alone therefore do not force `EA . EB` to vanish modulo four.
For example, at the level of intersection arithmetic, two disjoint common
`(-1)` exceptional curves with coefficient one contribute `-2 mod 4`.
This is only an admissible parity/intersection pattern; it is not claimed to
come from a global rational map or from a split square class. The remaining
global map and Picard-class conditions may still rule it out.

This is only a failure of that divisibility proof, not evidence that a
degree-six split map exists. Exact splitting still requires every
divisorial valuation to be even **and** the residual half-divisor class to
vanish in `Pic(Y)[2]`.

## Scope and next obligation

- Finite split morphisms: `4|d` remains proved by
  `2026-12-13-split-basechange-degree-divisible-by-four.md`.
- Rational split maps: degree six is not ruled out by that proof; existence
  remains `OPEN`.
- No global map, exact square class, non-Galois cubic lift, or nonzero
  half-spin/equalizer projection is constructed.

Next obligation: for a proposed rational map, resolve its exact coordinate
functions and enumerate the exceptional divisorial valuations over both
boundary fibers, including the corner. Verify parity of `v(P)` on each,
compute the resolved intersection correction to the degree, and then test
the residual 2-torsion class in `Pic(C+ x C-)[2]`. Do not generalize `4|d`
from finite maps without this work.

## Provenance

- Fixed function and finite-morphism divisibility proof:
  `2026-12-13-split-basechange-degree-divisible-by-four.md`.
- Exact square-class/Picard criterion:
  `2026-12-13-even-basechange-exact-square-class-gate.md`.
- Local computation is a direct valuation calculation at the order
  valuation `(w(u),w(v))=(1,1)`; no CAS, Lean, curve search, or global map
  construction was used.
- internal workspace review for the persistent Goal had already been consumed; it was
  not called again in this turn. No withdrawn OpenAI result is used. Fixed
  `S0`, S6 research, support-complex, Hodge-S2, a separate project, and the live Goal are
  unchanged.
