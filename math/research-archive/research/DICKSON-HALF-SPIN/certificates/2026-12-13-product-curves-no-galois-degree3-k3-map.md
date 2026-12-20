# DICKSON-HALF-SPIN / no Galois degree-three map from carrier product to K3

**Status:** if `g(C),g(D) >= 4`, no dominant rational map
`C x D --> S` of Galois degree three exists for a smooth projective K3
surface `S`. Thus, for the conditional half-spin carriers of genus at least
twelve, the remaining degree-six split-base-change case cannot arise from a
Galois cubic map `C+ x C- --> S0`. A non-Galois cubic map and all larger map
degrees remain OPEN.

## Proof

Suppose `p:C x D --> S` is dominant and its function-field extension is
Galois cyclic of degree three. The product `C x D` is minimal of general
type. Its order-three deck birational automorphism therefore extends to a
regular automorphism `tau`. The quotient has function field `C(S)`; quotient
singularities are rational, so its invariants equal those of the K3:
```
q((C x D)/<tau>)=0,   p_g((C x D)/<tau>)=1.
```

An order-three automorphism of a product of curves of genus at least two
preserves the two factors: it cannot swap them because its image in the
factor-permutation group `S2` has order dividing both three and two. Write
`tau=(alpha,beta)`. The invariant part of
`H^1(O_C) + H^1(O_D)` is zero, so each factor's quotient by its order-three
action has genus zero, and both `alpha` and `beta` act nontrivially.

For a cyclic triple cover `C -> P1` with `r` fully ramified branch points,
Riemann--Hurwitz gives `g(C)=r-2`. For either nontrivial character of
`C3`, the Chevalley--Weil formula gives the dimension of its eigenspace in
`H^{1,0}(C)` as
```
m_j = -1 + sum_{i=1}^r < -j e_i/3 >,
```
up to replacing `j` by `-j`, where each local exponent `e_i` is 1 or 2.
Every summand is either `1/3` or `2/3`; the sum is an integer because
`sum e_i == 0 (mod 3)`. Hence
```
m_j >= r/3 - 1 = (g(C)-1)/3.
```
For `g(C)>=4` this implies `m_j>=1` for both nontrivial characters. The
same holds for `D`. The invariant subspace of
`H^{2,0}(C x D)=H^{1,0}(C) tensor H^{1,0}(D)` has dimension
```
m_1(C)m_2(D) + m_2(C)m_1(D) >= 2,
```
since a tensor is invariant precisely when its two characters multiply to
the trivial character. This contradicts the quotient's `p_g=1`.

## Consequence for the fixed base-change route

For a split base change `Y=C+ x C- -> X=P1_x x P1_t`, the preceding
odd-degree certificate gives
```
[C(Y):C(X)] = 2 [C(Y):C(S0)].
```
The product-curve degree-two obstruction rules out base-change degree four
when both carrier genera are at least two. If the base-change degree is six,
the induced map `Y --> S0` has degree three. The argument above rules out
the Galois cyclic case for `g(C±)>=4`, including the conditional
half-spin-carrier range `g(C±)>=12`.

It does not rule out a non-Galois degree-three map, a map of degree at least
four, a non-base-change producer, or the required nonzero projection to the
specified half-spin/equalizer component. The full G3 goal remains OPEN.

## Provenance

- Fixed quadratic extension and odd-degree factorization: local certificate
  `2026-12-13-odd-degree-basechange-nonsplitting.md`.
- Degree-two product-to-K3 obstruction: local certificate
  `2026-12-13-product-curves-no-degree2-k3-map.md`.
- Conditional carrier genera: local certificate
  `2026-12-12-halfspin-carrier-genus-irregularity-bound.md`.
- Chevalley--Weil eigenspace dimensions are the standard cyclic-cover
  formula; the same formula and conventions are derived in
  `math/hodge/s6/reports/2026-12-10-alt-ag-001-curve-interface-audit.md`.
- No computation or Lean run. internal workspace review for this persistent Goal was
  consumed earlier as `FAILED_UNCONFIRMED` and was not repeated. The fixed
  target, G2, S6 research, support-complex, Hodge-S2, a separate project, and active Goal are
  unchanged. No withdrawn OpenAI result is used.
