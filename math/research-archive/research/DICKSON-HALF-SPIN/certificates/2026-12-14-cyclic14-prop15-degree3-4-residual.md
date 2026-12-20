# Chen--Martin degree-three/four residual for the fixed cyclic-14 pair

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** candidate-specific rational-map exclusions sharpened; exact carrier gonalities, graph constructions, and the general G3 cycle remain open.

## Fixed data and source theorem

Keep the fixed target

`S0: y²=x³+x+1+(x+2)D7(t)`

and the explicit genus-26 cyclic-14 carriers `C+`, `C-` with exponent vectors
`(1,1,1,1,5,5)` and `(13,13,13,9,3,5)`. The preceding degree certificates give

`gon(C+), gon(C-) ∈ {4,6,7,8}`.

Chen--Martin, Proposition 1.5, states: if positive-genus curves `C1,C2` have
`gon(C1)=d`, `g(C1)>(d−1)(e−1)`, and `gcd(d,e)=1`, then there is no dominant
rational map of degree `e` from `C1×C2` to a surface with `q=0`. The source is
Chen and Martin, “Rational maps from products of curves to surfaces with
`p_g=q=0`,” Proposition 1.5, available at
https://w3.impa.br/~olivier.martin/paper4.pdf and
https://arxiv.org/abs/2111.08194.

The fixed `S0` is a K3 surface, so `q(S0)=0`. The theorem applies to a dominant
rational map from this product to this target, with its actual degree. It does
not require the gonal pencil to be unique.

The same paper's Theorem A assumes both `p_g(S)=0` and `q(S)=0`; it is not
applicable here because `p_g(S0)=1`. The exclusions below use Proposition 1.5,
whose stated target hypothesis is only `q(S)=0`.

## Degree three

For `e=3`, the inequalities and coprimality checks are:

| `d` | required bound `26 > 2(d−1)` | `gcd(d,3)=1` | conclusion |
|---:|---:|---:|---|
| 4 | `26>6` | yes | degree-three map excluded |
| 6 | `26>10` | no | Proposition 1.5 does not apply |
| 7 | `26>12` | yes | degree-three map excluded |
| 8 | `26>14` | yes | degree-three map excluded |

If either carrier has gonality `4`, `7`, or `8`, use that factor as `C1` and
the proposition excludes every dominant rational degree-three map
`C+×C- ⇢ S0`. Since both gonalities lie in `{4,6,7,8}`, the only residual
gonality stratum not excluded by this theorem is
`gon(C+)=gon(C-)=6`.

In particular, the rational split-base-change case with degree six over
`P1_x×P1_t` would give a degree-three lift to `S0`. For this fixed carrier
pair it is excluded unless both gonalities are six. The square-class and
lift hypotheses remain necessary; this statement does not construct such a
base change.

## Degree four

For `e=4`, only `d=7` among `{4,6,7,8}` is coprime to four, and
`26>3(7−1)=18`. Thus a dominant rational degree-four map
`C+×C- ⇢ S0` is excluded if either carrier has gonality seven. The proposition
does not exclude degree four when the available gonality witnesses are 4, 6,
or 8.

## Scope and next obligation

- This sharpens only rational-map graph candidates for the displayed pair.
- A dominant rational map `C+×C- ⇢ S0` of degree `e`, if constructed, gives a
  graph correspondence with nonzero full mixed `H^{2,0}` action. This result
  neither constructs that map nor proves its algebraic `F`-equalizer
  projection is nonzero.
- No conclusion follows for non-graph cycles in
  `CH²(S0×C+×C-)_Q`, other carrier pairs, or arbitrary G3 constructions.
- The exact gonalities remain unknown. Only if both are six does the
  degree-three graph route survive this proposition; the degree-four route
  survives unless one is seven.
- G3/G4 remain `OPEN`; no completion percentage is assigned.
- Fixed `S0`, the independent research lanes, and internal workspace's persistent
  `FAILED_UNCONFIRMED` status are unchanged. The consumed internal workspace review is not
  repeated.

This is a conditional exclusion for a fixed curve pair, not a proof of the
Hodge conjecture or a claim that all algebraic correspondences are graph
cycles.
