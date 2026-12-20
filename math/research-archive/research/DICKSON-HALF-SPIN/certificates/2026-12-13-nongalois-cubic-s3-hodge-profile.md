# DICKSON-HALF-SPIN / Hodge representation profile of a non-Galois cubic normal closure

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** any non-Galois degree-three rational map from `C×D` to the fixed K3 has the S3 quotient/Hodge-module profile below. The profile is internally consistent and gives no contradiction by itself. It identifies the quadratic resolvent as a separate necessary object; no map or cycle is constructed.

## Setup

Assume `g,h>=2` and a dominant generically finite non-Galois rational map

`π:C×D --> S0`,

where `C,D` are smooth projective curves of genera `g,h` and `S0` is the
fixed smooth K3 surface. Its degree-three function-field extension is
separable in characteristic zero. Its normal closure has group `S3`.
Let `M` be an `S3`-equivariant smooth projective resolution of the
normalization of `S0` in the normal-closure field.

The quotient `M/S3` is birational to `S0`; for a transposition subgroup
`H≅C2`, the quotient `M/H` is birational to `C×D`. Quotient singularities
are rational, so the dimensions of `H^i(O)` on these quotient surfaces are
the invariant dimensions in `H^i(M,O_M)`.

## Representation calculation

Over `C`, write the two relevant S3 modules as

`H^1(M,O_M) = 1^{⊕a1} ⊕ sgn^{⊕b1} ⊕ Std^{⊕c1}`,

`H^2(M,O_M) = 1^{⊕a2} ⊕ sgn^{⊕b2} ⊕ Std^{⊕c2}`.

Here `Std` is the two-dimensional irreducible representation. Since
`H^i(O_{M/S3})=H^i(O_{S0})`, K3 invariants give

`a1=q(S0)=0`, `a2=p_g(S0)=1`.

For a transposition, `sgn` has no invariant vector and `Std` has a
one-dimensional invariant subspace. Since `M/H` is birational to `C×D`,

`dim H^1(M,O_M)^H=q(C×D)=g+h`,

`dim H^2(M,O_M)^H=p_g(C×D)=gh`.

It follows exactly that

`c1=g+h`, `c2=gh-1`,

and therefore

`H^1(M,O_M) = sgn^{⊕b1} ⊕ Std^{⊕(g+h)}`,

`H^2(M,O_M) = 1 ⊕ sgn^{⊕b2} ⊕ Std^{⊕(gh-1)}`,

for some as-yet-undetermined nonnegative integers `b1,b2`.

## Quadratic resolvent quotient

The subgroup `A3⊂S3` fixes the quadratic resolvent field. Its quotient
`Z=M/A3` is birational to the discriminant double cover of `S0` associated
with the non-Galois cubic extension. Since `Std` has no `A3`-invariants,

`q(Z)=b1`,

`p_g(Z)=1+b2`.

Thus a proposed non-Galois cubic producer must also realize this quadratic
resolvent surface and its branch data. The integers `b1,b2` are not fixed by
the source/target Hodge numbers computed above; this necessary profile alone
does not obstruct the map.

## Why the cyclic Galois argument does not transfer

In the cyclic Galois case, the source product itself carries a deck
`C3`-action, and its quotient Hodge invariants can be computed directly.
In the non-Galois case, the source product is only the quotient `M/H` for a
transposition subgroup; it has no induced deck `C3` action. The extra
`Std`-isotypic pieces above account for the product's large `q` and `p_g`.
Consequently the cyclic Chevalley--Weil contradiction does not apply to
this case without additional control of `Z`, the S3 action, or the
ramification data.

## Scope and next obligation

- Necessary representation multiplicities for a non-Galois cubic rational
  lift: `DERIVED`.
- Contradiction from the representation profile alone: `NONE`.
- Existence of the required S3 closure, quadratic resolvent, and map to the
  unchanged `S0`: `OPEN`.
- Nonzero algebraic `F`-equalizer/half-spin projection of the graph: still
  a separate `OPEN` condition.

Next minimal mathematical input for this route: constrain the branch divisor
and the invariants of the quadratic resolvent `Z` strongly enough to rule
out or construct the multiplicities `b1,b2`, while binding the result to
the fixed rank-four Neron--Severi lattice of `S0`. Do not infer
nonexistence merely from the absence of a cyclic deck action on `C×D`.

## Provenance

This is a direct representation-theoretic derivation from the subgroup
invariant formula for a finite quotient and the birational invariants of
`S0` and `C×D`. It uses no withdrawn OpenAI result, computation, CAS, Lean,
or exhaustive search. internal workspace review for the persistent Goal was consumed
earlier and was not repeated. Fixed `S0`, S6 research, support-complex,
Hodge-S2, a separate project, and the live Goal are unchanged.
