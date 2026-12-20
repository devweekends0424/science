# Branch-line symmetries do not add automorphisms of the test cyclic covers

**Date:** 2026-12-14   
**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `BRANCH_PRESERVING_AUTOMORPHISMS=DECK_GROUP / FULL_AUT_UNKNOWN`  
**Scope:** the explicit test branch set `(0,1,2,3,4,5)` and automorphisms preserving its displayed degree-14 map. This is not a classification of the full abstract automorphism groups.

## Branch-line stabilizer

Let `S={0,1,2,3,4,5}` in `P1_C`. A Mobius transformation preserving `S` induces a permutation of its six points. Its values at `0,1,2` determine it uniquely. Since all three image values are finite, write it as

```text
m(x)=(A*x+B)/(C*x+1).
```

There are `6*5*4=120` ordered distinct triples for `(m(0),m(1),m(2))`. Solving the three linear equations and checking the remaining three values gives exactly

```text
identity:       x -> x
reflection:     x -> 5-x.
```

Equivalently, a reproducible exact enumeration over `Q` loops over the 120 triples, solves for `(A,B,C)`, rejects a zero denominator on `S`, and retains a map only if its image of `S` is `S`. The retained permutations are `(0,1,2,3,4,5)` and `(5,4,3,2,1,0)`.

## Lifting condition for the cyclic covers

For a cyclic cover `y^14=prod_i (x-i)^{e_i}`, an automorphism lifting a branch-line Mobius map with permutation `pi` must conjugate the deck generator to its `u`-th power for some unit `u mod 14`. Comparing local monodromy at the six branch points gives the necessary condition

```text
e_i = u * e_{pi(i)} (mod 14) for every i.
```

For the reflection `pi(i)=5-i`:

- `C+`, `e+=(1,1,1,1,5,5)`: indices `i=0` and `i=2` force respectively `u=3` and `u=1 (mod 14)`, a contradiction.
- `C-`, `e-=(13,13,13,9,3,5)`: indices `i=0` and `i=2` force respectively `u=11` and `u=3 (mod 14)`, a contradiction.

Thus neither nontrivial branch-line symmetry lifts to either displayed cover. Among automorphisms that preserve the displayed degree-14 maps, only the cyclic deck transformations remain. Consequently, quotients built from subgroups of these branch-preserving automorphisms are already covered by the existing deck-subgroup quotient obstruction; the reflection supplies no additional quotient candidate.

## Scope limits and G3 status

- Branch-set stabilizer in `PGL2(C)`: order two, explicitly listed.
- Lift of the reflection to either displayed cyclic cover: excluded by local monodromy.
- Automorphisms not preserving the displayed degree-14 maps: `UNKNOWN`; this certificate does not rule them out.
- Abstract isomorphism between the two curves, non-quotient supports, and arbitrary cycles: not addressed.
- Fixed-carrier binding, period-level `gamma`, and positive G3/G4 witnesses remain `UNKNOWN` / `OPEN`; the tuple is still `TEST_ONLY`.

The exact finite check has 120 rational candidate triples; it is not a broad curve search. No CAS package, Lean, heavy computation, or internal workspace retry was used. The persistent Goal and fixed `S0` are unchanged; internal workspace remains `FAILED_UNCONFIRMED` with its allowance consumed.

## Dependencies

- `certificates/2026-12-14-g3-cyclic14-test-pair.md` (branch tuple and exponent vectors).
- `certificates/2026-12-14-g3-cyclic14-diagonal-quotient-not-k3.md` (all subgroups of the deck-product group fail to give a K3 quotient).
- Standard local-monodromy description of cyclic covers and uniqueness of a Mobius map from three point images.
