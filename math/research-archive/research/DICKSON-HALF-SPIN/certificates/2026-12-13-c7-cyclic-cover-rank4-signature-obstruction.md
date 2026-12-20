# DICKSON-HALF-SPIN / cyclic degree-seven rank-four signature obstruction

**Track:** `DICKSON-HALF-SPIN / CONSTRUCTION-FIRST-001`  
**Status:** the full primitive `C_7`-isotypic curve source of `F`-rank four cannot have the required half-spin signatures; the external algebraic cycle remains `OPEN`.  
**Relation to prior note:** this extends the six-branch, genus-zero candidate obstruction to all cyclic degree-seven covers whose full primitive part has `F`-rank four. The earlier certificate is preserved unchanged.  
**internal workspace:** the one local-review allowance for this persistent Goal was consumed as `FAILED_UNCONFIRMED`; not rerun.

## Fixed signature requirement

Here `E=Q(zeta_7+zeta_7^{-1})`, `F=Q(zeta_7)`, and `dim_E T(S0)=6`. The real quadratic form on the rank-six `E`-space has signature `(2,4)` at the distinguished real place and is definite at the other two. Under `Spin(2,4) ~= SU(2,2)`, a half-spin module of `F`-rank four has Hodge dimensions `(2,2)` at the distinguished place; at a compact real place the weight-one type is pure, `(4,0)` or `(0,4)`. Consequently, across representatives `j=1,2,3` of the conjugate embedding pairs of `F`, the eigenspace dimensions must consist of exactly one `2` and two values in `{0,4}`. Replacing an eigenspace by its conjugate sends `h_j` to `4-h_j`, preserving this requirement.

This requirement is the real-place half-spin signature calculation for the fixed cubic field. It is not imported as an `n=7` example from external reference #112; that preprint's explicit six-branch list is for `n in {5,8,10,12}`. Its Theorem I.4 still requires an algebraic correspondence as a separate hypothesis.

## Rank formula for a cyclic seven-cover

Let `C -> B` be a connected cyclic degree-seven cover of a smooth projective curve of genus `g`, with `r` branch points. Since 7 is prime, every branch point is fully ramified. For any nontrivial character of `C_7`, the eigenspace dimension in `H^1(C,Q)⊗C` is

`2g - 2 + r`.

This follows from the Euler characteristic of the corresponding rank-one local system on `B` punctured at the `r` branch points. The invariant part is `H^1(B)`, so the full primitive part has `F=Q(zeta_7)` rank `2g-2+r`. Setting this equal to four gives exactly

`(g,r) = (0,6), (1,4), (2,2), (3,0)`.

For the branch exponents `e_i in {1,...,6}`, the product relation is `sum_i e_i = 0 mod 7`. Chevalley–Weil gives, up to replacing `j` by `-j`,

`h_j = g - 1 + sum_i frac(j e_i/7)`.

The signature condition is invariant under that convention change.

## Exclusion of the four cases

### `g=0, r=6`

Write `sum_i e_i=7R`, let `k=# {i:e_i>=4}`, and let `ell=sum_i floor(3e_i/7)`. Then

`h_1=R-1`, `h_2=2R-k-1`, `h_3=3R-ell-1`.

Since each `h_j` must be in `{0,2,4}`, `R` is `1`, `3`, or `5`.

- `R=1`: `sum e_i=7` forces `k=0`; hence `h_2=1`, impossible.
- `R=3`: `h_1=2`, so `h_2,h_3` must be pure, in `{0,4}`. From `h_2=5-k`, one needs `k=5` or `k=1`. These force respectively `(4,4,4,4,4,1)` with `ell=5,h_3=3`, or `(6,3,3,3,3,3)` with `ell=7,h_3=1`. Both fail.
- `R=5`: `h_1=4`; `h_2=9-k` can be in `{0,2,4}` only if `k=5`, which is impossible because five exponents at least 4 and one at most 3 sum to at most 33, not 35.

### `g=1, r=4`

Write `sum e_i=7R`. Here `h_1=R`, and `R in {1,2,3}`. Because every eigenspace must have dimension in `{0,2,4}`, necessarily `R=2`, so `sum e_i=14` and `h_1=2`. Let `k=# {i:e_i>=4}`. Then `h_2=4-k`; since the remaining two places must be pure, `h_2` must be 0 or 4. Thus `k=4` or 0. If `k=4`, the sum is at least 16; if `k=0`, it is at most 12. Both contradict 14.

### `g=2, r=2`

The branch exponents are complementary modulo 7. Their fractional parts sum to 1 for every nontrivial character, so `h_j=(g-1)+1=2` for all three representatives. This has three mixed places, not one.

### `g=3, r=0`

The cover is unramified. For every nontrivial character the holomorphic eigenspace has dimension `g-1=2`, so again all three places are mixed.

Thus none of the four possibilities for a full primitive `F`-rank-four cyclic-seven-cover piece has the required half-spin signature.

## Scope and next obligation

This excludes a cyclic degree-seven curve only when its entire primitive `C_7`-isotypic part is the proposed rank-four `F` piece. It does **not** exclude a rank-four idempotent inside a larger primitive part when additional commuting endomorphisms split it, noncyclic covers, or other curve constructions. It does not construct or rule out the required algebraic correspondence from fixed `S0` to the equalizer.

**NEXT_MINIMAL_OBLIGATION:** if retaining a cyclic-seven source, exhibit an explicit larger cover and an algebraic idempotent splitting a rank-four `F` factor with the required signatures; otherwise choose a different explicitly defined curve source. In either case, separately prove the nonzero algebraic map from fixed `T(S0)` into the specified equalizer. Representation theory alone does not supply it.

**Goal:** `ACTIVE / OPEN`. Fixed `S0` is unchanged. No exhaustive curve search, Lean/CAS, or heavy computation was used. Source context: external reference #112 v1, Theorem I.3 and I.4, and Theorem II.1's six-branch examples only for `n=5,8,10,12`: [非公開の参照先は省略]
