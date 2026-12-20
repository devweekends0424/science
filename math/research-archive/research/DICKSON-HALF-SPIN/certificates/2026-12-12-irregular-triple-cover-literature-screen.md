# DICKSON-HALF-SPIN / literature screen: irregular triple covers of K3 surfaces

Status: one published explicit irregular-cover construction is not a producer for the fixed target; the general triple-cover route remains open.

## Source result inspected

Alice Garbagnati and Matteo Penegini's *Triple covers of K3 surfaces* (Nagoya Mathematical Journal 248 (2022), Cambridge journal page) constructs explicit irregular Galois triple covers in Theorems 4.16 and 4.17. Theorem 4.16 assumes a K3 surface (S_{16}) with (NS(S_{16})\simeq R'_{16}), a rank-16 lattice, and branches along a genus-4 curve plus 15 disjoint rational curves. Its minimal cover has
\[
p_g=6,\qquad q=1,\qquad K^2=18.
\]
The article also notes that base changes of elliptically fibered K3 surfaces along nonrational base curves can be irregular of Kodaira dimension one.

Primary source: https://www.cambridge.org/core/journals/nagoya-mathematical-journal/article/triple-covers-of-k3-surfaces/503DD5B819E0D2DB94AF8CA7156BBDC6

## Fixed-target mismatch

The fixed input stipulates (\dim_{\mathbb Q}T(S_0)=18). For a complex K3 surface, (b_2=22), so this gives \(\rho(S_0)=22-18=4\). It cannot be the (S_{16}) of Theorem 4.16, whose Neron-Severi lattice has rank 16.

Independently, the displayed cover has (q=1). Any producer surface mapping dominantly and generically finitely to (C_+\times C_-) must have
\[
q(D)\ge g(C_+)+g(C_-).
\]
Under the conditional half-spin carrier premise, the right side is at least 24. Thus this explicit example does not supply the required producer even before its source-target model mismatch is considered.

The article's elliptic-base-change examples do not bypass the existing fixed-fibration obstruction: a finite base change of the fixed genus-three fibration cannot map dominantly to the two high-genus carriers. The latter fact is recorded in the candidate-specific genus-three base-change certificate.

## Scope

This audit excludes only the cited explicit (S_{16}) cover as a direct fixed-(S_0) producer and rules out transferring its (q=1) surface unchanged to the carrier product. It does not rule out other triple-cover data on (S_0), non-Galois covers, other branch lattices, or composite covers with larger irregularity. It makes no claim that such alternatives exist.

The exact unresolved construction is still a smooth surface with maps generically finite to the fixed (S_0) and to the compatible high-genus carrier product, followed by a nonzero fixed half-spin trace.

## Evidence boundary

- The numerical and lattice claims above are read from Theorem 4.16 of the cited source.
- The fixed (\rho(S_0)=4) follows conditionally from the stipulated K3 transcendental rank 18 and (b_2=22).
- The necessary (q(D)\ge g(C_+)+g(C_-)) is the trace-injectivity argument already recorded in the carrier-bound certificate.

internal workspace review remains FAILED_UNCONFIRMED; the persistent-task attempt was already consumed and not repeated. No computation or Lean run was performed. No fixed surface or research lane was changed.
