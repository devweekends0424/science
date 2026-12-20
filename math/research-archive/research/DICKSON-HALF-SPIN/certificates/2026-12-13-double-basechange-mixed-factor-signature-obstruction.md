# DICKSON-HALF-SPIN / mixed-factor signature obstruction for the double base change

**Track:** `DICKSON-HALF-SPIN / CONSTRUCTION-FIRST-001`  
**Status:** the explicit branched double-base-change curve has no simple rank-four `F`-Hodge substructure with the required half-spin signature, including non-`tau`-stable mixed candidates. This candidate family is closed at the signature gate; the fixed-surface correspondence remains `OPEN`.  
**Predecessor:** `2026-12-13-dickson-half-spin-double-base-change-candidate.md`.  
**internal workspace:** the one local-review allowance for this persistent Goal is consumed as `FAILED_UNCONFIRMED`; not rerun.

## Candidate and established decomposition

Use the explicit curve `C'` from the predecessor: it is the fiber product of the fixed connected cyclic degree-seven cover `C0 -> B` with a connected double cover `B' -> B` of an elliptic curve, branched at two points away from the original four branch points. The involution `tau` is the deck involution of `B'/B`; it commutes with `C7` and therefore with the action of `F=Q(zeta_7)` on the primitive cohomology.

The primitive `F`-Hodge structure decomposes by algebraic projectors as

`V = V^+ ⊕ V^-`, `V^+ = ker(tau-1)`, `V^- = ker(tau+1)`,

with `dim_F V^+=4` and `dim_F V^-=6`. For each embedding representative `j=1,2,3`, the predecessor's Chevalley–Weil calculation gives

`(h^{1,0},h^{0,1})(V^+_j)=(2,2)`,
`(h^{1,0},h^{0,1})(V^-_j)=(3,3)`.

These are Hodge substructures: `tau` is algebraic and commutes with the cyclic-seven action, so `(1±tau)/2` are `F`-linear Hodge idempotents.

## The relevant half-spin factor is simple of `F`-rank four

For `m=dim_E T(S0)=6`, the spin bound in external reference #112, Theorem I.3, has `k=floor((m-1)/2)=2`; its nontrivial irreducible half-spin constituents have complex dimension `2^k=4`. Since `[F:E]=2`, the minimal half-spin curve pieces are `F`-rank four. The factor sought for the wedge-square route is such an irreducible Hodge constituent. This argument only uses that necessary constituent and does not assert that every rank-four sub-Hodge structure is irreducible.

## No mixed rank-four simple factor can have the target signature

Suppose, for contradiction, that a simple `F`-linear Hodge substructure `U ⊂ V` of `F`-rank four has the required signature: one embedding pair has `(2,2)`, and the other two pairs are pure `(4,0)` or `(0,4)`.

Restrict the Hodge idempotent

`e_+ = (1+tau)/2 : V -> V^+`

to `U`. It is a Hodge morphism, so its kernel is a Hodge substructure of the simple `U`. Thus either `e_+|U=0`, or this restriction is injective.

- If `e_+|U` is nonzero, it is injective. Both `U` and `V^+` have `F`-rank four, so it is an isomorphism `U ≅ V^+`. Then `U` has type `(2,2)` at every embedding pair, contradicting the two required pure compact-place types.
- If `e_+|U=0`, then `U ⊂ V^-`. At every embedding, both Hodge dimensions of `V^-` equal three. Hence `h^{1,0}(U_j)≤3` and `h^{0,1}(U_j)≤3`, which rules out a pure rank-four type `(4,0)` or `(0,4)` at either compact place.

Both cases contradict the half-spin signature. This includes a candidate `U` that is not initially assumed `tau`-stable: the projector restriction dichotomy handles it directly.

## Scope and next obligation

This closes the mixed-factor exception for this specific curve `C'` and this specific involution decomposition, provided the factor is the simple rank-four half-spin constituent required by Theorem I.3. It does not rule out other branched covers, other cyclic-seven covers with an additional splitting algebra, noncyclic covers, or other Prym families. It constructs no algebraic map from fixed `T(S0)` into a curve-product equalizer and proves no external-cycle nonvanishing.

**NEXT_MINIMAL_OBLIGATION:** choose a different explicitly defined curve/Prym whose algebraic projector has the required half-spin signatures, then separately construct the nonzero algebraic correspondence from fixed `S0` to the specified equalizer. The current double-base-change candidate must not be revisited as a mixed-signature escape.

**Goal:** `ACTIVE / OPEN`. Fixed `S0`, Hodge-S2, S6 research, support-complex, and a separate project are unchanged. No exhaustive curve search, Lean/CAS, or heavy computation was used. Primary signature input: external reference #112 v1, Theorem I.3 (spin constituents and the rank-four lower bound): [非公開の参照先は省略]
