# Low-degree norm factors that can split over the cyclic-14 carrier field

**Date:** 2026-12-14   
**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `ABELIAN-BASECHANGE-GALOIS-FILTER-PROVED / NO-POSITIVE-FACTOR`  
**Scope:** necessary group-theoretic filter for degree-at-most-four factors over the test-pair base field; it does not construct a norm polynomial or exclude other supports.

## Fields and statement

For the explicit cyclic-14 test pair, let

```text
F0 = C(a,b),
K = C(C+ x C-),
Gal(K/F0) = C14 x C14.
```

Let `f in F0[z]` be an irreducible separable polynomial of degree at most
four, let `L/F0` be its splitting field, and put

```text
H = Gal(L/(L intersect K)) <= G = Gal(L/F0).
```

The irreducible factors of `f` over `K` are exactly the `H`-orbits on the
roots of `f`. Since `L intersect K` is abelian over `F0`, the quotient
`G/H` is abelian and therefore

```text
[G,G] <= H.
```

Consequently, if the commutator subgroup `[G,G]` acts transitively on the
roots, then `f` remains irreducible over `K`.

## Degree-by-degree consequence

- Degree two: `G=C2`, and splitting over `K` is possible exactly when the
  discriminant square class is killed in `K*/K*2`.
- Degree three: `G=C3` or `S3`. For `C3`, the splitting field has degree
  three, coprime to `[K:F0]=196`, so `L intersect K=F0`. For `S3`,
  `[G,G]=A3=C3` acts transitively. Thus an irreducible cubic remains
  irreducible over `K`.
- Degree four: the transitive subgroups of `S4` are `C4`, `V4`, `D4`,
  `A4`, and `S4`. The derived groups of `A4` and `S4` are transitive on
  four roots, so those cases remain irreducible over `K`. Only the
  `C4`, `V4`, or `D4` cases can possibly become reducible over `K` by
  this criterion. They are candidates only: the actual intersection
  `L intersect K` still has to be determined.

For a separable norm polynomial `Q` of degree at most four over `F0`,
factor it first over `F0`. Any non-invariant selected factor over `K` must
come from a quadratic factor whose discriminant class lies in the
base-change square-class kernel, or from a quartic factor with Galois group
`C4`, `V4`, or `D4`. An `F0`-factor that stays irreducible over `K` is
invariant under `Gal(K/F0)` and cannot by itself supply the desired
non-invariant component.

## Relevance to the Padé route

The already audited test-pair quartic for `B0=z+a+b` has geometric group
`S4`; its selected-component route is excluded by the
transitive-derived-subgroup criterion. The distinct quartic for
`B0=z+a^2` is also already proved irreducible over the actual carrier field,
but this note makes no claim about its Galois group. Both candidate outcomes
agree with their candidate-specific certificates. The forced-section norm's
residual cubic also cannot split over the degree-196 abelian carrier
extension; its rational-section factors are separately non-dominant.

Thus the next possible low-degree Padé candidate is not an arbitrary new
coefficient choice. It must first exhibit either (i) a quadratic factor
whose explicit discriminant is in the known four-class square-base-change
kernel, or (ii) a quartic factor with one of the three listed solvable
transitive Galois groups and a nontrivial factorization over the actual
carrier field. Only then does it make sense to test the component
verticality criterion, exact component trace, dominance, and the same-cycle
rank-four/equalizer projection.

## Proof

Because `K/F0` is Galois, the factorization of `f` over `K` is controlled by
the subgroup `H` above. The intersection `L intersect K` is Galois over
`F0` and is a subextension of the abelian extension `K/F0`; hence
`G/H=Gal((L intersect K)/F0)` is abelian. The commutator subgroup of `G`
lies in `H`. Thus each `[G,G]`-orbit is contained in an `H`-orbit; if
`[G,G]` is transitive, then `H` is transitive as well.

For degree three, the only transitive groups are `C3` and `S3`. In the
cyclic case, the intersection degree divides both three and 196, so it is
one. In the symmetric case, `A3` is transitive. For degree four, the
standard classification of transitive subgroups of `S4` gives the five
groups listed above; `A4` has derived group `V4`, regular on four letters,
and `S4` has derived group `A4`, also transitive. The derived subgroups of
`C4`, `V4`, and `D4` are not transitive, so this argument does not decide
those cases. This proves exactly the stated necessary filter.

## Limits and gate status

- Abelian-base-change factor filter for degrees at most four: `PROVED`.
- Existing `S4` quartics and irreducible cubic norms: `REMAIN IRREDUCIBLE`
  over the test-carrier field under the stated bindings.
- A new `C4`, `V4`, or `D4` quartic norm with a non-invariant factor:
  `NOT CONSTRUCTED`.
- A new quadratic factor whose discriminant is in the Kummer kernel:
  `NOT CONSTRUCTED`.
- Component dominance, nonzero component trace, fixed-carrier binding,
  and G4 projection: `OPEN`.
- Positive G3/G4 witnesses: unchanged at `0/2`; the active Goal is not
  completed.

This is a finite group-theoretic deduction from the displayed field
extension and degree bound. No new denominator search, CAS/Lean run, heavy
computation, or internal workspace retry was performed.

## Dependencies

- `certificates/2026-12-14-g3-pade-quartic-s4-exclusion.md`
- `certificates/2026-12-14-g3-residual-cubic-abelian-basechange-gate.md`
- `certificates/2026-12-14-g3-quadratic-splitting-squareclass-finite-test.md`
- `certificates/2026-12-14-g3-selected-factor-trace-formula.md`
- `certificates/2026-12-13-g3-selected-factor-vertical-derivation-test.md`

The cyclic-14 pair remains test-only and is not bound to the fixed external
carriers. The persistent internal workspace review remains consumed as
`FAILED_UNCONFIRMED`; it was not repeated. Fixed `S0`, S6 research,
support-complex, Hodge-S2, and a separate project are unchanged. No withdrawn OpenAI
theorem is used.
