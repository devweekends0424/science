# DICKSON-HALF-SPIN / smooth Galois triple cover excludes the `(r,k)=(1,1)` branch pattern

**Scope:** the smooth-cover subcase of the corrected rank-one branch pattern.
This does not exclude singular covers or general dominant surfaces.

## Fixed setting

Keep the frozen Dickson K3 surface `S0` and `rank_Q T(S0)=18`, hence
`rho(S0)=4`. In the rank screen for a normal Galois triple cover, `r` is the
rank of the distinguished branch-component lattice of signature `(1,r-1)`,
and `k` counts the other orthogonal `A2(-1)` branch-component lattices.

## Smooth-case obstruction

Assume the Galois triple cover `f:X -> S0` is smooth and has the `(r,k)=(1,1)`
pattern. The distinguished connected branch component `D1` has a rank-one
lattice of signature `(1,0)`. Its nonzero irreducible component classes
therefore have positive square, so `D1^2>0`.

Garbagnati--Penegini, Proposition 3.2, states that for a smooth Galois triple
cover of a K3 surface, if `D1^2>0` for a branch component of maximal square,
then the branch locus has only that one connected component (`n=1`). The
`(r,k)=(1,1)` pattern has a further, disjoint `A2(-1)` branch component, so
`n>=2`. Contradiction. Thus this pattern cannot occur for a smooth Galois
triple cover of `S0`.

The cited proposition also gives the divisibility `D=3H` for the unique
positive branch divisor in the smooth case. It does not apply to a singular
cover's original branch locus.

## Remaining singular-cover question

This argument leaves open the singular-branch `(1,1)` case. For any explicit
candidate singular cover, the required next invariant check is the
irregularity on the canonical resolution. In the notation of the source,
when the singularities are negligible, formula (2.9) computes it from the
two eigensheaf terms; the branch divisor and singularity types must be bound
to that formula before computing `q`. Under the fixed half-spin carrier
premise, a proposed producer must meet the previously recorded `q>=24` and
`p_g>=144` filters, as well as the map and trace conditions. No singular
cover, irregularity bound, or G3 correspondence is established here.

## Result

- Smooth Galois triple cover with `(r,k)=(1,1)`: **EXCLUDED**.
- Singular Galois triple cover with `(r,k)=(1,1)`: **OPEN**.
- Other cover types and general dominant surfaces: **OUT OF SCOPE**.
- Fixed-target G3 cycle and nonzero half-spin projection: **OPEN**.

## Sources and provenance

Primary source: Garbagnati--Penegini, *Triple covers of K3 surfaces*,
Proposition 3.2 and the discussion of singular branch loci,
Nagoya Mathematical Journal 248 (2022),
https://doi.org/10.1017/nmj.2022.15 . The source is available at
https://www.cambridge.org/core/journals/nagoya-mathematical-journal/article/triple-covers-of-k3-surfaces/503DD5B819E0D2DB94AF8CA7156BBDC6 .

No Lean, CAS, or heavy computation was run. The fixed surface and other
research lanes were not changed. internal workspace remains `FAILED_UNCONFIRMED`; the
persistent-task review allowance was already consumed and was not retried.
