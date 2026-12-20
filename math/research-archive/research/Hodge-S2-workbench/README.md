# Hodge-S2 working hub — 2026-12-09 snapshot

This private folder gathers a small, navigable set of current Hodge-S2 research notes from the separate Science work tree. It is a coordination and reading hub, not a proof certificate or a replacement for the original evidence owners.

## Scope and preservation

- The source tree at `[ローカルパス省略]` was about 57 GiB and 392,501 files at the inventory check. Copying the whole tree would duplicate large Lean caches, raw results, and scratch data, so this hub contains selected Markdown reports only.
- Every copied note is listed with its original path, byte count, and SHA-256 in SOURCE-MANIFEST.md（参照ファイルは未収録）. Copies preserve the source bytes. Originals were not moved, edited, or deleted.
- Raw Lean source/output, certificates, calculations, and internal workspace-owned checkpoints remain in their existing locations. The attempt65 note records a prepared candidate, not an accepted proof.
- Hodge-S2 remains OPEN. This directory does not change canonical STATUS, Goal, owner, claim, or proof states. S6 is outside this hub.

## Lane map at consolidation

| Lane | Chat and observed state | What this hub records | Remaining boundary |
|---|---|---|---|
| Common special fiber from fixed S0 | `Hodge-S2：S₀の特殊ファイバー同定`, chat `[ID omitted]`, active while this snapshot was made | Attempt87 local equation reductions; coefficient/chart crosswalk; Attempt65 candidate status | Attempt87 is equation-level. It does not establish the global localized Rees/Proj model or gluing. The Attempt65 candidate and three attempt65-run packet directories are present. The source note says PREPARED_NOT_RUN, and the run directories contain no saved output or runner-status receipt in the checked inventory; there is therefore no accepted build evidence here. This inventory does not prove whether an unrecorded process ever ran. Y/Z atlas, global model and selected-X binding remain open. |
| Common H2, four divisors and Frobenius | `共通H²対象への証拠を結合`, chat `[ID omitted]`, latest observed status `notLoaded` with a completed prior turn | Conditional consumer signature and selected-model producer boundary | The abstract conditional split is not a selected-X producer. Actual cycle classes, divisor labels/order, selected H2 and Frobenius/count input remain to be bound on one X. |
| N1–N9 to X | `Hodge-S2 Frobenius計算をXに結合`, chat `[ID omitted]`, latest observed status `notLoaded` with a completed prior turn | Saved-row audit and later N9 parity-reduction note | Follow-up 993 conditionally supplies the displayed-model trace/parity bridge under its smooth-projective-K3, same-four-divisor-Gram and accepted-count premises. That conditional bridge does not by itself identify the selected S0 special fiber or its H2; same-object binding remains open. Current live owner status after the observed completed turn is UNKNOWN. |

Chat status labels describe the app readback at consolidation time only; `notLoaded` does not mean the work was stopped. Consult the live chats and exact current receipts before relying on status.

## Reading order

1. [Attempt65 Z-chart candidate status](snapshots/attempt65-z-chart-candidate-status.md) — prepared packet snapshot; no saved run receipt or acceptance.
2. [Attempt87 equation-level result](snapshots/attempt87-local-chart-equations.md) — locally accepted Lean result and its explicit limits.
3. [Special-fiber coefficient/chart crosswalk](snapshots/f730-dickson-lift-special-fiber-crosswalk.md) and [tensor specialization interface](snapshots/g4-tensor-specialization-k-algebra-interface.md) — chart-level route and remaining typed interfaces.
4. [Follow-up 993 displayed-model bridge](snapshots/followup-993-displayed-model-etale-trace-bridge.md) records the conditional ordinary bridge and its premises.
5. [N1–N9 selected-X audit](snapshots/selected-x-premise-and-n1-n9-audit.md) and [N9 parity static audit](snapshots/n9-ntt-parity-contraction-static-audit.md) — arithmetic evidence separated from geometric binding.
6. [Same-H2 producer boundary](snapshots/same-h2-four-divisor-cycle-class-producer-boundary.md) — exact conditional consumer fields and missing selected-model producer.
7. [Minimal open obligations](snapshots/minimal-open-obligations-2026-12-05.md) — broader dated dependency map; use as a historical snapshot, not a live state source.

## Ownership rule

Use this folder as the single entry point for these three related lanes. Follow each snapshot's original path and hash to inspect its canonical source and complete attempt package. internal workspace remains the owner of its existing computation and formalization archive; the Science work tree remains the source for the copied reports and current attempt packets. Update this hub only by adding a dated snapshot and refreshing the source manifest after verifying the corresponding owner artifact. Do not silently replace older snapshots.

## 2026-12-09 audit addendum

The latest lane-local read-only audit is copied at [Attempt65 packet and typed-bridge audit](snapshots/attempt65-current-packet-and-typed-bridge-audit.md). Its source is the Science handoff listed in `SOURCE-MANIFEST.md`; this copy is byte-for-byte and does not replace the source of record.

At the latest readback, the special-fiber chat was active; the common-H2 and N1–N9 owner chats returned `notLoaded`, which is not evidence that either lane stopped. The audit records Attempt65 as unaccepted with no saved run evidence, distinguishes Attempt64's failed result, and keeps the locally accepted Attempt89/90/96/271 chain separate from the still-open finite-family point producer, infinity-fiber producer, global/selected-model binding, and same-H2/Frobenius/cycle transport. Hodge-S2 remains OPEN. This addendum is a dated coordination snapshot, not a live status feed.

## 2026-12-09 Attempt65 packet/Y-chart delta

The read-only packet-variant and Y-chart boundary update is in [this dated snapshot](snapshots/2026-12-09-attempt65-run3-y-chart-readonly-delta.md), with the original Science path and SHA-256 in `SOURCE-MANIFEST.md`. It distinguishes the run2/run3 command packets, records run3's output-parent fix, and keeps Attempt311's local Y-fiber smoothness separate from the uncompiled Y coefficient square. No Lean run or proof-state change is reported.
