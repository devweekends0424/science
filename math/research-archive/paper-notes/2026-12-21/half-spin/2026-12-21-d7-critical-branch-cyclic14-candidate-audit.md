# D7 critical divisor gives a fixed branch candidate, with an involution obstruction

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Status:** `GEOMETRIC_BRANCH_BINDING_CONSTRUCTED / NATURAL_SYMMETRIC_CARRIER_REJECTED_CONDITIONALLY / GAMMA_OPEN`\
**Fixed target:** frozen `S0`, unchanged. **Test pair:** none.

## Branch divisor from the fixed surface

The six critical points of the fixed Dickson map are

```text
c_k = 2 cos(k*pi/7),  k=1,...,6,
D7(c_k)=2(-1)^k,
U6(t)=t^6-5t^4+6t^2-1 = product_k (t-c_k).
```

They are an intrinsic finite branch divisor of the fixed `D7(t)` in `S0`.
Their opposite pairs are `(c1,c6)`, `(c2,c5)`, `(c3,c4)`.

The distinguished real embedding of `E` is also determined geometrically.
On the VGS double base change `pi:Y->S0`, use
`t=v+v^(-1)` and `sigma(v)=zeta_7 v`. For the K3 form
`omega=dx wedge dt/y`,

```text
pi^*omega=(1-v^(-2)) dx wedge dv/y,
(sigma^*+sigma^(-1)*) pi^*omega
  =(zeta_7+zeta_7^(-1)) pi^*omega.
```

Since the fixed algebraic RM operator is
`A=pi_* sigma^* pi^* = (1/2)pi_*(sigma^*+sigma^(-1)*)pi^*`, it acts on
`H^(2,0)(S0)` by `theta=zeta_7+zeta_7^(-1)`. Thus the distinguished embedding
`sigma_0` sends `theta` to `2cos(2*pi/7)=c2`; its opposite critical root is
`c5=-c2`.

This binds the branch support and the distinguished real-place label to the
fixed geometry; no branch tuple is pending.

## Natural symmetric cyclic-14 model

Put exponent five on the distinguished pair `c2,c5` and exponent one on the
other four points:

```text
C+ : Y^14=(T-c1)(T-c2)^5(T-c3)(T-c4)(T-c5)^5(T-c6).
```

The exponents are units mod 14, sum to 14, and all six points are distinct,
so the cover is connected, fully ramified at those six points, unramified
at infinity, and has genus 26. Its primitive `Phi_14` summand has `F`-rank
four. Take the algebraic `F` action `zeta_7 -> delta^6`, where
`delta(T,Y)=(T,zeta_14 Y)`. Under this choice the character pair `{5,9}` is
the distinguished real embedding (`3*5=1 mod 7`), and its Hodge multiplicity
is `(2,2)`; the two other real-place pairs have pure `(0,4)` / `(4,0)` types.
Thus the necessary numerical signature can be matched with the fixed place
label, not merely as an unordered multiset.

But this natural assignment is even in `T`: the exponents at `c_k` and
`c_{7-k}` agree. Hence `tau(T,Y)=(-T,Y)` is an algebraic involution commuting
with `delta`. On the primitive `F` summand it is not scalar. Its quotient is

```text
B+ : Y^14=(Z-c1^2)(Z-c3^2)(Z-c2^2)^5,  Z=T^2.
```

At infinity the monodromy exponent is `7 mod 14`, with contribution seven
to Riemann--Hurwitz. The three finite branch exponents are `1,1,5`, each
contributing thirteen. Therefore `2g(B+)-2=-28+3*13+7=18`, so `g(B+)=10`.
For primitive characters `j=1,3,5,9,11,13`, Chevalley--Weil gives

```text
h^(1,0)(B+)_j = (0,0,1,1,2,2),
h^(1,0)(C+)_j = (0,0,2,2,4,4).
```

The quotient's primitive `F`-part has rank two and is the `tau`-invariant
part of the rank-four primitive summand of `C+`; the anti-invariant part
also has rank two. Thus `C+`'s candidate rank-four Hodge structure is
decomposable by algebraic projectors.

If `End_HS(T(S0))=E` (the existing conditional fixed-fiber hypothesis),
Zarhin's Hodge-group description gives the full noncommutative
`Res_(E/Q) SO_6` group. Its four-dimensional half-spin module is irreducible.
The decomposable rank-four `C+` summand cannot be Hodge-isomorphic to that
module. Therefore the most natural D7-symmetric branch assignment fails
under the same full-group hypothesis used by the half-spin route. Without
that hypothesis, the period identification remains unproved rather than
unconditionally impossible.

## Scope and next obligation

This produces a fixed-geometry branch support and a distinguished-embedding
label, then excludes only the symmetric exponent assignment above under the
full Hodge-group hypothesis. It does not exclude a nonsymmetric exponent
assignment on the same critical divisor, other fixed-`S0` covers, or a
direct algebraic cycle. It does not construct a second carrier `C-`, a
Hodge isomorphism `gamma`, or a class in
`CH^2(S0 x C+ x C-)_Q`.

| Gate | State |
|---|---|
| Critical divisor and distinguished real-place binding | `PROVED` by `U6=D7'/7` and the RM action on `omega` |
| Natural symmetric `C+` model and numerical signature | `PROVED` |
| Irreducible fixed half-spin binding | `OBSTRUCTED` if `End_HS(T)=E`; otherwise `OPEN` |
| Nonsymmetric critical-divisor carrier pair | `OPEN` |
| Fixed-target algebraic correspondence and nonzero equalizer action | `OPEN` |

Dependencies: `[internal reference omitted]`,
`[internal reference omitted]`, and
`[internal reference omitted]`.
No computation, Lean/CAS, Goal mutation, secondary review system retry, or external
publication was performed. The fixed target and all other lanes are
unchanged.
