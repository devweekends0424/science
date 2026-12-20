# Six-branch cyclic-7 curves cannot have the required half-spin signature

**Status:** `OBSTRUCTED` for the six-branch cyclic-7 curve candidate only. No
primitive rank-four `F=Q(zeta_7)` eigenspace of such a curve has the signature
required by the half-spin representation attached to the fixed cubic field
`E=Q(zeta_7+zeta_7^{-1})`. This does not rule out other curves or other
geometric carriers, and does not address the fixed-target algebraic
correspondence.

## Candidate and required signature

Consider a cyclic degree-seven cover of `P1` with exactly six branch points,
all fully ramified. After choosing one branch point as infinity it has the
form

`C: y^7 = product_{i=1}^6 (x-a_i)^{e_i}`,

where `e_i in {1,...,6}` and `sum e_i = 0 mod 7`. Its genus is twelve by
Riemann--Hurwitz. Each primitive character eigenspace of `H^1(C,Q)` has
dimension four over `F`; thus these are the minimal rank-four cyclic-7
carriers one might try for Theorem I.4.

For the cubic real field `E`, the target K3-type structure has one real place
of signature `(2,4)` and two negative-definite places. A rank-four half-spin
piece must therefore have one conjugate character pair of Hodge dimensions
`(2,2)` and two conjugate pairs of pure dimensions `(4,0)` and `(0,4)` (the
weight-zero rank-one twist can interchange the pure orientations). In terms
of the three pairs `{j,-j}` in `(Z/7)^times`, the necessary unordered pair
pattern is

`{(2,2), (0,4), (0,4)}`.

## Exact obstruction

For `j=1,...,6`, write `r_{ij}` for the representative in `{1,...,6}` of
`j e_i mod 7`. The Chevalley--Weil formula gives the character Hodge number

`h_j = (sum_i r_{ij})/7 - 1`,

up to exchanging `j` with `-j` according to the eigencharacter convention.
The sum is divisible by seven because `sum e_i=0 mod 7`. Since
`r_{i,j}+r_{i,7-j}=7`, one has `h_j+h_{7-j}=4`.

If `h_j=0`, the six positive residues `r_{ij}` sum to seven, so their
multiset must be `{1,1,1,1,1,2}`. Suppose two distinct character pairs both
had unordered Hodge dimensions `{0,4}`. Each pair contains a unique index
with Hodge number zero, say `j` and `k`. Then both residue multisets
`{j e_i mod 7}` and `{k e_i mod 7}` equal `{1,1,1,1,1,2}`. Multiplying the
first multiset by `k/j mod 7` must preserve it. Its unique value of
multiplicity five is `1`, so this multiplier must be `1`; hence `k=j`,
contradicting that the pairs were distinct. Therefore at most one of the
three conjugate character pairs can have dimensions `{0,4}`.

The required half-spin pattern has two such pairs. It is impossible for this
candidate, independent of the branch-point positions. The obstruction uses
only the Chevalley--Weil eigenspace formula and elementary arithmetic modulo
seven; no parameter search is needed.

## Scope and consequence

- Six-branch cyclic-7 rank-four curve pieces with the required half-spin
  signature: `OBSTRUCTED`.
- Cyclic covers with a different number of branch points, noncyclic covers,
  or unrelated curve constructions: not addressed.
- Algebraic `F`-actions and the algebraic equalizer projector, conditional
  on suitable carriers: unaffected.
- A nonzero algebraic correspondence from fixed `S0` to the curve equalizer:
  `OPEN`.
- No Hodge conjecture resolution or novelty claim is made. The withdrawn
  OpenAI paper is not used; S6 research, support-complex, Hodge-S2, and a separate project are
  unchanged. internal workspace remains `FAILED_UNCONFIRMED` and was not retried.

## Source and provenance

- external reference #112 v1, Theorem I.3 and Theorem I.4 for the required rank-four
  half-spin setup and its conditional use; the source explicitly states
  that it proves no new case of the Hodge conjecture with `m>=5`:
  [非公開の参照先は省略]
- The Chevalley--Weil formula is used in its standard cyclic-cover form;
  the residue expression above also follows by counting eigendifferentials
  on the displayed cover.
- Local bounded calculation (exploratory cross-check only): all 6,666
  admissible exponent vectors were screened; none has pair pattern
  `{(0,4),(0,4),(2,2)}`. The proof above is independent of that enumeration.
