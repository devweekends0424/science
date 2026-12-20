**FACT-CHECK / CROSS-CHECK / FALSIFICATION / ADVERSARIAL REVIEW**

Tags: FACT_CHECK · CROSS_CHECK · FALSIFICATION · ADVERSARIAL_REVIEW · PROOF_OBLIGATIONS · SOURCE_PROVENANCE

# Follow-up 993 — same-model étale trace instantiation from the displayed blow-up

Date: 2026-11-03   
Track: fixed Hodge-S2 `S₀ × S₀` · finite-field geometry to Frobenius/Picard  
Mode: ordinary conditional proof composition; no computation or status promotion

## Claim and scope

This note makes explicit the ordinary cohomological bridge from the displayed
special-fiber blow-up and its four divisors to the residual Frobenius traces
used in Follow-ups 710/712. The statement is conditional on the displayed
special fiber being a smooth projective K3 surface, on the four-divisor data
being attached to that same surface, and on the accepted source/runtime
contract making the saved point-count outputs equal its point counts. It does
not independently reproduce N1–N9, attest a historical process image, or
formalize the global scheme/cohomology model in Lean.

## Current source identities

The following Science report bytes were read and SHA-256 checked in this pass:

| Report | SHA-256 | Scope used |
|---|---|---|
| Follow-up 947, special-fiber blow-up base change | `[原本のハッシュは省略]` | Chartwise identification of the blow-up special fiber |
| Follow-up 988, ordinary global model and point count | `[原本のハッシュは省略]` | Displayed `W`, center, blow-up, finite and infinity fibers |
| Follow-up 991, N1–N9 source/output/run rebind | `[原本のハッシュは省略]` | Recorded event/output matches under accepted normal-execution contract |
| Follow-up 992, equation crosswalk | `[原本のハッシュは省略]` | Counter source expression matches the finite cubic |
| Follow-up 934, Frobenius/divisor-block crosswalk | `[原本のハッシュは省略]` | Exact abstract-to-geometric premises and remaining boundary |

internal workspace source identities were rechecked against current bytes:

| File | SHA-256 |
|---|---|
| `reports/G2.1-B-SMOOTH-PROPER-MODEL-PROOF.md` | `[原本のハッシュは省略]` |
| `reports/Hodge-S2-CANONICAL-MODEL-SPEC-v1.md` | `344affc6b80e35155baae6b8783e2588a618ce155582b3d7ca390f0efdbc5b` |
| `reports/G2.1-D-FOUR-DIVISOR-MODEL-BINDING-ADDENDUM-2026-10-31.md` | `[原本のハッシュは省略]` |

These digests establish the identity of the bytes inspected, not the truth of
the mathematical claims by themselves. The internal workspace worktree had extensive
pre-existing modifications and untracked files; this work made no changes in
that worktree.

## Conditional theorem

Let `R=Z₅`, let `𝓧/R` be the displayed blow-up `Bl_Z(W)`, and put
`X=𝓧_{F₅}`. Assume:

1. `X` is the smooth projective geometrically connected K3 surface established
   for the displayed model by the accepted ordinary G2.1-B/C proofs.
2. The four actual `F₅`-defined divisors `(F,O,C,P)` on this same `X` have the
   recorded Gram matrix with determinant `-7`.
3. For each `1≤n≤8`, the accepted counter/source/runtime contract identifies
   the saved `surface_points_n` with `#X(F_{5^n})`; for `n=9`, it identifies
   the saved parity bit with `#X(F_{5^9}) mod 2`.

Then the saved residual power sums are the traces of geometric Frobenius on
the orthogonal complement of the four divisor classes in this same
`H²_et(X̄,Q_ℓ)` representation, for any `ℓ≠5`; the N9 odd point-count bit
implies that the ninth residual trace is odd.

## Proof

Fix `ℓ≠5` and write `Frob` for geometric Frobenius on
`H²_et(X̄,Q_ℓ)`. The K3 Betti numbers give `b₀=b₄=1`, `b₁=b₃=0`, and
`b₂=22`. The Grothendieck–Lefschetz trace formula, with geometric
Frobenius eigenvalues `1` on `H⁰` and `q²` on `H⁴`, gives for
`q=5^n`:

