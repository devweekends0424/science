# S6 research / research run — first construction pass

Requested one research run subagent with persistent reasoning. Parent
independently checked the discriminant, monodromy signs, Gauss element
and the failure of the naive deformation. No source/Goal change, new Codex
job, paid API, Lean, CAS, or N9 replay. Python check of a group-algebra
identity and a few integers is separate from a theorem.

Main result: conditional quadratic field-of-definition and one-slot twist
criterion in R5-QUADRATIC-TWIST-REVIEW.md. In particular, if a positive
complex witness exists, one exists over L=Q(√−145551) on the untwisted
fixed product, and none can be defined over a number field not containing
L, under the same projectors and RM hypotheses. On the Q-defined twisted
product the single invariant line is the positive target. This is not
a cycle construction on u=1.

Explicit positive algebraic cycle on the u=0 start fiber and a limited
failure of the most direct deformation are in R5-CM-START-FAMILY.md.
Remaining acceptance: an actual relative algebraic cycle on the stated
orientation cover whose start pairing is nonzero and persists by proper
specialization to u=1; or a direct Q-defined cycle on the one-slot twisted
u=1 product with verified nonzero projection. A flat Hodge class is not
the producer. R5 fixed positive witness remains 0/1; S6 research OPEN.

Additional independent paper screens OPEN-PAIR-COMPARISON and
DIHEDRAL-DONOR-SCREEN are distinct from the twist/transport result.
The first applies only to the same-open relative sheaf, not all tubular
support complexes. The second rules out rank below eight for a dihedral
half-spin donor with a pure compact-place block; not a universal
obstruction to R5.

References used in the proof: Picard–Lefschetz reflection in [SGA7 XV §3,
Thm 3.4](https://grothendiecksga.com/read/sga7/en/15-3.html); algebraic RM and
the VGS correspondence [van Geemen–Schütt §§4.7–4.8](https://doi.org/10.1017/fms.2024.146).
See also prior S6 final structural reduction synthesis, the fixed degree-14
curve signature exclusion, and the S6 fixed-model/source audits for remaining
premises. The operational Codex BLOCKED status was not modified.

## Formal lift and finite-order algebraic representatives

Subject to the same model and relative-E bindings, R5-FORMAL-LIFT.md
applies Bloch–Esnault–Kerz Theorem 1.2 / Remark 1.3 to the explicit Gauss
start cycle. A compatible rational pro-K₀ class exists; this is not
Grothendieck existence for a compatible family of bundles. The
determinantal construction in R5-FINITE-ORDER-SUBSCHEMES.md additionally
gives smooth codimension-six subschemes at every finite order, with
nonzero projected special class. The choices need not be compatible.
A uniform degree/regularity bound for witnesses of arbitrarily high
order, or direct algebraization of the class up to its special
cohomological Chern character, would finish this variational path.
Neither is proved; there is no u=1 positive cycle or R5 status change.
