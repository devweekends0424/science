# Exponent-preserving branch stabilizer of the asymmetric fixed-critical cover

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Status:** `DECK_NORMALIZER_HAS_NO_EXTRA_BASE_SYMMETRY / PERIOD_IDENTIFICATION_OPEN`\
**Fixed target:** frozen `S0`, unchanged.\
**Scope:** one exact curve only, the asymmetric `C` in
`2026-12-21-fixed-critical-curve-halfspin-type-reduction.md`.

## Finite exact calculation

Let `a=c1=2 cos(pi/7)`, so
`a^3+a^2-2a-1=0`. The branch points are represented exactly in
`K=Q[a]` by

```text
c1=a, c2=a^2-2, c3=-a^2-a+1,
c4=a^2+a-1, c5=2-a^2, c6=-a.
```

The exponent vector is `(1,5,5,1,1,1)`. An automorphism normalizing the
deck group can send its generator to the `u`-th power for
`u in (Z/14)^*`. The local monodromy multiset has four entries `1` and two
entries `5`. To preserve that multiset, multiplication by `u` must preserve
`{1,5}` with those multiplicities. Of the units, only `u=1` does so:
`u=5` sends `5` to `11 mod 14`, and every other unit sends `1` outside
`{1,5}`. Therefore any normalizing automorphism induces a base Möbius map
that fixes the exponent-five pair `{c2,c3}` as a set.

There are exactly `2!*4!=48` permutations of the six branch points
preserving that pair. Each possible Möbius map is uniquely determined by
the images of `c1,c2,c3`. The attached script constructs that map over the
exact cubic field `K` using rational arithmetic modulo the minimal
polynomial, then checks its values at all six points. It reports:

```text
tested exponent-preserving permutations: 48
PGL2 stabilizer permutations: [(0, 1, 2, 3, 4, 5)]
```

Thus the only base Möbius map in the deck-group normalizer is the identity.
The kernel of the action on the quotient `C/<delta>=P1` is the deck group,
so

```text
N_Aut(C)(<delta>) = <delta>.
```

The deck group acts by scalars on each primitive character; its involution
`delta^7` acts as `-1` on the `Phi_14` summand and does not split its
rank-four `F`-space into two nonzero eigenspaces. Hence no additional
projector arises from an automorphism normalizing this displayed cyclic
cover.

## Evidence boundary

This excludes only extra automorphisms that normalize the displayed
cyclic-order-14 deck subgroup. It does **not** prove that the full
automorphism group of the genus-26 curve equals the deck group: an
automorphism not normalizing `<delta>` is not tested. It also does not
exclude non-geometric Hodge endomorphisms or prove that the primitive
`F`-Hodge structure is irreducible. Consequently it does not establish a
period isomorphism with the fixed half-spin module and gives no G3 cycle.

| Obligation | State |
|---|---|
| Unit action on the local exponent multiset | `PROVED: u=1 only` |
| Exponent-preserving PGL2 stabilizer | `PROVED BY EXACT 48-CASE CHECK: identity only` |
| Deck normalizer | `PROVED: N=<delta>` |
| Full automorphism group / Hodge irreducibility | `OPEN` |
| Fixed half-spin period identification | `OPEN` |
| Fixed-target algebraic G3 correspondence | `OPEN` |

## Reproducibility

Exact source:
`checks/2026-12-21-cyclic14-branch-stabilizer.py`.
Command: `python3 [internal reference omitted]`.
The only enumeration is 48 permutations; no numerical approximations or
large computation are used. The exact arithmetic is in the basis
`1,a,a^2` with reduction by `a^3=-a^2+2a+1`.

No Goal mutation, secondary review system retry, external publication, or change to `S0`,
S6-MAIN, support-complex, HODGE-0A, or QUARTA was made.
