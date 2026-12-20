# DICKSON-HALF-SPIN / mixed-color rank-one branch block has normal-model q=0

**Scope:** the rank-one positive block plus the fixed `A2(-1)` pair
`P+Theta`, when the positive block contributes nontrivially to both Galois
branch divisors `B` and `C`. The result computes `h^1(O_X)` for the normal
triple-cover model and the irregularity of its nodal (rational-singularity)
representatives. It does not bound the irregularity of resolutions of
branch singularities outside the source's known negligible list.

## Fixed lattice data

Use the fixed basis `(O,F,Theta,P)` with
```
O²=Theta²=P²=-2, F²=0,
O.F=P.F=1, P.Theta=1,
O.Theta=O.P=F.Theta=0.
```
Set
```
V=3F+Theta+2P,  Q=V-O.
```
The fixed lattice audit gives `V²=6`, `V.P=V.Theta=0`, `V.O=3`,
`V.F=2`, and `V` nef; `F` is nef. `O` and the second section `Q` are
effective, with `Q²=-2`, `Q.O=5`, `Q.V=3`, `Q.F=1`, `Q.P=Q.Theta=0`.

Suppose the positive connected branch block has rank-one positive lattice
orthogonal to `P,Theta`. Let `H=aO+zV` be the primitive integral generator
of its positive ray. Its square is
```
H²=-2a²+6az+6z² > 0.
```
Write its `B`-part as `mH` and its `C`-part as `nH`, where `m,n` are
nonnegative integers. This certificate treats the mixed case `m,n>=1`.
Let `p,t` be the indicators for whether `P,Theta`, respectively, occur in
`B`; the remaining A2 curves occur in `C`:
```
B=mH+pP+tTheta,
C=nH+(1-p)P+(1-t)Theta.
```

## Divisibility and the only allowed A2 colorings

Put `s=2m+n` and `s'=m+2n`. In the fixed integral basis, the coordinates of
`3L=2B+C` are
```
O: s a,  F: 3s z,  Theta: s z+1+t,  P: 2s z+1+p.
```
If `3L` is divisible by 3, the last two congruences imply `p+t=1`.
They also imply `sz == 2 (mod 3)` when `(p,t)=(1,0)` and
`sz == 1 (mod 3)` when `(p,t)=(0,1)`. Thus `3` does not divide `s`,
so the O-coordinate forces `a=3k`. The `3M=B+2C` divisibility follows
from `L+M=B+C`.

If `p+t` is 0 or 2, there is no integral Galois triple-cover datum in this
mixed positive-block case.

## Residual divisors are nef and big

For the relevant choices of `r` below (namely `r=s` or `r=s'`), define
```
N_w(r)=(rH-2P-Theta)/3,
N_u(r)=(rH-P-2Theta)/3.
```
The coloring congruence ensures that each residual class actually used below
is integral. Their squares are
```
N_w(r)²=N_u(r)²=(r² H²-6)/9.
```
Since `m,n>=1`, both `s,s'>=3`. Since `H²` is a positive even integer,
these integral even squares are positive, hence at least 2.

Whenever the corresponding residual class is integral, writing
`w=(rz-1)/3` and `u=(rz-2)/3`, direct expansion gives
```
N_w(r)=rk O+wV+F,
N_u(r)=rk O+uV+2F+P.
```
For `k>=0`, the effective positive-block divisor is distinct from `O`, so
`H.O=3(z-2k)>=0`. After choosing the positive ray, `z>0` when `k=0`.
For every relevant integral residual class this gives its displayed
coefficient `w>=0` or `u>=0`. The decompositions, together with
nefness of `V,F` and effectivity of `O,P`, show nonnegative intersection
with every irreducible curve except possibly `O` and, for `N_u`, `P`;
on `O` both intersections equal `r(z-2k)>=0`, and `N_u.P=0` directly.

For `k<0`, put `ell=-k`. The positive block is distinct from the effective
section `Q`, so `H.Q=3(z-5ell)>=0`, hence `z>=5ell`. For each relevant
integral residual class, rewriting gives
```
N_w(r)=r ell Q + (w-r ell)V + F,
N_u(r)=r ell Q + (u-r ell)V + 2F+P.
```
The coefficients `w-r ell` and `u-r ell` are nonnegative integers,
because they are at least `(2r ell-1)/3` and `(2r ell-2)/3`, respectively.
These expressions have nonnegative intersection with every irreducible
curve other than possibly `Q` and, for `N_u`, `P`; on `Q` both
intersections equal `r(z-5ell)>=0`, and `N_u.P=0` directly. Thus both
residual divisors are nef in all cases.

Kawamata--Viehweg vanishing on the K3 surface gives
```
h¹(N_w(r))=h¹(N_u(r))=0.
```

## Consequence for the cover

For `(p,t)=(1,0)`,
```
L=(sH+2P+Theta)/3,
M=(s'H+P+2Theta)/3.
```
The restriction exact sequences remove fixed components `P,Theta` from
`L`, and `Theta,P` from `M`, giving
```
h¹(L)=h¹(N_u(s))=0,
h¹(M)=h¹(N_w(s'))=0.
```
For `(p,t)=(0,1)`, the two residual types are interchanged, and the same
vanishing gives the same conclusion.

The cyclic Galois-cover eigensheaf decomposition
`f_*O_X=O_S plus L^{-1} plus M^{-1}` therefore gives
```
h¹(O_X)=h¹(L^{-1})+h¹(M^{-1})=h¹(L)+h¹(M)=0,
```
where the second equality uses Serre duality on the K3 surface. This
calculation does not require the branch curves to be smooth.

Garbagnati--Penegini, Theorem 4.12, proves negligibility for branch germs
with local equations `xy`, `xy²`, `xy(x+y)`, `x²-y³`, and `x(y-x²)`.
Consequently, if the branch arrangement has only these singularity types,
the minimal resolution has `q=h¹(L)+h¹(M)=0`, so it cannot be a two-carrier
producer requiring `q>=24`. The fixed `P∩Theta` node is of type `xy`.

For branch germs outside this list, the resolution correction must be
computed from the actual local resolution. Being absent from Theorem 4.12's
list does not itself prove that a singularity is non-negligible or that it
raises `q`. Thus `h¹(O_X)=0` is established for the normal cover, while
`q` of resolutions with unclassified branch germs remains **UNKNOWN**. No
external correspondence is constructed.

## Sources and provenance

- Fixed lattice, `V`, and section `Q`: the fixed-model Picard/section-height
  audit and the existing full rank-one A2 orientation certificate.
- Cyclic eigensheaves and triple-cover data: Garbagnati--Penegini,
  *Triple covers of K3 surfaces*, Proposition 2.11, §2.10, and
  Proposition 3.12 and Theorem 4.12, Nagoya Mathematical Journal 248 (2022),
  https://doi.org/10.1017/nmj.2022.15 .
- Nef/big linear systems on K3 surfaces: Saint-Donat,
  *Projective Models of K-3 Surfaces*, Theorem 2.7; for the nodal case the
  relevant triple-cover singularities are discussed in Garbagnati--Penegini,
  Propositions 3.5 and 2.16.

The proof is an exact lattice and divisor-cohomology derivation; no large
computation or Lean run was performed. It does not change fixed `S0`, S6,
Hodge-S2, or the active Goal. internal workspace remains `FAILED_UNCONFIRMED`; its
persistent-task review allowance was consumed earlier and was not retried.
