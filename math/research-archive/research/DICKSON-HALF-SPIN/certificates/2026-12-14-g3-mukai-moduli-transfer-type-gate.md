# Mukai moduli correspondence does not supply the G3 carrier cycle

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `MUKAI_K3_MODULI_ROUTE_TYPED / CARRIER_TRANSFER_OPEN`  
**Scope:** one standard moduli-of-sheaves route; no general obstruction to G3.

## Source theorem and its output

Mukai, *On the moduli space of bundles on K3 surfaces, I*, Theorem 1.4--1.5,
starts with a K3 surface `S` and a primitive isotropic Mukai vector `v` of
type `(1,1)`, with nonempty compact stable-sheaf moduli `M_A(v)`. It concludes
that `M_A(v)` is a K3 surface and identifies its `H^2` Hodge structure with
`v^perp / Z v`. The identification is induced by the algebraic cycle from a
quasi-universal sheaf on `S x M_A(v)`; see the original text, pp. 344--346:
https://www.kurims.kyoto-u.ac.jp/~mukai/paper/Tata.pdf

Thus, if all Mukai-vector, stability, and compactness hypotheses are verified
for the fixed `S0`, this theorem can supply a codimension-two algebraic
correspondence between `S0` and another K3 surface `M`. It supplies no map,
cycle, or universal family between `M` and the prescribed carrier product
`B=A_+ x A_-`.

## Typed missing interface

To compose the Mukai correspondence with the requested G3 target, one still
needs an actual

```
Lambda_MB in CH^2(M x B)_Q
```

whose action sends the relevant `T(M)` component to the specified mixed
`H^1(A_+) tensor H^1(A_-)` equalizer nontrivially. By the correspondence
degree formula for `dim M=2`, its degree-preserving cohomological input must
include

```
H^2(M) tensor H^2(B),
```

with a component pairing nontrivially against `H^{2,0}(M)` and landing in the
required mixed `H^{2,0}(B)` piece (and likewise its rational conjugate data).
Algebraicity and nonvanishing of this `Lambda_MB` are precisely a new
K3-to-carrier cycle obligation; neither follows from the Mukai moduli
correspondence. Composing correspondences only after constructing
`Lambda_MB` preserves codimension two and does not remove that obligation.

The same issue remains if one phrases the route through the reconstructed
Prym fourfold: the desired `CH^4(Pbar x B)` class still needs its
`H^6(Pbar) tensor H^2(B)` mixed/equalizer component. The Mukai theorem does
not produce that class or a map that transports its required component.

## Candidate disposition

- Mukai's K3-moduli correspondence: `AVAILABLE CONDITIONALLY` under its
  primitive-isotropic-vector and compact stable-moduli hypotheses.
- Those hypotheses instantiated on fixed `S0`: `NOT CHECKED HERE`.
- Correspondence from the resulting `M` to the fixed carriers: `MISSING`.
- G3 cycle on `S0 x A_+ x A_-` and its nonzero equalizer projection: `OPEN`.
- General G3, other moduli problems, and non-moduli incidence cycles:
  `NOT ADDRESSED`.

This is a route-type rejection only: Mukai's theorem is correctly scoped to
K3 moduli and is not being treated as evidence for the missing carrier cycle.
The fixed target, carriers, and Goal are unchanged. No computation, Lean/CAS,
Goal mutation, or internal workspace retry was performed; the persistent-Goal internal workspace
attempt remains consumed as `FAILED_UNCONFIRMED`.
