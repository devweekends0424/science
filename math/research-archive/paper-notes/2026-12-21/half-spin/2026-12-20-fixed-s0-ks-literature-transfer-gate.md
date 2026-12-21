# Fixed-S0 Kuga-Satake literature transfer gate

**Track:** `DICKSON-HALF-SPIN-MAIN / CERTIFICATE-RECONSTRUCTION-001`\
**Fixed target:** `S0: y^2=x^3+x+1+(x+2)D7(t)`, unchanged.\
**Test pairs:** not used.\
**Status:** `GENERAL_KS_HODGE_CLASS_ONLY / FIXED_S0_ALGEBRAIC_TRANSFER_OPEN`.

## Source findings

Charles--Schnell, *Notes on Absolute Hodge Classes*, Theorem 53 gives the
Kuga--Satake Hodge embedding. Their Theorem 55 proves that this correspondence
is absolute Hodge for every polarized complex K3. The proof reduces to
Kummer surfaces and notes algebraicity in that case; the theorem does not
state algebraicity for every K3. Source: Charles--Schnell PDF, §4.5,
Theorem 55 and its proof, lines 1040--1049 in the HTML/PDF text view:
<https://www.math.ens.psl.eu/~charles/AH.pdf#page=31>.

Floccari--Fu, *Sixfolds of generalized Kummer type and K3 surfaces*, state
that the Kuga--Satake Hodge conjecture is wide open outside known cases,
including K3 surfaces of Picard number at least 17 and two specified
Picard-rank-16 families. Their Theorem 1.3 requires an isometric embedding
of `H^2_tr(S,Q)` into the indicated generalized-Kummer lattice. Source:
Cambridge article, introduction, lines 519--527:
<https://www.cambridge.org/core/journals/compositio-mathematica/article/sixfolds-of-generalized-kummer-type-and-k3-surfaces/F6E8A0F77300183F77DADC8F699B2BAE>.

## Binding to the fixed target

The frozen input is `rank_Q T(S0)=18`, hence `rho(S0)=4`. Therefore the
high-Picard-number cases named by Floccari--Fu do not cover this target. The
rank-18 transcendental space also cannot embed into a rank-seven
generalized-Kummer-three `H^2` lattice, so Theorem 1.3's stated hypothesis
does not apply. No conclusion about all possible Kuga--Satake or other
correspondences follows from this mismatch.

The period-derived half-spin carriers `A1,A2` are specific rank-four `F`
modules with complementary Hodge structures, not the standard Kuga--Satake
abelian variety. Even an algebraic standard Kuga--Satake correspondence on
`S0` would still require algebraic correspondences/projectors to the exact
`A1 x A2` mixed factor and a proof that the resulting action is nonzero.
The existing representation audit supplies only a Hodge morphism for that
factorization, not an algebraic correspondence.

## Gate result

| Requirement | State | Reason |
|---|---|---|
| Standard Kuga--Satake Hodge embedding for fixed `S0` | `MET` as Hodge theory | General K3 construction |
| Its absolute-Hodge status | `MET` | Charles--Schnell Theorem 55 |
| Algebraicity from the cited general theorem | `NOT ESTABLISHED` | Absolute Hodge is weaker than algebraic |
| Transfer of cited high-Picard/specified-family cases to `S0` | `NOT APPLICABLE` | `rho(S0)=4`; lattice-family hypotheses do not match |
| Algebraic projection to exact `A1 x A2` half-spin mixed factor | `OPEN` | Only a Hodge morphism is currently recorded |
| Fixed-target G3 cycle and same-cycle nonzero equalizer | `OPEN` | No qualifying Chow class constructed |

This is a bounded source-scope finding, not a proof that the required cycle
does not exist. No theorem or claim from the withdrawn OpenAI manuscript was
used. No computation, Lean/CAS, Goal mutation, external publication, or
secondary review system retry was performed. The fixed target and other lanes are unchanged.

## Next minimal obligation

Construct either (i) an algebraic correspondence realizing the specific
fixed half-spin map on `S0 x A1 x A2`, or (ii) a concrete algebraic
correspondence to the exact standard Kuga--Satake tensor together with
algebraic transfer projectors to `A1 x A2`. In both cases, evaluate the
required mixed/equalizer component on that same cycle and prove it nonzero.
