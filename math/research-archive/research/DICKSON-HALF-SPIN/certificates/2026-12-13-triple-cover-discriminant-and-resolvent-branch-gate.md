# DICKSON-HALF-SPIN / cubic discriminant and quadratic-resolvent branch gate

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** conditional necessary condition for a finite flat cubic cover only. It does not obstruct a generically finite rational map in general and does not construct the required correspondence.

## Setup

Assume a finite flat degree-three map `f:X→S0` from a smooth projective
surface `X=C×D`, with `g(C)=g≥2`, `g(D)=h≥2`, to the fixed smooth K3
surface `S0`. Let `E` be its rank-two Tschirnhausen bundle in the convention
`f_*O_X=O_S0⊕E`, and put `χ=(g−1)(h−1)`.

The preceding finite-smooth-cover calculation gives

`c1(E)^2=10χ+36`.

## Discriminant divisor

The trace pairing on the locally free rank-three algebra `A=f_*O_X` is a
map `A→A∨`. Its determinant is a section of `(det A∨)²`, so its divisor
`D_disc` has line bundle `(det A)^{-2}`. Since `det A=det E`,

`[D_disc]=−2c1(E)` in `Pic(S0)`, and hence

`D_disc²=4c1(E)²=40χ+144=8(5χ+18)>0`.

This is a statement about the discriminant divisor with its scheme
multiplicities. In the standard triple-cover notation, the cited source
writes `D=2D′+D″`, where `D″` is effective and 2-divisible and is the
branch divisor of the associated double cover; when the triple cover is
not totally ramified, `D` itself is the branch locus of the cubic map.
Therefore the class and square computed above must not be assigned without
qualification to the reduced branch divisor of the quadratic resolvent.

## What follows for the quadratic resolvent

For a connected non-Galois cubic function-field extension, the normal
closure has group `S3`; the fixed field of `A3` is a quadratic extension
of `C(S0)`. Its normalization is the quadratic resolvent. If this double
cover were finite étale over `S0`, it would be a connected étale cover of
a simply connected complex K3 surface, which is impossible. Thus its
normalization cannot be everywhere étale. This forces nontrivial
branching after normalization, but the relation between that branch
divisor and `D_disc` requires tracking the even multiplicities and
singularities; the numerical square above alone does not determine it.

Even an effective divisor of positive square in the indicated even
discriminant class is compatible with a Néron–Severi lattice of rank four:
rank alone does not prohibit a positive-square algebraic class. No
contradiction with frozen `ρ(S0)=4` is obtained here.

## Scope limits

- The argument assumes a finite flat cubic cover with smooth source
  `C×D`. It does not apply as stated to a rational map resolved by
  blowups, a singular finite Stein factor, or a non-finite correspondence.
- It gives neither the S3 closure nor the quadratic resolvent explicitly.
- It gives no algebraic cycle in `S0×C+×C−`, no Chow identity, and no
  nonzero half-spin/equalizer projection.
- No conclusion is drawn from Picard rank alone.

## Source and provenance

Primary source: Garbagnati–Penegini, “Triple covers of K3 surfaces,”
Nagoya Math. J. 248 (2022), especially §2.1–2.2. The paper states that
`O_Y(D)=∧²E^{-2}`, decomposes `D=2D′+D″`, and identifies the double cover
branched on `D″`; it also gives the smooth triple-cover Chern formulas in
Proposition 2.6. [Cambridge Core article](https://www.cambridge.org/core/journals/nagoya-mathematical-journal/article/triple-covers-of-k3-surfaces/503DD5B819E0D2DB94AF8CA7156BBDC6).

The determinant-line calculation is direct from the trace pairing. The
K3 simply-connectedness input is the standard topological property of a
complex K3 surface. No computation, CAS, Lean, or cover construction was
performed. internal workspace review for this persistent Goal was consumed earlier
and was not repeated. Fixed `S0`, S6 research, support-complex, Hodge-S2,
a separate project, and the live Goal are unchanged.
