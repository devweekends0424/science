# Selected-X premise and N1–N9 input audit

Checked: 2026-11-27 21:24   
Scope: read-only reconciliation of saved JSON inputs, the ordinary displayed-model adjudications, and the adopted same-X conditional theorem. No Lean, count replay, provider, Queue, or status write.

## Current saved-row contents

I read `research/experiments/Hodge-S2/n1-n9-saved-row-evidence-2026-11-10/replay-n1.json` through `replay-n9.json` from the Documents main tree. All nine have `status=EXACT_CHECKED`, `result.partial=false`; each file's current SHA-256 matches the hash recorded in `reports/2026-11-27-n1-n9-saved-row-readback-and-11-20-sink-boundary.md` (that crosswalk currently hashes to `[原本のハッシュは省略]`). A small field-arithmetic consistency check confirmed `field_size=q=5^n`, `surface=finite+infinity`, `infinity=2q+1`, `trace_h2=surface−1−q²`, and `residual_power_sum=trace_h2−4q` for each saved record. This is readback and checking of stored fields, not a count replay or independent regeneration.

| n | q | finite points | stored infinity premise | surface | trace_h2 | s_n |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5 | 35 | 11 | 46 | 20 | 0 |
| 2 | 25 | 675 | 51 | 726 | 100 | 0 |
| 3 | 125 | 16,100 | 251 | 16,351 | 725 | 225 |
| 4 | 625 | 391,875 | 1,251 | 393,126 | 2,500 | 0 |
| 5 | 3,125 | 9,771,875 | 6,251 | 9,778,126 | 12,500 | 0 |
| 6 | 15,625 | 244,207,500 | 31,251 | 244,238,751 | 98,125 | 35,625 |
| 7 | 78,125 | 6,103,671,875 | 156,251 | 6,103,828,126 | 312,500 | 0 |
| 8 | 390,625 | 152,588,671,875 | 781,251 | 152,589,453,126 | 1,562,500 | 0 |
| 9 | 1,953,125 | 3,814,686,968,750 | 3,906,251 | 3,814,690,875,001 | −6,390,625 | −14,203,125 |

Newton consumes the full values `s₁…s₉`. The strict Picard-bound route consumes full `s₁…s₈` and an N9 parity receipt only; the receipt-to-geometric-oddness implication remains a separate same-X premise. The legacy Attempt2 interface is different: it accepts `s : Nat → ℤ` and its exact consumer requires the full `List Row` projection equality, so it must not be called parity-only.

## Exact arithmetic-zero assumptions

For each `n∈{1,2,4,5,7,8}`, the accepted arithmetic chain specializes to `K=GaloisField 5 n` with `Field`, `Fintype`, `CharP K 5`, and `DecidableEq K`, proves `card(K)=5^n`, proves `Coprime 7 (5^n−1)` and `Coprime 7 (5^n+1)`, obtains bijectivity of the first-kind Dickson map `D₇`, and applies the quadratic-character double-sum theorem. The resulting arithmetic equality is `rawCharacterSum(K)−card(K)=0`. The per-degree residues `(5^n−1,5^n+1) mod 7` are `(4,6),(3,5),(1,3),(2,4),(4,6),(3,5)` in the listed order. This does not prove those sums are traces of the selected X. The conditional geometric zero also needs the same-X finite-fiber formula, the separate type-III infinity count `2q+1`, K3 point-count trace formula, and trace `4q` on the actual four-class span.

## What is established for the displayed model, and what remains conditional

Read-only internal workspace provenance confirms these distinctions. Current source hashes are: frozen spec `344affc6b80e35155baae6b8783e2588a618ce155582b3dcb7ca390f0efdbc5`; G2.1-B spec-match adjudication `[原本のハッシュは省略]`; G2.1-B global adjudication `[原本のハッシュは省略]`; G2.1-C adjudication `[原本のハッシュは省略]`; G2.1-D adjudication `[原本のハッシュは省略]`; G2.2-M adoption `[原本のハッシュは省略]`.

| Antecedent / claim | Current evidence and scope | State for selected project tuple |
|---|---|---|
| Frozen v1 definition is the earlier displayed model | G2.1-B canonical-spec adjudication: `MATCHED` for equation, coefficients, bundle/transition, center and chart-target identity | Matched definitionally; this does not itself establish the selected characteristic-zero `S₀` or its reduction |
| Displayed global model smooth/proper | G2.1-B adversarial adjudication: ordinary scheme-theoretic proof accepted for the displayed model | Ordinary result accepted at displayed-model scope; no Lean global scheme construction |
| Displayed fibers are K3 | G2.1-C adjudication proves the K3 conditions conditional on B | Ordinary conditional result for the displayed model; not a Lean producer |
| `F,O,C,P` and Gram `−7` | G2.1-D adjudication proves the displayed special-fiber divisors/Gram conditional on B/C | Ordinary conditional result for that displayed `X`; not a selected-`S₀` transport proof or Lean term |
| Saved counts and N9 parity are counts/parity of that same `X` | G2.2-M explicitly adopts a common base/model/count/divisor tuple as a **conditional project antecedent**, under the normal-execution/source-runtime contract | Conditional adoption; not unconditional process-image attestation, independent N9 replay, or end-to-end formal binding |
| Generic characteristic-zero member is the selected fixed `S₀`, with chosen good reduction and transported divisors | Existing selected-`S₀` reports give a conditional route; no current single accepted tuple/Lean producer was found in this audit | OPEN / conditional |
| Actual cohomology and Frobenius producer in Lean | Attempt1 is an abstract same-index trace contract; current Lean carrier audit reports local chart Specs, not global `W,Z`, ideal sheaf or Rees/Proj / selected `H²_et` producer | Not established |

Correction to the 21:17 integration note: the certificate and frozen-v1 text retain historical `SPEC_MATCHED=PENDING` labels, but the later read-only G2.1-B canonical-spec adjudication says `MATCHED` for definitional identity, and G2.2-M says that verdict supersedes the authoring-time pending label at that scope. It still does not establish `S₀` identity, selected good reduction, point-count binding, or Hodge closure.

The ordinary conditional same-X trace theorem in Follow-up 993 (current main-tree SHA-256 `[原本のハッシュは省略]`) is therefore not missing. Its antecedents are the displayed `X=(Bl_Z W)_{F₅}` being a smooth projective geometrically connected K3, the actual four `F₅` divisors on that same X having Gram determinant `−7`, and the accepted source/runtime contract binding saved N1–N8 counts and N9 parity to X. What remains open is proving/accepting the selected-target realization of those premises and connecting all data in an end-to-end formal producer. Hodge-S2 and fixed `S₀×S₀` remain `OPEN`.


