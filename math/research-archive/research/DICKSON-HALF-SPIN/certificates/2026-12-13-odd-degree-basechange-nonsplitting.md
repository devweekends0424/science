# DICKSON-HALF-SPIN / odd-degree base changes preserve the double cover

**Status:** every odd-degree generically finite base change of the fixed
coordinate map preserves irreducibility of its quadratic function-field
extension. This includes non-product maps from `C+ x C-`; even-degree
base changes and non-base-change correspondences remain OPEN.

## Fixed quadratic extension

Let `K=C(x,t)` and
```
P(x,t)=F(x,D7(t)),
F(x,u)=x^3+x+1+(x+2)u,
D7(t)=t^7-7t^5+14t^3-7t.
```
The fixed surface has generic function field `K(sqrt(P))` over
`X=P1_x x P1_t`. The previous certificate
`2026-12-13-separated-product-basechange-irreducibility.md` proves that
`P` is squarefree in `C[x,t]` and that each irreducible component of its
zero divisor is mixed. In particular there is an affine prime divisor `B`
with `v_B(P)=1`. Hence `P` is not a square in `K`, so
`[K(sqrt(P)):K]=2`.

## Odd-degree base-change lemma

Let `g:Y -> X` be any dominant generically finite morphism of integral
surfaces, not necessarily a product map, and put `L=C(Y)`. Suppose
`[L:K]=d` is odd. The intersection
```
K(sqrt(P)) intersect L
```
inside a common algebraic closure has degree over `K` dividing both `2` and
`d`, hence is `K`. Since `K(sqrt(P))/K` is Galois, trivial intersection
implies linear disjointness. Therefore
```
K(sqrt(P)) tensor_K L
```
is a field of degree two over `L`. Equivalently, `P` remains nonsquare in
`L`, and the normalized generic fiber product `S0 x_X Y` is irreducible.
It has exactly one component dominating either surface.

Combining this with the product-pencil incidence trace gate: for odd-degree
`g`, the unique dominant component has zero action on `T(S0)` under the
same simplicity hypothesis used there. Thus an odd-degree product-pencil
base-change cannot furnish the required half-spin correspondence.

## Exact scope

- Covers all dominant generically finite `g:Y -> P1 x P1` of odd degree,
  including genuinely non-product maps when `Y=C+ x C-`.
- Does not prove irreducibility for even-degree `g`; a split can occur only
  if the quadratic extension is embedded in `C(Y)`, which forces even degree.
- Even degree is only a necessary possibility for splitting, not a
  sufficient condition. Valuations along every odd branch component,
  including the projective boundary, and the resulting square class still
  have to be checked.
- If the pullback does split, then `K(sqrt(P))` embeds in `C(Y)`. This is
  exactly a dominant rational map `Y -> S0` over `X`. The two generic
  components are its two sheets. Each sheet graph acts by the corresponding
  pullback on `H^2(S0)`; for a generically finite map that pullback is
  injective. Since `H^2(C+)` and `H^2(C-)` are algebraic classes, the
  transcendental image of either graph lies in the mixed Kunneth summand
  `H^1(C+) tensor H^1(C-)`. Thus a compatible even-degree split would give
  a concrete nonzero mixed correspondence before the final prescribed
  half-spin/equalizer projection is checked. No such split map is currently
  constructed, and nonzero projection to that specified component does not
  follow from this necessary route alone.
- Does not exclude dominant surfaces not obtained by base change from the
  fixed rational coordinate map, nor arbitrary Chow cycles.

## Provenance

- Fixed equation: an internal research reference,
  `research/DICKSON-HALF-SPIN/README.md`.
- Mixed odd branch valuation: local certificate
  `2026-12-13-separated-product-basechange-irreducibility.md`.
- Trace consequence: report
  `2026-12-13-dickson-product-pencil-incidence-trace-gate.md`.
- Proof: field-degree and linear-disjointness argument; no computation,
  CAS, or Lean run.
- internal workspace review allowance for the persistent Goal was consumed earlier as
  `FAILED_UNCONFIRMED`; not repeated. Fixed target, G2, S6 research,
  support-complex, Hodge-S2, a separate project, and Goal status are unchanged. No
  withdrawn OpenAI result is used.
