# Attempt65 packet-variant and Y-chart read-only delta

Date: 2026-12-09 11:13:44 
Scope: read-only revalidation of distinct Attempt65 packet roots, the Y-chart smoothness receipt, and the still-open scalar-map interface. No Lean/Lake/test/computation, source edit, Goal mutation, or proof-status promotion.

## Attempt65 packet identities

The four current directories `attempt65`, `attempt65-run1`, `attempt65-run2`, and `attempt65-run3` all contain the same candidate theorem source SHA-256 `[原本のハッシュは省略]`. They are separate physical packet roots, not interchangeable attempt receipts.

- `attempt65` and `attempt65-run1` have source/setup files only. Their roots contain no frozen `command.json`, output, authorization receipt, run claim, execution record, compile log, or theorem OLean.
- `attempt65-run2` binds `command.json` SHA-256 `[原本のハッシュは省略]`, driver SHA-256 `[原本のハッシュは省略]`, and driver-plan SHA-256 `[原本のハッシュは省略]`.
- `attempt65-run3` binds a distinct `command.json` SHA-256 `[原本のハッシュは省略]`, driver SHA-256 `[原本のハッシュは省略]`, and driver-plan SHA-256 `[原本のハッシュは省略]`.

Both custom driver plans list ten Lean child commands and the same declared 180-second outer timeout / 65,536-byte output limit. Static driver comparison found one consequential setup difference: run2 creates the shared `output/deps` directory but never creates each nested OLean output parent; the bounded runner source itself contains no directory-creation step. The packet's output directories are currently absent, leaving run2 dependent on whether Lean creates that missing nested parent itself; that behavior was not established in this read-only review. Run3 adds `Path(c['output']).parent.mkdir(parents=True, exist_ok=True)` before each child, addressing that specific setup gap. This makes run3 the better-prepared driver packet, but does not establish that it has run or that its theorem compiles.

Neither run2 nor run3 has an `AUTHORIZATION-RECEIPT.json`, `RUN-CLAIM.json`, execution record, or `output/` directory. No exact same-item Attempt65 challenge approval is established in the inspected live-thread turns. No packet was launched. The README in the plain `attempt65` directory has a historical opening that says no manifest/plan exists, followed by a dated 2026-12-08 update recording that its candidate packet and manifest do exist; the later dated paragraph is the operative packet-state note.

## Y-chart evidence boundary

Saved Attempt311 at `math/hodge/4d/lean-artifacts/2026-10-31/followup-340-actual-y-exceptional-fiber/attempt311/` has source SHA-256 `[原本のハッシュは省略]`, OLean SHA-256 `[原本のハッシュは省略]`, and saved exit `0`. Its `#print axioms` output for `actual_y_rees_exceptional_fiber_standardSmooth` is `[propext, Classical.choice, Quot.sound]` with no `sorryAx`. The exact conclusion is standard smoothness of `YReesChart ⧸ actualIdeal`, after an algebra equivalence to the strict-transform model fiber. This is accepted local exceptional-fiber evidence for that quotient carrier.

This result does not prove the generic Y affine-quotient-to-Proj ring equivalence preserves the `F₅[T]` base map. The separate candidate in `coordination/handoffs/2026-11-28-g4-y-chart-base-scalar-compatibility-candidate.md` remains explicitly uncompiled. Its consumer-shaped target is the constant image under `yChartAffineQuotientToProjChartRingEquiv_generic W`, followed by the degree-zero coefficient algebra map. The induced Spec triangle, Y/Z overlap restrictions and cocycle, global surface, and selected-S₀ binding remain separate open obligations.

## Next step and status

Preserve the packet identity distinction. After an exact Attempt65 packet receives same-item approval and is actually accepted, continue with the Y scalar-square/structure-map comparison; do not redo Attempt311 smoothness. Before then, the safe progress is static source comparison only. The finite-parameter `Spec K` point equivalence, resolved infinity fiber's map into the same global model, and transport to common `H²_et`/Frobenius/four cycle classes are still open. Hodge-S2 remains OPEN and the Goal remains ACTIVE.
