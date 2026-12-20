# Composite degree-six pencils on the cyclic-14 carriers are excluded

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** if a degree-six function on either explicit cyclic-14 carrier has a nontrivial compositum index with the degree-14 coordinate, its degree-six pencil is impossible. The birational-compositum case remains open; the gonality range is unchanged.

## Fixed covers and quotient curves

Let `C` be either genus-26 carrier in
`2026-12-13-cyclic14-twisted-two-carriers.md`, with cyclic Galois map
`x:C→P1` of degree 14 and function field `L=C(C)`. Write `σ` for a generator
of its cyclic deck group. The quotient

`Q=C/<σ^7>`

has degree two from `C` and degree seven to `P1`. Its smooth model has equations

- `Q+ : w^7=∏(x−a_i)^{(1,1,1,1,5,5)}`;
- `Q- : w^7=∏(x−a_i)^{(6,6,6,2,3,5)}`.

For `Q-`, take `w=y_-^2/∏_{i=1}^4(x−a_i)` to reduce the exponents modulo 7.
Each exponent vector is prime to 7 entrywise, has sum divisible by 7, and has
six finite branch values. Thus infinity is unramified and Riemann--Hurwitz
gives `2g(Q±)−2=−14+6·6=22`, so `g(Q±)=12`.

## The quotients have no degree-three maps

Suppose `h:Q±→P1` has degree three. Its pencil is unique: two distinct
degree-three pencils either have the same function field, or their product
map is birational, in which case Castelnuovo--Severi gives
`g(Q±)≤(3−1)^2=4`, contradicting `g(Q±)=12`.

The cyclic order-seven deck group therefore preserves this unique pencil and
acts on its target. The target action cannot be trivial, since then `h`
would factor through the degree-seven quotient coordinate and its degree
would be divisible by seven. Hence the target action has order seven. After
changing the target coordinate, its generator acts by multiplication by a
primitive seventh root `ζ_7^k`, `1≤k≤6`. In the function field of
`w^7=∏(x−a_i)^{e_i}`, the character-`k` eigenspace is `w^k C(x)`, so
`h=w^kR(x)`.

Write `s=∑e_i/7`, which is 2 for `Q+` and 4 for `Q-`. There are seven
unramified points over infinity, and `w` has pole order `s` at each. A pole
of `R` at any ordinary finite value, or failure of `R` to vanish to order at
least `ks` at infinity, would give at least seven poles of `h`; both are
impossible for degree three. Thus all poles of `R` lie among the six branch
values. Put `b_i=max(0,−ord_{a_i}R)`. Since `div(R)` has degree zero,
`∑b_i≥ks`.

At the unique point over `a_i`, `ord(w)=e_i` and `ord(x−a_i)=7`. If
`ρ_i` is the least positive residue of `k e_i mod 7`, up to
`floor(k e_i/7)` denominator orders at that branch value cost no poles;
the next costs `7−ρ_i`, and each later order costs seven. Therefore a lower
bound for `deg(h)` is the sum of the `m_k` smallest costs `7−ρ_i`, where
`m_k=ks−∑floor(k e_i/7)=∑ρ_i/7`.

The complete finite table is:

| quotient | `k` | residues `(ρ_i)` | `m_k` | lower bound for `deg(h)` |
|---|---:|---|---:|---:|
| `Q+` | 1 | `(1,1,1,1,5,5)` | 2 | 4 |
|  | 2 | `(2,2,2,2,3,3)` | 2 | 8 |
|  | 3 | `(3,3,3,3,1,1)` | 2 | 8 |
|  | 4 | `(4,4,4,4,6,6)` | 4 | 8 |
|  | 5 | `(5,5,5,5,4,4)` | 4 | 8 |
|  | 6 | `(6,6,6,6,2,2)` | 4 | 4 |
| `Q-` | 1 | `(6,6,6,2,3,5)` | 4 | 5 |
|  | 2 | `(5,5,5,4,6,3)` | 4 | 7 |
|  | 3 | `(4,4,4,6,2,1)` | 3 | 7 |
|  | 4 | `(3,3,3,1,5,6)` | 3 | 7 |
|  | 5 | `(2,2,2,3,1,4)` | 2 | 7 |
|  | 6 | `(1,1,1,5,4,2)` | 2 | 5 |

Every lower bound is greater than three. Hence neither quotient `Q±` has a
degree-three map to `P1`.

## Degree-six function on the original curve

Suppose `f:C→P1` has degree six and set `M=C(x,f)⊂L`. Since `L/C(x)` is
Galois cyclic of degree 14, `[L:M]` divides 14. Since `C(f)⊂M`, it also
divides `[L:C(f)]=6`. Thus

`[L:M] ∈ {1,2}`.

If `[L:M]=2`, the intermediate field is the fixed field of the unique
order-two subgroup `<σ^7>`. Then `f` descends to a degree-three map
`Q=C/<σ^7>→P1`, which was just excluded. Therefore a degree-six function,
if one exists, must satisfy

`C(x,f)=L`.

In that remaining case the map `(x,f):C→P1×P1` is birational onto its image.
The Castelnuovo--Severi bound is then `g(C)≤(14−1)(6−1)=65`, which does
not contradict `g(C)=26`; no conclusion is claimed for this case.

## Consequences and limits

- This excludes only degree-six pencils whose compositum with `x` has index
  two; it does **not** exclude degree six or change
  `gon(C±)∈{4,6,7,8}`.
- The remaining degree-six question is the birational-compositum case
  `C(x,f)=C(C)`.
- No new consequence is obtained for the Chen--Martin degree-three screen:
  its residual gonality-six stratum remains open.
- This is a curve-map screen only. It constructs no cycle on
  `S0×C+×C-` and leaves G3/G4 `OPEN`.
- Fixed `S0`, other research lanes, and the consumed internal workspace status are
  unchanged. No broad curve search, CAS, Lean run, or internal workspace retry was used.
