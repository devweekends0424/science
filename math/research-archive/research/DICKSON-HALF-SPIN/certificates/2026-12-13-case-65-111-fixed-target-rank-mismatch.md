# DICKSON-HALF-SPIN / external reference 65 and 111 fixed-target transfer gate

Status: the K3 surfaces constructed in external reference #65, and catalogued in #111,
cannot be identified with the fixed target S0 by a rational Hodge isomorphism
of transcendental structures: their stated transcendental-rank upper bound is
at most 12, while the frozen S0 has rank_Q T=18. This excludes direct transfer
of their all-powers result by identifying the surfaces. It does not rule out
using their abelian varieties or curve correspondences as auxiliary sources,
and does not rule out other geometric correspondences to S0.

## Fixed target data

The frozen target is

`S0: y^2=x^3+x+1+(x+2)D7(t)`

with stipulated `rank_Q T(S0)=18` and
`E=Q(zeta_7+zeta_7^{-1})`, `rank_E T(S0)=6`.

## What the papers actually cover

external reference #65, Theorem A, constructs K3 surfaces `S_{t,u}` from products of
curves `C_t x C_u` for `(k,n)=(4,5),(4,7),(6,7),(6,11)`. Its displayed
Weierstrass models are

- `Y^2=X^3+8X^2-4 beta(q)X` for `k=4`;
- `Y^2=X^3-3X+beta(q)+2` for `k=6`.

The same theorem states generic transcendental ranks `8,12,12,20`,
respectively, and diagonal ranks `6,9,9,15`. Its Section 3 gives the upper
bounds and exact generic/diagonal ranks for these families. In particular,
for the two degree-seven data `(4,7)` and `(6,7)`, the stated rank upper bounds
are 12 and 12; specialization cannot increase the transcendental rank above
the family upper bound. The diagonal cases have rank 9 generically.

external reference #111 describes itself as a census of these cyclic Dickson K3 families
and states the same product construction/rank data. It does not assert that
the fixed rank-18 S0 is one of the `S_{t,u}` models. The rank mismatch alone
precludes such an identification at the level of rational transcendental
Hodge structures.

## Consequence for the active construction

Theorem C of #65 proves the rational Hodge conjecture for finite products of
its specified `S_{t_i,t_j}` surfaces and source abelian varieties. That result
cannot be transferred to S0 merely by naming S0 a Dickson K3 or by sharing the
real multiplication field: a transfer requires an actual algebraic
correspondence or a proven identification, neither of which follows from the
paper's stated K3 family theorem. The rank mismatch rules out the direct
surface-identification route.

The paper's abelian varieties `B_t` and fixed determinant carrier `P` remain
potential auxiliary objects. To use them for this Goal one would still need a
specific algebraic cycle on `S0 x B_t x B_u` (or a typed algebraic
correspondence into an applicable carrier) whose equalizer/half-spin
projection is nonzero. The papers' cycle on their own K3 source does not by
itself supply that S0 factor.

## Decision

- `S0 = S_{t,u}` by rational Hodge isometry: `OBSTRUCTED` by rank.
- Direct import of #65/#111 all-powers HC for S0: `NOT JUSTIFIED`.
- Auxiliary use of their abelian/curve factors: `OPEN`.
- Fixed-target external half-spin cycle and nonzero projection: `OPEN`.
- No Hodge-conjecture resolution or novelty claim is made.

## Sources

1. external reference #65, “Fixed determinant quotients and Hodge classes on products
   of four Dickson K3 families,” Theorem A, §§2–3, and Theorem C:
   [非公開の参照先は省略]
2. external reference #111, “A census of cyclic Dickson K3 families with real
   multiplication,” Theorem 1–2 and §1.2:
   [非公開の参照先は省略]

Both are external reference preprints (the #111 page labels it not peer reviewed). The
statements above are a source-scope audit, not independent verification of
every theorem in those manuscripts. The withdrawn OpenAI paper is not used.

No code, Lean, CAS, or heavy computation was run. No S6 research, support-complex,
Hodge-S2, or a separate project artifact or Goal was changed. Persistent-task internal workspace review
remains `FAILED_UNCONFIRMED`; its one-per-task allowance was already consumed
and was not repeated.
