# DICKSON-HALF-SPIN / fixed integral lattice and external reference #141 correction

Status: the previous audit's `OPEN` classification for the fixed integral
`O_F`-action and 7-power discriminant is superseded by the derivation below,
conditional only on the frozen fixed K3 and rank data. This closes the
integral-lattice hypotheses needed for the rho=4 clause of external reference #141.
It does not construct the external half-spin cycle.

## Fixed elliptic K3 lattice calculation

Use the frozen equation

`S0: y^2 = x^3 + (D7(t)+1)x + (2D7(t)+1)`,

where `D7(t)=t^7-7t^5+14t^3-7t`. The fibration has the section
`P=(x,y)=(-2,3i)`, since substitution gives `y^2=-9`.

At infinity put `s=1/t`, `X=s^4 x`, `Y=s^6 y`. The local Weierstrass
coefficients have valuations

`v_s(a4)=1`, `v_s(a6)=5`, and `v_s(Delta)=3`.

Thus the minimal fiber is Kodaira type III. The section `P` specializes to
the singular point of this Weierstrass fiber and meets the non-identity
component after resolution; the zero section meets the identity component.
Its component correction is therefore `1/2`.

At finite `t`, the discriminant is, up to the nonzero factor `-16`,

`f(D7(t))`, where `f(u)=4u^3+120u^2+120u+31`.

The polynomial `f` is squarefree: a common root of `f` and
`f'=12u^2+240u+120` would, by Euclidean reduction, have to be `u=-41/80`,
but `f'(-41/80)=243/1600 != 0`. The finite critical values of `D7` are
`+2` and `-2`; `f(2)=783` and `f(-2)=239`. Hence every zero of `f(D7(t))`
is simple and unramified under `D7`, so every finite singular fiber is type
`I1`. There are no other reducible fibers.

The Shioda height formula now gives

`<P,P> = 4 + 2(P.O) - 1/2 = 7/2`,

since `P` and the zero section are disjoint. Every nonzero section has height
at least `7/2` (its zero-section intersection is nonnegative and the only
reducible-fiber correction is at most `1/2`). Thus `P` is primitive in the
Mordell-Weil group and there is no nonzero torsion. The frozen
`rank_Q T(S0)=18` gives `rho(S0)=4`; Shioda--Tate then gives Mordell-Weil
rank one. The elliptic Neron--Severi discriminant formula yields

`|disc NS(S0)| = disc(U) * disc(A1) * <P,P> = 1 * 2 * (7/2) = 7`.

The Neron--Severi lattice is primitive in the unimodular K3 lattice, so
`|disc T(S0)_Z|=|disc NS(S0)|=7`.

## Integral `O_F` action

Let `rho: tilde(E_a) -> E_a` be the degree-two quotient in the
van Geemen--Schutt construction, with involution `tau` and order-seven
rotation `sigma`. Define `Z_1` to be the reduced image of
`Graph(sigma)` under `rho x rho`. This map is generically one-to-one on the
graph: the two points `v` and `tau(v)` over a generic first coordinate give
second coordinates `rho(sigma(v))` and `rho(sigma^{-1}(v))`, which are
distinct generically. Thus `Z_1` is an integral algebraic correspondence.
Its transpose is itself because `tau sigma tau=sigma^{-1}` identifies the
images of the two inverse-rotation graphs.

For the quotient pullback `rho^*`, the projection formula gives, on the
`tau`-invariant transcendental subspace,

`rho^* Z_{1*} = (sigma^* + (sigma^{-1})^*) rho^*`.

Indeed `rho^*rho_* = 1+tau^*`, and `tau sigma=sigma^{-1}tau` supplies the
inverse-rotation term. Therefore the action of this integral cycle on
`T(E_a)_Q` is conjugate to `sigma^* + (sigma^{-1})^*`, namely
`theta=zeta_7+zeta_7^{-1}`. The source proves that this operator generates
the cubic field on the transcendental Hodge structure. Its cycle action is
integral on `H^2(Z)`; self-transpose symmetry and preservation of algebraic
classes imply that it preserves the primitive integral transcendental
lattice. Since `O_F=Z[theta]`, this supplies an integral `O_F`-action on the
exact fixed `T(S0)_Z`.

The equation-level identification with the `n=7,a=1` member and the
correspondence construction are recorded in the existing
`2026-12-12-dickson-half-spin-vgs-fixed-model-binding.md`. The local
calculation above binds the integral lattice data to the stipulated fixed
fiber rather than importing the very-general discriminant from the separate
external reference #140 source family.

## Consequence and scope

The fixed target now satisfies the relevant external reference #141 Corollary 4.5
input: `rho=4`, an integral `O_F`-action, and `|disc T_Z|=7`. Accordingly,
the paper's rho=4 local embedding condition is met for this target. If the
separate full-endomorphism hypothesis `End_HS(T)=F` is also established, its
stated consequences give HC for powers `S0^n` with `n<6` (and the specified
Hilbert-scheme products).

This does not give the missing class in
`H^4(S0 x A_+ x A_-, Q)`, does not construct
`Gamma in CH^2(S0 x C_+ x C_-)_Q`, and does not prove nonzero projection to
`W`. G3/G4 remain `OPEN`; the full half-spin goal remains active.

## Sources and provenance

- van Geemen--Schuett, *On families of K3 surfaces with real multiplication*,
  §§4.7--4.8, §5.4, especially Proposition 4.6 and the graph-cycle
  construction: https://doi.org/10.1017/fms.2024.146
- external reference #141, Theorem B and Corollary 4.5, for the rho=4 integral-action
  criterion: [非公開の参照先は省略]
- Existing fixed-model binding:
  `math/hodge/dickson-half-spin/reports/2026-12-12-dickson-half-spin-vgs-fixed-model-binding.md`.

This is a bounded theoretical derivation; no Lean, CAS, or heavy computation
was run. The withdrawn OpenAI paper is not used. The persistent Goal's
internal workspace review attempt remains consumed as `FAILED_UNCONFIRMED` and was not
retried. No other research lane was modified.
