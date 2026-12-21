# B2-097: explicit two-axis example in the same ambient space

The saved batch asks for a minimal comparison of complements of one and two
coordinate axes in the same ambient space that creates cohomological degree
two. Here is an explicit instance in the complex affine plane.

Set `M=C^2` with coordinates `(x,y)`. Let `D_1=V(x)` be one coordinate axis,
and let `D_2=V(x)∪V(y)` be the union of both coordinate axes. Then

`U_1=M\\D_1 ≅ C^*×C`, and `U_2=M\\D_2 ≅ (C^*)^2`.

Since `C` is contractible and `C^*` deformation retracts to `S^1`,
`U_1` has the homotopy type of `S^1`, so
`H^2(U_1,Q)=0`. The space `U_2` has the homotopy type of `T^2`; its rational
cohomology is the exterior algebra on two degree-one generators, so
`H^2(U_2,Q)≅Q`.

Thus adding the second coordinate axis changes ordinary cohomology in degree
two from zero to one dimension, with the ambient space held fixed. This is an
exact paper-level example for B2-097's stated existence/comparison task; it
does not require identifying the example with any S6 geometric boundary and
is not a Lean receipt. If the intended phrase “coordinate axes” was meant to
specify another ambient space or coefficient theory, that stronger identity
is not supplied by the saved item description and would need a separate
statement.

No source or ledger was edited. No checker, AutoFA, Lean, CAS, or scan was run.
