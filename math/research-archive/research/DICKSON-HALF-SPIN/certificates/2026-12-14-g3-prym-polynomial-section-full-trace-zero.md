# Polynomial Prym sections over the carrier product have zero full trace

**Date:** 2026-12-14   
**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `POLYNOMIAL_SECTION_FAMILY_FULL_TRACE_ZERO / OTHER_G3_OPEN`  
**Scope:** full incidence cycles obtained by a polynomial section of the Prym twist coordinate over the carrier product; selected components and arbitrary common supports are not excluded.

## Setup

Let `B=C+ x C-` be a product of smooth curves with separable nonconstant functions

```text
a:C+ -> P1_X,       b:C- -> P1_J,
K=C(B).
```

On a dense open, `a,b` are separating coordinates: `da wedge db != 0`, and the derivation `∂_b` on `K` is defined by `∂_b(a)=0`, `∂_b(b)=1`. Let

```text
F(X,u)=X^3+X+1+(X+2)D7(u),
D7(T)=T^7-7T^5+14T^3-7T,
H(X,T)=(T^2-4)F(X,D7(T)).
```

Thus `H(a,T)` has degree nine in `T`, with leading coefficient `a+2 != 0` in `K`.

Choose a nonzero polynomial

```text
J(T)=sum_(i=0)^m c_i T^i in K[T]
```

and suppose

```text
Q(T)=H(a,T)-J(T)^2
```

is separable over `K`. Its normalization defines the full generically finite Prym-curve incidence over `B`; use the map to the twist surface given by `(X,T,J)=(a,T,J(T))`, followed by the relative Abel map to `Pbar`. Assume the stated G2 form identity on the common smooth open, namely the relevant form is a nonzero constant multiple of

```text
eta = T da wedge dT / J(T).
```

## Trace calculation

Differentiate `Q=0` in the `b` direction and wedge with `da`. Since `H(a,T)` is independent of `b`,

```text
Q_b=-2 J J_b,
Q_T da wedge dT = 2 J J_b da wedge db,
eta = 2 T J_b / Q_T * da wedge db.
```

Here `J_b=∂_b J` has `T`-degree at most `m`, so `f(T)=T J_b` has degree at most `m+1`.

Let `n=deg_T Q`. If `m<=4`, then `n=9`, because `deg H=9` and `deg(J^2)<=8`. If `m>=5`, then `n=2m`, because `2m>9`. In both cases

```text
deg(T J_b) <= m+1 < n-1.
```

If `q=Q/l` is the monic normalization, then at every root `r` of `Q`, `Q_T(r)=l q'(r)`. The trace of `eta` from the full incidence to `B` is therefore proportional to

```text
sum_(Q(r)=0) r J_b(r)/Q_T(r)
  = (1/l) sum_(q(r)=0) f(r)/q'(r).
```

For a separable monic degree-`n` polynomial, Lagrange interpolation identifies the last sum with the coefficient of `T^(n-1)` in the remainder of `f` modulo `q`. Since `deg f<n-1`, that coefficient is zero. Hence the full trace of the detected holomorphic form vanishes on the dense smooth open.

The trace of a holomorphic top form for a generically finite map extends holomorphically across the branch and compactification loci. Thus the full compactified incidence correspondence has zero action on the G2 copy of `H^{2,0}(S0)`. By simplicity of `T(S0)` and the stated G2 embedding, it acts as zero on that copy of `T(S0)`, so the subsequent mixed, curve-projector, and equalizer projections of this full cycle vanish as well.

## Scope and status

- The natural case `J(T)=b` from the Prym-Abel incidence is included (`m=0`).
- Every separable polynomial-section incidence satisfying the displayed G2 form identity has zero **full-cycle** trace, regardless of whether `Q` is irreducible over `K`.
- If `Q` is reducible, individual component traces can cancel; this certificate does not prove componentwise vanishing or rule out a selected component.
- Rational sections `J(T) in K(T)` with nonconstant denominator, incidences using other twist coordinates, other Abel maps, and arbitrary dominant surfaces are outside scope.
- This does not bind the symbolic carrier family to a fixed external fiber and supplies no positive G3/G4 witness.

## Dependencies

- `certificates/2026-12-14-g3-prym-abel-multisection-trace-zero.md` (the twist model and the G2 form on its smooth open).
- `certificates/2026-12-14-k3-transcendental-hodge-simplicity.md` (simplicity used to pass from the `(2,0)` line to `T(S0)`).
- Separability and the standard Lagrange-interpolation trace identity.

No broad curve search, heavy computation, Lean/CAS run, or internal workspace retry was performed. The persistent internal workspace review remains consumed as `FAILED_UNCONFIRMED`; the fixed `S0`, other lanes, and live Goal are unchanged. No withdrawn OpenAI theorem is used.
