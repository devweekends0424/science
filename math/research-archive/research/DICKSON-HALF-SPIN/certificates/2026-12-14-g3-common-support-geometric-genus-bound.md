# Geometric-genus bound for a common G3 support

**Date:** 2026-12-14   
**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** `NECESSARY_SUPPORT_BOUND_STRENGTHENED / G3_OPEN`

## Statement

Let `C+` and `C-` be smooth projective curves of genus 26, let
`B=C+ x C-`, and let `Z` be a smooth projective surface with a dominant
generically finite morphism `g:Z -> B`. Then

```text
q(Z) >= 52,     Albanese-dimension(Z)=2,
chi(omega_Z) >= 0,     p_g(Z) >= 51.
```

More generally, if `g(C_i)>=1`, then

```text
q(Z) >= g(C+)+g(C-),
Albanese-dimension(Z)=2,
p_g(Z) >= g(C+)+g(C-)-1.
```

Consequently, if a codimension-two cycle on `S0 x B` has nonzero action
from `T(S0)` to the mixed `H1(C+) tensor H1(C-)` summand, every selected
dominant support component that can supply that action has a smooth
projective resolution with `p_g>=51` (under the stated genus-26 carrier
hypothesis).

## Proof

Since `g` is generically finite and dominant, pullback
`g^*:H^1(B,Q)->H^1(Z,Q)` is injective: for a generically finite morphism
of degree `d`, `g_*g^*=d id` on rational cohomology. Therefore

```text
dim H^1(Z,Q) >= dim H^1(B,Q)
                 = 2g(C+)+2g(C-) = 104,
```

so `q(Z)=h^{1,0}(Z)>=52`.

The Albanese map of each positive-genus curve has one-dimensional image.
The Albanese image of `B` is their product and has dimension two. The
morphism `g` induces a homomorphism `Alb(Z)->Alb(B)` through which `g`
factors up to translation. Since `g` is dominant, the Albanese image of
`Z` maps onto the two-dimensional Albanese image of `B`. As `Z` is a
surface, its Albanese image has dimension exactly two.

Green--Lazarsfeld generic vanishing gives
`chi(Z,omega_Z)>=0` for a smooth complex projective variety of maximal
Albanese dimension. For a smooth projective surface, Serre duality and
Riemann--Roch give

```text
chi(Z,omega_Z)=chi(Z,O_Z)=1-q(Z)+p_g(Z).
```

Hence `p_g(Z)>=q(Z)-1>=51`. The same argument yields the displayed
variable-genus bound.

For the G3 consequence, apply the existing dominant-support criterion:
a component contributing nontrivially to the mixed summand must dominate
both `S0` and `B`; resolving its normalization gives a smooth projective
surface `Z` with a generically finite morphism to `B`. The preceding
bound applies. It is a necessary invariant only; it does not construct a
support or prove that its push-pull survives the carrier projectors or the
rational `F`-equalizer.

## Scope

- The numerical value `51` assumes both carrier genera equal 26, as in the
  explicit cyclic-14 carrier family. It does not bind a test pair to an
  unspecified fixed carrier pair.
- The bound does not exclude any support: the product `B` itself satisfies
  `q=52`, `p_g=676`.
- This is not a new positive G3 witness and does not change G3/G4 status.
- Fixed `S0`, the Goal, S6 research, support-complex, Hodge-S2, and a separate project are
  unchanged. internal workspace remains `FAILED_UNCONFIRMED`; its allowance for this
  persistent Goal was already consumed and was not retried.

## Dependencies and source

- `certificates/2026-12-14-g3-dominant-support-correspondence-criterion.md`
  supplies the dominant-support condition.
- `certificates/2026-12-13-cyclic14-twisted-two-carriers.md` supplies the
  genus-26 family hypothesis.
- M. Green and R. Lazarsfeld, “Deformation theory, generic vanishing
  theorems, and some conjectures of Enriques, Catanese and Beauville,”
  *Inventiones Mathematicae* 90 (1987), 389–407, Theorem 1 and its
  maximal-Albanese-dimension Euler-characteristic corollary,
  https://doi.org/10.1007/BF01388711.
