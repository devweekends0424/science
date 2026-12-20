# Dominant-component gate for two-divisor incidence

**Track:** DICKSON-HALF-SPIN / CONSTRUCTION-FIRST-001  
**Status:** a necessary condition for rescuing a selected component is proved; the general G3 cycle remains OPEN.  
**Depends on:** `2026-12-13-divisor-incidence-product-zero.md` and the support-dominance argument in `2026-12-12-dickson-half-spin-support-dominance-gate.md`.

## Statement

Let `z` be the full refined intersection of two pulled-back Cartier divisors on `X=S0×C+×C-` as in the preceding certificate, and write its cycle representative as

`z = Σ_i m_i[Z_i]`,

with irreducible surfaces `Z_i`. Suppose exactly one component, say `Z_0`, dominates `S0`. Then

`pr_{H¹(C+)⊗H¹(C-)} (([Z_0])_*|_{T(S0)}) = 0`.

Thus selecting the unique component that dominates `S0` cannot evade the full-class Künneth vanishing.

## Proof

The preceding certificate proves that the full class `z` has zero action from `T(S0)` to `H¹(C+)⊗H¹(C-)`.

For every `i≠0`, the image of `Z_i→S0` is a point or a curve. In the point case, the correspondence action on positive-degree cohomology is zero. In the curve case, resolve the image curve and factor the action through its `H²`. For `α∈T(S0)`, its restriction to that curve is the scalar pairing `(α,[D])`, which is zero because `[D]∈NS(S0)_Q` and `T(S0)=NS(S0)_Q^⊥`. Therefore each such `Z_i` acts trivially on `T(S0)`.

By linearity,

`0 = pr_{H¹(C+)⊗H¹(C-)}(z_*|_{T(S0)}) = m_0 pr_{H¹(C+)⊗H¹(C-)}(([Z_0])_*|_{T(S0)})`.

Since `m_0` is a nonzero intersection multiplicity, the displayed action of `Z_0` is zero.

## Consequence and limit

If a selected component of this full incidence intersection is to have nonzero mixed action, the full intersection must have at least two distinct `S0`-dominating components whose projected actions can cancel in the total class. The argument does not decide whether such reducible incidence intersections exist for useful carrier curves, nor whether their individual components have nonzero half-spin projection. It is a necessary condition only.

- Unique `S0`-dominating component: `PROJECTED_ACTION_ZERO`.
- Two or more `S0`-dominating components: `OPEN`.
- Arbitrary cycle in `CH²(S0×C+×C-)_Q`: `OPEN`.
- G3/G4 and persistent Goal: `ACTIVE / OPEN`.
- Other lanes and the fixed surface: unchanged.

No computation or Lean/CAS was used. The proof combines the Künneth vanishing for the total product class with the orthogonality defining `T(S0)`.
