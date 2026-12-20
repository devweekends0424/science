# DICKSON-HALF-SPIN / product curves cannot degree-two dominate a K3

**Status:** conditional on `g(C+),g(C-) >= 2`, there is no generically finite
degree-two rational map `C+ x C- -> S0`. Consequently an even-degree base
change of the fixed rational coordinate map that splits its quadratic
extension must have degree at least six. Degrees six and above remain open.

## Lemma

Let `C,D` be smooth projective complex curves with genera at least two. There
is no dominant rational map of degree two
```
p:C x D --> S
```
to a smooth projective K3 surface `S`.

## Proof

Resolve indeterminacies if needed. The function-field extension
`C(C x D)/C(S)` is separable quadratic, so it has a nontrivial deck
involution `tau` on the product's function field. The surface `C x D` is
minimal of general type (`K` is ample); hence its birational self-maps are
regular automorphisms. Thus `tau` is an automorphism of `C x D`, and the
quotient has function field `C(S)`. The quotient singularities are rational,
so a resolution of the quotient is birational to `S` and has
```
q=0,  p_g=1.
```
For a finite group quotient in characteristic zero, these invariants are
the invariant parts of `H^1(O_{C x D})` and `H^2(O_{C x D})`.

Every automorphism of a product of curves of genus at least two either
preserves the two factors or swaps them when `C` and `D` are isomorphic.
This follows because a nonconstant map from `C x D` to a curve of genus at
least two factors through one projection: the family of restrictions to
the other factor is constant, since the relevant Hom scheme is discrete
(de Franchis finiteness).

If `tau=(alpha,beta)` preserves the factors, then `q=0` forces each quotient
`C/alpha` and `D/beta` to have genus zero. In particular each involution
acts by `-1` on all of its curve's `H^{1,0}`. Their product therefore acts
by `+1` on
```
H^{2,0}(C x D)=H^{1,0}(C) tensor H^{1,0}(D),
```
so `p_g` of the quotient is `g(C)g(D) >= 4`, contradicting `p_g=1`.

If `tau` swaps the factors, then `C` and `D` are isomorphic and the
involution acts on `H^1(O_C) tensor H^0(O_D) + H^0(O_C) tensor H^1(O_D)`
by an off-diagonal pair of isomorphisms. Its invariant subspace has dimension
`g(C)`, contradicting `q=0`.

Both cases are impossible, proving the lemma.

## Consequence for the fixed quadratic base change

Let `X=P1_x x P1_t`, `K=C(X)`, and `K2=K(sqrt(P))=C(S0)` be the fixed
quadratic extension from the preceding odd-degree certificate. Suppose
`Y=C+ x C- -> X` is dominant generically finite of degree `d` and the
base-changed double cover splits. Then `K2` embeds in `C(Y)`, so there is a
dominant rational map `p:Y -> S0` over `X`, and
```
d = [C(Y):K] = 2 [C(Y):K2] = 2 deg(p).
```
If `d=2`, then `deg(p)=1`, which would make `Y` birational to the K3 `S0`.
This is impossible already from `q(Y)=g(C+)+g(C-) > 0 = q(S0)`.
If `d=4`, then `deg(p)=2`, excluded by the lemma when both carrier genera
are at least two. Therefore any splitting product-base-change in this
carrier range has
```
d >= 6.
```
This is a necessary degree bound only. It neither constructs a degree-six
map nor establishes that its graph projects nontrivially to the prescribed
half-spin/equalizer component.

The recorded conditional half-spin carrier construction has
`g(C±) >= dim H^1(A±)/2 = 12`, so the genus hypothesis holds for those
carriers once that fixed polarized half-spin package is supplied. The bound
is not asserted for unrelated curves without that hypothesis.

## Status

- Degree-two maps `C+ x C- -> S0` for `g(C±)>=2`: `OBSTRUCTED`.
- Splitting base changes of degree 2 or 4 in this carrier range:
  `OBSTRUCTED`.
- Odd-degree base changes: excluded by the preceding linear-disjointness
  certificate.
- Even degrees `>=6`: `OPEN`; no product-to-`S0` map or half-spin cycle is
  constructed.
- Non-base-change dominant surfaces and arbitrary cycles: `OPEN`.

## Provenance

- Fixed double-cover function field: an internal research reference,
  `research/DICKSON-HALF-SPIN/README.md` and local certificate
  `2026-12-13-odd-degree-basechange-nonsplitting.md`.
- Conditional carrier genus lower bound: local report
  `math/hodge/dickson-half-spin/certificates/2026-12-12-halfspin-carrier-genus-irregularity-bound.md`.
- Standard surface facts used: products of curves of genus at least two are
  minimal of general type; finite quotient singularities are rational; and
  de Franchis finiteness for maps to hyperbolic curves.
- No computation or Lean run. internal workspace review allowance for this persistent
  Goal was already consumed as `FAILED_UNCONFIRMED` and was not repeated.
  Fixed `S0`, G2, S6 research, support-complex, Hodge-S2, a separate project, and the active
  Goal are unchanged. No withdrawn OpenAI result is used.
