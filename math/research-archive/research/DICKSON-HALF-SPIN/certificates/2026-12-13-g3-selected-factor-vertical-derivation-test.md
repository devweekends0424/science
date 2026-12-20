# A selected norm factor with zero vertical numerator cannot dominate the fixed K3

**Track:** `CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `SELECTED_FACTOR_VERTICALITY_TEST_PROVED / POSITIVE_FACTOR_OPEN`  
**Fixed target:** `S0: y^2=F(x,D7(t))`.

## Setup

Use the rational-graph setup over the fixed carrier function field `K=C(B)`:

```
x=a+z, t=b+z^m,
F_m=F(a+z,D7(b+z^m)),
D=partial_z-partial_a-m z^(m-1) partial_b,
Q=A^2-F_m B0^2,
R=B0 D(A)-A D(B0).
```

Assume `A,B0` are coprime, `Q` is squarefree and nonconstant, and factor
`Q=ell product_i Qi` over `K`, with each `Qi` monic irreducible. For a factor
`Qi` define `Si=Q/(ell Qi)` and `Ki=K[z]/(Qi)`. The graph component is used on
the open set where `B0 != 0`, with `y=A/B0`.

## Componentwise verticality criterion

The derivation fixes `x,t` and satisfies

```
B0 D(Q)-2 A R=2 Q D(B0).
```

Modulo `Qi`, squarefreeness gives

```
D(Q)=ell Si D(Qi)  (mod Qi),
B0 ell Si D(Qi)=2 A R  (mod Qi).
```

Consider a component that could dominate `S0`. Then `A` and `B0` are nonzero
in `Ki`: `B0=0` is outside the graph open, and `A=0` would force `y=0`, whose
image lies in the curve `S0 intersect {y=0}`. Since `ell Si` is also nonzero
in `Ki`, the displayed identity proves the equivalence

```
R=0 in Ki  <=>  D(Qi)=0 in Ki.
```

If these equivalent conditions hold, `D` descends to a derivation on `Ki`,
so it is tangent to the reduced component. It is nonzero because `D(z)=1`,
but it fixes `x,t,y=A/B0`. Thus the component-to-`S0` map has a nonzero
generic tangent vector in its kernel and is not dominant between surfaces.
It cannot be a G3 support component.

Therefore every selected factor that could contribute to a positive G3
cycle must pass the exact first test

```
R mod Qi != 0 in Ki
```
(equivalently `D(Qi) mod Qi != 0`). Passing this test is only necessary: the
component trace, dominance of both projections, the mixed Kunneth class, and
the algebraic curve-projector and full rational `F`-equalizer nonvanishing
must still be proved on that same component.

## Relation to existing candidates

- The constant ordinate `y=3i` example is already excluded because every
  component maps into a curve on `S0`.
- The degree-four Padé norm with `B0=z+a^2` is irreducible over the actual
  carrier field by `2026-12-14-g3-pade-quartic-s4-exclusion.md`; it has no
  selected factor to which this reducible-factor test applies.
- The invariant-denominator theorem
  `2026-12-13-g3-invariant-denominator-pade-components-zero.md` is a special
  family where every graph component is non-dominant. This criterion also
  applies to reducible norms with `D(B0) != 0`.

No new denominator or factor is asserted to exist here.

## Gate accounting

| Item | State |
|---|---|
| Exact component identity from the selected-factor trace formula | `PROVED` |
| Zero vertical numerator implies component non-dominance | `PROVED` |
| Necessary first test for any positive selected component | `R mod Qi != 0` |
| A concrete factor passing the test and dominating both fixed targets | `OPEN` |
| Component trace and projected equalizer nonvanishing | `OPEN` |
| Positive G3/G4 witnesses | `0/2` |
| Candidate reduction percentage | `UNKNOWN` (no fixed denominator) |

## Dependencies and provenance

- Selected-factor trace formula and degree identity:
  `2026-12-13-g3-selected-factor-trace-interface.md`.
- Fixed-target support dominance criterion:
  `2026-12-14-g3-dominant-support-correspondence-criterion.md`.
- Fixed-target transcendental Hodge simplicity:
  `2026-12-14-k3-transcendental-hodge-simplicity.md`.
- Proof uses derivations in finite separable function fields and the graph
  support geometry; no computation, CAS, Lean, curve search, or heavy run was
  used.
- No withdrawn OpenAI theorem is used. The persistent Goal remains active;
  S6 research, support-complex, Hodge-S2, and a separate project are unchanged. The single
  internal workspace review remains consumed as `FAILED_UNCONFIRMED` and was not repeated.

## Next minimal obligation

Apply `R mod Qi != 0` to a concrete reducible norm over the actual fixed `K`,
then prove that the same factor maps dominantly to `S0` and `B`. Only after
those checks should its component trace and prescribed equalizer projection
be evaluated. A newly chosen coefficient family without an explicit
mathematical reason is not a candidate certificate.
