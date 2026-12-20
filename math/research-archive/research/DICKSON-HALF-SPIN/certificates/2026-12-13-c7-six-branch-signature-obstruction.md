# DICKSON-HALF-SPIN / six-branch cyclic 7-cover signature obstruction

**Track:** `DICKSON-HALF-SPIN / CONSTRUCTION-FIRST-001`  
**Status:** one explicit rank-four carrier route is obstructed; the external cycle remains `OPEN`.  
**internal workspace:** the single local-review allowance for this persistent Goal was already consumed as `FAILED_UNCONFIRMED`; not rerun.

## Candidate

Consider a connected cyclic degree-seven cover

`C -> P^1`, `y^7 = product_{i=1}^6 (x-a_i)^{e_i}`,

with six distinct branch points, `e_i in {1,...,6}`, and infinity unbranched. Thus
`sum_i e_i = 7r`. Since every branch point is fully ramified, Riemann–Hurwitz gives

`2g(C)-2 = -14 + 6*6 = 22`, hence `g(C)=12`.

The quotient has genus zero, so all of `H^1(C,Q)` is primitive for `C_7`; its `F=Q(zeta_7)` rank is `24/6=4`. This is therefore the smallest direct cyclic-7 curve candidate with exactly the half-spin carrier rank required by the `m=6` route.

## Necessary signature

For `E=Q(zeta_7+zeta_7^{-1})`, there are three real places. The fixed K3-type structure has signature `(2,4)` at one place and is negative definite at the other two. The complex half-spin module has Hodge dimensions `(2,2)` over the distinguished real place; at each compact real place its weight-one type is pure, `(4,0)` or `(0,4)`. Thus, for representatives `j=1,2,3` of the conjugate pairs of embeddings of `F`, the three eigenspace dimensions must comprise one `2` and two values in `{0,4}`. Reversing the character convention replaces each value by `4-h_j`, so this test is convention-independent.

This is the direct `Spin(2,4)` / compact-`Spin(6)` signature calculation; it is not a claim that the cyclic-cover examples in external reference #112 include `n=7`. That paper's explicit six-branch classification is for `n in {5,8,10,12}` and its Theorem I.4 remains conditional on an algebraic correspondence.

## Chevalley–Weil exclusion

Put

`h_j = -1 + sum_i frac(j e_i/7)`,

where `frac` is the fractional part. Depending on the eigenspace convention this is either `h^{1,0}` or its conjugate dimension; the required set `{0,2,4}` is invariant under `h -> 4-h`.

Write `sum_i e_i=7r`, let `k=# {i:e_i>=4}`, and set `ell=sum_i floor(3e_i/7)`. Then

`h_1=r-1`, `h_2=2r-k-1`, and `h_3=3r-ell-1`.

The target signature forces `h_1 in {0,2,4}`, so `r in {1,3,5}`.

- If `r=1`, then `sum e_i=7` forces all `e_i<=3`, hence `k=0` and `h_2=1`, which is not allowed.
- If `r=3`, then `h_1=2`; therefore `h_2` and `h_3` must both lie in `{0,4}`. From `h_2=5-k`, this requires `k=5` or `k=1`. For `k=5`, the sum 21 forces `(4,4,4,4,4,1)` up to order, giving `ell=5` and `h_3=3`. For `k=1`, it forces `(6,3,3,3,3,3)` up to order, giving `ell=7` and `h_3=1`. Both fail.
- If `r=5`, then `h_1=4`. But `h_2=9-k` with `0<=k<=6`; it cannot be `0` or `2`, and it could equal `4` only if `k=5`. Five exponents at least 4 and one at most 3 have sum at most 33, contradicting `sum e_i=35`.

Thus no such six-branch cyclic degree-seven cover has the required half-spin signature. The argument uses only the explicit Chevalley–Weil formula and a three-case integer analysis; no enumeration or heavy computation was used.

## Scope and next obligation

This excludes only the full primitive `F`-rank-four piece of a cyclic degree-seven cover of `P^1` with six fully ramified branch points and infinity unbranched. It does not exclude covers with more branch points and a selected rank-four idempotent, noncyclic covers, other curve constructions, or the existence of the required `S0 x C_+ x C_-` cycle.

**NEXT_MINIMAL_OBLIGATION:** either construct a rank-four `F`-projector from a different explicitly specified curve with the required compact-place/pure and distinguished-place `(2,2)` signatures, or abandon cyclic-7 six-branch carriers. In either case, separately construct the algebraic correspondence from fixed `S0` into the equalizer; Hodge representation data alone does not discharge that condition.

**Goal:** `ACTIVE / OPEN`. No target surface or other research lane was changed. No Lean/CAS, exhaustive curve search, or external theorem asserting Hodge algebraicity was used. The relevant source, external reference #112 v1, states Theorem I.4's algebraic-correspondence hypothesis and lists the `n=5,8,10,12` six-branch cases: [非公開の参照先は省略]
