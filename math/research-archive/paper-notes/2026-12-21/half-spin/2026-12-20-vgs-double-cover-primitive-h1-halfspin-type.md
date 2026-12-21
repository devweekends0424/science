# Primitive H1 of the fixed VGS double-cover fibers has balanced compact-place type

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Status:** `TWO_FIXED_FIBER_CANDIDATE_OBSTRUCTED / FIXED_PERIOD_CARRIERS_UNCHANGED`\
**Fixed target:** unchanged `S0`.\
**Scope:** the primitive order-seven H1 factors of the two fibers `X=0,1`
of the fixed VGS double-cover curve family. No claim is made about the
whole relative surface, another Hodge constituent, or arbitrary G3 cycles.

## Fixed-fiber equations

On the smooth open in the `X`-line, the VGS double-cover family is

```text
Y_X : H^2 = a(X)+b(X)(V^7+V^-7),
a(X)=X^3+X+1,  b(X)=X+2.
```

The fixed values `X=0,1` belong to this open: `b`, `a+2b`, and `a-2b`
are respectively `(2,5,-3)` at zero and `(3,9,-3)` at one. After rescaling
`H` by a square root of `b`, these fibers are exactly

```text
H_0^2 = V^7+V^-7+1/2,
H_1^2 = V^7+V^-7+1.
```

Thus the two fixed-fiber cyclic-seven Pryms in
`2026-12-14-fixed-s0-cyclic7-prym-carrier-candidate.md` are primitive factors
of two fibers of this geometric VGS cover; this is an explicit fiber
identification, not an identification with the fixed half-spin carriers.

## Quotient and branch calculation

Let `r(V,H)=(zeta_7 V,H)`. Its quotient is the genus-one curve

```text
Q_X : H^2 = a(X)+b(X)(z+z^-1),  z=V^7.
```

On `Q_X`, the function `z` has divisor `2P_0-2P_infinity`. Indeed, at
`z=0` the equation has a simple pole in the `z`-coordinate, so on its
normalization `z=s^2` locally; the same calculation at infinity gives pole
order two. The Kummer cover `V^7=z` is therefore totally ramified at these
two points and unramified elsewhere, because `gcd(2,7)=1`. Its local
exponents are `(2,5)` modulo seven. Riemann-Hurwitz gives

```text
2g(Y_X)-2 = 7(2g(Q_X)-2)+2(7-1)=12,
g(Y_X)=7.
```

For every nontrivial character `j=1,...,6`, the cyclic-cover
Chevalley-Weil formula on a genus-one base gives

```text
h^(1,0)_j = frac(2j/7)+frac(5j/7)=1,
```

because the two nonzero least residues sum to seven for each `j`. Hence the
primitive `Phi_7` part of `H^1(Y_X,Q)` has rational dimension 12, is
`F=Q(zeta_7)`-rank two, and has `(h^(1,0),h^(0,1))=(1,1)` at every embedding
of `F`. Its projector is algebraic: it is the rational group-algebra
idempotent `1-(1/7)sum_{k=0}^6 r^{k*}` on the Jacobian.

## Half-spin comparison for these two fibers

The product of the primitive factors at `X=0,1` has `F`-rank four and
embeddingwise multiplicities `(2,2)`. At each compact real place the fixed
period half-spin module instead has complementary pure types `(4,0)` and
`(0,4)` on the two conjugate embeddings. Hodge multiplicities are preserved
by an `F`-linear Hodge isomorphism, so this two-fiber product cannot be
either fixed half-spin carrier. The obstruction is already present in
`H^1`; no correspondence or cycle-class calculation is needed to reject
this candidate identification.

This conclusion is candidate-specific. It does not rule out a different
geometric construction from the VGS surface, an algebraic correspondence
from `S0` to period-defined carriers, or a nonzero G3 cycle. The Hodge
structure on the total relative surface `Y -> P1_X` is not the direct sum
of these two fixed-fiber H1 spaces and is not classified by this argument.

## State and provenance

| Item | State |
|---|---|
| `X=0,1` bind to the fixed VGS double-cover curve family | `PROVED` by substitution in the fixed equations |
| Quotient genus one and Kummer branch exponents `(2,5)` | `PROVED` above |
| Primitive order-seven H1 dimension, F-rank, and Hodge multiplicities | `PROVED` by Riemann-Hurwitz and Chevalley-Weil |
| Two-fiber product identified with either fixed half-spin H1 | `OBSTRUCTED` by compact-place multiplicities |
| Whole relative family identifies with a half-spin carrier | `OPEN` |
| Fixed-S0 external G3 cycle and nonzero mixed action | `OPEN` |
| G4 algebraic equalizer nonvanishing on that same cycle | `OPEN` |

- VGS curve-family equations and open: `[internal reference omitted]`.
- Two fixed cyclic-seven Pryms: `[internal reference omitted]`.
- Fixed-period half-spin types: `[internal reference omitted]`.
- Frozen surface unchanged; no Goal mutation, computation, Lean/CAS,
  publication, or secondary review system retry. S6-MAIN, support-complex, HODGE-0A, and
  QUARTA are unchanged. No withdrawn OpenAI theorem is used.
