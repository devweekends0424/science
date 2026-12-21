# S6-R5 / WA-FIVE-NECK-QUOTIENT-001

Date: 2026-12-20 UTC\
Scope: paper-level exact quotient and component-transfer criterion for the
recorded five-neck system. This note does not alter the live Goal or promote
R5. No coefficient scan, CAS, Lean run, or heavy computation was performed.

## Fixed five-neck system

Use the same ordered torus curve as
`weighted-abel-diagonal-001-five-neck.md`:

```text
p = q r,
p^5 w^8 = u^3 v,
5 S_j(q) + 5 S_j(r) = 3 S_j(u) + S_j(v) - 8 S_j(w),  j=1,2,3,
S_j(z) = z^j - z^(-j).
```

Put `ell=q+r` and

```text
h_j = 3 S_j(u) + S_j(v) - 8 S_j(w).
```

The invariant ring for the transposition `q <-> r` is
`C[p,p^(-1),ell]`, and the quotient is given without eliminating `ell` by

```text
p^5 w^8 - u^3 v = 0,
5 ell (p-1)/p - h_1 = 0,
5 (ell^2-2p) (p^2-1)/p^2 - h_2 = 0,
5 (ell^3-3p ell) (p^3-1)/p^3 - h_3 = 0.
```

These equations retain the exact `p=1` fiber. In particular, for any
`epsilon,delta in {+1,-1}`, setting `u=v=epsilon`, `w=delta`, `p=1`,
and `qr=1` solves the original system for every `q in C^*`. Thus the
unsaturated quotient has genuine vertical components at `p=1`.

## Elimination on the moving locus

On `p != 1`, the first Abel equation gives

```text
ell = p h_1 / (5(p-1)).
```

Substitution in the second and third equations, with denominators cleared,
gives

```text
F_2 = p(p+1)h_1^2 - 50(p+1)(p-1)^2 - 5p(p-1)h_2,
F_3 = p h_1^3(p^2+p+1)
      - 75h_1(p^2+p+1)(p-1)^2 - 25p(p-1)^2 h_3.
```

In `B=C[p,p^(-1),u,u^(-1),v,v^(-1),w,w^(-1)]`, set

```text
J_0 = (p^5 w^8-u^3v, F_2, F_3),
J   = J_0 : (p-1)^infinity.
```

The saturation is required: before saturation, the equations at `p=1`
reduce to `2h_1^2=0`, `3h_1^3=0`, and `w^8-u^3v=0`; the conditions
`h_2=h_3=0` have been lost. Those extra `p=1` loci are artifacts of
elimination. Saturation removes components supported entirely in that
fiber while retaining the closure of any component on which `p` is
nonconstant. It does not assert that the moving closure is irreducible.

Let `D` be the irreducible component of `V(J)` containing the quotient
germ of the selected fourfold direction. Its function field is considered
only after this component is identified; neither the full quotient nor the
saturated curve is asserted irreducible.

## Exchange discriminant

The ordered pair is recovered as the roots of

```text
T^2 - ell T + p = 0.
```

On `D`, the discriminant is

```text
Delta = ell^2 - 4p
      = (p^2 h_1^2 - 100p(p-1)^2) / (25(p-1)^2).
```

The denominator is a square in `C(D)`. Therefore the ordered cover over
`D` is connected exactly when `Delta` is not a square in `C(D)`; if it is
a square, the cover splits into two components exchanged by `q <-> r`.
Any valuation of `Delta` of odd order proves nonsquareness.

For example, if a point `P` on the normalization of `D` has `q=r` and its
unique normalized ordered germ is fixed by the exchange, then locally the
nontrivial involution acts as
`t -> -t`. The anti-invariant function `q-r` has odd order in `t`, and
`Delta=(q-r)^2` has odd order on the quotient parameter `t^2`. This
would prove that the ordered cover is connected. The recorded selected
fourfold direction does not supply this: the exchange acts freely on its
simple local directions, giving two local lifts. That local fact does
not determine the global square class on `D`.

