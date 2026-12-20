# Mukai K3 detour is equivalent to the same G3 carrier-cycle problem

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `CONDITIONAL_MUKAI_DETOUR_EQUIVALENCE_PROVED / G3_OPEN`  
**Scope:** only when a Mukai moduli K3 and its algebraic transcendental
isometry are actually available; no such moduli instance is asserted here.

## Hypothesis

Let `M` be a smooth projective K3 surface and let

```
Gamma_SM in CH^2(S0 x M)_Q
```

be an algebraic correspondence whose action on transcendental cohomology is a
polarized Hodge isometry
`T(S0) -> T(M)`. Mukai's quasi-universal-sheaf correspondence has this form
under the primitive-isotropic Mukai-vector and compact-stable-moduli
hypotheses (Mukai, Theorem 1.4--1.5). Write `Gamma_MS=Gamma_SM^t`; because
the map is an isometry, its transpose acts as its inverse on `T(M)`.

## Equivalence of cycle inputs

Let `B=A_+ x A_-` be the specified carrier product. Composition of
correspondences through the surface `M` gives maps

```
CH^2(M x B)_Q  -> CH^2(S0 x B)_Q,
Lambda_MB       |-> Gamma_SM composed with Lambda_MB,
```

and, in the reverse direction,

```
CH^2(S0 x B)_Q -> CH^2(M x B)_Q,
Gamma_SB        |-> Gamma_MS composed with Gamma_SB.
```

Both composites have codimension two because the intermediate variety has
dimension two. On the transcendental source pieces their induced maps are
respectively

```
(Lambda_MB)_* composed with (Gamma_SM)_*,
(Gamma_SB)_* composed with (Gamma_MS)_*.
```

The two operations are inverse on those source pieces. Consequently a
correspondence with nonzero specified mixed/equalizer projection from
`T(S0)` exists if and only if one exists from `T(M)`, and the same holds for
the exact projected nonvanishing scalar after transporting its source by
the isometry. The target projector/equalizer on `B` is unchanged.

Thus introducing `M` through a Mukai moduli problem cannot by itself solve
G3: it only transports the unresolved carrier cycle to the Hodge-isometric
K3. A new geometric mechanism must still construct the correspondence from
`M` to `B`; this is the same-strength obligation as the original one.

## Scope and dependencies

- Conditional algebraic equivalence of the two carrier-cycle existence
  problems: `PROVED` by composition with the correspondence and its transpose.
- A primitive isotropic Mukai vector and compact stable moduli for this fixed
  `S0`: `NOT ESTABLISHED HERE`.
- A cycle from the resulting `M` to `B`: `MISSING`.
- Fixed-target G3 and projected nonvanishing: `OPEN`.
- No general obstruction to G3 is claimed.

Source: Mukai, *On the moduli space of bundles on K3 surfaces, I*, Theorems
1.4--1.5, https://www.kurims.kyoto-u.ac.jp/~mukai/paper/Tata.pdf.

The fixed `S0` and all Goal scopes are unchanged. No computation, Lean/CAS,
Goal mutation, or internal workspace retry was performed; the persistent-Goal internal workspace
attempt remains consumed as `FAILED_UNCONFIRMED`.
