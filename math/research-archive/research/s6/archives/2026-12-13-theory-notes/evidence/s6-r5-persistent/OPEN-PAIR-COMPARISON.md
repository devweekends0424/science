# S⁶ U_m: same-open-pair fibre and boundary costalk

Paper proof in the constructible derived category (e.g. complex topology,
rational coefficients). This does not produce an R5 Chow class or identify a
tubular projection support complex by notation.

Let k:U→X₀ be the inclusion of the chosen open-pair member, V the actual
coefficient object on X₀, and Q=Fib(V→Rk_*k^{-1}V) with its adjunction unit.
For an open compactification j:X₀→X and closed embedding i:F→X of the
closure of U, with j_F:U→F, the relative object in the Dec 11 report is
C_X=Fib(Rj_*V→Ri_*Rj_{F*}k^{-1}V). Its arrow is the map induced by
restriction; ensure this at the chain/functor level rather than identifying
only the two objects.

The right leg is R(jk)_*k^{-1}V by j k=i j_F and derived direct-image
composition; this identifies the arrow with application of Rj_* to the
unit defining Q. The derived right adjoint Rj_* preserves fibers, so
C_X ≃ Rj_*Q. In another compactification Y with open j′ and a map ρ:Y→X
equal to identity over the open pair (ρj′=j), the same argument gives
Rρ_* C_Y ≃ Rρ_*Rj′_*Q ≃ Rj_*Q ≃ C_X. These are equivalences of relative
objects and comparison maps, not merely equality of global dimensions.
Properness is not needed for this composition; if ρ is proper it gives the
additional stalk formula C_{X,x} ≃ RΓ(ρ^{-1}(x),C_Y|ρ^{-1}(x)).
It does not identify C_{X,x} with any single stalk of C_Y.

Let b:X\X₀→X be the closed complement. In the localization triangle for
C_X=Rj_*Q, the unit C_X→Rj_*j^*C_X is an isomorphism by full faithfulness.
Thus b^! C_X=0. Consequently any locally closed boundary stratum inclusion
h=b∘h′ has h^! C_X=(h′)^!b^!C_X=0. The support cohomology on such a closed
subset is zero; this is not vanishing of the ordinary boundary stalk or
of all boundary restriction/generization maps. In the example
j:C*→C, K=Q_C*, the origin stalk of Rj_*K has cohomology Q in degrees 0,1
(the punctured disk retracts to a circle), whereas the origin costalk is
zero. Thus nonzero ordinary stalks and zero costalks are compatible.

Pointer: s6/reports/2026-12-11-s6-um-common-resolution-relative-pair-bridge.md,
definitions and sheaf comparison. This proof adds the missing functorial
unit check, conditional on precisely that definition for both carriers.
Normal-crossing meridian blocks and individual exceptional stalks still
require their maps and cohomology of the whole proper fiber. Do not
apply this to a different pushforward along a tubular projection or to
a sheaf on the section without proving a comparison.
