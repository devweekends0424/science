# Gonality bounds for the explicit cyclic-14 carriers

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `DEGREE_2_3_5_EXCLUDED / DEGREE_8_UPPER_BOUNDS_PROVED / EXACT_GONALITY_UNKNOWN`. The degree-three and degree-five exclusions are proved in the addendum `2026-12-14-cyclic14-no-trigonal-pentagonal-maps.md`. Each gonality lies in `{4,6,7,8}`; this does not prove gonality 7 or 8.

Let the branch points `a_1,...,a_6` be distinct over `C`, and use the curves `C+`, `C-` defined in `2026-12-13-cyclic14-twisted-two-carriers.md`. Their cyclic degree-14 maps to `P^1` are given by `x`, and both have genus 26.

## Degree-eight maps

For `C+`, set `w=y_+^2`. Then `w^7=∏_{i=1}^6(x-a_i)^{e_i}` with `e=(1,1,1,1,5,5)`. The map `C+ -> D+` to the normalization of this equation has degree 2. The function

`h+ = w / ((x-a_5)(x-a_6))`

on `D+` has poles of order 2 at the points over `a_5` and `a_6`: there `ord(w)=5` and `ord(x-a_i)=7`. At each of the seven points over infinity, `ord(w)=-2` and each `ord(x-a_i)=-1`, so `h+` has order zero. There are no other poles. Thus `deg(h+)=4`; its composite with `C+ -> D+` has degree 8.

For `C-`, with exponents `e-=(13,13,13,9,3,5)`, define

`h- = y_- / ((x-a_1)(x-a_2)(x-a_3)(x-a_4))`.

At the six finite branch points its pole orders are respectively `1,1,1,5,0,0`, since `ord(y_-)=e_i` and `ord(x-a_i)=14`. There are fourteen points over infinity; at each, `ord(y_-)=-4` and each `ord(x-a_i)=-1`, so `h-` has order zero. It has no other poles. Hence `deg(h-)=8`.

Consequently `gon(C+)≤8` and `gon(C-)≤8`.

## Exclusion of degree two

Neither carrier has a degree-two map to `P^1`. Suppose such a map and the cyclic degree-14 map `x` were independent. Castelnuovo--Severi would give

`g(C±) ≤ (2-1)(14-1)=13`,

contrary to genus 26. If the maps are dependent, the degree-two map's involution fixes `x`, so it is the unique order-two subgroup of the cyclic deck group. Its quotient has genus 12: it is the cyclic degree-seven cover with six fully ramified finite branch points, and Riemann--Hurwitz gives `2g-2=-14+6·6=22`. This quotient is not `P^1`, again a contradiction.

Thus `gon(C±)≥3`. The subsequent prime-pencil argument excludes degrees 3 and 5, so the combined bounds are `gon(C±)∈{4,6,7,8}`. Degrees 4, 6, and 7 remain open, as does whether either gonality is 8.

## Consequence for the fixed-target obstruction

Chen--Martin, Proposition 1.5, says: for positive-genus curves `C1,C2`, if `gon(C1)=d`, `g(C1)>(d-1)(e-1)`, and `gcd(d,e)=1`, there is no degree-`e` dominant rational map `C1×C2` to a surface with `q=0`. In the current proved range `{4,6,7,8}`, only `d=7` is odd; for `e=4`, `26>3(7-1)=18` and `gcd(7,4)=1`. Thus a degree-four dominant map from the product is excluded if at least one factor has gonality seven. The sharper degree-three/four case split is in `2026-12-14-cyclic14-prop15-degree3-4-residual.md`. Exact gonality is not established, and no claim is made about other carriers or non-graph cycles.

The target `S0` has `q=0` as a K3 surface, but this note does not identify any candidate product map with a correspondence in `CH^2(S0×C+×C-)_Q`. In particular, the obstruction applies only if the map degree and dominance hypotheses are actually met.

## Provenance and status

- Carrier equations and genus computations: `2026-12-13-cyclic14-twisted-two-carriers.md`.
- Chen--Martin, “Rational maps from products of curves to surfaces with `p_g=q=0`”, Proposition 1.5: https://w3.impa.br/~olivier.martin/paper4.pdf.
- The earlier attempted claim `gon(C±)∈{7,8}` is withdrawn: its uniqueness/descent step for an arbitrary minimal pencil was not proved. No uniqueness of a gonal pencil is used here.
- The later degree-three/five exclusion uses uniqueness only for a hypothetical prime-degree 3- or 5-pencil, proved by Castelnuovo--Severi; it does not assert uniqueness of a minimal pencil of arbitrary degree.
- Chen--Martin's Proposition 1.5 specialization is refined in `2026-12-14-cyclic14-prop15-degree3-4-residual.md` using the now-proved gonality range.
- No broad curve search, large computation, Lean run, or internal workspace review was performed. For the persistent Goal, the internal workspace review allowance was already consumed and its status remains `FAILED_UNCONFIRMED`.
- Fixed `S0`, the active Goal, S6 research, support-complex, Hodge-S2, and a separate project are unchanged.

**Next minimal obligation:** determine the exact gonality of one of these two specific genus-26 curves (or find another fixed carrier with a proved odd gonality satisfying Chen--Martin's bound), without assuming pencil uniqueness. Even that would only close the stated rational-map obstruction; it would not construct the G3 algebraic cycle.
