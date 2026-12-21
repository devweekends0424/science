# S6 B1-036: boundary-condition control

Paper-only scope check of the saved batch statement. No Lean, Checker,
AutoFA, or CAS run; no canonical ledger was changed.

## Exact claim and hypotheses

For a connected, finite-type, oriented real 2-manifold `C` and a finite-rank
local system `L` over a field `k`, the stated claim is

```text
Hom_k(H_c^2(C,L), k) ≅ H^0(C,L^*).
```

For the usual Poincaré-duality proof, `C` must be boundaryless (unless a
different relative/compact-support convention is specified). With this
assumption, orientation trivializes the orientation local system and
Poincaré duality gives `H_c^2(C,L) ≅ H_0(C,L)`. For a fiber `V` at a base
point, `H_0(C,L)` is the coinvariant quotient by the span of
`ρ(g)v-v`. Its algebraic dual is exactly the invariant subspace of `V^*`,
which is `H^0(C,L^*)`. Finite rank ensures these degree-zero spaces are
finite dimensional. This is a paper argument conditional on Poincaré
duality; it is not a formal proof.

## Failure control if boundary is allowed

Take the compact oriented disk `C=D²` with boundary and the trivial
one-dimensional local system `L=k`. Compact support equals ordinary
cohomology on this compact space, so `H_c²(D²,k)=H²(D²,k)=0`; hence its
dual is zero. But `H⁰(D²,k)=k`. The displayed claim fails.

Therefore a consumer type that permits manifolds with boundary needs a
different theorem (with the appropriate relative term); silently applying
closed-manifold Poincaré duality is invalid. If `manifold` in the batch
convention already means boundaryless, this control does not refute the
intended claim; the convention should still be bound in the statement.

## Acceptance boundary

- The local coefficient/coinvariant calculation is an elementary bridge.
- The topological Poincaré-duality isomorphism is the unformalized core.
- No matching Lean declaration or kernel receipt was created or found in
  this pass. B1-036 remains open as a formal batch item.
- The saved ledger, Checker and AutoFA states were not changed. The full
  proof Goal remains active; S6-MAIN/R5 is unaffected.
