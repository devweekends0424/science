# DICKSON-HALF-SPIN / ramification necessity for a producer surface

Status: necessary condition proved for a proposed smooth producer surface; no producer is constructed.

## Proposition

Let (S) be a smooth projective K3 surface, let (C_+,C_-) be smooth projective curves of genus at least two, and put (B=C_+\times C_-). Suppose a smooth projective surface (D) admits dominant generically finite morphisms
\[
p:D\to S,\qquad g:D\to B.
\]
Then (K_D) is big. In the canonical divisor formula for (p), its ramification divisor (R_p) is big:
\[
K_D\sim R_p.
\]
In particular, (p) cannot be étale and cannot have a non-big ramification divisor.

For the fixed half-spin carriers, the audited genus bound (g(C_\pm)\ge12) is conditional on the presence of the prescribed rational rank-24 half-spin Hodge substructures. Under that premise, the proposition applies.

## Proof

Because both curves have genus at least two, (K_B=\operatorname{pr}_+^*K_{C_+}+\operatorname{pr}_-^*K_{C_-}) is ample on (B). A dominant generically finite morphism pulls an ample divisor back to a big divisor, so (g^*K_B) is big.

For a generically finite morphism between smooth projective surfaces in characteristic zero, the determinant of the differential gives the canonical formula
\[
K_D\sim g^*K_B+R_g
\]
with effective ramification divisor (R_g\). Adding an effective divisor to a big divisor remains big; hence (K_D) is big.

The same formula for (p) gives
\[
K_D\sim p^*K_S+R_p.
\]
Since (S) is K3, (K_S\sim0), and therefore (K_D\sim R_p\). Thus (R_p) is big.

## Scope

This is only a necessary condition. It does not show that such a highly ramified cover of the fixed Dickson (S_0) exists, that it maps to the prescribed curves, or that its half-spin trace is nonzero. It does not obstruct covers whose ramification divisor is big. The genus premise is conditional on the fixed carriers actually realizing the required half-spin subspaces.

The next construction must therefore produce a common producer surface with big ramification over (S_0), together with the exact carrier maps, and then pass the fixed projected trace test. Merely having a branched cover of (S_0) or a surface mapping to (C_+\times C_-) separately is insufficient.

## Sources and evidence boundary

- The carrier genus bound and its conditional hypotheses: [half-spin carrier genus and irregularity bound](2026-12-12-halfspin-carrier-genus-irregularity-bound.md).
- Canonical divisor formula used: for a generically finite morphism (f:X\to Y) of smooth surfaces in characteristic zero, (K_X\sim f^*K_Y+R_f), with (R_f) the effective divisor of the determinant of (df).
- The fixed target remains (S_0:y^2=x^3+x+1+(x+2)D_7(t)).

No computation or Lean run was performed. internal workspace review remains FAILED_UNCONFIRMED; its allowance for this persistent task was consumed earlier and was not retried. No S6 support-complex or Hodge-S2 state was changed.
