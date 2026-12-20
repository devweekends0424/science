# DICKSON-HALF-SPIN / transfer gate for known split non-Galois triple-cover examples

**Track:** `DICKSON-HALF-SPIN / CERTIFICATE-RECONSTRUCTION-001`  
**Status:** the cited standard split non-Galois triple-cover examples do not directly furnish the remaining product-carrier degree-three map to the fixed `S0`. This is a source-specific transfer obstruction, not a nonexistence theorem for all non-Galois triple covers or rational maps.

## Fixed target invariants

The frozen target has `rank_Q T(S0)=18`. For a K3 surface, `b2=22`, so

`rho(S0)=22-rank_Q T(S0)=4`.

The conditional product carriers under discussion have genera at least two
(in the recorded half-spin construction, at least twelve). Therefore their
product `Y=C+×C-` has ample canonical bundle

`K_Y=pr_+^*K_C+ + pr_-^*K_C-`,

and hence `kappa(Y)=2`.

## Comparison with the published examples

Garbagnati--Penegini, *Triple covers of K3 surfaces*, §5 distinguishes
split non-Galois triple covers and gives three examples relevant to transfer:

1. **Section 5.1:** the cited construction has a K3 surface as the minimal
   model of the covering surface. Its Kodaira dimension is zero, so that
   covering surface is not birational to `C+×C-` with both genera at least
   two.
2. **Section 5.2:** the fiber-product construction over an elliptic
   fibration is properly elliptic and has Kodaira dimension one. It also
   has irregularity at least the genus of the covering base curve. It
   cannot be birational to the general-type product carrier, whose
   Kodaira dimension is two.
3. **Section 5.3:** the general-type construction assumes a K3 surface with
   an even set of `k=8` or `16` pairwise disjoint rational curves. Their
   classes have intersection matrix `-2 I_k`, so they span a rank-`k`
   negative-definite sublattice of `NS(S)`. This requires `rho(S)>=8`,
   contrary to `rho(S0)=4`.

Thus none of these three example mechanisms, as stated, identifies its
covering surface birationally with the required high-genus product over the
unchanged fixed target `S0`.

## What this does and does not close

- Direct reuse of the cited §5.1--§5.3 source examples for the required
  product-to-`S0` map: `NOT_APPLICABLE` under the stated hypotheses.
- Arbitrary non-Galois degree-three covers of `S0`: not excluded. The
  paper's examples are not an exhaustive classification of such covers.
- A non-Galois rational map `C+×C- --> S0`, the corresponding square-class
  condition, and the required half-spin/equalizer projection: `OPEN`.
- This does not change the fixed surface, carrier target, or the global
  `G3` objective.

## Provenance

Primary source: Alice Garbagnati and Matteo Penegini, “Triple covers of K3
surfaces,” *Nagoya Mathematical Journal* 248 (2022), especially §5.1--§5.3,
[Cambridge Core](https://www.cambridge.org/core/journals/nagoya-mathematical-journal/article/triple-covers-of-k3-surfaces/503DD5B819E0D2DB94AF8CA7156BBDC6), DOI `10.1017/nmj.2022.15`. Its Theorem 1.1 explicitly includes split non-Galois examples; the exclusions above are obtained by comparing the stated invariants of those particular constructions with the frozen target/carriers.

The computation `rho(S0)=4` uses only the stipulated rank and the K3
identity `b2=22`; independence of the disjoint `(-2)` classes follows from
their diagonal intersection matrix. No cover was constructed, no heavy
computation or Lean run was performed, and no withdrawn OpenAI result was
used. internal workspace review for the persistent Goal was already consumed and was
not repeated. Fixed `S0`, S6 research, support-complex, Hodge-S2, a separate project, and the
active Goal are unchanged.
