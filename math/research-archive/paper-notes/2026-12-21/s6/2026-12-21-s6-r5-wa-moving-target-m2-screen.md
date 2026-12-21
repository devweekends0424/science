# S6-R5 — moving weighted-Abel target with multiplicity two

Scope: one paper-only changed-input screen derived from the recorded moving-
fiber construction. The six weights and fixed Dickson model are unchanged.
No coefficient scan, computation, Lean/CAS run, external call, Goal mutation,
or R5 acceptance.

## Candidate source

Retain `a=(-5,-3,-1,2,5,8)`, a smooth genus-five member `C` of the recorded
linear system, its hyperelliptic involution `iota`, and pencil class `H`.
For an auxiliary mark `z in C`, replace the previous moving target by

```text
L_(2,z) = O_C(3H + 2z - 2 iota(z)) = O_C(H + 4z) in Pic^6(C).
```

The equality uses `z+iota(z) ~ H`. Keep the marked-base cut
`h(z)=l(C)`. At the recorded Weierstrass mark `z=D`, `2z~H`, so
`L_(2,D)=O_C(3H)`: the existing rank-five tuple remains a point of this
incidence. The local rank-five implicit-function argument gives a
six-dimensional incidence branch over the five-dimensional marked base,
conditional on the recorded fixed-model smooth-family and rank-five inputs.
On the open of at least five distinct hyperelliptic base values, a tuple
determines its curve: a second member would restrict to a nonzero section
of `K_C=4H`, hence a polynomial of degree at most four on the base, vanishing
at five distinct values, which is impossible. The cut determines `z` with
finite degree. The recorded rank-five criterion for nonzero weights already
implies at least five distinct base values at the starting point. Thus, if
that exact rank-five point lies on the selected m=2 branch and the recorded
smooth-family hypotheses hold, its forgetful fibre is finite and the
six-dimensional branch has six-dimensional image. No separate spreading
from five to six distinct base values is needed. The image closure is then
a codimension-six cycle on `S_0^6`, conditional on those rank-five,
smooth-family, and marked-cut inputs.

This is an actual cycle-source formula conditional on those recorded
geometric inputs. It is not yet a `W`-nonzero witness.

## Construct / Break / Splice record

- **Construct (existing starting mechanism):** the multiplicity-one moving
  target had a component through the rank-five point and a fixed-product
  pushforward cycle.
- **Break:** its involution `J:(p_4,z)->(iota(z),iota(p_4))` preserved the
  incidence because the rearranged equation contained `2p_4-2z`.
- **Splice (one changed retry):** set the target multiplicity to two while
  leaving the six weights, curve, mark cut, and starting tuple fixed.
  The rearranged equation now contains `2p_4-4z`. Under `J` this becomes
  `2 iota(z)-4 iota(p_4)`, which differs by `2(p_4+z-H)` and is not
  identically the original relation. Thus this particular odd-slot
  component-preserving symmetry is removed on the generic incidence.

The check only excludes that one recorded involution. It does not classify
other component stabilizers, establish the selected component's generic
degree without the stated spreading input, or prove that the six induced
maps have a nonzero alternating top pairing.

The simultaneous conjugation `sigma:(p_1,...,p_6,z)->
(iota(p_1),...,iota(p_6),iota(z))` still preserves the changed target:
`sum a_i iota(p_i) ~ 6H-sum a_i p_i`, while
`3H+2 iota(z)-2z = 6H-(3H+2z-2 iota(z))`. At the recorded all-Weierstrass
center it fixes the center. Under the recorded factorwise action by `-1`
on `T`, the diagonal six-slot action is `(-1)^6=+1` on the alternating
six-slot summand, so this symmetry does not force the candidate to vanish.
The extension and action on the fixed `S_0` still require the recorded
fixed-model equivariance premise. This check is consistent with, and does
not strengthen, the prior simultaneous-conjugation analysis in
`weighted-abel-diagonal-001-triple-parity.md`.

There is also a distinct residual involution. On the original six slots set
`Theta(p_1,p_5)=(iota(p_5),iota(p_1))` and leave the other slots and `z`
fixed. Since `iota(x)~H-x`,

```text
-5 iota(p_5)+5 iota(p_1) = -5p_1+5p_5
```

in `Pic(C)`; hence `Theta` preserves the `m=2` incidence. In the variables
`q=iota(p_1), r=p_5`, this is exactly `q<->r`. At a selected mixed center
with distinct Weierstrass labels in slots 1 and 5, it sends the center to
the swapped center, so local center-fixing does not decide whether it
preserves the same normalized component.

