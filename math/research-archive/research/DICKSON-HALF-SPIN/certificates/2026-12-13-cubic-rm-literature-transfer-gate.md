# DICKSON-HALF-SPIN / cubic RM literature-transfer gate

Status: the inspected published Kuga–Satake and Hodge-similarity results do
not provide the required external cycle for the fixed Dickson surface. In
particular, the available degree-two real-multiplication algebraicity theorem
does not apply to the cubic field here. This closes only that literature
shortcut; the fixed-target algebraic cycle remains open.

## Fixed target and missing class

The fixed target has `rank_Q T(S0)=18`, `E=Q(zeta_7+zeta_7^-1)` of degree
three, and `rank_E T(S0)=6`. Under the conditional half-spin package, the
required class is

`alpha_spin in H^4(S0 x A_+ x A_-,Q) intersect H^{2,2}`,

with nonzero projection to the prescribed mixed/equalizer component. The
Lane A carrier construction transfers such a cycle between abstract abelian
carriers and curves, but does not construct `alpha_spin`.

## Literature applicability checks

1. Van Geemen, *Real multiplication on K3 surfaces and Kuga–Satake
   varieties* (2008), §5.8 discusses cubic real multiplication and the
   associated Kuga–Satake representation. Its displayed cubic example is a
   rank-nine K3-type Hodge structure with special Mumford–Tate group
   `SO(3)^3`; it is not the fixed rank-18 object. Section 7 identifies the
   Kuga–Satake class as the remaining Hodge-conjecture problem in general.
   Section 7.8 also says algebraicity of the real-polarization twists remains
   an open problem there. None of those statements constructs a cycle on this
   fixed `S0 x A_+ x A_-`.

2. Floccari, *Hodge similarities, algebraic classes, and Kuga–Satake
   varieties* (2023), Theorem 0.1 proves algebraicity of `sqrt(p)` for
   specified K3 families with end field containing `Q(sqrt(p))`, for
   `p=2,3`, under a symplectic-automorphism/Hodge-isometry hypothesis. Its
   real multiplication field is quadratic. The fixed Dickson end field is
   cubic, so the theorem's field and geometric hypotheses do not match.

3. The conditional split-spin/Clifford representation and the algebraic
   action of `E` on `T(S0)` concern internal endomorphisms of `T(S0)`. They do
   not supply the mixed correspondence to `H^1(A_+) tensor H^1(A_-)`.
   Replacing that missing map by the abstract Hodge isomorphism would assume
   the algebraicity being sought.

The 2026 withdrawn OpenAI theorem is not used. This is a bounded source check,
not a claim that no later or different theorem can apply.

## Gate effect

- `G2`: the reconstructed cohomological internal split report remains a
  separate candidate result, with its stated model and normalization
  conditions.
- `G3`: no external algebraic cycle was obtained from these literature
  results; remains `OPEN`.
- `G4`: Hodge-level projected nonzero does not establish nonzero projection
  of an algebraic cycle; remains `OPEN`.
- `G5`: fixed curve transport remains conditional on an actual G3 cycle.

The next concrete obligation is still to construct one algebraic
correspondence representing `alpha_spin` on the fixed target, or a geometric
producer whose cycle class projects to it. No replacement curve or surface
was introduced. No Hodge-S2, S6 research, support-complex, or a separate project files or
Goals were changed. No computation or Lean run was performed; internal workspace review
remains consumed and was not retried.

## Primary sources

- B. van Geemen, “Real multiplication on K3 surfaces and Kuga–Satake
  varieties,” *Michigan Mathematical Journal* 56 (2008), 375–399,
  https://projecteuclid.org/journals/michigan-mathematical-journal/volume-56/issue-2/Real-multiplication-on-K3-surfaces-and-Kuga-Satake-varieties/10.1307/mmj/1224783519
  (especially §§5.8, 7.1, 7.8).
- S. Floccari, “Hodge similarities, algebraic classes, and Kuga–Satake
  varieties,” *Mathematische Zeitschrift* (2023),
  https://link.springer.com/article/10.1007/s00209-023-03390-8
  (Theorem 0.1 and its stated hypotheses).
