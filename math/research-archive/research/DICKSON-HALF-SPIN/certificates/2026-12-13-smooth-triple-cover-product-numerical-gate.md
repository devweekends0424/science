# DICKSON-HALF-SPIN / numerical gate for a finite smooth triple-cover producer

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** if a product of curves admits a finite smooth degree-three morphism to the fixed K3, its rank-two Tschirnhausen bundle has the Chern numbers and cohomology listed below. These conditions do not obstruct all high-genus products and do not apply directly to a merely rational map or a singular intermediate cover. No such finite morphism is constructed.

## Conditional setup

Let `C,D` be smooth projective curves of genera `g,h`, and assume there is a
finite flat degree-three morphism

`f:X=C×D -> S0`

with `X` smooth and the frozen `S0` a smooth K3 surface. In characteristic
zero, the trace splits

`f_* O_X = O_S0 ⊕ E`,

where `E` is the rank-two traceless/Tschirnhausen summand in the convention
of Garbagnati--Penegini. Put

`χ=(g-1)(h-1)=χ(O_X)`.

## Chern-number calculation

For a smooth triple cover, Miranda's formulas as recorded in
Garbagnati--Penegini, Proposition 2.6, give

`χ(O_X)=3χ(O_S0) + (1/2)c1(E)^2 - c2(E)`,

`K_X^2=3K_S0^2 - 4c1(E)·K_S0 + 2c1(E)^2 - 3c2(E)`.

Since `χ(O_S0)=2`, `K_S0=0`, and `K_X^2=8(g-1)(h-1)=8χ`, these become

`χ = 6 + (1/2)c1(E)^2 - c2(E)`,

`8χ = 2c1(E)^2 - 3c2(E)`.

Solving the two linear equations yields the necessary values

`c1(E)^2 = 10χ + 36`,

`c2(E) = 4χ + 24`.

The Bogomolov discriminant expression is then

`4c2(E)-c1(E)^2 = 6χ+60 > 0`

for `g,h>=2`; this sign alone gives no contradiction to the existence of a
stable rank-two bundle.

## Cohomology required of the bundle

The direct-sum decomposition of `f_*O_X` and the K3 equalities
`q(S0)=0`, `p_g(S0)=1` imply

`h1(S0,E)=q(X)=g+h`,

`h2(S0,E)=p_g(X)-1=gh-1`,

`h0(S0,E)=0`.

The last equality follows also from connectedness: `h0(O_X)=1` and
`h0(O_S0)=1`. Riemann--Roch gives
`χ(E)=χ(O_X)-χ(O_S0)=χ-2`, consistent with these dimensions.

Consequently, any proposed *finite smooth* triple-cover construction from
the product must provide a rank-two bundle on this exact fixed `S0` with
these Chern data and cohomology, together with a valid Miranda triple-cover
algebra structure. Matching only the numerical invariants is not sufficient
to construct the cover.

## Limits and relevance

- This is a necessary invariant gate for finite flat covers with smooth
  total space. It does not show that such covers exist.
- A rational generically finite map `C×D --> S0` may resolve to a morphism
  with exceptional curves and then have a singular finite Stein factor.
  The smooth-cover formulas above cannot be applied to it without resolving
  the singularities and tracking the correction terms.
- The Galois cyclic degree-three case is separately obstructed by
  `2026-12-13-product-curves-no-galois-degree3-k3-map.md`; this bundle gate
  was derived to test possible finite non-Galois covers only.
- Neither a map, a cycle in `CH^2(S0×C×D)`, nor the required nonzero
  half-spin/equalizer projection follows from these numerical conditions.

## Provenance

Primary source: Garbagnati--Penegini, “Triple covers of K3 surfaces,”
*Nagoya Mathematical Journal* 248 (2022), Proposition 2.6 and the split
non-Galois discussion, [Cambridge Core](https://www.cambridge.org/core/journals/nagoya-mathematical-journal/article/triple-covers-of-k3-surfaces/503DD5B819E0D2DB94AF8CA7156BBDC6), DOI `10.1017/nmj.2022.15`. The paper classifies Galois covers and gives non-Galois examples; it does not assert nonexistence of non-Galois degree-three maps from products to this fixed `S0`.

The displayed Chern numbers and cohomology dimensions are direct
substitutions from that proposition and Künneth on `C×D`. No computation,
CAS, Lean, or cover construction was performed. internal workspace review for this
persistent Goal was already consumed and was not called again. Fixed `S0`,
S6 research, support-complex, Hodge-S2, a separate project, and the live Goal are unchanged.
