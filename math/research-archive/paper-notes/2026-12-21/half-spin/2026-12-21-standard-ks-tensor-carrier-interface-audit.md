# Standard KS tensor square and the fixed half-spin carrier

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Status:** `TENSOR_REPRESENTATION_OCCURS / ALGEBRAIC_INTERFACE_OPEN / G3_OPEN`\
**Fixed target:** frozen `S0`, unchanged. **Test pair:** none.

## Inputs and hypotheses

Use the period-derived `A1,A2` and `F`-rank-four modules `W1,W2` from
`[internal reference omitted]`. Under that
certificate's lattice, Clifford-splitting, and polarization inputs there is a
nonzero rational Hodge injection

```text
i_spin : T(S0)_Q -> W1 tensor_F W2.
```

It is not an algebraic correspondence. The Hodge-group calculation below is
conditional on the full `Res_(E/Q) SO_6` group; this is not independently
certified here for the exact fixed special fiber.

Let `K=KS(T(S0))`. The standard Clifford construction gives a rational Hodge
embedding `T(S0)(1) -> H^1(K)^vee tensor H^1(K)`. A polarization identifies
this with the relevant Tate-twisted part of `H^1(K) tensor H^1(K)`. This is a
Hodge map, not an algebraic cycle absent an additional construction.

## Tensor representation calculation

Over an algebraic closure, restrict the two chiral `Spin_18` spin modules to
`Spin_6^0 x Spin_6^1 x Spin_6^2`. In one chirality take sign triples
`(+,+,+)` and `(+,-,-)`. Their tensor product decomposes factorwise as

```text
(S_0+ tensor S_0+) tensor (S_1+ tensor S_1-) tensor (S_2+ tensor S_2-)
  = (6_0 + 10_0) tensor (1_1 + 15_1) tensor (1_2 + 15_2),
```

because for `Spin_6 ~= SL_4`, `4 tensor 4 = 6 + 10` and
`4 tensor 4bar = 1 + 15`. Thus `6_0 tensor 1_1 tensor 1_2` occurs in
`H^1(K) tensor H^1(K)`. Choosing each other place as the equal-chirality
factor gives the other two six-dimensional standard constituents of `T_E`.

There is therefore no constituent-level obstruction in the KS tensor square.
In the polarizable rational Hodge category, semisimplicity gives a rational
Hodge morphism from the KS tensor target to `W1 tensor_F W2` whose composite
with the standard KS embedding is `i_spin`, after matching Tate conventions.
This is only a Hodge morphism. The representation calculation does not
construct an algebraic projector on `K x K`, prove the morphism is induced by
a cycle, or establish rational descent and the exact `F`-equalizer
normalization for an explicit projector.

## Exact algebraic interface still missing

A route through the standard KS tensor needs:

1. `Z_KS in CH^2(S0 x K x K)_Q` inducing the prescribed KS embedding on
   `T(S0)`.
2. A degree-zero algebraic correspondence from `K x K` to `A1 x A2` inducing
   the Hodge retraction above. If `dim(K x K)=2g_K`, its cycle class lies in
   `CH^(2g_K)((K x K) x (A1 x A2))_Q`. It must land in the exact balanced
   `F`-tensor and equalizer component, with nonzero composite.

Composition would give a candidate in `CH^2(S0 x A1 x A2)_Q`, provided the
composite is verified to equal the fixed nonzero mixed component. Neither
cycle nor projector is constructed here. A direct cycle in
`CH^2(S0 x A1 x A2)_Q` could bypass these intermediate interfaces, but none
is present in the inspected evidence.

The explicit cyclic-seven CM products from
`[internal reference omitted]` are not
substitutes for these period-derived `A1,A2`. Their attempted binding is
corrected in `[internal reference omitted]`:
the CM nature is proved, and identification with the period carriers is
obstructed under `End_HS(T)=E` (otherwise still unverified). This tensor route
does not revive those explicit products.

Floccari states that the general K3 Kuga--Satake assertion predicts a cycle
on `S x KS(S) x KS(S)`, and proves it for specified geometric families; this
does not automatically cover the present rank-18 fixed `S0`. See Compositio
Math. 160 (2024), §5.2, Theorem 1.3 and surrounding discussion:
https://www.cambridge.org/core/journals/compositio-mathematica/article/sixfolds-of-generalized-kummer-type-and-k3-surfaces/F6E8A0F77300183F77DADC8F699B2BAE

No withdrawn OpenAI manuscript or theorem is used.

## Gate update

| Gate | State | Boundary |
|---|---|---|
| Standard KS embedding | `HODGE_MAP` | Clifford construction, not a cycle |
| Six-dimensional constituents in KS tensor square | `PROVED over algebraic closure under recorded Spin_6^3 model` | Explicit tensor decomposition above |
| Rational/F descent to exact equalizer | `OPEN` | No explicit descended projector/normalization |
| Algebraic KS cycle for fixed `S0` | `OPEN` | No applicable accepted construction identified |
| Algebraic correspondence `(K x K) -> (A1 x A2)` | `OPEN` | Hodge morphism does not supply a Chow class |
| Fixed-target G3 cycle and nonzero mixed action | `OPEN` | No cycle in `CH^2(S0 x A1 x A2)_Q` |

This is a representation-theoretic lead, not G3 progress by itself. The live
Goal and all other lanes are unchanged. No heavy computation, Lean run,
secondary review system retry, Goal mutation, or external publication was performed.
