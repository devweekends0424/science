# Fixed-S0 scope audit: the rank-18 Shioda-Inose specialization is a different rank

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Status:** `POON_SHIODA_INOSE_EXAMPLE_NOT_FIXED_S0 / G3_OPEN`\
**Fixed target:** unchanged `S0: y^2=x^3+x+1+(x+2)D7(t)`.

## Potential shortcut checked

F. Poon, *Kuga-Satake Construction on Families of K3 Surfaces of Picard Rank
14*, Mathematische Nachrichten 299 (2026), §5, discusses a specialization
with a Shioda-Inose structure. Its heading/source mentions a “rank eighteen”
specialization, so the rank convention must be checked before applying it to
the frozen Dickson surface.

## Rank binding from the primary source

The paper's §5.0.2 fixes a rank-eight lattice

```text
T = U + U(2) + D4(-1)
```

and then takes the sublattice `T' = U + U(2)`, of rank four, as the
transcendental lattice of the specialization. Its complement `P'` in the K3
lattice has rank eighteen. The surface is therefore a **Picard-rank-18**
specialization with **transcendental rank four**, not a K3 with
transcendental rank eighteen. Poon's §5.0.1-5.0.2 then invokes the
Shioda-Inose criterion in that rank-four setting.

Primary source: <https://onlinelibrary.wiley.com/doi/full/10.1002/mana.70173>,
lines 592-620 in the current full-text rendering.

The frozen input for `S0` is `rank_Q T(S0)=18`, hence `rho(S0)=4`. The
rank-18 Shioda-Inose specialization therefore does not identify with `S0`,
and its associated abelian-surface/KS construction cannot be transferred to
`S0` merely from the shared phrase “rank eighteen.” More strongly, the
definition recalled in Poon §5.0.1 requires a Shioda-Inose K3 to have its
transcendental Hodge structure isometric, up to scale, to that of an abelian
surface. Since `rank_Q H^2(A,Q)=6`, every such transcendental space has rank
at most six; the frozen `rank_Q T(S0)=18` rules out a Shioda-Inose structure
on `S0` itself. This is a rank obstruction to that named geometric route,
not to the half-spin construction or to other G3 cycles. No lattice isometry,
period match, or algebraic correspondence between `S0` and Poon's
specialization is claimed.

## Effect on the active half-spin route

This closes only the proposed shortcut through that specific Poon
specialization. It does not obstruct other fixed-S0 geometric constructions.
The branch-independent carriers derived from the fixed S0 period remain
conditional on their existing lattice/Clifford/polarization inputs. The
required cycle in `CH^2(S0 x A1 x A2)_Q` with nonzero mixed `F`-equalizer
projection remains open; test pairs remain distinct from these carriers.

## Evidence and controls

- Frozen fixed-target rank and `rho(S0)=4` consequence:
  `[internal reference omitted]`.
- Period-derived fixed half-spin carriers:
  `[internal reference omitted]`.
- Exact remaining algebraic-lift interface:
  `[internal reference omitted]`.
- No Goal update, test-pair binding, computation, Lean/CAS, publication, or
  secondary review system retry. The fixed surface and S6-MAIN, support-complex, HODGE-0A, and
  QUARTA lanes are unchanged. No withdrawn OpenAI theorem is used.
