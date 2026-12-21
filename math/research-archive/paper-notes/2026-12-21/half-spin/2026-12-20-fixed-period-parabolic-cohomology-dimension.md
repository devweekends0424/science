# Parabolic cohomology dimension of the fixed elliptic K3

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Fixed target:** `S0: y^2=x^3+x+1+(x+2)D7(t)`, unchanged.\
**Test candidates:** not used.\
**Status:** `PARABOLIC_H1_DIMENSION_19_PROVED / MARKED_PERIODS_OPEN`.

## The local system and its punctures

Let `pi:S0->P1_t` be the fixed elliptic fibration and let
`L=R^1 pi_* Q` on the smooth open `U_t`. The finite singular fibers are the
21 simple zeros of `g(D7(t))`; each is type `I1`. Infinity is type `III`.
The six critical points of `D7` lie over `u=+-2`, where `g(+-2)!=0`, and are
not punctures. Hence `P1_t minus U_t` has exactly 22 points.

At each finite puncture, the local monodromy is nontrivial unipotent, so
`dim L^{T_p}=1`. At infinity the monodromy eigenvalues are `i,-i`, so
`dim L^{T_infinity}=0`.

## Absence of global invariants

The fundamental-group relation on the punctured sphere says that the
ordered product of the 21 finite local monodromies and the infinity
monodromy is the identity. If a vector were fixed by every finite local
monodromy, it would be fixed by their product and hence by the inverse
monodromy at infinity. But the latter has eigenvalues `i,-i`, so it has no
fixed vector. Therefore the global invariant space is zero. The dual local
system is identified with `L` by the elliptic symplectic form and has the
same conclusion. Poincare duality for `j_!L` and the exact sequence
`j_!L -> j_*L -> sum_p i_{p,*} L^{T_p}` then gives
`H^0(P1,j_*L)=H^2(P1,j_*L)=0`.

## Euler-characteristic calculation

For a rank-two local system on a punctured sphere, the constructible-sheaf
Euler characteristic is

```text
chi(P1,j_*L) = rank(L) * chi(U_t) + sum_(p notin U_t) dim L^{T_p}.
```

Here `chi(U_t)=2-22=-20`, and the sum of local invariant dimensions is
`21`. Therefore

```text
chi(P1,j_*L)=2*(-20)+21=-19.
```

Since `H^0` and `H^2` vanish, this proves
`dim_Q H^1(P1,j_*L)=19`.

The Leray decomposition of the elliptic surface removes the two base/fiber
classes and the one `A1` component class before this term appears. Its
Neron--Severi intersection is the rank-one Mordell--Weil direction (the
Shioda--Tate formula gives `rho=2+1+rank MW=4`). Its orthogonal complement
is the fixed transcendental lattice, of rank `19-1=18`, agreeing with the
frozen specification. This provides a local-system derivation of the
rank-19 varying term and the rank-18 transcendental part, not a marked
integral basis.

## Consequence and boundary

The global period problem has now been narrowed to computing a marked basis
of this explicit 19-dimensional parabolic cohomology, identifying the
Mordell--Weil line, and restricting to its orthogonal complement. The
rank-two Gauss--Manin connection is explicit, but the chosen generating
loops, their integral vanishing-cycle vectors, and the resulting `E`-linear
period coordinates have not been constructed. The half-spin period plane
and candidate cyclic-14 period plane therefore remain incomparable in
marked coordinates. No G3 algebraic cycle follows from the dimension count.

| Item | State | Evidence boundary |
|---|---|---|
| Number and types of singular fibers | `PROVED` | Fixed discriminant and minimal fiber certificate |
| No global local-system invariants | `PROVED` | Product relation and infinity eigenvalues `+-i` |
| `dim H^1(P1,j_*L)=19` | `PROVED` | Euler characteristic and `H^0=H^2=0` |
| `T(S0)` is rank-18 complement in this term | `PROVED` under frozen `rho=4` | Shioda--Tate and the fixed fiber component |
| Marked integral cycle basis and period coordinates | `OPEN` | Local conjugacy classes do not determine them |
| Half-spin/cyclic-14 period identity | `OPEN` | Exact global marked comparison absent |
| Algebraic G3 cycle and nonzero equalizer action | `OPEN` | Separate Chow-level requirement |

## Provenance and controls

- Gauss--Manin connection:
  `[internal reference omitted]`.
- Local monodromy calculation:
  `[internal reference omitted]`.
- Fixed fibration, fiber types, and Mordell--Weil section:
  `[internal reference omitted]`.

This is a rational-cohomology dimension proof, not a marked period
calculation or a positive G3 certificate. No numerical period integration,
large computation, Lean/CAS, Goal mutation, publication, or secondary review system retry was
performed. Other lanes and the frozen `S0` are unchanged.
