# Exact S4 group certificate excludes the selected Padé component

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `PADE_SELECTED_COMPONENT_EXCLUDED / GENERAL_G3_OPEN`  
**Fixed target:** `S0: y^2=x^3+x+1+(x+2)D7(t)`.

## Claim

The degree-four Padé norm `Q(a,b,z)` from
`2026-12-13-g3-quotient-invariant-padé-norm-zero.md` is irreducible over the
actual carrier field `K=C(C+ x C-)`. Consequently its only component is the
full carrier-invariant norm cycle, whose action on `T(S0)` is zero by that
certificate. This closes the selected-component escape for this one Padé
ansatz. It does not exclude other G3 cycles.

## 1. Arithmetic Galois group of the one-parameter specialization

At `a=1,b=0`, multiply the quartic by `65536` (a nonzero rational scalar,
which does not change its roots). The resulting integer polynomial is

`f(z)=261760 z^4 - 845568 z^3 - 1972540 z^2 - 332604 z + 959017`.

Modulo 11 it is

`4 z^4 + 2 z^3 + 2 z^2 + 3 z + 4`.

It has no root in `F_11` and is divisible by none of the 121 monic
quadratics `z^2+u z+v`, `u,v in F_11`; thus it is irreducible over `F_11`,
so `f` is irreducible over `Q`.

For the monic quartic `z^4+Bz^3+Cz^2+Dz+E`, use the cubic resolvent

`R(w)=w^3-Cw^2+(BD-4E)w+(4CE-B^2E-D^2)`.

After normalizing `f` by its leading coefficient, its reduction modulo 7
has `B=2,C=2,D=4,E=5` (the leading coefficient is `2` in `F_7`, hence a
unit). The normalized resolvent's denominators can therefore be cleared
without changing its degree or irreducibility modulo 7, and it becomes

`R(w)=w^3+5w^2+2w+4` in `F_7[w]`.

Its values at `w=0,1,2,3,4,5,6` are respectively
`4,5,1,5,2,5,6`, so it is irreducible modulo 7 and hence over `Q`.
The exact quartic discriminant at `(a,b)=(1,0)` is

`-1212305285170568379347721065835 / 2361183241434822606848`,

which is negative and therefore not a square in `Q`.

The specialized quartic's Galois group is transitive, and its cubic
resolvent is irreducible, so it acts transitively on the three pairings of
four roots. The transitive subgroups of `S4` with this property are `A4`
and `S4`; its nonsquare discriminant excludes `A4`. Thus its arithmetic
Galois group over `Q` is `S4`.

At `a=1`, the leading coefficient is `2045/512 != 0`, and the discriminant
above is nonzero. Good reduction at `a=1` embeds this specialized group into
the arithmetic Galois group of `Q0(a,z)` over `Q(a)`. The latter is a
subgroup of `S4`, hence it is itself `S4`.

## 2. Geometric group of `Q0` over `C(a)`

Let `Delta(a)=disc_z Q0(a,z)`. An exact polynomial-arithmetic calculation
using the coefficient list in
`2026-12-13-g3-pade-component-factorization-gate.md` gives

`deg Delta = 60`,

`monic gcd(Delta,Delta') = a^5+10a^4+32a^3+32a^2+128/7`,

so `deg gcd(Delta,Delta')=5`. The discriminant formula implementation was
checked at `a=1` against the exact discriminant above. If every complex root
of a degree-60 polynomial had even multiplicity, this gcd would have degree
at least 30: writing the root multiplicities as even `m_i`, its degree is
`sum_i(m_i-1)=60-#roots`, and `#roots<=30`. The measured exact degree 5
therefore proves that `Delta` has an odd-multiplicity zero. Since the monic
quartic discriminant differs from `Delta` by the sixth power of the leading
coefficient, it has the same square class. It is not a square in `C(a)`.

The geometric Galois group over `C(a)` is a normal subgroup of the arithmetic
group `S4`. A nonsquare discriminant means it contains an odd permutation.
The normal subgroups of `S4` are `{1}`, `V4`, `A4`, and `S4`; only `S4`
contains an odd permutation. Thus the geometric group of `Q0` is `S4`.

## 3. From `Q0` to the two-parameter norm and actual carrier

At the divisor `b=0`, the leading coefficient reduces to the nonzero
polynomial `q4(a)` with `q4(0)=1`; the discriminant reduces to the nonzero
polynomial `Delta(a)`. Over the DVR `C(a)[[b]]`, the normalized quartic
therefore has unit discriminant and defines a finite etale splitting
algebra. Its special splitting group embeds into the generic group. The
generic geometric Galois group of `Q` over `C(a,b)` contains this `S4`, and
is consequently `S4`.

The actual carrier field `K=C(C+ x C-)` is abelian Galois over `C(a,b)` with
group `(Z/14)^2`. The group remaining after base change contains the
commutator subgroup `[S4,S4]=A4`, which acts transitively on the four roots.
Hence `Q` stays irreducible over `K`.

The unique component is the full norm cycle. Its invariance under the two
cyclic-14 deck groups forces its action
`H^{2,0}(S0)->H^{2,0}(C+ x C-)` to vanish, as proved in the norm certificate;
K3 transcendental simplicity then gives zero on `T(S0)`. No selected
component from this norm can yield a positive G3 witness.

## Calculation receipt and verification boundary

- Coefficient domain: exact `Q` polynomial coefficients.
- Input size: degree 12 in `a`, degree 4 in `z` for `Q0`.
- Operation: quartic discriminant from the standard 16-term formula,
  followed by exact univariate polynomial gcd with its derivative; Euclidean
  arithmetic over `Q` using `fractions.Fraction`.
- Exact checks: specialization at `a=1` matches the previously recorded
  rational discriminant; output degrees are `60` and `5`; the gcd polynomial
  is displayed above.
- Separate finite-field checks: exhaustive root and monic-quadratic-divisor
  checks for the quartic mod 11; root check for the cubic resolvent mod 7.
- Runtime: the derivative-gcd computation completed in about 16 seconds on
  the retained execution handle. Peak memory was not measured.
- No large matrix, unrestricted search, Lean, CAS package installation, or
  external theorem was used. This is exact symbolic arithmetic, not formal
  verification.

## Gate accounting

| Item | State |
|---|---|
| Selected component for this Padé norm over actual `K` | `EXCLUDED` |
| Full Padé norm action on `T(S0)` | `ZERO` |
| Other fixed-target G3 cycles | `OPEN` |
| Positive G3/G4 witnesses | `0/2` |
| Candidate reduction percentage | `UNKNOWN` (no fixed denominator) |

No Goal status, frozen target, S6 research, support-complex, Hodge-S2, or a separate project
was changed. The internal workspace review for this persistent Goal remains consumed as
`FAILED_UNCONFIRMED`; it was not retried. No withdrawn OpenAI theorem is
used.
