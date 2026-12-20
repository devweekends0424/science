# Correction to notation in the consolidated reconstructed G2 certificate

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Scope:** notation and source-binding correction only; no change to the G2 theorem or its proof status.  
**Affected file:** `certificates/2026-12-13-reconstructed-g2-internal-split.md` (SHA256 `[原本のハッシュは省略]`).

## Corrections

The consolidated certificate has two type-level transcription errors in §3:

1. Its sentence “On `H¹(CX)`, define” should read **“On `H¹(C0_X)`, define”**. The map `p_X:Y_X→C0_X`, so

   ```text
   C = (1/2) (p_X)_* (r^* + (r⁻¹)^*) p_X^*
   ```

   is an endomorphism of `H¹(C0_X)`. Here `CX` was previously defined as the distinct twisted genus-four curve `Ctw_X`, and is not the target of `p_X`.

2. Its displayed relation `(q_X)_* q_X^* = I+b^*` has the push and pull reversed. For `q_X:Y_X→Ctw_X`, the well-typed deck formula on `H¹(Y_X)` is

   ```text
   q_X^* (q_X)_* = I+b^*.
   ```

   The reverse composition `(q_X)_* q_X^*` acts on `H¹(Ctw_X)` and equals `2I` for this degree-two finite map. The calculation on the next line for `Γ_X†Γ_X` uses the corrected, well-typed `q_X^* q_{X*}` operator `I+b^*`.

## Source comparison and consequence

The underlying source report `reports/2026-12-12-dickson-half-spin-reconstructed-ri-identity.md` (SHA256 `[原本のハッシュは省略]`) states both types correctly: it defines `C` on `H¹(C0_X)` and gives `q_X^*q_{X*}=I+b^*`. Thus these are consolidation transcription errors, not newly discovered failures of the source calculation. The identity `ΨΓ=I` uses exactly the corrected types and remains supported by that source derivation, subject to the other hypotheses and scope already stated in the G2 certificate.

This note does **not** strengthen the result to a Chow identity, identify the reconstructed Prym compactification with a historical carrier, or produce the external G3 cycle. G3 and G4 remain open. The fixed `S0` and all other lanes are unchanged.

## Gate accounting

- Unconditional positive baseline: `G0=1/6`.
- Reconstructed cohomological G2: conditional/model-scoped as previously recorded; this notation correction adds no gate.
- Positive G3/G4 witnesses: `0/2`.
- Candidate reduction percentage: `UNKNOWN` (no fixed denominator).
- internal workspace: `FAILED_UNCONFIRMED`; persistent-goal review attempt already consumed, not repeated.
