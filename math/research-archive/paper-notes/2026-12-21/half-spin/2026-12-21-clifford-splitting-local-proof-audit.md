# Fixed-target Clifford splitting: local isotropy proof audit

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Status:** `CLIFFORD_SPLITTING_REPAIRED_FROM_FIXED_LATTICE_INPUTS / G3_OPEN`\
**Fixed target:** the frozen Dickson surface `S0`, unchanged.\
**Test pairs:** none.

## Claim and exact inputs

This note audits the local-to-global splitting step used by
`[internal reference omitted]`. Assume the
fixed-target lattice inputs already recorded in
`[internal reference omitted]`: an
even integral K3 transcendental lattice `L` of rank 18 and absolute
discriminant 7, a self-adjoint integral `O_E` action for
`E=Q(zeta_7+zeta_7^(-1))`, and the associated nondegenerate `E`-quadratic
form `b` of rank six. Thus `L` is locally unimodular away from 7; it is not
globally unimodular. Assume also the signed-discriminant extension is the
fixed field `F=Q(zeta_7)` over `E`.

The conclusion here is only that the degree-four central simple algebra
`A=C^+(L_E,b)` over its center `F` is split. It does not supply a cycle from
`S0` to a half-spin carrier.

**Input wording correction:** the older splitting certificate's phrase
“even unimodular ... `L` ... absolute discriminant 7” cannot be literal:
unimodularity would force discriminant 1. The fixed-lattice certificate
establishes an even lattice of discriminant 7. The argument below uses only
the resulting local unimodularity at primes other than 7.

## Finite-place argument away from 7

For a rational prime `p != 7`, `O_E tensor Z_p` is etale, hence a product of
unramified DVRs. Trace duality identifies the integral K3 pairing with
`Tr_{E/Q}(b(-,-))`; testing against all integral multipliers shows that `b`
is integral and unimodular on each local rank-six module. This uses that the
trace-dual of the unramified integer ring is itself.

At `p=2`, evenness of the K3 lattice gives
`Tr(a^2 b(x,x)) = B(ax,ax) = 0 mod 2` for every integral multiplier `a`.
Squaring is bijective on each finite residue field, and the residue trace
pairing is perfect. Therefore `b(x,x)=0 mod 2` for every `x`, so
`q(x)=b(x,x)/2` is integral. Its polar form is `b`, which remains
unimodular. At odd `p`, use `q=b` instead; multiplying a six-dimensional
form by `1/2` changes its discriminant by a square and does not affect the
Clifford splitting conclusion.

After extending to a completion `F_w` above `p != 7`, the residue field is
finite and the reduced six-dimensional quadratic form is nonsingular.
Every nonsingular quadratic form over a finite field has anisotropic
dimension at most two, so dimensions six and four are isotropic. This is
the needed statement; the bare Chevalley--Warning divisibility observation
alone would not establish a nonzero zero. A nonzero isotropic vector is a
smooth point because the polar form is nondegenerate, so Hensel lifting
gives an isotropic vector over `F_w`. Splitting off a unimodular hyperbolic
plane and repeating leaves a binary form. The original signed
discriminant becomes a square over `F_w` because `F` is the discriminant
center; removing hyperbolic planes preserves it. A binary form with square
signed discriminant is isotropic. Thus the six-space is hyperbolic over
`F_w`, and its even Clifford component `A_w` is split.

## Global Brauer conclusion

The field `F` has a unique finite place over 7, since 7 is totally ramified
in `Q(zeta_7)`. All finite local invariants of `[A]` away from that place
vanish by the preceding argument; complex places have zero Brauer group.
The Brauer reciprocity sum for the number field `F` then forces the
remaining local invariant to vanish as well. Brauer--Hasse--Noether
injectivity gives `[A]=0` in `Br(F)`, hence `A ~= M_4(F)`.

## Gate effect and boundary

| Obligation | State | Scope |
|---|---|---|
| Finite-field isotropy step | `REPAIRED` | Uses the standard finite-field fact `u(k)=2`, not Chevalley--Warning alone |
| Local splitting at finite `w` not over 7 | `PROVED` | Conditional on the fixed integral `O_E` lattice and signed-discriminant inputs above |
| Global splitting of the fixed even Clifford algebra | `PROVED` | Brauer reciprocity plus the unique place over 7 |
| Rank-four half-spin module over `F` | `PROVED` | Follows from `A ~= M_4(F)` |
| Polarizable weight-one Hodge carriers | `CONDITIONAL_MET` | Still depends on the fixed-period Hodge and polarization construction in the cited carrier note |
| Algebraic `S0`-to-carrier correspondence (G3) | `OPEN` | No algebraic cycle follows from Clifford splitting or a Hodge map |
| Same-cycle algebraic equalizer nonvanishing (G4) | `OPEN` | No G3 cycle exists yet |

This makes the finite-field step explicit and removes that proof gap from
the Clifford splitting argument under its stated fixed-lattice premises.
It does not upgrade the entire fixed half-spin carrier package to
unconditional status, does not establish `End_HS(T)=E`, and does not
identify the earlier cyclic-14 test curves with the period-defined
carriers.

## Sources and provenance

- Fixed integral action and lattice inputs:
  `[internal reference omitted]`.
- Signed discriminant and Clifford center:
  `[internal reference omitted]`.
- Prior splitting/carrier derivation:
  `[internal reference omitted]`.
- Finite-field fact: the `u`-invariant of a finite field is two; see
  Merkurjev, *Quadratic Forms*, section on `u`-invariants:
  https://www.math.ucla.edu/~merkurev/papers/quadratic8.pdf.
- Global step: Brauer--Hasse--Noether reciprocity for number fields.

No computation, Lean/CAS, Goal mutation, external publication, or secondary review system
retry was performed. secondary review system remains `FAILED_UNCONFIRMED`, with the single
review attempt for this persistent Goal already consumed. S6-MAIN,
support-complex, HODGE-0A, QUARTA, and the fixed target are unchanged.
