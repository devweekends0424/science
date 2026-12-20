# Common covers from fixed S0 to the cyclic K3 families have zero T-action

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `EXPLICIT_COMMON_COVERS / ALL_SIX_INTERMEDIATE_T_ACTIONS_ZERO / G3_OPEN`  
**Fixed target:** `S0: y^2=x^3+x+1+(x+2)D7(t)`.

## 1. A common cover for every exponent in the cited six-family theorem

For each `n=7,...,12`, take the member

```text
S_n: Y^2=s^n+X^3+X+1.
```

This is `S_{n,1,1}` in external reference #14, Theorem 13. On the fixed `S0`, put

```text
f=(x+2)D7(t),   s^n=f.
```

Since

```text
y^2=x^3+x+1+f,
```

the normalization `Z_n` of this extension has dominant generically finite
maps

```text
p_n: Z_n -> S0,  (x,t,y,s) |-> (x,t,y),
q_n: Z_n -> S_n,  (x,t,y,s) |-> (X=x,s,Y=y).
```

At a simple zero `t0` of `D7`, the divisor `t=t0` on `S0` is generically
the smooth curve `y^2=x^3+x+1` (the cubic discriminant is `-31`), and `x+2`
is generically nonzero there. Thus `ord_{t=t0}(f)=1`. Eisenstein at this
divisor proves `T^n-f` irreducible over `C(S0)`, so `deg(p_n)=n`.
The seven roots of `D7(T)=s^n/(x+2)` give `q_n` degree seven; alternatively
the Newton polygon at the generic divisor `x=-2` on `S_n` gives a single
edge of denominator seven.

Resolving the rational maps gives an algebraic correspondence

```text
Gamma_n in CH^2(S0 x S_n)_Q,
(Gamma_n)_*= (q_n)_* (p_n)^*.
```

## 2. Rank obstruction for all six intermediate K3s

external reference #14, §13, derives

```text
rank_Q T(S_{n,a,b}) <= 2 phi(n)
```

for its displayed family. Its six bounds are `12, 8, 12, 8, 20, 8` for
`n=7,8,9,10,11,12`, respectively. The character-count argument applies
to `(a,b)=(1,1)`, since the cubic `x^3+x+1` has three simple roots and the
cyclic cover has at most four branch points for each character.

For `n=7,8,9,10,12`, this gives

```text
rank_Q T(S_n) < 18 = rank_Q T(S0).
```

The remaining `n=11` case has `rank_Q T(S_11)<=20`, but its rank is a
multiple of ten. Indeed, `s |-> zeta_11 s` is a Hodge automorphism of
`T(S_11)` and acts on the holomorphic two-form by the primitive eigenvalue
`zeta_11`. Since the K3 transcendental Hodge structure is simple, its
minimal polynomial on all of `T(S_11)` is `Phi_11`; hence `T(S_11)` is a
vector space over `Q(zeta_11)`. Its rank is positive and at most 20, so it
is 10 or 20, in particular not 18.

For any two projective K3 surfaces, the rational transcendental Hodge
structure is simple. A nonzero Hodge morphism between two such structures
is therefore an isomorphism. The ranks above differ from 18 for every
`n=7,...,12`; consequently

```text
(Gamma_n)_*|T(S0) = 0   for every n=7,...,12.
```

This uses the fixed target's accepted rank `rank_Q T(S0)=18`; it does not
assume `End_HS(T(S0))=E`.

## 3. The product-source composition also vanishes

For each `n`, Theorem 13 supplies a degree-`m` dominant map

```text
h_n: C_n x B_n -> S_n,
m=lcm(2,n),
C_n: v^2=u^n+1,
B_n: w^m=x^3+x+1,
(s,X,Y)=(u*w^(m/n), x, v*w^(m/2)).
```

The map is the quotient by the cyclic order-`m` action
`(u,v;x,w) |-> (zeta_n^(-1)u,-v;x,zeta_m*w)`; the displayed invariant
coordinates and degree `m` identify its function-field extension as
Galois cyclic.

The degree-seven extension from `q_n` is non-Galois. Over `C(S_n)`, set
`c=s^n/(x+2)`. It is given by `D7(t)=c`. At `x=-2`, `c` has a simple pole,
so the Newton polygon gives an irreducible degree-seven extension. Its
quadratic resolvent requires `sqrt(c^2-4)`. Along the prime divisor
`s^n=2(x+2)`, the numerator of `c^2-4` has valuation one, while the
quadratic radicand `s^n+x^3+x+1` restricts to `x^3+3x+5`, which is not
identically zero. The extension defining `S_n` is unramified there, so
`c^2-4` remains nonsquare and the degree-seven extension is non-Galois.

If `n!=7`, then `7` does not divide `m`, so the two function-field
extensions over `C(S_n)` have trivial intersection by degree. For `n=7`,
an intersection of degree seven would put the non-Galois degree-seven field
inside the cyclic Galois degree-fourteen field, forcing it to be Galois;
therefore the intersection is again trivial. Since the degree-`m`
extension is Galois, the fields are linearly disjoint in every case. The
fiber product `Z_n x_{S_n} (C_n x B_n)` has a single generic irreducible
surface component.

The correspondence obtained by composing `Gamma_n` with the transpose
graph of `h_n` acts as

```text
(h_n)^* (q_n)_* (p_n)^*|T(S0) = 0.
```

Thus this standard product-of-curves construction through any of the six
cyclic K3 intermediates cannot yield a nonzero `T(S0)` map, and selecting
an irreducible component of this particular fiber product cannot evade
the zero trace.

## 4. Scope boundary and status

This excludes only correspondences constructed through `S_{n,1,1}` and
the product-source maps in Theorem 13. It does not exclude a direct
correspondence from `S0` to the same curve products, a different
intermediate surface, or an arbitrary cycle on the fixed
`S0 x C+ x C-`.

| Item | State |
|---|---|
| Common covers `Z_n` for `n=7,...,12` | `CONSTRUCTED` |
| `T(S0)->T(S_n)` actions | `ZERO` for all six exponents |
| Standard Theorem 13 product-source composites | `ZERO` for all six exponents |
| Other direct G3 correspondences | `OPEN` |
| G4 nonzero equalizer projection | `OPEN` |
| Unconditional positive gates | G0 `1/6` |
| Conditional G2 | Report separately |
| Positive G3/G4 witnesses | `0/2` |
| Reduction percentage | `UNKNOWN` |

No compute, Lean, Goal mutation, or external publication was performed. No
withdrawn OpenAI result is used. The persistent Goal's internal workspace review attempt
remains consumed as `FAILED_UNCONFIRMED`; it was not repeated. S6 research,
support-complex, Hodge-S2, and a separate project are unchanged.

## Source and dependencies

- external reference #14, “Hodge correspondences through fixed CM curve factors,”
  Theorem 13 and §13, especially lines 396–430 and 453–466:
  <[非公開の参照先は省略]>
- Frozen fixed-target rank `rank_Q T(S0)=18`.
- `2026-12-13-dickson-to-cyclic7-k3-common-cover-zero.md` for the
  specialized `n=7` valuation, resolvent, and non-Galois disjointness
  calculations; the formulas here extend them to `n=7,...,12`.

