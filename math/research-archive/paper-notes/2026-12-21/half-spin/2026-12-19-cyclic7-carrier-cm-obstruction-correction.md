# Correction: cyclic-seven CM products do not bind the fixed half-spin modules

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Status:** `CYCLIC7_CM_PRODUCTS_NOT_FIXED_HALFSPIN_CARRIERS / G3_OPEN`\
**Fixed target:** unchanged `S0`.

This append-only correction supersedes the carrier-identification and
conditions-(a),(c) conclusions in
`[internal reference omitted]`
).
That file is retained as historical evidence. Its explicit curve and
Chevalley--Weil calculations remain valid; its inference from matching
Hodge numbers to an isomorphism with the fixed half-spin modules is invalid.

## Verified part of the explicit construction

The four three-branch cyclic covers have genus three, their rational `H^1`
is rank one over `F=Q(zeta_7)`, the deck action is algebraic, and the listed
Hodge multiplicities are the displayed Chevalley--Weil values. Consequently
the products `A_plus,A_minus` really do have `F`-rank four and the numerical
Hodge multiplicity vectors `(2,4,4)` and `(2,0,0)`. Their polarization and
curve-realization constructions are valid for those products themselves.

## First obstruction to binding them to the fixed half-spin modules

Each genus-three factor has a faithful `F` action on all of `H^1`, whose
dimension over `Q` is `[F:Q]=6`. Since `F` is CM, each factor is a CM
abelian variety. Products of such factors still have commutative
Mumford--Tate group (a torus). The product Hodge structures are visibly
decomposable into four rank-one `F`-Hodge structures.

The fixed half-spin modules, however, carry the four-dimensional spin
representation of the derived group attached to the fixed K3 Hodge
structure. Under the conditional fixed-fiber input
`End_HS(T(S0))=E`, Zarhin's description gives the noncommutative group
`Res_{E/Q} SO(T,q_E)` on `T`; its half-spin lift has nontrivial derived
action. This is the hypothesis package used in the fixed spin certificate
and in rStation #112, §I.4 (R1). A CM product cannot be isomorphic to that
non-CM representation merely because the dimensions `h^{1,0}_j` agree.
In particular the proposed isomorphism

```text
H^1(A_plus) ~= W1,
H^1(A_minus) ~= W2
```

has not been proved and, under the stated noncommutative Hodge-group
condition, cannot hold. Consequently the displayed `chi` does not establish
condition (c) for these products, and the fixed `i_spin` does not transfer
to `H^1(A_plus) tensor_F H^1(A_minus)` by the prior argument.

This is a candidate-specific obstruction to the CM-product construction.
It does not obstruct the period-defined non-CM abelian carriers in
`[internal reference omitted]`, nor does it
obstruct a different algebraic cycle or fixed-target realization.

## Corrected status and next target

| Item | Correct status |
|---|---|
| Four cyclic-seven curves and their rank-one `F`-Hodge structures | `PROVED` |
| Product CM abelian varieties with matching numerical Hodge vectors | `PROVED` |
| Identification with the fixed non-CM half-spin carriers | `OBSTRUCTED` under `End_HS(T)=E`; otherwise `UNKNOWN` |
| Theorem I.4 conditions (a),(c) for these CM products | `NOT_ESTABLISHED` |
| Algebraic correspondence condition (b) for fixed `S0` | `OPEN` |
| G3/G4 positive witnesses | `0/2` |

Continue from the original period-defined carriers, whose Mumford--Tate
representation is built from the fixed Clifford module. Any explicit curve
realization must preserve that full rational Hodge representation, not only
its embedding-wise Hodge numbers. The remaining positive obligation is
still an actual cycle in `CH^2(S0 x C+ x C-)_Q` with the required nonzero
mixed action. No general nonexistence claim is made.

No fixed surface, Goal, S6-MAIN, support-complex, HODGE-0A, or QUARTA state
was changed. No computational or Lean/CAS run was made. The persistent
secondary review system attempt remains consumed as `FAILED_UNCONFIRMED` and was not retried.
