# The fixed x-fiber cyclic-seven Prym pairs all have the wrong half-spin type

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Status:** `ALL_PAIRS_IN_THIS_FIBERWISE_PRYM_FAMILY_TYPE_OBSTRUCTED`\
**Fixed target:** frozen `S0`, unchanged. **Test pairs:** none selected.

## Fixed geometric family

For `x != -2`, write the fixed surface fiber as

```text
y^2=(x+2)(D7(t)+q(x)),
q(x)=x^2-2x+5-9/(x+2).
```

Over `C`, after rescaling `y`, the fiber is `D_q: w^2=D7(t)+q`, where
`q=q(x)`. Restrict to the nonempty open set where `q^2 != 4`, so the fiber
and the elliptic curve below are smooth. Using `t=v+v^(-1)` gives the
degree-two model

```text
X_q: w^2=v^7+v^(-7)+q.
```

It admits the degree-seven map to

```text
E_q: eta^2=u^3+q*u^2+u,
u=v^7, eta=u*w.
```

The function `u` on `E_q` has divisor `2P-2O`, with `P=(0,0)`. Thus the
cyclic cover `X_q -> E_q` has branch exponents `2,5 mod 7`, independently of
`q`. Riemann--Hurwitz gives `g(X_q)=7`, and the connected norm Prym
`P_q=ker(Nm)^0` has dimension `7-1=6`; its rational first cohomology is
rank two over `F=Q(zeta_7)`.

## Hodge type, uniform in q

For each nontrivial character `j=1,...,6` of the deck group, the
Chevalley--Weil formula over the elliptic base gives

```text
h^(1,0)_j(X_q/E_q)
  = g(E_q)-1 + <2j/7> + <5j/7>
  = 0 + 1 = 1,
```

because `5j` is congruent to `-2j` modulo seven. The invariant part is
`H^1(E_q)`; the Prym is exactly the sum of the six nontrivial character
spaces. Therefore for every allowed `q`, each complex embedding of `F` has
Hodge multiplicities `(1,1)` on `H^1(P_q)`.

For any two allowed fixed fibers `q_1,q_2`, including a repeated fiber,
`P_(q_1) x P_(q_2)` has `F`-rank four and multiplicity `(2,2)` at every
complex embedding. The period-derived half-spin carriers required by the
fixed real signatures instead have `(2,2)` at the distinguished pair and
complementary extreme types `(4,0)` / `(0,4)` at each compact pair. Since an
`F`-Hodge isomorphism preserves the embedding-labelled Hodge multiplicities,
no such pair of Pryms is isomorphic to either required carrier. Equality of
rank and the distinguished-place type does not change this obstruction.

The permitted operations in the carrier interface do not repair the pair.
An `F`-stable Hodge projector on this rank-four product has image Hodge
multiplicities bounded by `(2,2)` at each embedding, so its image cannot have
the required compact-place multiplicity four in one Hodge direction. A
rank-one weight-zero twist of type `(a,-a)` at an embedding changes the two
types `(1,0),(0,1)` of each Prym to `(1+a,-a),(a,1-a)`. Both remain effective
weight-one types only for `a=0`; hence a nontrivial allowed twist cannot turn
the balanced pair into a pure compact-place carrier. The theorem's twist
between two already-valid carriers may reverse pure orientations, but it
does not create the missing purity here.

## Exact scope

This closes only the route formed by taking the degree-seven Kummer Prym
`P_q` from a single fixed `x`-fiber and using a product of two such factors
as the rank-four half-spin carrier. It does not rule out other covers or
Pryms derived from `S0`, a non-product subquotient of a larger geometric
construction, or any direct algebraic cycle on the fixed target. It adds no
G3/G4 witness and makes no claim about general nonexistence.

## Gate update

| Item | State |
|---|---|
| Smooth open `q^2 != 4` and fixed-fiber cover | `PROVED` by the displayed equations |
| Degree, branch exponents, Prym dimension | `PROVED` by the divisor and Riemann--Hurwitz calculation |
| Prym type `(1,1)` at every embedding for every allowed q | `PROVED` by Chevalley--Weil; independent of q |
| Any pair of these Pryms equals a required period carrier | `OBSTRUCTED` by the compact-place Hodge numbers |
| Other fixed-`S0` geometric carrier constructions | `OPEN` |
| Fixed-target G3 algebraic cycle and its nonzero equalizer action | `OPEN` |

Dependencies: `[internal reference omitted]`
for the explicit `x=0,1` construction, and
`[internal reference omitted]` for the
required period-carrier types. This report generalizes the same fiber and
Chevalley--Weil argument to the full smooth parameter open; it does not
recompute unrelated certificates. No computation, Lean/CAS, Goal mutation,
secondary review system retry, or external publication was performed. Other lanes and frozen
`S0` are unchanged.
