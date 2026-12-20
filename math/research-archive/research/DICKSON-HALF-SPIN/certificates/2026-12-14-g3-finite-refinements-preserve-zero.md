# Finite refinements preserve the zero action of this common-cover correspondence

**Track:** `DICKSON-HALF-SPIN-MAIN` / `CERTIFICATE-RECONSTRUCTION-001`  
**Fixed target:** the specified Dickson surface `S0` and the already defined twist model `Stw`  
**Status:** proved for finite pullback refinements of the specified common-cover correspondence only

## Statement

Let `Z0` and `Z1` be smooth projective surfaces, let `f : Z1 -> Z0` be a proper generically finite morphism of degree `d`, and let `phi : Z0 -> Stw` and `g : Z0 -> B` be the two morphisms defining the common-cover correspondence. Put `phi1 = phi o f` and `g1 = g o f`. On rational cohomology define

```
D_*       = g_* phi^*       : H^2(Stw,Q) -> H^2(B,Q)
D1_*      = g1_* phi1^*    : H^2(Stw,Q) -> H^2(B,Q).
```

Then

```
D1_* = d D_*.
```

In particular, if the deck-equivariance argument for the existing common-cover support proves `D_*|T(Stw)=0`, then every such finite refinement also satisfies `D1_*|T(Stw)=0`. This conclusion does not require `f` to be Galois.

## Proof

Functoriality of pullback and proper pushforward gives

```
D1_* = (g o f)_* (phi o f)^*
      = g_* f_* f^* phi^*.
```

For a proper generically finite morphism of degree `d` between smooth projective varieties of the same dimension, the projection formula and `f_*[Z1]=d[Z0]` give

```
f_* f^*(alpha)
  = alpha cup f_*[Z1]
  = d alpha
```

for `alpha` in rational cohomology (with the usual correspondence grading). Hence `D1_* = d g_* phi^* = d D_*`. Since multiplication by `d` preserves the zero map, the asserted vanishing follows.

The argument concerns the full fundamental cycle of `Z1` with both structure maps obtained by composition with `f`. It is not a statement about a selected proper subcycle of `Z1`.

## Scope limits

- This does not rule out a different support surface or a correspondence whose two maps do not factor through this `Z0` by a common generically finite map.
- A finite field extension alone does not define new maps to `Stw` and `B`; the factorization `phi1=phi o f`, `g1=g o f` is essential.
- For a selected component, a weighted cycle, or maps not obtained by this pullback refinement, the degree formula above need not apply. Its actual cycle action must be checked separately.
- Thus a non-Galois refinement that only changes the cover while retaining this support and these composed maps cannot break the proven zero. A viable escape must change the support/map data or select a cycle with a separately verified nonzero action.

## Roadmap accounting

| Measure | Result | Evidence boundary |
|---|---:|---|
| Unconditional roadmap gates | `1/6` | G0 only, per current roadmap reconciliation |
| Conditional cohomological G2 | separate | Not promoted to an unconditional or Chow statement |
| Positive projected G3/G4 witnesses | `0/2` | This certificate eliminates only finite refinements of the stated zero correspondence |
| Candidate reduction percentage | `UNKNOWN` | No common denominator for the candidate universe is fixed |

Candidate exclusion is not counted as a positive gate. The live Goal remains unchanged and active. No S-squared/S-six lane, Hodge-S2, S6 research, or a separate project work is modified.

## Dependencies and provenance

- `2026-12-13-g3-nonrational-common-cover-graph-candidate.md` — constructs the common-cover correspondence and proves its transcendental action is zero by deck equivariance.
- `2026-12-14-roadmap-evidence-reconciliation.md` — current gate accounting and the requirement for an actual fixed-target G3 support followed by a separate G4 projection/nonvanishing proof.

This is a cohomological correspondence calculation. It makes no Chow-group identity claim and does not establish the full fixed-target Hodge conjecture.
