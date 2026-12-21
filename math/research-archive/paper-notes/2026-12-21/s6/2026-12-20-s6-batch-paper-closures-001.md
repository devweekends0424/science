# S6 Lean batch: paper closures without runner integration

Scope: exact paper-level proofs for small items in the saved 200-item S6
batch. The read-only HDD ledger, Lean sources, checker, and AutoFA state were
not modified. No Lean, checker, AutoFA, CAS, or coefficient scan was run.

## Source binding

- Exact statements inspected in `04_B1_leray.lean`, `11_B2_ncd.lean`,
  `17_B2_cover.lean`, and `19_B2_nonzero_test.lean`.
- Their ledger rows remain `未着手`; this memo records mathematical arguments,
  not accepted Lean receipts or canonical ledger transitions.

## B1-036 — compact-support duality on an oriented surface

Claim at the stated scope: for a connected, finite-type, oriented real
2-manifold `C` and a finite-rank local system `L` over a field `k`,

`Hom_k(H_c^2(C,L), k) ≅ H^0(C,L^*)`.

Proof: Poincaré duality with local coefficients and the orientation identifies
`H_c^2(C,L)` with `H_0(C,L)`. The latter is the coinvariant space of a fiber
under monodromy. Its algebraic dual is the invariant subspace of the dual
fiber, which is exactly `H^0(C,L^*)`. Finite rank makes these spaces finite
dimensional and identifies the canonical dual without a topological dual
completion. The orientation system is trivial by the stated orientation.

Status: `EXACT_PROVED` on paper under these hypotheses; not Lean-verified.
This does not replace ordinary `H^2` by compactly supported `H_c^2`.

## B2-009 — three coordinate hyperplanes

Take `U = C^3 \ ( {x_1=0} ∪ {x_2=0} ∪ {x_3=0} )`. Then `U=(C^*)^3`, which
deformation retracts onto the real torus `T^3`. Its rational cohomology ring
is the exterior algebra on three degree-one generators. Therefore
`dim_Q H^2(U,Q)=binom(3,2)=3`.

Status: `EXACT_PROVED` on paper for this explicitly stated complement; not
Lean-verified.

## B2-068 — nonzero `H^1` despite zero `H^0`

Let `C=P^1 \ {0,1,∞}`, homotopy equivalent to a wedge of two circles. Over
`Q`, choose a rank-one local system whose monodromy on the two free generators
is `2` and `2`; the third puncture has inverse product monodromy `1/4`.
The invariants are zero because either generator acts by `2 != 1`. The cellular
cochain complex has `C^0=Q`, `C^1=Q^2`, and differential
`v ↦ ((2-1)v,(2-1)v)=(v,v)`. Thus `H^0=0` and
`dim_Q H^1=2-1=1`.

Status: `EXACT_PROVED` as the requested concrete counterexample; not
Lean-verified.

## B2-086 — empty support versus nonempty support with zero sections

The empty space has `H^0(∅,L)=0`. A nonempty control is `E=S^1` with a rank-one
local system of monodromy `-1`: its global sections are the invariant vectors
of `-1`, hence also zero. The first vanishing is due to empty support; the
second is due to monodromy. Therefore the equality of the two `H^0` values
does not identify the geometric case.

Status: `COUNTERCERTIFICATE` to any inference that `H^0(E,L)=0` implies
`E=∅`; not Lean-verified.

## Deliberately not counted

B2-097 remains open. The inspected comment says “coordinate axes” but does not
bind whether these are coordinate hyperplanes or codimension-two lines, nor
specify the ambient cohomology theory and coefficients. The hyperplane
calculation for B2-009 cannot be transferred to that ambiguous target.

## Integration and effect on Goal

These arguments close only the listed abstract paper claims. No claim here
asserts a completed formal batch, a checker pass, an AutoFA proof run, a
fixed-product cycle, or nonvanishing of `W`. The authoritative 200-item ledger
still records 177 proved and 23 unstarted. The persistent Goal remains active;
S6-MAIN/R5 remains BLOCKED / 0/1. Next useful step: obtain an exact, approved
formalization scope and source/target type for one paper-closed item, or bind
the ambiguous B2-097 statement to its original geometric carrier.