```text
#X(F_q) = 1 + Tr(Frob^n | H²_et(X̄,Q_ℓ)) + q².
```

The cycle classes of the four `F₅`-defined divisors are fixed in the twisted
group `H²_et(X̄,Q_ℓ(1))`. Under the geometric-Frobenius convention
`Frob(5)|Q_ℓ(1)=5⁻¹`, their classes in untwisted `H²` have eigenvalue `5`.
The determinant `-7` is nonzero in `Q_ℓ`, so their span `U` has dimension
four and nondegenerate restricted pairing. Poincaré duality makes `U⊥`
Frobenius-stable and yields

```text
H²_et(X̄,Q_ℓ) = U ⊕ U⊥,      dim(U⊥)=18.
```

Subtracting the trace on `U` gives the exact identity

```text
s_n := Tr(Frob^n | U⊥)
     = #X(F_{5^n}) - 1 - 5^(2n) - 4·5^n.
```

Follow-ups 947/988 identify the finite fibers of this displayed blow-up with
the cubic fibers `y²=x³+(P₇(t)+1)x+(2P₇(t)+1)` and derive the infinity-fiber
count `2q+1` on the same displayed special fiber. Follow-up 992 checks the
counter-source equation at the expression level; Follow-up 991 matches the
recorded command outputs to the saved N1–N9 artifacts under the accepted
normal-execution contract. Therefore, under premise 3, the saved N1–N8
residual values are the `s_n` in the displayed trace identity.

For `n=9`, only parity is needed on this route. Since `q` is odd,
`1+q²+4q` is even. Consequently

```text
s_9 ≡ #X(F_{5^9}) (mod 2).
```

Thus the saved odd surface-parity bit implies odd `s₉`. This supplies precisely
the same-model Frobenius input used by the conditional 710/712 algebraic
argument. No N9 integer trace is required for that implication. ∎

## Adversarial boundary

- The derivation is an ordinary theorem under the listed hypotheses; it is
  not a new proof that those hypotheses hold unconditionally.
- Follow-up 991's event/output reconciliation is recorded evidence under the
  user-accepted normal-execution contract. It is not historical process-image
  attestation or independent reproduction.
- Follow-up 992 matches the counted cubic expression, not the full algorithm
  or global cohomology object.
- The theorem does not provide an end-to-end Lean construction of `𝓧`, its
  étale cohomology, Frobenius, or the cycle classes.
- The later generic-complex-fiber/VGS correspondence and the fixed-product
  Chow/cycle-class argument remain separate conditional obligations.

## Result and next cut

The previously abstract same-model trace step can be stated and proved
directly for `X=(Bl_Z W)_{F₅}` using standard étale cohomology, conditional on
the displayed model and accepted output contract. I found no additional
cohomological implication missing between the true point counts and the
residual traces once those hypotheses are granted.

The remaining substantive project-level cut is therefore the end-to-end
acceptance of the common-object antecedents plus the characteristic-zero
correspondence/cycle-class realization on the fixed `S₀`; formal Lean
instantiation is still absent and is a distinct deliverable. No research
status is promoted by this report.

```ini
DISPLAYED_MODEL_G2.1_B_C_D = ORDINARY_PROOF_ACCEPTED_FOR_DECLARED_SCOPE
N1_N9_TO_GEOMETRIC_FROBENIUS = PROVED_CONDITIONAL_ON_MODEL_AND_EXECUTION_CONTRACT
RESIDUAL_TRACE_IDENTITY = PROVED_CONDITIONAL
ODD_N9_PARITY_TO_ODD_S9 = PROVED_CONDITIONAL
INDEPENDENT_N9_REPRODUCTION = NOT_ESTABLISHED
END_TO_END_LEAN = NOT_ESTABLISHED
FIXED_S0xS0_HODGE = OPEN
HEAVY_COMPUTE = DEFERRED
```

No counter/verifier replay, Lean build, external provider call, Drive write,
canonical status update, or internal workspace source mutation was performed.