Conditional sign test: if `Theta` extends on the fixed `S_0` as the
factorwise deck involution on slots 1 and 5 followed by their transposition,
and each deck involution acts by `-1` on `T(S_0)`, then its action on the
six-slot alternating summand is `(-1)^2` times the transposition sign,
namely `-1`. A `Theta`-invariant component cycle would therefore have zero
`P_W` projection. If `Theta` exchanges two components, their individual
projections need not vanish, although their sum does. The missing exact
input is the same-component versus exchanged-component incidence for this
new marked target. In the mixed center, the two pairings are
`{{q,p_2},{r,p_3}}` and `{{r,p_2},{q,p_3}}`. The recorded marked branch
monodromy proves one relative orbit for each pairing separately, but leaves
whether these orbits lie on the same relative component open. The m=2
mark cut must also be included in that comparison. The old local `J` test
does not settle it.

## Correct global quotient gate

In the global moving-target candidate, `q` and `r` are points of the
hyperelliptic curve `C`, not elements of the same Laurent torus. The
quotient is `Sym^2(C)`, and the ordered double cover is
`C x C -> Sym^2(C)`, branched along the diagonal. Thus the neck expression
`ell^2-4p` is **not** a global discriminant for this candidate. It applies
only after an explicit comparison to the separate Laurent neck model; no
such comparison is established here.

Let `U_2` be the selected irreducible component of the global quotient
incidence over the marked base and let `Y_2` be its ordered pullback. The
first correct test is the generic fibre algebra of `Y_2 -> U_2`, namely
`(p_* O_{Y_2}) tensor_{O_{U_2}} k(U_2)`: is it a field or a product of
fields? The notation `k(Y_2)/k(U_2)` is valid only after the ordered
pullback is known integral.
A transverse intersection with the
diagonal on the generic fixed-marked fibre gives a ramified local double
cover and proves connectedness of that generic fibre's ordered cover; to
infer the generic relative cover is connected, the intersection must occur
on the selected component over the generic marked base. An isolated special
fibre intersection is insufficient. If no ramification is found, that
alone does not prove splitting: a nontrivial unramified double cover is
possible, so a split claim needs a rational ordering section or an
equivalent function-field proof.

If the ordered cover is connected, `Theta` preserves its irreducible
component, and the conditional sign action above forces its `P_W`
projection to vanish. If the cover splits, `Theta` exchanges two component
cycles `Gamma_+` and `Gamma_-`; under the fixed-model equivariance and
projector hypotheses,

```text
P_W[Gamma_-] = -P_W[Gamma_+],
P_W[Gamma_+ - Gamma_-] = 2 P_W[Gamma_+].
```

The split case still requires an exact nonzero pairing for the difference
cycle and the fixed-target identification. The immediate missing geometric
input is therefore a correct description of the selected global quotient
component and its ordered double cover over the generic marked base, not a
square-class calculation in the unrelated neck coordinates.

## Exact remaining test

For the normalization `Y` of the selected six-dimensional incidence branch,
with maps `f_i:Y->S_0` and `g:Y->S_0` recording the six marks and auxiliary
mark, the curvewise Picard relation is

```text
sum_i a_i [p_i] = [H] + 4[z] in Pic(C).
```

After pushing the curvewise relation to `S_0`, it gives the generic
zero-cycle identity

```text
sum_i a_i [f_i(eta)] - 4 [g(eta)] = [F . L] in CH_0(S_0 over C(Y)).
```

Here `H=F|C` pushes to `F . C=F . L`, a fixed zero-cycle class because
`C` stays in `|L|`. The recorded generic-zero-cycle graph/localization lemma
then gives `sum_i a_i f_i^* = 4 g^*` on `T(S_0)`, provided its stated inputs
hold for this normalization: the generic relation descends from any finite
field extension used to define `C` and the marks, the maps extend on a smooth
projective resolution, and the fixed `S_0` has the recorded simplicity and
Hodge-type properties. This is the correspondence bridge; a separate map
from `H^1(C)` to `T(S_0)` is not required. Those inputs must still be bound
to the selected m=2 component rather than inferred from the formula alone.

Even with this identity, nonvanishing is not automatic. Since `a_6=8`,
alternating the relation makes the five repeated-map terms vanish and
reduces the candidate tensor by the factor `4/8=1/2` to the exact evaluation
of

```text
Alt_6 ∫_Y f_1^*(x_1) ... f_5^*(x_5) g^*(x_6),   x_i in T(S_0),
```

followed by the pinned identification with `P_W`. No such evaluation is
established. The cycle therefore remains a proposal, not R5 evidence.

## Tool and status boundary

`universal_progress_checker.py` can record ledger evidence but cannot prove
this pairing. AutoFA's registered workflows analyze evaluation failures and
taxonomy, not algebraic-cycle nonvanishing. Neither was run. Existing Lean
files prove only abstract projector/trace steps and do not fill this
geometric pairing.

- Candidate status: conditional construction proposal; exact nonvanishing
  `OPEN`.
- Fixed `S_0^6` cycle: conditional on the exact rank-five point lying on the
  selected branch, smooth-family hypotheses, and the finite marked cut;
  rank five supplies the five distinct base values needed for generic
  finiteness.
- Positive fixed-product `W` witness: `0/1`.
- S6-MAIN: `BLOCKED`; no Goal status change.
