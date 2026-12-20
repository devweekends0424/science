# DICKSON-HALF-SPIN / ample cyclic covers have insufficient irregularity

Status: the standard smooth ample-branch cyclic-cover class is excluded as a producer; no broader cover obstruction is claimed.

## Proposition

Let (S) be a smooth projective K3 surface. Let (L) be an ample line bundle and let (n\ge2). Suppose
\[
\pi:D\to S
\]
is the smooth cyclic cover defined by a section of (L^{\otimes n}) whose branch divisor is smooth. Then
\[
q(D)=h^1(D,\mathcal O_D)=0.
\]
Consequently, if smooth projective curves (C_+,C_-) have positive genus, no such (D) can admit a dominant generically finite morphism to (C_+\times C_-).

In particular this excludes this cover class from producing the required half-spin carrier pair, conditionally on the recorded carrier bound (g(C_\pm)\ge12).

## Proof

For the standard cyclic cover,
\[
\pi_*\mathcal O_D\cong\bigoplus_{i=0}^{n-1}L^{-i}.
\]
Since π is finite,
\[
H^1(D,\mathcal O_D)\cong\bigoplus_{i=0}^{n-1}H^1(S,L^{-i}).
\]
The (i=0) summand is zero because (h^1(S,\mathcal O_S)=0) for a K3 surface. For (i>0), Serre duality and (K_S\cong\mathcal O_S) give
\[
H^1(S,L^{-i})\cong H^1(S,L^i)^*.
\]
Kodaira vanishing applied to the ample (L^i) gives (H^1(S,K_S\otimes L^i)=H^1(S,L^i)=0). Thus every summand vanishes and (q(D)=0).

If (g:D\to C_+\times C_-) were dominant generically finite, its cohomological pullback on (H^1) would be injective: the trace satisfies (g_*g^*=\deg(g)\,\mathrm{id}). Hence
\[
q(D)\ge g(C_+)+g(C_-)>0,
\]
a contradiction.

## Scope and next obligation

This excludes smooth cyclic covers of (S_0) built from an ample branch line bundle in the standard way. It does not exclude non-cyclic covers, covers with non-ample or non-big branch data, singular intermediate covers with different resolutions, or arbitrary surfaces mapping generically finitely to (S_0). It also does not assert such an alternative exists.

Together with the ramification-necessity certificate, a successful common cover must have big ramification over (S_0) while avoiding this ample cyclic-cover construction, and must carry the two independent curve maps. It must then pass the fixed half-spin trace test.

## Sources and evidence boundary

- Cyclic-cover eigensheaf decomposition: the standard algebra defining the cyclic cover is (\mathcal O_S\oplus L^{-1}\oplus\cdots\oplus L^{-(n-1)}), with multiplication determined by the branch section.
- Kodaira vanishing and Serre duality are applied on the smooth projective complex K3 surface.
- The needed carrier-genus premise is conditional and recorded in [half-spin carrier genus and irregularity bound](2026-12-12-halfspin-carrier-genus-irregularity-bound.md).

No computation or Lean run was performed. internal workspace review remains FAILED_UNCONFIRMED; the persistent task's one attempt was consumed earlier and not retried. The fixed (S_0), S6 support-complex, Hodge-S2, and Goal status are unchanged.
