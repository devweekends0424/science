# Dickson K3 surfaces: finite-field arithmetic and conditional Hodge reductions

Keywords: Hodge conjecture, K3 surface, real multiplication, algebraic cycles, transcendental lattice, Frobenius, Dickson polynomial, Kuga–Satake, Pfaffian, finite-field character sum, multidimensional number-theoretic transform.

The affine equation studied is
$$y^2=x^3+(D_7(t)+1)x+2D_7(t)+1,$$
where $D_7(t)=t^7-7t^5+14t^3-7t$.

The finite-field character sum is defined directly from this equation and does not depend on a proof that a particular compactification is a K3 surface.

- [Exact arithmetic, theorem proofs and reproduction](n9-character-sum.md)
- [Conditional Frobenius reconstruction](frobenius-polynomial.md)
- [Conditional S² / S⁶ research reductions and open obligations](s2-s6-reductions.md)
- [C++17 source](n9_exact.cpp) and [execution output](n9_exact_results.txt)

The Hodge conjecture for the specific square and sixth power is not claimed proved. Geometric model identification, specialization and the full dependency chain require separate verification. No formal proof or Lean files are included in this release.

## Formula notes, 2026-12-02 (LV.17–24)

- [Picard rank and parity](picard-parity-reduction.md)
- [Middle exterior and trace tests](middle-exterior-trace.md)
- [Pell–Wronskian obstruction](pell-wronskian-obstruction.md)
- [Singular graph obstruction](singular-graph-obstruction.md)

These are preliminary formula notes with explicit scope; no new Lean pass or main theorem closure is claimed.

## S^6 conditional reductions

- [Japanese research note v0.1](s6-conditional-reductions/README.md)
- [English research note v0.2](s6-conditional-reductions/README.en.md) and [supplementary proofs](s6-conditional-reductions/SUPPLEMENT.en.md)
