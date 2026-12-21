# S6 R5 — explicit sign-killed excess surface in the weighted Abel fiber

Date: 2026-12-19 UTC\
Scope: the fixed genus-five hyperelliptic test curve and target
`Φₐ⁻¹(O_C(3H))`, for `a=(−5,−3,−1,2,5,8)`. Paper construction only.

## Surface in the special fiber

Let `C` be a smooth genus-five hyperelliptic curve, `ι` its involution, and
`H` its degree-two pencil. Fix any Weierstrass point `r`, so `2r∼H`. Define

```text
E_r = { (u, s, ι(s), s, u, r) : (u,s)∈C×C } ⊂ C⁶.
```

For the fixed weights, the weighted divisor on this tuple is

```text
−5u −3s −ι(s) +2s +5u +8r
= −(s+ι(s)) + 8r
∼ −H + 4H = 3H.
```

Thus `E_r` is a closed irreducible surface contained in the specified target
fiber. Its dimension is two because the first and second coordinates recover
`u` and `s`.

## Alternating obstruction

The transpositions `(1 5)` and `(2 4)` each fix `E_r` pointwise, since
`p₁=p₅=u` and `p₂=p₄=s`. Each is odd in `S₆`. Therefore the fundamental
cycle `[E_r]` has zero full alternating projection over `Q`. Any cycle
class supported on `E_r` and obtained functorially from its refined excess
contribution remains invariant under these slot swaps and is also killed by
the alternating projector. This is a support-specific statement; it does
not classify the entire fiber or every possible excess contribution.

There are at least twelve such surfaces, one for each Weierstrass point `r`.
They provide explicit non-one-base excess support in the same special fiber
whose refined class was shown to require support beyond the one-base control
curve in `2026-12-19-s6-r5-weighted-abel-fiber-degree-support.md`.
The degree calculation does not prove that the `E_r` account for all of that
additional support.

## Remaining gate

The special fiber is not a clean one-dimensional fiber: it contains the
displayed two-dimensional components. To obtain the fixed-product R5 source
from this Abel construction, one still needs a refined or residual class
after accounting for excess loci, and must show that its six-factor
alternating component is nonzero. The displayed surfaces cannot supply that
component. This does not exclude a separate rank-five locus elsewhere in
the fiber.

Nearest records: `2026-12-14-s6-r5-weighted-abel-rank5-paper-check.md`
exhibits the one-base low-rank control; the degree-support note proves
additional fiber support is required. This memo adds an explicit
two-dimensional excess source and its odd-stabilizer obstruction. Local
ledger novelty only; literature-wide priority is unverified.

- `NEW=1` for the explicit excess-surface construction and its
  candidate-specific alternating vanishing relative to the targeted local
  S6 records.
- Rank-five point and nonzero `P_W`: open.
- Fixed `S₀⁶` positive witness: `R5=0/1`.
- No computation, scan, CAS, Lean, or external call was used. secondary review system review
  remains consumed as `FAILED_UNCONFIRMED`; no retry.
