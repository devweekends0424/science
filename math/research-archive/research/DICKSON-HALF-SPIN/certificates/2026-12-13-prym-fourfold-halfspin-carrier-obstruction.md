# DICKSON-HALF-SPIN / fourfold Prym-copy carrier fails the half-spin test

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** a natural carrier proposal built from four copies of one reconstructed Prym fiber cannot realize the fixed rank-four half-spin module under the full fixed-target Hodge-group hypothesis. This excludes this proposal only; it does not obstruct other Pryms or G3 cycles.

## Candidate carrier

Let `P_X` be one smooth fiber of the reconstructed three-dimensional Prym
family. The dihedral degree-seven cover gives the nontrivial rational
`C7`-representation on `H^1(P_X,Q)`, of dimension six. Its commutant
contains `E=Q(ζ7+ζ7^{-1})`; hence, in the natural representation-theoretic
model, `H^1(P_X)` has rank two over `E`.

A tempting way to match the required rational dimension 24 is to take
`A_+=P_X^4` and let `F=Q(ζ7)` act on the four-copy multiplicity space as
`F⊕F` over `E`. Then `U=H^1(A_+,Q)` has rank four over `F`. This is an
actual candidate family/type, conditional on choosing an `F`-compatible
polarization and the balanced signature; the rank count alone does not
establish those polarization conditions.

## Hodge-group obstruction

Assume the frozen half-spin package's full derived Hodge group on the fixed
transcendental space:

`Hg(T)^{der}=Res_{E/Q} SO(T,φ_E)`,

with `rank_E T=6`. The standard six-dimensional representation is
irreducible over each factor `SO_6`.

By contrast, an `E`-action on `H^1(P_X)` of `E`-rank two forces its Hodge
group into the centralizer of `E` inside the polarized group; its derived
part is contained in `Res_{E/Q} SL_2` (dimension at most `3[E:Q]=9`).
Taking four copies and changing the multiplicity-space `F` action does
not enlarge the connected Hodge group: it still acts through this
rank-two representation with multiplicity. Thus the resulting
`∧²_F U` cannot carry the full irreducible six-dimensional `SO_6`
representation required by

`∧²_F U ≅ T⊗_E F`.

More explicitly, after splitting the two-dimensional multiplicity space,
the exterior-square representation has the Cauchy decomposition

`∧²(H⊗M) ≅ (Sym² H⊗∧² M) ⊕ (∧² H⊗Sym² M)`,

of ranks `3+3` over `F`; under the derived `SL₂` action the first is a
three-dimensional symmetric-square representation and the second is
trivial on the `H` factor. It is reducible and cannot equal the standard
irreducible `SO₆` representation. This is a representation obstruction,
not just a dimension mismatch.

## Scope and consequence

- The proposal `A_+=P_X^4` with multiplicity-space `F` action is rejected
  as the required half-spin carrier, even if its polarization and balanced
  type can be arranged.
- No general obstruction is proved for other Prym varieties, other
  isogeny factors, or non-product rank-four `F` modules.
- No algebraic cycle on `S0×A_+×A_-` is constructed, and G3 remains OPEN.
- The argument is conditional on the full fixed-target Hodge-group and
  half-spin identification, exactly as the fixed package states; it does
  not upgrade those premises.

## Dependencies and provenance

- Reconstructed degree-seven relative Prym and its curve family:
  `2026-12-12-dickson-half-spin-relative-prym-family-construction.md`.
- Fixed SO6/half-spin representation package and its conditional status:
  `math/hodge/s6/reports/2026-12-10-alt-ag-001-curve-interface-audit.md`.
- Standard Cauchy formula for the second exterior power of a tensor
  product, applied to two rank-two factors.

No computation, Lean/CAS, curve search, withdrawn OpenAI theorem, or other
lane modification was used. internal workspace review remains consumed as
`FAILED_UNCONFIRMED` for the persistent Goal and was not repeated. Fixed
`S0`, S6 research, support-complex, Hodge-S2, a separate project, and the active Goal are
unchanged.
