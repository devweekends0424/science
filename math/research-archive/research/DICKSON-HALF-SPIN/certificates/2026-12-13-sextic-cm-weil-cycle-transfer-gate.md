# DICKSON-HALF-SPIN / sextic-CM Weil-cycle transfer gate

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** the available secant-sheaf algebraicity theorem does not provide the G3 cycle for the fixed Dickson target. It gives a possible research interface for auxiliary Weil classes, but no transfer from those classes to the required mixed K3/half-spin class is known here.

## Fixed half-spin carrier dimensions

Conditionally on the frozen half-spin package, `F=Q(ζ7)` is a CM field of
degree six, and each rank-four `F` weight-one carrier `U_±` has rational
dimension 24 and defines an abelian variety `A_±` of dimension 12. The
balanced half-spin Hodge type gives multiplicity two in each of the six
embedding eigenspaces of `H^{1,0}` and `H^{0,1}`. Thus `A_±` has the numerical
shape of a Weil-type abelian variety for the sextic CM field `F` with
`K`-rank four. In Markman's notation this is `d=4`, so the Weil classes lie
in `H^4` and have codimension two; the abelian variety dimension is
`2n=12` (his `n=6`). This observation is conditional on the actual algebra embedding,
polarization, and balanced type from the fixed half-spin package.

## What the inspected secant-sheaf source proves

Markman's *Secant sheaves and Weil classes on abelian varieties* (arXiv
2509.23403, version dated 22 March 2026) describes a general strategy for
CM fields `K/F`, with candidate Weil classes in degree `d=4g/[K:Q]`. Its
proved algebraicity theorem is implemented for imaginary quadratic `K`:
all Weil classes on split Weil-type abelian sixfolds and all Weil-type
abelian fourfolds. The paper explicitly says its general-CM strategy is
fully implemented only for dimension at most six and imaginary quadratic
`K`; it describes higher-degree CM fields as expected future applications.
The later sections' proposed secant sheaf mechanism requires a concrete
semiregular object; it is not an unconditional algebraicity theorem for
all sextic-CM Weil classes.

Consequently the quadratic-imaginary split-sixfold theorem cannot be
transferred to these 12-dimensional `F`-carriers by matching the word
“Weil class” or by matching a determinant representation. Even if an
auxiliary Weil class on `A_+` or `A_-` were shown algebraic, the G3 target
is the mixed class in

`H^4(S0 × A_+ × A_-, Q) ∩ H^{2,2}`

whose `T(S0)` component maps to the prescribed nonzero half-spin equalizer.
An algebraic class on either abelian factor alone does not provide that
incidence with `T(S0)`, nor does the G2 cohomological splitting produce a
Chow class.

## Exact open interface

The remaining G3 datum is a cycle

`Γ_A ∈ CH²(S0 × A_+ × A_-)_Q`

whose cohomology class has the prescribed projected action on `T(S0)`.
The known route through complete-intersection curves and Jacobian
projectors transports such a cycle to `C_+ × C_-` once `Γ_A` exists, but
does not create `Γ_A`. The needed new input must therefore be either:

1. a concrete algebraic incidence or universal-object construction on the
   fixed product that realizes this specific mixed Hodge class; or
2. an independently verified theorem whose hypotheses apply to the exact
   sextic-CM carriers and whose output supplies a cycle with the `S0`
   factor and the required equalizer projection.

No such object or theorem has been verified in this task. This is not a
nonexistence result, and no claim about the full Hodge conjecture is made.

## Source and provenance

Primary source inspected: Eyal Markman, “Secant sheaves and Weil classes on
abelian varieties,” arXiv:2509.23403v1, especially Introduction §§1.1–1.2,
Theorem 1.2, and the stated scope of §§2–11.
[arXiv abstract and source](https://arxiv.org/abs/2509.23403).

The carrier dimension and balanced multiplicities follow from the
conditional rank-four `F` half-spin specification; no explicit abelian
variety or polarization was constructed in this note. This is a bounded
source-applicability audit, not a claim that no later or other theorem
exists. No computation, Lean/CAS, or heavy search was performed. internal workspace
review remains consumed as `FAILED_UNCONFIRMED` for this persistent Goal;
it was not repeated. Fixed `S0`, S6 research, support-complex, Hodge-S2,
a separate project, and the live Goal are unchanged.