It does rule out the selected pure fourfold point itself as an odd-order
certificate. The recorded quotient branch is a graph over `s=p-1`, with
two exchanged analytic ordered lifts. On either lift `q-r` is a nonzero
analytic function vanishing at the center, so for some finite `k>=1`,
`ord_s(q-r)=k` and `ord_s(Delta)=2k`. Thus any odd valuation needed for
the global nonsquare test must occur at a different point of the same
component.

## Exact remaining bridge

The recorded five-equal-sign tangent system gives a sharper obstruction.
Its projective initial equations are the four weighted odd moments of
orders `1,3,5,7`. If an initial direction is fixed projectively by
`q <-> r`, the eigenvalue is `+1` or `-1`. In the `-1` case the direction
is `(a,-a,0,0,0)`, the opposite-fives exception. In the `+1` case
`v_q=v_r=a`. Grouping the moments by distinct squared velocities, the
Vandermonde matrix (at most four nonzero square groups) forces each group
coefficient to vanish. If `a=0`, the remaining signed subsets of
`{-3,-1,8}` cannot cancel. If `a!=0`, cancellation of the `q,r` group
requires all three other slots at the same squared velocity, with signs
`(v_u,v_v,v_w)=(a,-a,-a)`. This is the full signed-cancellation exception.
Both fixed directions are among the recorded degenerate directions, not
simple directions. Therefore a simple five-equal-sign endpoint is locally
exchanged with a distinct ordered germ, and its local ordering cover
splits; `Delta` has even valuation there. A simple endpoint cannot itself
provide the odd-valuation certificate proposed above.

The obligations must be separated: (i) prove that a simple fivefold
endpoint lies on the selected quotient component `D`; and (ii) prove that
`Delta` is globally nonsquare on `D`, using an odd valuation at a
different point if one exists. Neither is established. If both are
proved, the nonsplit ordered cover has one irreducible component, so the
selected fourfold lift and an endpoint lift on `D` lie on the same
ordered component. If `Delta` is square, component membership must be
checked sheet by sheet.

This is a conditional component-transfer criterion, not a fivefold
endpoint existence proof, not a fixed `S_0^6` cycle, and not an R5 witness.

## Comparison with the recorded cusp criterion

`weighted-abel-diagonal-001-cusp.md` gives a local ordering discriminant
of valuation `3` at a four-base double-pair cusp. If that cusp belongs to
the selected component, it supplies a concrete nonsquare certificate and
forces exchange preservation there. The source explicitly leaves cusp
membership on the selected component open, and its recorded equivariance
would imply W-vanishing for a preserved component. It is therefore a
component-transfer control, not a positive R5 route and not a proof that
the simple fivefold endpoint belongs to `D`.

## Exact-source discrepancy and tool scope

Under the displayed definitions of `S_j`, `H=3S_1(u)+S_1(v)`, and
`K=3S_2(u)+S_2(v)` in `weighted-abel-diagonal-001-neck-bridge.md`, direct
substitution into its second equation produces coefficient `-50` for
`(p+1)(p-1)^2/p`; the saved line has `-10`. Unless an additional
normalization was intended but omitted, that displayed elimination needs
correction. No degree-24 bound is used here.

`[internal reference omitted]` was
run read-only against its own `checker_meta/checker_ledger.tsv`: 21/21,
exit 0. This is code-ledger status only, not mathematical proof evidence.
The saved checker handoff and summary currently say 10/10 and 17/17,
respectively, so they are stale relative to the live ledger run; they were
not changed.

The local AutoFA CLI help was inspected (`uv run --no-sync autofa --help`,
exit 0). AutoFA's available workflows analyze model/agent evaluation runs;
no compatible evaluation traces or agreed model/spend configuration are
bound to this geometric proof task. No AutoFA analysis or inference was
launched.

secondary review system review for the persistent S6 task remains previously consumed as
`FAILED_UNCONFIRMED`; it was not retried. No source Goal, registry, or R5
status was changed.

**Disposition:** local exact quotient reduction derived; component incidence
OPEN; S6-MAIN remains BLOCKED; R5 remains 0/1.
