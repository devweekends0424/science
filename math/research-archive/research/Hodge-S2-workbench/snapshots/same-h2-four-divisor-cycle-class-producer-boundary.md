# Same-H² four-divisor cycle-class producer boundary

Date: 2026-11-29   
Scope: read-only type and saved-receipt audit. internal workspace sources are read-only.

## Conditional consumer input types

Current Attempt1 source `results/2026-11-09-same-x-h2-trace-contract/attempt1/source/SameXH2TraceContractThread20261109.lean` has SHA-256 `[原本のハッシュは省略]`. Its `pointCount_to_same_object_orthogonal_trace` is indexed by an abstract `x : X` and `H2Et : X → Type*`. It requires, on that same `x`:

- `cycleClass : D →ₗ[K] H2Et x` and `d : Fin 4 → D`;
- `B : BilinForm K (H2Et x)` and `hgram` identifying the pairings of `cycleClass (d i)` with the reported four-by-four matrix over K;
- one `Phi : H2Et x →ₗ[K] H2Et x`, one cycle-side `cycleFrob : D →ₗ[K] D`, `hEquivariant : ∀ n z, q(n)⁻¹ • Phi^n (cycleClass z) = cycleClass (cycleFrob^n z)`, and `hFixed : ∀ n i, cycleFrob^n (d i)=d i`;
- `hCount : ∀ n, trace(Phi^n on H2Et x) = pointCount x n − 1 − q(n)^2`, with `q(n)=5^n`;
- `hSim : ∀ n a b, B(Phi^n a)(Phi^n b)=q(n)^2 B(a)(b)`.

Under those explicit premises, the theorem proves Frobenius stability of the orthogonal complement of the four-class span and its residual trace `pointCount x n − 1 − q(n)^2 − 4q(n)`. The Attempt1 REPORT records focused Lean 4.35.0 acceptance, saved exit `0`, and the axiom profile `[propext, Classical.choice, Quot.sound]`. The current Attempt1 manifest was read-only checked: 13/13 listed files match, including the source, report, log, exit, output OLean, and imported OLean/source hashes. No compile was run now.

## internal workspace helper lemmas and Gram ordering

- `[ローカルパス省略]`, current SHA-256 `[原本のハッシュは省略]`, defines the reported Gram matrix with source comment ordering `(fiber, zero section, nonidentity type-III component, section)`. Its determinant is `−7`; `reportedGram_span_nondegenerate_over` proves rank four and nondegeneracy *if* the actual four vectors satisfy those Gram-entry equations.
- `[ローカルパス省略]`, current SHA-256 `[原本のハッシュは省略]`, proves the conditional `cycle_class_has_untwisted_q_eigenvalue`: if the cycle-class map intertwines `q⁻¹ • Phi` with `cycleFrob` and the cycle is fixed, then its class is a `q`-eigenvector. It also proves orthogonal stability from `q²` pairing similitude and `q`-scalar action on the four-span, and the resulting trace split. Its own comments leave the geometric cycle-class construction, equivariance, and concrete pairing matrix external.

The source ordering may be intended to correspond to labels `F/O/C/P`, but these declarations do not provide that selected-model label map. The correspondence and the equality of the actual pairings with this Gram matrix remain unverified; no labels are assigned by this report.

## Missing selected-model producer

These conditional sources do not construct a selected scheme `X/F₅`, its actual `H²_et(X̄,Q_ell)`, the actual geometric Frobenius operator, or the four named divisor classes. The producer still has to place the actual `F,O,C,P` divisors in one cycle domain `D` for one `x : X`, construct the corresponding cycle-class map into that exact `H2Et x`, prove the Gram equalities in the stated order, establish the cycle-side Frobenius action/fixedness and the `q⁻¹` Tate-twist convention, identify `Phi` as the selected model's geometric Frobenius, and provide the trace/count and pairing-similitude hypotheses. The accepted Attempt1 consumer only composes these fields; its abstract `X` and caller hypotheses do not identify them with the project-selected model or N1–N9 rows.

Thus the common-H² conditional trace split is accepted at the saved Attempt1 scope; the selected-X producer and factor-label/cycle-class identification remain OPEN. This does not establish the fixed S₀×S₀ Hodge or cycle-class conclusion. Hodge-S2 and fixed S₀×S₀ remain OPEN. No Lean, tests, computation, N9 replay, provider, Queue, Goal mutation, Drive write, or HDD write occurred.
