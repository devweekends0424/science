# DICKSON-HALF-SPIN / paired-branch cyclic-seven signature obstruction

**Track:** `DICKSON-HALF-SPIN / CONSTRUCTION-FIRST-001`  
**Status:** one explicit involution-split `F`-rank-four curve source is obstructed by signature; the fixed-surface correspondence remains `OPEN`.  
**internal workspace:** the single local-review allowance for this persistent Goal was consumed as `FAILED_UNCONFIRMED`; not rerun.

## Explicit candidate

Let `a_1,...,a_4` be distinct nonzero complex numbers and choose `e_i in {1,...,6}` with `sum e_i = 0 mod 7`. Let `C` be the smooth projective normalization of

`y^7 = product_{i=1}^4 (x^2-a_i)^{e_i}`.

The cover `C -> P^1_x` is connected and has eight fully ramified branch points, with each `e_i` occurring twice. Infinity is unbranched by the sum condition. Riemann–Hurwitz gives `g(C)=18`. The quotient by the commuting involution `tau(x,y)=(-x,y)` is

`B=C/tau: y^7 = product_{i=1}^4 (z-a_i)^{e_i}`, `z=x^2`.

This quotient is a connected cyclic-seven cover of `P^1` with four branch points and has genus six. Since both quotient curves have genus zero as the base of their cyclic-seven maps, their nontrivial `C_7` parts are their full `H^1`. The primitive `F=Q(zeta_7)` ranks are `6` for `C` and `2` for `B`; hence the `tau`-anti-invariant part of `H^1(C)` has `F`-rank four. This is an explicit way to obtain an algebraic rank-four projector from a larger cyclic-seven primitive part.

## Hodge signature of the anti-invariant factor

For `j=1,2,3`, put

`S_j = sum_{i=1}^4 frac(j e_i/7)`.

The congruence `sum e_i=0 mod 7` makes every `S_j` an integer. Each summand is strictly between zero and one, so `S_j in {1,2,3}`.

Chevalley–Weil gives the dimension of the `j`-eigenspace of holomorphic forms on `C` as

`h^{1,0}(C)_j = -1 + 2 S_j`,

because each exponent occurs twice. On the quotient `B`, it is

`h^{1,0}(B)_j = -1 + S_j`.

The invariant subspace of `tau` is the pullback of `H^1(B)`, so subtraction gives

`h^{1,0}(H^1(C)^-) _j = S_j`,
`h^{0,1}(H^1(C)^-) _j = 4-S_j`.

Thus the anti-invariant rank-four piece has Hodge dimensions `(1,3)`, `(2,2)`, or `(3,1)` at every embedding pair. It never has a pure `(4,0)` or `(0,4)` type.

## Signature gate

For the fixed `E=Q(zeta_7+zeta_7^{-1})` rank-six orthogonal structure, the half-spin signature required by the Spin(2,4) factor is `(2,2)` at the distinguished real place and pure `(4,0)` or `(0,4)` at each of the two compact places. The explicit anti-invariant projector above cannot satisfy the compact-place requirement, regardless of the exponent vector. Therefore this natural paired-branch construction does not provide the needed rank-four carrier.

The signature requirement follows from the real half-spin representation. external reference #112, Theorem I.3 supplies the rank-four spin-piece lower bound, while Theorem I.4 separately requires an algebraic correspondence; neither is used to assert that this curve yields one.

## Scope and next obligation

This excludes only curves of the displayed form, with equal branch exponents on the two points paired by `x -> -x`, and the resulting `tau`-anti-invariant primitive projector. It does not exclude different exponent-pairing lifts, other finite groups, larger curve families with additional projectors, or other Pryms. It constructs no map from fixed `T(S0)` to the equalizer and no nonzero external cycle.

**NEXT_MINIMAL_OBLIGATION:** any further cyclic-seven symmetry candidate must alter the branch monodromy or involution eigenspace so that a rank-four projector has pure Hodge type at the compact places; independently, an algebraic correspondence from the fixed `S0` into the equalizer remains necessary.

**Goal:** `ACTIVE / OPEN`. Fixed `S0` and all other research lanes are unchanged. No exhaustive search, Lean/CAS, or heavy computation was performed. Source: external reference #112 v1, Theorems I.3–I.4: [非公開の参照先は省略]
