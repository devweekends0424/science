# Non-Galois quartic normal-closure representation gate

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `GROUP-INVARIANT-ONLY-SCREEN INCONCLUSIVE / NON-GALOIS QUARTIC OPEN`.

This note checks whether the (q,p_g) invariant argument for Galois
degree-four maps extends directly to a non-Galois degree-four map from a
product of high-genus curves to the fixed K3. It does not. Each possible
non-Galois transitive group has nontrivial irreducible representations
with vectors fixed by a point stabilizer but no vectors fixed by the full
group. Consequently, the quotient identities (q=0,p_g=1), by themselves,
do not contradict large (q,p_g) on the product intermediate cover.

## Normal-closure setup

Suppose (f:Y=C\times D\dashrightarrow S_0) is a dominant rational map of
degree four with non-Galois function-field extension. Let (X\to S_0) be a
normalization in its Galois closure, with group (G) acting transitively
on four sheets. For a point stabilizer (H\subset G), the intermediate
quotient (X/H) is birational to (Y). The non-Galois transitive
subgroups of (S_4), up to conjugacy in their degree-four actions, are:

| G | H | nontrivial irreducible complex representation V | dim V^H | dim V^G |
|---|---|---|---:|---:|
| S4 | S3 | standard representation [3,1] | 1 | 0 |
| A4 | C3 | standard 3-dimensional representation | 1 | 0 |
| D8 | reflection C2 | standard 2-dimensional representation | 1 | 0 |

The regular transitive groups C4 and V4 give Galois extensions and are
excluded from this non-Galois list.

## Why quotient invariants do not force a contradiction

For a finite quotient with rational quotient singularities, the relevant
invariant spaces satisfy

`H^1(X,O_X)^G = H^1(S0,O_S0) = 0`,

`H^2(X,O_X)^G = H^2(S0,O_S0) = C`,

while (H^i(X,O_X)^H=H^i(Y,O_Y)) birationally. The table exhibits a
representation (V) with (V^H\ne0) and (V^G=0) in every non-Galois
case. Arbitrarily many copies of (V) can therefore contribute
point-stabilizer invariants to the intermediate quotient while contributing
no full-group invariants. At the level of abstract representations, one
can have

`H^1(X,O_X) = V^(q(Y))`,

`H^2(X,O_X) = 1_G direct_sum V^(p_g(Y)-1)`,

which has (G)-invariants of dimensions (0,1) and (H)-invariants of
dimensions (q(Y),p_g(Y)), respectively. This is a representation-theory
model only; it is not claimed to arise from a surface or a cover.

For (g(C),g(D)\ge12), the product has

`q(Y)=g(C)+g(D) >= 24`,

`p_g(Y)=g(C)g(D) >= 144`.

These large intermediate invariants alone do not contradict the K3
invariants of the Galois quotient. A proof must use more than the abstract
character multiplicities—for example, geometric constraints on the
ramification divisor and canonical bundle formula for (X\to S_0) and
(X\to Y), or a construction of a cover satisfying those constraints.

## Scope and next obligation

- Galois degree-four product maps from genera-at-least-12 factors:
  excluded by `2026-12-13-product-curves-no-galois-degree4-k3-map.md`.
- Non-Galois normal-closure group types: reduced to `S4`, `A4`, and `D8`.
- Obstruction from only (q,p_g) quotient invariants and subgroup
  representations: unavailable; the displayed representations block that
  inference.
- Existence or nonexistence of an actual non-Galois quartic map to fixed
  (S_0): `OPEN`.
- Any algebraic cycle with nonzero fixed half-spin projection: `OPEN`.

The next minimal geometric obligation on this route is to constrain the
branch and ramification data of the Galois-closure surface so the
point-stabilizer quotient can be the given product (C\times D), while the
full quotient is the frozen (S_0). No such data or map are constructed
here. The full Goal remains ACTIVE / OPEN; fixed (S_0) and all other
research lanes are unchanged.

## Provenance

- The preceding Galois-only exclusion is recorded in
  `2026-12-13-product-curves-no-galois-degree4-k3-map.md`.
- The transitive subgroup list and representations are checked directly
  from the degree-four actions of (S_4,A_4,D_8); no geometric existence
  is inferred from them.
- No computation, Lean/CAS, curve search, or withdrawn OpenAI theorem was
  used. internal workspace remains `FAILED_UNCONFIRMED`; its one attempt for this
  persistent Goal was already consumed and was not repeated.
