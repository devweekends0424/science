# The explicit cyclic-14 carriers have no maps of degree three or five to P1

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `DEGREE_3_AND_5_EXCLUDED / EXACT_GONALITY_UNKNOWN`. For the two genus-26 carriers `C+`, `C-` in `2026-12-13-cyclic14-twisted-two-carriers.md`, there are no degree-three or degree-five morphisms to `P1`. Combined with the previous degree-two exclusion and degree-eight maps, each gonality lies in `{4,6,7,8}`. No exact gonality is claimed.

## 1. A prime-degree pencil would be cyclic-equivariant

Let `C` be a smooth curve of genus 26 with a cyclic degree-14 Galois map
`x:C->P1`. Suppose `f:C->P1` has prime degree `p` equal to 3 or 5.

If two degree-`p` maps defined distinct pencils, their common factor has degree one because `p` is prime; hence their product map is birational onto its image. Castelnuovo--Severi then gives

`g(C) <= (p-1)^2`,

contrary to `26>16`. Thus the degree-`p` pencil, if it exists, is unique. Every deck automorphism `sigma` of `x` preserves that pencil and induces an automorphism `alpha` of its target `P1`.

The image of the order-14 cyclic deck group in `PGL2` has order `m|14`. Its kernel has order `14/m` and fixes `f`; therefore `14/m` divides `deg(f)=p`. Since `p` is 3 or 5 and coprime to 14, the kernel is trivial and `m=14`. After a coordinate change on the target, `alpha(z)=zeta_14^k z` for a primitive exponent `k∈{1,3,5,9,11,13}`. Consequently

`f(sigma(P))=zeta_14^k f(P)`.

For `C:y^14=prod_i (x-a_i)^{e_i}`, the eigenspace of character `k` in `C(C)/C(x)` is `y^k C(x)`. Hence `f=y^kR(x)` for a rational function `R`.

## 2. Pole-degree lower bound

Write `S=sum_i e_i` and `s=S/14`; for these two carriers `s=1` or `4`, respectively, and there are 14 unramified points above infinity. If the degree of `f` is at most 5, `R` can have no pole at a nonbranch finite value (its pullback contributes at least 14 poles), and `f` can have no pole at infinity (a pole there contributes at least 14). Thus all poles of `R` are at the six branch values, and its order at infinity must be at least `ks`. If `b_i=max(0,-ord_{a_i}R)`, the divisor-degree relation for `R` gives

`sum_i b_i >= ks`.

At the unique point over `a_i`, `ord(y)=e_i` and `ord(x-a_i)=14`. Its contribution to the pole divisor of `f` is

`c_i(b_i)=max(14 b_i-k e_i,0)`.

Put `r_i` equal to the least positive residue of `k e_i mod 14`. Up to `floor(k e_i/14)` denominator orders at `a_i` cost no poles; each next order costs `14-r_i`, and further orders cost 14 each. Therefore a lower bound for `deg(f)` is obtained by summing the `m_k` smallest first-excess costs `14-r_i` (and, if necessary, subsequent costs 14), where

`m_k = ks - sum_i floor(k e_i/14) = (sum_i r_i)/14`.

The equality is integral because `14|S`.

For the displayed exponent vectors, the finite calculation is:

| carrier | `k` | residues `r_i` | `m_k` | lower bound for `deg(f)` |
|---|---:|---|---:|---:|
| `C+`, `(1,1,1,1,5,5)` | 1 | `(1,1,1,1,5,5)` | 1 | 9 |
|  | 3 | `(3,3,3,3,1,1)` | 1 | 11 |
|  | 5 | `(5,5,5,5,11,11)` | 3 | 15 |
|  | 9 | `(9,9,9,9,3,3)` | 3 | 15 |
|  | 11 | `(11,11,11,11,13,13)` | 5 | 11 |
|  | 13 | `(13,13,13,13,9,9)` | 5 | 9 |
| `C-`, `(13,13,13,9,3,5)` | 1 | `(13,13,13,9,3,5)` | 4 | 8 |
|  | 3 | `(11,11,11,13,9,1)` | 4 | 10 |
|  | 5 | `(9,9,9,3,1,11)` | 3 | 13 |
|  | 9 | `(5,5,5,11,13,3)` | 3 | 13 |
|  | 11 | `(3,3,3,1,5,13)` | 2 | 10 |
|  | 13 | `(1,1,1,5,11,9)` | 2 | 8 |

All lower bounds exceed 5, contradicting the assumed degree. Therefore neither curve has a degree-three or degree-five map to `P1`.

## 3. Gonality and fixed-target consequence

The previous certificate excludes degree two and constructs degree-eight maps, so

`gon(C+), gon(C-) ∈ {4,6,7,8}`.

For graph candidates, Chen--Martin Proposition 1.5 gives a sharper conditional screen than odd gonality alone: degree-three maps are excluded if either gonality is 4, 7, or 8, so only the stratum where both are 6 remains; degree-four maps are excluded if either gonality is 7. The exact checks and limitations are recorded in `2026-12-14-cyclic14-prop15-degree3-4-residual.md`. This does not exclude other map degrees, general cycles, or determine either gonality.

## Provenance and limits

- Exponent vectors and cyclic degree-14 maps: `2026-12-13-cyclic14-twisted-two-carriers.md`.
- Degree-two exclusion and degree-eight maps: `2026-12-13-cyclic14-carrier-gonality-bounds.md`.
- Chen--Martin source and criterion specialization: `2026-12-13-nongalois-quartic-gonality-obstruction.md`.
- Exact degree-three/four case split for the current gonality range: `2026-12-14-cyclic14-prop15-degree3-4-residual.md`.
- The only finite arithmetic is the twelve-row residue table shown above. No broad curve search, CAS, Lean, large computation, or new internal workspace call was used. The persistent Goal's internal workspace attempt remains consumed as `FAILED_UNCONFIRMED`.
- The fixed `S0`, its carriers and other research lanes are unchanged. G3 remains open.

**Next minimal obligation:** determine whether either specific carrier has gonality 7, or whether both have gonality 6, to settle the remaining degree-four or degree-three graph-map branches respectively. This would only screen those graph candidates; it would not construct the G3 algebraic cycle.
