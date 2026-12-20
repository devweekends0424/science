# DICKSON-HALF-SPIN / dominant-surface reduction for the external cycle

Status: proved necessary geometric reduction for the requested G3 cycle. It does not construct the required surface or cycle.

## Fixed target and typed cycle

Let S be the fixed projective Dickson K3 surface S0, with simple transcendental Hodge structure T(S). Let C+ and C- be the fixed smooth projective curve carriers with the prescribed half-spin projectors, and put Y=C+×C-. A class in CH^2(S×Y)_Q acts degree-preservingly
\[
\Gamma_*:H^2(S,Q)\longrightarrow H^2(Y,Q).
\]
The requested condition is that the projected map from T(S) to the compatible half-spin mixed summand is nonzero.

## Proposition: any successful cycle has a component dominant on both surfaces

Suppose \Gamma in CH^2(S×Y)_Q has nonzero projected action on T(S) to that half-spin summand. Then some irreducible surface component Z of a cycle representing \Gamma has both projections
\[
Z\to S,\qquad Z\to Y
\]
dominant. Since both source and target have dimension two, both maps are generically finite.

### Proof

Write a cycle representative as a rational linear combination of irreducible surfaces Z_i, and resolve the normalization of each Z_i to a smooth projective surface D_i. The two projections induce morphisms
\[
p_i:D_i\to S,\qquad g_i=(f_{i,+},f_{i,-}):D_i\to C_+\times C_-.
\]
The correspondence from Z_i acts as \((g_i)_*(p_i)^*\), with the multiplicity normalized by the generically finite map from D_i to Z_i.

A nonzero projected Hodge map out of T(S) is nonzero on H^{2,0}(S): T(S) is simple, so the kernel of any nonzero Hodge morphism from T(S) is zero. If p_i is not dominant, its image is a curve or a point. In the curve case the action factors through restriction to a curve, whose H^{2,0} is zero; in the point case it also kills H^{2,0}. Such a component cannot contribute to the nonzero H^{2,0} target component. Therefore at least one contributing p_i is dominant.

Likewise, if g_i has image of dimension at most one, its push-pull on a holomorphic two-form factors through a curve (or a point) and has zero H^{2,0} output. It cannot contribute to the nonzero half-spin H^{2,0} component in H^1(C_+)⊗H^1(C_-). Thus at least one contributing g_i is dominant. Selecting a component with nonzero contribution gives both dominances. ∎

## Pairing formula and construction target

For such a component D with maps p:D→S and f±:D→C±, its cycle is the pushforward of [D] under (p,f+,f-), up to its rational multiplicity. For \alpha in H^2(S), u in H^1(C+), and v in H^1(C-), the mixed Künneth coefficient is determined by
\[
\int_{C_+\times C_-} (g_*p^*\alpha)\smile(u\boxtimes v)
=
\int_D p^*\alpha\smile f_+^*u\smile f_-^*v .
\]
Hence the minimal geometric producer is a smooth projective surface D with generically finite maps to both S0 and C+×C-, for which this pairing, after the fixed half-spin projectors, is nonzero on T(S0). A formal Hodge isomorphism or a correspondence only between the Hodge structures does not furnish D.

If C± are chosen as curves in A± carrying the rank-four F-subspaces U±, the maps f± induce Albanese homomorphisms Alb(D)→J(C±) and therefore carry the required U± factors into H^1(D). This is a necessary interface for that carrier choice; no such D or pair of maps is currently constructed.

## What the monodromy obstruction does and does not rule out

The separate Prym Poincare-route obstruction rules out a map from that reconstructed relative Prym compactification to a fixed abelian variety. It does not rule out the dominant-surface correspondence above: D need not be a subvariety of that Prym compactification, and the two maps to C± are not supplied by a map from the Prym to A+×A-.

## Literature applicability gate

- Buskin's theorem concerns rational Hodge isometries between the full H^2 of two projective K3 surfaces. It does not by itself algebraize a Hodge map T(S0)→H^1(C+)⊗H^1(C-) or construct the required D. An application would first need a second K3 with the exact rational Hodge isometry and an algebraic bridge from that K3 to the fixed curve product.
- Paranjape's explicit Prym construction is for the desingularized double plane branched along six lines; its transcendental quadratic space has rank six over Q. The fixed S0 has rank_Q T=18. Thus this particular theorem does not bind to S0 by a rational Hodge isometry; a cubic-field restriction-of-scalars construction would need a separate algebraic correspondence and is not supplied by Paranjape.
- No theorem above is used to claim the requested cycle exists. The withdrawn OpenAI paper is not used.

## Exact remaining G3 obligation

Construct one smooth projective surface D and generically finite maps
\[
p:D\to S_0,\qquad (f_+,f_-):D\to C_+\times C_-
\]
whose displayed cup-pairing matrix has nonzero projection to the specified half-spin mixed summand; then take the pushforward of [D] and verify its projected action. This is a concrete necessary form for a successful cycle, not a proof of existence or a general obstruction.

internal workspace review remains FAILED_UNCONFIRMED; the persistent-task allowance was already consumed and was not retried.
