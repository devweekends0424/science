# S6 / WA-DIAGONAL-001 — four-neck elimination correction

Scope: exact paper audit of the displayed four-neck equations in
`weighted-abel-diagonal-001-neck-bridge.md`. This is a correction record,
not a fixed `S_0^6` cycle or an R5 witness. No computation or Goal mutation.

Use the definitions in that source:

```text
p = q r,
H = 3 S_1(u) + S_1(v),
K = 3 S_2(u) + S_2(v),
5 S_1(q)+5 S_1(r)=H,
5 S_2(q)+5 S_2(r)=K,
S_j(z)=z^j-z^(-j),
v=p^5/u^3.
```

With `ell=q+r`, the first Abel equation gives
`ell = p H/(5(p-1))` for `p != 1`. Since
`S_2(q)+S_2(r)=(ell^2-2p)(1-p^(-2))`, the second equation is

```text
5 (ell^2-2p) (p^2-1)/p^2 = K.
```

Substitution and multiplication by `5(p-1)` gives

```text
F = (p+1) H^2 - 50 (p+1)(p-1)^2/p - 5(p-1)K = 0.
```

Thus the coefficient `-10` printed in the bridge note is inconsistent with
its displayed equations; the coefficient is `-50`.

## Effect on the recorded degree obstruction

The leading `u`-coefficient used by
`weighted-abel-diagonal-001-boundary-degree-obstruction.md` survives this
correction. As `u` tends to infinity,

```text
H = -u^3/p^5 + O(u),
K = -u^6/p^10 + O(u^2).
```

Consequently the coefficient of `u^12` in `u^6 F` is

```text
((p+1)+5(p-1))/p^10 = (6p-4)/p^10,
```

which is not identically zero. The corrected relation still has degree
12 in `u` over `C(p)`. Therefore the finite-map estimate
`deg(p|L) <= 24` from that memo remains valid, provided its component and
generic-fiber hypotheses hold. Its contradiction to the proposed strict
lower bound `deg(p|L)>36+6n_L` also remains valid. The old displayed
equation itself is still wrong and must not be reused away from `p=1`.

This correction does **not** alter the stated special-fiber length count at
`p=1`. There `v=u^(-3)`, hence
`H=-(u-u^(-1))^3`, and the corrected equation specializes to

```text
u^6 F(1,u) = 2 (u^2-1)^6.
```

So the fiber polynomial has degree 12 and has roots `u=1,-1`, each of
multiplicity six. The two terms changed or multiplied by `(p-1)` vanish
in this fiber. Their coefficients are still relevant away from `p=1`;
any argument using the printed `F` away from that fiber needs to use the
corrected equation.

This audit only repairs the algebraic identity and checks its immediate
special-fiber consequence. It does not independently verify the subsequent
component transport, its deformation hypotheses, or any five-neck
component-incidence assertion. The exact remaining S6 gap is unchanged:
no proof identifies an odd-valuation point of the exchange discriminant on
the selected component `D`, and no fixed-product W-nonzero witness is
obtained. S6-MAIN remains BLOCKED; R5 remains 0/1.
