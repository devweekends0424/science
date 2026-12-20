# Invariant-denominator Padé truncations cannot dominate the fixed K3

**Track:** `CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `INVARIANT_DENOMINATOR_COMPONENTS_NONDOMINANT / GENERAL_G3_OPEN`  
**Fixed target:** `S0: y^2=x^3+x+1+(x+2)D7(t)`.

## Scope

Let `B=C+ x C-`, let `a` and `b` be nonconstant rational functions on the
respective factors, and work in `K=C(B)`. Set

```
x=a+z, t=b+z,
F_m(z)=F(a+z,b+z),
F(x,t)=x^3+x+1+(x+2)D7(t),
D=partial_z-partial_a-partial_b.
```

Choose a nonzero polynomial `B0 in K[z]` of degree `q` satisfying
`D(B0)=0`. Let `S(z)` be the Laurent square root of `F_m` at infinity with
leading term `z^4`, define `A=[B0 S]_{>=0}`, and put

```
Q=A^2-F_m B0^2.
```

Assume the Padé fraction `A/B0` is reduced. The claim is componentwise and
does not assume that `Q` is irreducible. It applies whenever `Q` is
nonconstant and the proposed incidence component is used as a surface finite
over the generic point of `B`. It does not treat
denominators with `D(B0) != 0`, arbitrary numerators, or non-graph supports.

## Degree and invariance proof

The polynomial `F_m` is monic of degree eight, so `S` has degree four. By
definition of polynomial part,

```
B0 S-A has Laurent degree at most -1,
deg_z(B0 S+A)=q+4.
```

Consequently

```
Q=A^2-(B0 S)^2=-(B0 S-A)(B0 S+A)
```

is a polynomial of degree at most `q+3`.

The derivation `D` fixes `a+z` and `b+z`; hence `D(F_m)=0`. In characteristic
zero, differentiating `S^2=F_m` gives `D(S)=0`. The hypothesis also gives
`D(B0)=0`, so `D(F_m B0^2)=0` and

```
D(Q)=2 A D(A).
```

The operator `D` does not increase `z`-degree, so `deg_z D(Q)<=q+3`. The
polynomial `A` has degree `q+4` and nonzero leading coefficient. If `D(A)`
were nonzero, the right side would have degree at least `q+4`, a contradiction.
Therefore

```
D(A)=0, and D(A/B0)=0.
```

An explicit denominator in this class is `B0=z+a`, since `D(z+a)=0`; the
constant denominator `B0=1` from
`2026-12-13-g3-minimal-cancelled-pade-invariant-zero.md` is another example.

## Every reduced incidence component fails to dominate `S0`

On a component of the graph locus `Q=0, B0 != 0`, define

```
y=A/B0, x=a+z, t=b+z.
```

Then `y^2=F(x,t)`. The derivation `D` extends to the finite separable
function-field extensions of `K` defined by the irreducible factors of `Q`.
Since `D(Q)=0`, it preserves the radical incidence ideal in characteristic
zero and is tangent to every reduced irreducible component. It is nonzero on
each such component at the generic point because `D(z)=1`, while it fixes
`x,t,y`. Thus the map of each component to `S0` has a nonzero generic tangent
vector in its kernel and cannot be dominant between surfaces.

Each such component therefore fails the necessary dominant-support condition
for a nonzero G3 action on the mixed `H^1(C+) tensor H^1(C-)` part. Equivalently,
its pullback of `dx wedge dt/y` is zero, and the resulting rational Hodge
morphism kills `T(S0)` by simplicity of the transcendental Hodge structure
of a projective complex K3. Reducibility, selection of one component, and
trace cancellation do not change this conclusion for this denominator class.

## Gate accounting

| Item | State |
|---|---|
| Degree bound for polynomial-part norm | `PROVED: deg Q <= q+3` |
| Invariance `D(A/B0)=0` | `PROVED` |
| Dominance of any reduced graph-locus component to fixed `S0` | `IMPOSSIBLE` |
| Mixed G3 action from this denominator class | `ZERO` |
| Denominators with `D(B0) != 0`, arbitrary graph ansatz, non-graph supports | `OPEN` |
| Positive G3/G4 witnesses | `0/2` |
| Candidate reduction percentage | `UNKNOWN` (no fixed candidate-set denominator) |

## Dependencies and provenance

- Fixed carrier curves and their independent base functions:
  `2026-12-13-cyclic14-twisted-two-carriers.md`.
- The general irreducible-cover trace result is recorded in
  `2026-12-14-g3-rational-graph-ansatz-zero-addendum.md`; the present argument
  separately handles selected components when `D(B0)=0`.
- K3 transcendental simplicity:
  `2026-12-14-k3-transcendental-hodge-simplicity.md`.
- Proof uses Laurent-series degree and derivations only; no computation,
  CAS, Lean, curve search, or heavy run was used.
- No withdrawn OpenAI theorem is used. The persistent Goal remains active;
  S6 research, support-complex, Hodge-S2, and a separate project are unchanged. Its single
  internal workspace review remains consumed as `FAILED_UNCONFIRMED` and was not repeated.

## Next minimal obligation

For a concrete surviving selected-component candidate, specify a denominator
with `D(B0) != 0` or a different support construction, then test the exact
factor field and its dominant map to the fixed `S0`. The existing irreducible
full-cover zero theorem alone does not settle selected components in that
case. Any component must still be the same cycle used for the mixed Kunneth,
curve-projector, and full rational `F`-equalizer tests.
