# Adjacent K3/real-multiplication preprint: source and scope audit

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Status:** `SOURCE_UNVERIFIED / NO_THEOREM_DEPENDENCY / G3_OPEN`\
**Fixed target:** `S0` unchanged.\
**Purpose:** assess whether this newly surfaced manuscript supplies an
accepted theorem for the fixed half-spin G3 obligation.

## Source identity and provenance

The PDF hosted at
`https://hexagonmath.org/pdf/2612.03732v1` presents the title *Hodge and
Tate Classes on Products of K3 Surfaces and Abelian Varieties with Real
Multiplication*, names Santiago Pineda Montoya, and gives the date
17 December 2026. These are statements made by the hosted PDF; this audit
does not independently verify authorship, version history, or the claimed
companion archive.

The path suffix resembles an arXiv identifier, but the official arXiv
record for `2612.03732` is instead *AdaVGGT: Self-Supervised Test-Time
Adaptation of VGGT*, in computer vision, submitted 2 December 2026. Thus the
Hexagon PDF must not be treated as an arXiv version under that identifier.

The PDF's own provenance statement says that OpenAI ChatGPT and Codex
assisted with arguments, references, and manuscript preparation, and that
there was no independent verification of the full proofs or human review of
the draft. Its references include an OpenAI preprint titled *The rational
Hodge conjecture for products of K3 surfaces* and label that item a
withdrawal notice; it also cites other OpenAI preprints. This lane's source
gate excludes the withdrawn theorem. No claim from this manuscript or its
OpenAI references is used in the present work.

## Exact theorem-scope comparison

The manuscript states Theorem A for an `admissible` abelian factor whose
simple factors have totally real endomorphism field of degree equal to
their dimension. Theorem B says that if a simple Hodge-group ideal shared
with such a factor acts nontrivially on `T(S)`, then the factor has
dimension two, `rho(S)=18`, and `T(S)` is rationally algebraically
correspondent to its abelian-surface transcendental space.

For the frozen target, `rank_Q T(S0)=18` gives `rho(S0)=4`, so Theorem B's
conclusion `rho(S)=18` cannot describe `S0` if the theorem is correct.
This does not contradict the theorem: its nontrivial shared-ideal
hypothesis and admissible-factor hypotheses are narrower. The
period-defined half-spin carriers in the current lane have dimension 12
and carry an action of the CM field `F=Q(zeta_7)`. The current records do
not establish that they are admissible factors with totally real
endomorphism field of degree 12. Theorem A therefore cannot be applied to
them from the available inputs.

Theorem A is also an equivalence of full Hodge-conjecture assertions for
products. It does not provide the specific cycle
`Gamma in CH^2(S0 x A1 x A2)_Q`, its nonzero mixed action, or the prescribed
algebraic equalizer projection. The manuscript's separate Floccari
application invokes the condition
`(T(S),q_S) -> U^3 + <-a>` and says this condition always holds for
`rho(S)>=17`. The frozen `S0` has `rho=4`, so that automatic case does not
apply; the manuscript supplies no explicit embedding for this `S0`. The
earlier Floccari sixfold result concerns families of Picard rank 16, also
not this target. No transfer to this `S0` is supplied.

| Question | Result |
|---|---|
| Is this verified as an arXiv paper at the URL-like identifier? | `NO`: official arXiv ID resolves to unrelated CS paper |
| Are its proofs independently verified / human reviewed per its own statement? | `NO` |
| Is any theorem from the withdrawn OpenAI paper used? | `NO` |
| Does Theorem A cover the current dimension-12 CM-field half-spin carriers on known inputs? | `NO / HYPOTHESES NOT ESTABLISHED` |
| Does Theorem B produce the required fixed `S0` G3 cycle? | `NO` |
| G3/G4 state | `OPEN` |

## Source links and evidence

- Hosted manuscript and its provenance statement:
  https://hexagonmath.org/pdf/2612.03732v1
- Official arXiv record for identifier `2612.03732` (unrelated computer
  vision title and authors): https://arxiv.org/abs/2612.03732
- Existing fixed-target input: `[internal reference omitted]`
- Existing fixed half-spin carrier scope:
  `[internal reference omitted]`

No Goal mutation, secondary review system retry, heavy computation, Lean/CAS, or external
publication was performed. The fixed target and all adjacent lanes are
unchanged. The persistent Goal remains active; this source audit adds no
positive G3/G4 witness.
