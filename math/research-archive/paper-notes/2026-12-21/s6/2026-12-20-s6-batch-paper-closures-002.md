# S6 Lean batch: further exact paper-level reductions

This is a paper proof memo bound to the skipped-item descriptions in the
read-only saved batch. No source, ledger, checker, or AutoFA file was changed.
No executable proof, checker, Lean, CAS, or search over coefficients was run.
These are not formal-verification receipts.


## B1-039 — stalk of a higher direct image for a locally trivial bundle

Let `f:E→B` be a locally trivial fiber bundle with fiber `F`, with `B`
locally contractible and a basis of contractible trivializing neighborhoods.
Let `L` be a finite-rank local system on `E`. For `b∈B`, choose a sufficiently
small contractible trivializing neighborhood `U`. Under `f^{-1}(U)≅U×F`, the
restriction of `L` is isomorphic to the pullback of its restriction `L_b` to
one fiber: the projection `U×F→F` is a homotopy equivalence and `U` is
contractible. Hence

`H^q(f^{-1}(U),L) ≅ H^q(F,L_b)`.

The maps in the stalk colimit over smaller such neighborhoods are the same
fiber identification. By the stalk formula for derived direct image,
`(R^q f_*L)_b = colim_{b∈U} H^q(f^{-1}(U),L)`, giving
`(R^q f_*L)_b≅H^q(F,L_b)`. This is local and makes no assertion for a general
non-locally-trivial map.

Status: `EXACT_PROVED` on paper with the stated local hypotheses; not
Lean-verified.

## B1-040 — Leray five-term sequence and transgression

Assume the first-quadrant Leray spectral sequence
`E_2^{p,q}=H^p(B,R^q f_*L) ⇒ H^{p+q}(E,L)` converges with its usual
filtration. Its five-term exact sequence begins

`0 → H^1(B,R^0 f_*L) → H^1(E,L) → H^0(B,R^1 f_*L)`
`  --d_2^{0,1}→ H^2(B,R^0 f_*L) → H^2(E,L)`.

The map `d_2^{0,1}` is the transgression. Exactness says that a global section
of `R^1 f_*L` lifts through the degree-one edge map precisely when it lies in
`ker d_2^{0,1}`; the image of the transgression is the kernel of the next
map to `H^2(E,L)`. This identifies the listed source, target, and obstruction
without asserting any particular transgression is zero.

Status: `EXACT_PROVED` on paper from the stated spectral-sequence hypotheses;
not Lean-verified.

## B1-050 — proper pushforward when image dimension drops

Let `g:X→Y` be proper and `Z⊂X` an irreducible closed subvariety of dimension
`d`. In the proper pushforward on cycles, `g_*[Z]` is zero by definition if
`dim g(Z)<d`. (Only when `dim g(Z)=d` is the pushforward the generic degree
times `[g(Z)]`.) Linearity gives the same conclusion for every cycle whose
irreducible components all have lower-dimensional image.

Status: `EXACT_PROVED` on paper at the cycle-group scope; not Lean-verified.
This does not prove that a particular exceptional component has
lower-dimensional image.

## B1-054 — image dimension as transcendence degree

Let `k` be algebraically closed, `X` an integral finite-type variety over `k`,
and let
`φ:X→A^m_k` be a morphism. Give the closure `Y=\overline{φ(X)}` its reduced
structure. The induced map `X→Y` is dominant, so the coordinate ring map
`k[Y]→k(X)` is injective. The image of `k[z_1,…,z_m]` in `k(X)` is exactly
`k[Y]`; its fraction field is `k(Y)`. Therefore

`dim Y = trdeg_k k(Y) = trdeg_k k(φ_1,…,φ_m)`.

The first equality is the dimension theorem for integral finite-type
varieties. The same statement applies to a projection after choosing affine
coordinates on its target. It does not identify the dimension of an
unclosed image with a Krull dimension.

Status: `EXACT_PROVED` on paper with these finite-type/integrality
hypotheses; not Lean-verified.

## B1-056 — partial projection bound by touched blocks

Let `k` be algebraically closed, `X` a finite-type variety over `k`, and let
`φ:X→∏_{j∈J} V_j` be a morphism to a finite product. For each touched block
`j` let `Y_j` be the reduced closure of its coordinate image, and assume
`dim Y_j≤1`. The closure of the partial image in the blocks `T⊂J` is a closed
subvariety of `∏_{j∈T}Y_j`. Dimension is monotone for closed subvarieties,
and the dimension of a finite product is the sum of dimensions; hence

`dim \overline{pr_T(φ(X))} ≤ Σ_{j∈T} dim Y_j ≤ |T|`.

If `X` has finitely many irreducible components, apply the bound to each
component and take the maximum. This is the image bound; it does not by itself
establish the premise `dim Y_j≤1` for any specific block.

Status: `EXACT_PROVED` on paper under the stated variety hypotheses; not
Lean-verified.

## B1-091 — compact-support duality in real dimension eight

For an oriented finite-type real 8-manifold `M` and a finite-rank local system
`L` over a field, Poincaré duality with local coefficients gives the perfect
pairing

`H_c^6(M,L) × H^2(M,L^*) → k`.

Equivalently, `H_c^6(M,L)^*≅H^2(M,L^*)`. Orientation removes the orientation
local-system twist. This is the same duality theorem as B1-036 in a different
dimension and degree; it does not infer vanishing of either group.

Status: `EXACT_PROVED` on paper with the stated manifold/local-system
hypotheses; not Lean-verified.

## Scope and remaining work

These proofs cover only the abstract claims named above. All corresponding
saved batch rows remain unstarted because this memo is not a Lean receipt and
the read-only ledger was not changed. In particular the local hypotheses in
B1-039, the spectral sequence and convergence assumptions in B1-040, and the
image-dimension premises in B1-054/056 still need binding to their intended
geometric objects before those lemmas can be used downstream.
