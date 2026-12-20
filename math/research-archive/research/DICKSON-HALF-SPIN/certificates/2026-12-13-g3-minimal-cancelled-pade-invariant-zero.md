# The minimal leading-cancellation Padé graph profile has zero transcendental action

**Track:** `CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `MINIMAL_CANCELLED_PROFILE_ZERO_ON_T / GENERAL_G3_OPEN`  
**Fixed target:** `S0: y^2=x^3+x+1+(x+2)D7(t)`.

## Scope

This closes only the first profile left by the rational-graph leading-cancellation
filter:

```
m=1, x=a+z, t=b+z,
B0(z)=1, deg A=4,
A=[sqrt(F(a+z,D7(b+z)))]_{>=0},
F(x,t)=x^3+x+1+(x+2)D7(t).
```

Here `a` and `b` are independent nonconstant functions on the two fixed
carrier curves, so they are algebraically independent over `C` in the product
function field `K=C(C+ x C-)`. The square root denotes the unique Laurent
series at `z=infinity` with leading term `z^4`; `[ ]_{>=0}` means its polynomial
part. This is exactly the degree profile `p=4,q=0` singled out as the first
small cancellation profile in
`2026-12-14-g3-rational-graph-leading-cancellation-filter.md`.

The certificate does not exclude other `A/B0`, other degree profiles, or
non-graph surface supports.

## Polynomial degree and translation derivation

Set

```
F_m(z)=F(a+z,b+z),
Q(z)=A(z)^2-F_m(z),
D=partial_z-partial_a-partial_b.
```

The polynomial `F_m` is monic of degree eight in `z`, because the leading term
of `(a+z+2)D7(b+z)` is `z^8`. Thus its formal square root at infinity has
polynomial part `A` of degree four. By the definition of polynomial part,
`A^2` agrees with `F_m` in powers `z^8,z^7,z^6,z^5,z^4`; hence
`deg_z Q <= 3`. A nonconstant `Q` is required for its zero locus to give the
intended generically finite surface over `B`. If `Q` is zero or constant in
`z`, this ansatz does not produce such a surface and is already inadmissible
as a G3 support.

The derivation `D` fixes `a+z` and `b+z`, so `D(F_m)=0`. Applying it to `Q`
gives

```
D(Q)=2 A D(A).
```

Since `deg_z Q<=3`, and `D` does not increase polynomial degree in `z`,
`deg_z D(Q)<=3`. If `D(A)` were nonzero, then `A` is monic of degree four
and `deg_z(2 A D(A))=4+deg_z D(A)>=4`, a contradiction. Therefore

```
D(A)=0.
```

This is an exact function-field identity; it does not depend on specializing
the carrier parameters or on the irreducibility of `Q`.

## Failure of dominance and vanishing on every reduced component

On the incidence surface `Q(z)=0`, define

```
x=a+z, t=b+z, y=A(z).
```

Then `y^2=F(x,t)`, so this gives the candidate correspondence to the fixed
`S0`.

The derivation `D` extends from `C(a,b,z)` to the finite separable extension
`K(z)` in characteristic zero. Since `D(Q)=2A D(A)=0`, it preserves the
incidence ideal and its radical, hence is tangent to every reduced
irreducible component. It is nonzero there generically because `D(z)=1`.
Moreover `D(x)=D(t)=D(y)=0`. Therefore the map from any such component to
`S0` has a nonzero generic tangent vector in its kernel. Its differential
has rank at most one, so it is not dominant between surfaces and fails the
necessary G3 support condition. The pullback of the holomorphic two-form
`dx wedge dt/y` is zero as well. This proves componentwise vanishing directly,
without assuming that the norm polynomial is irreducible or taking a trace.
Thus selecting a component of this norm cannot restore the holomorphic
two-form action. The algebraic correspondence from `S0` to `B` defined by
any such component kills `H^{2,0}(S0)`.

The induced map on rational transcendental Hodge structures therefore has a
nonzero kernel. The transcendental Hodge structure of a projective complex
K3 is simple, so its action on all of `T(S0)` is zero. In particular its
mixed Kunneth action and every later algebraic curve-projector or rational
`F`-equalizer projection are zero.

## Gate accounting

| Item | State |
|---|---|
| Exact first cancellation profile | `DEFINED` |
| Translation-derivative identity `D(A)=0` | `PROVED` |
| Component dominance to fixed `S0` | `IMPOSSIBLE` |
| Holomorphic-form action on each reduced component | `ZERO` |
| Transcendental action / prescribed equalizer for this profile | `ZERO` |
| Other cancellation profiles and arbitrary common support surfaces | `OPEN` |
| Positive G3/G4 witnesses | `0/2` |
| Candidate reduction percentage | `UNKNOWN` (no fixed candidate-set denominator) |

## Dependencies and provenance

- Fixed equation and carriers: `2026-12-13-cyclic14-twisted-two-carriers.md`.
- Profile selection and graph-form trace identity:
  `2026-12-14-g3-rational-graph-leading-cancellation-filter.md`.
- Simplicity of `T(S0)`: `2026-12-14-k3-transcendental-hodge-simplicity.md`.
- The proof is a formal derivation in `K[z]`; no CAS, Lean, curve search, or
  large computation is needed. A small exact-arithmetic spot check was used
  only during exploration and is not a premise of the proof.
- No withdrawn OpenAI theorem is used. The persistent Goal remains active;
  S6 research, support-complex, Hodge-S2, and a separate project are unchanged. The one internal workspace
  review attempt for this persistent Goal remains consumed as
  `FAILED_UNCONFIRMED` and was not repeated.

## Next minimal obligation

Move to the next already-defined profile only if its coefficient field and
degree data are fixed; first test whether its translation derivation has the
same invariant-truncation property. Otherwise construct a genuinely
non-graph common support `Z` generically finite over both `S0` and the fixed
`B`, then evaluate that same support's mixed Kunneth and full equalizer
projection. No general G3 obstruction follows from this one profile.
