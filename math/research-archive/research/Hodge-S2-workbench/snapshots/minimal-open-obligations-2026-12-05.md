# Hodge-S2 S² — minimal open obligations after reduction audit

The target is the rational codimension-2 Hodge conjecture for the named fixed `S₀×S₀` candidate. Written explicitly, for the cycle-class map

`cl₂ : CH²(S₀×S₀) ⊗ ℚ → H⁴(S₀×S₀, ℚ)`,

prove `H⁴(S₀×S₀, ℚ) ∩ H^{2,2}(S₀×S₀) ⊆ im(cl₂)` for this exact `S₀`, with every geometric model and correspondence bound to that same object. This project-level proposition is **OPEN**. The table separates exact mathematical subclaims from the object/data bindings needed to use them in that target.

| ID | Exact obligation / theorem target | Premises and dependencies | Evidence/status | Lean / source status | Removable dependency or next reduction |
|---|---|---|---|---|---|
| O-01 | **History identity:** identify the exact fixed S² model and theorem statement used by LV.1–346, with dated assumptions and corrections. | Original thread turns, attachments, Checkpoint 003/004, repo versions. | Partial reconstruction; full LV transcript unavailable. | Not a Lean target. | Recover source/turn export first; do not infer chronology from summary. |
| O-02 | **Dickson count theorem:** for `q=5⁹`, image size 1,116,071 and image Frobenius orbit count 124,027 with the stated weight classes/intersections. | Cyclic split/nonsplit 7th-power map, exceptional ±2 handling, subfield intersections, Burnside. | Ordinary group count and arithmetic audit reported PASS. | General classification/selected lemmas exist; no new compile. | Keep as theorem-derived count; do not regenerate all field elements merely to reprove this count. |
| O-03 | **Certificate-to-arithmetic sum:** the exact 124,027 certificate rows are canonical, disjoint, complete, and encode the exact `w(u)r(u)` terms so the total parity is 1. | O-02 count; every witness, orbit key/length, weight, cubic root count, subtotal, parser-to-Lean binding. | Historical v3 verifier `ARITHMETIC_PARITY_PASS`; source/process binding partial; current full Lean family binding OPEN. | Small-field tests and partial row/subtotal Lean results exist; 124,027-row theorem not established in current audit. | Prefer a compact structural parity lemma if it proves the whole weighted sum, eliminating the large row family. Otherwise formalize one typed row structure and bind the parser output. |
| O-04 | **N9 recursive decomposition:** prove `Z₉=Z₃+9B₉` and `B₉ mod2=0` with all degree-1/3 x-orbits, degree-9 x-orbits, low-image corrections, exceptional values and `x=-2` accounted. | `R(x)` subfield compatibility; `w₉=w₃` on `F₁₂₅`; Frobenius invariance; orbit coverage; `m₉(U)w₉(u_U)` multiplicities. | `124,088` evenness is reported computation; structural proof open. | Generic root/gcd/matrix lemmas exist conditionally; no bound all-orbit structural proof. | Pair x-orbits or image fibers by a proved involution preserving full multiplicity. Show it cancels the low-image correction too. If impossible, retain certificate route; don’t count `w`-only orbits. |
| O-05 | **Root-count bridge:** for each relevant cubic, identify distinct-root count with `deg gcd(f_u,X^q-X)` and multiplication-kernel dimension; reduce parity to a determinant predicate only on the separable branch. | `deg f<q`; quotient-ring linear map; separability for the determinant shortcut; explicit `u=1` exception. | Ordinary identity; local Lean reports for universal/conditional propositions and `u=1` two-root case. | Saved compile receipts reported, not rerun here; row-to-source binding remains open. | Use kernel dimension directly for all parameters; this removes the separate separability premise at a small matrix/nullity cost. |
| O-06 | **Displayed-model parity:** identify the full weighted arithmetic sum with `#X(F₅⁹) mod2` for the explicitly displayed resolved model, including infinity fiber `2q+1`. | Follow-ups 276/279/280: stated global gluing/model, finite-fiber point formula, resolved boundary, root-count parity identity; arithmetic value from follow-ups 537/559 under the accepted normal-run contract. | `PROVED_BY_ORDINARY_ARGUMENT_COMPOSITION` for the displayed model; not Lean-verified and not an unconditional identification with fixed Hodge target `S₀`. | The arithmetic/geometry composition is ordinary proof; fixed-object and Frobenius/divisor bindings remain separate. | Do not recompute the boundary or point parity. Bind this displayed model and its special-fiber Frobenius to the exact fixed `S₀` and candidate-theorem inputs. |
| O-07 | **Trace/degree reduction:** derive degree-18 residual Frobenius polynomial from actual point counts and four divisor eigenvalues, then prove it is `F(T³)` with `deg F=6`. | Smooth proper K3; same-model Frobenius; divisor-stable 4-space; rank 18; exact trace inputs; Poincaré reciprocity and sign; normalization. | Degree-18-to-6 coefficient derivation is conditional; the `u²+u+1` factor idea was rejected (remainder 19/5). | Lean arithmetic identities are distinct from geometric producer; selected-model binding open. | Picard one-bit selector can avoid the full ninth scalar if its three-candidate theorem is fully bound. Do not demand full Newton p₉ on that route. |
| O-08 | **Picard and endomorphism case split:** prove `ρ(S₀)=4`, `dim_Q T=18`, and discharge totally-real/CM cases with exact Charles/VGS/Ramón-Marí/Buskin applicability. | Four actual divisors; Tate/Frobenius root-of-unity criterion; specialization; Zarhin; VGS cyclic-input-K3 premise and conditional n=7,a=1 action; characteristic-zero S₀ transport by relative-minimal uniqueness; Charles odd-dimension branch; CM theorem premises. | Archive presents a chain; later status/audits mark model and divisor bindings open. Charles is not a blanket oddness theorem. | Conditional arithmetic/linear-algebra lemmas exist; ordinary geometry and source theorem application are not end-to-end Lean. | Avoid proving exact field equality if an accepted weaker correspondence-span statement suffices. Identify the precise target cycle span first. |
| O-09 | **Cycle-class/Künneth target:** show every rational `(2,2)` class on the fixed `S₀×S₀` is in the cycle-class image. | Decomposition of `H⁴`; algebraic divisor products; mixed-piece vanishing; algebraicity of the full `End_Hdg(T)` contribution; same fixed product. | OPEN in current `STATUS.md` and audits; archived certificate asserts closure but is under reconciliation. | No end-to-end Lean theorem. | Minimize to a typed surjectivity/span statement for the remaining `T⊗T` Hodge summand; do not restate the whole conjecture as a premise. |

### 2026-12-05 VGS transport boundary

The characteristic-zero fixed-`S₀` model transport for the VGS `n=7,a=1` graph cycle is a source-backed conditional argument: the current selected-target document readback gives the matching equation/model interpretation, and relative-minimal-model uniqueness transports the cycle once the VGS cyclic input-K3 condition holds. Do not count this as an independent open equation/model mismatch. O-08 remains OPEN because the cyclic input-K3 derivation is pending independent acceptance, and the exact same-object Hodge action/Künneth/cycle-class adapters and arithmetic integral/special-fiber/Frobenius bindings remain unclosed. Current-document readback had no revision ID; the previously pinned revision refetch returned 404. No Lean verification or status promotion follows.

## Evidence and effort metrics

- **Lean code amount:** `UNKNOWN` as a comparable before/after measurement. Existing files cover separate propositions; no normalized code-size audit was done here.
- **Generated data:** the N9 certificate is reported to contain 124,027 image-orbit rows. Its byte size was not measured in this audit. The 124,088 count belongs to a different reported x-orbit table.
- **Dependency count:** the curated archive has 34 TL entries, but this is not the size of a minimal proof dependency closure. The actual minimal closure remains unknown while O-06/O-08/O-09 are unresolved.
- **Verification time:** a historical v3 arithmetic parity verifier receipt reports 396.214 seconds. This was not rerun here and must not be compared directly with Lean compile times or unrelated C++ runs.

## Minimal-core conclusion

The smallest plausible remaining N9 route uses the already accepted aggregate `A9=1` bit and the conditional candidate selector, then binds their premises to fixed `S0`. A structural proof of the full weighted N9 parity is an optional independent replacement, not the current blocker. The displayed model’s arithmetic-to-point-parity bridge is already recorded as an ordinary proof; do not count it as an open calculation. Neither route closes the Picard/Hodge/cycle-class chain without the fixed-object bindings and O-08/O-09. There is no accepted basis to claim a completed proof or assign a formal completion percentage.

## 2026-12-04 — real-branch cubic-field producer narrowed

For O-08's totally-real Charles branch, isolate only the conditional premise
that `E=End_Hdg(T(S₀))` is a totally real field. Together with the
selected-`S₀` VGS Hodge-line eigenpair `Aω=θω`, the irreducible cubic minimal
polynomial argument gives `Q(θ)↪E` and `3 | [E:Q]`. This producer does not
need to import the later number-field, good-place, Picard, or Charles
hypotheses. The global CM/real case-composition still requires Zarhin unless
both implications are closed independently. Same-object transport and all
downstream Charles/good-place/Picard and Hodge-target obligations remain
open. Conditional paper-level graph edge only; no Lean/test/computation or
status promotion.

## 2026-12-02 correction — do not reopen the conditional candidate proof

Correction to the correction: the displayed-model parity bridge is also already
proved by ordinary argument composition in follow-ups 276/279/280, including
the `2q+1` boundary, and the arithmetic `A9=1` input is accepted under the
follow-ups 537/559 normal-execution contract. Therefore that parity conversion
is not an open obligation for the displayed model. What remains open is its
binding to fixed `S0` and the Frobenius/divisor premises of the conditional
selector.

O-07's final sentence and the reported follow-ups 217/378/444/373 together
mean the `{5,-2,0}` candidate exhaustion and odd-parity `K=5` selector are
already recorded as conditional results. The arithmetic bit `A9=1` is also
accepted under the recorded normal-execution contract (not freshly rerun); it
is the weighted `w(u)r(u)` statistic. Thus the unresolved work is not a fresh
124,027-row run or a new Boolean selector. It is discharge and same-object
binding of the selector's premises: exact first-eight residual traces, the
smooth proper model and its Frobenius, the four divisor eigenspace/rank-18
complement, and the identity of the proved displayed model with the fixed
`S0`. The downstream real/CM theorem
application, correspondence span, and Kunneth/cycle-class inclusion remain
separate OPEN obligations. Keep Hodge-S2 OPEN (0/7).

## 2026-12-03 recursive endpoint audit — parity-only N9 to Charles

For the Picard/Charles branch, the minimal recorded logical input is the
full weighted N9 bit `A9=Σ_O |O|w(u_O)r(u_O)=1 (mod 2)`, transported through
the displayed-model point-count identity and resolved `2q+1` boundary to odd
residual trace `s9`. Do not replace this with the parity of the number of
odd-weight orbits. Under the same-operator Newton, degree-18 integral
polynomial, Poincaré reciprocal/sign, normalization, and scale premises, the
FU534/FU557 conditional argument excludes residual eigenvalues `5ζ` for
roots of unity `ζ`. Together with Tate and four actual independent divisor
classes this conditionally gives special-fiber Picard rank at most four;
same-object good-reduction specialization and the generic divisor lower bound
then give `ρ(S₀)=4`, `dim T=18`. Charles Theorem 1(2) excludes only the
totally-real degree-six field branch after additionally binding the VGS cubic
field inclusion. The CM/Ramón-Marí branch and the cycle-class endpoint remain
separate and open.

The endpoint route no longer requires a full integer `s9`, nor the reported
`{5,−2,0}` candidate exhaustion and `K=5` selector. It does still require the
polynomial/normalization producer. A further coefficient-contract reduction
can replace exact `s3,s6` with the separate congruences recorded above, but
there is no demonstrated cheaper selected-object producer for those residues.
The finite-fiber congruence targets remain unproduced and are not a geometric
point count. The selected model/Frobenius/divisor bindings are the current
join, not a need to repeat arithmetic or reprove the conditional consumer.

No new computation, Lean execution, or test was performed; this is a
dependency-graph and conditional-theorem-interface reduction only. Hodge-S2
remains OPEN (0/7).

## Exact next typed interface — Attempt1 same-object producer

The smallest actionable join is not a new proof of the orthogonal trace split.
Science's saved Attempt1 source
`results/2026-11-09-same-x-h2-trace-contract/attempt1/source/SameXH2TraceContractThread20261109.lean`
contains the abstract consumer
`pointCount_to_same_object_orthogonal_trace`. The read-only premise crosswalk
`reports/2026-11-19-attempt1-followup993-premise-crosswalk-2346JST.md`
records that no accepted selected-scheme term instantiates its caller fields.

The missing object must supply one and the same `x : X` and the following typed
data on that carrier:

- `H2Et x` with its characteristic-zero coefficient field, module, and actual
  untwisted geometric Frobenius operator `Phi`;
- `pointCount x n` and `q n = 5^n`, with `hCount` identifying
  `trace (Phi^n)` with `pointCount x n - 1 - q^2` for every required `n`;
- four named divisors in the required `Fin 4` order, their `cycleClass` map,
  and the reported Gram matrix (determinant `-7`);
- `hEquivariant` and `hFixed` with the chosen Tate-twist convention, plus
  `hSim` for the pairing and Frobenius similitude.

The report says Follow-up 993 proves the mathematical implication after these
premises and the displayed-model/count contract are assumed; Attempt1 compiles
only the abstract implication. The missing producer must bind the actual
selected `X/F5`, projective point convention and saved counts, the same
`H2_et(Xbar,Q_l)`, geometric Frobenius, and those same four divisor classes.
Separate coefficient identities, count formulas, conditional specialization,
or a `ρ=4` conclusion do not fill this single-carrier tuple by resemblance.
The current task has not run Lean and has not constructed that term. The next
reduction is to supply and review this exact producer or prove a smaller
producer lemma consumed by its fields; do not repeat the accepted trace-split
theorem.

## 2026-12-02 recursive contraction — FU534 alternative to the K selector

The smallest conditional N9 branch for the Picard upper bound is the existing
FU534/FU557 odd-`s₉` root-of-unity exclusion, not necessarily the
`{5,−2,0}` candidate exhaustion followed by `K=5`. Given the exact full
first-eight residual traces `(0,0,225,0,0,35625,0,0)`, an integral degree-18
residual characteristic polynomial for the same operator, its Poincaré
reciprocal/sign relation and FU534 normalization, the identity
`s₉=3,375,000−9b₉` makes odd `s₉` imply odd `b₉`; FU534 then excludes every
residual eigenvalue `5ζ` with `ζ` a root of unity. This uses only the N9
parity bit and bypasses candidate enumeration for the Tate/Picard upper-bound
branch. It does not prove those premises for the selected `S₀`, nor close the
four-divisor lower bound, endomorphism/correspondence span, or cycle-class
endpoint. The K selector remains available when its parameter itself is a
consumer. This is an ordinary conditional reduction; no fresh Lean build or
arithmetic replay was performed.

### Precision correction — preserve FU557's explicit scale premise

The FU534/FU557 branch still requires the same-polynomial rational scaling
`b₉ = 5⁸ k` and the normalized `R_k` root equation. The integrality of `k`
is derived only inside the hypothetical-root argument; the scale itself is
not derived by that theorem. Therefore the reduction removes candidate
enumeration and the full integer `s₉` input, but it does not remove the need
to construct the degree-18 polynomial and prove its Poincaré normalization
and scale for the selected Frobenius.

### 2026-12-02 further reduction — N3/N6 exact residual values are not the endpoint

For the FU534 parity-only root-exclusion branch, exact residual values
`s₃=225` and `s₆=35625` can be weakened to

```text
s₁=s₂=s₄=s₅=s₇=s₈=0,
s₃ ≡ 225 (mod 750),
s₃²−3s₆ ≡ 56,250 (mod 112,500),
s₉ ≡ 1 (mod 2).
```

Under the same-operator Newton identities and reciprocal normalization, the
first two congruences produce `A=−s₃/75 ∈ ℤ`, `A≡7 mod10`, and
`B=(s₃²−3s₆)/56,250 ∈ ℤ` odd. Newton at 3/6/9 then transfers odd `s₉` to
odd `b₉`; the generalized coefficient argument excludes `5ζ`. The exact
values imply these residues, but no direct selected-model producer for the
weaker congruences is currently recorded. Thus this is a smaller theorem
interface, not yet demonstrated computational or geometric savings; the
same-object trace/Frobenius binding remains OPEN.

### Further arithmetic interface reduction — finite-base pointed residues

Attempt26 records `S₃=350` and `S₆=51250` and uses the formal identity
`Fₙ=q²+q+Sₙ`. With `Cₙ=q²+Sₙ` denoting the affine-chart count and
`Fₙ=Cₙ+q` the finite-base pointed total, hand arithmetic gives
`F₃=16100≡350 (mod 750)` and
`F₆=244207500≡7500 (mod 37500)`. These are consequences of reported saved
sum values, not a fresh run or an independently authenticated computation.
They do not use cohomological `s₃,s₆`, so this arithmetic splice is not
circular with the quotient-trace translation.

This removes the need to state the minimal arithmetic input as exact sum
scalars, but does not show that producing the residues is cheaper. `Fₙ` is
not the affine-chart count `Cₙ`, a scheme-theoretic infinity count, or a point
count already identified with the selected surface. The remaining open work
is to authenticate the saved values/source runtime, bind them to the canonical
`rawCharacterSum`, identify the formal `Fₙ` with the finite count on the same
selected `X`, and establish the resolved-infinity, H², divisor, and Frobenius
interfaces.

A concrete existing-type target is
`Fintype.card (thP4A8_attempt10_pointedFiberPoints (K := GaloisField 5 3)) ≡
350 (mod 750)` and the degree-six analogue congruent to `7,500 mod 37,500`.
Attempt10 supplies the formal pointed-count identity and Attempt30 the
affine-chart sum/raw-sum identity on the same field. Their saved compile
reports are historical, and these bridge lemmas do not identify the formal
added points with actual projective fibers or the selected surface. A separate
arithmetic adapter is also needed to bind this pointed count to Attempt26's
free `finiteFiberCount`/`savedCharacterSum` fields; Attempt26 does not equate
its caller-supplied `savedCharacterSum` with Attempt2's raw sum. Attempt22's
saved successful bridge maps the runtime N3 sum to the canonical field sum,
but does not evaluate it; Attempt23's `native_decide` value theorem has saved
exit 1 and reports a noncomputable dependency/`sorryAx`, while Attempt24 has
saved exit 1 with an empty log (cause UNKNOWN). Therefore no
source/runtime-authenticated producer has been accepted for these exact types,
and no selected-X binding is established.

For N3 specifically, the smallest apparent repair is to make the existing
`Fin 125` runtime square table and character sum computable, evaluate that
code-level sum, then transport it through the saved Attempt22
code-to-canonical-field bridge. Attempt23 failed because the existing sum is
noncomputable; Attempt24's cause is UNKNOWN. This proposal is not implemented
or verified, and does not address N6 or the geometric bindings.

A cross-route producer is also available in principle: reindex `Sₙ` as a sum
over Frobenius orbits in the Dickson image, with each row weighted by
`orbit_length × D₇-preimage_weight × T(u)`, where
`T(u)=Σ_x χ(x³+(u+1)x+2u+1)`. For modulus `m`, each row needs only
`T(u) mod m/gcd(m, orbit_length × weight)`. N3 has a saved exhaustive
27-orbit weight certificate but lacks these rowwise character residues. N6's
saved recount computes 1,510 supported orbit contributions but persists only
the aggregate exact sum, not the rows. This route could replace a full sum
value with a compact residue certificate; those certificates and their
formal/source bindings remain OPEN. Keep `T(u)` distinct from N9's cubic
root count `r(u)`.

### Producer crosswalk — modular finite sums do not close the same-X edge

Attempt9's six zero results are arithmetic theorems on `GaloisField 5 n` for
the designated degrees, while Attempt19/27 still receive six separate
arithmetic-to-geometric-trace equalities. Attempt26 records exact finite
character sums `S₃=350` and `S₆=51,250`; for the FU534 reduced consumer these
can be weakened to `S₃≡350 (mod 750)` and `S₆≡13,750 (mod 37,500)`. Its
count formulas then imply the two required residual-trace congruences only
under the same-X finite-fiber, resolved-infinity, H²-trace, and four-divisor
premises. The N9 parity-to-geometric-residual implication remains separate.
Therefore the true minimum open producer is the same-selected-object package
that binds the six arithmetic zeros, the two modular N3/N6 inputs, and the
N9 parity bit to one Frobenius/H² object. The smaller residues reduce the
consumer contract, but their direct production and geometric bindings are
not established; no computation or Lean run was performed.

The per-orbit `T(u)` producer itself has a further elliptic-curve reduction.
For `E_u: y²=x³+(u+1)x+2u+1`, the discriminant over characteristic five is
`u³−1`; nonsingular rows have `T_d(u)=−a_d`, where `a_d` is the elliptic
Frobenius trace over the orbit representative's minimal field `F_(5^d)`.
For an `F_(5^n)` row with orbit length `d`, obtain `T_n` from
`A₀=2`, `A₁=a_d`, `A_j=a_d A_(j−1)−5^d A_(j−2)`, then `T_n=−A_(n/d)`.
Rows `u³=1` are singular and instead satisfy `T_n(u)=−χ(3r)` when
`x³+(u+1)x+2u+1=(x−r)²(x+2r)`. This reduces proper-subfield rows and
connects the Dickson sum to elliptic-curve traces, but the base traces,
singular-row bindings, residue table, and formal proof remain OPEN.

Read-only refinement from the saved exhaustive F125 orbit certificate:
`fiber_kind` is computed from the same elliptic-family discriminant, and its
only singular image orbit is `u=1`, length 1, weight 7. The singular formula
gives `T₃(1)=1`, so this row contributes exactly 7 and the remaining 26
nonsingular N3 orbit rows need weighted sum `343 mod 750`. For N6 the three
singular inner values are `T₆(1)=−1` and `T₆(u)=1` for the two nontrivial
cube roots, but their individual Dickson weights are not in the saved
aggregate JSON. These are derived/read-back values, not a new computation or
formal proof.

The five length-1 F125 image orbits have saved weights `1,7,4,4,7` at
`u=0,1,2,3,4`. Direct F5 character evaluation plus the elliptic trace lift
gives nonsingular fixed-row contributions `−18,16,72,0`, totaling 70; the
singular `u=1` row contributes 7. Therefore, conditional on the target
`S₃≡350 mod 750`, only the 22 length-3 nonsingular rows remain, with weighted
sum `273 mod 750`. Their coefficients are `3w`, `w∈{1,7}`, so each
`T₃(u_O)` is needed only modulo 250. This narrows the smallest N3 arithmetic
certificate to 22 residues modulo 250; the residues, source certificate
binding in Lean, and same-model trace transport remain OPEN.

Saved `n3-t0.json` / `n3-t0-verifier.json` provide a historical independent
check of the `u=0` row: the verifier reports the unique curve group order 108
over an F125 presentation, hence `T₃(0)=108−126=−18`. The exact N3 aggregate
certificate records `S₃=350` but has no orbitwise decomposition. Neither
artifact closes the other 21 degree-3 rows or the geometric binding.

There is an exact route bridge: for each parameter `t`, the projective cubic
`E_(D₇(t)): y²=x³+(D₇(t)+1)x+2D₇(t)+1` has
`#E_(D₇(t))(F_(5^n))=q+1+T(D₇(t))`. Summing yields
`q(q+1)+Sₙ=Σ_t #E_(D₇(t))(F_(5^n))`, and Frobenius grouping yields the
Dickson-weighted orbit sum. The saved N3 certificate agrees at aggregate
16,100, but its source directly enumerates all `(t,x)` pairs; it does not
verify the 27 group orders separately. The identity connects the routes,
while a reusable orbitwise elliptic certificate remains OPEN.

Additional read-only evidence cross-checks the four nonsingular N3 fixed
rows through saved F_(5^9) elliptic group-order certificates: `u=0,2,3,4`
have orders 1,954,044; 1,951,690; 1,952,208; and 1,953,126. Since
`T₉=−A₉(a₁)` with `A₉(a)=a⁹−45a⁷+675a⁵−3750a³+5625a`, and the Hasse-bounded
`a₁∈[-4,4]` values of `A₉` are distinct, these recover `a₁=−3,−4,3,0` and
lift to the same `T₃=−18,4,18,0` as the F5 hand calculation. The pilot records
report one candidate and verifier `PASS`; they are historical arithmetic
artifacts, not a fresh run or Lean evidence. The 22 degree-3 orbit traces and
same-model geometric bridge remain OPEN.

### N9 one-bit parity normal form — current recursive frontier

For odd `q=5^9`, the pointwise identity
`χ(z) ≡ 1−[z=0] (mod 2)` gives
`Σ_t T(D₇(t)) ≡ 1 + Σ_t r(D₇(t)) (mod 2)`. Since the saved residual
normalization is `s₉=S−q`, the root-sum parity equals `s₉ mod 2`; this fixes
the additive-one/sign boundary explicitly. The weighted certificate formula
is rowwise `ℓ·w·r mod 2`, where `w` is preimage weight and `r` is distinct
cubic-root count; do not call `w` the root contribution.

The saved row histogram gives 124,027 total records. Two rows have even
weight 4, leaving 124,025 potentially active rows. The one singular row has
`r=2`, so its contribution is already zero; the remaining rowwise root/GCD
parity work is 124,024 smooth odd-weight rows. Thus 124,025 and 124,024 are
not competing totals: they count different stages of the reduction. Follow-up
495's Lean row formula is abstract and does not bind all certificate rows to
Lean field elements, exact D7 weights, or a complete orbit partition. The
saved parity bit is recorded arithmetic evidence, not a fresh theorem from
those 124,027 rows.

Recursive route choice: the displayed-model one-bit route can bypass the
auxiliary genus-9 Jacobian `N₆ mod 4` plus rational-2-torsion decomposition
and its 18-dimensional matrix. That is a reduction in dependencies, not an
independent way to evaluate the bit. Minimal unresolved joins remain (a)
certificate/row-family binding or another accepted producer of the same
parity bit and (b) the same selected `S₀`, resolution, `H²_et`, and Frobenius
binding. No recount, Lean run, or test was performed in this turn.

Parity-only row contract: for each complete image-orbit representative `u`,
the summand reduces to `n9ReducibilityBit(u)` except at `u=±2`, where the D7
weight is 4 and the parity contribution is zero. The orbit length need not be
carried as an exact row field because every orbit length divides 9 and is
odd; exact root count and exact weight likewise reduce to parity bits. The
singular `u=1` row is a known zero. This suggests a narrower Lean adapter:
bind the canonical representative list and each decoded polynomial, then
prove the finite XOR of 124,024 smooth-row bits. It does not establish that
the current JSON already has this binding or that the XOR is one. Exact
weights, witnesses, and total mass remain separate certificate-integrity
obligations.

Orbit quotient identity: the reducibility bit is Frobenius-invariant and
every orbit length divides 9, so the XOR over orbit representatives equals
the XOR over all distinct D7-image values. Applying `w(u) mod 2=1` away from
`u=±2` identifies both with the preimage-weighted root-parity sum. Thus
canonical orbit representatives are a data-compression route, not a
mathematical prerequisite; bypassing them requires an accepted global sum
over the larger image (1,116,071 values) or preimage (1,953,125 values).
Follow-up 298's x-membership formulation is another exact route but its
global bit is unevaluated. None currently supplies a smaller accepted
certificate for the value.

Stronger cancellation: the even-weight exceptions `u=±2` have odd cubic
root parity in `F_(5^9)` (`r(2)=1`, `r(−2)=3`), so their unweighted bits
cancel in pairs. Therefore the weighted root-parity total equals the plain
XOR of reducibility bits across all image values, and—because all orbit
lengths are odd—the XOR across all image-orbit representatives. After also
removing the singular `u=1` zero bit and the cancelling `±2` pair, the
remaining payload is still 124,024 reducibility bits, but it no longer
requires any per-row D7 weight, orbit length, or exact root-count field.
The two exceptional-root lemmas and complete representative/JSON binding
remain open as proof obligations; this cancellation has not been
formalized or evaluated here.


## Recursive reduction: image-intersection form (2026-12-02)

The parity bit also has the conditional set form `|I ∩ (J\{1})| mod 2`,
where `I=D₇(F_q)` and `J=U(F_q\{-2})` for
`U(x)=−(x³+x+1)/(x+2)`. This follows from the root-fiber identity,
separability for `u≠1`, and the even root count at the singular value `u=1`.
It removes exact root-count multiplicities from the target statement. The
remaining arithmetic obligation is still the global intersection parity,
with complete source-bound membership for both images; no calculation or
Lean verification of that parity is recorded here.


### Exact formal bridge candidate

Existing Follow-ups 492/493 give the pointwise root-parity/reducibility-bit
theorem and the D7-weighted reducibility-bit sum, but no Lean declaration
currently binds that weighted sum to the unweighted image intersection. The
next narrow target is the modulo-two equality between the weighted sum and
`Fintype.card {u : F9 // (∃ t : F9, Hodge0A.RootParityBridge.dickson7 t=u) ∧ u≠1 ∧ ¬ Irreducible(Hodge0A.Followup486.cubicPolynomial u)}`. Its
proof uses the 1/4/7 fiber classification and cancellation of the two
weight-4 reducible exceptions. JSON representative coverage and the saved
subtotal remain separate OPEN obligations.

### Exceptional Lean instances for the unweighted image-XOR branch only

The generic Follow-up 492 root-parity lemma does not by itself prove the
special values of `n9ReducibilityBit`. Those exact bit values are needed only
if the proof converts to the unweighted image XOR and cancels its ±2 terms by
odd root parity. They are **not** prerequisites for the Follow-up 298
weighted-to-intersection identity: there `w(±2)=4` kills the weighted terms,
and the two intersection indicators cancel as a pair. That route still needs
D7 image witnesses and membership of ±2 in the U-image set, but only root
existence, not exact counts or bit values. `u=2` has root 0; a candidate
Follow-up 456 affine root-set adapter supplies a root for `u=−2`. Its formal
set-binding remains open. No Lean execution was performed here.


### Cross-route parity identity now explicit (2026-12-02)

Follow-up 298's `Σ_x epsilon(x)` is the same parity as the image intersection
and weighted pair count, because `epsilon(x)=w(U(x)) mod 2` and grouping by
U-fibers yields `Σ_u r(u)w(u)`. The only discrepancy between that weighted
sum and the unweighted intersection is the pair `u=±2`, whose two
intersection indicators cancel; `u=1` has even root count and is excluded.
This closes a route-equivalence obligation only. The common global bit,
intersection count, exceptional formal instances, certificate binding, and
selected-S0 trace/model link all remain OPEN; no value has been newly
evaluated.


### Candidate genus-2 zeta subroute for the split branch

The split-discriminant summand in Follow-up 298 equals
`(#C(F_(5⁹))−8)/2` for `C:y²=(X³+3X)(X³−X+2)`, a smooth genus-2 curve.
This is an exact symbolic reduction of that branch only. Its zeta polynomial
/point count modulo 4 is not established here, and the complementary
nonsquare condition `D_m(U(x))=2` remains open. No full N9 value follows.


### Fixed incidence-curve route for the complete N9 pair-count

For `F(X,T)=X³+X+1+(X+2)D₇(T)`, the affine point count over F_(5⁹) is
exactly `P₉=Σ_t r(D₇(t))`. Its bihomogeneous closure has exactly two
rational points at infinity/boundary, so its projective point-count parity
equals `P₉ mod 2`. This provides an exact fixed-curve alternative to the
row-table interface. The unresolved minimum is now: reduced support and
component factorization, singular locus/normalization and point corrections,
then a source-bound zeta input sufficient for the ninth extension. Its
bidegree-(3,7) equation alone does not establish smooth genus 12 or a
smaller verification cost.


### Incidence-curve geometry closed symbolically; zeta input remains OPEN

The bidegree-(3,7) incidence curve is geometrically integral, smooth on its
affine part, smooth at the x=−2 boundary point, and has one rational
unibranch (2,7) cusp at x=t=∞. Its arithmetic genus 12 and cusp delta 3 give
a smooth genus-9 normalization, which preserves point counts over finite
extensions because the cusp has one rational branch. The pair-count parity
is therefore the genus-9 normalized point-count parity over F_(5⁹), with the
even two-point boundary correction. The remaining minimum obligation for
this route is the exact genus-9 zeta numerator and its ninth power-sum mod 2;
that input is OPEN and uncomputed.


### N9 curve-zeta minimum narrowed to nine mod-2 coefficients

For the genus-9 normalization, only `c₁,…,c₉ mod 2` of its zeta numerator
are needed: Newton identities recover the ninth power-sum parity, and the
reciprocal relation makes the other nine coefficients dependent modulo 2.
These coefficients remain OPEN / uncomputed. No full zeta polynomial is
required for this parity-only route.


### Scope correction: nine zeta bits are not a route-independent minimum

The preceding nine-bit statement is exact for the **zeta-numerator representation**:
Newton identities recover the ninth power-sum from `c₁,…,c₉ mod 2`, and the
functional equation makes the other half dependent. It must not be read as a
minimum input across all representations. For the genus-9 Jacobian `J` of the
same normalized curve, the standard point-count/Frobenius identity gives

```text
P₉ mod 2 = tr(M⁹) in F₂,
```

where `M` is the induced Frobenius endomorphism on `J[2]` (dimension 18 over
F₂). Indeed `#C(F_(5⁹)) = 5⁹+1−tr(Frob⁹ | T₂J)`; `5⁹+1` and the two-point
boundary correction are even, and reduction of the integral Tate-module trace
modulo 2 is the trace on `J[2]`. This is one scalar target bit. It does not
make the proof cheaper by itself: an exact curve-bound action/matrix or an
accepted source-bound characteristic polynomial is still required.

The existing reciprocal-symplectic route further writes
`P_M(T)=T⁹Q(T+T⁻¹)` and derives
`tr(M⁹)=p₉(Q)+p₇(Q)+p₅(Q)+p₁(Q)`. That is a compact polynomial witness,
not a source of `Q`; its exact action binding remains open. The recorded
residual-polynomial candidate that fixes a full mod-2 polynomial uses the
reported `s₉`, so it is a conditional consistency route and cannot serve as an
independent proof of this parity bit.

Accordingly, keep the nine-bit obligation labeled **zeta-route input**. A
route-independent Frobenius formulation of the target is the scalar trace bit,
but this is not a claim that one-bit evidence is self-authenticating or that
its production is discharged. The previously recorded arithmetic result `A₉=1` is
accepted only under its historical normal-run contract and the displayed-
model identities; it is not a new computation, and the selected-`S₀`/Hodge
bindings remain open. No zeta coefficient, Frobenius matrix, point count,
Lean result, or test was computed in this correction.


### Scope erratum — explicit curve identity is source-linked; selected-object binding remains open

The Follow-up 793 incidence equation `(x+2)D₇(t)+x³+x+1=0` is the exact
curve whose genus-9 normalization is called `C` in Follow-up 965; Follow-ups
973/978 use that same `C` for the Jacobian `J[2]` route. Therefore the
FU793-to-FU973/FU978 **curve identity** is source-recorded and should not
remain an open model-map obligation. The evidence is the cited function-field
construction in FU965, not a new Lean acceptance or fresh independent proof.
This closes only that curve-identity edge. It does not close the separate
displayed-model-to-selected-`S₀` identification of the special fiber, `H²`,
Frobenius, divisors, or cycle-class target. The N9 parity relation through
FU791/792/797 also retains its own exact-input/statistic binding conditions.
No point count, Lean run, or test was performed.


### Recursive endpoint reduction — the Hodge-field fork is not a separate search lane

Primary-source cross-check of the remaining Hodge endomorphism/cycle-class
branch gives the following conditional reduction. Let `S₀` be the fixed
projective K3 over a number field, assume `ρ(S₀)=4`, and put
`T=T(S₀)_Q`, so `dim_Q T=18`. Set
`K=Q(ζ₇+ζ₇⁻¹)`, the real cubic field. The fixed equation is exactly the
`n=7, a=1` member of van Geemen–Schütt's family: in their Proposition 4.6
take `α(u)=u+1`, `β(u)=2u+1`, and use
`p₇,₁(t)=t⁷−7t⁵+14t³−7t=D₇(t)`. Their §4.8 constructs the graph cycle
`Γ₁+Γ₋₁` inducing the generator `ζ₇+ζ₇⁻¹` on the transcendental part.
This is an exact source equation/cycle match, conditional on the fixed K3
model and its identification; it does not itself establish `ρ(S₀)=4` or
the model identity.

Write `E=End_Hdg(T)`. Zarhin gives the totally-real/CM dichotomy.

- If `E` is CM, Ramón-Marí Theorem 3.3 directly gives the Hodge conjecture
  for every self-power of this K3. The theorem is an existence result for
  algebraic cycles, not a promised explicit formula for each class.
- If `E` is totally real, the VGS action gives `K⊂E`. Since
  `[E:Q] | 18` and the RM inequality `dim_E(T)≥3` holds, `[E:Q]` is a
  multiple of 3 at most 6. Thus the only degrees are 3 and 6. Degree 3
  forces `E=K`, so the one graph-cycle generator spans all of `E` under
  rational sums and correspondence composition. Degree 6 has
  `dim_E(T)=3` odd; Charles Theorem 1(2) would force every good
  characteristic-5 specialization to have Picard rank at least
  `ρ(S₀)+6=10`. Therefore this branch is excluded if the selected
  characteristic-5 model is good, its Frobenius/Tate bound gives rank at
  most 4, and the specialization is bound to this same `S₀`.

For the remaining real-cubic branch, the exact cycle-class target can be
compressed further. If four actual divisor classes form a basis of
`NS(S₀)_Q` with nondegenerate intersection Gram matrix, the diagonal and
those divisor products give an algebraic projector `π_T` onto `T`. Composing
the VGS graph correspondence with `π_T` on both sides gives the algebraic
correspondence for its action on `T`; powers and rational linear combinations
then realize every element of `E=K`. Under the polarization identification
`T⊗T ≅ End_Q(T)` (with the standard Tate twist), these span the remaining
transcendental `(2,2)` summand. The `NS⊗NS` summand is generated by divisor
products and `NS⊗T` contributes no rational Hodge classes. Hence the
conditional endpoint requires no independent Buskin isometry argument and
no separate proof of the full endomorphism field beyond this two-branch
fork.

This does **not** close the Hodge conjecture. The reduced common upstream
gate is still the same-object Picard package: four divisors on the selected
`S₀`, the good characteristic-5 model and its Frobenius, the rank-four
specialization bound, and the identity of the displayed VGS member with
that fixed `S₀`. The arithmetic/N9 work matters only through those exact
bindings. These theorem applications were checked against primary texts
(van Geemen–Schütt, §§2.5, 4.6, 4.8; Ramón-Marí, Theorem 3.3; Charles,
Theorem 1(2)); they were not re-proved here and no Lean or runtime
verification was performed. Hodge-S2 remains OPEN (0/7).

## Dependency typing erratum — special-fiber Picard bound (2026-12-02)

The preceding conditional end-field discussion uses two distinct Picard
quantities. The Charles degree-6 exclusion needs the geometric Picard rank of
the characteristic-5 **special fiber**, `rho_5 <= 4`. It cannot be justified
from the characteristic-zero conclusion `rho(S₀)=4` alone. The finite-field
route to `rho_5 <= 4` first removes the four known divisor `q`-eigenvalues,
then uses the residual `N-FU534-NO-5ZETA` exclusion and the K3 Tate criterion.
The four divisor subspace, residual Frobenius polynomial, good model, and
Frobenius action must all be bound to the same special fiber. Specialization
then gives `rho(S₀) <= rho_5 <= 4`; four independent divisors on `S₀` give the
opposite inequality, hence `rho(S₀)=4` and `dim_Q T=18`.

The dependency graph now separates node `N-PICARD-RANK5-AT-MOST-4` from
`N-PICARD-RANK-4`. `H-FU534-PICARD-UPPER-BOUND` outputs only the special-fiber
bound. `H-FU534-SPECIALIZATION-TO-GENERIC-PICARD-4` combines it with the
same-object good-reduction and four-divisor premises to produce the
characteristic-zero rank conclusion. `H-REAL-END-FIELD-DEGREE-FORK` explicitly
consumes the special-fiber bound required by Charles. All of these remain
conditional: the selected-model, residual-polynomial/Frobenius, Tate, and
divisor bindings are not closed. This clarification changes no theorem status
and is not Lean or computational verification.

## Existing accepted Lean composition — reuse boundary (2026-12-02)

A source/receipt audit found that the real-cubic endpoint is not a missing
formal composition. The historical source
`results/2026-11-02-real-branch-cycleclass-endgame/attempt4/source/FixedModelCubicDegreeCycleClass.lean`
contains
`Hodge0A.WorkerSupplement.FixedModelCycleClass.cycleClass_surjective_of_real_cubic_degree_and_cycles`.
Its saved source SHA-256 is
`[原本のハッシュは省略]`; the
saved exit record is `0`, the OLean exists, and its manifest lists the axiom
set `[propext, Classical.choice, Quot.sound]` (no `sorryAx`). The report calls
this `LEAN_KERNEL_ACCEPTED_CONDITIONAL`.

This theorem already composes the rank-18 scalar tower, a specified real
cubic algebra map, the relative-dimension lower bound, generic Picard rank 4,
a supplied degree-six Charles implication, special Picard upper bound 4,
and an abstract cubic-cycle span theorem to conclude surjectivity of
`cl : Cycle →ₗ[ℚ] (Algebraic × EndField)`. Do not duplicate that formal
arithmetic/span composition.

The theorem does **not** prove or construct its fixed-model inputs. In
particular, `hCharlesBoundSix`, the actual VGS correspondence and its action,
the `Cycle`/`cl`/`act` maps and composition law, algebraic lifts, and the
identification of `Algebraic × EndField` with the actual Künneth/Hodge target
remain caller premises. Thus this saved theorem is not an accepted proof of
`N-CORRESPONDENCE-SPAN` or `N-S2-TARGET`. It narrows the real-branch formal
work to a producer/adapter for those exact fields, plus the separate
geometric proof of every supplied premise. The packet was read and its saved
hash/exit/manifest claims checked from current files; no Lean rerun was made.

A related accepted Attempt6 lemma,
`FixedModelCycleClass.realCubicPowerBasis_gen_coe`, identifies the Lean
power-basis generator with the encoded ambient trace `ζ₇+ζ₇⁻¹` (Attempt6
source/manifest SHA records are preserved in that packet). Its scope is only
the algebraic field-element presentation. It still does not prove that the
VGS graph-cycle sum on the selected member acts by that generator, nor build
the geometric cycle-class map or fixed-product Künneth target.

### Attempt19 refinement of the real-cubic interface

A later source snapshot,
`results/2026-11-02-real-branch-cycleclass-endgame/attempt19/source/VGSCycleClassSurjectivity.lean`,
uses the Attempt14 trace-transfer lemma and states the missing VGS-action input
exactly as
`hGraphTrace : act rm = vgsActionOnEndField cubicAction vgsRealTrace`.
From this and the abstract Attempt4 assumptions it concludes the same
surjectivity of `cl` into `Algebraic × EndField`. The source hash is
`[原本のハッシュは省略]`; the
current tree has a saved exit file `0`, OLean, and `#print axioms` log with
`[propext, Classical.choice, Quot.sound]`. Attempt19 has no `REPORT.md` or
`SHA256SUMS`, so this is a less-complete historical receipt than Attempt4.
Attempts15–18 have exit `1`; their shared source lacked the
`noncomputable section` needed for the noncomputable generator/action
construction. Attempt19 adds that declaration and its saved compile succeeds.

This sharpens, but does not discharge, the geometric join: one must construct
`rm` as the actual VGS graph-cycle correspondence on the selected member,
construct the actual cohomological `act`, and prove `hGraphTrace` on that same
transcendental Hodge structure. One must also instantiate `cl` and identify
its two coordinates with the actual algebraic and transcendental Künneth
pieces. The graph records Attempt19 as a wrapper of Attempt4, not as an
independent route or proof of the fixed Hodge target.

### VGS action orientation and one-generator compression (2026-12-02)

The primary text's §4.8 resolves a possible action-convention ambiguity:
for the graph `Γ_k` of `σ^k`, its degree-two Künneth component acts as
`(σ⁻ᵏ)*`. The sum `Γ₁+Γ₋₁` therefore acts as `σ*+(σ⁻¹)*`; the inverse in the
convention has no effect on this symmetric sum. VGS then transports the
resulting RM cycle to their elliptic K3 member. On the exact `n=7,a=1`
equation, this source gives the cubic generator cycle, conditional on the
stated K3 hypotheses.

This narrows the real-branch cycle-generation burden: after the fixed-model
transport and proof that the real branch is `E=K`, one projected cycle
`π_T(Γ₁+Γ₋₁)π_T`, together with correspondence composition and rational
linearity, spans the whole cubic endomorphism field. No three separate
generator-cycle existence proofs are needed. The remaining open item is now
recorded as `N-ATTEMPT19-FIXED-S0-GRAPH-ACTION-ADAPTER`: construct the exact
same-`S₀` cycle/action and Künneth-coordinate adapter required by Attempt19.
The source family equation matching the displayed equation does not alone
prove its identity with the globally fixed `S₀`; nor does the abstract Lean
surjectivity establish the fixed product's Hodge conjecture. This is a
source-checked interface reduction, not a new theorem or Lean verification.

The projector itself has a finite formula once the four actual divisor classes
`D₁,…,D₄` are fixed as a basis of `NS(S₀)_ℚ` and their intersection matrix
`Gᵢⱼ=(Dᵢ·Dⱼ)` is nonsingular:
`π_NS = Σᵢⱼ (G⁻¹)ᵢⱼ [Dᵢ×Dⱼ]` and `π_T = [Δ_S₀]−π_NS`.
Under the correspondence action convention
`C_*(x)=p₂*(p₁*(x)∪[C])`, `π_NS` acts as the identity on `NS(S₀)_ℚ` and
zero on its orthogonal complement `T`; hence `π_T` acts as the identity on
`T`. If `c=π_T∘[Γ₁+Γ₋₁]∘π_T`, then `c` acts on `T` by
`θ=ζ₇+ζ₇⁻¹`. Since `θ` has minimal polynomial
`X³+X²−2X−1`, the three cycle classes represented by `π_T`, `c`, and
`c∘c` act by the Q-basis `1,θ,θ²` of `K`. Thus the minimum number of
independent real-branch generators is one (plus the projector/identity), not
one cycle for each basis vector. This formula is conditional on the exact
divisor Gram matrix, the fixed-model VGS cycle/action transport, and the
correspondence composition convention; none was newly computed or verified.

### Distinct finite-Künneth conditional Lean synthesis (packet identity matters)

A second, separate packet also numbered Attempt19 exists at
`math/hodge/4d/lean-artifacts/2026-11-02/hodge-cycle-span-interface/attempt19`.
Its theorem `cycleClass_surjective_of_kunneth_products_and_cubic_RM` has the
explicit known-coordinate type
`((ℚ × (A ⊗[ℚ] A)) × ℚ) × EndField`. The algebraic component consists of
`H⁰⊗H⁴`, `NS⊗NS`, and `H⁴⊗H⁰`; for a rank-four NS basis, the tensor block has
16 product generators. The theorem assumes the two endpoint-cycle coordinate
equalities, the 16 divisor-product equalities, compatibility of the second
coordinate with the correspondence action, multiplicative action under cycle
composition, a diagonal acting as one, and one cubic generator. Its saved
exit is 0 and its log lists `[propext, Classical.choice, Quot.sound]` with no
`sorryAx`; all six entries in its `SHA256SUMS` were independently rehashed in
this continuation and matched. No compile was rerun.

This is a more concrete conditional ABI than the generic `Algebraic ×
EndField` statement in the other Attempt19 packet under
`results/2026-11-02-real-branch-cycleclass-endgame/attempt19`. Do not compare
or transfer results by ordinal. It reduces the fixed-product adapter to
producing the actual two endpoint cycles, 16 external products, their exact
Künneth class coordinates, and the one-generator action/composition law on
the same `S₀`. It still does not prove the cohomological Künneth
identification, the class equalities, or the VGS action on fixed `S₀`.

Under the same real-branch assumptions, this gives a finite target count:
`dim_Q Hdg⁴(S₀×S₀,Q(2)) = 1 + 4² + 1 + 3 = 21`, provided the usual
Künneth/Hodge identifications and `End_Hdg(T)=K` are established. Thus the
saved synthesis's 18 algebraic coordinate lifts plus the three action values
`1,θ,θ²` are exactly the expected spanning set; they are not 21 independent
new constructions because the last three arise from one RM cycle, the
diagonal, and composition. This dimension count remains conditional and is
not an independent proof that the target decomposition holds for selected
`S₀`.

### Recursive reduction erratum — no projector sandwich required

The preceding “one-generator compression” discussed the projected cycle
`π_T∘Γ∘π_T`. Inspection of the distinct finite-Künneth synthesis shows this
is not required for its surjectivity proof. The theorem needs the second
coordinate of `cl` to equal `act`, and algebraic lifts of every `(a,0)`.
Given any cycle whose action realizes a desired end-field coordinate, its
first coordinate can be corrected by such an algebraic lift. Therefore the
unprojected VGS graph sum suffices once its action on `T(S₀)` is bound. The
explicit `π_T` formula remains an optional way to expose the Hodge summand,
not a minimum proof obligation. This removes the projector sandwich from the
fixed-model cycle-span producer and reduces that part to the 18 algebraic
coordinate lifts plus the single VGS generator/action/composition interface.
The Hodge/Künneth target identification and same-object field fork remain
separate open obligations.

### Evidence refresh and erratum — Attempt19 packet readback (2026-12-02)

The preceding Attempt19 subsection said no `REPORT.md` or `SHA256SUMS` existed.
That statement is superseded by this current readback: both files are present.
I parsed the current manifest and verified all 10 listed entries with no
mismatches. It covers source, compile script, OLean, compile log, exit file,
report, and the listed dependency OLeans. The report says Lean 4.35.0, exit 0,
OLean emitted, and axiom profile `[propext, Classical.choice, Quot.sound]`
with no `sorryAx`; the current `#print axioms` log agrees. This is saved
historical kernel evidence, not a rerun in this continuation.

The preceding sentence that grouped Attempts15–18 as all missing
`noncomputable section` was also inaccurate and is retracted. Attempt19's
current report distinguishes them: Attempts15 and 16 had missing import paths;
Attempt17 had a section-closure syntax error; Attempt18 had an unrelated
dependency path accidentally rewritten. Preserve those individual records and
use Attempt19's current report for the consolidated history.


### Recursive reduction — package the 18 algebraic coordinates uniformly

The finite-Künneth Attempt19 ABI lists two endpoint identities and 16
`D_i × D_j` identities. These are not 18 independent geometric constructions.
For a fixed smooth projective surface `S₀`, let `p` be a degree-one rational
zero-cycle, let `D : Fin 4 → NS(S₀)_ℚ` be an actual basis represented by
divisors, and let `κ` be the chosen Künneth coordinate isomorphism. The
standard external-product compatibility of the cycle-class map gives the
single uniform formula

`κ(cl(D_i × D_j)) = cl(D_i) ⊗ cl(D_j)` for all `i,j`.

The endpoint formulas follow from the same product compatibility applied to
`S₀ × p` and `p × S₀`, with the fundamental class and `cl(p)` (degree one).
The zero `EndField` coordinates of divisor products additionally use the
identification `T = NS(S₀)_ℚ^⊥` and the correspondence-action convention: an
algebraic divisor correspondence pairs trivially with `T`. Thus the finite ABI
can replace 18 separately supplied equalities by one typed package containing
(i) the fixed-object Künneth isomorphism, (ii) external-product
compatibility, (iii) the degree-one zero-cycle, (iv) the four divisor
representatives and their `NS` basis proof, and (v) the `T`-orthogonality/action
compatibility. This is a dependency compression, not a proof that these
objects and maps have already been bound to the selected `S₀`.

The remaining non-algebraic span input is still the same-`S₀` VGS graph-sum
cycle whose action on `T` is the cubic generator, together with composition
compatibility. The Künneth target identification and the proof
`End_Hdg(T)=K` remain separate. No Lean or runtime execution was performed.


### Recursive reduction — only three transcendental class coordinates are needed

The saved abstract ABI assumes both `hsecond : ∀ c, (cl c).2 = act c` and
`h_compose : ∀ c d, act (compose c d) = act c * act d`. Reading the proof
chain shows these are stronger than the surjectivity conclusion needs. The
finite cubic-action proof only uses the diagonal, the RM cycle, and the one
composition `compose rm rm`; the direct-sum glue then uses algebraic lifts
to correct the first coordinate. A still smaller abstract interface avoids
`act` entirely: assume a linear `cl : Cycle →ₗ[ℚ] A × E`, a basis of `A`
with cycle lifts of class `(basis_i,0)`, a cubic power basis
`1,θ,θ²` of `E`, and three cycles `c₀,c₁,c₂` whose second `cl` coordinates
are respectively `1,θ,θ²`.

Proof: for any `(a,e)`, expand `e=q₀+q₁θ+q₂θ²`; linearity gives a cycle
`c=q₀c₀+q₁c₁+q₂c₂` whose second coordinate is `e`. If its first
coordinate is `a₀`, expand `a−a₀` in the algebraic basis and use the
corresponding basis-cycle lifts to form `d` of class `(a−a₀,0)`. Then
`cl(c+d)=(a,e)`. This is a complete ordinary linear-algebra argument, not
yet a Lean theorem or a geometric instantiation.

For the fixed real branch one may take `c₀=Δ`, `c₁=Γ₁+Γ₋₁`, and
`c₂=(Γ₁+Γ₋₁)∘(Γ₁+Γ₋₁)`. The geometric proof obligation is now only the
three second-coordinate identities under the exact same-`S₀` Künneth map
(and the 18 algebraic lifts, already packaged by external-product
compatibility). Global `hsecond` and all-pairs `h_compose` are not part of the
minimal interface. The composition law remains a proof tool for the single
`c₂` identity, not a universal premise. This does not close the Künneth/Hodge
target identification or the real-cubic field fork.


### Recursive reduction — nonsplit branch as a denominator-cleared Dickson GCD

A compact exact polynomial for the remaining branch can be defined without
expanding the degree-`m` rational composition. Over `F₅`, put
`A=X³+X+1`, `B=X+2`, and define

`R₀=2`, `R₁=−A`, `Rₙ₊₁=−A Rₙ−B²Rₙ₋₁`,
`C̃_m=R_m−2B^m`.

The Dickson recurrence gives `R_n=B^n D_n(−A/B)` whenever `B≠0`, so
`C̃_m=B^m(D_m(U)−2)` on the FU298 domain. Here `m=279018` is even and
`A(−2)=1`; the recurrence gives `C̃_m(−2)=1`, so clearing denominators
introduces no root at the excluded pole. Therefore
`C̃_m(x)=0` is equivalent to `x≠−2` and `D_m(U(x))=2`.

With `Q=A²−4B²`, one has `Q=B²δ` away from the pole. For nonzero `B`,
`Q^e=−1`, `e=(q−1)/2`, is exactly the nonsquare-discriminant condition;
`x=−2` cannot satisfy it because `Q(−2)=1`. Thus the common roots of
`X^q−X`, `C̃_m`, and `Q^e+1` are exactly the FU298 nonsplit image
values. Since `X^q−X` is squarefree, their GCD degree equals the number of
those values. This gives a recurrence-sized specification for the `d₂`
branch, with no need to list the 124,027 image orbits.

The local FU791 reduction report writes `d₂=deg gcd(X^q−X,C_m,Q^e+1)` but
does not define the legacy `C_m` in the available text. Therefore equality
with that saved `d₂` is conditional on its `C_m` being this `C̃_m` (or a
nonzero scalar multiple over `F₅`). This exact-definition/source binding is
the remaining interface; no polynomial expansion, GCD computation, Lean run,
or new parity evaluation was performed. Conditional on that binding, the
previous bridge gives `N9 parity=(d₁−1)+d₂`, and the saved `A₉=1`,
`d₁=979012` imply `d₂=0`; these are inherited arithmetic results, not an
independent verification.

### N9 source-level recurrence binding (read-only, 2026-12-02)

The saved Lean source in Science attempt41 explicitly defines the
denominator-cleared recurrence `C̃ₙ=Hₙ−2(X+2)^n`, with
`H₀=2`, `H₁=−(X³+X+1)`, and
`Hₙ₊₂=−(X³+X+1)Hₙ₊₁−(X+2)²Hₙ`. It states the all-exponent identity
`C̃ₙ(x)=(x+2)^n(Dₙ(−(x³+x+1)/(x+2))−2)` when `x+2≠0`.
Attempt41's immutable report records Lean acceptance (exit 0, no `sorryAx`)
for the pointwise even-square factorization, not a `d₂` computation. This
narrows the prior gap: the recurrence expression used for `C̃ₙ` is source-bound
to the reported rational Dickson expression. Still open is documentary
identity with the historical FU791 symbol `C_m` in its original definition;
the locally available FU791 reduction summary only uses that symbol in a gcd
formula. Hence the historical `d₂` parity and its transfer to the saved
parity bit are not independently closed. No execution was performed here.

### Recursive reduction of filtered N9 roots (2026-12-02)

The accepted Attempt41 factorization further contracts the filtered root
condition: on `Q^e=−1`, `Q≠0`, so `C̃_279018=Q·H_139508²=0` iff
`H_139508=0`; the pole `x=−2` is rejected by both factors. Consequently the
`d₂` root-count target can use the second-kind recurrence at index 139508
instead of the first-kind index 279018, while retaining the same quadratic
filter. Equality of concrete field gcd degrees follows from equality of their
roots inside squarefree `X^(5^9)−X`. Its intended Lean specialization is not
accepted: saved filtered-gcd Attempt6 has exit 1. This is an algebraic
reduction, not an evaluated parity bit.

### Evidence correction — accepted package-scoped GCD-degree transfer

The previous note's phrase “its intended Lean specialization is not accepted”
refers to direct literal-expansion attempts such as filtered-gcd Attempt6 and
Attempts64–65. It must not be read as saying there is no accepted N9 GCD
bridge. Attempt63 is accepted: `thQ9E4K7_exactDataFilteredGcdDegree` proves
the filtered first-kind GCD degree equals the second-kind GCD degree for an
opaque exact-data package whose constructor binds the N9 mapped polynomials.
The package ambient polynomial is `X^(Nat.card K)−X`, and
`Nat.card K=5^9` is proved separately; the direct rewrite of the final theorem
to the literal `X^(5^9)−X` statement remained open in Attempt63 and failed in
Attempts64–65. The remaining open obligations are the second-kind gcd parity,
transfer to the historical FU791 `C_m` normalization, and the package-to-literal
statement binding. Attempt63 report: Lean 4.35.0 exit 0, OLean present, no
`sorryAx` in the listed theorem profiles. No execution was performed here.

### Precision correction — filter removal

The previous statement that the smaller second-kind count retains the
nonsquare filter is superseded. Accepted Attempt3 of the filtered-root
bridge proves `(C̃_279018(x)=0 ∧ Q(x)^976562+1=0) ↔ H_139508(x)=0` for every
`x : F_(5^9)`, and accepted Attempt63 uses it in the exact-data package.
Therefore the accepted package theorem removes both `C̃` and the explicit
filter, leaving only the unfiltered second-kind gcd `gcd(q,H_139508)`. The
remaining arithmetic obligation is its degree parity; package-to-literal
exponent and historical FU791 `C_m` bindings remain separate.

### Cross-route parity compression

The nonsplit row contribution uses `w(u)=7` for each nonsplit Dickson image
value, hence its parity is the parity of `Σ r(u)` over those values. Since
`r(u)` counts `x` with `U(x)=u`, this sum is exactly the number of `x` in the
nonsplit image condition. The accepted Attempt3 pointwise biconditional and
Attempt63 package theorem identify it with the unfiltered second-kind GCD
degree. This compresses Follow-up216's 124,024 per-orbit cubic-GCD parity
evaluations into one GCD degree whose parity is still OPEN. The 139,508 count
is for nonsplit image values, not the x-root count of `H_139508`.

### Conditional parity status update

The second-kind GCD degree is unevaluated, but its parity is conditionally
fixed by saved evidence: Follow-up280 records arithmetic `A₉=1`, and FU792
records `d₁=979012`; the same-curve FU791 relation then gives `d₂=0 mod 2`.
Attempt63 transfers that parity to its package-scoped second-kind GCD once the
historical `C_m` and same-curve parameter bindings are accepted. Keep those
bindings OPEN, retain the arithmetic certificate's `global_surface_claim=false`
scope, and do not label this a fresh GCD evaluation or unconditional proof.

### 2026-12-02 correction — no independent H-GCD parity calculation is needed

The preceding older statements that the second-kind GCD parity is OPEN are
superseded by the conditional composition in `CROSS_ROUTE_BRIDGES.md` and
`REDUCTION_HISTORY.md`. In `F₂`, saved `A₉=1`, `d₁=979012≡0`, and
`A₉≡(d₁−1)+d₂` imply `1≡1+d₂`, hence `d₂≡0`. Attempt63 transfers that bit
to the package-scoped `H_139508` GCD degree after its input identity is bound.
The integer degree is still unknown, but evaluating it is not a minimal-path
obligation. The remaining arithmetic work is to verify the exact historical
FU791 `C_m` normalization (equality up to a unit is enough for GCD degree),
the same-curve/parameter binding, the coefficient-field/GCD-degree
comparison, and the package-to-literal `X^(5^9)−X` connection. This remains
conditional saved evidence, not a fresh calculation; `A₉` retains
`global_surface_claim=false`, and Hodge-S2 remains OPEN.

### 2026-12-02 refinement — separate the abstract base-change lemma from its application

The generic statement that polynomial GCD degree is unchanged by an
injective field extension is proved by the Bezout argument in
`CROSS_ROUTE_BRIDGES.md`. Do not count that ordinary algebra lemma itself as
an unresolved mathematical core. The remaining obligation is evidentiary:
recover the coefficient ring in FU791's exact `d₂` definition and bind its
three polynomials and coefficient embedding to the Attempt63 polynomials. If
FU791 is over `F₅`, apply the lemma; if it is already over `F_(5^9)`, no base
extension is needed. The old `C_m`/same-curve/package bindings remain OPEN.

### 2026-12-03 recursive-reduction correction

The low-degree set need not be enumerated separately: the N3 low-field
weighted sum equals `P₃` because `D₇(F₁₂₅)=D₇(F_(5^9))∩F₁₂₅` (both have 71
elements) and the odd/even weight classification agrees there. Saved
`S₃=350` gives `P₃≡5^6+S₃≡1`. Therefore `P₉≡1+H₉`, where `H₉` is the
degree-9 x-orbit odd-weight subtotal. The report of 124,088 such orbits
would establish `H₉=0` only if its absent table is exhaustive and bound to
the same `U,w₉` definitions. Prioritize that structural or provenance
obligation; the separate 71-candidate parity computation is no longer the
minimal next step. All values remain arithmetic-only and source-conditional.

### 2026-12-03 arithmetic reduction addendum

The low-degree x-orbit correction has a conditional small target:
`P_low ≡ |D₇(F_(5^9))∩U(F₁₂₅)|−3 (mod 2)`. The candidate set lies inside the
71-element Dickson-image intersection with `F₁₂₅`. This follows from the
separable cubic root-count parity over `F₁₂₅`, with `u=1,±2` handled
explicitly; it does not evaluate the intersection. The complementary
degree-9 subtotal would be even if the reported 124,088 orbit rows are
complete, but that table/code remains unavailable in this reconstruction.
Thus the minimal arithmetic subproblem is an exact small-field intersection
parity plus a source-completeness proof or replacement for the 124,088
degree-9 report. Do not promote either obligation or the geometric trace
bridge.

### 2026-12-03 superseding priority note

The immediately preceding 71-candidate intersection parity is an equivalent
low-field formulation, but it is not the minimal next task after the stronger
identity `P_low=P₃` was derived. Use the recorded arithmetic value `S₃=350`
to obtain `P₃=1`; then isolate `H₉=0` as the remaining arithmetic core,
conditional on no geometric promotion. The `124,088` row count remains
reported-only until its source and coverage are authenticated.

Precision correction: the underlying reduction is the exact integer identity
`Z₉=Z₃+9B₉`, with `Z_n=Σ_t r_n(D₇(t))` and `B₉` the weighted sum over
degree-9 x-orbit representatives. The parity equation above is its mod-2
projection. `B₉` itself remains unevaluated; the 124,088 count is only a
reported candidate for proving it even.

### 2026-12-03 recursive reduction refinement — replace O-04's weighted-orbit target

The exact integer identity `Z₉=Z₃+9B₉` remains valid, but the smallest
parity target is now `I₉ odd`, not a presumed involution on the `x`-orbit
table. Define `I₉` as the number of exact-degree-9 Frobenius orbits of
`u` in `D₇(F_(5^9))∩U(F_(5^9))`, where `U` is the image of
`x↦−(x³+x+1)/(x+2)` (equivalently `f_u` has a root). Direct factorization
by parameter degree gives `Z₉≡I₉ (mod 2)` and thus `B₉≡I₉+1 (mod 2)`.

Degree-3 parameters contribute 22 bits, hence zero parity: there are 22
degree-3 orbits in the 71-element Dickson image over `F₁₂₅`, every one has
odd weight and an odd number of roots over `F_(5^9)`. Degree-1 parameters
contribute zero by the explicit five-value table in `CROSS_ROUTE_BRIDGES.md`.
The remaining minimum arithmetic obligation is:

> Prove that the number of degree-9 Frobenius orbits in
> `D₇(F_(5^9))∩U(F_(5^9))` is odd.

This is different from the 71-element low-field intersection and from the
124,027/124,025 image-orbit counts. The reported 124,088 `x`-orbit total
would imply this bit only after its exact parameter-degree partition is
source-bound; its degree-3-parameter part is odd, so its degree-9-parameter
part must also be odd if the total is even. No finite-field computation,
Lean run, or geometric status promotion was performed.

The bit has a second exact representation through the existing affine
incidence curve `X³+X+1+(X+2)D₇(T)=0`: `I₉≡#C(F_(5^9))≡tr(M⁹|J[2])`
modulo 2, using its two rational boundary points and rational unibranch
normalization. The equality does not close the named-curve/action binding or
evaluate the bit; it exposes the zeta/Jacobian routes as alternatives to a
direct intersection count.


## 2026-12-03 recursive branch-join refinement

The arithmetic bit is now expressed as
`I₉≡(#C₊(F_(5^9))−8)/2+d₂^rec (mod 2)`, where `C₊` is the genus-2 split
curve and `d₂^rec` is the exact recurrence-defined nonsplit GCD degree. This
makes the current open arithmetic obligations precise:

1. Bind the historical FU791 `C_m`, coefficient field/map, and same curve to
   `C̃_279018` and `Q`, or independently prove `d₂^rec` even. Saved
   `A₉=1`, `d₁=979012` do not discharge this binding.
2. Conditional on `d₂^rec` even, prove
   `#C₊(F_(5^9))≡2 (mod 4)`. The genus-2 zeta recurrence reduces this to
   `#C₊(F₅) mod 8` and `#C₊(F₂₅) mod 8`; these residues are not recorded or
   computed here.
3. Bind this arithmetic model and its Frobenius action to the named genus-9
   incidence curve/Jacobian route and then to fixed `S₀`; those geometric
   and Hodge/cycle obligations remain separately OPEN.

No point count, GCD, Lean theorem, or computation was performed. The 124,088
row report remains unauthenticated and is now an alternative source route,
not an input to this branch identity.


## 2026-12-03 minimality correction — reuse the saved split d₁ bit

The prior branch-join note's two small-field zeta residues are not the
minimal next step. `C₊` is the FU792 sextic `Q`, and its split count is
`S₊=d₁−1=979011` from the saved `d₁=979012` report (reported input, not
recomputed). Thus
`I₉≡(d₁−1)+d₂^rec (mod 2)`. The only missing arithmetic/source interface
for importing `A₉=1` through `A₉=(d₁−1)+d₂` is to identify recurrence
`d₂^rec` with the historical FU791 `d₂` statistic, including `C_m`
normalization, coefficient field/map, same curve and parameter. Attempt41
explicitly leaves the global `C_m(X)` identification separate; Attempt63's
package-scoped transfer does not close it. If that exact binding is not
available in the identified source records, retain `d₂^rec` as an open bit or
prove its parity directly. Do not spend a new computation on `N₁,N₂` unless
this preferred saved-d₁ route fails and a direct `d₂^rec` result is available.

The same-model incidence-curve/Jacobian and fixed-`S₀` Hodge/cycle obligations
remain OPEN independently. No proof status changes.


### Attempt10 status guard — encoded-row parity remains an input

The already saved internal workspace/Science-side attempt
`[ローカルパス省略]`
was read without execution. Its Lean source
`N9PositiveWitnessCompositionW6P3A9.lean` (SHA-256
`[原本のハッシュは省略]`)
proves a conditional adapter whose hypotheses include the encoded equation,
row-weight/fiber bindings, weighted-mass equation, and explicitly
`hSubtotal : (∑ i, length i * (rowWeight i * rowRoots i)) % 2 = 1`.
Thus the desired odd subtotal is an input, not a result of this theorem. The
saved `logs/compile.exit` contains `1` (SHA-256
`[原本のハッシュは省略]`);
`compile.stdout` records a kernel deep-recursion error (SHA-256
`[原本のハッシュは省略]`),
and `compile.stderr` is empty. This is a failed historical attempt, not a
Lean PASS; its `#print axioms` line cannot be used as acceptance evidence
when the same compilation failed. It does not independently derive `A₉`,
`I₉`, or `d₂^rec`. No attempt was rerun.


### 2026-12-03 — FU791 C_m source definition recovered; recurrence join sharpened

The fixed local FU791 report is present at
`[ローカルパス省略]`
(SHA-256 `[原本のハッシュは省略]`; its
sidecar records the same digest). Its explicit definition is
`C_m(X)=(X+2)^m(D_m(-(X^3+X+1)/(X+2))-2)` over `F5[X]`, with
`D_0=2`, `D_1=U`, `D_(n+2)=U D_(n+1)-D_n`, `m=279018`, and
`Q=(X^3-X+2)(X^3+3X)`. The earlier claim that this report did not define
`C_m` is superseded: a known local source was missed.

Attempt41 source SHA
`[原本のハッシュは省略]`
defines `A=X+2`, `N=X^3+X+1`, `H_0=2`, `H_1=-N`,
`H_(n+2)=-N H_(n+1)-A^2 H_n`, and
`n9ClearedDicksonPoly(n)=H_n-2A^n`. Setting formally
`H_n=A^n D_n(-N/A)` gives the same initial conditions and recurrence, hence
`n9ClearedDicksonPoly(279018)` is the integer-coefficient recurrence model
of FU791's `C_m`; reduce coefficients `Z→F5` to compare to its stated field.
Attempt41's pointwise Lean theorem is not itself a coefficientwise proof of
this polynomial identity, so this bridge is mathematically derived here but
not Lean-formalized.

Attempt63 source SHA
`[原本のハッシュは省略]`
uses the mapped recurrence polynomial, `Q=N^2-4A^2`, exponent `976562`,
and `X^(Nat.card K)-X` over `K=GaloisField 5 9`. These agree with FU791's
`Q`, `e=(5^9-1)/2`, `G=X^(5^9)-X`, and extension after the coefficient map
`F5→K`. Scalar extension preserves this three-input gcd degree: `G` is
squarefree and splits into exactly the `K`-rational linear factors, so both
formulations count the same common roots. This is ordinary algebra, not a new
Lean result or gcd evaluation.

The remaining narrow formal/source obligation is a coefficientwise identity
`map_F5(n9ClearedDicksonPoly 279018)=C_279018` and binding Attempt63's exact
data tuple to this map. The definitions and parameters themselves now match.
Once that bridge is accepted, FU791's `Π≡(d1−1)+d2 (mod 2)`, FU792 `d1=979012`, and
saved verifier parity `Π=1` give `d2≡0`; with `I9≡(d1−1)+d2_rec`, this yields
`I9≡Π≡1` conditionally on those saved arithmetic receipts. No GCD, Lean,
test, C++, or GitHub operation was run.

### 2026-12-03 superseding correction — minimal FU791/Attempt63 interface

Do not require coefficientwise equality of FU791's `C_m` and the recurrence
polynomial for the parity transfer. It suffices to bind their zero sets on
roots of `G=X^(5^9)-X` in `K=F_(5^9)`: `G` is squarefree and splits over `K`,
so the relevant three-input GCD degree is exactly the common-root count.
For `x+2≠0`, the historical denominator-cleared Dickson expression and the
Attempt41 recurrence polynomial have the same value by Attempt41's existing
pointwise theorem. At `x=-2`, FU791's value is `(-N)^m=1` because `N=1` and
`m=279018` is even; Attempt41's recorded pole evaluation is also 1. Thus the
exceptional point contributes no root on either side.

The smallest remaining arithmetic interface is a formal root-set/GCD-count
bridge bound to Attempt63's exact `K,G,Q,e,m` tuple, plus the historical
same-curve/statistic identification and saved-receipt conditions. The
coefficientwise identity is optional strengthening, not a necessary open
obligation. This conclusion is algebraic/static only: no Lean attempt,
GCD computation, verifier replay, or test was run; Hodge-S2 remains OPEN
(0/7).

### 2026-12-03 narrower formal target — reuse the existing generic package

Attempt63 already provides `thQ9E4K7_GcdDegreeData` and
`thQ9E4K7_degreeFromData`, whose hypotheses permit any polynomial `c` with
the required pointwise filtered-root equivalence. Build a fresh local package
with `c = map_K(C_m^FU791)` and the existing Attempt63 `q,f,h` and split
side-condition proofs. Its new mathematical field is
`∀x:K, (C_m^FU791.eval x = 0 ∧ f.eval x = 0) ↔ h.eval x = 0`.
Derive that field by first proving `C_m^FU791.eval x = 0 ↔
n9ClearedDicksonPoly(279018).map(Int.castRingHom K).eval x = 0` (the
non-pole pointwise theorem plus the pole evaluation 1), then composing with
the accepted Attempt63 `thQ9E4K7_pointwise`. Applying the generic degree
theorem then gives the FU791 GCD degree directly. No coefficientwise
identity, generic root-count theorem, or equality to the fixed opaque
package's `c` is needed.

The remaining proof task is this exact mapped pointwise zero-equivalence and
construction/binding of the FU791 polynomial over `F5` into Attempt63's `K`;
same-curve/statistic identification remains separate. This is a target
specification only, not Lean evidence or run authorization.

### 2026-12-03 coefficient-field boundary correction

The construction above proves a GCD degree over `K=F_(5^9)`. FU791's
source explicitly defines its three-input gcd over `F5[X]`. To import that
historical `d2`, retain the separate base-extension lemma that the degree of
`gcd(G,C_m,Q^e+1)` is unchanged under `F5→K`. The split of `G` over `K`
explains the root-count interpretation but does not by itself identify the
two polynomial degrees over different coefficient fields. Thus the minimal
formal arithmetic join consists of: the mapped pointwise zero-equivalence;
construction of the generic Attempt63 data package and application of
`thQ9E4K7_degreeFromData`; and the `F5`-to-`K` GCD-degree transfer. None of
these new joins has been compiled in this task.

The field-degree transfer has a short algebraic proof route: over `F5[X]`,
the monic gcd of the three inputs is a Bezout combination of them (apply the
two-polynomial Bezout identity twice). After mapping to `K[X]`, it remains a
common divisor and the mapped Bezout identity shows every common divisor
divides it. Normalize to monic; the gcds coincide, so their degrees agree.
This is a candidate proof, not a checked Mathlib declaration. Because the
first input `G` is separable and split over `K`, one can alternatively prove
the degree equals the number of its common `K`-roots on each side.

### 2026-12-03 superseding contraction — zero predicates suffice

The preceding formal target's pointwise *value* equality is stronger than
Attempt63 consumes. The only needed new field is the zero-predicate iff
`C_m^FU791.eval x = 0 ↔ n9ClearedDicksonPoly(279018).map(...).eval x = 0`
for every `x : K`; conjoin both sides with the same square-factor predicate
and compose with `thQ9E4K7_pointwise`. Away from `x=-2`, cancel the nonzero
factor `(x+2)^m` in Attempt41's existing cleared-Dickson formula. At the
pole, both mapped polynomials evaluate to `1`, so both zero predicates are
false. This avoids proving full evaluation equality. Keep the separate
`F5`-to-`K` GCD-degree transfer and same-curve/statistic binding: neither is
discharged by this reduction. This is a paper proof target only; no Lean or
computation was run.

### 2026-12-03 correction — retire separate arithmetic same-curve binding

FU789 defines `m(u)` as the `D₇` fiber size and `r(u)` as the root count of
the same cubic `f_u`; FU791's `Π` is `Σ m(u)r(u) mod 2`. These are exactly
the `w₉,r₉,Z₉` definitions used in the cross-route reduction, so
`Π=Z₉ mod 2` is literal after identifying notation. FU791 explicitly fixes
the same rational map, `Q`, `G`, `e`, `m`, and denominator-cleared `C_m` that
the recurrence GCD route maps to `K`. The arithmetic “same curve/statistic”
binding is therefore not an independent open premise. Retain the genuinely
open mapped zero-predicate proof, Attempt63 package construction, and
`F₅[X]`-to-`K[X]` GCD-degree transfer. Do not confuse this arithmetic
identity with the separate incidence-curve/Jacobian or selected-surface
Frobenius/Hodge binding, which remain OPEN. This is a source-definition
comparison, not a new Lean proof or computation.

### 2026-12-03 conditional contraction — fixed-S₀ special-fiber uniqueness

The displayed-model-to-fixed-`S₀` route has two different joins. The
characteristic-zero surface identity is already conditional on the ordinary
uniqueness of smooth projective relatively minimal elliptic surfaces with the
fixed generic fiber (Follow-up 631 / internal workspace G2.2-B). For the arithmetic
special fiber, a further explicit coordinate isomorphism is not intrinsically
required: if the displayed `𝓧` and an actual good-reduction model `𝓢` of the
same `S₀` are smooth proper over the same DVR at 5, their generic surface
isomorphism is defined over `Q₅`, and both special fibers are smooth
projective K3 surfaces, Matsusaka–Mumford Theorem 1 gives a birational map of
the special fibers. Since K3 surfaces are non-ruled (`p_g=1`) and minimal,
that map is an isomorphism over `F₅`. The exact conditional theorem is written
in `2026-12-03-s0-special-fiber-matsusaka-mumford-bridge.md`.

The irreducible open inputs are now narrower and typed: (i) identify the
actual fixed-target good-reduction model `𝓢/R`; (ii) bind the generic
isomorphism over `Q₅` rather than only over `Q̄₅`; (iii) verify the two
special fibers are the specified K3s; and (iv) transport the resulting
special-fiber isomorphism into the single-carrier point-count/`H²_et`/
Frobenius/four-divisor producer required by Attempt1. A special-fiber
isomorphism transports F₅-defined divisor data and geometric Frobenius, but
does not identify their images with any separately named characteristic-zero
cycles or discharge the cycle-class/Hodge endpoint. These premises remain
OPEN/CONDITIONAL in the active evidence ledger; this reduction adds no Lean
proof, no computation, and no status promotion.

### 2026-12-03 superseding minimum — no second integral model required

For the actual fixed-target definition, the `𝓢/R` comparison in the preceding
Matsusaka–Mumford addendum is an optional route, not a minimum obligation.
Follow-up 631 defines `S₀` by the isomorphism class of a smooth projective
relatively minimal elliptic surface with the fixed generic fiber. Under
G2.1-B/C, the displayed model's characteristic-zero fiber belongs to that
class by the same generic-fiber identity and uniqueness theorem. Hence use
the displayed `𝓧/R` itself as the chosen integral model: its special fiber is
already the arithmetic surface on which the counts and Frobenius inputs are
defined. This removes the separate `𝓢/R` object, a Q₅-isomorphism to it, and
the Matsusaka–Mumford special-fiber comparison from the primary proof route.

The minimum remaining model join is the existing conditional
characteristic-zero uniqueness result, bound to the exact displayed model,
followed by the typed Attempt1 producer on that model's own special fiber.
The ordinary conditional theorem and fixed-target source provide the
mathematical route; Lean still needs one carrier for the point counts,
`H²_et`, Frobenius, four divisor classes, pairing, and twist. The separate
model-comparison result above remains correct when a second integral model is
independently prescribed, but it must not be counted as the primary route's
required lemma. Hodge-S2 remains OPEN (0/7).

### 2026-12-03 recursive reduction — replace separate N3/N6 geometry bundles

For `q=5ⁿ`, the existing finite count `q²+q+Sₙ` and infinity correction `2q+1` imply `#X=q²+3q+Sₙ+1`. The Attempt1 same-X orthogonal trace formula subtracts `1+q²+4q`, leaving exactly `Sₙ−q`. Therefore, for N3 and N6, one selected-X trace/count producer plus the character-sum identity yields the Attempt19 full-value targets `350−125=225` and `51250−15625=35625`; the separate Attempt26 surface-count/K3-trace/four-divisor-trace/residual record is not a necessary second geometry adapter.

The minimum missing join is now stated precisely: (i) establish the finite-plus-infinity count formula on the same selected `X`; (ii) instantiate Attempt1's same-`x` H²/Frobenius/four-divisor premises; (iii) bind the integer `rawCharacterSum−card(F_q)` to the resulting field-valued trace using the explicit cast and its injectivity; and (iv) bind the saved/runtime sums to the exact Attempt19 field definition. Attempt26/27 remain historical conditional evidence and an alternate expanded adapter. This contraction does not reduce the unresolved N9 receipt-to-geometric-parity implication, source-bound sum values, or fixed-product cycle-class/Hodge endpoint. No Lean or arithmetic run was performed.

### N6 second-moment split from the degree-3 parameter slice (2026-12-03)

Attempt10's family is `E_u: y²=x³+(u+1)x+2u+1`, `u=D₇(t)`. For smooth `E_u/F₁₂₅`, the extension trace satisfies `a₂(u)=a₁(u)²−250`. Thus the portion of the N6 character sum indexed by `t∈F₁₂₅` is the negative second moment `−Σ_t a₁(D₇(t))²` plus `250` per smooth parameter, with singular-fiber terms separated. In characteristic 5 the cubic discriminant vanishes exactly when `u³=1`, so the exceptional parameter condition is `D₇(t)^3=1`. The remaining N6 parameters lie in `F₂₅\F₅` or have exact degree 6 over `F₅`.

This is not a derivation of N6 from the scalar N3 sum: that sum gives only a first moment, while the F₁₂₅ slice already requires a second moment; the outside-field subtotal also remains. The second moment, singular corrections, and outside-field subtotal modulo 37,500 are a candidate smaller arithmetic interface, all OPEN. This is a conditional trace identity from the source-defined cubic family, not a verified count or Lean result. No computation or test was run.

### N9 recurrence/GCD interface source availability correction (2026-12-03)

The proposed minimum interface is still the pointwise zero-predicate iff for
FU791's mapped `C_279018` and the Attempt41 cleared recurrence polynomial,
then packaging it into Attempt63's generic GCD-degree theorem and transferring
the base-field gcd degree. However, a targeted current-workspace search for
the cited theorem names under visible Science and internal workspace `*.lean` sources found
no declaration. The visible Science Attempt41 artifact is an N2 grouped-count
adapter, not the N9 recurrence source. Thus these interfaces are reported in
prior audit notes, not currently available source evidence in the inspected
trees. Keep the formalization target conditional and PENDING source recovery;
do not infer current declaration types or kernel acceptance from a report.
This bounded search is not evidence of global nonexistence. The existing
saved `d₁`, `d₂`, and parity receipts remain arithmetic-only inputs with their
previous acceptance limits; no new GCD or Lean work was performed.

### N9 recurrence bridge simplification from the defining recurrence (2026-12-03)

With `A=X+2`, `N=X³+X+1`, `U=−N/A`, define `H₀=2`, `H₁=−N`, and `H_(n+2)=−N H_(n+1)−A²H_n`. The Dickson recurrence implies `H_n=A^nD_n(U)` by induction, so the FU791 denominator-cleared polynomial `A^m(D_m(U)−2)` equals `H_m−2A^m` coefficientwise. This can replace the pointwise non-pole/pole case split and may remove the generic Attempt63 package from the statistic comparison; coefficient-map and three-input gcd degree invariance then identify `d₂` with `d₂^rec`.

The algebra is derived from report-recorded definitions, not independently rebound to source files or Lean declarations. Therefore it is a reduced proof plan, not a closed obligation. The historical N9 source snapshots cited for the recurrences were not found in the visible current workspaces; recover exact definitions before formalization. The saved `d₁` and `Π` still yield only a conditional arithmetic bit, and the geometric Frobenius / selected-model connection remains OPEN.

### 2026-12-03 table-free conditional N9 bit — exact remaining edge

The S² records give `A₉≡(d₁−1)+d₂ (mod 2)`, with saved `d₁=979012` and
`A₉=1`; therefore `d₂≡0`. The split/nonsplit decomposition gives
`I₉≡(d₁−1)+d₂^rec (mod 2)`, where the split curve term is `d₁−1`.
The Dickson recurrence induction identifies FU791's denominator-cleared
`C_m` with the mapped first-kind recurrence polynomial. The remaining
report-level edge is Attempt63's filtered first-kind-to-second-kind GCD
reduction, bound to the same `q,Q,e`, coefficient map, and recurrence data;
coefficient-map invariance then preserves the base-field three-input GCD
degree. Conditional on these exact source/package bindings,
`d₂^rec=d₂` and hence `I₉≡A₉≡1`.

This route does not require the 124,088 length-9 x-orbit table or the 124,027
image-orbit certificate as premises. Its current limitation is source and
receipt binding: the original Attempt41/63/FU791 source bytes are not in the
currently inspected Science/internal workspace trees, and the S² arithmetic inputs remain
historical/report-bound here. The public `S26-N9-*` note is not used. Even a
source-bound N9 bit would leave the fixed-`S₀` Frobenius/divisor producer and
the Hodge/cycle-class conclusion open; Hodge-S2 remains OPEN (0/7).

## 2026-12-03 correction — N3 parity has a conditional S3 route

The genus-9 curve branch does not need the unavailable exact
`N3=123` / `N3 mod 4=3` payload merely to know `N3` is odd. The saved
`S3=350` source computes the character sum for
`R(t,x)=x^3+x+1+(x+2)D7(t)`. Since `chi(z)≡1−[z=0] (mod 2)`, the zero-locus
affine incidence count `Z3` satisfies `Z3≡125^2−S3≡1 (mod 2)`. The audited
two-point rational boundary and unibranch-normalization facts transfer this
to `N3` parity. This is a conditional route from a historical saved artifact,
not a fresh run or formal proof; the primary exact N3 payload and N3 mod 4
remain unavailable. It avoids the separate displayed-surface H2/divisor
trace binding for this parity bit, but does not close selected-S0 geometry.

Thus the reciprocal-Jacobian relation may use `N3 mod 2=1` under this route,
reducing its general `n3·alpha XOR delta=1` form to `alpha XOR delta=1`.
It still leaves the pair `(N6 mod 4,delta)` unresolved and conditional on the
saved N9 arithmetic bit, same-curve FU791/797 identity, incidence boundary,
and F8 reciprocal-J2 premises. No computation, Lean run, or test was done.


### 2026-12-03 — N3/N6 trace residues normalized separately

For the FU534 minimal coefficient interface, the established N3/N6 trace
contract
`s3 ≡ 225 (mod 750)` and
`s3^2−3*s6 ≡ 56250 (mod 112500)` can be supplied equivalently as
`s3 ≡ 225 (mod 750)` and `s6 ≡ 35625 (mod 37500)`. The equivalence is
exact: the first congruence fixes `s3^2 ≡ 50625 (mod 112500)`, after which
the second is equivalent to `3*s6 ≡ 106875 (mod 112500)`, hence the stated
mod-37500 residue. The separate form is preferable for a typed point-count
producer because it avoids a nonlinear post-processing target. It is not a
reduction in the number of required residue bits.

With Newton, these yield `A=−s3/75 ≡ 7 (mod 10)` and
`B=(s3^2−3*s6)/56250` an odd integer. Odd `s9` remains an independent
conditional input; the selected-model point-count/Frobenius/divisor binding
and direct producers of the typed count residues remain open. No new
calculation, Lean run, or test was performed.

The two moduli are sharp for this coefficient contract. The `A` condition is
equivalent to `s3≡225 (mod 750)`. With that residue fixed, shifting `s6`
by 18750 shifts B by −1 and reverses its parity, so the s6 condition cannot
be omitted. The reduction is therefore representational/producer-facing, not
a reduction in the number of independent residue bits.


### Exact type reconciliation for the N3/N6 producer

The pointed-count target is bound to the exact type used by Attempt10/11:
`Fintype.card (thP4A8_attempt10_pointedFiberPoints
(K := thN6F3_attempt9_field n))`. Attempt9 defines
`thN6F3_attempt9_field n` as an abbreviation for `GaloisField 5 n`, so the
shorter notation is definitionally the same field; this is not a type mismatch.
Attempt10's theorem gives the general identity
`C_n^pt=q_n^2+q_n+rawCharacterSum_n` and labels the one `Option.none` per t
as combinatorial, not scheme-theoretic infinity. Attempt11's concrete zero
residual application covers only n=1,2,4,5,7,8; it does not prove the
needed n=3,6 residues because those residuals are not zero. The remaining
arithmetic target is therefore exactly the n=3,6 congruence producer for this
pointed type (or equivalently the raw-sum residues), followed by the separate
pointed-to-resolved-fiber adapter.


### Current source readback: exact N3/N6 count producer boundary

Fresh readback of the frozen local Lean sources confirms the exact types.
Attempt9 source SHA-256
`[原本のハッシュは省略]` defines
`thN6F3_attempt9_field n` as the abbreviation `GaloisField 5 n`. Attempt10
source SHA-256
`[原本のハッシュは省略]` defines
`thP4A8_attempt10_pointedFiberPoints` and proves its cardinality is
`q^2+q+thR4S2_rawCharacterSum`; its docstring explicitly calls the added
`Option` point combinatorial, not a scheme fiber point. Attempt11 source SHA-256
`[原本のハッシュは省略]` proves a
generic count under `rawCharacterSum−q=0`, then specializes only degrees
1,2,4,5,7,8. The saved N3/N6 residuals are nonzero, so that theorem does not
produce the required degree-3/6 congruences.

The current arithmetic gap is consequently narrow and exact: produce, for
`K=thN6F3_attempt9_field 3` and `6`, the respective modular cardinalities
`C3^pt≡350 (mod 750)` and `C6^pt≡7500 (mod 37500)` (or prove the equivalent
raw-character-sum residues), then discharge the distinct geometric adapter
from this combinatorial pointed type to the selected smooth proper model.
Static source inspection only; no Lean compile, test, or computation was run.

### 2026-12-03 — real-cubic cycle-span ABI can be weakened further

The saved abstract Lean route is valid conditionally but asks for global
compatibility interfaces: `hsecond : ∀ c, (cl c).2 = act c` and
`h_compose : ∀ c d, act (compose c d) = act c * act d`. The finite-dimensional
span proof does not need either universal statement. Its exact minimal input
is a basis of the algebraic coordinate space with cycle lifts `(b_i,0)`, a
cubic field basis `1,θ,θ²`, and cycles whose second cycle-class coordinates
are those three scalars. Expanding the target's second coordinate and then
correcting its first coordinate proves surjectivity of the linear cycle-class
map.

For the real VGS branch, two independently supplied cycles suffice: the
identity/diagonal `d` with second coordinate `1`, and one transported graph
sum `g=Γ₁+Γ₋₁` with coordinate `θ`. The third coordinate is supplied by
`compose(g,g)` if its action on `T` is multiplicative for this one pair. This
replaces a global all-pairs composition law by one pairwise equation. If the
pairwise action bridge is inconvenient, the producer can instead provide a
cycle `c` directly with coordinate `θ²`; the span proof is agnostic about how
that third cycle was obtained. This is an ordinary proof/interface
minimization; it has not been formalized in Lean and does not bind `g` to the
selected fixed `S₀`.

For `θ=ζ₇+ζ₇⁻¹`, `θ³+θ²−2θ−1=0`; the rational-root test shows this cubic is
irreducible, so `1,θ,θ²` is a basis of `ℚ(θ)`. This handles only the field
algebra. Still OPEN are the same-`S₀` transport/action equality, the proof
`End_Hdg(T(S₀))=ℚ(θ)`, the actual Künneth/Hodge target isomorphism, and the
algebraic coordinate lifts. Hodge-S2 remains OPEN (0/7); no Lean or tests were
run.


### 2026-12-03 — recursive reduction of the fixed-S₀ VGS cycle join

The earlier transport edge unnecessarily depended on `N-DISPLAYED-MODEL-IS-S0-REPRESENTATIVE` and G2.1-B/C. Follow-up 631 defines the selected `S₀` by the isomorphism class of smooth projective relatively minimal elliptic models of its fixed generic curve. The VGS a=1 member has that exact generic equation (source-recorded), and Proposition 4.6 makes it a smooth elliptic K3 when the cyclic input-K3 premise holds. It is therefore a smooth relatively minimal model with section. Miranda's uniqueness theorem (Lecture II, Proposition II.1.2 and Corollary II.1.3–4) identifies it with the selected `S₀` over `P¹_C`. Pushing `Γ₁+Γ₋₁` along the product isomorphism transports its algebraicity and action. The graph records this shorter edge as `H-VGS-CYCLE-TRANSPORT-TO-FIXED-S0`, with inputs `N-VGS-FIXED-A1-GRAPH-CYCLE`, `N-VGS-CYCLIC-INPUT-K3`, and `N-S0-MINIMAL-REGULAR-MODEL-CLASS`.

This eliminates the G2.1-B/C smooth-projective/relative-minimality construction from characteristic-zero cycle transport, conditional on the source-recorded target definition, exact generic equation match, VGS input-K3 premise, and standard uniqueness theorem. It does **not** eliminate G2.1-B/C from the separate arithmetic join identifying the displayed integral family and special fiber with `S₀` for N9/Frobenius evidence. Still open are second-review acceptance of the input-K3 derivation; the arithmetic same-model/special-fiber binding; the Attempt19 field/action and Künneth adapters; the real-branch endomorphism-field/dimension statement; and algebraic basis-cycle lifts. The CM branch remains separate. No status is promoted and no Lean/tests were run.


### 2026-12-03 — VGS cyclic-input K3 premise: ordered minimality check

The VGS Proposition 4.6 hypothesis concerns `E₀` with
`Y²=X³+(t⁷+1)X+(2t⁷+1)`, not the a=1 target. A source cross-check against
Schütt–Shioda, *Elliptic Surfaces*, §§4.9, 6.5, 8.2, 6.8/Thm. 6.12 found
that the local argument should be stated in this order: (i) `2A−B=1` proves
finite-place minimality; (ii) the degree-7 coefficients force the least weight
`n=2`; (iii) the `n=2` infinity chart has orders `(1,5)`, verifying infinity
minimality. The minimal weight satisfies `n=χ(O_E)` and the `n=2` case is an
elliptic K3; equivalently the fundamental line bundle is `O(2)`. The canonical
formula and `Pic⁰(E)≅Pic⁰(P¹)` then give `K_E=O_E` and `H¹(O_E)=0`. This
ordering removes the possible circular reading in the earlier prose, which
used the `L=O(2)` infinity transform before explaining why degree forces
`n=2`. The derivation is now source-checked at the ordinary-mathematics level,
but remains not Lean-verified and not accepted by a second reviewer. The
separate a=1 K3/model-identity premises are still required to transport the
cycle to fixed S₀. No theorem status is promoted.


### 2026-12-03 — smaller real-cubic cycle-class ABI

**Conditional theorem (ordinary linear algebra):** For a ℚ-linear `cl:C→A×E`, it is enough to have (i) algebraic lifts `(a,0)` for all `a∈A`, (ii) `E=ℚ(θ)` with basis `1,θ,θ²`, and (iii) three actual cycle-class witnesses whose second coordinates are exactly `1,θ,θ²`. Expand an arbitrary `E` coordinate in that basis, combine the three cycles, correct the resulting first coordinate with an algebraic lift, and add the requested first-coordinate lift.

**Recursive reduction:** the saved Attempt4/19 source instead exposes universal `hsecond` and `h_compose`. Neither universal law is mathematically needed for this span step. If the θ² witness is `g∘g`, one pairwise action-composition equation suffices; if a direct θ² cycle is produced, even that equation disappears. Keep the saved Lean theorem as a historical conditional artifact; do not say it proves the reduced interface.

**Smallest fixed-object gap:** construct and type-bind those three coordinate witnesses and the algebraic-coordinate lifts for the actual cycle-class/Künneth map on the named `S₀×S₀`, and identify the cubic `E` with the relevant Hodge-endomorphism branch or discharge the CM/degree alternative. The characteristic-zero VGS transport supplies only a conditional candidate for `g`; it is not yet bound to Attempt19's `Cycle`/`act` or the actual Künneth target. No Lean run or formalization was performed; Hodge-S2 remains OPEN (0/7).


### 2026-12-03 — exact finite-coordinate replacement for the saved Künneth ABI

The existing `KunnethProductCycleBasis.lean` source already reduces the algebraic block to 18 explicit coordinate equations (two endpoints and 16 divisor external products) for `KunnethAlgebraicPart A = (ℚ × (A ⊗ A)) × ℚ`. Its remaining real-cubic requirements are more general than the resulting span needs. With a cubic power basis `1,θ,θ²`, add three cycles whose full cycle-class coordinates are exactly the three basis vectors in the `EndField` factor and zero in the algebraic factor. Then these 21 cycles are preimages of a basis of `KunnethAlgebraicPart A × EndField`, so the linear map is surjective. This direct-coordinate criterion needs no action map, universal second-coordinate compatibility, or composition operation.

**Exact unresolved fixed-S₀ producer:** show the 18 existing algebraic coordinate identities and the 3 transcendental coordinate identities for the actual cycle-class map on the selected `S₀×S₀`; identify the abstract target with `Hdg⁴(S₀×S₀,ℚ(2))`; and identify the real cubic field factor with `End_Hdg(T(S₀))` or discharge the endpoint by the distinct CM/degree route. Existing Lean exit-0 artifacts prove only the older conditional interfaces. No Lean run/formalization was performed.


#### Constructing the three pure cubic coordinates without a projector

The three direct witnesses need not be new geometrically pure correspondences. Once the 18 algebraic Künneth basis cycles are available, take each raw cycle `z ∈ {Δ, Γ, Γ∘Γ}` and write its algebraic block coordinate as a linear combination of that basis. Subtract the corresponding algebraic cycle combination. Every subtracted cycle has EndField coordinate zero, so the corrected cycles have coordinates `(0,1)`, `(0,θ)`, `(0,θ²)` provided the actual correspondence-action-to-EndField projection is identified. This is finite coordinate elimination by algebraic cycles; it does not require an algebraic projector on cohomology. The target identification must still establish that the decomposition, this projection, and the cycle-class map all refer to the same selected `S₀×S₀`.


### 2026-12-03 — exact residual action-coordinate interface

The action-to-EndField coordinate has a standard formula: use the cup pairing `B` to map a Künneth tensor `Σ vᵢ⊗wᵢ` to `x↦ΣB(vᵢ,x)wᵢ`. Existing abstract Lean code proves the contraction formula for arbitrary nondegenerate `B`; VGS source audit fixes its graph convention and identifies `Γ₁+Γ₋₁` with the real trace generator. The ordinary geometric bridge is therefore clear conditionally. The unresolved obligation is to define and bind this exact map for the actual `H²(S₀)`, its `NS⊕T` decomposition, the rational cycle-class map, and the Hodge endomorphism coordinate. Also establish the real-field equality (or use the separate CM/degree branch). Do not count the abstract pairing lemma as that geometric/Hodge identification.
### 2026-12-03 — N9 recurrence sources recovered in the a separate research copy peer tree

The exact FU791 report and the previously cited Attempt41/Attempt3/Attempt63
source files are readable in `[ローカルパス省略]` (read-only peer
evidence). This corrects the narrower earlier statement that they were not
found in the Documents Science or internal workspace trees. SHA-256 readback:

- FU791 report: `[原本のハッシュは省略]`.
- Attempt41 source: `[原本のハッシュは省略]`.
- Attempt3 filtered-root source: `[原本のハッシュは省略]`.
- Attempt63 source: `[原本のハッシュは省略]`.

Attempt41 defines `A=X+2`, `N=X³+X+1`, the homogeneous Dickson recurrence
`H₀=2, H₁=−N, Hₙ₊₂=−N Hₙ₊₁−A²Hₙ`, and
`C̃ₙ=Hₙ−2Aⁿ`. Its accepted pointwise theorem says, for `A(x)≠0`,
`C̃ₙ(x)=A(x)^n(Dₙ(−N(x)/A(x))−2)`; the saved pole theorem gives
`C̃₂₇₉₀₁₈(−2)=1`. FU791 defines its `C_m` by the same denominator-cleared
Dickson expression over `F₅[X]`, with `m=279018`,
`Q=(X³−X+2)(X³+3X)=N²−4A²`, and `e=976562`. Induction on the shared
two-step recurrence gives the ordinary polynomial identity
`AⁿDₙ(−N/A)=Hₙ`, hence `C_m=H_m−2A^m`. This named cross-artifact equality
is not itself a theorem in the inspected Lean source; Attempt41 supplies the
pointwise field identity and FU791 supplies a report definition.

Attempt3's source contains the pointwise filtered-root equivalence
`(C̃₂₇₉₀₁₈(x)=0 ∧ Q(x)^976562+1=0) ↔ H₁₃₉₅₀₈(x)=0`. Attempt63 contains the
generic `thQ9E4K7_GcdDegreeData` and `thQ9E4K7_degreeFromData` API. Its exact
saved package uses `q=X^(Nat.card K)−X`, `K=F_(5^9)`, mapped `C̃`, mapped
`Q^e+1`, and mapped `H`; `Nat.card K=5^9` is a separate theorem. Saved
`compile.exit=0` and OLean files were read for Attempts 3 and 63; Attempt41's
report records its accepted pointwise factorization and OLean. These are
historical peer-tree artifacts, not a new compile or a current
Documents-tree dependency.

The orbit reduction counts `w(u)r(u)`, not the number of odd-weight orbits
alone. For exact-degree-9 `u`, `u≠1` and `gcd(3,5^9−1)=1`, so the cubic
discriminant `u³−1` is nonzero. If `u∈U` its separable cubic therefore has
one or three roots, making `r(u)` odd; `w(u)` is odd on the Dickson image,
with the weight-four exceptions `±2` confined to degree one. Thus the
degree-nine contribution is exactly the intersection-orbit bit `I₉`. The
degree-three slice contributes 22 bits (even total), and the explicit
degree-one five-value table has even dot product. This is why `I₉` is the
correct exact-degree-nine target; `w(u)` parity by itself is insufficient.

The minimum table-free parity transfer is now precise: construct a fresh
Attempt63 generic-data value with its same `q,f,h`, but set `c` to the
coefficient-mapped FU791 `C_m`; prove its pointwise field by the recurrence
identity followed by Attempt3's filtered-root theorem; then apply
`degreeFromData`. Separately prove that the injective coefficient map
`F₅→F_(5^9)` preserves the monic three-input gcd degree by an iterated
Bézout argument. No GCD degree needs to be evaluated. Under these joins,
FU791's `A₉≡(d₁−1)+d₂`, saved `d₁=979012`, and historically accepted
arithmetic-only `A₉=1` imply `d₂` even and then
`I₉≡(d₁−1)+d₂^rec≡1`. This avoids both the 124,027 image-orbit certificate
and the unauthenticated 124,088 x-orbit table as premises.

Still open: formal construction of FU791's named `C_m` over `F₅` and its
map to Attempt41's integer recurrence; applying Attempt63's generic API to
that changed `c`; the `F₅`-to-`K` three-input gcd-degree transfer; and
source/receipt binding for `A₉,d₁`. The arithmetic bit still needs binding
through the incidence-curve/Jacobian and displayed surface to exact fixed
`S₀`; it does not prove the Hodge or cycle-class endpoint. No Lean command,
GCD, computation, test, or external write was performed. Hodge-S2 remains
`OPEN (0/7)`.

### 2026-12-03 recursive contraction — reuse the fixed Attempt63 package

The preceding “minimum table-free parity transfer” still proposes building a
new generic-data package and proving its pointwise field. A shorter formal
target is available conditionally on Attempt63's fixed `c` field being the
mapped first-kind recurrence polynomial. Over `R=F₅[X]`, put `A=X+2`,
`N=X³+X+1`, `H₀=2`, `H₁=−N`, and
`Hₙ₊₂=−N Hₙ₊₁−A²Hₙ`. In `R[A⁻¹]`, induction from
`D₀=2`, `D₁=U`, `Dₙ₊₂=U Dₙ₊₁−Dₙ` proves
`Hₙ=AⁿDₙ(−N/A)`. Injectivity of `R→R[A⁻¹]` then identifies the
denominator-cleared FU791 polynomial coefficientwise as `Cₙ=Hₙ−2Aⁿ`.
This is an ordinary recurrence proof for all `n`, including `279018`; it
avoids a pointwise pole split and can bind directly to the fixed package's
`c` field.

The other package inputs bind by `Nat.card K=5⁹` for
`map(X^(5⁹)−X)=q`, and `Q=N²−4A²` for
`map(Q^976562+1)=f`. The fixed Attempt63 degree theorem then yields its
second-kind GCD degree without a custom package, new pointwise equivalence,
root-count theorem, GCD evaluation, or orbit table. This is an ordinary
algebraic contraction and a proposed Lean type target, not verified kernel
evidence; exact source readback must confirm the fixed package fields and
consumer theorem before formalization.

Keep the coefficient-field transfer separate. For `F₅→K`, map the monic
three-input gcd. The gcd is a Bezout combination of the inputs (apply the
two-polynomial Bezout identity twice); the mapped identity and divisibility
show it remains the monic gcd, with unchanged degree. Hence the conditional
chain is `d₂_FU791,F₅=d₂_FU791,K=d₂_Attempt63,K=d₂_rec,K`. With saved
`A₉=1`, `d₁=979012`, and `Π≡(d₁−1)+d₂`, this implies `I₉≡1` only after
all polynomial/package bindings and arithmetic receipt bindings are accepted.

Current source status: a bounded search of visible `.lean` files under
a separate research copy, internal workspace, and a separate research copy found no cited N9 declarations.
Earlier peer-tree hashes and compile receipts are historical evidence, not
current exact source or consumer-type readback. Mark fixed-package `c` match
and theorem application `PENDING SOURCE READBACK`; do not formalize from the
report alone. No Lean, GCD, computation, test, C++, or external write was
performed. Hodge-S2 remains `OPEN (0/7)`.

### 2026-12-03 route comparison correction — do not overstate fixed-package minimality

The fixed-package coefficient route is an alternative to, not a proven
strict improvement over, the custom generic-data route. It asks for the
stronger coefficientwise statement that mapped FU791 `C_m` equals Attempt63's
fixed recurrence `c`; in exchange it avoids constructing a custom data value
and proving that value's pointwise field. The custom-data route asks only for
the weaker zero-predicate equivalence over `K`, conjoined with the unchanged
square-factor predicate, but has a data-construction/API-composition step.
Both still require exact `q`/`f` parameter binding and the same
`F₅→K` three-input gcd-degree invariance. Since the exact N9 source types are
not currently readable in the visible trees, the relative Lean-code or proof
cost is `UNKNOWN`. Keep both routes in the dependency graph; choose only after
source recovery and exact type comparison. No Lean or computation was run.


### 2026-12-03 — explicit pole exclusion for the cleared FU791 recurrence

Set `A=X+2`, `N=X³+X+1`, `m=279018`, and define `H₀=2`, `H₁=−N`,
`Hₙ₊₂=−N Hₙ₊₁−A²Hₙ`, `Cₘ=Hₘ−2Aᵐ`. At `x=−2` in `F₅`,
`A(x)=0` and `N(x)=−9=1`. Thus for every `n≥1`, the specialized recurrence
is `Hₙ₊₂(−2)=−Hₙ₊₁(−2)`, so `Hₙ(−2)=(−1)ⁿ`; since `m` is even,
`Cₘ(−2)=1`. The cleared polynomial therefore has no root at the pole.
For `x≠−2`, `A(x)≠0`, and the denominator-clearing identity gives
`Cₘ(x)=0 ↔ Dₘ(−N(x)/A(x))=2`. This is the minimal boundary check needed
to transfer the non-pole Dickson root predicate to the cleared-polynomial
root set without an exceptional-root correction.

The calculation is an ordinary hand derivation in characteristic five, not a
Lean check or GCD evaluation. Its use as a FU791 cross-artifact lemma remains
conditional on binding the report-defined `Cₘ` to the recurrence polynomial;
it establishes neither the parity result nor the fixed-`S₀` Frobenius/Hodge
bridge. Graph node `N9-FU791-POLE-EXCLUSION-CLEARED-POLYNOMIAL` records this
boundary obligation.


### 2026-12-03 — Euler predicate and squarefree root-set compression

Let `K=F_(5⁹)`, `q=|K|=5⁹`, `e=(q−1)/2=976562`, and
`f(X)=Q(X)^e+1`. Since `Kˣ` is cyclic of order `2e`, for nonzero `z`,
`z^e=1` exactly on squares and `z^e=−1` exactly on nonsquares; for `z=0`,
`z^e+1=1`. Therefore `f(x)=0` iff `Q(x)` is a nonsquare. Also
`g=X^q−X` has every element of `K` as a root and `g′=−1`, so it is
squarefree. Consequently

```text
deg gcd(g, Cₘ, f)
  = # { x ∈ K : Cₘ(x)=0 and Q(x) is a nonsquare }.
```

This identity explains exactly what the three-input GCD degree measures; no
root multiplicity correction or enumeration of all `q` field elements is
needed for the abstract equivalence. Together with `Cₘ(−2)=1`, the rational
parameter's pole contributes no exceptional root. This is precisely the
non-split recurrence bit `d₂^rec`, not by itself the full weighted orbit
statistic `Σ w(u)r(u)`, its numerical parity, or a Frobenius trace for fixed
`S₀`. Exact FU791/Attempt63 polynomial and field-parameter binding remains
open, and this lemma has not been Lean-verified.


### 2026-12-03 — specialized scalar-extension alternative via the split ambient polynomial

The generic `F₅→K` three-input GCD-degree transfer was planned by iterated
Bézout identities. For this exact family there is a specialized alternative.
Let `K=F_(5⁹)`, `g=X^(5⁹)−X`, and `p,r∈F₅[X]`. The derivative of `g`
in characteristic five is `−1`, and every `x∈K` satisfies `x^(5⁹)=x`;
therefore `g` splits over `K` into distinct linear factors. The monic GCD
over `F₅` and the monic GCD after mapping coefficients to `K` have exactly
the same common-root set inside `K`. Each GCD divides the split-squarefree
`g`, so its degree is the cardinality of that set. Hence their degrees are
equal, without a generic Bezout/base-change theorem.

This trades generality for use of the already required splitting fact for
`X^q−X`. It is a conditional ordinary proof plan for the FU791 triple, not
a Lean result. It may reduce formal dependencies, but relative proof/code
cost against the general iterated-Bezout lemma is `UNKNOWN` until the exact
consumer signature and Lean APIs are available. It does not evaluate `d₂`
or supply its parity. Graph node `N9-SPLIT-SQUAREFREE-GCD-DEGREE-TRANSFER`
records this as an alternative to the generic scalar-extension node.


### 2026-12-03 — shrink the FU791 consumer to one parity bit

The final arithmetic join does not consume the full integer value of the
FU791 second GCD degree. It uses only
`Π ≡ (d₁−1)+d₂_FU791 (mod 2)` and the branch identity
`I₉ ≡ (d₁−1)+d₂_rec (mod 2)`. With the historical inputs `Π=1` and
`d₁=979012` (even), FU791's relation forces `d₂_FU791≡0`. Therefore the
minimum cross-route interface is only

```text
d₂_FU791 ≡ deg_K gcd(X^(5⁹)−X, C̃_279018, Q^976562+1)  (mod 2).
```

Proving equality of the full degrees, or evaluating either degree, is stronger
than this consumer requires. The split-squarefree root-set argument above
can establish full equality once the exact FU791 and Attempt63 predicates
are bound; the acceptance target should nevertheless be the one-bit
congruence. Given that one bit, `d₂_rec` is even and `I₉` is odd. This
remains conditional on historical arithmetic receipts and source binding; it
does not identify `I₉` with a Frobenius trace for the selected `S₀`. Graph
nodes `N9-D2-PARITY-ONLY-TRANSFER` and
`N9-I9-PARITY-FROM-MINIMAL-D2-BINDING` make the reduced consumer explicit.


### Evidence boundary for the one-bit arithmetic consequence

The bit deduction uses the historical FU791 relation
`Π ≡ (d₁−1)+d₂_FU791 (mod 2)` and the saved verifier value `Π=1`, plus
reported `d₁=979012`. These are recorded prior inputs, not results replayed in
this turn. They imply `d₂_FU791≡0`; the only remaining arithmetic interface
to the recurrence route is the one-bit equality
`d₂_FU791≡d₂_rec (mod 2)`. The graph now isolates the historical premise as
`N9-FU791-SAVED-PI-RELATION`; its status does not elevate the saved calculation
to fresh verification or geometry evidence.


### 2026-12-03 source readback correction — exact pointwise FU791/Attempt41/Attempt63 interface

A direct read of the peer artifacts now resolves the source-availability
uncertainty recorded in earlier entries (those entries remain historical
search snapshots). The current FU791 report exists at
`[ローカルパス省略]`, SHA-256
`[原本のハッシュは省略]`. It
defines `C_m=d^m(D_m(−N/d)−2)` as a denominator-cleared `F₅` polynomial,
with `D₀=2`, `D₁=U`, and the same second-order Dickson recurrence used in
Attempt41.

Attempt41 source
`[ローカルパス省略]` has SHA-256
`[原本のハッシュは省略]`. Its
`thL8P3S6_clearedPolynomial_matchesRecordedDicksonFormula` states, for every
field and every `x+2≠0`, that the mapped integral recurrence polynomial
evaluation is `(x+2)^m * (D_m(−N/(x+2))−2)`. Its
`thL8P3S6_clearedDicksonAtPole_279018` gives value `1` at `x=−2`. The
Attempt41 report records a successful Lean 4.35.0 compile of the file and
no `sorryAx` for its reported accepted theorem. Thus the FU791 and recurrence
zero predicates agree pointwise on `K`, including the pole, by ordinary
formula matching plus the separate pole value. This is weaker than and does
not require coefficientwise equality in `F₅[X]`.

Attempt63 source
`[ローカルパス省略]` has SHA-256
`[原本のハッシュは省略]`; its
report SHA is `[原本のハッシュは省略]`.
The saved `logs/compile.exit` is `0`, and the report records an OLean, standard
axioms only, and no `sorryAx`. `thQ9E4K7_GcdDegreeData` has a pointwise field
`(c.eval x=0 ∧ f.eval x=0) ↔ h.eval x=0`; `thQ9E4K7_pointwise` fills it
for Attempt63's exact recurrence `c`, square-factor `f`, and second-kind `h`.
The exact package fixes `q=X^(Nat.card K)−X`, and
`thQ9E4K7_cardExact` proves `Nat.card K=5⁹`.

Therefore the remaining Lean target is now sharply typed: replace only the
`c` zero predicate in that package by the FU791 `C_m` zero predicate on
`K`, using the Attempt41 off-pole formula and pole case; retain the identical
`Q^e+1` predicate; then compare the F₅ and K gcd degrees through the common
root set of the split-squarefree `G=X^(5⁹)−X`. This provides full degree
equality if accepted, stronger than the final arithmetic consumer's one-bit
mod-2 equality. No such combined adapter was compiled here; no GCD degree or
parity was evaluated. The previous “fixed c source unavailable” statements
are superseded only as a source-availability claim, not as proof-status
claims.

### 2026-12-03 Mathlib GCD-map contraction — direct coefficient-extension route

A read-only inspection of the exact Science Mathlib checkout found a direct
API route for the coefficient-field step. In Mathlib commit
`[内部の識別子は省略]` (`v4.35.0`),
`Polynomial.gcd_map` in
`Mathlib/Algebra/Polynomial/FieldDivision.lean` (source SHA-256
`[原本のハッシュは省略]`,
lines 460–463) gives `gcd (p.map φ) (r.map φ) = (gcd p r).map φ`
for field coefficients. `Polynomial.natDegree_map_eq_of_injective` in
`Mathlib/Algebra/Polynomial/Degree/Lemmas.lean` (SHA-256
`[原本のハッシュは省略]`,
lines 286–292) preserves the degree under an injective coefficient map.

Applying `gcd_map` twice and then `natDegree_map_eq_of_injective` gives the
exact three-input transfer needed here, for `φ : F₅ →+* K` injective and
`g,p,r : F₅[X]`:

The `gcd_map` signature also requires `DecidableEq F` and `DecidableEq K`; classical instances provide these for the present finite fields.

```text
natDegree (gcd (gcd g p) r) =
  natDegree (gcd (gcd (map φ g) (map φ p)) (map φ r)).
```

This is a direct, general coefficient-extension lemma. It is preferable as
the first formalization candidate to the earlier split-squarefree root-set
argument for this particular degree transfer: it does not need `g` to split
or be separable. It does not remove the split/separable hypotheses used
inside Attempt63's separate filtered-root-set theorem. The exact `F₅→K`
instantiation, the FU791 `C_m` coefficient binding, and the composition with
Attempt63 have not been compiled; the Mathlib API readback is source evidence,
not an N9 kernel result. No GCD degree is evaluated.

#### Concrete F₅ coefficient map (read-only Mathlib source audit, 2026-12-03)

For `K := GaloisField 5 9`, Mathlib derives `CharP K 5`. The explicit map
`φ := ZMod.castHom (dvd_refl 5) K : ZMod 5 →+* K` is injective by
`ZMod.castHom_injective`. Source evidence: `Mathlib/Data/ZMod/Basic.lean`
SHA-256 `[原本のハッシュは省略]`
(definition lines 331–336; injectivity lines 392–397), and
`Mathlib/FieldTheory/Finite/GaloisField.lean` SHA-256
`[原本のハッシュは省略]`
(lines 69–73). This removes the abstract choice of an injective coefficient
map from the GCD-map transfer. It does not yet identify FU791's
integer-cast `C_m`, `Q`, and `G` with the corresponding Attempt63 package
fields after reduction to `ZMod 5` and mapping through `φ`; those exact
polynomial equalities remain open adapter obligations. This is source
inspection only, not Lean verification or an evaluated degree.

#### Exact coefficient-binding adapter split (read-only source comparison, 2026-12-03)

The proposed F₅-to-K degree transfer can be composed with Attempt63 only after
one cast-hom compatibility lemma and three exact polynomial bindings are supplied.
Write `κ := Int.castRingHom (ZMod 5)` and
`φ := ZMod.castHom (dvd_refl 5) K`; the composite `φ.comp κ` must be identified
with `Int.castRingHom K` (a ring-hom extensionality/cast lemma, not established
here). Then bind: (i) `X^(5^9)-X` mapped along `φ` to Attempt63's
`qK = X^(Nat.card K)-X`, using its saved `Nat.card K = 5^9`; (ii) FU791's
`Q=(X^3-X+2)(X^3+3X)` to the reduction of Attempt41's
`n9SquareFactorPoly = N^2-4A^2`, where `A=X+2`, `N=X^3+X+1`, since in
F₅, `N-2A=X^3-X+2` and `N+2A=X^3+3X`; and (iii) FU791's denominator-cleared
Dickson `C_m` to the reduction of Attempt41's integer recurrence polynomial
`n9ClearedDicksonPoly 279018`. The last equality needs a polynomial-level
recurrence/induction argument; Attempt41's evaluation identities alone do not
prove that coefficient-polynomial equality. The `Q^976562+1` input then follows
from (ii) and map preservation of powers/addition. Until these three bindings
are proved and composed with Attempt63's saved generic gcd-degree theorem, the
F₅ parity reduction is not connected to its K-valued consumer. This is a
precise open adapter, not a new proof.

The remaining `C_m` identity has a recurrence-sized proof shape, so it need
not expand a degree-837,054 polynomial. Over `F₅[X]`, put `A=X+2`,
`N=X^3+X+1`, and define `H₀=2`, `H₁=−N`,
`Hₙ₊₂=−N·Hₙ₊₁−A²·Hₙ`. In the fraction field, induction on the Dickson
recurrence `D₀=2`, `D₁=U`, `Dₙ₊₁=U·Dₙ−Dₙ₋₁` gives
`Hₙ=A^n Dₙ(−N/A)`. Thus the cleared expression is `C_m=H_m−2A^m`,
which is exactly the reduction of Attempt41's `n9HomogeneousPoly m − 2A^m`
once coefficient mapping is shown to commute with its recurrence. The intended
formal bridge is therefore a generic induction lemma plus coefficient-map
recursion, not a finite expansion. This proof shape is mathematical
derivation only; it remains unformalized and unverified.

### 2026-12-03 source-availability erratum — archived peer is readable

The preceding bounded-search statement that Attempt41/Attempt63 source bytes
were unavailable was too strong. Direct `Path.is_file`, `Path.resolve`, source
readback, and SHA-256 checks now confirm both files are readable through the
`[ローカルパス省略]` peer path; both resolve physically under the
read-only `[ローカルパス省略]` tree. Attempt41 source SHA-256 is
`[原本のハッシュは省略]`;
Attempt63 source SHA-256 is
`[原本のハッシュは省略]`.
The exact recurrence and `GcdDegreeData` fields were read back from these
bytes. This supersedes only the “source unavailable” claim: these are
read-only archive-peer sources, not an active writable checkout or a fresh
Lean result; the saved compile receipts remain historical, and N9 input
bindings plus arithmetic/geometry acceptance remain open. No archive write,
Lean run, test, or calculation occurred.

### 2026-12-03 N9 GCD ↔ multiplication-kernel bridge (paper derivation)

For a field `k`, a monic nonzero `G∈k[X]`, and `c,f∈k[X]`, let
`A=k[X]/(G)` and define the `k`-linear block multiplication map
`Ψ:A→A×A`, `a↦(c·a,f·a)`. Then

```text
finrank_k (ker Ψ) = natDegree (gcd (gcd G c) f).
```

Proof: put `h=gcd(c,f)`. The Bézout relation for `c,f` shows
`G∣ca` and `G∣fa` iff `G∣ha`; thus `ker Ψ=ker(M_h)`. Put
`d=gcd(G,h)`, `G=dG₁`, `h=dh₁`, with `gcd(G₁,h₁)=1`. Then
`G∣ha` iff `G₁∣h₁a`, and Bézout for `G₁,h₁` makes this equivalent to
`G₁∣a`. The map `k[X]/(d)→ker(M_h)`, `[b]↦[G₁b]`, is a linear
isomorphism, so the kernel dimension is `deg d`. This is an exact
characteristic-free algebraic bridge; it does not use `G` squarefree.

For N9, the corresponding matrix has `dim A=deg G=5^9=1,953,125`
columns and twice that many output coordinates. The identity connects GCD and
linear-algebra routes but does not itself compute the nullity or reduce data
size. A determinant-zero test detects only positive nullity, not its parity;
without a compressed rank/nullity certificate this route is not presently
cheaper than the 124,027-row route or the direct GCD-degree transfer. The
lemma is paper-derived and not Lean-checked.

### 2026-12-03 N9 resultant / characteristic-polynomial bridge

Let `K=F_(5^9)`, `g=X^(5^9)-X`, and let `h` be Attempt63's mapped
second-kind polynomial. Since `g` is monic, split, and separable over `K`,
CRT identifies `K[X]/(g)` with the product of copies of `K` indexed by its
distinct roots. Multiplication by `h` is diagonal there, with eigenvalues
`h(α)`. Therefore its characteristic polynomial is

```text
χ_h(T) = ∏_{g(α)=0}(T-h(α)) = Res_X(g(X), T-h(X)).
```

The multiplicity of the factor `T` in `χ_h` is the number of roots `α` of
`g` with `h(α)=0`, hence `natDegree(gcd(g,h))`. Attempt63's saved pointwise
filtered-root equivalence and generic gcd-degree theorem identify this with
`d₂_rec,K = natDegree(gcd(g,c,f))`. Combining with the block-kernel lemma
gives the exact chain `d₂_rec,K = dim_K ker(a↦(ca,fa)) = ord_T Res_X(g,T-h)`.
The determinant `χ_h(0)` only detects whether this multiplicity is positive;
the parity target requires the full `T`-adic order. Forming the characteristic
polynomial/resultant still has degree `5^9` in `T`, so this is a bridge among
GCD, multiplication, and resultant routes, not a demonstrated computational
compression. The statement uses the historical Attempt63 package inputs and
remains conditional on FU791-to-package binding; no matrix/resultant was
computed and no Lean theorem was run.

### 2026-12-03 N9 second-kind recurrence degree ceiling

Using the recorded second-kind recurrence `U₀=1`, `U₁=−N`, `Uₙ₊₂=−N Uₙ₊₁−A²Uₙ`, with `deg N=3`, `deg A=1`, and monic `N`, induction yields `deg Uₙ=3n`: the first summand has degree `3n+6` while the second has degree at most `3n+2`, so their leading terms cannot cancel. The leading coefficient remains `±1`, so the degree also survives coefficient reduction to characteristic 5. Thus for the mapped polynomial `h=U₁₃₉₅₀₈`, `deg h=418,524` and the still-unknown target satisfies `0 ≤ d₂=deg gcd(X^(5^9)−X,h) ≤ 418,524`. Equivalently this bounds the T-adic order of the resultant in the preceding bridge. This is a recurrence-based paper derivation, not a computed gcd/resultant or parity proof; it does not lower the 1,953,125-dimensional quotient representation or establish a cheaper algorithm. The historical FU791-to-Attempt63 input binding remains open, and no Lean theorem was run.

The saved conditional evenness of this GCD degree can be transported through the resultant-order identity, yielding a conditional even T-adic order. This is recorded as `N9-RESULTANT-T-ORDER-EVEN-CONDITIONAL` in the dependency graph; it adds no independent parity evidence and inherits the FU791/package and field-extension binding gaps.

### 2026-12-03 Recursive modular-Frobenius reduction for the N9 GCD

Let `h∈F₅[X]` be the monic normalization of the exact mapped second-kind polynomial, and define `r₀=X mod h`, `rᵢ₊₁ = rem_h(rᵢ⁵)` for `i=0,…,8`. Induction in the quotient ring gives `rᵢ ≡ X^(5^i) (mod h)`, because raising a congruence to the fifth power preserves it in characteristic 5. Thus `r₉−X ≡ X^(5⁹)−X (mod h)` and

```text
gcd(h, X^(5^9)−X) = gcd(h, r9−X)
```

up to monic normalization. This computes the same GCD degree without materializing the degree-1,953,125 polynomial `X^(5^9)−X` or enumerating 124,027 image-orbit rows. The state polynomials have degree `<418,524`; each pre-reduction fifth power has degree at most `2,092,615` and is sparse (at most 418,524 nonzero terms). This gives a concrete nine-step modular route, but no runtime or certificate-size superiority is established: each reduction can still be expensive, and the exact mapped `h` / FU791 package binding remains open.

A checkable computation could retain `h`, the nine remainders and quotient identities `rᵢ⁵=qᵢh+rᵢ₊₁`, then a monic candidate gcd `d` with divisibility identities and a Bézout identity for `(h,r₉−X)`. The certificate size and verification cost must be measured against the existing row certificate before claiming compression. The current saved full JSON artifacts `n9-global-arithmetic-parity-certificate-v2.json` and `n9-global-arithmetic-parity-certificate-v3-independent.json` are each 20,713,010 bytes; the reconstruction records 124,027 rows for this certificate family. The nine dense quotient polynomials could each have up to 1,674,092 coefficients, so explicit quotient serialization has no established 1/100 data advantage; sparse/binary encodings or verifier-recomputed reductions would need separate measurement and trust analysis. No remainder, gcd, parity value, or Lean theorem was computed here.

### 2026-12-03 Root-of-unity bridge: second-kind roots are the nonsplit D7 image

Let `q=5^9`, `m=(q+1)/7=279018`, and `n=m/2−1=139508`. Let `P₀=1`, `P₁=Y`, `Pₖ₊₁=Y Pₖ−Pₖ₋₁` be the monic second-kind Dickson/Chebyshev sequence. The identity

```text
Pₙ(z+z⁻¹) = (z^(n+1)−z^(−n−1))/(z−z⁻¹)
```

shows that its roots are `z+z⁻¹` for `z^m=1`, `z≠±1`, modulo `z↔z⁻¹`. Since `m | q+1`, `z^q=z⁻¹`, so every such value lies in `K=F_q`; since `5∤m`, they are distinct. Their number is `(m−2)/2=n=139508`. Exactly 8 lie in `F₁₂₅` (two degree-1 values and six degree-3 values), leaving 139,500 exact-degree-9 values, or 15,500 Frobenius-5 orbits.

On the other hand, for a nonsplit input `s∈K` to the degree-7 Dickson map, write `s=z+z⁻¹` with `z∈μ_(q+1)`. Then `D₇(s)=z⁷+z⁻⁷`. The seventh-power map sends `μ_(q+1)` onto `μ_m`; excluding `z⁷=±1` removes exactly the branch values `±2`. Conversely every `y∈μ_m` has a seventh root in `μ_(q+1)`. Thus the roots of `Pₙ` are exactly the nonsplit D₇ image values other than `±2`, and this independently derives their count 139,508. This count is an image-value count, not an orbit count or a root-preimage count.

If the package polynomial `h(X)` is exactly the homogeneous pullback `A(X)^n Pₙ(−N(X)/A(X))` with `A=X+2`, `N=X³+X+1`, then `h(−2)≠0` and its `K`-roots are the `x` whose rational parameter `Φ(x)=−N(x)/A(x)` lies in that nonsplit image set. Hence the GCD degree `d₂_rec` is the sum of cubic root counts `r(u)` over those image values. The exact source binding to Attempt63/FU791 remains conditional.

### 2026-12-03 Cross-route parity splice to the degree-9 intersection bit

For exact-degree-9 values `u`, `u²−4≠0`. The quadratic `Z²−uZ+1` splits over `K` exactly for square discriminant and is nonsplit exactly for nonsquare discriminant. The seventh-power map is bijective on `μ_(q−1)` (`gcd(7,q−1)=1`) and maps `μ_(q+1)` onto `μ_m`; the corresponding trace images meet only at `±2`, so the degree-9 D₇ image decomposes disjointly into split and nonsplit branches, each stable under Frobenius. Define `I₉^sp` and `I₉^ns` as the exact-degree-9 Frobenius-orbit counts in the all-image cubic-root intersection, restricted to square and nonsquare `u²−4`, respectively. Then the existing all-image statistic has the exact partition

```text
I₉ = I₉^sp + I₉^ns.
```

For the nonsplit branch, the lower-degree contributions to `d₂_rec` have parity 1: among degree-1 image values only `u=1,4` occur, with distinct-root counts 2 and 1; the six degree-3 values contribute an even sum because each separable cubic has 1 or 3 roots in `F_(125³)`. For degree-9 `u`, each length-9 orbit contributes `9r(u)≡r(u) (mod 2)`, odd exactly for the `I₉^ns` orbits. Therefore

```text
d₂_rec ≡ 1 + I₉^ns (mod 2).
```

Conditionally, `d₂_rec≡0` gives `I₉^ns≡1`. The existing all-image identity `I₉≡(d₁−1)+d₂_rec` with saved `d₁=979012` gives `I₉≡1`, so the partition implies `I₉^sp≡0`. These are not independent arithmetic confirmations: they reuse the same saved parity inputs and remain subject to exact recurrence/package/field bindings. The result neither authenticates the reported 124,088 x-orbit table nor computes a new value. The `I₉^ns` direct target has 15,500 degree-9 nonsplit-image orbits versus 124,024 smooth odd-weight image-orbit rows (about an eightfold smaller candidate parity-test universe); independent row-certificate removal and a 1/100 data reduction are not established. None of the identities have been jointly formalized in Lean.

### 2026-12-03 Further split-branch contraction from the low-field d1 term

The saved split count `d1−1` is the total number of rational-map preimages `x` for which `δ(x)=U(x)^2−4` is a nonzero square. Grouping by `u=U(x)`, this is `Σ r(u)` over regular split-discriminant values; every such `u` is in the split D7 image because seventh powers are bijective on `μ_(q−1)`.

The degree-1 split contribution is only `u=0`: in `F5`, the values with square `u²−4` are `0,±2`, and `±2` are the zero-discriminant exceptions excluded from `d1−1`. The cubic `f_0` has three distinct roots, so this subtotal is odd. Over `F125`, the split trace image from `μ124` has `(124+2)/2=63` values. Its intersection with `F5` is `{0,±2}`, leaving 60 exact-degree-3 values. Their cubics are separable (the only cube root of unity in `F125` is 1, of degree 1) and have either one or three roots in `K=F_(125^3)`; the sum over 60 values is therefore even.

All remaining regular split values have exact degree 9. Their Frobenius orbits have length 9, and each orbit contributes `9r(u)` to the total split preimage count. Modulo 2 this is 1 exactly for the orbit counted by `I9_sp`. Hence

```text
I9_sp ≡ (d1−1) − 3 − 0 ≡ d1 (mod 2).
```

The saved `d1=979012` therefore implies `I9_sp` is even, conditional on the FU792 split-count / same-polynomial binding. This contracts the split branch without `d2_rec` or the 124,088 x-orbit table. It is not a fresh computation, and the historical d1 provenance remains a dependency. No Lean or test was run.


## 2026-12-03 N9 nonsplit parity — low-degree correction closed on paper

The `F₁₂₅` correction in `d₂_rec` is now explicitly derived: `P₈(Y)=(Y²−1)(Y⁶+4Y⁴+4Y²+4)` over `F₅`; the two degree-one fibers `u=±1` contribute parity 1, while the six separable degree-three fibers contribute parity 0. Therefore the remaining arithmetic bit is precisely the parity of the 15,500 exact-degree-nine nonsplit-image Frobenius orbits whose cubic fiber has a K-root (`I₉^ns`). This is a paper identity, not an evaluated count. On this nonsplit branch
`w(u)=7`, so `w(u)r(u)≡r(u)`; this does not simplify the full image table
with varying weights.

Still OPEN: exact `h=A^nP_n(−N/A)` package binding; an independent or source-bound value for `I₉^ns` / `d₂_rec`; selected-S₀ Frobenius bridge. The saved evenness of `d₂_rec` conditionally implies `I₉^ns` odd but is not independent of the historical row/parity provenance. No Lean or computation was run.

### N9 cross-route reformulation: elliptic 2-torsion trace sum

For each exact-degree-nine nonsplit-image orbit representative u, E_u:
y²=f_u(x) is nonsingular. Frobenius on E_u[2] has trace 1 over F₂ exactly
for the 3-cycle (irreducible cubic, no K-root); trace 0 for identity or a
transposition (three or one K-roots). Thus r(u) mod 2 = 1+tr(Frob_K|E_u[2]),
and, since there are 15,500 such orbits,
I₉^ns mod 2 = Σ_[u] tr(Frob_K|E_u[2]). This creates an exact interface to
the elliptic-Frobenius route but does not yet reduce the 15,500-term aggregate.
The minimal unresolved arithmetic target can equivalently be stated as this
trace sum mod 2. Its value and any uniform evaluation remain OPEN.

Equivalently, the unresolved bit is the parity of the irreducible cubic
fibers among those 15,500 orbits: the 2-torsion Frobenius trace is 1 exactly
for an irreducible cubic. Since the total number of orbits is even, this has
the same parity as the root-bearing count I₉^ns.

### Conditional alternative composition (not independent evidence)

The saved all-image relation gives I₉≡Π≡1 under its FU791/package binding;
the split contraction gives I₉^sp≡d₁≡0 under the FU792 binding. Therefore
I₉^ns≡1, equivalently the 2-torsion trace sum is odd, and the low-degree
identity then gives d₂_rec≡0. This composition does not assume saved d₂
parity, but it reuses the same historical Π/d₁ provenance and remains
conditional. It does not evaluate the 15,500-term trace sum or independently
verify the row certificate.

### 2026-12-03 recursive connection — global genus-9 trace vs local elliptic traces

Let `I₉=I₉,sp+I₉,ns` be the disjoint split/nonsplit partition of the degree-9 image-intersection orbits. For each nonsplit orbit representative `u`, the cubic-root permutation action gives `r(u)≡1+tr(Frob_K|E_u[2]) (mod 2)`. There are 15,500 such representatives, so their constant terms cancel and `I₉,ns≡Σ_[u] tr(Frob_K|E_u[2]) (mod 2)`. Independently, the incidence-curve route identifies `I₉≡tr(Frob⁹|J(C)[2]) (mod 2)` for the same normalized curve and correctly bound Frobenius action. Therefore the exact bridge is

```text
tr(Frob⁹ | J(C)[2]) = I₉,sp + Σ_[u] tr(Frob_K | E_u[2])  in F₂.
```

Under the already recorded but still conditional `d₁`/FU792 split-branch binding, `I₉,sp=0`; then the genus-9 Jacobian trace bit equals the aggregate of the 15,500 local elliptic 2-torsion trace bits. This identifies the same target across routes; it does not reduce input size by itself. Neither trace has been evaluated, and the curve/action, split-count, and arithmetic-model bindings remain open. No compression is established.

## 2026-12-03 source-binding audit — exact N9 core closure chain

For the displayed model, the shortest recorded arithmetic chain is now explicit:

```text
saved verifier A9=1
  -> displayed-model point-count parity (ordinary bridge already recorded)
  -> K=5 from the reported three-candidate selector
  -> p9 = -909/125, hence t9=1 in F2
  -> e6+e9=0 by the first-eight reciprocal Newton identity.
```

The first arrow is historical arithmetic evidence under the inspected normal-execution contract, not a fresh run or OS process attestation. The parity-to-point-count implication is already proved conditionally for the displayed model; it is not an open calculation. The remaining arithmetic binding obligations are to identify the reported first-eight traces, reciprocal degree-18 residual polynomial, four-dimensional divisor block, and the parity consumer with one exact smooth-proper Frobenius object. To use that object for Hodge-S2, the displayed integral model must also be bound to the fixed characteristic-zero `S0`. The conditional selector and its arithmetic values are not themselves the missing mathematics; these same-object and selected-model interfaces are. O-08/O-09 geometric correspondence and cycle-class obligations remain independent and open. No replay or formal run was performed.

## 2026-12-03 recursive reduction — compress Attempt3's count premises

Attempt3's `n1n9_one_degree_same_object_residual_trace` assumes both a pointwise
finite-fiber equation `hFiber` and an infinity equation `hInfinity`. For its
trace conclusion, those are stronger than necessary: the proof uses them only
through their sum in `finite_and_infinity_counts_to_residual_trace`. Writing
`q = |K|` and `S_n = finiteFiberCharacterTotal`, the exact aggregate premise
needed alongside the same-object trace formula is

```text
Σ_t fiberPoints(x,t) + infinityPoints(x) = q² + 3q + S_n + 1.
```

Indeed the trace formula gives `Tr(Phi^n | H²Et(x)) = total − 1 − q²`, hence
`S_n + 3q`; the four-divisor orthogonal split then subtracts `4q`, yielding
`S_n − q`. This is a strict premise compression for the algebraic consumer:
one aggregate count identity replaces `∀t` fiber equations plus a separate
infinity equation. It does not establish the aggregate identity geometrically
or permit the count and cohomology factors to use different `x` values.

The reduced same-object contract still needs, on one selected `x`: the
aggregate point count bound to the exact model and saved N1–N9 sum; the trace
formula for `H²Et(x)` and the same `Phi^n`; the four cycle classes and recorded
Gram matrix; their Frobenius fixedness/equivariance; and the `q²` pairing
similitude. The displayed-model chart isomorphisms do not yet give the
base-preserving `Spec(K)` fiber-point equivalence or this aggregate count.
This is a paper-level interface reduction against the saved Attempt3 source,
not a Lean edit or run. The producer and selected-`S0` bindings remain OPEN;
Hodge-S2 remains OPEN (0/7).


### 2026-12-04 recursive contraction — reuse the accepted F9 root-set theorem

Follow-up 456's saved `plus9_rootset_card` already proves that
`P(Y)=Y³+Y²+3Y+4` has exactly three roots in `F_(5⁹)`. Over F₅,
`3·P(3X−2)=X³−X+2=f_(−2)(X)`. Because `X↦3X−2` is an affine bijection and
3 is invertible, this transports that accepted root set to the `u=−2`
Follow-up 486 cubic. This is a cross-route reuse that eliminates a separate
formal proof of irreducibility and finite-field splitting-field containment.

Still needed for an actual Lean composition: map the polynomial identity into
`F9[X]`, establish the induced root-set equivalence, rewrite the exact
Follow-up 486 `cubicPolynomial (−2)` and conclude the exact consumer target

```lean
Hodge0A.Followup486.n9ReducibilityBit
  (-2 : Hodge0A.Followup486.F9) = 1
```

For the alternate unweighted image-XOR route, the route need not first prove
a separate root-count parity theorem, or transport the full cardinality as an
end product: `plus9_rootset_card=3` is used only for nonemptiness of the target
root set. Then use the already recorded degree-three fact to rule out
irreducibility and discharge the `u ≠ 1` branch condition. For the companion
`u=2` bit, the explicit root `x=0` suffices. On the lower-dependency
Follow-up 298 weighted-to-intersection route, this exact bit target is not
required; only the `u=−2` root witness for image-set membership is shared.
The precise remaining adapter inputs are the
coefficient-map form of the polynomial identity in `F9[X]`, the affine
root-set equivalence, and the specialization equality with
`cubicPolynomial (-2)`. The Follow-up 456 root theorem's compile record is
historical and was not rerun. This closes neither the global N9 parity value
nor certificate/model binding; Hodge-S2 remains OPEN (0/7).

### Further contraction — consume one total-count binding

The consumer need not expose `fiberPoints` or `infinityPoints` at all. For a
single selected `x`, let `T(x,n) : ℤ` be the total number of points of the
same projective model over `F_(5^n)`. The count-to-trace step only needs

```text
T(x,n) = q² + 3q + S_n + 1,
Tr(Phi^n | H²Et(x)) = T(x,n) − 1 − q².
```

Then the whole-space trace is `S_n+3q` and the four-divisor split yields
`S_n−q`. This single total-count premise is weaker and more directly aligned
with the selected-model point-count theorem than exposing all fiberwise
counts to the Lean consumer. The fiber-plus-infinity decomposition remains a
valid upstream proof route for establishing `T`; it is not a separate
downstream obligation if an accepted same-model total-count theorem is
available.

The exact remaining join is therefore not “prove every fiber equation inside
the trace theorem.” It is: produce one selected smooth proper `X/F₅` and index
`x`; prove `T(x,n)` is its point count and equals the saved N1–N9 expression;
identify `H²Et(x)` and `Phi` with that same `X` and geometric Frobenius; bind
the four divisor classes, Gram matrix, fixedness/equivariance, and pairing to
that carrier. The displayed-model finite/infinity arguments recorded in the
roadmap can be used upstream to prove `T`, subject to their named premises and
selected-object binding. This is a consumer-contract contraction, not a new
geometric proof or a Lean result. No test, Lean, or arithmetic computation
was run.

### N9 parity quotient — discard unnecessary integer precision

For the N9 parity target, reduce the same trace/count identities modulo two
before carrying the full integer trace. At `q=5^9`, `q` is odd, so `1+q²`
and `4q` are even. Given an integer-valued whole-space trace `τ₉` compatible
with the same-object trace formula, define the numerical difference
`R_num = τ₉ − 4q`. If `T` is the total point count on that selected model, then

```text
R_num ≡ T − 1 − q² − 4q ≡ T (mod 2),
T = q² + 3q + S₉ + 1  implies  T ≡ S₉+1 (mod 2),
therefore R_num ≡ S₉+1 (mod 2).
```

Thus the numerical difference satisfies `R_num ≡ S₉+1 (mod 2)` under those
integer premises. The saved `S₉ = −12,250,000` is even, so `R_num` is
conditionally odd. This does not yet establish parity of the actual
orthogonal-complement trace, does not independently verify the saved value,
and does not prove the integer trace compatibility or divisor-block
decomposition. Attempt3 proves a stronger characteristic-zero formula under
stronger hypotheses; no mod-two replacement has been formalized.

The reduction may allow removal of exact Gram-matrix values and the
`q²`-similitude scale from a parity-specific consumer, but only after replacing
them with an accepted typed premise that the selected invariant algebraic
subspace has even trace and that the quotient/complement trace is the intended
N9 residual. That replacement is currently OPEN; “four divisors” alone does
not establish it. No Lean or computation was run.

### Type correction — numerical trace difference versus residual-subspace trace

The preceding parity quotient is an integer-side conditional identity, not a
mod-two consequence of Attempt3's abstract `L`-valued theorem by itself.
Attempt3 only states `LinearMap.trace L ...` for an arbitrary characteristic-
zero field `L` with an algebra map from `ℚ`; there is no general reduction map
from that field-valued trace to `ℤ/2ℤ`. To use the congruence, one must supply
an integer trace `τ₉ : ℤ` and an explicit compatibility equation embedding it
into `L`, together with the integer point-count trace identity
`τ₉ = T − 1 − q²`.

Also distinguish the scalar
`R_num := τ₉ − 4q` from the actual trace on
`B.orthogonal W`. They are equal only after an accepted direct-sum/trace-split
theorem establishes `τ₉ = 4q + Tr(Phi^9 | B.orthogonal W)` on the same object.
Until then, the proved parity expression is only `R_num ≡ T ≡ S₉+1 (mod 2)`
under the integer premises; it does not establish parity of a residual
subspace trace. A genuinely reduced parity consumer must therefore accept
either that exact trace split or a weaker typed premise directly identifying
the algebraic-block trace as even and the complementary trace as the intended
N9 residual. Attempt3's exact Gram, similitude, cycle-class, and stability
assumptions are one sufficient route, not yet eliminated by this arithmetic
reduction. No Lean or computation was run.

### Divisor block contract — Gram entries are a witness, not the minimal input

Read-only source inspection of internal workspace's
`FrobeniusDivisorGramBlock.trace_eq_four_q_add_orthogonal_of_reportedGram`
shows that the full reported 4×4 Gram equalities are used to derive only
`finrank(W)=4` and nondegeneracy of `B.restrict W`; the separate trace-split
lemma then consumes those two facts, reflexivity of `B`, `q ≠ 0`, the
`q²`-similitude, and scalar-`q` action on `W`. The cycle-class wrapper derives
that scalar action from fixedness and Tate-twisted equivariance.

Consequently, a parity-focused consumer can replace the sixteen exact Gram
entry equations with the weaker typed interface

```text
V finite-dimensional and free over K; W ≤ V,
finrank(W)=4,
Nondegenerate(B.restrict W),
F|W = q • id,
B.IsRefl,
B(Fx,Fy)=q² B(x,y),  q≠0.
```

The existing orthogonal trace theorem then supplies stability and
`Tr(F|V)=4q+Tr(F|W⊥)`. Since `q=5^9` is odd, the block term `4q` is even.
This removes exact Gram values from the *consumer contract*, while retaining
the geometric task of proving rank four and nondegeneracy for the actual four
cycle classes on the selected `H²_et` object. The reported determinant `−7`
is one sufficient certificate for those properties, conditional on the
geometric Gram entries; it is not the only possible proof. This source
inspection is static, and the generalized interface has not been added to
Lean or compiled. The selected-object and integer trace bindings remain OPEN.

### N9 residual polynomial via the quotient — bypass the orthogonal carrier

For the Newton/characteristic-polynomial route, the residual degree-18 object
can be taken to be the induced operator on `V ⧸ W` directly. internal workspace's current
`InvariantSubspaceCharpolyFactor.charpoly_eq_scalar_factor_mul_quotient`
(source SHA-256
`[原本のハッシュは省略]`)
proves, for invariant `W` of dimension four with `F|W=q·id`,

```text
charpoly(F on V) = (X − q)^4 · charpoly(F̄ on V ⧸ W).
```

This exact factorization does not assume a bilinear form, Gram matrix,
similitude, nondegeneracy, or an orthogonal complement. It gives a direct
definition of the residual factor for the N9 Newton route: compare the
quotient operator's characteristic polynomial to the saved degree-18
candidate after supplying the integral cohomology lattice and its reduction
to the candidate's coefficient field. The previous orthogonal trace route remains useful for the
geometric Picard/Hodge interpretation, but an equivariant isomorphism
`V/W ≃ W⊥` is not required merely to factor the ambient polynomial.

The minimum geometric input for this route is now: on the exact same selected
`H²_et(X̄,ℚℓ)` and geometric Frobenius, exhibit the span `W` of the four
divisor cycle classes; prove those classes independent (so `dim W=4`); and
prove Frobenius acts by `q` on each, which makes `W` invariant. The reported
Gram matrix is one route to independence, but can be replaced by any accepted
independence proof. Still OPEN are the selected-model/cohomology binding, the
integral-lattice compatibility/reduction, and the same-operator equality
between the reduced `charpoly(F̄)` and the saved mod-2 residual candidate. The
generic quotient theorem's saved Lean verification
is historical evidence at the exact source scope above; no Lean rerun or
geometric instantiation occurred here.

#### Compose the quotient factor directly with FU534

For the conditional no-`5ζ` Picard branch, the next residual-trace producer
can be stated without Attempt1's orthogonal-complement ABI. If `W` is the
same-model invariant rank-four divisor span with Frobenius `q`, define
`sₙ=Tr(Frobⁿ|H²/W)`. Lefschetz, trace additivity, and the finite-chart plus
resolved-infinity count give

```text
sₙ = #X(F_q)−1−q²−4qⁿ = Fₙ−q²−2q.
```

The existing target residues `F₃≡350 (mod 750)` and
`F₆≡7,500 (mod 37,500)` therefore yield `s₃≡225 (mod 750)` and
`s₆≡35,625 (mod 37,500)`, exactly the separate residue inputs for the
minimal coefficient interface. They give `A=−s₃/75∈ℤ`, `A≡7 (mod 10)`,
and `B=(s₃²−3s₆)/56,250∈ℤ` odd. Odd `s₉` is supplied by the direct full-H²
Lefschetz parity route and the recorded `A₉` count bridge; subtracting the
four `q⁹` divisor eigenvalues does not change that bit.

This composition needs the quotient factor, same-model divisor rank/action,
finite-fiber residue producers, resolved count, and exact FU534
normalization/root equation. It does **not** need Attempt1's Gram/pairing
similitude/orthogonal splitting or a lattice reduction to the saved mod-two
candidate. The minimal FU534 contradiction does not use the six zero traces as
Newton-value inputs, but the required `F(T³)` seven-term polynomial shape
still depends on `N-CHARPOLY-18-TO-6`; its currently recorded producer uses
exact trace/rank/normalization inputs. Therefore this audit has not removed
those structural inputs end to end. The finite-fiber residues and
selected-object bindings remain OPEN; this is a reduced typed producer, not
a computed value or Lean result.

### Mod-two trace route — reduce the target to one bit without coefficient polynomial matching

A sharper candidate is to work with the actual integral 2-adic cohomology
lattice, rather than first computing a characteristic polynomial over
`Q_2` and then asking for its mod-two reduction. For a smooth proper K3
surface over `F_5`, the standard K3 facts give a free rank-22
`H²_et(X̄,Z₂(1))`, a perfect cup-product pairing, and divisor cycle-class
compatibility. See Huybrechts, *Lectures on K3 Surfaces*, Remark 3.7, and
the 2-adic K3 point-counting article, §§3.1–3.2.

Conditional on the four named divisor classes being on this exact `X` and
their reported Gram determinant `−7` holding in this pairing, that determinant
is a 2-adic unit. The four classes therefore span a primitive direct summand
`W ⊂ H²_et(X̄,Z₂(1))` of rank four: the Gram matrix supplies a left inverse
to the coordinate map on their span. Their Frobenius action is identity in
the Tate-twisted lattice when the divisors are `F₅`-defined; equivalently,
geometric Frobenius acts by `q=5⁹` on the untwisted classes. Thus the quotient
lattice is free of rank 18, Frobenius-stable, and its trace satisfies

```text
Tr(Frob_q on H²_et(X̄,Z₂)/W) ≡ Tr(Frob_q on H²_et(X̄,Z₂)) − 4q
                                ≡ Tr(Frob_q on H²_et(X̄,Z₂)) (mod 2).
```

The integral lattice makes trace reduction well-typed; it avoids reducing an
arbitrary characteristic-zero field trace modulo two. The
Grothendieck–Lefschetz trace formula and K3 odd-cohomology vanishing identify
the total H² trace modulo two with `#X(F_{5⁹}) mod 2`, since
`1+q² ≡ 0 (mod 2)`. Composing with the already recorded displayed-model
count identity would make the *quotient trace bit* equal to the N9 arithmetic
bit, without matching all 18 residual polynomial coefficients. This is a
candidate stronger reduction, not an accepted same-object theorem: the
selected-model, four-cycle, Frobenius, and displayed-count bindings remain
OPEN, as does equality with any saved N9 residual-polynomial trace statistic.
This is a cohomological transport of a point-count bit, not an arithmetic
replacement for the 124,027-row source certificate or an independent value
for that bit. A row-free arithmetic producer (for example, a source-bound
curve-zeta or recurrence/GCD evaluation) remains necessary if the row table is
to be removed from the proof's evidence dependencies. Keep the separate S26
public `S₉` computation out of S² until its exact arithmetic/model binding is
proved.

The determinant argument also yields primitivity directly; no separate
orthogonal-complement identification is needed. It does not prove that the
four actual divisor classes or the claimed Gram block belong to the selected
model. Exact hypotheses and the finite-field Frobenius convention must be
bound before using this route. No new Lean, point count, or test was run.

#### Recursive contraction — only Gram nondegeneracy modulo 2 is consumed

For this parity-only quotient-trace consumer, the reported integer Gram
determinant `−7` is stronger than necessary. Let `L=H²_et(X̄,Z₂(1))`, let
`v₁,…,v₄` be the four actual divisor classes, and let `G₂` be their Gram
matrix over `Z₂`. The primitive-summand argument consumes only
`det(G₂)∈Z₂ˣ`, equivalently `det(G₂ mod 2)=1` in `F₂`; it does not consume
the exact value `−7` or all integer Gram entries. Indeed, for
`φ:Z₂⁴→L`, `φ(eᵢ)=vᵢ`, define `ψ:L→Z₂⁴` by pairing against the `vᵢ`.
Then `ψ∘φ=G₂` (up to the fixed row/column convention). If `G₂` is invertible,
`G₂⁻¹∘ψ` is a left inverse to `φ`. Hence the span is a free rank-four direct
summand, and its quotient is free of rank 18. The four classes' being defined
over `F₅` separately gives Frobenius identity on the Tate-twisted classes,
or scalar `q` on the untwisted ones. Additivity of trace for an invariant
submodule then removes `4q`, which is even.

Thus a minimal geometric acceptance record for this route would bind to one
selected `X` the four classes, their `F₅`-rationality, and the single residue
`det(G₂) mod 2=1`; reproducing the full determinant `−7` is unnecessary for
the trace parity. This contracts the certificate needed for the cohomological
step, but does not discharge selected-`X` identity, the four classes, the
mod-two Gram residue, or the arithmetic N9 bit. It is a paper-derived
interface reduction, not a checked instance or Lean result.

### Correction — the two genus-2 input residues are now hand-derived

The earlier statement that `#C₊(F₅)` and `#C₊(F₂₅)` were unevaluated is
superseded by the following exact, paper-derived small-field calculation;
no program was run. For
`C₊: y²=(x³−x+2)(x³+3x)`, direct values at `x=0,…,4` give quadratic
characters `0,−1,−1,+1,−1`, hence `#C₊(F₅)=5` (including its two rational
points at infinity).

For `F₂₅=F₅[θ]/(θ²−2)`, write `x=a+bθ` and `s=b²∈{1,4}`. If
`A=x³−x+2`, `B=x³+3x`, then

```text
Re(A)=a³+as−a+2       Im(A)=b(3a²+2s−1)
Re(B)=a³+as+3a        Im(B)=b(3a²+2s+3)
N(A)=Re(A)²−2 Im(A)²  N(B)=Re(B)²−2 Im(B)².
```

The norm products `N(A)N(B)` for `a=0,…,4` are
`(0,4,1,4,3)` for `s=1`, and `(4,1,1,2,4)` for `s=4`; their
`F₅` quadratic-character sums are 2 and 3. The `b=0` slice contributes 4,
because every nonzero `F₅` element becomes a square in `F₂₅` and only `x=0`
is a zero. Thus `Σ_{x∈F₂₅}χ₂₅(G(x))=4+2·2+2·3=14`, so
`#C₊(F₂₅)=25+2+14=41`.

With `P(T)=1−T+8T²−5T³+25T⁴`, the Frobenius power sums begin
`p₁=1, p₂=−15, p₃=−16, p₄=9`. The recurrence modulo 4 is
`pₙ=pₙ₋₁+pₙ₋₃−pₙ₋₄`, giving `p₉≡0 (mod 4)`. Hence
`#C₊(F₅⁹)=5⁹+1−p₉≡2 (mod 4)` and the split contribution
`(#C₊(F₅⁹)−8)/2` is odd. This independently paper-derives the same parity
as the inherited `d₁−1=979011` route; it does not resolve the nonsplit
`d₂^rec` bit, authenticate the 124,027-row certificate, or bind the curve
to selected `S₀`. The enumeration is a hand derivation, not machine-checked.

## 2026-12-03 correction — generic certificate-orbit composition is accepted

O-03's statement that a 124,027-row Lean parity theorem is not established
remains correct for the **actual JSON row family**, but must not be read as
absence of the generic orbit-to-weighted-sum theorem. Follow-up 478's saved
exit-0 Lean artifact `N9FintypeOrbitParity.lean` formally proves
`arithmeticFrob_orbit_row_subtotal_one_implies_resolved_count_odd` under an
explicit orbit-support equivalence, Frobenius-position equation, per-row
weight/root binding, and odd-subtotal premise. Its four listed artifacts pass
`SHA256SUMS-followup-479.txt`; the theorem's printed axioms are
`[propext, Classical.choice, Quot.sound]`.

Accordingly, the missing part of O-03 is not the abstract orbit sum or
Frobenius invariance. It is constructing and binding those inputs from the
hash-pinned certificate as one shared row family and instantiating the generic
theorem. The rowwise input/subtotal evidence and raw JSON-to-Lean binding
currently remain layered. This arithmetic composition also does not close
O-06's selected-model Frobenius binding or O-08/O-09's Picard/Hodge and
cycle-class obligations. No Lean run was performed in this correction.


### 2026-12-03 O-03 typed-input refinement

Follow-up 478's row premise needs more than the stored triple subtotal. The
Layer1 `certificateProjection61` type is `List (Nat × Nat × Nat)` and its
source calls the proposed equality with `allRows 0 0` an uncompiled design.
That equality, even if later kernel-checked, does not itself provide the
representative map into `GaloisField 5 9`, the indexed orbit-position
bijection onto nonzero D7-fiber support, or the Frobenius-position equation.
Keep all three as explicit O-03 inputs alongside per-row weight/root binding
and subtotal. The curve-count alternative avoids these only if an independent
source-bound genus-nine point-count parity is obtained; currently N3's primary
payload is absent from this readback and N6 mod 4 remains open. No status is
promoted by this refinement.

### 2026-12-03 correction — N₃ is source-recorded; the remaining curve output is κ

The preceding sentence that N3's primary payload is absent is too broad for
the current local record. `2026-12-02-n9-degree3-degree6-mod4-reduction.md`
records the saved Follow-up 797 F₁₂₅ result bundle (`q=125`, 121 affine
points), its two rational normalization boundary points, and the derived
`N₃=123 ≡ 3 (mod 4)`. This is historical source-bound evidence with the
implementation-independence limitation stated there; it is not a fresh count
or an accepted Lean result. Therefore N₃ is not a current unknown input.

Under the conditional same-curve F₈/Jacobian premises in the same reduction,
the curve route's remaining parity output is
`κ = N₉ mod 2 = ((N₆−1)/2 mod 2)+δ`, where `δ=1` iff
`Jac(C)(F₅)[2]=0`. Both `N₆ mod 4` and `δ` remain unevaluated. The row route
targets the same pair-count bit but still lacks the concrete certificate
instantiation of Follow-up 478. This correction narrows the acquisition
choice; it supplies neither `κ` nor the selected-S² Frobenius binding. Status
remains OPEN and no computation/build/test was run.


### Correction — the shared parity bit has a historical arithmetic value

The prior correction called `κ` an unevaluated output. That overlooks the
recorded `Π=1` arithmetic certificate and the conditional FU791/FU797
identity `N₉≡Π (mod 2)`. Thus the shared parity bit is historically reported
as `1` under the certificate's normal-run contract and same-curve/statistic
identification; it is not an independent curve recount or a fresh execution.
The still-open obligations are the exact arithmetic-to-curve/source-statistic
binding, the selected-S² model/Frobenius binding, and the downstream trace
interfaces. The separate D14/Newton branch leaves `N₆ mod 4` and `δ`
undetermined even after imposing `κ=Π=1`; those are diagnostic inputs, not
minimum-path obligations. Hodge-S2 remains OPEN.


### 2026-12-03 recursive reduction — separate the N₉ bit from Attempt1's orthogonal consumer

For the N₉ parity bit alone, the necessary cohomological output can be
`Tr(Frob⁹ | H²_et(X̄,Qℓ)/U) mod 2`, where `U` is the actual four-dimensional
Frobenius-stable divisor span with eigenvalue `5`. Trace additivity and the K3
Lefschetz formula give

```text
Tr(Frob⁹ | V/U) = #X(F_(5⁹)) − 1 − 5¹⁸ − 4·5⁹,
Tr(Frob⁹ | V/U) ≡ #X(F_(5⁹)) (mod 2).
```

Thus this bit-specific obligation needs a same-`X` K3 count, the arithmetic
parity-to-`#X` binding, and the actual four-dimensional divisor eigenspace.
It does not need the exact Gram entries, pairing similitude, or an orthogonal
splitting. The `N-MODEL` route may choose the displayed integral model as
representative of fixed `S₀` under its conditional G2.1-B/C and uniqueness
premises; its typed single-carrier producer remains open. Preserve Attempt1
as the stronger consumer for the full residual sequence. If Attempt1's
downstream field is `U⊥`, a quotient-to-orthogonal-complement equivalence with
its own pairing/similitude premises remains necessary. This contraction
closes no N₁–N₈ input or cycle-class obligation and is not yet formalized.

### 2026-12-03 dependency correction — expose the arithmetic parity input

The hyperedge `H-N9-PARITY-TO-QUOTIENT-TRACE` previously described the
recorded `A₉=1` in its conclusion rationale but omitted the graph node that
supplies that value. Its explicit inputs now include `N-ARITHMETIC-PARITY` and
`N-POINTCOUNT`, in addition to the displayed K3 model, the surface-parity
identity, and the actual four-divisor eigenspace. This is a dependency-graph
correction, not new evidence: `N-ARITHMETIC-PARITY` remains historical and
not freshly rerun; the point-count/same-carrier and selected-target bindings
remain conditional/open.

### 2026-12-03 recursive reduction — one-bit genus-nine J[2] matrix witness

The existing incidence-curve bridge reduces the degree-nine target to one
bit: for the same normalized genus-nine curve `C`, `I₉ mod 2` is the point
count parity, and conditionally equals `tr(M⁹)` in `F₂` for geometric
Frobenius on `J(C)[2]`. Since `dim_F₂ J(C)[2]=18`, a concrete action is an
`18×18` binary matrix (324 entries, about 41 packed bytes before encoding
overhead). This raw size excludes the proof that the matrix is the actual
action, the basis/curve binding, and the trace check; it is not a demonstrated
1/100 certificate or total-cost reduction.

The smallest useful witness must include: (i) the exact normalized curve
obtained from `(x+2)D₇(t)+x³+x+1=0`; (ii) an explicit `F₂` basis/coordinate
identification for its full `J(C)[2]`; (iii) the matrix of **geometric**
Frobenius in that basis, with the convention fixed to the point-count trace
identity; and (iv) a checked exact value `tr(M⁹)=1`. A matrix whose trace is odd
without (i)–(iii) is only a candidate datum. The reciprocal/symplectic
constraints can be consistency checks, not substitutes for the action proof.

This is the current minimal one-bit producer candidate to compare against the
recurrence/GCD route. The latter has a small zero-predicate adapter and a
package-scoped accepted degree equality, but no independent value of
`deg gcd(X^(5⁹)−X,H₁₃₉₅₀₈) mod 2`; deriving that evenness from historical
`Π=1` reuses the 124,027-row certificate and does not replace it. The matrix
route is therefore a target, not an available result: no basis, action matrix,
or verified `tr(M⁹)` was found in the current reconstruction record. Curve to
S² H²/selected-model binding remains a separate downstream obligation. No
computation, Lean build, or test was run.

### Correction — matrix versus reciprocal-polynomial witness

The preceding section's phrase “current minimal one-bit producer candidate”
was too strong. Follow-up 278 already records the exact certificate boundary
for an 18×18 `J(C)[2]` Frobenius matrix: a model of the smooth projective
normalization, a full 18-element degree-zero 2-torsion basis with independence
witnesses, divisor/function witnesses for each Frobenius image, and the
geometric-Frobenius convention. Its audit says none is present and the
124,024-orbit certificate is currently more specified. The raw matrix's 324
bits therefore do not establish a lower-cost proof.

There is also a smaller *representation* candidate in
`2026-12-02-n9-j2-reciprocal-trace-bit.md`: under the conditional reciprocal
symplectic premise, a degree-nine reciprocal quotient polynomial `Q` encodes
the degree-18 characteristic polynomial and translates `tr(M⁹)` into four
power sums of `Q`. But the recorded residual-polynomial candidate uses the
same reported N₉ residual parity, so it is circular as an independent N₉
producer. Its F₈-module, semilinear descent, and action-to-polynomial binding
are also open. Thus the matrix and `Q` are alternative encodings of the same
missing exact Frobenius action, not competing established reductions. The
next independent target is whichever of (a) a certified action matrix/basis,
(b) a source-independent `Q` with proof of its exact action binding, or (c) the
fully bound row/GCD route has the smallest *proved end-to-end* cost. No such
comparison or witness is available yet.

### 2026-12-03 N-way bridge — quotient H² trace equals curve J[2] trace

Let `V=H²_et(X̄,Qℓ)` for the displayed smooth proper K3 `X/F₅`, and let
`U` be the actual Frobenius-stable four-dimensional divisor eigenspace with
eigenvalue `5`. At `n=9`, trace additivity gives
`Tr(Frob⁹|V/U)=Tr(Frob⁹|V)−4·5⁹`, so these traces agree modulo 2. The
existing all-`n` surface/curve bridge gives
`Tr(Frob⁹|V)≡Tr(Frob⁹|H¹(C̄,F₂))`; the genus-nine curve/Jacobian
identification gives
`Tr(Frob⁹|H¹(C̄,F₂))≡tr(Frob⁹|J(C)[2])`. Therefore

```text
Tr(Frob⁹ | H²_et(X̄,Qℓ)/U) ≡ tr(Frob⁹ | J(C)[2]) (mod 2).
```

This is the first direct typed join between the parity-only surface quotient
interface and the genus-nine curve route. It requires the exact same displayed
`X`, incidence curve `C` and normalization, four divisor classes, and common
geometric-Frobenius convention. It does **not** require the stored arithmetic
parity `Π=A₉=1`, the 124,027-row certificate, the residual degree-18
characteristic polynomial, a Gram matrix, or `hSim`. Thus a source-independent
`J(C)[2]` trace certificate could transfer to the surface quotient bit
without instantiating Attempt1's full orthogonal-complement consumer. The
curve action/basis and selected-target producer remain OPEN; this bridge is
conditional and does not itself evaluate either side. No Lean or computation
was run.

### 2026-12-03 recursive consequence — an independent curve bit would replace the row parity

Split the cross-route composition into its exact two implications. First, for
the same displayed K3 `X` and four-dimensional divisor eigenspace `U`,

```text
Tr(Frob⁹ | H²_et(X̄,Qℓ)/U) ≡ #X(F_(5⁹)) (mod 2),
```

because the trace removed from `H²` is `4·5⁹` and the K3 Lefschetz constants
`1+5¹⁸` are all even in total. Second, if an independent certificate proves
`tr(Frob⁹ | J(C)[2])=1` for the exact incidence-curve normalization, the
new quotient-to-curve trace identity transfers this bit to the quotient
trace, hence to `#X`, and `N-SURFACE-PARITY` transfers it to the N₉ weighted
arithmetic sum. This is a genuine alternative producer shape: it takes no
`N-ARITHMETIC-PARITY` input and would avoid using the 124,027-row output as a
premise.

The route is still OPEN: the independent odd J[2] trace witness is not
available, and model/divisor/curve/Frobenius bindings remain conditional. The
residual reciprocal-polynomial candidate is not that witness because it
reuses `s₉` parity. No arithmetic result, trace value, Lean proof, or runtime
verification is claimed.

### 2026-12-03 recursive extension — all-degree quotient/J[2] parity sequence

The n=9 cross-route identity extends without new geometric hypotheses to all
`n≥1`. The four-dimensional divisor eigenspace contributes
`Tr(Frobⁿ|U)=4·5ⁿ≡0 (mod 2)` at every degree. Therefore quotient and full
K3 `H²` traces agree mod 2; the existing all-n displayed-surface/genus-nine
curve bridge and the curve `H¹`/`J(C)[2]` identification give

```text
∀ n≥1, Tr(Frobⁿ | H²_et(X̄,Qℓ)/U)
       ≡ tr(Frobⁿ | J(C)[2]) (mod 2).
```

This is the all-degree parity sequence only. It does not supply exact integer
N₁–N₉ traces, the residual characteristic polynomial, an independent
Frobenius action, or the Picard/Hodge endpoint. It needs the same displayed
K3, four actual divisor classes, normalized incidence curve, and a common
geometric-Frobenius convention. The edge is recorded as conditional; no
Lean or computation was performed.

### 2026-12-03 recursive reduction — quotient residual odd support from the J[2] trace sequence

The all-`n` quotient/J[2] trace identity can feed the existing odd-support
lemma directly. For compatible reductions of the two Frobenius characteristic
polynomials to `F₂`, equal traces of every power imply

```text
(d/dz) log(det(I−zF_{H²/U}) / det(I−zF_{J[2]})) = 0.
```

Over `F₂(z)`, zero derivative implies the ratio is a rational square. Thus
the quotient residual factor on `H²/U` and the curve's `J(C)[2]`
characteristic polynomial have the same irreducible factors with the same
multiplicity parity. This is precisely an odd-multiplicity-support result; it
does not imply equality of the full degree-18 characteristic polynomials,
recover even multiplicities, or supply exact integer traces. It is useful for
the Picard/degree-reduction route because it targets the quotient residual
factor directly and avoids identifying `H²/U` with an orthogonal complement.
The common-model, integral-reduction, and divisor premises remain open. No
Lean or computation was run.

### 2026-12-03 recursive reduction — squarefree support rigidity

The shared odd-multiplicity support has a sharp upgrade condition. Both the
quotient residual factor and `J(C)[2]` characteristic polynomial are monic of
degree 18. If the **independently obtained** curve polynomial over `F₂` is
squarefree, its odd support already has total degree 18. The quotient residual
polynomial has the same support and degree 18, so every supported irreducible
factor must occur exactly once there as well. Hence the two polynomials are
equal over `F₂`; this does not identify their characteristic-zero lifts.

Thus the minimal extra curve-side property needed to upgrade the existing
support theorem is squarefreeness of the exact `J(C)[2]` Frobenius
characteristic polynomial. The residual-derived squarefree candidate is not
independent because it uses the target N₉ parity. The exact curve action or
an independent polynomial and its squarefreeness proof remain OPEN. No
Lean or computation was run.

### 2026-12-03 recursive reduction — isolate the central coefficient by J(F₅)[2]

For a reciprocal symplectic `18×18` matrix `M` over `F₂`, write
`P(T)=det(TI−M)=T^18+e₁T^17+⋯+e₉T⁹+⋯+1`, and `pₙ=tr(Mⁿ)`. Reciprocity
gives `P(1)=e₉=det(I−M)`. Newton at degree nine gives the exact identity

```text
p₉ = e₁p₈ + e₂p₇ + e₃p₆ + e₄p₅ + e₅p₄ + e₆p₃
   + e₇p₂ + e₈p₁ + det(I−M).
```

The last bit is 1 iff the Frobenius-fixed subgroup `J(C)(F₅)[2]` is trivial;
inverting Frobenius does not change its fixed vectors. This avoids a
squarefreeness proof for the full polynomial if the first eight coefficients
and trace bits are independently certified. They are not all supplied by
the recorded first-eight trace list, so those existing trace bits by
themselves still leave the central ambiguity. The exact same-curve/action
binding and an independent route to the lower coefficient combination remain
OPEN. This does not establish the N₉ trace, and no computation or Lean run
was performed.


With the recorded `p₁,…,p₈=(0,0,1,0,0,1,0,0)`, this specializes to `p₉=1+e₆+det(I−M)`. Thus `p₉=1` is equivalent to `e₆=det(I−M)`, where the determinant bit detects triviality of `J(C)(F₅)[2]`. The irreducible remaining parity obligation can therefore be phrased as a comparison between one residual coefficient and one rational 2-torsion fixed-space bit. Both are still OPEN as independent, same-curve inputs; this reformulation is not evidence that they agree.


Under the reciprocal degree-nine encoding `P(T)=T⁹Q(T+T⁻¹)`, for `Q(X)=ΣqₖXᵏ`, direct expansion in `F₂` gives `e₆=q₃+q₅+q₇`, and evaluation at `T=1` gives `e₉=q₀`. Thus the missing criterion is equivalently `q₀+q₃+q₅+q₇=0`. This specifies a four-coefficient target for a source-independent exact-action `Q`; the existing residual-derived `Q` is circular for N₉, so this remains OPEN.

### 2026-12-03 recursive reduction — one six-dimensional zeta block statistic

Conditional on the recorded D14 quotient-cohomology decomposition, write
`H¹(C₉,Q̄ℓ)=W₀⊕W₁⊕W₂` with three six-dimensional blocks cyclically permuted
by Frobenius `F`. For `B=F³|W₀`, the exact identity is
`Tr(F⁹)=3Tr(B³)`. The trace `Tr(B³)` is an algebraic integer and, being one
third of the integer curve power sum, is rational; hence it is an integer.
Thus the parity target can be witnessed by one six-dimensional trace-cube
statistic. The D14 model/action correspondence and an exact source for `B`
remain open. This is only an ℓ-adic zeta-side decomposition, not a direct-sum
claim on `J(C)[2]`; no mod-2 reduction of the D14 projectors is justified.

### 2026-12-03 recursive reduction — parity trace without the four-divisor package

For only the degree-nine parity output, the K3 Lefschetz formula immediately gives

```text
Tr(Frob⁹ | H²_et(X̄,Qℓ)) ≡ #X(F_(5⁹)) (mod 2),
```

because `#X=1+Tr(Frob⁹|H²)+5¹⁸` and `1+5¹⁸` is even. Composing with the recorded same-displayed-model weighted-sum/count parity and historical `Π=1` produces an odd full-`H²` trace. Compared with the previously recorded quotient-trace route, this deletes the actual four-divisor eigenspace, its invariant-subspace proof, Gram/pairing data, trace additivity, `hSim`, and orthogonal complement from this single parity consumer. It does not delete those obligations from the exact residual trace sequence or Attempt1's stronger consumer.

The remaining minimum join is still substantial: the arithmetic `Π`/weighted sum, resolved point count, smooth proper K3 carrier, and geometric Frobenius must refer to the same displayed model; then that model must be connected to fixed `S₀` for the Hodge-S2 use. The historical `Π=1` receipt was not rerun, this composition is not a new count, and the selected-`S₀`/cycle-class/Hodge obligations remain OPEN. No Lean or computation was performed.

### 2026-12-03 recursive generalization — one all-degree parity adapter

For every `n≥1`, put `q=5ⁿ` and let `Sₙ` be the exact raw quadratic-character sum on the finite chart. If the same-model finite and resolved-infinity count identities are bound, then `Tₙ=#X(F_q)=q²+q+Sₙ+2q+1=q²+3q+Sₙ+1`. For the same smooth proper K3, Lefschetz gives `τₙ=Tr(Frobⁿ|H²)=Tₙ−1−q²=Sₙ+3q`, hence `τₙ≡Sₙ+1 (mod 2)` because `q` is odd. This is the minimal parity-only cohomology ABI across degrees: it requires no four-divisor eigenspace, Gram matrix, pairing, or quotient construction. The exact residual sequence still requires its stronger inputs.

This is an ordinary conditional identity, not an evaluated `Sₙ` family or a same-object producer. Open premises remain the exact chart and infinity fibers, identification of `Sₙ` with the chosen raw-sum definition, smooth-proper K3 model, and common Frobenius convention. In particular, the historical orbit parity `Π` only supplies the N9 parity after its separate arithmetic-sum bridge; it does not provide every `Sₙ` value. No computation, Lean proof, or test was performed.

### 2026-12-03 recursive reduction — parity-only boundary input for the N9 trace bit

For the N9 scalar parity consumer, the exact resolved-boundary cardinality `2q+1` is stronger than necessary. Let `P₉` denote the saved finite contribution `q²+q+S₉` only after its source sum is identified with the finite term of the same displayed model, and let `B₉` be that model's resolved complement. The count identity needed at this interface is only

```text
#X(F_(5⁹)) = P₉ + #B₉,
P₉ ≡ 0 (mod 2),  #B₉ ≡ 1 (mod 2).
```

Then `#X(F_(5⁹))` is odd. For a smooth proper K3, the Lefschetz identity `#X=1+Tr(Frob⁹|H²)+q²` and odd `q=5⁹` give `Tr(Frob⁹|H²)≡#X≡1 (mod 2)`. If a later consumer needs the quotient by the four divisor eigenspace, its removed trace is `4q`, also even, so the same bit follows once that invariant subspace and action are bound. Thus the minimum geometric boundary input for this one-bit route is the parity of the resolved complement, not its full point count; `#B₉=2q+1` remains a convenient stronger witness and is still useful to exact-integer trace consumers.

This is a conditional interface contraction, not new evidence: the already recorded conditional exact-boundary identity implies the odd boundary bit under its model hypotheses. It narrows what the N9 trace-bit consumer needs, but does not independently establish the boundary or bind `P₉` to the displayed model. The finite-chart/count identity, resolved-model boundary, smooth-proper K3 carrier, and common geometric-Frobenius convention must still be bound. The NTT output and historical report do not themselves supply those geometric identifications. No calculation, Lean, test, or model/status update was performed.



### 2026-12-03 N-way splice — Π supplies the degree-nine full-trace parity input

Compose the existing orbit-to-character-sum identity `Π≡1+S₉ (mod 2)` with the all-degree same-model identity `Tr(Frob⁹|H²)≡S₉+1 (mod 2)`. The saved `Π=1` therefore implies an odd full `H²` ninth trace, conditional on the exact certificate weight/root semantics and the geometric count/Frobenius binding. This bypasses both the genus-nine Jacobian/F₈ diagnostic branch and the four-divisor quotient for this one parity output. It does not validate the saved arithmetic run, prove the certificate-to-`S₉` adapter, or instantiate the fixed-`S₀` Hodge/cycle-class endpoint. Retain the distinct `w(u)` and `w(u)r(u)` meanings: the source is the product-weighted orbit parity `Π`, whose bridge to `S₉` is a separate lemma.

#### N9 producer boundary — current source binding versus replay

A read-only source check found the current `global_parity_verifier.py` hash `[原本のハッシュは省略]`, matching the historical manifest reconciliation. Its row arithmetic is explicitly `(orbit_length·preimage_weight·rational_root_count) mod 2`, with field decoding, Frobenius orbit checks, exact Dickson weights, and cubic-root count. The saved certificate/result hashes remain `[原本のハッシュは省略]` / `[原本のハッシュは省略]`. No verifier replay was run. Follow-up 495 correctly retains the JSON-to-Lean element/weight/orbit bindings as open; consequently the `Π→S₉` proof here is a paper-level exact identity plus historical arithmetic evidence, not an accepted end-to-end formal producer.


### 2026-12-03 hand proof — exceptional cubics in the weight-free N9 parity route

Let `K=F_(5^9)` and `f_u(X)=X^3+(u+1)X+(2u+1)`. Its discriminant
is `u^3−1` in characteristic five. Since `3∤|K^×|`, the only singular
parameter is `u=1`; there

```text
f₁(X)=X³+2X+3=(X−4)²(X−2),
```

so its two distinct roots give even root parity, agreeing with the convention
`n9ReducibilityBit(1)=0`. Every other `f_u` is separable. A separable cubic
has either 0, 1, or 3 roots in `K`, so its distinct-root parity is exactly
its reducibility indicator. In particular, the two even-weight image
exceptions have

```text
f₂(X)=X³+3X=X(X²−2),  r(2)=1,
f₋₂(X)=X³−X+2,        r(−2)=3.
```

The first count uses that 2 is nonsquare in `F₅` and remains nonsquare in the
odd-degree extension `K/F₅`. For the second, `X³−X+2` has no root at any
`a∈F₅` (its values at `0,1,2,3,4` are `2,2,3,1,2`), hence is irreducible
over `F₅`; its three distinct roots lie in `F_(5^3)⊂K`. Thus both
reducibility indicators are 1. With the recorded Dickson fiber classification
`w(u)∈{1,4,7}` on the image and `w=4` only at `u=±2`, all nonsingular
nonexceptional rows have `w` odd, while the two exceptional unweighted bits
cancel each other. Frobenius orbit lengths divide 9 and are odd. It follows
that the complete weighted orbit parity `Σ_O deg(O)w(u_O)r(u_O)` equals the
XOR of reducibility bits over image-orbit representatives; after removing
`u=1,±2`, only 124,024 smooth-row bits remain.

This proves the exceptional-root arithmetic needed by the weight-free ABI on
paper, conditional on the recorded image/weight classification and complete
indexing. It does not evaluate the remaining XOR, authenticate JSON-to-field
row coverage, or provide Lean/kernel evidence. No computation was run.

## 2026-12-03 — rank-parity restatement of the second-kind GCD target

For the exact mapped monic second-kind polynomial `h∈K[X]`, `K=F_(5^9)`,
with `deg h=418524`, set `R=K[X]/(h)` and let `M_g` be multiplication by
`g=X^(5^9)−X`. The generic PID kernel identity gives

```text
 d₂ = deg gcd(h,g) = dim_K ker(M_g) = 418524 − rank_K(M_g),
 d₂ ≡ rank_K(M_g) (mod 2).
```

The final congruence uses that 418524 is even. This is an exact alternate
interface for the one-bit target, not a computational shrink: the linear map
still acts on a 418,524-dimensional algebra, and neither its rank nor its
parity is known. Exact identification of `h` with the historical FU791
recurrence remains open. No matrix, GCD, or Lean computation was performed.

## 2026-12-03 — base-field factor-parity form of the open N9 bit

For an exact monic `h∈F₅[X]`, write its distinct irreducible factors as
`p_i`. Since `X^(5^9)−X` is the squarefree product of precisely the
irreducibles of degrees `1,3,9`,

```text
d₂ = Σ_(p_i | X^(5^9)−X) deg(p_i),
 d₂ mod 2 = #{p_i | h : deg(p_i)∈{1,3,9}} mod 2.
```

This is an exact restatement of the same open arithmetic bit. Repeated
multiplicity in `h` is ignored, but the distinct-factor parity is not known.
The exact `h`/FU791 binding is open; no factorization or proof certificate
has been produced, and no cost advantage over the orbit table or nine
Frobenius remainders is established.

The degree-nine factor count also equals the dimension of the Frobenius-fixed
subspace of `A9=F₅[X]/(g9)`, where
`g9=gcd(h_sf,X^(5^9)−X)/gcd(h_sf,X^(5^3)−X)`. This gives a linear-representation
interface for the same open bit; it neither evaluates the dimension nor
removes the need to identify the exact polynomial and pullback. No accepted
Lean binding or lower-cost certificate is available.

For the base-field squarefree polynomial `h_sf`, the exact-degree-nine factor
count `r₉` satisfies
`9r₉=deg gcd(h_sf,X^(5^9)−X)−deg gcd(h_sf,X^125−X)`. Hence
`r₉≡d₉−d₃ (mod 2)`. Keep parameter degree separate from x-root factor
degree: if `J` is the parity of degree-three nonsplit parameter orbits whose
cubic fiber is irreducible over `F125`, then `d₃≡1+J` and
`r₉≡I₉^ns+J`; these corrections cancel to give
`d₉≡1+I₉^ns (mod 2)`, conditional on exact source-to-pullback binding. The
large N9 GCD/parity remains unevaluated.

The base-field factorization reformulation introduces a bookkeeping bit
`J`: among the two degree-three nonsplit parameter orbits in the `P₈` image,
count modulo 2 those whose cubic fiber is irreducible over `F₁₂₅`. The saved
low-degree argument establishes odd root counts only over `F_(125³)` and
therefore does not determine `J`. It is not needed to prove the total
`d₂≡1+I₉^ns` identity, because it occurs once in the degree-3 x-factor term
and once in the degree-9 x-factor term and cancels. It remains necessary if
one wants to identify the degree-nine factor parity with `I₉^ns` by itself.

## 2026-12-03 VGS θ² coordinate — direct graph-cycle reduction

On the VGS cyclic-cover model, §4.8 defines Γₖ for k∈{0,…,6}, with degree-two action [Γₖ]₂=(σ⁻ᵏ)*, and identifies Γ₁+Γ₋₁ with θ=ζ₇+ζ₇⁻¹ on T_a. Therefore the algebraic cycle

```text
C₂ = Γ₂ + Γ₋₂ + 2Δ
```

has action (σ⁻²)*+(σ²)*+2I = ((σ⁻¹)*+σ*)² = θ² on T_a. This is a checked ordinary identity from the cited graph convention and ring algebra. It replaces the proposed Γ₁+Γ₋₁ self-composition route for the third basis coordinate, so the minimum producer no longer needs a correspondence-composition law if this direct cycle can be transferred.

Remaining obligation: show that this particular τ-invariant cover correspondence descends through/resolves the VGS degree-two quotient with the correct rational normalization, transports to the selected S₀×S₀ cycle, and has EndField coordinate θ² under the exact fixed-object Künneth/cycle-class map. Then correct its algebraic block using the 18 divisor/endpoint lifts. The candidate is not yet a same-S₀ cycle witness; the 21-coordinate criterion, target identification, real-field equality, and Hodge conclusion remain OPEN. The primary paper explicitly makes the ±1 cycle transfer; the analogous ±2 transfer is a new derivation to verify, not a quoted theorem. No Lean or runtime verification was performed.

## 2026-12-03 quotient-transfer lemma for the VGS θ² witness

Let π:Y→Q=Y/⟨τ⟩ be a finite degree-two quotient, and let C₂ be a τ-invariant correspondence on Y. Define Z₂=(1/2)(π×π)₊C₂ with rational coefficients. Correspondence functoriality gives Z₂*=(1/2)π₊C₂*π*. For x in the invariant summand and C₂* commuting with τ*,

```text
π*Z₂*x = (1/2)π*π₊C₂*π*x
           = (1/2)(1+τ*)C₂*π*x
           = C₂*π*x.
```

Therefore Z₂ is conjugate to C₂ on that invariant summand, with the degree-two factor normalized exactly. Since τσ²τ=σ⁻² and τ fixes Δ, the cover cycle C₂=Γ₂+Γ₋₂+2Δ is τ-invariant; its action there is θ².

VGS does not present its cover-to-E_a map as a finite morphism of smooth surfaces: it describes a rational map birational to the quotient and obtains T_a≅T(E_a) after desingularization/birational modification. The quotient identity above does not discharge those steps. The remaining precise obligation is to construct the rational correspondence on E_a (or a resolution), prove the induced equivariance square on the same transcendental subspace despite exceptional algebraic classes, and then transport it to the selected S₀ and the exact cycle-class/Künneth target. This strengthens the previous “check quotient transfer” plan to an explicit normalized identity, while retaining the fixed-object proof as OPEN. No Lean or computation was performed.

## 2026-12-03 resolution-level θ² transfer — exact remaining map

Let Z resolve the VGS rational map from Y=\tilde E_a to X=E_a, with p:Z→Y birational and q:Z→X generically degree two. For C₂=Γ₂+Γ₋₂+2Δ on Y, transfer its action to Z by C_{2,Z}=ᵗΓ_p∘C₂∘Γ_p. The rational algebraic correspondence

```text
Z₂=(1/2)Γ_q∘C_{2,Z}∘ᵗΓ_q
```

acts on X if the exact transcendental subspace identification q*T(X)=p*T_a holds. Indeed C_{2,Z} then acts as θ² there, and q_*q*=2 id makes the factor 1/2 cancel. This replaces any need for a general correspondence composition identity in the abstract span theorem; compositions here only construct one explicit cycle and their action follows from graph functoriality.

VGS reports T_a≅T(X) after desingularization and blowdowns, but the current record does not identify those maps with p*, q* or prove q*T(X)=p*T_a on the same resolution. That equality, treatment of exceptional algebraic classes, and subsequent transport to the selected S₀×S₀/Künneth coordinates are the minimum remaining obligations for this direct θ² witness. Status: conditional construction derived; typed VGS instance OPEN; no Lean or runtime verification.


### 2026-12-03 — derive the common-resolution T-subspace identity from VGS uniqueness

**New conditional lemma; exact VGS resolution still open.** Let \(X=E_a\), \(Y=\tilde E_a\), and let \(T(X)\) be the transcendental Hodge structure. Suppose a smooth projective surface \(Z\) has maps \(p:Z\to Y\) and \(q:Z\to X\), where \(p\) is birational, \(q\) is generically finite of degree two, and an involution \(\tau_Z\) satisfies \(p\tau_Z=\tau_Yp\), \(q\tau_Z=q\). Assume the VGS §4.7 facts: \(T(X)\) is simple with one-dimensional \(H^{2,0}\), and \(T_a\) is the unique simple Hodge substructure in \(H^2(Y,\mathbb Q)^{\tau_Y^*}\) with nonzero \(H^{2,0}\). Then

```text
q* T(X) = p* T_a  inside H²(Z,Q).
```

**Proof.** Put \(W=q^*T(X)\). Since \(q_*q^*=2\,\mathrm{id}\), \(q^*\) is injective and \(W\) is simple. The relation \(q\tau_Z=q\) makes \(W\) invariant; equivariance of \(p\) shows \(p_*W\subset H^2(Y,\mathbb Q)^{\tau_Y^*}\). The birational map is an isomorphism on holomorphic two-forms, so \(p_*|_W\) is nonzero. Simplicity makes it injective, and VGS uniqueness identifies its image with \(T_a\). For a birational morphism of smooth surfaces, the blow-up decomposition is \(H^2(Z,\mathbb Q)=p^*H^2(Y,\mathbb Q)\oplus E_p\), with \(E_p\) generated by exceptional divisor classes of type \( (1,1)\). The exceptional projection \(W\to E_p\) is a Hodge morphism that kills \(W^{2,0}\); simplicity forces that projection to vanish. Thus \(W\subset p^*H^2(Y,\mathbb Q)\), and \(p_*W=T_a\) gives the asserted equality.

**Reduction obtained.** The previous resolution-transfer formula need not assume \(q^*T(X)=p^*T_a\) as a separate mysterious identification. It follows from VGS’s uniqueness once the exact equivariant resolution and its maps are supplied. Hence the remaining local geometric task is to exhibit/bind those maps and prove their stated properties. Apply this lemma to the existing formula \(C_{2,Z}=\,{}^t\Gamma_p\circ C_2\circ\Gamma_p\), \(Z_2=\frac12\Gamma_q\circ C_{2,Z}\circ{}^t\Gamma_q\); \(q_*q^*=2\) then gives the \(\theta^2\)-action on \(T(X)\). The later transport to the fixed \(S_0\), exact Künneth/EndField coordinate, and algebraic-block correction remain separate OPEN obligations.

**Evidence boundary.** Source: van Geemen–Schütt, *On families of K3 surfaces with real multiplication*, Forum Math. Sigma 13 (2025), §§4.7–4.8, DOI [10.1017/fms.2024.146](https://doi.org/10.1017/fms.2024.146). §4.7 supplies simplicity, the unique invariant simple substructure, and the quotient/desingularization narrative; §4.8 supplies the graph-cycle action convention. The exact common resolution is not explicitly constructed in this note. This is an ordinary conditional Hodge argument, not Lean verification or a completed Hodge proof.




### 2026-12-03 — close abstract resolution existence and transfer θ² to the fixed S₀ conditionally

The preceding note left “the exact VGS common resolution” open. This was too strong as an existence claim. VGS §4.7 says the rational map \(\phi:Y=\tilde E_a\dashrightarrow X=E_a\) is birational to the quotient by \(\tau\). Hence \(\phi\) is \(\tau\)-invariant and has degree two. Close its graph \(\Gamma_\phi\subset Y\times X\). The action \(\tau\times\mathrm{id}\) preserves this projective graph and its projection to \(Y\) is birational. By the equivariant resolution theorem in characteristic zero (Abramovich–Wang, Theorem 0.1), there is a smooth projective \(Z\) with a lifted involution and an equivariant projective birational map \(Z\to\Gamma_\phi\). Composing the two graph projections gives \(p:Z\to Y\) birational and \(q:Z\to X\) generically finite of degree two, with \(p\tau_Z=\tau_Yp\), \(q\tau_Z=q\). The birational modification preserves the graph's function field, so the degree remains two.

Combine this construction with the preceding uniqueness lemma. For \(C_2=\Gamma_2+\Gamma_{-2}+2\Delta_Y\), graph transfer gives \(C_{2,Z}=p^*C_2p_*\) in correspondence notation, and define \(Z_2=\frac12q_*C_{2,Z}q^*\), equivalently the graph-composition formula already recorded. Since \(q^*T(X)=p^*T_a\) and \(C_2\) acts by \(\theta^2\) on \(T_a\), the transferred correspondence acts by \(\theta^2\) on \(q^*T(X)\). The degree formula \(q_*q^*=2\,\mathrm{id}\) then shows \(Z_2\) acts by \(\theta^2\) on \(T(E_a)\). This establishes a conditional rational algebraic cycle on \(E_a\times E_a\), without explicitly calculating the blowup centers.

The previously recorded VGS a=1 generic-curve match and relatively-minimal model uniqueness transport this cycle along \(E_a\simeq S_0\). Thus the direct θ² candidate is now a conditional algebraic cycle on the fixed \(S_0\times S_0\), with the action on \(T(S_0)\) conjugate to \(\theta^2\). This is genuine progress: the abstract quotient/resolution and same-resolution T-subspace equality are no longer independent open premises. The cyclic input-K3 derivation still awaits independent second review.

**Remaining exact core.** The full Künneth class of \(Z_2\) has not been identified in the Attempt19 target \( ((\mathbb Q\times(A\otimes_{\mathbb Q}A))\times\mathbb Q)\times\mathrm{EndField}\). In particular, the EndField coordinate equality and correction of the algebraic Künneth block with the 18 existing lifts remain OPEN. No same-object Lean term is supplied; Hodge-S2 remains OPEN (0/7). No tests, Lean build, or computation were run.

**Sources.** van Geemen–Schütt, *On families of K3 surfaces with real multiplication*, Forum Math. Sigma 13 (2025), §4.7 lines 803–807 and §4.8 lines 820–832, DOI 10.1017/fms.2024.146. Abramovich–Wang, *Equivariant Resolution of Singularities in Characteristic 0*, Theorem 0.1: https://www.intlpress.com/site/pub/files/_fulltext/journals/mrl/1997/0004/0003/MRL-1997-0004-0003-a011.pdf. The source establishes abstract existence through classical geometry; it does not provide an explicit resolution sequence or Künneth-coordinate certificate.



## 2026-12-03 — Hodge Labs Grothendieck/excision route: typed import boundary

**External snapshot audited read-only.** Hodge Labs `statement` currently pins Lean `v4.36.0` in its default-branch `lean-toolchain` (fetched text; SHA `[内部の識別子は省略]`). Its `HodgeStatement/Statement.lean` defines `GeneralizedHodgeConjecture` as Hodge coniveau implying geometric coniveau, and `OrdinaryHodgeConjecture` as existence of a closed support of codimension at least `p` on whose complement a rational Hodge class in degree `2p` restricts to zero. The file proves the API implication by specializing to the span of one class, `k=2p`, `c=p`. The two conjecture assertions themselves are not thereby proved. The mirrored Formal Conjectures PR #9162 is open and unmerged at pinned head `[内部の識別子は省略]`; its `Hodge.lean` marks both conjecture theorems `sorry` and contains the specialization implication. PR metadata and upstream authors' CI/axiom claims are not an independent local kernel build. Hodge Labs `EQUIVALENCE.md` states the equivalence argument is pen-and-paper (purity/Gysin/excision); it is not a Lean proof of equivalence.

**S² target specialization.** For the selected smooth projective `S₀×S₀`, dimension four, the relevant ordinary statement is the `p=2`, degree-four specialization: for each rational `(2,2)` class `α`, exhibit one Zariski-closed `D⊆S₀×S₀` with `dim D≤2` and show `α` restricts to zero on the complement. This is a support formulation of the desired conclusion, not a cycle witness by itself and not an established reduction in proof cost. The Hodge Labs generalized theorem would imply it only if that generalized theorem were proved and the exact `X`, cohomology, Hodge component, and rational class were bound to the internal workspace objects. The Lean API implication is reusable as statement-level architecture, not as an imported proof of Hodge.

**Candidate support contraction (conditional).** Let `B=⋃_{i=1}^4 Supp(D_i)` for the four named NS divisors, and let `Z_D` be the proper-model closure of the common-affine relation `x'=x, y'=y, D₇(t')=D₇(t)`. The proposed support is `D_*=(S₀×{p})∪({p}×S₀)∪(B×B)∪Z_D`. The affine monic degree-seven relation supports finiteness of the first projection there, but the record does not yet establish the exact proper-model closure, its dimension bound, or the restriction-kernel membership of all 21 proposed Hodge generators. Thus `D_*` is a four-family support candidate, not an accepted geometric-coniveau certificate. Each closure/model map and each generator restriction is a separate typed obligation.

**EX06 reduction: avoid an operator-composition obligation.** Put `θ=ζ₇+ζ₇⁻¹`, `c₁=θ`, `c₂=θ²−2`, and let `A₁,A₂` denote the two algebraic correspondence actions on the same rational transcendental Hodge structure `T(S₀)`. If a nonzero `ω∈T(S₀)⊗ℂ` satisfies `A₁ω=c₁ω`, `A₂ω=c₂ω`, with `c₁` satisfying the irreducible cubic `x³+x²−2x−1`, then `I,A₁,A₂` are Q-linearly independent: applying `aI+bA₁+dA₂=0` to `ω` gives `(a−2d)+bc₁+dc₁²=0`, which forces all coefficients zero. This removes the need to prove the endomorphism identity `A₂=A₁²−2I` merely to prove independence. It does not remove the need to bind both algebraic correspondences and both eigenvalue equations to the same `T(S₀)`, establish the cubic/minimal polynomial, or prove `dim_Q End_Hdg(T(S₀))=3`. The latter is not supplied by the generic VGS end-field statement for the selected special member. The CM/Charles–Buskin branch remains an OR branch; do not make `E=K` a universal premise.

**Router disposition.** The Hodge Labs route is a target/API node and possible support-based output adapter. It does not connect the N9 arithmetic, VGS θ² correspondence, Dickson support, or the fixed `S₀` class map without explicit same-object bridges. The most economical hybrid candidate is: use the three independent algebraic endomorphism actions to span the transcendental `(2,2)` block (conditional on the exact dimension and field action); use the existing 18 algebraic lifts for the remaining algebraic block; bind these 21 generators to a common support family `D_*`; then prove support closure, dimension, and restriction vanishing. Every arrow remains conditional/open until its exact maps and cohomology objects are identified. No Lean, tests, build, or numerical computation was run. Hodge-S2 stays OPEN (0/7); S6 and S26 remain separate.



### Scope correction — support-form statement versus cycle-class conclusion

The Hodge Labs `OrdinaryHodgeConjecture` Lean definition is the support/excision proposition: a rational Hodge class restricts to zero on the complement of a codimension-`p` closed subset. The internal workspace target is phrased as algebraicity of every rational Hodge class, via algebraic cycles. Do not identify these propositions as definitionally identical. The Hodge Labs `EQUIVALENCE.md` gives a pen-and-paper equivalence route using purity/Gysin (and related comparison input); the audited Lean module proves the implication from its amended GHC proposition to its support-form ordinary statement, not the bridge from that statement to an algebraic cycle on the selected `S₀×S₀`. Consequently the support route is a potentially useful alternative endpoint only if this equivalence and all hypotheses are supplied; it does not yet close the internal workspace target or establish a formalization-cost reduction. This narrows the preceding phrase “useful direct target”: it is direct only for the support-form target, and remains an adapter for the current algebraic-cycle target.



## 2026-12-03 — finite-cycle common-support reduction (alternative to explicit D₇ closure)

Let `X=S₀×S₀` and suppose the selected 21 algebraic codimension-two cycles `c₁,…,c₂₁` have cycle classes spanning the exact rational Hodge target `Hdg⁴(X,ℚ(2))`. For each `cᵢ`, let `Zᵢ` be its closed algebraic support. Since `X` has dimension four and each `cᵢ` is a codimension-two cycle, `dim Zᵢ≤2`. Put `D=⋃ᵢ Zᵢ`; this finite union is closed and has dimension at most two. The restriction of `cl(cᵢ)` to `X\Zᵢ` vanishes by the support property of the cycle-class map; naturality then gives vanishing on the smaller open `X\D`. Linearity and the spanning hypothesis imply every target Hodge class restricts to zero on `X\D`. This is the finite-support lemma connecting the existing 21-coordinate cycle-span route to Hodge Labs' excision formulation.

**Recursive reduction.** This route does not require the special incidence support `Z_D`, its explicit D₇ equation on the chosen compactification, or a separate proof that each named generator lies in the four-family `D_*`. Replace those model-specific obligations with one generic typed interface: same-object codimension-two cycles, their closed supports and dimension bounds, cycle-class restriction compatibility, and the already-required surjectivity into the actual Hodge target. The core 21-coordinate/same-`S₀` producer and Hodge-target identification are unchanged. Because the 21-cycle spanning statement already proves the classical algebraic-cycle conclusion when instantiated, this is a support-presentation reduction, not a reduction in the underlying proof of Hodge algebraicity. Formalization savings are unknown; the saved Attempt19 ABI contains an abstract linear `Cycle` and no support/restriction structure. The Hodge Labs Lean API itself does not provide this adapter.

**Minimal conditional statement.** Given a smooth projective fourfold `X`, a finite list of codimension-two cycles `cᵢ`, an identification of their cycle-class span with `Hdg⁴(X,ℚ(2))`, and the standard cycle-class restriction/support lemma, the union of the `Supp(cᵢ)` is a geometric-coniveau-2 support for the full target. No assumption on an explicit Dickson incidence equation is needed for this implication. The assumptions do not yet hold as a fixed-S₀ accepted producer: the 21 class coordinates, actual Hodge-space identification, transported θ² witness, and `End_Hdg(T(S₀))` dimension remain open.

**Evidence boundary.** Read Attempt19 `KunnethProductCycleBasis.lean` at the recorded local path: its `Cycle` type is abstract, and its surjectivity theorem takes the 18 algebraic coordinate identities plus cubic correspondence inputs; it does not model cycle supports, open restriction, or Hodge Labs' geometric-coniveau predicate. Therefore this lemma is presently an ordinary paper-level reduction with a missing typed support adapter, not a Lean result. Keep the explicit `D_*` proposal as an optional geometric packaging route, not a required obligation of the finite-cycle support route. No Lean, test, build, or computation was run.





## 2026-12-03 — N9 weighted-root parity and the remaining one-bit producer

The all-degree ordinary identity now gives, for `q=5ⁿ`, `Zₙ=Σ_u w(u)r(u)≡tr(Frobⁿ|J(C)[2]) (mod 2)` under the exact incidence-curve/normalization/Frobenius bindings. Here `r(u)` is the number of distinct cubic roots and the summand is the full multiplicity-weighted contribution `w(u)r(u)`. This is not the number of odd-weight image orbits and is not a claim that every image orbit has weight one. The identity is proof-level parity algebra, not an evaluation or formal verification.

**Smallest remaining arithmetic target.** For the N9 selector, one independent witness of either `Z₉ mod 2` or `tr(Frob⁹|J(C)[2])` would suffice for this scalar bridge; the historical 124,027-row evidence remains unverified as a current typed producer and must not be declared eliminated. The current graph has no independent exact same-curve J[2] action/value witness (`N9-J2-FROBENIUS-TRACE-ODD` remains OPEN). A candidate matrix is useful only after its basis, curve, and geometric-Frobenius convention are bound to the same normalized incidence curve. The characteristic-5 Cartier/Hasse–Witt route is not itself a mod-2 J[2] trace witness; an explicit bridge to the relevant mod-2 characteristic data is still required. The selected-`S₀` and Hodge/cycle-class obligations remain downstream and OPEN. No computation, Lean, or tests were run.



### 2026-12-03 read-only audit — no independent genus-nine J[2] producer located

Re-read the local conditional trace lemma, the reciprocal trace-bit reduction, and the internal workspace N9 trace-necessity / one-bit adjudications. Follow-up 278 (Science SHA-256 `[原本のハッシュは省略]`) explicitly says no smooth-projective model with a certified 2-torsion basis or Frobenius action matrix was constructed. The reciprocal note (SHA-256 `[原本のハッシュは省略]`) proves a conditional identity translating `tr(M⁹)` into `p₉(Q)+p₇(Q)+p₅(Q)+p₁(Q)`, but supplies no `Q` for this exact action. internal workspace's trace-necessity note (SHA-256 `[原本のハッシュは省略]`) shows the current N1–N8 Newton/self-duality data admit root-of-unity branches; its selected residual polynomial uses the reported N9 trace. The one-bit composition notes (SHA-256 `[原本のハッシュは省略]` and `[原本のハッシュは省略]`) retain the historical arithmetic certificate as a separate source-bound route, not an independent J[2] producer.

**Audit conclusion.** The 18×18 binary matrix remains a certificate specification, not an existing action artifact. The smaller reciprocal `Q` remains a representation format, not an independent value source; using the saved N9 parity to select `Q` is circular for the independent-trace consumer. The all-degree `Zₙ`/J[2] identity does not create missing values. The minimum unresolved N9 scalar obligation is therefore an independent, exact-curve-bound producer for either `Z₉ mod 2` or `tr(Frob⁹|J(C)[2])`, plus the curve/action convention binding. This targeted cross-read is not an exhaustive inventory of every external repository and does not authorize computation or Lean. Hodge-S2 remains OPEN (0/7); no process, test, Lean, NTT, or numerical calculation was run.




### 2026-12-03 — all-degree weighted GCD/nullity trace identity

The weighted-root/Jacobian bridge has an exact multiplication-kernel form. For `q=5ⁿ`, `fᵤ=X³+(u+1)X+2u+1`, and `Mᵤ` multiplication by `X^q−X` on `F_q[X]/(fᵤ)`, the generic root-count theorem gives `r(u)=deg gcd(fᵤ,X^q−X)=dim ker(Mᵤ)` because `deg fᵤ=3<q`. Therefore `Σᵤw(u)deg gcd(fᵤ,X^q−X)=Σᵤw(u)dim ker(Mᵤ)=Zₙ≡tr(Frobⁿ|J(C)[2]) (mod 2)`, under the already stated same-curve conditions. Repeated roots are covered by nullity; determinant-zero alone is not a substitute at `u=1`, where nullity is 2. This is an ordinary identity only: the weighted GCD/kernel sum is unevaluated, the row certificate remains separately bound, and no independent J[2] value has appeared. No calculation, Lean, or tests were run.





### 2026-12-03 — candidate row-free N9 value ABI

The N9 parity identity can be pulled back along `D₇` and written as `Z₉ ≡ deg gcd(R(T),T^q−T)−w₉(1) (mod 2)`, where `R(T)=Res_X(f_(D₇(T))(X),X^q−X)` over `K=F_(5^9)`. Its derivation uses the unique singular parameter `u=1`, where the cubic has two distinct roots and contributes even parity; all other fibers are separable and root parity is the resultant-zero predicate. The recorded `w₉(1)=7` would make the correction one bit. This is a new exact algebraic ABI, not yet a smaller certificate: no resultant/gcd computation, coefficient certificate, complexity bound, independent `w₉(1)` source binding, or comparison against the 124,027-row certificate exists. The next minimum obligation is to establish a compact, independently checkable representation for `R mod (T^q−T)` and the gcd degree, then compare its verification cost and evidence independence with the row table. HODGE status remains OPEN (0/7).



### 2026-12-03 — singular-fiber correction no longer needs the row value as a premise

For the standard Dickson normalization, the exact identity `w₉(1)=7` follows by writing `t=z+z⁻¹`, solving `z⁷+z⁻⁷=1`, and using `5⁹≡−1 mod 42` to show the fourteen `z` roots lie in inverse pairs over `F_(5⁹)`, giving seven `t` values. This closes the *ordinary algebraic derivation* of the singular-fiber correction used in the resultant/GCD ABI. Remaining obligations are to bind the project's Dickson convention, formalize or independently certify this derivation if required, and compute/check the resultant-GCD value. The historical row value is corroboration, not the proof premise.



### 2026-12-03 — minimize the formal singular-weight obligation

No new general D7 fiber-count proof is needed for `w₉(1)`: saved Follow-up 453 already kernel-checks the exact 7-element fiber theorem under an image-witness and nonsquare-discriminant premise; Follow-ups 456/457 bind the classifier and weighted-root sum, and Follow-up 424 binds the project D7 normalization. The remaining adapter inputs are `D7(1)=1` and `¬IsSquare(2 : F9)`. The paper proof of nonsquareness is short: a square root would have multiplicative order 8, but `5⁹−1≡4 mod 8`. Formal composition is uncompiled. This narrows the formal obligation to two elementary specialization facts plus one application of an existing theorem, rather than reproving the fiber classification. Resultant/GCD evaluation and its certificate-size comparison remain open.



### 2026-12-03 — normalization binding is already supplied by Follow-up 424

Correction to the preceding “bind the project D7 convention” action: Follow-up 424's saved Lean declaration explicitly identifies the project `RootParityBridge.dickson7` with Mathlib's D7 and proves the `z+z⁻¹` identity; its artifact manifest passes read-only hash verification. Follow-ups 453/456/457 define/use the same explicit polynomial `t^7−7t^5+14t^3−7t` over `F9`. The source-level normalization gap is therefore closed by existing evidence. Only the u=1 adapter premises (`D7(1)=1`, `2` nonsquare in F9) and its compatible-module composition remain uncompiled.


### 2026-12-03 — do not infer compression from the resultant identity

The raw pullback resultant `R(T)=Res_X(f_{D₇(T)}(X),X^(5⁹)−X)` has exact degree `13,671,868`: the split product has one constant factor at `x=-2` and `5⁹−1` degree-7 factors. A dense coefficient representation would require 13,671,869 slots. No such vector was generated and no encoding size/runtime was measured. The minimal open obligation is now to produce a compact, independently checkable representation of `R mod (T^(5⁹)−T)` sufficient to certify the gcd degree and compare its bytes and verification cost with the 124,027-row artifact. Until then, the resultant is a conditional algebraic reformulation, not a demonstrated compressed certificate or replacement producer.


### 2026-12-03 — packed nullity is a bridge, not yet a producer

The finite-algebra formulation `A=F_(5⁹)[T,X]/(T^(5⁹)−T, f_{D₇(T)}(X))` packages the weighted root count as `dim ker(μ_{X^(5⁹)−X}:A→A)=Z₉`; its proof is CRT over the `T`-fibers and the standard polynomial multiplication/GCD kernel identity. This removes the separate singular-fiber correction needed by the resultant's determinant-zero indicator. The remaining evidence obligation is to bind these exact quotient maps and the kernel-dimension parity to the saved N9 arithmetic bit and the same-curve `J(C)[2]` trace interface. No value of the `3·5⁹`-dimensional kernel has been computed, and no compact certificate or cost advantage has been demonstrated.


### 2026-12-03 — evaluate the three rank-stratum GCDs, not only the determinant

For the 3×3 multiplication matrix `A=M_X^q−M_X` over `K[T]/(T^q−T)`, the exact N9 weighted root count is the sum of three common-root counts: `gcd(F,det A)`; `gcd(F, all 2×2 minors)`; and `gcd(F, all entries)`, with `F=T^q−T`. These encode nullity thresholds 1, 2, and 3, respectively. This removes the singular `w₉(1)` correction structurally and preserves all fibers. The open work is to bind the matrix entries to the exact project cubic/D7 source, derive a compact checkable representation for the three GCD-degree values, and compare actual cost/size to the archived rows. No GCD or rank values have been computed; geometric trace and selected-S₀ bindings remain open.


### 2026-12-03 — one-GCD parity after removing the singular factor

For `P(U)=Res_X(f_U,X^q−X)`, the exact factorization `P(U)=(U−1)^2P₀(U)` follows because `x=−1,2` are the two roots of `f₁`, each contributes one linear factor in U, and no other x-factor vanishes at 1. The existing all-parameter distinct-root parity lemma then gives `Z₉ mod 2 = deg gcd(P₀(D₇(T)),T^q−T) mod 2`, with no `w₉(1)` input. The open obligation is to formalize the factor multiplicity and bind the resulting polynomial map to the project D7/cubic definitions, then certify this single GCD parity independently. Its raw degree remains 13,671,854; certificate size and computation cost remain unknown.


### 2026-12-03 — exact Lean adapter obligations for the one-GCD bit

Saved consumers and their exact surfaces: Follow-up 486 `cubicRootCount_mod_two_eq_reducibilityBit (u : F9)`, where `n9ReducibilityBit u = 1` iff `u≠1` and the displayed cubic is nonirreducible; Follow-up 473 `sum_by_fiber_weight (g : F9→ℕ)`; and its weighted root-sum theorem. The remaining candidate theorem should define `Q(U)` as the finite product over `x:F9` excluding `−1,2`, prove `Q.eval u = 0 ↔ n9ReducibilityBit u=1`, set the project D7 polynomial `D(X)=X^7−7X^5+14X^3−7X`, then prove `((Q.comp D).gcd (X^(5^9)−X)).natDegree % 2 = (Σ_t n9ReducibilityBit(dickson7 t)) % 2`. The generic bridge is the cardinality of common roots of a squarefree split polynomial and a second polynomial. Compose with Follow-up 473's fiber regrouping and Follow-up 486's weighted parity theorem. Follow-up 424 already source-binds the exact displayed D7 function to Mathlib's D7 polynomial; the new consumer still needs its F9 evaluation equality and exact imports. No candidate source was written or compiled.


### 2026-12-03 — exact N9 proposition for Attempt19 remains an interface obligation

**Candidate target.** Instantiate Attempt19's unconstrained `geometricN9ResidualOdd : Prop` with `Odd(rawCharacterSum(F_(5^9))−5^9)` only if the intended consumer is arithmetic residual parity. Its accepted record contains no N9 integer scalar and does not define geometric trace parity.

**Minimal missing bridge.** Prove a source-bound implication from the recorded `Σ_u w(u)r(u)≡1` bit to that exact proposition using (1) the shared cubic equation and full weighted statistic, (2) `S₉≡1+Σ_u w(u)r(u) (mod 2)`, and (3) the exact finite-sum equality to Attempt19 `rawCharacterSum`. Current graph node `N-PICARD-N9-ARITHMETIC-RESIDUAL-ODD` records this as conditional; certificate field/model bindings and the raw-sum adapter remain OPEN.

**Stronger geometric reading.** If a downstream theorem requires an actual cohomological trace, additionally identify the same-model K-valued trace `#X−1−q²−4q=S₉−q` with the integer residual via an injective characteristic-zero cast and bind the exact model/Frobenius hypotheses. Attempt1's conditional theorem and ordinary count substitution do not close this adapter. A genus-nine `J(C)[2]` value is not needed to instantiate the arithmetic-only proposition, but the independent curve producer remains OPEN. No Lean run, computation, or test occurred; Hodge-S2 remains OPEN (0/7).


### 2026-12-03 correction — only the certificate-to-Lean row adapter is new at the arithmetic layer

Do not duplicate saved formal lemmas. Follow-up 495 already proves the local verifier-row product parity to `n9ReducibilityBit` for odd orbit lengths, including that the permitted lengths 1/3/9 are odd. Follow-ups 473/486 prove D7 fiber regrouping and cubic-root-count parity. Attempt30 already proves the N1–N9 finite-chart character sum equals Attempt19 `rawCharacterSum` over every finite characteristic-five field; its Science packet reports exit 0, source/OLean/log hash match, and axiom profile without `sorryAx`, but it is historical and uses a mixed-tree import environment.

**Smallest new arithmetic obligation:** instantiate Follow-up 478's premises from the exact frozen JSON row family: decode each coefficient array to a unique `u:F9`; prove canonical representatives, allowed orbit lengths and position/Frobenius relations; show pairwise disjoint exhaustive coverage of the relevant nonzero D7-fiber support; bind row weight and cubic root count to the same `u`; and equate the parsed subtotal with the recorded parity result. Then apply the existing local/root and sum bridges and the ordinary identity `S₉−5⁹≡W (mod 2)` to obtain an explicitly named arithmetic residual parity proposition. The saved receipt is provenance/result evidence, not itself this Lean row adapter or cryptographic authentication.

Keep any cohomological interpretation separate: Attempt19's `geometricN9ResidualOdd` remains an arbitrary caller-provided proposition. Same-selected-model K-valued trace, integer cast, Frobenius hypotheses, fixed-S₀, and final Hodge obligations remain OPEN. No Lean build, test, or computation occurred in this continuation.


### 2026-12-03 correction — the raw-sum parity transport is smaller than previously listed

The previously listed generic finite-sum equality is already supplied by Attempt30, and Follow-up 478 already proves the resolved-count parity conclusion from its row premises. For the arithmetic-only Attempt19 target `Odd(rawCharacterSum(F9)−q)`, the remaining downstream adapter is only: (1) pointwise identify `RootParityBridge.displayedFiberPolynomial` with Attempt30 `finiteRhs` in characteristic 5; (2) use Attempt30's saved `finiteCharacterSum=rawCharacterSum`; (3) use odd `q=5^9` and `q²+3q+1+S ≡ S−q (mod 2)`. This adapter is source-derived but uncompiled.

The upstream JSON-to-row premises are not closed: exact tuple decoding to `u:F9`, canonical representatives, orbit-position/Frobenius relation, disjoint exhaustive support coverage, row weight/root-count binding, and certificate subtotal equality remain open. Attempt19's `geometricN9ResidualOdd` is still an arbitrary caller-supplied `Prop`; instantiate it with the arithmetic proposition only if that is the intended consumer, and do not relabel the result as a geometric trace. No Lean, computation, or tests were run. Hodge-S2 remains OPEN (0/7).


### Exact smallest Lean interface for the remaining polynomial crosswalk

For `F9 := GaloisField 5 9`, the next candidate declaration is the pointwise equality

`∀ t x : F9, Hodge0A.RootParityBridge.displayedFiberPolynomial t x = Science.Hodge.HODGE0A.N1N9FiniteFieldCoordinateInvarianceAttempt03.finiteRhs_n1n9field_20261108_attempt03 t x`.

Its premises are only the existing field/typeclass instances and characteristic five. Unfold the displayed polynomial, its `dickson7`, the reduced polynomial, and `finiteRhs`; use `(5:F9)=0`, hence `7=2` and `14=4` in `F9`. Then `Finset.sum_congr` identifies the two character sums pointwise, and Attempt30 supplies the already saved finite-sum/raw-sum theorem. A repository-wide targeted search of Lean sources found no existing declaration with this displayed/finiteRhs crosswalk. This exact type is a proposed adapter contract, not a checked Lean declaration; no compile was run.


### 2026-12-03 correction — row binding is needed only modulo two

Use Follow-up 501's `arithmeticFrob_modTwo_orbit_rows_imply_resolved_count_odd` as the minimal consumer interface instead of Follow-up 478's exact-product version. Required per-row arithmetic is only `rowWeight·rowRoots ≡ Fintype.card(D7⁻¹(u))·cubicRootCount(u) [MOD 2]`; exact natural values are unnecessary for the parity conclusion. Follow-up 495 reduces the left row contribution for odd orbit lengths to weight parity times the formal reducibility bit, with the allowed lengths 1,3,9 all odd.

This does not remove the need to decode representatives into F9, establish orbit lengths and Frobenius positions, prove disjoint exhaustive coverage of the nonzero D7-fiber support, or bind the odd subtotal. The saved v3 JSON contains exact weights/root counts and `parity_contribution`, but a verified parity projection into the Lean theorem has not been built. The 124,027-row certificate remains the current evidence input; storage/runtime compression is unmeasured. No Lean, computation, or tests were run.


### 2026-12-03 — distinguish the saved arithmetic subtotal from its still-open Lean adapter

The existing v3-independent certificate records `subtotal_parity=1` across 124,027 rows, and its saved independent verifier result records `ARITHMETIC_PARITY_PASS`; these files are hash-bound in the graph. Thus the arithmetic bit is not waiting on another calculation. The remaining proof obligation is to bind this saved row family to Follow-up 501's *mod-two* theorem premises: decode each representative and Frobenius orbit, prove exhaustive/disjoint support coverage and exact length/position, bind only weight/root-count parity to the F9 contribution, and derive the odd subtotal from the saved per-row contribution bits. The verifier's historical output remains evidence, not a Lean theorem; no verifier or Lean run was repeated. Geometric same-model/Frobenius bridge remains conditional/open.



### 2026-12-03 — separate Attempt2 receipt construction from FU501's identity-bearing row adapter

**Source-level exact consumer.** `picardN9Receipt_of_exact_row_projection` accepts an exact list equality for `List Row` and two caller-supplied evidence references. The resulting `thR4S2_N9ParityReceipt` asserts only an arithmetic Boolean parity and explicitly sets `globalSurfaceClaim = false`. The Layer1 61-part list and Layer2 caller are design artifacts, not compiled integration evidence.

**Lossy projection.** `N9AllRowsNamespacedAggregate.lean` defines `Triple := Nat × Nat × Nat` and projects `SourceRow` to `(orbit_length, preimage_weight, rational_root_count.getD 0)`. `SourceRow` also contains `u`, `preimage_witness`, `singular`, and `parity_contribution`; these do not survive the triple. Exact equality of triples to `allRows` can establish the recorded arithmetic subtotal route but cannot establish which F9 element a row represents.

**FU501's minimum missing data/claims.** In addition to row length and contribution parity, its theorem requires a representative map into F9, a bijective orbit-position encoding of the supported D7-fiber set, pointwise position under the Frobenius step, invariance of the summand, per-row modulo-two binding, and an odd subtotal. The current triple equality supplies none of the representative/encoding/position/coverage proofs. The minimal next obligation is an identity-preserving adapter from parsed raw rows to FU501's exact types, including canonical representative decoding and proof of pairwise-disjoint exhaustive orbit coverage; then bind weight/root parity and saved subtotal. Keep certificate provenance separate from Lean proof and geometric same-model trace binding. No Lean/test/computation occurred; Hodge-S2 remains OPEN (0/7).


### 2026-12-03 refinement — FU501 is an adapter and coverage problem, not a missing encoding library

**Reusable source-level results.** FU461 defines the bounded nine-coefficient map to F9. FU467 proves its injectivity and Frobenius-iteration correspondence, fixed-point correspondence, and checker-period/minimal-period equality. FU463/FU474/FU478 establish D7/Frobenius compatibility, D7-fiber and cubic-root-count invariance, and the abstract orbit-row sum theorem. FU495 reduces an odd-length weighted root contribution modulo 2. FU501 consumes that reduced interface. These saved declarations narrow the work; they do not establish a binding to the frozen parser rows and were not rebuilt in this review.

**Smallest remaining upstream contract.** For the actual parsed `SourceRow` family, supply a row index `R`; decode each nine-element list `u` to a canonical `Fin 9 → Nat` vector with all entries `<5`; map it into the same `F9 := GaloisField 5 9`; bind `orbit_length` to the saved period; bind `preimage_witness` and `preimage_weight` to the exact D7 fiber of that decoded representative; bind present `rational_root_count` to FU473/FU486 `cubicRootCount` and preserve the meaning of absent (`null`) counts; and bind `parity_contribution` to the resulting row product modulo two. Then prove the FU501 equivalence from orbit positions to all nonzero D7-fiber support, its position equation, and subtotal parity 1. FU461/463/467 discharge much of decoding and position transport once these exact definitions are aligned; they do not prove this certificate-specific binding, representative uniqueness, or exhaustive coverage.

**Candidate coverage argument, conditional only.** D7 witnesses, exact fiber weights, pairwise disjoint orbit elements, and total weighted mass `q` may imply exhaustive support coverage if the corresponding finite-cardinality identities are proved. The stored verifier's checks are computational evidence only. Do not record this candidate as a theorem until its exact premises and proof are supplied.

The Attempt2 `Nat × Nat × Nat` projection still proves no identity-bearing FU501 premise; retain its Picard arithmetic receipt separately. The same-model geometry-to-trace bridge remains OPEN. No Lean, test, verifier, or computation ran; Hodge-S2 stays OPEN (0/7).


### 2026-12-03 contraction — replace separate exhaustiveness and exact root counts

For FU501, the supported-orbit equivalence can be derived from a weighted-mass lemma rather than supplied as a separate exhaustiveness assertion. Exact assumptions: (1) `D7:F9→F9` is Frobenius-equivariant and the source Frobenius is bijective, giving Frobenius-invariant fiber cardinality; (2) decoded row representatives have actual D7-preimage witnesses, hence positive fiber weights; (3) the position map `(i,j)↦Frob^j(u_i)` is injective, using exact row periods and pairwise disjoint canonical row orbits; (4) exact row weights/lengths yield `Σ_i length(i)·weight(i)=|F9|`; and (5) the generic finite fiber identity `Σ_u |D7⁻¹(u)|=|F9|` is instantiated. Then the image-position subset has total fiber mass `|F9|`, equal to the entire positive support mass, so no positive-weight support element is omitted. This proves surjectivity; injectivity was assumption (3). The resulting equivalence is the one FU501 consumes. The saved verifier reports the mass/disjointness checks, but the exact parsed-row-to-Lean binding is still OPEN.

**Smaller row parity contract.** Do not bind exact cubic root counts if the target is only `hRowBindingModTwo`. For each row, exact weight `w` remains required for (4). Let `r := rational_root_count.getD 0`. If `w` is even, `w*r` and `w*cubicRootCount(u)` are both even; no root-count premise is needed. If `w` is odd and the option is present, only equality of the two root-count parities is needed. If the option is absent, prove `w` even before using the zero default. Then bind the saved `parity_contribution` to `w*r mod 2` and prove the subtotal bit. This supersedes exact root-count binding as a minimum FU501 obligation; it does not eliminate representative, exact weight/mass, odd-weight root parity, or subtotal binding. No runtime verification was performed.


### 2026-12-03 scope correction — first five rows are not open

Do not describe every FU501 row binding as wholly absent. The first five period-one certificate rows already have saved hash-bound/Lean evidence: row values and D7 weights `[1,7,4,4,7]`, root-count fields `[3,2,null,null,1]` matched to the pinned records, contribution parity `[1,0,0,0,1]`, and prefix subtotal `0 mod 2` (Follow-ups 506/512/527). The saved compiler reports are historical and were not rerun in this review. The root-count integers themselves are externally hash-bound, not independently recomputed by FU506 Lean; parity for the even-weight rows is independent of their root counts.

Remaining global obligations: bind the other 124,022 rows and their `Option`/stored-bit semantics; prove exact row periods and disjointness for the full orbit-position map; bind the exact full-row weighted mass to `|F9|`; prove the global stored parity subtotal is 1; and connect that map to the full positive D7-fiber support. The prefix even subtotal supplies none of these global closures. Keep the mass-derived surjectivity lemma PAPER-DERIVED/CONDITIONAL and the full N9 adapter OPEN.


### 2026-12-03 correction — only odd length-times-weight rows need root parity

The preceding minimum-root-parity description is too strong/inexact because it omits `orbit_length`. The verifier's saved contribution is `(L*w*r) mod 2`, while FU501's target row sum is `Σ_i L_i*(w_i*r_i)`. Replace an exact row-root-count binding by the weighted congruence `L_i*w_i*r_i ≡ L_i*w_i*cubicRootCount(u_i) [MOD 2]`. It is automatic when `L_i*w_i` is even; only when both `L_i` and exact D7 weight `w_i` are odd is root-count parity required. Still bind the saved bit to `L_i*w_i*r_i mod 2` and bind the complete subtotal. Under the current certificate convention, null root count accompanies even weight; after weight binding the `getD 0` product vanishes.

This weakens the previously recorded candidate interface, but remains unproved for the full saved rows. Exact length and weight bindings, full mass equality, orbit partition/injectivity, and the global odd subtotal remain open. The previous odd-weight-only statement is superseded by this correction.


### 2026-12-03 reduction — use the existing reducibility bit for odd-weight rows

FU495 plus FU486 already give the local N9 row-parity bridge: for each allowed odd orbit length `L∈{1,3,9}`, `L*w*cubicRootCount(u) mod 2` equals `(w mod 2)*n9ReducibilityBit(u)`, and the latter uses only a 0/1 bit. Therefore bind only root-count parity to the reducibility bit for odd-weight rows; do not bind exact cubic root counts. For even weights the certificate uses `null`, and the contribution vanishes on both sides after exact D7 weight binding. Since all N9 lengths are odd, the general even-`L*w` shortcut from the previous erratum does not apply to any N9 row; retain it only as a generic interface observation, not an N9-specific savings claim.

The full-certificate gap is now precisely the source adapter: row representative/value encoding, exact length and D7 weight, odd-weight root parity/reducibility bit, saved contribution bits, and the total odd subtotal. The FU501 encode/support equivalence, position injectivity, and exact weighted-mass binding remain independently open. The FU495/FU486-to-FU501 composition is derived from saved theorem statements only; no new kernel check was run.


### 2026-12-03 GCD route status — identify the missing interface precisely

The GCD route is mathematically connected to the local reducibility-bit row route: `deg gcd(f_u,X^q−X)` counts distinct `F_q` roots, FU486 reduces that count mod two to the N9 reducibility bit, and FU495 weights the bit by the exact D7-weight parity for the odd N9 orbit lengths. The verifier source path uses this GCD degree for its odd-weight rows.

Not yet proven/accepted: (1) a Lean theorem identifying the exact polynomial GCD degree in canonical `F9` with FU473's `cubicRootCount`; (2) equality of the row polynomial built from JSON coefficients with that canonical `f_u`; (3) agreement of saved/implemented coefficient-list Euclid with Lean's polynomial GCD; (4) record binding for exact D7 weight and stored contribution bit. Without these, the route is only an ordinary identity/source audit, not an independent check or a closed adapter. Do not count GCD/multiplication-kernel/resultant as separate evidence until same-input equivalences and actual values are established.


### 2026-12-03 recursive reduction — the CM branch bypasses the Picard/Frobenius package

Correction to the preceding phrase “reduced common upstream gate”: the full
same-object Picard package is required only for the **totally-real** branch.
For the exact selected projective K3 `S₀`, if its full field
`E=End_Hdg(T(S₀))` is CM, Ramón-Marí Theorem 3.3 gives the Hodge conjecture
for every self-power, including `S₀×S₀`. This direct existential route does
not require `ρ(S₀)=4`, the characteristic-5 specialization/Frobenius bound,
the VGS `a=1` model binding, N9 parity, or explicit coordinates for the
algebraic cycles. It does require proving the CM premise for this exact `S₀`;
Zarhin's dichotomy alone does not select that branch.

The remaining proof plan is therefore an OR, not one shared prerequisite
chain: (CM for the exact `S₀`) ⇒ Ramón-Marí ⇒ target; OR (totally real) plus
the VGS cubic action, `ρ(S₀)=4`, rank-18 transcendental space, and the same-
object good-reduction Picard bound ⇒ `E=K` ⇒ the graph-generator/cycle-span
route. The latter branch still needs the typed same-object model, divisor,
Frobenius/Tate, and Hodge-target interfaces recorded above. This narrows the
first research decision to whether the fixed `S₀` end field can be shown CM
without the arithmetic package, or whether the totally-real path's binding
chain is needed. It does not determine either branch and closes no theorem.

The dependency graph now records a separate open CM premise and a direct
conditional hyperedge to `N-S2-TARGET`; the old `N-CYCLE-CLASS` CM audit node
is retained as historical classification. No Lean, test, build, or computation
was run. Hodge-S2 remains OPEN (0/7).


### 2026-12-03 conditional narrowing — possible CM end-field degrees

If the exact selected `S₀` has `ρ(S₀)=4`, its transcendental space has
`dim_Q T=18`. If the same-object VGS action supplies
`K=Q(ζ₇+ζ₇⁻¹) ⊂ E=End_Hdg(T)` and the CM branch holds, then
`[E:Q] | 18`; because `K` is totally real, it lies in the maximal totally
real subfield `E⁺`. A CM degree is even and divisible by 3, so only
`[E:Q]=6` or `18` remains. In degree 6, `E⁺=K`; in degree 18,
`[E⁺:K]=3`. This is a conditional field-degree restriction, not evidence
that either case occurs and not a prerequisite for the direct Ramón-Marí
application. The three required antecedents remain open for this use.

The dependency graph records this as an optional conditional narrowing only.
No field, degree, Picard rank, or CM status was computed or promoted; no Lean,
test, or computation was run. Hodge-S2 remains OPEN (0/7).


### 2026-12-03 proof-plan reduction — no need to identify the actual end-field branch

The prior wording that framed “prove `E` is CM, or pursue the real-field
chain” as a branch-selection decision is too strong. For the target theorem,
there is no need to establish which alternative actually holds if the two
conditional implications are both proved for the same `E=End_Hdg(T(S₀))`:
`E` CM implies the target by Ramón-Marí, while `E` totally real implies the
target through the fixed-object VGS/cycle-span route once its Picard and
specialization premises are established. Zarhin's dichotomy then yields the
target by cases. Thus “actual CM status” is not itself a universal proof
obligation; it is an optional shortcut if the CM premise can independently
be proved.

This logical factoring does not remove the real-branch evidence obligations:
the selected-object rank/divisor package, the same-object characteristic-5
Picard/Frobenius bound and VGS action, and the typed cycle-class/Künneth span
remain open on that branch. Nor does it prove the CM implication beyond the
identified primary theorem. The graph's direct CM edge and separate real
correspondence-span edge should be read as alternative routes, not as a demand
to classify `E` before using either. No field was classified; no Lean, test,
build, or computation was run. Hodge-S2 remains OPEN (0/7).



### 2026-12-03 — image-block plus projected cubic coordinates: weaker exact ABI

Let `L = (ℚ × (A ⊗[ℚ] A)) × ℚ`, let `E` be a cubic extension of `ℚ` with basis `1, θ, θ²`, and let `cl : Cycle →ₗ[ℚ] L × E`. The exact linear-algebra criterion is

`Function.Surjective cl ↔ (∀ l : L, (l,0) ∈ Set.range cl) ∧ Function.Surjective (fun c => (cl c).2)`.

For the forward implication, project a preimage. For the reverse implication, given `(l,e)`, choose `c` whose projected coordinate is `e`; then choose `u` with `cl u = (l - (cl c).1, 0)`. Linearity gives `cl (c+u)=(l,e)`. In the cubic case, projected preimages of `1`, `θ`, and `θ²` establish the second conjunct. Therefore the minimal fixed-object coordinate producer is 18 algebraic basis lifts plus three projected EndField coordinate identities. The three projected-witness cycles can have arbitrary algebraic coordinates; the 18 lifts correct those coordinates. This is strictly weaker than requiring three full images `(0,1)`, `(0,θ)`, `(0,θ²)`.

This proof is ordinary linear algebra and has not been formalized in Lean. Source readback confirms the saved Attempt19 `KunnethProductCycleBasis.lean` (SHA-256 `[原本のハッシュは省略]`) calls Attempt12 `CubicRMFiniteAlgebraicBasis.lean` (SHA-256 `[原本のハッシュは省略]`), which calls Attempt9 `CubicRMFullCycleClassSurjectivity.lean` (SHA-256 `[原本のハッシュは省略]`). Those historical Lean sources keep `hsecond : ∀ c, ...` and global `h_compose : ∀ c d, ...`; they do not prove this weaker projected-image criterion. The saved Lean PASS therefore remains evidence for its own stronger conditional theorem only. The geometric work is unchanged: the projection must be the actual same-object cycle-class/Künneth projection for fixed `S₀×S₀`; the algebraic lifts, real-field identification, and Hodge-target isomorphism are OPEN. For `θ²`, either bind the projected coordinate of one composition `g∘g` using only that pair's action law, or supply a direct third projected witness. No universal `hsecond`, all-pairs `h_compose`, pure first-coordinate witnesses for the three cycles, or algebraic projector is needed for this span implication. Hodge-S2 remains OPEN (0/7); no test, Lean run, or computation was performed.


### 2026-12-03 — one transported VGS generator supplies the projected cubic basis

The previous minimum listed three projected values `1, θ, θ²`. Recursively, those are not three independent geometric class computations. Let `γ=Γ₁+Γ₋₁` be the VGS cycle transported to the selected `S₀`. Once its actual fixed-object End_Hdg coordinate is `θ`, the diagonal `Δ` gives `1`; correspondence-composition compatibility for the single pair `(γ,γ)` gives the coordinate of `γ∘γ` as `θ²`. Thus the producer needs one nontrivial generator-action identity plus the fixed-object identity/composition compatibility, rather than three independently constructed transcendental cycles, a global action identity, or an all-pairs composition law. The three cycles may have nonzero algebraic Künneth coordinates, which the 18 algebraic lifts correct.

The source basis is van Geemen–Schütt, *On families of K3 surfaces with real multiplication*, Forum Math. Sigma 13 (2025), §4.8: the degree-two Künneth component of `Γ_k` acts as `(σ⁻ᵏ)*`, and `Γ₁+Γ₋₁` induces `ζ₇+ζ₇⁻¹` on the transcendental part. The local audit records conditional transport of the `n=7,a=1` member to the selected `S₀` via the cyclic-input K3 premise and uniqueness of relatively minimal models. This source result does not establish `End_Hdg(T(S₀))=ℚ(θ)` for the selected member; the real-field degree fork remains a separate dependency.

The exact remaining same-object interface is recorded in the graph nodes `N-S0-GENERATOR-CORRESPONDENCE-ACTION-COMPATIBILITY` and `N-S0-PROJECTED-CUBIC-CYCLE-COORDINATES`. Still OPEN: identify the actual cycle-class/Künneth projection with correspondence action, prove its identity and one-pair composition compatibility on `S₀`, instantiate the 18 algebraic lifts, prove the real-field equality or use the CM branch, and identify the full Hodge target. The saved Attempt19 universal `hsecond`/all-pairs `h_compose` ABI is a stronger reuse route, not the minimum proof obligation. This recursive reduction is ordinary conditional mathematics; no Lean, test, or computation was run. Hodge-S2 remains OPEN (0/7).



### 2026-12-03 erratum — end-field case composition remains conditional

The preceding branch-factoring note must not be read as closing the case proof.
The graph's real-field implication now depends on the weakened projected-span
interface `N-THREE-TRANSCENDENTAL-COORDINATE-SPAN`, together with the exact
fixed-`S₀` Hodge/Künneth target identification and real-end-field degree fork.
It does not rely on the older saved Lean ABI requiring universal `hsecond` and
all-pairs `h_compose`. Its transitive premises still include the selected-model
Picard/algebraic-lift evidence and the construction of the projected cubic
coordinates from the proposed correspondences; these are OPEN, not established
by the graph edge.

The CM implication bypasses those real-only obligations only if CM is proved
for the exact `S₀` end field and Ramón-Marí's hypotheses are bound to that same
object. The Zarhin dichotomy plus both conditional implications gives a valid
case-composition strategy without selecting the realized branch, but the
current graph has not proved both branch implications or their transitive
premises. This is a proof-plan reduction, not a theorem closure. Current graph
readback is 321 nodes / 232 hyperedges with references resolving. No Lean, tests,
build, or computation was run. Hodge-S2 remains OPEN (0/7).



### 2026-12-03 recursive reduction — make the D-star route explicitly real-branch only

A dependency audit found that the former D-star edge consumed the conditional
three-operator independence result and 18 algebraic lifts but omitted the
same-object real-end-field degree fork. Independence of `I,A₁,A₂` alone does
not show that they span `End_Hdg(T(S₀))`; in this application, the extra fact
`E=ℚ(θ)` of degree three is what makes the three independent operators a
basis of the transcendental block. The graph now binds that degree-fork premise
and the exact fixed-`S₀` Hodge/Künneth target identification into
`H-S0-DSTAR-SUPPORT-OPEN`, and marks `D_*` as a real-branch-only candidate.
The CM branch remains a separate direct route and is not required to satisfy
`E=ℚ(θ)`. Proper-model closure/dimension and restriction support for the 21
generators remain open; this edit makes dependencies explicit, not proved.

The node `N-S0-ENDOMORPHISM-INDEPENDENCE-THETA-BASIS` still records only the
valid conditional linear-independence lemma. Its label must not be read as a
standalone basis theorem. No Lean, tests, build, or computation was run.
Hodge-S2 remains OPEN (0/7).



### 2026-12-03 recursive connection — expose independence plus field-degree as a basis edge

Refine the preceding graph packaging: add the conditional intermediate node
`N-S0-REAL-THETA-ENDOMORPHISM-BASIS` and hyperedge
`H-S0-REAL-THETA-INDEPENDENCE-PLUS-FIELD-FORK-TO-BASIS`. Its inputs are the
existing same-object three-operator independence result and the totally-real
degree fork. Given Hodge-endomorphism membership, the first supplies three
independent elements; the second supplies
`End_Hdg(T(S₀)) = ℚ(θ)` of dimension three. Together these imply a basis without
proving `A₂=A₁²−2I` for this linear-algebra step. The D-star candidate now
depends on this explicit basis node, plus the 18 algebraic lifts and the
fixed-object Hodge/Künneth identification.

This is an explicit router composition of existing conditional results, not a
new independent proof or a status promotion. It does not discharge the
same-`S₀` action/eigenvalue and field-fork producers, the 18 cycle lifts, the
target identification, or D-star's closure/dimension/restriction obligations.
It applies only in the totally-real branch; the CM/Ramón-Marí route remains an
alternative. Graph readback: 322 nodes / 233 hyperedges, unique IDs and valid
JSON. No Lean, tests, build, arithmetic run, or GitHub write occurred.
Hodge-S2 remains OPEN (0/7).



### 2026-12-03 erratum — state the N9 parity statistic with orbit length

Tighten `N-ARITHMETIC-PARITY` to match the saved verifier contract exactly:
`A₉ = Σ_{O∈im(D₇)/Frob} |O|·w(u_O)·r(u_O) ≡ 1 (mod 2)`, where `w` is the
D₇ fiber weight and `r` is the distinct-root count of the associated cubic.
The row verifier stores `(|O|·w·r) mod 2`. Since the allowed N9 orbit lengths
are `1,3,9`, all odd, this is parity-equivalent to XORing `w(u_O)r(u_O)` over
orbit representatives. It is not the parity of the count of odd-weight
orbits; `w` parity and the full `w·r` contribution remain distinct. In
particular, even weight forces a zero contribution regardless of root parity.

The dependency graph node now spells out this exact statistic and its
arithmetic-only evidence boundary. No arithmetic value was recomputed and no
row certificate was replayed. This correction does not change the displayed
model bridge, selected-`S₀` binding, or any Hodge status. Graph remains 322
nodes / 233 hyperedges; Hodge-S2 remains OPEN (0/7).




### 2026-12-03 recursive connection — bind the odd ninth trace to FU534's polynomial

A typed gap remained between the odd ninth trace of the displayed K3 quotient
and the integral degree-18 polynomial consumed by FU534. The quotient trace
route supplies an odd value conditionally for the exact displayed-model
`H²/W` carrier. Separately, FU534's polynomial premise names one integral
residual polynomial with its own Newton, reciprocal, scaling, and normalized
root-equation conditions. The graph had allowed the displayed-model parity
and the FU534 polynomial contract to sit together at downstream consumers
without an explicit identity between their operators/power sums.

The graph now exposes two nodes and their exact interface: `N-FU534-SAME-OPERATOR-POLYNOMIAL-BINDING` is OPEN and requires identifying FU534's same
integral `P` with the characteristic polynomial of geometric Frobenius on
the same selected quotient `V/W`, including coefficient-field, variable,
sign, and Frobenius conventions. `N-FU534-S9-ODD-SAME-POLYNOMIAL` is a
conditional ordinary trace/Newton consequence of that binding and the
existing `N-N9-QUOTIENT-TRACE-ODD` node. The FU534 coefficient/root-exclusion
consumers now require this typed same-`P` bit instead of taking surface parity
and `N-TRACE-18` as an implicit direct polynomial input. The exact-values and
minimal-trace assembly edges were updated to carry the same interface.

This is dependency-graph refinement, not a newly proved geometric identity,
integer-polynomial binding, N9 computation, or Lean result. The quotient trace
still inherits the historical weighted arithmetic parity and its displayed-
model bridge; the selected `S₀` producer, model/divisor/Frobenius bindings,
integral normalization, and FU534 premises remain OPEN. The branch is only a
conditional Picard upper-bound route and does not close the Hodge/cycle-class
endpoint. Graph readback: 324 nodes / 235 hyperedges with unique identifiers
and all references resolving. No Lean, test, build, or arithmetic computation
was run. Hodge-S2 remains OPEN (0/7).




### 2026-12-03 recursive reduction — isolate the smallest row-free N9 parity witness

The existing cross-route graph already contains the ingredients for a genuinely
independent N9 parity producer: the exact same-object identity
`N-N9-H2-QUOTIENT-J2-TRACE-EQUALITY` and the open target
`N9-J2-FROBENIUS-TRACE-ODD`, which is defined without the saved A₉ parity or
124,027-row certificate. The all-degree sequence is not needed for this
single target bit; its n=9 instance suffices.

Added `H-N9-INDEPENDENT-J2-TO-QUOTIENT-TRACE-ODD` as an alternative producer
for `N-N9-QUOTIENT-TRACE-ODD`. Its input list contains only the same-curve
quotient/J[2] trace identity and the independent ninth-trace witness; it does
not contain `N-ARITHMETIC-PARITY`. The quotient odd-trace node now records both
this row-free route and the existing A₉/surface-count route as alternatives.
Together with the preceding `N-FU534-S9-ODD-SAME-POLYNOMIAL` interface, the
row-free route would supply FU534's odd s₉ without the 124,027-row certificate,
but only after proving both the independent J[2] bit and the separate
integral-polynomial/quotient-operator binding.

This is an AND/OR dependency-graph reduction, not an evaluated trace or a
completed alternative proof. `N9-J2-FROBENIUS-TRACE-ODD`, the exact curve/K3/divisor
bindings, the same-polynomial binding, and all FU534 polynomial premises
remain OPEN. No Lean, tests, or arithmetic computation was run. Graph readback:
324 nodes / 236 hyperedges with unique IDs and all references resolving.
Hodge-S2 remains OPEN (0/7).




### 2026-12-03 recursive reduction — reduce the N9 resultant before computing its gcd

The singular-factor quotient identity already reduces the N9 bit to
`deg gcd(R₀(T), T^q−T) mod 2`, where `R₀(T)=P₀(D₇(T))`,
`P₀(U)=Res_X(f_U(X),X^q−X)/(U−1)^2`, and `q=5^9=1,953,125`. Its raw
T-degree is `7(q−3)=13,671,854`, so treating the raw polynomial as a dense
coefficient vector is not an attractive target.

A further exact reduction is immediate from Euclidean division: if
`r(T)=R₀(T) mod (T^q−T)`, then `gcd(R₀,T^q−T)=gcd(r,T^q−T)` and
`deg r<q`. Thus any eventual gcd-degree certificate needs at most 1,953,125
coefficients in `F₅`, rather than the 13,671,855 raw-degree slots. A simple
fixed-width three-bit encoding of a *full dense remainder* has the upper bound
`ceil(3q/8)= 732,422 bytes`. Against the stored row JSON size of
20,713,010 bytes, that idealized encoding bound is about 28.28 times smaller;
it is not an actual file, and neither construction cost nor verification cost
is measured. It also falls short of the 100x generated-data target as stated.

The graph adds `N9-SINGULAR-RESULTANT-REDUCED-REMAINDER-ABI` and its exact
Euclidean-reduction edge. The remaining work is to produce an independently
checkable representation of `r`, establish the gcd degree/parity from it, and
measure source-bound size and verification work. Until then this is an exact
identity plus a dense-storage bound, not a row-table replacement or an
independent N9 value. The existing local-elliptic and NTT routes remain
conditional restatements of common point-count parity unless an independent
same-curve input is supplied; they do not close the open J[2] trace witness.
No Lean, tests, or arithmetic computation was run. Graph readback: 325 nodes / 237 hyperedges, with all references resolving.
Hodge-S2 remains OPEN (0/7).




### 2026-12-03 recursive connection — specify the exact row-free value certificate

The prior Euclidean-remainder node was still only an identity/representation
ABI. Its exact value obligation is now isolated as
`N9-REDUCED-RESULTANT-GCD-DEGREE-ODD`: prove
`deg gcd(r,T^q−T) ≡ 1 (mod 2)` for
`r = rem(P₀(D₇(T)),T^q−T)`, where
`P₀(U)=Res_X(f_U(X),X^q−X)/(U−1)^2` and `q=5^9`. The node requires a
source-bound construction of the exact project-normalized polynomial and an
independently checkable gcd-degree/parity certificate; neither `r` nor its gcd
value exists in the current evidence.

An alternative graph edge now transfers that value through the existing
same-curve identity `Z₉ mod 2 = tr(Frob⁹|J(C)[2])`. It contains no historical
row-parity input. If completed independently and bound to the exact incidence
curve/Frobenius, it would create an independent J[2] witness; the separate
FU534 same-polynomial binding would still be required downstream. This is a
conditional route, not a result.

The dense fixed-width estimate from the preceding section is only a storage
upper bound, not the certificate format. A useful next implementation
design must compare at least: (a) materialized remainder plus gcd certificate,
(b) a verified subresultant/Euclidean transcript, and (c) a compressed
straight-line/circuit representation of the product/resultant. It must
measure verification cost and serialized bytes before claiming improvement
over the 20,713,010-byte row JSON; the ideal dense bound is about 28.28x,
not the 100x target. No computation, Lean, or tests were run. The graph now
has {len(d['nodes'])} nodes / {len(d['hyperedges'])} edges with all references
resolving. Hodge-S2 remains OPEN (0/7).




### 2026-12-03 recursive refinement — a minimal exact gcd certificate contract

For `S=T^q−T` and a correctly constructed `r=R₀ mod S`, a sufficient
checkable certificate for the target parity is: a monic `G` and polynomials
`A,B∈F₅[T]` satisfying `G|r`, `G|S`, `A·r+B·S=G`, and `deg G` odd. Since
`gcd(r,S)` divides every linear combination and `G` divides both inputs,
these conditions force `G=gcd(r,S)` (the monic normalization removes the
unit ambiguity). Extended Euclid gives coefficient degrees below `q` when
`r≠0`. The degenerate case `r=0` is explicit: `gcd(0,S)=S`, and
`deg S=q=1,953,125` is odd.

This yields a concrete certificate interface: first verify the source-bound
remainder construction (explicit coefficient vector or a deterministic
straight-line representation evaluated in `F₅[T]/(S)`), then verify the three
polynomial identities/divisibilities and odd degree. Dense `G,A,B` occupy at
most `3q+1=5,859,376` coefficient slots, or at most 2,197,266 bytes
at fixed-width three-bit encoding. If `r` is also stored densely, the simple
upper bound is `4q+1=7,812,501` slots / 2,929,688 bytes. These
bounds exclude metadata and do not account for the cost of generating or
checking `r`; an SLP may lower storage while increasing verification work.
Compared with the 20,713,010-byte row JSON, the dense all-polynomial bound is
only about 7.07x smaller. No representation or certificate
has been created, and no value is asserted.

The graph’s open value node now carries this exact acceptance contract. The
next real reduction is to find a representation of `r` whose construction and
verification are cheaper than the row certificate, then evaluate the Bezout
certificate once in a fresh authorized computation. No Lean, tests, or
arithmetic computation was run; graph references still resolve. Hodge-S2
remains OPEN (0/7).




### 2026-12-03 recursive compression audit — group resultant factors by Frobenius orbit

The split product for `P₀(U)` has factors `aₓ+bₓU`, where
`aₓ=x³+x+1`, `bₓ=x+2`, and the exceptional `x=−2,−1,2` factors are handled
separately (`1` and the removed `(U−1)²`). Since both coefficient maps are
defined over `F₅`, multiplying the conjugate linear factors over a Frobenius
orbit gives a norm polynomial in `F₅[U]`. This groups the remaining
`q−3=1,953,122` linear factors into exactly 217,042 orbit norms: 2 of degree
1, 40 of degree 3, and 217,000 of degree 9. The total degree remains `q−3`.

This is a structurally cleaner circuit description for the resultant input,
but it is not a useful size win by itself: its factor count exceeds the
124,027 historical row count, and no serialized size or verification cost was
measured. It also does not yet give `r=P₀(D₇(T)) mod (T^q−T)` or the gcd Bezout
certificate. The graph now records it as an ordinary factorization node with
representation/cost OPEN. No polynomial, gcd, or finite-field trace was
computed; no Lean/tests were run. The updated graph readback is 327 nodes / 240 hyperedges; node IDs are unique,
and every node and hyperedge reference resolves. Hodge-S2 remains OPEN
(0/7).



### 2026-12-03 resultant parity identity — support count versus root multiplicity

The gcd degree is a support count because `T^q−T` is squarefree; it does not
count the multiplicity of a zero of the resultant. The parity bridge remains
valid for this cubic. If `x` were a repeated root of `f_u`, then `x != −2` and
eliminating `u` from `f_u(x)=0` and `∂f_u/∂x=0` gives
`(x+1)(2x²−x+1)=0`. The quadratic has discriminant `3`, nonsquare in `F₅`,
so its roots lie in `F₂₅`, which is not a subfield of `F_(5^9)`; `x=−1`
forces `u=1`. Thus for every `u != 1`, `f_u` is separable and has 0, 1, or 3
`F_q`-roots, so root existence equals `r(u) mod 2`. At `u=1`,
`f_1=(x+1)²(x+3)`, giving exactly two distinct roots; the factor
`(U−1)²` is removed and `P₀(1) != 0`, matching the even root count. Thus
`deg gcd(P₀(D₇(T)),T^q−T) mod 2 = Σ_u w(u)r(u) mod 2`. This is specifically
the weighted `w·r` parity, not the parity of the number of odd-weight orbits.
No resultant or gcd value was computed.

The orbit-norm factorization entry above is only a representation identity:
217,042 norms for total degree 1,953,122, so it does not reduce the row count
or close the open gcd-value obligation. Graph readback is 327 nodes / 240
hyperedges with all references resolving. Hodge-S2 remains OPEN (0/7).



### 2026-12-03 recursive reduction check — resultant route is a value ABI, not a new lemma

The raw pullback resultant and the singular-corrected `P₀` resultant are two
presentations of the same weighted-root parity `Z₉`. The corrected version
removes the explicit `w₉(1)` subtraction by deleting the exact `(U−1)²`
factor. Reducing `R₀` modulo `T^q−T` is a valid Euclidean ABI simplification,
but it does not supply the odd gcd degree. Therefore this route does not
remove the mathematical `Z₉` value obligation; at most it can replace the
historical 124,027-row representation with a separately generated and
checkable polynomial certificate. Calling it row-independent is justified
only for a producer that constructs and verifies the exact remainder/gcd from
the source-bound polynomial formulas and does not use the row parity as an
input. No resultant, remainder, gcd, or certificate value was computed.

The graph now labels `N9-REDUCED-RESULTANT-GCD-DEGREE-ODD` as a candidate
value-certificate ABI, not a new independent mathematical premise. Graph
readback remains 327 nodes / 240 hyperedges with all references resolving.
The only local checks were JSON parsing, identifier/reference integrity, and
small integer orbit-count arithmetic; no tests, Lean, or finite-field
computation ran. Hodge-S2 remains OPEN (0/7).



### 2026-12-03 recursive reduction — direct θ² projection only

For the conditional cycle-class surjectivity route, the 18 algebraic basis
lifts already make the entire algebraic factor `L×{0}` available. Thus a
cycle whose End-Hodge projection is θ² need not have its algebraic Künneth
coordinates computed: combine it with the diagonal and VGS γ cycles to span
the cubic factor, then correct the resulting algebraic coordinate using the
18 lifts. This removes the `γ∘γ` construction and its pairwise composition
identity from this route, and weakens universal `hsecond` to the finite
projected-coordinate equalities for the selected action cycles.

The direct θ² branch is conditional. It still needs the transported cycle on
the selected `S₀×S₀`, the exact one-cycle equality between its cycle-class
End-Hodge projection and its induced action, the 18 algebraic lifts, the
real-branch dimension-three field identification, and the actual Hodge-target
adapter. The earlier statement that the full Künneth class and algebraic
correction are “remaining exact core” is superseded only for the minimum
projected-span proof; those remain open if a downstream consumer requests the
full class. The new graph edge `H-S0-DIRECT-THETA2-PROJECTED-SPAN` records this
as an alternative conditional branch. The source interface is not yet
formalized or compiled.



### 2026-12-03 recursive reduction — generic contraction already has saved Lean evidence

Attempt21 proves `tensorEndEquiv_tmul_apply`: under a nondegenerate bilinear
form `B`, a tensor `v⊗w` corresponds to the operator `x↦B(v,x)w`. Its saved
compile exit is 0 and the theorem's axiom profile has no `sorryAx`. Thus the
abstract action/projection formula required for the direct θ² route is already
available conditionally; the open item is its same-object identification with
the K3 cup pairing, selected `S₀×S₀` Künneth decomposition, cycle-class map,
and End-Hodge target. Keep that adapter open; do not count Attempt21 as its
proof.




### 2026-12-03 recursive reduction — retire individual-cycle algebraic correction from the minimum route

A graph cross-check found a stronger optional branch (`H-VGS-DIRECT-THETA2-WITNESS`) whose output asks for an individual transported θ² cycle with exact coordinates `(0, θ²)`. That target is unnecessarily strong for the surjectivity conclusion. The minimum edge `H-S0-DIRECT-THETA2-PROJECTED-SPAN` needs only the three End-Hodge projections `1, θ, θ²` and the 18 lifts of `L×{0}`. For any target `(l,e)`, choose a linear combination `c` of the three cycles whose projection is `e`; if `cl(c)=(l₀,e)`, add an algebraic lift of `(l−l₀,0)`. Hence the individual θ² cycle's algebraic coordinate is arbitrary and need not be calculated or corrected.

The graph preserves the exact-coordinate edge for consumers that genuinely need that stronger ABI, but now labels it optional and outside the minimum projected-span dependency path. This is a logical dependency reduction only; it does not reduce the number of generators (the 18 algebraic lifts plus three projected witnesses remain), and it supplies no new selected-`S₀` map, cycle, Lean result, or proof of the Hodge endpoint. The actual remaining θ² seam is the fixed-object equality between the transported correspondence action and its End-Hodge projection under the selected Künneth/cycle-class conventions. Hodge-S2 remains OPEN (0/7).

### 2026-12-04 recursive route ranking correction — use `γ∘γ` as the default third witness

For the projected-span endpoint, the current candidate dependency-minimum is `Δ`, the transported VGS `γ=Γ₁+Γ₋₁`, and the composition `γ∘γ`, whose End-Hodge coordinates are `1,θ,θ²`. Algebraic correspondence composition plus its standard action compatibility for the single pair `(γ,γ)` gives the third coordinate from the already-required action of `γ`; `{1,θ,θ²}` and `{1,θ,θ²−2}` span the same cubic field. This avoids the direct branch's separate VGS `θ²` quotient/resolution transport and its own projected-coordinate application, while retaining the shared same-`S₀` composition/action and Künneth/cycle-class bindings.

The graph's direct transported `Z₂` route is therefore a conditional fallback when that one composition/action compatibility cannot be instantiated in the chosen cycle formalism. This ranking is conditional and based on listed proof obligations, not measured implementation effort. No accepted same-object Lean coordinate term closes either route; the 18 algebraic lifts, real-field dimension-three premise, and fixed Hodge target remain OPEN. No Lean, test, build, or computation was run; Hodge-S2 remains OPEN (0/7).




### 2026-12-03 recursive reduction — finite projected coordinates replace the global action ABI

Exact comparison with Attempt19 shows that the minimum real-branch span proof does not need an `EndField` ring structure at its final linear-algebra step. It needs only `cl : C →ₗ[ℚ] L×E`, a basis of the 18-dimensional algebraic factor with cycle lifts, a basis of the three-dimensional projected factor, and three cycles whose projections equal that basis. Their algebraic coordinates are arbitrary. The proof is a block-triangular correction: form the desired projected coordinate, then use algebraic lifts to fix the first coordinate. The exact theorem contract, proof, source hashes, and limits are in `2026-12-03-minimal-finite-projection-span-interface.md`.

This lets a future Lean adapter omit Attempt19's global `act`, universal `hsecond`, `PowerBasis` operations at the span theorem, and all-pairs `h_compose`. It does not remove those facts where they are independently needed to establish the projected basis values; the real-field fork still proves `1, θ, θ²` are a basis, and the same-object correspondence/Künneth action equations still need geometric evidence. This theorem is not yet formalized or compiled; no test/build/run occurred. Hodge-S2 remains OPEN (0/7).




### 2026-12-03 coefficient-field correction — use the saved ℚ contraction theorem

The exact source inventory contains Attempt3 `hodge-pairing-tensor-end/attempt3/source/PairingTensorEndomorphism.lean` (SHA-256 `[原本のハッシュは省略]`), which states `V` as a finite-dimensional ℚ-vector space and proves the nondegenerate ℚ-bilinear contraction `V⊗[ℚ]V ≃ₗ[ℚ] End_ℚ(V)`, with `v⊗w` acting by `z ↦ B(v,z) • w`. Its saved Lean 4.35.0 compile record is exit 0; the saved axiom lines are `[propext, Classical.choice, Quot.sound]` and contain no `sorryAx`. This matches the coefficient field of the rational cycle-class and End-Hodge target directly.

This refines the previous emphasis on Attempt21: its source is over ℂ and remains a useful parallel finite-dimensional result with matrix/Hodge-piece lemmas, but a scalar-extension/descent bridge is not needed for the abstract ℚ tensor-to-endomorphism contraction because Attempt3 already supplies it. Neither source binds its `V`, `B`, tensor convention, or operator to the selected K3's rational H² cup pairing, the chosen Künneth cycle-class component, or the VGS graph-action convention. That same-object geometric adapter remains OPEN; only the abstract coefficient mismatch is removed. Saved output was inspected; no Lean command was run in this turn.




### 2026-12-03 — contract the factor-order ambiguity for the symmetric θ² witness

The direct VGS cover cycle `Γ₂+Γ₋₂+2Δ` is fixed by transpose (`ᵗΓ_k=Γ₋k`, `ᵗΔ=Δ`). The normalized quotient/resolution transfer pairs each graph map with its transpose, so the transferred `Z₂` is symmetric under the recorded correspondence convention. The rational cup-pairing contraction of a decomposable middle Künneth tensor changes to its adjoint when the two factors are reversed. Here symmetry and the self-adjoint polynomial action `θ²` make both choices give the same projected operator. This contracts an orientation branch for this one witness, provided the transpose identity is carried through the transfer formula.

The exact residual adapter must still include the cup pairing `H²(S₀,ℚ)⊗H²(S₀,ℚ)→ℚ(-2)`, the Künneth middle component and its `ℚ(2)` twist cancellation, the cycle-class/action formula on that same `S₀×S₀`, and projection to `T⊗T` / `End_Hdg(T)`. Attempt3 supplies only the underlying rational vector-space contraction, not those Hodge-structure facts. Detailed derivation and scope are in `2026-12-03-kunneth-tate-graph-convention-reduction.md`. No Lean/test/compute occurred; Hodge-S2 remains OPEN (0/7).




### 2026-12-03 recursive reduction — spell out the 21-dimensional Hodge target

Under the fixed-S₀ K3, `ρ=4`, and real-cubic `End_Hdg(T)=ℚ(θ)` premises, Künneth plus `H²=NS_ℚ⊕T` gives the codimension-two Hodge target `ℚ ⊕ (NS_ℚ⊗NS_ℚ) ⊕ ℚ ⊕ End_Hdg(T)`, dimension `1+16+1+3=21`. The mixed `NS⊗T` pieces have no rational Hodge classes by Lefschetz (1,1). The cup pairing has Tate type `ℚ(-2)`; its contraction identifies `T⊗T(2)` Hodge classes with Hodge endomorphisms, so the codimension-two `ℚ(2)` twist must be included in the adapter. Detailed conditional derivation and open same-object inputs are in `2026-12-03-fixed-s0-hodge-target-decomposition.md`.

This makes the consumer target behind the 18 algebraic lifts plus three projected witnesses explicit. It is still conditional and not Lean-verified: the named `S₀`, its four divisor basis, the real End_Hdg field, and the compatible cycle-class/Künneth maps are unbound. Hodge-S2 remains OPEN (0/7).




### 2026-12-03 recursive reduction — NTT alternative for the weighted N9 bit

The historical NTT output records an even `P_fin`. From the ordinary projective-fiber identity `P_fin ≡ 1+Z9 (mod 2)`, where `Z9=Σ_u w(u)r(u)`, it follows that `Z9=1`. Frobenius invariance and odd degree-nine orbit lengths identify this with `A9=Σ_O |O|w(u_O)r(u_O) mod 2`. This is a conditional alternate arithmetic producer that avoids consuming the 124,027-row orbit certificate. The weight `w` and the product contribution `w·r` remain distinct; the result is not a count of odd-weight orbits.

The remaining conditions are the historical source/output link and exact shared finite-field definitions. The raw process receipt and independent NTT implementation check were not inspected, so this is not a fresh or independent execution claim. It gives no geometric trace or fixed-`S₀` binding; the public Science N9/C++ artifact remains S26-scoped and is not substituted. No computation, Lean, or test was run.




### 2026-12-04 refinement — the finite-field character/root lemma is already formalized

A source readback found that Follow-up 374's saved theorem `resolved_count_parity_eq_total_root_count` proves the odd-field identity `C=q²+3q+1+S ≡ R (mod 2)` for the exact displayed cubic family, with `R=Σ_t distinctRootCount(t)`. Since the NTT source formula is `P_fin=q(q+1)+S`, the exact rewrite is `C=P_fin+2q+1`; hence even `P_fin` implies odd `R`. The finite-field root-parity proof itself is therefore not a new Lean obligation. The arithmetic core has saved exit-0/OLean/axiom-log evidence, re-hash-checked read-only this turn; it was not rebuilt.

For the orbit statistic `A9`, the remaining formal/source seam is the equality between the full preimage sum `R` and `Σ_O |O|w(u_O)r(u_O)`: first group parameters by the D7 image fibers, then bind a complete Frobenius-orbit family. This does not require enumerating the 124,027 saved rows as mathematical input, but a generic proof still needs a complete orbit partition or an equivalent total-preimage argument. The historical NTT scalar/source-output binding remains report-based. For the direct displayed-model trace route, do not route through `A9`; retain the separate exact-model count and K3 Lefschetz/Frobenius premises. No Lean or computation was run.




### 2026-12-04 correction — close the NTT/displayed-cubic source identity

The prior NTT open-obligation entry called “exact shared finite-field definitions” a remaining seam. A read-only comparison now confirms the archived NTT source and Follow-up 374 use the same `f_u(x)=x³+(u+1)x+(2u+1)` and the same D₇ polynomial modulo 5. This specific polynomial/source-definition seam is closed at static source level. The earlier graph phrase claiming a factorization `(x+2)(a+D₇(t))` was incorrect; the actual identity is `f_u(x)=a(x)+u(x+2)`, transformed using the quadratic-character multiplicativity in the convolution. Keep the distinct unresolved items: NTT implementation correctness, raw historical process receipt, and finite-field-to-selected-S² model/Frobenius binding. Do not call the saved output a fresh independent computation. No Lean/test/computation was run.




### 2026-12-04 reduction — reuse Follow-up 473 between preimage roots and pair parity

The NTT→all-preimage-root-sum entry no longer needs a new fiber-regrouping proof. Saved Follow-up 473 `sum_by_fiber_weight` and `certificate_pair_count_eq_d7_weighted_cubic_root_sum` establish `Σ_t r(D₇(t))=Σ_u w(u)r(u)` for the exact displayed `F_(5^9)` cubic; `certificate_pair_count_parity_iff_d7_weighted_root_sum_odd` identifies oddness with the canonical certificate-field pair count. The source/OLean/log manifest is hash-checked, saved exit is 0, and the printed axiom sets are standard with no `sorryAx`; no rebuild occurred. Compose this saved bridge with Follow-up 374 and the conditional NTT scalar link to bypass the 124,027-row adapter for the arithmetic pair-count parity input.

Keep two remaining obligations distinct: (1) trust/independently verify the historical NTT process and its implementation if that provenance is required; (2) bind the displayed finite-field result to the exact selected smooth-proper `S₀` and its geometric Frobenius / cycle-class consumer. If proving the stored certificate subtotal `A9` itself, its row-to-complete-orbit adapter remains open; this is not needed for the NTT→pair-count branch. No Lean/test/computation was run. Hodge-S2 remains OPEN (0/7).




### 2026-12-04 minimum-path update — use the pair-count theorem as an alternate producer

Follow-up 471's exact pair-count premise theorem and Follow-up 473's saved pair-parity equivalence extend the conditional NTT route to the saved resolved-count odd proposition without the Follow-up 478 certificate-row instantiation. G2.2-B then maps that same formula to the displayed model's point total; K3 Lefschetz gives full H² trace parity for that smooth proper model. The missing obligations are now geometric and provenance-specific: historical NTT output/implementation acceptance; G2.1-B/C smooth proper K3 and good-reduction premises; exact selected-S₀/model and special-fiber identification; and geometric-Frobenius same-carrier binding. The arithmetic statement alone does not close those. The 124,027-row adapter remains open only for a result specifically about the stored row subtotal/provenance, not for this NTT-to-pair-count parity route. No Lean/test/computation occurred. Hodge-S2 remains OPEN (0/7).




### 2026-12-04 status correction — historical NTT record no longer uninspected

The earlier entry saying the raw process/session record was not inspected is superseded as to local provenance: session JSONL lines 6030/6033 were read, share call ID `call_3417f91d0c7a4e10a67c447da52e9973`, record the archived-source command and exit 0, and match the saved JSON result tuple. Their line hashes are `[原本のハッシュは省略]` and `[原本のハッシュは省略]`. Remaining arithmetic evidence gap: no independent NTT algorithm verification or fresh replay. Remaining geometric gap: no exact binding to the selected smooth-proper S², its special fiber, and geometric Frobenius; the rank-four divisor action and quotient/FU534 same-operator binding are still conditional. This is a provenance refinement only; Hodge-S2 remains OPEN (0/7).




### 2026-12-04 scope refinement — common-object chain is adopted conditionally

Treat the internal workspace G2.2-M decision (SHA-256 `[原本のハッシュは省略]`) as the project's adopted **conditional** common-`X/F₅` / N1–N9 count / four-divisor / same-`H²_et` antecedent. Follow-ups 631/947/988/993 supply an ordinary conditional displayed-model-to-selected-`S₀` chain under their explicit hypotheses. Therefore “selected model binding open” must be qualified: the conditional project premise is adopted; proving its antecedents unconditionally and constructing one end-to-end Lean object remain open. Do not reopen equation, chart, or uniqueness audits without a changed source or a precise downstream type mismatch.

Under that adopted premise, the minimum N9 scalar path is `P_fin even → #X(F_(5⁹)) odd` via the `2q+1` boundary → full `H²` ninth trace odd via K3 Lefschetz → quotient trace odd by subtracting the rank-four divisor trace `4q⁹` (even). The direct path does not depend on `w(u)` or `w(u)r(u)`, orbit counts 124,027/124,088, the row-to-orbit adapter, or the independent J[2] route. Keep those only for consumers that request those specific objects. What remains outside the conditional theorem is arithmetic trust/independent NTT algorithm validation, complete first-eight/Frobenius-polynomial integration as required by the final Hodge route, and the fixed `S₀×S₀` cycle-class/Hodge construction. These gaps are distinct; the scalar bit alone is not the Hodge proof. No numerical, Lean, or test verification occurred. Hodge-S2 remains OPEN (0/7).




## 2026-12-04 correction — D₇ incidence closure dimension is not an independent obligation

Refine the earlier `D_*` candidate entry. If the common affine surface chart is identified with an actual open `U₀⊂S₀`, then after imposing `x′=x`, `y′=y`, the incidence coordinate algebra is a quotient of the monic extension `O(U₀)[t′]/(D₇(t′)−D₇(t))`. This is finite over `O(U₀)`, so the incidence has dimension at most two. Its Zariski closure in `S₀×S₀` also has dimension at most two because closure preserves dimension for locally closed finite-type subsets.

The open obligation is the exact same-object chart/model map and the actual equation/support identities there; the closure dimension follows conditionally once that binding holds. Containment of the diagonal and transported `Q_j` supports in `Z_D`, of all 18 divisor-product supports in `B×B`, and the exact 21-cycle span remain separate/open. The generic finite-union-of-cycle-support route still avoids the special `D₇` closure if the cycle span is already bound. This corrects the earlier table phrasing that listed the closure dimension as an independent unestablished step; no geometric or HODGE status is promoted.




### 2026-12-04 recursive reduction — prefer the finite union of actual cycle supports

Let `X=S₀×S₀` be the fixed smooth projective fourfold, and let `C₁,…,C₂₁` be actual codimension-two algebraic cycles whose classes span the exact target `W`. For each `i`, let `Zᵢ⊂X` be its closed support, with `dim Zᵢ≤2`, and assume the fixed-object cycle-class restriction compatibility `cl(Cᵢ)|_(X\Zᵢ)=0`. The finite union `D=⋃ᵢZᵢ` is closed and has dimension at most two. Since `X\D` maps into each `X\Zᵢ`, functoriality gives `cl(Cᵢ)|_(X\D)=0`; linearity then gives `W|_(X\D)=0`. Thus, under the exact span and support-adapter premises, the generic finite-cycle support route already gives geometric coniveau at least two.

This route is strictly simpler in geometric bookkeeping than the optional `D_*`: it needs no same-object identification of the displayed affine `(t,x,y)` chart with an open of `S₀`, no containment proof for the diagonal or the three transported Dickson `Qⱼ` components in `Z_D`, and no packaging of the 18 divisor-product supports into `B×B`. It retains the same substantive bottlenecks: actual fixed-`S₀` cycle representatives and closed supports, the cycle-class restriction adapter, and proof that the 21 classes span the precise target. Therefore mark `D_*` as dominated/optional for this endpoint, not as an alternative completed proof. Use it only if a named downstream consumer specifically requires that structured support. No Lean, test, computation, or status promotion occurred. Hodge-S2 remains OPEN (0/7).




### 2026-12-04 audit correction and interface normalization

**Novelty correction.** The preceding `20261204-FINITE-CYCLE-SUPPORT-DOMINATES-DSTAR` block restates the finite-cycle common-support reduction already recorded in the 2026-12-03 section above (and in the existing graph nodes `N-S0-FINITE-CYCLE-COMMON-SUPPORT` and `H-S0-FINITE-CYCLE-SUPPORT-EXCISION`). It is not a new mathematical result. Preserve it as a redundant audit append; do not count that restatement as a new reduction.

**Actual refinement: factor 21 vanishing obligations through one general supported-class interface.** The support adapter should not be phrased as 21 unrelated proofs. For a fixed smooth projective fourfold `X`, closed `Z⊂X`, and `U=X\Z` with inclusion `j:U↪X`, the desired reusable statement is the compatibility diagram

`CH²_Z(X)_ℚ --cl_Z--> H⁴_Z(Xᵃⁿ,ℚ(2)) --forget--> H⁴(Xᵃⁿ,ℚ(2)) --j*--> H⁴(Uᵃⁿ,ℚ(2))`,

with `j* ∘ forget = 0` by the localization sequence. Here `CH²_Z(X)` means codimension-two cycles supported on `Z`; `cl_Z` is a cycle-class map with supports, and `forget` is the natural map from cohomology with supports. Once this general theorem is available in the selected cohomology theory, each actual pair `(Cᵢ,Zᵢ)` needs only a typed support-membership/class binding, not a separate proof that its restriction vanishes. The 21 bindings and exact class-span proof remain.

This is a proposed interface factorization, not evidence that the Hodge Labs Lean API or Attempt19 defines `CH²_Z` or `H⁴_Z`, nor that the requisite purity/comparison theorem is available for the chosen analytic sheaf-cohomology model. The exact support-cycle category, maps, twists, and naturality square must be selected before formalization. It is a genuine reduction only if those typed maps let one reuse one universal compatibility lemma; otherwise retain the original single generic support-adapter obligation. The support-form conjecture still does not imply the algebraic-cycle target without the separate equivalence bridge. No Lean, test, build, computation, or status promotion occurred. Hodge-S2 remains OPEN (0/7).




### 2026-12-04 source correction — the support-class argument already exists on paper

A current read-only readback of Hodge Labs' `EQUIVALENCE.md` makes the preceding “actual refinement” too strong as a novelty claim. Its proof of algebraic cycles ⇒ support form explicitly says each fundamental cycle class lifts to cohomology with supports, then uses the long exact sequence of the pair to obtain vanishing on the complement (current source, lines 272–275; EQUIVALENCE.md（非公開の参照先は省略）). The reverse direction (lines 276–284) removes higher-codimension/singular/intersection strata and uses purity/Thom and Gysin to recover a rational combination of fundamental classes. Therefore the supported-class factorization and the cycle/support finite-union argument are already part of the external **paper-level** equivalence; the local proposed interface is a restatement/typed translation target, not a new mathematical bridge.

The Lean boundary remains narrower: the current Statement.lean（非公開の参照先は省略） defines `HasGeometricConiveau` through a closed subset and a restriction-kernel condition (lines 546–563), defines `OrdinaryHodgeConjecture` in that support form (581–602), and proves only generalized ⇒ ordinary under the generalized-conjecture premise (604–661). It does not define Chow groups, cycle classes with supports, or prove the paper equivalence. The pinned local audit snapshot and this current `main` readback are different provenance records; do not treat the latter as a hash-pinned Lean build.

**Router consequence.** Do not add a new proof edge for the generic support-class lemma. For the fixed `S₀×S₀`, the remaining task on this branch is to bind the exact rational Hodge target to the support-form `BettiQ` object and supply one closed `D` with dimension ≤2 and restriction zero on the entire target. The 21-cycle route supplies such a `D` only conditionally on its same-object cycle-class span and comparison; it is not a smaller proof of the underlying algebraicity statement, and no explicit `CH²_Z` Lean ABI is currently established. Keep this as statement/evidence reuse, not a newly verified theorem. No code, Lean, tests, build, or computation was run; Hodge-S2 remains OPEN (0/7).




### 2026-12-04 N-way reduction — share one correspondence/Künneth coordinate adapter

Read-back of the frozen Attempt3 source `lean-artifacts/2026-11-02/hodge-pairing-tensor-end/attempt3/source/PairingTensorEndomorphism.lean` (SHA-256 `[原本のハッシュは省略]`) confirms only the abstract contraction: for a nondegenerate rational bilinear form `B`, `v⊗w` maps to `x↦B(v,x)w`. It does not bind cup product, cycle class, or a correspondence action. The separate saved Attempt19 `KunnethProductCycleBasis.lean` (SHA-256 `[原本のハッシュは省略]`) still asks for universal `hsecond : ∀ c, ...` and `h_compose : ∀ c d, ...`; that ABI is stronger than the already-recorded projected-image span criterion and is not the minimum target. These are source readbacks, not new builds.

**Shared missing interface.** On one selected smooth projective K3 `S₀`, bind a single rational Künneth/cycle-class map and cup pairing `B:H²(S₀,ℚ)×H²(S₀,ℚ)→ℚ(-2)` such that, for each relevant codimension-two correspondence `Γ`, its `T⊗T` Künneth component contracts to the `T(S₀)`-compression of the correspondence action under the chosen graph convention. Include the `ℚ(2)` Tate-twist cancellation and identify the result inside `End_Hdg(T(S₀))`. One universal naturality statement then supplies the projected coordinates for `Δ`, transported `γ=Γ₁+Γ₋₁`, and the transported direct `Z₂` cycle. The diagonal and VGS/action nodes supply their scalar actions `1`, `θ`, and `θ²`; no full Künneth coordinates for `γ` or `Z₂`, no all-pairs action-composition law, and no separate θ²-specific contraction lemma are needed. The direct `Z₂` witness also avoids the `(γ,γ)` composition-compatibility branch. The real-field equality `End_Hdg(T)=ℚ(θ)` and the 18 algebraic lifts remain separate.

This is a **shared typed obligation extraction**, not a proved adapter: actual rational Betti/cycle-class objects and the `S₀` cup-pairing/Künneth maps are not instantiated in the saved Lean asset. Keep the generic Attempt19 artifact as historical conditional evidence; do not formalize its stronger ABI as the minimum route. No Lean, test, build, computation, or status promotion occurred; Hodge-S2 remains OPEN (0/7).


## 2026-12-04 erratum — corrected genus-2 Newton values

The values `p₃=−16,p₄=9` in the preceding split-branch derivation are integer
arithmetic errors. For the stated numerator `1−T+8T²−5T³+25T⁴`, Newton's
identities give `p₃=−8,p₄=17`. Their residues modulo 4 are unchanged, so the
stated `p₉≡0 (mod 4)` and conditional split-branch parity are unchanged.
See the full coefficient substitution and recurrence check in the
2026-12-04 erratum at the end of `REDUCTION_HISTORY.md`. The zeta numerator
and input point counts remain hand-derived and not machine-verified.


## 2026-12-04 correction — ±2 root counts are paper-derived; bit binding is route-dependent

The exceptional checks should not remain phrased as an unproved mathematical
root-count problem. Follow-up 486 defines
`f_u=X³+(u+1)X+(2u+1)`. Thus `f₂=X(X²−2)` has exactly one root in
`F_(5⁹)`, since 2 is nonsquare in `F₅` and remains nonsquare under the odd
degree extension. Also `f_(−2)=X³−X+2` has no `F₅` root (values
`2,2,3,1,2`), hence is irreducible cubic and splits into three distinct
roots in `F_(5⁹)` because `3|9`. Follow-up 595's displayed
`D₇=X⁷−7X⁵+14X³−7X` evaluates to `±2` at `±2` respectively. Together
with the separately recorded weight-4 classification, this gives the
paper-level exception cancellation already recorded in graph node
`N9-EVEN-WEIGHT-EXCEPTION-IMAGE-LEMMAS`.

Current-source correction: Follow-up 424's polynomial crosswalk is accepted;
Follow-up 456 already kernel-checks both `fiber_card_eq_four_of_u_eq_two` and
`fiber_card_eq_four_of_u_eq_neg_two`, as well as the generic witnessed-image
1/4/7 classifier; Follow-up 486 already kernel-checks generic root-count
parity as `n9ReducibilityBit` and its weighted-sum transfer. Thus the weight
classification theorem and its two exceptional fiber cardinalities are not
open. For the alternate unweighted image-XOR route, the remaining small Lean
composition is the `D₇(±2)=±2` witness specialization and the two specific bit
facts `n9ReducibilityBit(±2)=1`. For the lower-dependency Follow-up 298
weighted-to-intersection route, exact bit facts are unnecessary: only D7-image
and U-image membership witnesses at ±2 are needed, since the weight-4 terms
vanish and the two intersection indicators cancel as a pair. The generic
classification is still not bound to every JSON row/image representative.
This closes no global parity value or selected-model trace link. No
Lean/test/runner was run; Hodge-S2 remains OPEN (0/7).



## 2026-12-04 correction — source of the real end-field relative-dimension bound

The earlier “Recursive endpoint reduction” paragraph compressed the claim
`dim_E(T) >= 3` into an “RM inequality” without stating its actual hypothesis
or proof. The exact premise is that `E = End_Hdg(T)` is the **full** Hodge
endomorphism field and is totally real; a cubic subfield alone is not enough.
For a polarized K3-type Hodge structure with this full totally real end field,
van Geemen, *Real multiplication on K3 surfaces and Kuga–Satake varieties*,
Lemma 3.2 (proof, pp. 384–385), excludes relative dimensions 1 and 2. For
relative dimension 2, Zarhin’s description gives
`SMT(T)_C ≅ SO(2,C)^n ≅ (C×)^n`; the centralizer of its standard representation
has complex dimension `2n`, whereas the full endomorphism algebra `E_C` has
dimension `n`, contradicting `End_SMT(T)=End_Hdg(T)`. This is the reason
`[E:Q] <= 6` when `dim_Q(T)=18`, not the two Hodge lines alone.

With the VGS cubic inclusion `K ⊂ E`, the arithmetic degree candidates before
this lower bound are `3, 6, 9, 18`. The bound removes 9 and 18. Charles
Theorem 1(2) then removes degree 6 only if its hypotheses hold for the same
characteristic-zero K3 and a good specialization at residue characteristic
at least 5, and if the geometric Picard rank of that same special fiber is
bounded by 4. The fixed displayed member’s identity with such a model,
Frobenius/Tate/divisor bindings, and the full `E=End_Hdg(T)` condition remain
open. Thus the degree-3 conclusion remains conditional; no proof status is
promoted. Primary references: [van Geemen, Lemma 3.2](https://projecteuclid.org/journals/michigan-mathematical-journal/volume-56/issue-2/Real-multiplication-on-K3-surfaces-and-Kuga-Satake-varieties/10.1307/mmj/1224783519), [Charles, Theorem 1(2)](https://www.math.ens.psl.eu/~charles/Picard.pdf).

No Lean, test, build, point-count computation, or external write was performed.
Hodge-S2 remains OPEN (0/7).



## 2026-12-04 recursive reduction — remove the exact-rank premise from the real-field fork

The real end-field conclusion has a weaker sufficient input than the earlier
`H-REAL-END-FIELD-DEGREE-FORK` edge recorded. Let `d=dim_Q T=22−rho(S₀)`.
Four independent generic-fiber divisor classes give only the lower bound
`rho(S₀)>=4`, hence `d<=18`; no prior upper bound on `rho(S₀)` is needed.
For the full totally real field `E=End_Hdg(T)`, van Geemen Lemma 3.2 gives
`m=dim_E T>=3`. With the VGS cubic inclusion `K⊂E`, `3|[E:Q]`, and field
linearity gives `[E:Q]|d`; therefore `[E:Q]` is either 3 or 6. If it is 6,
then `d=6m>=18` while `d<=18`, so `d=18`, `m=3`, and `rho(S₀)=4` follows
inside this branch. Charles Theorem 1(2) then forces the same good
characteristic-5 special fiber to have Picard rank at least 10, contradicting
the separate bound `rho₅<=4`. The degree-6 case is excluded, and degree 3
forces `E=K`.

Thus the field-fork edge can consume the four-divisor **lower bound** and the
special-fiber Tate/Frobenius **upper bound** directly. It does not need the
composite `N-PICARD-RANK-4` node or the generic-to-specialization inequality as
an input. This does not remove the rank squeeze from other downstream goals:
exact `rho(S₀)=4` may still be needed for the full Hodge decomposition and
cycle-span interfaces. Same-object divisor, model, good-reduction, VGS, and
Frobenius/Tate bindings remain open. The dependency graph now records this as
an alternative hyperedge into `N-REAL-END-FIELD-DEGREE-FORK`; the older
stronger-input edge is preserved. No Lean, test, build, computation, or
external write was performed; Hodge-S2 remains OPEN (0/7).



## 2026-12-04 further reduction — the real-field fork needs no generic divisor lower bound

The immediately preceding lower-bound version is valid but is not minimal.
For a K3 surface, `b₂=22`, so `d=dim_Q T=22−rho(S₀)≤22` without using any
specific divisor. Let `n=[E:Q]` for the full totally real
`E=End_Hdg(T)`. Van Geemen Lemma 3.2 gives `m=dim_E T≥3`; the VGS cubic
inclusion gives `3|n`, and the field action gives `n|d`. Hence
`n≤d/3≤22/3<8`, so `n∈{3,6}`. If `n=6`, then `d=6m≤22` and `m≥3` force
`m=3`, `d=18`, and `rho(S₀)=4`. Charles Theorem 1(2) then yields
`rho₅≥rho(S₀)+6=10`, contradicting the same-special-fiber upper bound
`rho₅≤4`. Therefore `n=3` and `E=K`.

This field-fork reduction needs no separate generic-fiber divisor lower bound
or prior exact-rank squeeze. It still consumes `N-PICARD-RANK5-AT-MOST-4`,
whose producer uses its own same-fiber divisor/Frobenius/Tate inputs. Charles
also requires a number-field model of `S₀` and a good place of residue
characteristic at least 5; binding those to the displayed model remains OPEN.
This supersedes the preceding lower-bound entry as the minimal input contract,
while retaining that entry as a valid intermediate derivation. The graph adds
`H-REAL-END-FIELD-DEGREE-FORK-FROM-K3-DIMENSION` and preserves both earlier
edges. No Lean, test, build, computation, or external write was performed;
Hodge-S2 remains OPEN (0/7).
### 20261204-REAL-END-FIELD-FORK-K3-DIMENSION-MINIMUM

The real end-field degree fork can be derived without assuming the separate
four-divisor characteristic-zero lower bound. For a projective K3, let
`d = dim_Q T = 22 - rho`, so `d <= 22`. Let `E = End_Hdg(T)` be the **full**
totally real end field and `n = [E:Q]`. The VGS real cubic inclusion gives
`3 | n`; van Geemen, Lemma 3.2, gives `m = dim_E T >= 3`; and field linearity
gives `n | d`. Hence `n <= 22/3 < 8`, so `n` is 3 or 6. If `n=6`, then
`d=6m<=22` and `m>=3` force `d=18`, `m=3`, and `rho=4`. Charles, Theorem
1(2), then gives `rho_5 >= rho+6 = 10` for a number-field model with good
reduction at residue characteristic at least 5, contradicting the same-fiber
input `rho_5<=4`. Thus this conditional fork yields `E=K` of degree 3.

This is a weaker *input contract* than the earlier fork from four independent
generic divisors. It does not remove the four-divisor/Frobenius/residual-root/
Tate obligations inside the separate special-fiber `rho_5<=4` producer, and it
does not itself bind the selected `S_0` to a number field, the good-reduction
place, or the VGS cubic action. The fixed-object end field, same-fiber Picard
bound, and Hodge-cycle endpoint remain OPEN. No Lean run or computation was
performed; this is a paper-level conditional deduction, not a proof-status
change. The earlier lower-bound hyperedge is retained as a valid alternative,
not deleted.
### Same-object Charles input kept separate

The degree fork now exposes `N-CHARLES-SELECTED-S0-NUMBER-FIELD-GOOD-PLACE-REAL-BRANCH` as an explicit open input. It packages that the selected `S₀` is over a number field, its **full** `End_Hdg(T(S₀))` is totally real, and its chosen residue-characteristic-at-least-5 good-reduction place has the exact same geometric special fiber used by `ρ₅≤4`. The generic displayed model node does not by itself establish all three bindings. This input is required only on the real/Charles branch; it does not collapse the Zarhin CM branch or replace its Ramón-Marí route.
### 20261204-REAL-FORK-TO-THETA-END-BASIS-ERRATUM

The statement that the dimension-three input is “not supplied by VGS” means VGS's generic inclusion `K⊂End_Hdg(T)` alone is insufficient for the selected special member. The conditional same-object real degree fork, if all its Charles and Picard-bound inputs are established, yields the **full** `End_Hdg(T(S₀))=K`, hence dimension three. The existing theta-independence-plus-field-fork edge can then derive the operator basis, subject to the still-open same-object correspondence/action/scalar bindings. Preserve the CM branch separately.
### 20261204-FINITE-SUPPORT-EDGE-DUPLICATE-TARGET-IDENTIFICATION

Recursive graph reduction: `H-S0-FINITE-CYCLE-SUPPORT-EXCISION` now has two inputs rather than three. Its `N-KUNNETH-FIXED-S0-CYCLECLASS-SURJECTIVITY` premise already asserts the actual map is identified with the exact rational Hodge target and that the 21 same-object codimension-two cycles realize its basis. Therefore the separately listed `N-KUNNETH-FIXED-S0-HODGE-TARGET-IDENTIFICATION` was a duplicate input on this downstream support edge. Keep the target-identification node and its upstream obligations in the graph; this edit removes only a redundant edge incidence. The distinct cycle-class restriction/support adapter remains necessary. This changes graph presentation only, not theorem evidence or proof status.
### 20261204-N9-QUOTIENT-PARITY-TRACE-EVEN-MINIMUM

The full-H²-to-quotient **parity** transfer has a weaker sufficient input than the FU534 characteristic-polynomial consumer: for the exact divisor subspace `U` used in the quotient, it is enough that `U` is Frobenius-invariant and `Tr(Frob^9|U)` is even. Trace additivity then gives `Tr(Frob^9|H²/U) ≡ Tr(Frob^9|H²) (mod 2)`. Rank four and scalar action `Frob=q` are not needed by this parity implication itself. They remain necessary for the intended degree-18 residual quotient-polynomial/FU534 binding and remain open as same-object geometry. The current even-trace producer is still the stronger rank-four `q`-eigenspace premise, which gives `4q^9`; this interface split exposes, but does not solve, the remaining geometric producer obligation.
### 20261204-Z2-ODD-GRAM-TO-N9-EVEN-TRACE-BRIDGE

The current N9 even-subspace-trace producer is now connected to the existing 2-adic divisor interface. Conditional on the same selected `X`, four actual `F₅`-rational divisor classes in `H²_et(X̄,ℤ₂(1))`, and odd Gram determinant modulo 2, the Gram matrix is invertible over `ℤ₂`; its inverse gives a left inverse to the class-coordinate map, hence a primitive rank-four summand. The Tate twist fixes the classes, so geometric Frob acts by `5` on the untwisted span and `Frob⁹` by `5⁹`; its trace is `4·5⁹`, even. Only the determinant residue is needed for this parity step, not the full determinant `−7` or the residual polynomial. The same-object divisor and Gram binding remains OPEN. The graph node was corrected to distinguish `Frob=5` from `Frob⁹=5⁹`.
### 20261204-DISPLAYED-MODEL-DIVISOR-PROOF-VS-SELECTED-CARRIER

Read-only source recheck separates two statuses. The displayed-model G2.1-D ordinary construction is supported conditionally on G2.1-B/C: report SHA-256 `[原本のハッシュは省略]` defines the four Cartier divisors `(F,O,C,P)`, their `F₅` descent, and Gram determinant `−7`. The G2.2-A ordinary cycle-class/Frobenius argument is source-audited in Follow-up 458 and adjudication SHA-256 `[原本のハッシュは省略]`. Thus the odd Gram residue and Tate-twist eigenvalue implication are not absent as displayed-model ordinary mathematics. Still OPEN: instantiation on the exact selected `S₀`/Attempt1 `H²_et` carrier and Lean geometric binding. This is a provenance/status clarification, not new runtime evidence.

### 20261204-G2-DISPLAYED-SPECIAL-FIBER-NOT-SELECTED-S0

Object-notation correction: G2.1-D defines `X = 𝓧_k`, the special fiber over `F₅` of its displayed resolved `Z₅`-model. Its conditional four-divisor construction is on that `X`, assuming G2.1-B/C. It does not itself identify this special fiber with the exact selected `S₀` or with the Attempt1 `H²_et` carrier. The Z₂ primitive-span and N9 even-trace implications are valid conditional lemmas for any carrier satisfying their stated hypotheses; their application to the selected carrier remains OPEN pending the typed same-object bridge. G2.2-A supplies the ordinary cycle-class/Tate-twist reasoning conditionally, not that object identification. No Lean or runtime verification was performed.

### 20261204-DISPLAYED-X-TO-ATTEMPT1-TYPED-CONSUMER

Correction/refinement of the preceding notation note: Follow-up 631 conditionally identifies the characteristic-zero displayed relatively minimal model with the source-defined `S₀` isomorphism class, and the primary route chooses the displayed integral model itself as representative. Thus the ordinary generic-model identity is not absent. G2.1-D's `X=𝓧_k`, however, is the `F₅` special fiber, and the missing item is a concrete producer into the Attempt1 same-object consumer, not simply a generic-fiber isomorphism.

The inspected Attempt1 theorem `pointCount_to_same_object_orthogonal_trace` (source SHA-256 `[原本のハッシュは省略]`) takes an index `x:X`, `H2Et x` as a finite free module over a characteristic-zero field `K` over `ℚ`, a reflexive bilinear form, four divisor data and cycle-class maps with exact Gram equality, a Frobenius operator, `pointCount : X → ℕ → ℕ`, `q n=5^n`, twisted cycle equivariance/fixedness, the point-count trace formula, and `q²` pairing similitude. Its theorem is a consumer: it does not construct the scheme/cohomology carrier or prove those inputs. The minimum remaining join is one exact `x` for the displayed special fiber, its identification with actual untwisted `H²_et(X̄,ℚℓ)` (`ℓ≠5`), and the same-carrier four divisor classes/Gram/Frobenius plus pointCount-to-saved-N9 binding. The corresponding ordinary arguments are conditionally recorded; the typed producer and Lean instantiation remain OPEN. No Lean or runtime execution was performed.

### 20261204-ATTEMPT3-FIBER-TO-ATTEMPT1-TOTAL-COUNT-ABI

Recursive reduction from the existing Lean consumers: Attempt3 (historically Lean-accepted, conditional; source SHA-256 `[原本のハッシュは省略]`) takes separate `fiberPoints` and `infinityPoints` at the same `x`, and concludes residual trace `S_n−q`. Its count assumptions imply total `pointCount(x,n)=q²+3q+1+S_n`: sum of finite fibers is `q(q+1)+S_n`, and the resolved infinity contribution is `2q+1`. Attempt1's existing total-count ABI then gives `pointCount−1−q²−4q=S_n−q`. Thus prefer one total-count producer field over duplicating Attempt3's per-fiber and infinity fields. This is algebraic ABI contraction only: the exact displayed-special-fiber point count, saved N9 binding, and its use on the same `H²_et` carrier remain conditional/open. Attempt3 was not rerun this turn.

### 20261204-CORRECTION-GENERIC-S0-IDENTITY-VS-SPECIAL-FIBER-ABI

Correction to the earlier `DISPLAYED-SPECIAL-FIBER-NOT-SELECTED-S0` wording: it was too broad. Follow-up 631 conditionally identifies the displayed characteristic-zero relatively minimal model with the source-defined `S₀` isomorphism class; the primary route selects the displayed integral model as representative. The unresolved item is not that ordinary generic-fiber identity, but the typed special-fiber producer into Attempt1's abstract `x : X` consumer, including actual `H²_et`, count, Frobenius, pairing, and divisor-class fields on one carrier.

### 20261204-N9-ONE-BIT-DIVISOR-FREE-ROUTE

For the N9 parity bit alone, prefer the existing NTT → point-count → full-`H²` Lefschetz path. The saved finite-projective-fiber total `P_fin` is historically recorded even; the displayed resolved boundary `2q+1` is odd, so the total surface count is odd, and for a K3 `#X(F_q)=1+Tr(Frob^9|H²)+q²` gives odd full-`H²` trace because `1+q²` is even. This route removes all four-divisor Gram, cycle-class, and orthogonal-complement obligations from this one-bit consumer. It does not establish the exact residual trace `S₉−q`, the degree-18 complement, Picard rank, or the Hodge endpoint. Remaining conditional joins: independent NTT algorithm/input verification, binding `P_fin` to the same displayed cubic/model, the G2.1-B/C smooth proper K3 and boundary hypotheses, geometric-Frobenius Lefschetz on that carrier, and the selected-`S₀` representative binding. Existing graph hyperedge: `H-N9-NTT-PFIN-TO-FULL-H2-TRACE`. No NTT or Lean rerun.

### 20261204-N9-PARITY-ONLY-ARITHMETIC-ABI

The divisor-free N9 route needs only one arithmetic bit. For `q=5^9` odd, the audited source identity is `P_fin=q(q+1)+S₉`, so `P_fin≡S₉ (mod 2)` because `q(q+1)` is even. The saved NTT result records `P_fin=3814686968750`, hence even, but the historical output is not independent algorithm verification. If the resolved boundary is merely known odd, then `#X≡P_fin+1≡1 (mod 2)`. K3 Lefschetz gives `#X=1+T₉+q²`; as `1+q²` is even, `T₉≡#X≡1 (mod 2)`. Thus no exact `S₉`, exact boundary count, divisor rank, Gram matrix, or residual polynomial is needed for this one-bit conclusion. The remaining proof input is the integrity/binding of the saved `P_fin` parity and the same-model odd-boundary/K3/Lefschetz hypotheses.

### 20261204-NTT-PFIN-TO-D7-WEIGHTED-ROOT-PAIR

A second arithmetic cross-route avoids the 124,027-row adapter. Define `w(u)=#{t∈F_q : D₇(t)=u}`, `r(u)=#{x∈F_q : f_u(x)=0}`, and `Z₉=Σ_u w(u)r(u)`. For the projective cubic count `N(u)=q+1+Σ_x χ(f_u(x))`, with odd `q`, each nonzero `f_u(x)` contributes `χ=±1≡1 (mod 2)` and each root contributes zero; hence `N(u)≡1−r(u)`. As `Σ_u w(u)=q` is odd, `P_fin=Σ_u w(u)N(u)≡1+Z₉ (mod 2)`. Thus even `P_fin` implies odd `Z₉`. Follow-up 473 proves the exact fiber regrouping `Σ_t r(D₇(t))=Z₉` and that the canonical certificate-pair count is odd iff `Z₉` is odd. This concerns the weighted contribution sum `w(u)r(u)`; it is not the number of odd weights nor the sum of weights alone. Follow-up 473 is historically reported Lean-compiled; its source/report explicitly says it does not replay the 124,027-row certificate or bind saved A9=1 to the Lean pair-count parity. No replay or NTT run occurred this turn. The P_fin-to-Z9 identity is an ordinary algebraic derivation, not a checked Lean composition; NTT correctness and geometry remain open.



### 2026-12-04 — separate the three consumers of the N9 orbit table

The 124,027-row image-orbit certificate has three distinct possible consumers; do not treat them as one obligation.

| Consumer | Minimum evidence | Status / consequence |
|---|---|---|
| N9 scalar parity bit | `P_fin mod 2 = 0`, odd boundary, same displayed K3 and Lefschetz binding; alternatively `Z₉=Σᵤw(u)r(u)` odd plus the saved Follow-up 473 regrouping | The ordinary parity identity and the saved Follow-up 473 pair-count theorem do not need the row-by-row JSON adapter. This theorem concerns the canonical-field pair count, not the saved verifier subtotal A9. Historical NTT output authenticity and model binding remain open. |
| Saved `A9` row subtotal | Bind the exact subtotal definition to the canonical row family and prove the rows partition the intended Frobenius orbits with their multiplicities and root counts | Still open. Follow-up 473 does not encode/replay the 124,027 rows or bind the saved subtotal bit 1 to its Lean pair-count parity. The abstract identity `Z₉=Σᵤw(u)r(u)` does not by itself identify a saved subtotal with `A9`. |
| Complete orbit-table deliverable | Provenance of the generator/input, complete and disjoint orbit partition, row keys/lengths/weights/root counts, and reproducible subtotal/parser binding | Still required if the deliverable is the full table or its claimed row-level audit, even though the scalar parity consumer can bypass it. |

Here `w(u)` is the Dickson preimage multiplicity and the parity is that of the weighted sum `Σᵤw(u)r(u)`. It is not the parity of the number of odd-weight image orbits. The reported 124,027 image-orbit count and 124,025 effective-orbit count are separate statistics; neither count alone establishes the weighted parity. This refines dependency use only: no table was regenerated, no NTT rerun or Lean replay occurred, and Hodge-S2 remains OPEN (0/7).

### 2026-12-04 08:10  — factor the 18 algebraic Künneth coordinates through one product map

Read the frozen Attempt19 source `lean-artifacts/2026-11-02/hodge-cycle-span-interface/attempt19/source/KunnethProductCycleBasis.lean` (SHA-256 `[原本のハッシュは省略]`). Its fixed-square synthesis asks for two endpoint class equalities and 16 separate external-product equalities for a four-element divisor basis. These 18 coordinates all arise from one standard typed interface: the actual `S₀×S₀` cycle-class map is compatible with the rational Künneth map and exterior products. With a degree-one point, four independent divisor classes, and `ρ(S₀)=4`, that interface generates the two endpoints and all of `NS(S₀)_ℚ⊗NS(S₀)_ℚ` uniformly.

The graph now separates this **algebraic Künneth block** from the full Hodge target. Its producer depends on the Picard-rank/basis inputs and external-product map compatibility; it no longer depends on the 21-dimensional Hodge-target decomposition, `T=NS^⊥` action ABI, or `End_Hdg(T)=ℚ(θ)`. The full target identification remains an explicit downstream input to surjectivity. This factors repeated coordinate obligations through one naturality statement; it does not remove the need to establish the same-`S₀` point, divisor, and cycle-class map premises.

Graph readback: 358 unique nodes, 267 hyperedges; all references resolve. No Lean edit/build, tests, or computation; this is an ordinary dependency-graph reduction with fixed-object inputs still OPEN. Hodge-S2 remains OPEN (0/7).




### 2026-12-04 — conditionally place the VGS generator and its square inside the Dickson support

On the VGS double cover, write the degree-seven base coordinate as `x=v+v⁻¹`. The defining identity gives `D₇(x)=v⁷+v⁻⁷`; replacing `v` by `ζ₇v` or `ζ₇⁻¹v` leaves this value unchanged, while the elliptic coordinates `X,Y` are fixed. Hence the images of the two graph supports underlying `γ=Γ₁+Γ₋₁` lie in the incidence relation `X′=X, Y′=Y, D₇(x′)=D₇(x)`. This matches the proposed `Z_D` relation on the fixed `a=1` chart. The diagonal is in the same relation. A composable pair of points in this relation has equal `X,Y,D₇` at both ends, so the support of `γ∘γ` is also contained in its closure.

This is a conditional support-containment bridge, not a fixed-model proof: it assumes the quotient-graph cycle, the exact coordinate identification with an open subset of selected `S₀`, and the corresponding proper-model closure. It does not prove `dim Z_D≤2`, identify every boundary component, or establish the 21-coordinate span. The 18 divisor-product supports are separately covered by `B×B`; endpoint cycles by `S₀×{p}` and `{p}×S₀`. Thus the proposed four-family support can cover the chosen generators once those separate bindings and dimension facts are supplied. The already recorded finite union of actual cycle supports remains the lower-obligation endpoint route and does not need this special `D₇` incidence argument.

Graph readback adds `N-S0-DSTAR-VGS-CYCLE-SUPPORT-COVERAGE` and `H-S0-VGS-CYCLE-SUPPORT-IN-DICKSON-INCIDENCE`; this only narrows one optional packaging sub-obligation. No Lean, tests, build, or computation was run; Hodge-S2 remains OPEN (0/7).

Primary source: [van Geemen–Schütt, §§4.2, 4.7–4.8](https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/on-families-of-k3-surfaces-with-real-multiplication/26D90B781A518CB95969b4473C8852C8), especially the Dickson identity and the statement that `Γ₁+Γ₋₁` induces the RM cycle on `E_a×E_a`.




### 2026-12-04 — synchronize the one-generator End-dimension bound in the graph

A prior EX06 note already identifies the smaller linear-algebra route: a single transported VGS endomorphism `A` with `Aω=θω` on the nonzero K3 Hodge line gives `I,A,A²` linearly independent, since any rational relation yields a polynomial of degree at most two vanishing at θ, whereas `mθ=X³+X²−2X−1` is irreducible. Therefore `dim_ℚ End_Hdg(T(S₀))≥3` follows without a separately transported `θ²` cycle or an `A₂ω=(θ²−2)ω` equation. The rational-root test checks irreducibility (`mθ(±1)=∓1` in the respective evaluations).

The graph had only the stronger I,A₁,A₂ node and its direct θ²-cycle input; it did not expose the one-generator lower-bound dependency. Added `N-S0-END-HODGE-DIMENSION-LOWER-BOUND-3` with one input, the conditionally transported VGS action. This remains conditional on fixed-S₀ transport/eigenvalue binding. The result is only a lower bound: the upper bound, equality `End_Hdg(T)=ℚ(θ)`, Hodge target, and cycle-class span remain separate. For the 21-cycle proof, `γ∘γ` still requires one same-object composition/action compatibility instance; the abstract operator square does not itself provide a cycle-class witness. No Lean, tests, build, or computation was run; Hodge-S2 remains OPEN (0/7).




### 2026-12-04 — bind the one-generator lower bound to the actual Lean consumer

Read the exact frozen consumer source `attempt19/source/KunnethProductCycleBasis.lean` (SHA-256 `[原本のハッシュは省略]`) and its Attempt12 helper `attempt12/source/CubicRMFiniteAlgebraicBasis.lean` (SHA-256 `[原本のハッシュは省略]`). Attempt19's theorem signature includes `(pb : PowerBasis ℚ EndField)` and `h_dim : pb.dim = 3`; the Attempt12 finite-basis helper has the same exact field-power-basis requirement. This is stronger than the new one-generator linear-algebra conclusion `dim_ℚ End_Hdg(T(S₀))≥3`: a lower bound does not provide an equality, a commutative `EndField` structure, a `PowerBasis`, or the selected-object field identification.

Therefore do not treat the new lower-bound node as filling the saved Lean ABI. The current typed producer remains the same-object real-field fork / `End_Hdg(T)=ℚ(θ)` power-basis binding. The already recorded projected-image span criterion is a smaller *consumer theorem* that avoids ring and `PowerBasis` structure at that abstract layer, but it still needs three projected cycle coordinates and the 18 algebraic lifts. This source readback changes the formalization target choice; no Lean compilation or test was run.




### 2026-12-04 — exact Attempt19 PowerBasis bridge as a smaller typed obligation

The saved Attempt6 theorem `realCubicPowerBasis_gen_coe` (source SHA-256 `[原本のハッシュは省略]`, saved exit 0, OLean present) proves only that the canonical real-cubic power-basis generator agrees with `ζ₇+ζ₇⁻¹` inside the encoded cyclotomic real field `K`. It does not identify that carrier with the selected object’s `End_Hdg(T(S₀))`. Attempt19 instead requires `pb : PowerBasis ℚ EndField` and `pb.dim=3`. The one-generator argument supplies only a conditional lower bound and cannot fill that input.

A sharper target than proving a literal equality of Lean type constructors is now recorded as `N-S0-ATTEMPT19-POWER-BASIS-ADAPTER` / `H-S0-TRANSPORTED-CUBIC-FIELD-TO-ATTEMPT19-POWER-BASIS`: bind the actual selected-S₀ cubic action as an injective unital algebra map `ι:K→ₐ[ℚ] EndField`, and bind `finrank ℚ EndField=3` from the same-object real field fork. Equal finite dimensions then make `ι` an algebra equivalence, which transports the saved power basis to the exact consumer carrier and sends its generator to the actual VGS action value. This is a direct finite-dimensional algebra reduction, not a Lean-verified adapter; the same-object map/carrier, field fork, and remaining Künneth premises are still open.

Attempt18’s source (SHA-256 `[原本のハッシュは省略]`) is not accepted support: its saved run exited 1 at import resolution (`unknown module prefix 'TraceInMaximalRealSubfield'`). Attempt6’s exit-0 lemma is valid only for the algebraic generator identity inside `K`. No Lean/test/build/computation was run in this continuation; Hodge-S2 remains OPEN (0/7).




### 2026-12-04 — reuse the saved RMField/action adapter at the exact type boundary

A narrower source readback refines the previous type-bridge note. The canonical source carrier is already `RMField`: Attempt9 `VGSAdjoinToMaximalRealField.lean` (SHA-256 `[原本のハッシュは省略]`) provides `VGSRealField ≃ₐ[ℚ] RMField` and maps the trace to `realCubicPowerBasis.gen`. Attempt6 separately confirms the same generator in the ambient cyclotomic field (exit 0, OLean, accepted axiom profile; it does not bind the selected K3). Attempt14 `VGSTraceActionToCycleClassGenerator.lean` (SHA-256 `[原本のハッシュは省略]`) already derives the conditional graph-action equality `act(rm)=cubicAction realCubicPowerBasis.gen` from the VGS trace-action premise. These remove any need to invent a second cubic basis or generator conversion.

Therefore the exact remaining power-basis adapter is: identify the existing `cubicAction : RMField →ₐ[ℚ] EndField` with the actual selected-S₀ `End_Hdg(T(S₀))` carrier; obtain target dimension 3 from the same-object real-end-field fork; then use injectivity of a unital map from the field RMField plus equal finite dimensions to get an algebra equivalence and transport `realCubicPowerBasis`. The adapter node/edge now names those saved interfaces and the Attempt19 consumer. This is still conditional paper-level reasoning, not a Lean proof; Attempt18 remains a failed import-resolution attempt, not evidence.




### 2026-12-04 — correction: Attempt4 already kernel-checks the power-basis construction internally

A fresh readback of Attempt4 `FixedModelCubicDegreeCycleClass.lean` (SHA-256 `[原本のハッシュは省略]`) corrects the preceding statement that the adapter had no Lean verification. Under its stronger abstract premises—`finrank ℚ T=18`, RM-relative dimension at least 3, generic Picard rank 4, degree-six Charles implication, and special Picard upper bound 4—the accepted theorem derives `finrank ℚ EndField=3`, proves the supplied `cubicAction : RMField →ₐ[ℚ] EndField` surjective, forms an algebra equivalence, and defines `endFieldPowerBasis := realCubicPowerBasis.map fieldEquiv` with dimension 3 and the specified generator. The saved exit is 0; OLean is present; all 18 entries in `SHA256SUMS` rechecked OK; `REPORT.md` records `[propext, Classical.choice, Quot.sound]` and no `sorryAx`.

Scope boundary: `endFieldPowerBasis` is a local term inside the accepted `cycleClass_surjective_of_real_cubic_degree_and_cycles` proof, not an exported standalone helper. Attempt4's abstract target is `Algebraic × EndField`, whereas Attempt19 uses its explicit Künneth tuple. Sharing the EndField carrier and extracting/reusing the PowerBasis term across these theorem interfaces has not been established. Neither theorem instantiates the actual selected-S₀ geometry, cycle-class map, or action map. Thus this is accepted conditional Lean evidence for the internal algebra transport under stronger assumptions, not fixed Hodge-S2 proof evidence. No new Lean/test/build/computation was run.




### 2026-12-04 — map Attempt4 assumptions to the fixed-S₀ graph; do not mistake the accepted adapter for a minimum route

Attempt4 is genuine saved Lean evidence for its conditional ABI, but its premise set is stronger than the reduced graph route. The source requires rank-18 `T`, generic `ρ=4`, RM relative dimension `≥3`, the degree-six Charles implication, and special Picard upper bound `≤4`. Candidate sources are already represented in the graph, but remain open: `N-PICARD-RANK-4` is conditional/open binding; alternatively exact `ρ=4` factors through `N-S0-PICARD-AT-MOST-4` and `N-S0-FOUR-DIVISOR-LOWER-BOUND`, whose specialization/divisor bindings are open. The arithmetic `H-PICARD` route also retains selected-model, trace, residual-polynomial and same-model divisor bindings.

The relative-dimension premise is the full totally-real `End_Hdg(T)` input used with van Geemen Lemma 3.2 in the paper-level `N-REAL-END-FIELD-DEGREE-FORK`; its number-field, good-place, exact T and same-fiber application is not Lean-produced. The Charles implication and `ρ₅≤4` correspond to `N-CHARLES-SELECTED-S0-NUMBER-FIELD-GOOD-PLACE-REAL-BRANCH` and `N-PICARD-RANK5-AT-MOST-4`, both still conditional on same-object bindings. The VGS algebra map/action corresponds to `N-S0-VGS-CUBIC-SUBFIELD-FROM-TRANSPORTED-ACTION` and `N-ATTEMPT19-VGS-TRACE-ACTION-PREMISE`; fixed-S₀ transport is open. Finally, Attempt4 assumes all algebraic classes have cycle lifts (`∀a, ∃c`) and all-pairs action/composition compatibility (`∀c d`), alongside diagonal and RM cycles. These are not already furnished by the fixed-S₀ Künneth producer or the single-pair/direct-θ² minimum route.

Thus keep Attempt4 as an accepted conditional algebraic precedent, not the preferred full proof path. The newer K3-dimension field fork has a weaker paper-level rank input but lacks a Lean implementation. The projected/direct-Z₂ route may reduce the cycle-side assumptions, but still needs the actual Hodge target and three projected coordinates. No attempt was recompiled or rerun; this is a source/report/graph mapping only.




### 2026-12-04 — finite-basis compression of Attempt4 algebraic-lift premise

Precision correction to the Attempt4 comparison: its `halgebraic : ∀ a : Algebraic, ∃ c, cl c = (a,0)` is a universal *interface*, but it need not add a mathematical premise beyond a finite basis with cycle lifts. The saved Attempt12 `CubicRMFiniteAlgebraicBasis.lean` (SHA-256 `[原本のハッシュは省略]`) explicitly takes a basis and `basisCycles` with exact coordinate equations, then derives `halgebraic` by basis expansion. Therefore compare Attempt4 and Attempt19 after this adapter, not by raw argument count. Remaining fixed-S₀ burden is proving those finite basis lifts in the exact same algebraic Künneth summand; Attempt4's all-pairs composition assumption is still wider than the single-pair/direct-θ² route. This crosswalk is source-level reuse identification, not a new Lean run or fixed-object proof.



## 2026-12-04 — narrowed obligation for identity and one correspondence pair

`H-S0-GENERATOR-ACTION-COMPATIBILITY` no longer depends on the full Hodge-target decomposition. Its inputs are now the general Weil-cohomology correspondence functoriality theorem and the narrow fixed-S₀ cohomology/Künneth/cycle-class/action binding. The remaining obligation is to instantiate those actual maps on the same selected S₀, including Tate-twist cancellation and graph convention, and then specialize functoriality to Δ and `(γ,γ)`. This removes ρ=4, E=ℚ(θ), and the 21-coordinate target identification from this local compatibility subgoal only. The real-field basis and full Hodge target are still required later for the projected span and final algebraicity implication. No Lean result or fixed-object instantiation is supplied; status remains OPEN (0/7).



## 2026-12-04 — minimal real-branch projected span after correction

The elementary span step is now stated explicitly: if the image contains `L×{0}` and its projection to `E` contains a basis `1,θ,θ²`, then the full image is `L×E`, even when the three chosen cycles have nonzero and unspecified `L` coordinates. For `(l,e)`, choose a combination with projection `e`, then correct its algebraic coordinate using the 18 basis-cycle lifts. In the real cubic case the basis condition follows only after the same-object field fork gives `E=ℚ(θ)` of degree 3.

For producing θ², the primary route is the self-composition `γ∘γ` and one functoriality instance; direct Z₂ remains a fallback with extra geometric transport inputs. Neither route currently discharges the shared fixed-S₀ coordinate adapter or the 18 lifts. The CM branch remains separate and is not covered by this real-branch reduction. No Lean verification or proof-status change.



## 2026-12-04 — Attempt19’s finite basis can feed a weaker final theorem

Exact source comparison: Attempt19 already defines the 18-coordinate `knownBasis` on `KunnethAlgebraicIndex`; it does not need a `Fin 18` transport. Reuse those endpoint/external-product lift equations unchanged. Replace Attempt12/Attempt9’s final synthesis ABI with a generic theorem over arbitrary finite basis index types on `L` and `E`: exact lifts `(bL i,0)` and cycles whose projected coordinate is `bE j` imply cycle-class surjectivity. The theorem does not require a ring on `E`, `act`, universal `hsecond`, `compose`, all-pairs composition, or `PowerBasis`; a transported cubic power basis is only one way to establish the finite projected-coordinate equalities upstream.

Still OPEN: formalizing/compiling that abstract lemma (not authorized/run in this continuation), binding Attempt19’s 18 equations to the actual fixed-S₀ cycle-class/Künneth map, binding the three projected cycles on the same object, and identifying the actual full Hodge target as `L×E`. Attempt12/Attempt19 historical PASS evidence applies only to their stronger conditional theorem, not this proposed smaller ABI. Hodge-S2 remains OPEN (0/7).



## 2026-12-04 — exact Attempt19 field-level reduction

Attempt19’s `hKnownCycles` already has the algebraic half of the generic finite-index span lemma. Its remaining action-side contract can shrink from universal `hsecond` to three projected coordinate equalities. Under the γ² option, `h_compose` shrinks to one pair `(γ,γ)` only in the proof of the third equality; under direct Z₂ no composition equation is needed. The generic conclusion itself has no `act`, `compose`, ring, `PowerBasis`, or end-field structure. The Lean-shaped generic declaration and proof are documented but uncompiled; same-object projection equations and a basis of the selected End_Hdg field remain OPEN.



### 2026-12-04 — generic finite-projected-span Lean source candidate (uncompiled)



A source-only Lean draft now exists at `math/hodge/4d/lean-artifacts/2026-12-04-min-finite-projected-span/candidate-no-run/source/FiniteProjectedCycleSpan.lean` (SHA-256 `[原本のハッシュは省略]`). Its generic theorem uses arbitrary finite basis indices and the minimum projected-span interface recorded above. This is a candidate source artifact only: it has not been compiled, accepted, or run as an attempt; no Lean evidence is added. The draft does not instantiate the selected S₀ cycle-class/Künneth maps or discharge the open geometric bindings. Attempt12 and Attempt19 remain immutable and unchanged. Hodge-S2 remains OPEN (0/7).

### 2026-12-04 — projection surjectivity is the exact remaining linear criterion



The candidate source now states a sharper decomposition: assuming every first-coordinate vector has a cycle lift with zero second coordinate, `Surjective cl` is equivalent to surjectivity of `snd ∘ cl`. The reverse implication is the coordinate-correction step; the forward implication follows by applying `cl` to `(0,e)`. This makes the remaining mathematical producer explicit: prove the projected image is all of the selected transcendental factor. The finite-basis theorem remains a convenient finite certificate for that producer and for the algebraic lifts. Candidate source SHA-256 `[原本のハッシュは省略]`; both declarations remain uncompiled, unaccepted, and outside any immutable attempt. This is a formalization candidate for an already-known linear-algebra reduction, not new fixed-S₀ evidence. The Hodge Labs support/excision route and supplied LV.361–363 package remain separately classified in the existing audit: formulation/support packaging does not bypass the same-object 21-class span or convert the conjectural endpoint into a proof. No run or status promotion; Hodge-S2 OPEN (0/7).

### 2026-12-04 — exact Attempt19 substitution into the minimum span ABI

In Attempt19’s types, set `L := KunnethAlgebraicPart A`, `E := EndField`, `bL := knownBasis`, `a := knownCycles`, and `hL := hKnownCycles`; all 18 algebraic lifts are already constructed in that source. The finite-projected-bases candidate then needs only a finite basis `bE` of this same `EndField` and cycle witnesses whose *projections* are its basis vectors. In the real-cubic branch these are proposed as Δ, γ, and γ∘γ with coordinates `1, θ, θ²` (or a directly transported third witness). Their first coordinates need not vanish. This removes `act`, global `hsecond`, the abstract `compose` parameter, all-pairs `h_compose`, and `PowerBasis` operations from the final consumer theorem; it does not remove upstream proof of the projected coordinates or the target basis. The full selected-S₀ map, all 18 same-object lifts, same-object projection/action equations, real-field identification and dimension-three result, and identification with the full Hodge target remain OPEN; the CM/Buskin route remains separate. The two candidate declarations are uncompiled and unaccepted. No status change: Hodge-S2 OPEN (0/7).





### 2026-12-04 — real-branch projected-coordinate basis without a transported PowerBasis

For the finite-projected-bases consumer, the exact open algebraic obligation is to exhibit a basis of `R=End_Hdg(T(S₀))` as projected cycle witnesses. Conditional on the same-object VGS action `A` with `Aω=θω` on nonzero `ω∈H^{2,0}(S₀)`, the irreducible cubic proves `I,A,A²` independent and therefore `dim_ℚR≥3`. Conditional on the real Charles field fork, `R=ℚ(θ)` and `dim_ℚR=3`; so `{I,A,A²}` is a basis. The fixed cohomology adapter plus the single `(γ,γ)` action-compatibility instance identifies `Δ,γ,γ∘γ` with these projections.

This bypasses only the final consumer's need for an `RMField→EndField` algebra equivalence and transported `PowerBasis`; the frozen Attempt19 theorem still requires that stronger ABI. To use the existing uncompiled finite-projected-bases candidate, its exact `E` must instead be bound to this `R`. Still open: the real-fork hypotheses and same-fiber `ρ₅≤4`; the same selected S₀, VGS cycle transport, and Hodge-line eigenvalue; actual cycle-class/Künneth/Tate-twist/graph-convention maps; the 18 algebraic lifts; the full Hodge-target isomorphism; and the finite projected-bases candidate's Lean acceptance. No attempt or test was run. This is an ordinary conditional reduction, not fixed-S₀ proof evidence; Hodge-S2 remains OPEN (0/7).


### 2026-12-04 consumer boundary — NTT root parity does not yet fill Follow-up 473's saved pair type

The minimum NTT parity route lives on `K_src=AdjoinRoot runtimeN9Modulus`. Its finite root sum can be regrouped by `D7` fibers on that same field and represented by a same-field pair subtype. Follow-up 473's saved pair-count parity theorem is in the separate `certificateModulus` / canonical `GaloisField 5 9` presentation. The generic sum-by-fiber proof pattern is reusable, but the saved theorem itself is not yet an accepted NTT adapter. Required only if that exact downstream pair type is needed: prove a field/ring equivalence and show it preserves the `D7` map, displayed cubic, and pair predicate. Otherwise prove the generic finite-sum and pair-count identity directly on `K_src`. In either branch, the global N9 parity value and independent NTT scalar validation remain OPEN; no row table or old compile record closes them.


### 2026-12-04 reduced-GCD semantics — identity closed on paper, value remains open

The algebraic interpretation of the reduced resultant GCD is now explicit on `K_src`: its degree modulo 2 equals the weighted cubic root sum parity. The only singular parameter is `u=1`, since `disc(f_u)=u^3−1` and `K_src^×` has order not divisible by 3. At `u=1` the cubic has two distinct roots and the quotient resultant removes exactly the corresponding double zero. This closes the symbolic count interpretation as a paper derivation; it does not establish that the GCD degree is odd. The minimal value obligation remains either (a) prove `Σ_{u∈Im(D7)}(r(u) mod 2)=1` structurally, or (b) produce a source-bound checkable certificate that the reduced GCD degree is odd. No resultant, remainder, or GCD value exists in this record, and no Lean proof was run.


### 2026-12-04 linear-algebra encoding — no reduction in the open scalar yet

The reduced GCD degree is also the nullity of multiplication by `h=rem(P0(D7),T^q−T)` on `K_src[T]/(T^q−T)`, and the order of zero in that operator's characteristic polynomial. These are same-object identities via CRT. They provide a possible certificate language, but do not lower the obligation: proving the nullity odd still proves the same N9 parity bit. Attempt63's `d2_rec` operator is not this `h`; connecting those particular computations would require an exact polynomial/filter identity, currently absent. No compact rank certificate or characteristic polynomial value is available.


### 2026-12-04 certificate-size filter — dense Bezout and rank forms miss the 1/100 target

The stored row JSON baseline is 20,713,010 bytes, so the 1/100 exploration target is about 207,130 bytes. Existing fixed-width bounds show a dense remainder alone at 732,422 bytes (~28.28x reduction), and dense `r,G,A,B` at 2,929,688 bytes (~7.07x reduction), both excluding metadata and generation/check cost. They do not reach the target. A generic dense `q×q` multiplication matrix is worse; CRT diagonalization only reformulates the same invariant. A compact SLP/subresultant or structured rank witness may still help, but no concrete circuit, certificate, or verifier cost has been established. Prioritize a structural parity proof or an explicit compressed witness whose total stored bytes and verification work are both measured.




### 2026-12-04 — minimum support obligation after a fixed-S₀ cycle span

If the 21 actual codimension-two algebraic cycle classes span the exact `Hdg⁴(S₀×S₀,ℚ(2))` target, the support-form endpoint needs only the forward localization fact for those cycles: each class restricts to zero on the complement of its own closed algebraic support. Their finite union is closed, has dimension at most two, and by naturality kills the entire span on its complement. The required typed input is the selected-object list of cycles, the actual supports, and those 21 restriction identities.

Do not carry the reverse purity/Thom/Gysin implication as a premise of this direction. It is needed to recover algebraic cycles from a support-vanishing class when starting from the excision statement, but the current cycle-span route already supplies the algebraic cycles. This is only a reduction of the support-output adapter: cycle-span, full Hodge-target identity, and selected-`S₀` bindings remain open. The Hodge Labs external `EQUIVALENCE.md` records the forward implication at paper level; no fixed-object Lean adapter has been verified. No status promotion; Hodge-S2 remains OPEN (0/7).

### 2026-12-04 — NTT weighted parity does not require the image-orbit XOR

For the NTT route, the preimage root-sum parity and the same-field fiber partition are sufficient:
`Σ_t r(D₇(t)) = Σ_u w(u)r(u)`. Therefore `N9-ORBIT-XOR-IMAGE-XOR`—including odd orbit lengths and the paired `u=±2` exception cancellation—is not a premise of this route. Retain it only as a separate structural image-XOR alternative. The shortest recorded NTT route still depends on an independently justified parity for the producer's historical `P_fin`, exact source/output/formula binding, and the same-field `K_src` fiber identity. It does not bind the saved row subtotal `A9` or fixed-`S₀` Frobenius. The finite-fiber equation is an ordinary identity and has not been jointly formalized or rerun; Hodge-S2 remains OPEN (0/7).

### 2026-12-04 typed-carrier correction for NTT fiber regrouping

The saved fiberwise helper in Follow-up 473 is concretely over `GaloisField 5 9`; only its proof pattern is generic. The NTT root-sum statement is not currently typed in the graph as a proposition over `K_src=AdjoinRoot runtimeN9Modulus`. Therefore the row-table-free implication is: first establish the NTT odd root-sum bit on that exact K_src carrier (or give an explicit field transport preserving the displayed polynomial), then apply the K_src finite-fiber identity to obtain odd `Σ_u w(u)r(u)`. The sum identity itself needs no orbit-length or `u=±2` argument. The source-to-K_src producer remains OPEN, as does independent NTT output/algorithm validation; do not claim the typed NTT-to-weighted bridge is already closed.

### 2026-12-04 — one-bit NTT checker need not validate the Legendre table

The archived source's character array uses −1 by default, +1 for listed square indices, and 0 for code zero. Thus every nonzero code has odd value and zero has even value, regardless of whether its square classification is complete. The minimum parity splice needs only `character[c] mod 2 = 1[c≠0]`; it does not need primitive-element/Euler/Legendre correctness or the multiplicative-character identity. Under exact convolution semantics, division by `s=x+2` on the regular branch turns `a/s+u≠0` into the displayed cubic predicate `a+us≠0`; the singular `x=−2` branch contributes the odd q, matching `f_u(−2)=1`. This removes those character-theory obligations from a source-bound parity proof, but not the encoded field arithmetic, exact-convolution parity, or saved-output binding. The raw-character-sum Attempt19 branch remains stronger. No execution or Lean check.


## 2026-12-04 — N9 parity-only producer: direct fiber-bitset candidate

A direct O(q)-enumeration design dominates the tentative F₁₆ Fourier idea for the single parity bit. Its exact contract is `P_fin mod 2 = 1 + Z₉ mod 2`, with `Z₉=Σ_(x≠−2) m(−(x³+x+1)/(x+2))` and `m(u)=#{t:D₇(t)=u} mod 2`. The proof is the pointwise identity that each of q odd summands is nonzero except at the `m(−a/s)` root parameters, plus the separately evaluated singular x=−2 fiber.

Remaining minimum obligations before this becomes accepted arithmetic evidence:

1. Bind the coefficient-code enumeration bijectively to the exact K_src field operations used by the archived producer (or another explicitly named finite-field model).
2. Prove/verify the enumerated D₇ recurrence equals the intended polynomial on that carrier and that all q t-values and q−1 regular x-values are visited once.
3. Implement and independently check the parity-bitset producer, including exact rational-map evaluation for nonzero x+2; state output, runtime, peak memory, and any certificate size separately.
4. Compare the resulting bit with the historical even P_fin only as an independent arithmetic cross-check. A match is not itself a proof of implementation correctness or a selected-S₀ trace.
5. Keep the existing same-carrier N9 root-parity theorem, displayed-model point-count/Lefschetz route, and fixed-S₀ binding as separate downstream obligations.

No finite-field computation, implementation, test, or Lean check was performed. The F₁₆ transform, NTT/CRT semantics, and full quadratic-character signs are not obligations for this direct producer; the source-to-field and exhaustive-loop contracts remain.


## 2026-12-04 correction — bitset, weighted roots, and reduced GCD share one scalar

The candidate bitset sum, `Σ_t r(D₇(t))`, and the existing `K_src` reduced-GCD degree are representations of the same `Z₉ mod 2`, not three independent proof obligations. The bitset/GCD equality is finite-sum reindexing followed by the already-recorded singular-factor quotient/GCD identity. Keep one value obligation, with alternative producers/certificates. A direct K_src implementation needs a complete exact field enumeration; archived NTT code/output correspondence is needed only for a cross-check against its saved scalar, not for the direct identity itself. Still open: an accepted value for this one scalar, implementation/certificate verification, and all downstream model/trace/S₀ bindings. No value or Lean result was added.

### 2026-12-04 — value-bearing premise for the image-parity target

The image-root target `Σ_{u∈Im(D₇)} r(u) ≡ 1 (mod 2)` cannot follow from a fiber-regrouping identity alone. Its corrected NTT edge requires the typed statement that `Σ_t r(D₇(t))` is odd on `K_src`, plus the same-carrier identity to the weighted sum and the weighted-to-all-image parity identity. The latter needs only the D₇ weight classifier and the global `u=±2` pair cancellation. Orbit lengths are unnecessary unless the all-image sum is compressed to orbit representatives. The typed NTT value premise and its source/code binding remain OPEN; Hodge-S2 remains OPEN (0/7).


### 2026-12-04 — recompose the split zeta and nonsplit d2 branches

The two uses of “split” in the earlier records are not competing values. `S_plus=(#C_plus(F_(5^9))−8)/2` is the full split-discriminant contribution to `Z9`; the genus-2 zeta residues give `S_plus≡1 (mod 2)` on paper. `I9_sp` is only the exact-degree-9 orbit subtotal inside that branch. Its conditional evenness from `d1` is compatible with the odd full split sum because the degree-1 split value `u=0` contributes 3 (odd), while the degree-3 subtotal is even.

The complementary nonsplit contribution is `d2_rec mod 2` when the exact homogeneous-pullback/package binding is established; the recurrence identity records `d2_rec≡1+I9_ns`, including the low-degree correction. The D7 weight-four fibers `u=±2` vanish modulo two. Therefore, on the same field/rational-map family, `Z9≡S_plus+d2_rec≡1+d2_rec (mod 2)`. The total target `Z9` odd is thus equivalent to `d2_rec` even under these bindings. This is a genuine scalar-target contraction, not a value proof: `d2_rec` is unevaluated here, and its historical receipt/source binding and the common-family identity remain open. No computation, Lean, test, or status promotion.


### Erratum — deduplicate the split/nonsplit recomposition

A later graph inspection found that the preceding branch formula was already represented by `H-N9-SPLIT-NONSPLIT-JOIN` → `N9-SPLIT-NONSPLIT-I9-DECOMPOSITION`, with inputs `N9-DEGREE9-IMAGE-INTERSECTION-PARITY`, `N9-SPLIT-GENUS2-COUNT`, and `N9-RECURRENCE-NONSPLIT-GCD-BIT`. Its statement already records `I9≡Z9≡S_plus+d2_rec (mod 2)`. The briefly added duplicate node/edge was removed; use the existing route and do not count this as a new reduction. The unresolved `d2_rec` value and its recurrence/source bindings remain the next arithmetic obligation. No computation, Lean, or tests were run.


### 2026-12-04 — direct FU791-to-recurrence GCD degree route

A direct alternative to the Attempt63 filtered-root route is now recorded in the dependency graph. FU791's report-defined F₅ polynomial is the denominator-cleared Dickson recurrence; Attempt41's integral cleared recurrence has the same recurrence after coefficient reduction. If this is proved as an exact polynomial identity in F₅[X], and the G/Q/exponent inputs are bound to the same K=F_(5⁹) recurrence tuple, injective coefficient-map preservation of the monic three-input GCD degree gives d₂_FU791=d₂_rec directly. The route would avoid Attempt63's second-kind polynomial, pointwise predicate theorem, and split-squarefree root-count adapter for this one transfer.

This is a candidate proof-obligation contraction, not a verified theorem or a value computation. The coefficientwise cross-artifact identity, cast/map composition, exact Q and G bindings, and consumer tuple still need formal proof/readback. Relative Lean proof effort versus the existing root-predicate route is UNKNOWN. Composing the equality with historical Π/d₁ records remains conditional; no saved receipt was replayed, and no selected-S₀ trace/Hodge obligation is closed. No Lean, test, GCD, or external/shared write occurred. Hodge-S2 remains OPEN (0/7).




### 2026-12-04 exact-tuple recheck for the direct d₂ bridge

The FU791 report and Attempt41 Lean source were re-read in both the a separate research copy peer tree and the mounted [redacted]; each pair is byte-identical at the hashes recorded in the dependency graph. FU791 defines the three-input monic GCD over F₅[X] with `G=X^(5^9)-X`, `C_m=(X+2)^m(D_m(−N/(X+2))−2)`, and `Q=(X³−X+2)(X³+3X)`. Attempt41 defines the integral cleared recurrence `H₀=2`, `H₁=−N`, `H_(n+2)=−N H_(n+1)−(X+2)²H_n`, `Ctilde=H_m−2(X+2)^m`, and `Qtilde=N²−4(X+2)²`, with the same `m=279018`. The paper-level bindings are exact in shape: `Qtilde` reduces to FU791 Q in F₅, `G` maps to `X^(Nat.card K)-X` when `Nat.card K=5⁹`, and powers/monic GCD commute with the injective coefficient map.

This confirms the candidate's algebraic interface, not its formal proof. It also clarifies the tradeoff: direct GCD-map needs the stronger coefficientwise C-polynomial identity; the pointwise-root route needs its own all-root predicate and split-root-count adapters. No evidence currently establishes which has lower Lean proof/code cost. Both a separate research copy and [redacted] peer files remain read-only. No computation or Lean execution; Hodge-S2 remains OPEN (0/7).




### 2026-12-04 — coefficient-level proof skeleton and value boundary

The direct GCD bridge has a short ordinary-algebra proof in the rational function field `L=Frac(F₅[X])`. Put `A=X+2`, `N=X³+X+1`, `u=−N/A`; let `D₀=2`, `D₁=U`, `D_(n+2)=U D_(n+1)−D_n`; and define `H₀=2`, `H₁=−N`, `H_(n+2)=−N H_(n+1)−A²H_n`. Induction gives `H_n=A^n D_n(u)`: the step multiplies the Dickson recurrence by `A^(n+2)` and becomes `−N H_(n+1)−A²H_n`. Consequently `A^m(D_m(u)−2)=H_m−2A^m` in `L`; the right side is already a polynomial. This supplies a coefficient-level polynomial representative, rather than trying to infer polynomial equality from pointwise agreement on the finite field.

The remaining tuple steps are `N−2A=X³−X+2`, `N+2A=X³+3X`, hence `N²−4A²=Q` in F₅[X]; map `G=X^(5⁹)−X` using `Nat.card K=5⁹`; then apply injective `Polynomial.map` preservation of the monic triple-GCD degree. All of this remains a proof skeleton until the exact Lean declarations are connected. Attempt41's file has evaluation lemmas and the homogeneous recurrence, but it does not itself identify the FU791 report's named F₅ polynomial declaration.

Crucial value boundary: the Follow-up 791 report explicitly says no GCD was computed, both GCD degrees are UNKNOWN, and N9 arithmetic parity was not recomputed. The bridge equates symbolic degree expressions; it does not produce the missing value. Any composition with saved Π/d₁ remains conditional on their historical evidence and does not close selected-S₀ geometry. No Lean, test, or arithmetic computation occurred.




### Erratum — direct d₂ GCD route does not need `Nat.card K`

The earlier direct-route note listed `Nat.card K=5⁹` as a G input binding. That is unnecessary for this route: FU791 and the Attempt41 d₂ recurrence use the same literal exponent `5^9` in `G=X^(5^9)-X`, and Attempt41's field alias is exactly `GaloisField 5 9`. Under coefficient `Polynomial.map`, X, the literal power, subtraction, and constants map directly. The `Nat.card` theorem is needed for Attempt63's separately declared `qK=X^Nat.card(K)-X`, but this direct GCD-map route never uses `qK`. The current graph edge has been corrected accordingly. All other exact C/Q/map bindings remain open, and no degree or parity value was computed.




### 2026-12-04 — d₁ exact-value dependency reduced to one parity bit

The direct d₂ route needs only `d₁ mod 2`. Existing records give `S_plus=(#C_plus(F_(5⁹))−8)/2=d₁−1`; the paper-derived genus-2 zeta residues give `#C_plus(F_(5⁹))≡2 mod 4`, hence `S_plus` is odd and `d₁` is even. This supplies an alternate input to the saved FU791 parity relation without using the reported exact integer `d₁=979012`. The graph now has a parity-only node and an alternate hyperedge to the conditional I₉ consequence.

This is a dependency reduction, not a new verified value: the small-field counts and Newton recurrence are hand-derived, the same-Q branch identity is not machine-checked, and saved `Π=1` remains tied to historical verifier/row-certificate evidence. The exact cross-artifact d₂ polynomial identity and selected-S₀ geometry are still open. No calculation, Lean, test, or receipt replay occurred; Hodge-S2 remains OPEN (0/7).




### Erratum — remove total-N9 inputs from the split genus-2 branch

A graph audit found that the earlier `H-N9-SPLIT-COUNT-TO-GENUS2-ZETA` edge listed total `I9` and genus-9 curve point-count parity as inputs, even though `S_plus=(#C_plus(F_(5⁹))−8)/2` and the genus-2 zeta residue alone determine the split branch parity. This created an unnecessary dependency on the target being analyzed. The edge now depends only on the paper-derived genus-2 zeta residue node. Total `I9/N9` parity is needed only later to join split and nonsplit branches. Thus the d1 parity-only route is independent of the total N9 parity at the graph level, but still relies on hand-derived small-field counts and same-Q branch binding. No recount, Lean, or test was performed.




### Erratum — bind Newton recurrence to the curve model

A follow-up graph audit found a second circular edge: `H-N9-GENUS2-NEWTON-CONTRACTION` had taken the degree-9 split count as input to produce the genus-2 zeta residues, while the split-count edge already consumed those residues. The recorded derivation instead starts from the genus-2 curve model and its hand-derived F5/F25 point counts, then applies the Newton recurrence. The edge now takes `N9-U-DISCRIMINANT-GENUS2-CURVE` as its input. The split-count edge consumes the resulting zeta-residue node. This removes that direct cycle in the local dependency graph; it does not machine-verify the point counts, recurrence, same-Q binding, or N9 contribution. No computation, Lean run, or test was performed. Hodge-S2 remains OPEN (0/7).




### Dependency refinement — separate curve and small-field counts

The graph now records the hand-derived inputs `#C_plus(F5)=5` and `#C_plus(F25)=41` in a separate `N9-GENUS2-SMALL-FIELD-POINT-COUNTS` node. The Newton recurrence edge takes both that node and the specified curve-model node as inputs and produces the degree-9 zeta-residue node. This makes the dependency stages explicit: curve, small-field counts, Newton recurrence, then split-count parity. The counts and recurrence remain paper-derived and are not machine-replayed or formalized. No computation, Lean run, or test was performed; Hodge-S2 remains OPEN (0/7).




### Global N9 cycle audit — alternative routes remain unresolved

A static Tarjan SCC pass on the directed projection (each hyperedge input points to its output) found two cyclic strongly connected components, totaling 13 nodes. The corrected genus-2 zeta-residue/split-count pair is not cyclic. The remaining two components consist of conditional alternative routes: (i) curve-trace parity ↔ reciprocal-characteristic-polynomial/kappa ↔ pair-count parity, with N3/N9 source and model bindings open; (ii) arithmetic parity → d2 GCD bit → nonsplit residual → Dickson pair-count/curve route → arithmetic parity. These are not accepted proof cycles; none may close a node using that same target as its sole validation premise. Keep the routes conditional and separate until an independent input or an explicit route-specific node is supplied. Global DAG acyclicity is not established. The SCC result is structural only; no computation, Lean run, or test was performed. Hodge-S2 remains OPEN (0/7).




### Route separation — keep conditional producers off saved result nodes

A follow-up to the SCC audit showed that the two cycles were created by alternate conditional routes sharing nodes with saved arithmetic results. The proposed, uncomputed genus-9 curve-zeta route now outputs `N-ARITHMETIC-PARITY-CURVE-ZETA-CANDIDATE`, not the recorded `N-ARITHMETIC-PARITY`. Curve-side and optional kappa pair-count outputs now target `N-CERTIFICATE-PAIR-COUNT-ODD-CURVE-ROUTE-CANDIDATE`, not the saved arithmetic pair-count result. These candidate nodes are not accepted values and must be merged only after an independent value and exact same-object/statistic binding exist. This preserves the alternate proof routes without letting a target parity feed back into its own proposed derivation. No computation, Lean run, or test was performed.




### Readback — current projected graph is acyclic

After separating the conditional curve-route outputs into route-specific candidate nodes, a fresh Tarjan SCC check over all 390 nodes and 293 hyperedges found **zero cyclic strongly connected components**, zero cyclic nodes, and zero missing node references. This is structural acyclicity of the current input-to-output projection only. It does not establish any edge mathematically, instantiate the curve-zeta candidate, validate the historical arithmetic value, or close source/model bindings. Hodge-S2 remains OPEN (0/7); no computation, Lean, or test was run.




### Recursive reduction — remove numeric parity from the trace identity

The `H-CURVE-J2-TRACE` identity now depends on the genus-9 curve normalization/boundary contract and the named J[2] Frobenius action only. The recorded arithmetic parity value was removed as a premise: it is a possible independent instantiation of the common bit, not an assumption needed to prove that the point-count parity equals the trace. Exact same-curve and action binding remain open. This is a dependency reduction, not a new trace computation or proof; no Lean or test was run.




### Recursive reduction — derive d₂ parity from a single bit

The graph now exposes the source-recorded identity `A9 ≡ (d1−1)+d2_FU791 (mod 2)` as its own node. The d₂ elimination edge consumes saved `A9≡1`, this identity, and the genus-2 parity-only result `d1≡0`; therefore it derives `d2_FU791≡0` without relying on the exact reported integer `d1=979012` or evaluating the second GCD. This is conditional: the genus-2 point counts/Newton recurrence and same-Q identity are not machine-checked, and the saved A9 certificate must still be bound to the exact FU791 polynomial tuple. No arithmetic run, Lean, or test was performed.




### Type boundary — FU791 d₂ versus recurrence d₂

The graph now names `d2_FU791` as the triple-GCD degree in `F5[X]` and `d2_rec` as the recurrence-GCD degree over `K=F_(5^9)`. The one-bit elimination from `A9` and the genus-2 `d1` parity derives only `d2_FU791≡0`. The separate direct F5-to-K degree-transfer obligation is still required before this bit can be used as `d2_rec` in the split/nonsplit decomposition. The polynomial tuple and scalar-extension map remain open; no GCD value was computed.




### Erratum — keep certificate A9 distinct from FU791 Π

A readback caught an unsupported identification in the prior d₂ reduction: the source-recorded equation `Π ≡ (d1−1)+d2_FU791` is a relation for FU791's saved `Π`, while the certificate node `A9` is the weighted orbit statistic `Σ |O|·w(u)·r(u)`. This update removes the previous `A9≡(d1−1)+d2_FU791` node and its elimination edge. The valid conditional one-bit deduction instead uses the existing FU791 `Π=1` relation plus the genus-2 `d1≡0` route, yielding `d2_FU791≡0`. No direct `A9=Π` identification is assumed; the separate A9-to-I9/Pi route remains conditional. The d₂ field-transfer to `d2_rec` also remains open. No arithmetic run, Lean, or test was performed.




## 2026-12-04 recursive statistic bridge — A9 and FU791 Π

A source-level correction narrows the preceding “keep A9 distinct from Π” erratum. FU791 defines `Π = Σ_{u∈F_(5^9)} m(u)r(u) mod 2`. The saved N9 verifier sums `|O|·w(u_O)·r(u_O)` over canonical Frobenius image-orbit representatives. Under the common-input identification `w=m` and the same cubic `r`, this is the same sum regrouped by Frobenius orbits: both `m` and `r` are Frobenius-invariant, and the verifier’s witnessed, pairwise-disjoint orbits plus total weighted mass `q` cover every image fiber; outside the image `m=0`. For even `m`, the root count is irrelevant modulo two, matching the verifier’s zero contribution.

This is an ordinary definition-level/finite-sum identity, not a new computation or Lean result. The saved certificate’s `A9=1` can therefore feed FU791’s `Π` relation **conditionally** once the exact `q`, D7 map, preimage-count function, and cubic root-count function are bound across sources. The historical PASS/process contract is not freshly replayed. The earlier erratum remains valid in preventing an unqualified direct substitution; its wording that no A9/Π identification is assumed is superseded by this conditional bridge. With `d1` even, the composition gives `d2_FU791` even, but does not transfer the bit to `d2_rec`, evaluate a GCD, or bind the result to selected-S₀ Frobenius.

No tests, computation, Lean, or shared write occurred. Hodge-S2 remains OPEN (0/7).




### N9 minimal root-predicate adapter — reduced, still open

For the preferred pointwise/root-count route, the cross-source adapter no longer needs (a) coefficientwise equality of FU791 `C_279018` with Attempt41's cleared recurrence polynomial or (b) a coefficient-map equality `X^(5^9)−X = X^(Nat.card K)−X`. The remaining local obligations are:

1. Prove the FU791 and Attempt41 non-pole evaluations give the same Dickson value-two zero predicate over `K` after the exact `F5→K` cast.
2. Prove both cleared polynomials are nonzero at `x=−2`; FU791 follows from its monic leading term and even `m`, Attempt41 has a saved pole theorem.
3. Bind the pointwise identity `Q=N²−4A²` in characteristic five and the coefficient casts.
4. Use the exact saved Attempt3 theorem `thS7M2C5_filteredClearedRoot_iff_secondKindRoot` (historical source SHA `1270ce48…eff4335`): `(cEval x=0 ∧ qEval x^976562+1=0) ↔ hEval x=0` with indices 279018 and 139508. Here source `qEval` means the quadratic square-factor evaluation, not ambient `q_K=X^(Nat.card K)−X`. The theorem itself is historically kernel-verified; prove the missing FU791/Attempt41 values and Q predicates match its `cEval`/square-factor `qEval` fields after the exact cast.
5. Prove the F5-side root-universe fact for split-squarefree `G=X^(5^9)−X` over K.
6. Prove independently that recurrence-side `q=X^(Nat.card K)−X` is split squarefree with root set K, then compare the two degrees through the equal root-subset cardinalities. No polynomial equality `map(G)=q` is required for this route.

The Attempt3 theorem in item 4 is an accepted historical Lean fact; the newly required cross-source bindings and remaining items are not thereby proved. The generic `gcd_map` alternative still needs exact coefficient-polynomial bindings and may remain preferable if its composed adapter is shorter in the pinned Mathlib API. Neither route has evaluated a GCD or transferred a parity value in this update. The downstream same-Q/FU791 relation, saved certificate binding, and selected-S0 geometric connection remain separate.



### Current reduced cut — supersedes the earlier six-item breakdown

The previous checklist remains as history, but its separate non-pole predicate and pole-nonzero items can be combined into one stronger all-point value adapter. The current preferred obligations are:

1. Prove for every `x∈K=F_(5^9)` that the coefficient-mapped FU791 `C_279018` equals Attempt41's cleared recurrence polynomial on evaluation. Use the shared Dickson formula when `x≠−2` and the value 1 for both at `x=−2`. This is pointwise value equality, not coefficientwise polynomial equality.
2. Prove the mapped `Q` evaluation equals Attempt3's quadratic square-factor evaluation using `N−2A=X^3−X+2`, `N+2A=X^3+3X`, and the exact casts.
3. Compose these adapters with Attempt3's saved `thS7M2C5_filteredClearedRoot_iff_secondKindRoot`; remember its `qEval` is the square-factor polynomial, not `q_K=X^(Nat.card K)−X`.
4. Prove the F5-side `G=X^(5^9)−X` and recurrence-side `q_K=X^(Nat.card K)−X` each independently split squarefreely over K with root set K, then convert both GCD degrees to cardinalities and compare the equal subsets. Do not assert `map(G)=q_K`.

The value adapter, Q binding, and root-count lemmas are ordinary proof obligations and have not been added to Lean. Attempt3's theorem is historical kernel evidence only. This route has not evaluated either degree or transferred `d₂` parity; `d₂_FU791`, `d₂_rec`, the saved statistic binding, and the selected-S₀ geometric trace remain distinct downstream obligations. No calculation, GCD, Lean, or test ran.



### Optional recursive contraction — share the ambient root-universe lemma

The current four-obligation adapter still lists independent root-universe/degree steps for `G` and `q_K`. A potentially smaller formal route is to first establish `Nat.card (GaloisField 5 9)=5^9`, then prove `Polynomial.map (algebraMap (ZMod 5) K) (X^(5^9)−X)=X^(Nat.card K)−X` by polynomial-map laws. This would reduce the two ambient root-universe proofs to one split-squarefree/root-set-K theorem plus the already-required common-root degree transfer.

There is a source-only candidate at `[ローカルパス省略]` (`exact GaloisField.card 5 9 (by decide)`), SHA `[原本のハッシュは省略]`. Its saved audit says compilation did not complete. Until its proof is independently accepted, keep this contraction conditional and the existing two-root-universe plan as fallback. No Lean run or theorem status change occurred.



### 2026-12-04 correction — do not keep cardinality itself as an open premise

Attempt9's historically accepted generic helper proves the `GaloisField.card` pattern for every nonzero extension degree, including 9 (source SHA-256 `[原本のハッシュは省略]`; REPORT records exit 0, OLean, and no `sorryAx` in exported declarations). The standalone Attempt210 wrapper remains uncompiled, but it is not the only evidence for the cardinality fact. Treat `Nat.card (GaloisField 5 9)=5^9` as a directly dischargeable theorem premise, not an unresolved mathematical obligation.

The cheaper route is now: supply that equality with `GaloisField.card`; prove `map (X^(5^9)-X)=X^(Nat.card K)-X` by polynomial-map laws; reuse one split-squarefree root-universe theorem. Still OPEN: the N9-specific adapter and casts, common-root cardinality/GCD-degree proof, degree parity/value, saved-statistic bindings, and selected-S₀ geometric/Frobenius bridge. No Lean or test ran in this audit.




### 2026-12-04 — route-specific N9 obligation boundary

For the direct F5-to-K triple-GCD degree equality, the minimum open bindings are: (i) the exact polynomial identity between FU791's denominator-cleared `C_m` and Attempt41's `H_m−2A^m`, (ii) the F5-to-K coefficient-map composition, (iii) the Q factor identity, and (iv) application of injective `gcd_map` plus degree preservation. The nonsplit Dickson root-equivalence theorem is not a premise of this degree equality. It remains open/required only if the downstream consumer interprets that degree as the nonsplit image-orbit contribution. This pruning proves neither a GCD value nor the final N9 parity.

## N9 filtered-root adapter: pole value is not in the minimum dependency closure

For the FU791/Attempt41 pointwise root-set route, the exact third-GCD factor excludes `x=−2`: `Q(−2)=1` and `Q(−2)^976562+1=2≠0` in F₅. The minimum adapter therefore needs only non-pole C-value agreement, coefficient-map compatibility, and Q-to-Attempt3-square-factor binding. It does not need either source's C-value at the pole or all-point C-polynomial evaluation equality. The latter remains useful as an optional stronger adapter and for the independent coefficientwise GCD-map route. Remaining core: formalize the filtered conjunction adapter, transfer its root set to a GCD degree using the split-squarefree ambient polynomial, then bind the parity statistic and selected-S₀ Frobenius/geometry. All remain OPEN/UNKNOWN; no run or value evaluation occurred.



## N9 pointwise degree transfer — one ambient root-universe candidate

Preferred lower-obligation shape: (i) pointwise filtered-predicate adapter; (ii) injective coefficient-map preservation of the triple-gcd degree; (iii) `Nat.card K=5^9` and `map(X^(5^9)−X)=q_K`; (iv) one split-squarefree/root-set theorem for `q_K`; (v) common root set with `h_139508`. This avoids a separate split-squarefree degree transfer for `G`. Exact Lean instantiation and relative implementation cost remain UNKNOWN; the two-root-universe route remains a fallback. Neither route computes the GCD degree/parity or closes the saved-statistic/selected-S₀ bridge.




## 2026-12-04 route correction — row-free NTT input to the FU791 d₂ bit

The earlier “smallest plausible remaining N9 route” paragraph describes the conditional candidate-selector/Charles branch and should not be read as requiring A9 for every arithmetic parity path. A separate conditional splice now carries the NTT even `P_fin` bit to FU791: `Σ_t r(D₇(t)) = Σ_u m(u)r(u) = Π`, then `Π≡d₁−1+d₂_FU791` and the genus-2 input `d₁≡0` give `d₂_FU791≡0`. This avoids A9 and the 124,027-row certificate adapter for that d₂ implication.

This does **not** remove O-03 from the certificate-evidence inventory or make the NTT value an independent proof: the NTT scalar, source/output link, and algorithm remain historical/conditional; the FU791-to-recurrence `d₂_rec` transfer is still open; and the same-model/selected-S₀ Frobenius binding is untouched. Treat the NTT route as an alternative row-free arithmetic input whose evidence strength must be compared with the historical A9 contract, not as a promoted result or globally proven minimum core.




## 2026-12-04 16:40  — NTT × genus-2 zeta eliminates the nonsplit parity bit conditionally

The existing broad split/nonsplit relation records `I9 ≡ Z9 ≡ S_plus + d2_rec (mod 2)`. For the recurrence-bit consumer, the degree-nine orbit intersection `I9` is unnecessary: retain only the scalar subidentity

`Z9 ≡ S_plus + d2_rec (mod 2)`.

The NTT finite-fiber parity identity gives `P_fin ≡ 1 + Z9 (mod 2)`, so the historical even `P_fin` implies `Z9` odd, conditional on its exact source/output and displayed-cubic binding. The genus-2 zeta residue gives `S_plus ≡ 1 (mod 2)`. Substitution yields `1 ≡ 1 + d2_rec`, hence `d2_rec ≡ 0 (mod 2)`. This is a conditional algebraic implication, not a computed GCD value.

The narrow split/nonsplit identity partitions the weighted root statistic by the cubic discriminant: the nonzero-square branch is `S_plus`, the nonsquare branch with `D7(U(x))=2` is `d2_rec`, and the discriminant-zero values `U=±2` have Dickson weight 4 and vanish modulo two. Isolating this subidentity removes `N9-DEGREE9-IMAGE-INTERSECTION-PARITY` from the d2 consumer, and therefore avoids its exact-degree orbit intersection, low-degree `N3/S3`, and orbit-count inputs for this implication. It also bypasses the FU791 `Π` relation, exact `d1`, and the separate `d2_FU791=d2_rec` transfer.

**Carrier boundary.** The NTT root sum is bound to `K_src=AdjoinRoot runtimeN9Modulus`; the split/zeta and recurrence records use the `F_(5^9)` carrier. A coefficient-preserving field transport (or a polymorphic instantiation of the split identities on `K_src`) must preserve `D7`, `f_u`, `U(x)`, root counts, `S_plus`, and the recurrence-GCD root set. That composite has not been formalized. The saved NTT parity remains historical evidence, not independent algorithm verification. The new graph edge is conditional and does not promote `d2_rec` to a verified value. No Lean, test, or computation was run; Hodge-S2 remains OPEN (0/7).




### Erratum — 16:40 NTT/zeta entry is dependency-graph refinement only

The `Z9 ≡ S_plus+d2_rec` split/nonsplit identity and its conditional parity consequence already appear in the existing 2026-12-03 cross-route derivation. Do not count the 16:40 synchronization as a new lemma or new reduction. The graph now isolates the Z9-only subidentity from the broader `I9` orbit-intersection edge, which records the actual dependency refinement. The NTT source binding, common finite-field carrier, genus-2 zeta input, and recurrence tuple remain conditional/open; no value or Lean evidence was added.



### 2026-12-04 — N9 presentation transport is narrower than the current open label

The saved Lean bundle already proves the runtime modulus irreducible and constructs `K_src := AdjoinRoot runtimeN9Modulus ≃+* GaloisField 5 9`. Its source/OLean/tagged output and exit receipts pass the bundle's SHA manifest; the accepted tagged application exits 0 and has no `sorryAx`. Thus finite-field-isomorphism existence/cardinality is not a new open obligation. The carrier node remains OPEN only for the joint naturality of the split/zeta and recurrence statistics and for the separate historical NTT source/output-to-`K_src` binding.

Smallest candidate adapter: one theorem for an isomorphism `e : K_src ≃+* F₉`, with exact prime-field coefficient maps, showing that `D₇` fibers, cubic root counts, discriminant square classes, and the mapped recurrence gcd degree are preserved. That single naturality result transports `(Z₉,S_plus,d2_rec)` together. This is a paper proof outline only; the exact recurrence tuple and coefficient bindings have not been composed in Lean. The NTT source semantic edge and same-`S₀` geometry remain OPEN. No current Lean run, calculation, or test was performed; Hodge-S2 remains OPEN (0/7).




### N9 carrier refinement — branch-specific minimum

For the row-table-free NTT-only parity route, do not require the joint `(Z9,S_plus,d2_rec)` transport to `F_(5^9)`: instantiate the one-bit argument directly on the source-matching quotient field `K_src=AdjoinRoot runtimeN9Modulus`. Its minimum open adapter is the base-five code/quotient-representative bijection with addition, multiplication, `D7`, polynomial evaluation, exact convolution/CRT output-to-`P_fin` binding, and the nonzero-indicator parity contract. Correctness of the quadratic-character lookup table is unnecessary for this one-bit implication. Keep a separate carrier-naturalness obligation only when composing with the `F_(5^9)` split/zeta/recurrence branch; that splice must preserve the exact root-set, discriminant, and recurrence-GCD parity data. The full finite-character-sum semantic bridge remains optional for the stronger Attempt19 route. These are proof shapes, not Lean evidence; no NTT/GCD value or HODGE status changes.




### N9 NTT lookup arithmetic — compact conditional certificate interface

For the NTT-only route, the source's base-five code can be mapped to degree-<9 representatives of the exact `K_src` modulus. The multiplication-table proof need not enumerate all `q²` pairs: establish that `_mul_scalar` is quotient multiplication, the saved code `5` represents `X` and is primitive of order `q−1`, and `exp`/`log` are the generated power sequence and its inverse on nonzero codes. These imply the optimized log/exp product rule. A short primitive-root certificate would record the factorization of `q−1` and nonidentity powers at its distinct prime divisors. The saved JSON records generator code `5` but not this certificate, so primitive status remains OPEN. This only addresses arithmetic-table semantics; NTT/CRT correctness and `P_fin` source/output binding remain separate. No computation or formal proof was performed.




### N9 NTT primitive order — remaining finite certificate

Given `K_src` of cardinality `q=5^9` and nonzero generator `X`, Lagrange gives `ord(X) | q−1`. Since `q−1=2²·19·31·829`, exact order `q−1` is equivalent to four nonidentity power checks at exponents `976562`, `102796`, `63004`, and `2356`. The saved output records generator code `5` but not these residues; primitive status remains OPEN. This is the minimal certificate needed by the log/exp arithmetic adapter before the table multiplication rule follows.




### N9 NTT primitive/order guard — historical execution evidence refinement

The saved JSON omits the four residues, but the manifest-asserted archived source explicitly checks all distinct prime-divisor powers in `_find_primitive_element`, then checks the generated `exp` cycle has no early repeat and covers all `q−1` nonzero codes. The primary N9 session record reports exit 0 and `primitive_element=5`; the contemporaneous replay report/manifest bind source hash `[原本のハッシュは省略]` and output hash `[原本のハッシュは省略]`. Therefore the historical run is evidence that those program guards returned successfully, conditional on that report/manifest source binding.

This is not a retained four-residue certificate, independent recomputation, or Lean proof. The primary session argv names a relative internal workspace source path and does not embed the digest. The exact temporary JSON from `[ローカルパス省略]` is no longer present; the primary record directly exposes the result tuple, while the full temporary-file hash comparison is a contemporaneous report assertion. The exact quotient-code arithmetic proof, NTT/CRT-to-`P_fin` parity witness, and geometric Frobenius binding remain open. No new execution occurred.




## 2026-12-04 — Manual review of the finite-projected-span candidate and Attempt19 readback

Read `lean-artifacts/2026-12-04-min-finite-projected-span/candidate-no-run/source/FiniteProjectedCycleSpan.lean` (SHA-256 `[原本のハッシュは省略]`) without invoking Lean. The first statement is the exact coordinate split: once every `l : L` has a cycle mapping to `(l,0)`, surjectivity of `cl : Cycle →ₗ[ℚ] L × E` is equivalent to surjectivity of its `E` projection. For the reverse direction, lift `e`, then use the zero-`E` lift of `l - (cl cE).1` to correct the first coordinate. The finite-basis statement is the same construction with coordinates in bases of `L` and `E`; the `E` witnesses may have arbitrary `L` coordinates. This is a valid ordinary linear-algebra proof on the declared types, subject to compilation still being unverified.

Read back the immutable Attempt19 source and receipt at `lean-artifacts/2026-11-02/hodge-cycle-span-interface/attempt19`. Recomputed all six `SHA256SUMS` entries; all matched. The saved `RUN.txt` records Lean 4.35.0, exit 0, and the theorem `cycleClass_surjective_of_kunneth_products_and_cubic_RM` with axioms `[propext, Classical.choice, Quot.sound]`; the saved compile log includes that theorem name and has no `sorryAx` string. This remains historical conditional evidence for Attempt19's stronger interface; it is not evidence that the new source candidate compiles or that any selected-`S₀` input has been supplied.

**Recursive reduction recorded.** The finite-projected-span consumer avoids the Attempt19 conclusion's `EndField` ring operations, action map, universal `hsecond`, abstract `compose`, all-pairs `h_compose`, and `PowerBasis` requirement. It still requires the 18 actual algebraic Künneth lifts, a basis of the actual transcendental coordinate space, projected cycle witnesses spanning that space, and the same-object `S₀×S₀` Hodge/Künneth/cycle-class identification. In the real-cubic branch, the three projections can be supplied by `Δ, γ, γ∘γ` with one `(γ,γ)` action-composition instance, or by `Δ, γ, Z₂` with the direct θ²-cycle transport; these are alternative upstream routes, and neither is proved by the abstract span lemma. The next decisive mathematical interface is therefore the actual fixed-`S₀` projected cycle-class map and its identification with `End_Hdg(T(S₀))`, not another abstract finite-dimensional span theorem.

No Lean compilation, tests, build, numerical computation, or external write was performed. The new candidate remains uncompiled and unaccepted; the saved Attempt19 result remains attempt-specific. Hodge-S2 remains OPEN (0/7).



## 2026-12-04 d1 Lean-reuse boundary from Attempt63

Reusable historical fact: Attempt63 source/report/compile receipt are identified by source SHA [原本のハッシュは省略] and report SHA [原本のハッシュは省略]. Its source proves the GaloisField 5 9 cardinal exponent polynomial's root/split/separable facts and Nat.card K=5^9; the artifact's 10 manifest entries verified from its declared Science root, saved exit is 0, Lean is 4.35.0, and stored #print axioms output is [propext, Classical.choice, Quot.sound] for listed theorems. Historical artifact only, not recompiled.

Still open for d1: prove the coefficient-map identity for X^(5^9)-X; transport the F5 GCD degree by injective-map naturality; count roots of the resulting divisor of qK; establish the genus-2 point-count identity and pole subtraction. Attempt63's generic filtered-degree theorem is package-scoped to its d2 polynomials and is not evidence for these d1 obligations. No new Lean or arithmetic run occurred.



## 2026-12-04 reduction — scalar-only incidence transport for the hybrid route

For the fused `P_fin≡d2_rec` consumer, the field-model seam can be narrowed
from joint transport of `(Z9,S_plus,d2_rec)` to one equality of total incidence
cardinalities. Under the saved `e:K_src≃+*F_(5^9)`, prime-field coefficient
compatibility makes `e×e` a bijection of the displayed-cubic zero-pair sets.
Finite-fiber regrouping on F_(5^9) identifies the target cardinality with
`Z9=Σ_u w(u)r(u)`. Then the already stated split/zeta identity is applied on
that canonical carrier. The route therefore avoids transporting each fiber,
`S_plus`, or the recurrence GCD across `e`.

This is a smaller proof obligation, not closed evidence: the exact coefficient
identity, subtype equivalence and finite-cardinality equality have not been
formalized. The NTT source/output binding, historical scalar parity, canonical
split/zeta/recurrence inputs and selected-S0 geometry remain open. No Lean,
test, computation, or status promotion occurred.



## 2026-12-04 route comparison — one d₂ bit, two evidence contracts

The A9 and NTT routes meet at the same parity target but are not presently interchangeable evidence. A9→Π→d₂_FU791 uses the saved orbit certificate, common-statistic binding, FU791 identity, and d₁ parity; the direct F₅-to-K GCD-degree bridge is then needed to reach d₂_rec. This retains the historical 124,027-row coverage contract. The NTT splice reaches d₂_rec directly and avoids that row adapter, but requires accepted NTT source/output semantics and the exact scalar carrier/polynomial binding. Neither path evaluates a new GCD or closes selected-S₀ geometry.

Thus “row-table-free” describes Route B's dependency shape, not stronger evidence or a proven lower total cost. The next reduction should compare the concrete unresolved adapters (A9 common-statistic binding plus direct GCD transport versus NTT parity-source binding plus incidence-carrier identity) and work on the smaller independently checkable interface. Both remain conditional; Hodge-S2 stays OPEN (0/7).



## 2026-12-04 — explicit certificate/NTT cross-check at `A9`

A sharper route join is `A9 = Π = Z9 (mod 2)` under common `q,D₇,m,r` and complete orbit/fiber coverage, while the NTT parity formula and scalar carrier transport give `P_fin ≡ 1 + Z9 (mod 2)`. Thus the combined conditional identity is `P_fin ≡ 1 + A9 (mod 2)`. This is useful as a consistency theorem: it states exactly how the two producers should relate if their source bindings are correct. It is not an independent replay, and one saved scalar cannot authenticate the other.

Added graph node `N9-CERTIFICATE-NTT-PFIN-A9-PARITY-CROSSCHECK` and hyperedge `H-N9-CERTIFICATE-NTT-PFIN-TO-A9-CROSSCHECK`. The edge retains the certificate's orbit-coverage obligation and NTT's implementation/source-output and carrier obligations. Hodge-S2 remains OPEN (0/7); no calculation, Lean, test, or source replay occurred.



## 2026-12-04 — quantify the N9 payload-reduction target

Read-only inspection of `n9-global-arithmetic-parity-certificate-v3-independent.json` found 124,027 records, `total_weighted_mass=1,953,125`, `subtotal_parity=1`, `global_surface_claim=false`, size 20,713,010 bytes, SHA-256 `[原本のハッシュは省略]`. The file itself labels the arithmetic scope; it does not establish the geometric bridge.

The existing q-bit D7 fiber-parity candidate has estimated payload `ceil(5^9/8)=244,141` bytes, a 84.84-fold reduction against this JSON baseline (about 1.18% of the baseline). It therefore improves the data size substantially but misses the stated 1/100 target: that threshold is 207,130 bytes, requiring at least 37,011 bytes of additional savings before headers or verification data. The alternative generic 3-bit-per-coefficient remainder bound is 732,422 bytes (28.28-fold reduction), also above target. These are representation estimates, not built artifacts; compression, verifier soundness, runtime and peak memory remain unmeasured.

Next reduction candidate: determine whether the fiber-parity bitmap has a verifiable structured/compressed representation below 207,130 bytes without retaining orbit rows, or whether that target must be revised as an exploration target. Do not claim the 1/100 objective met from the bit-count alone. No computation, Lean, tests, or status change occurred.



## 2026-12-04 — deterministic 15,503-byte orbit-parity ABI candidate

The existing weight-free parity reduction says the global weighted contribution can be recovered from the XOR of root-parity bits over smooth odd-weight image orbits: the `u=1` singular bit is zero, and the `u=±2` bits are both one and cancel. There are 124,027 image Frobenius orbits; omitting those three singleton rows leaves 124,024 bits. Define each orbit representative as the least integer code of its polynomial-basis coefficient vector under Frobenius, using the saved little-endian basis modulo `X^9+X^4+4` over F5 (`[4,0,0,0,1,0,0,0,0,1]`), then sort representatives by that code, and pack one root-parity bit per row. This gives `ceil(124,024/8)=15,503` payload bytes without storing representative codes, orbit lengths, D7 weights, root counts, witnesses, or mass fields.

Against the actual saved JSON certificate size 20,713,010 bytes, the raw payload estimate is about 1,336 times smaller and below the 1/100 ceiling of 207,130 bytes, with roughly 191,627 bytes of metadata headroom. This is an encoding proposal only: no bitstream exists, and a checker must independently reproduce the canonical complete orbit order and verify every bit against the cubic. The bit count and saved A9 value do not establish that check or any geometric statement.

Added graph node `N9-CANONICAL-PACKED-ORBIT-PARITY-CERTIFICATE-ABI` and edge `H-N9-CANONICAL-PACKED-ORBIT-PARITY-ABI`. No computation, test, Lean run, or status promotion occurred.



## 2026-12-04 — each packed row is a cubic irreducibility bit

The saved Follow-up 486 Lean source contains `cubicRootCount_mod_two_eq_reducibilityBit`: on `GaloisField 5 9`, distinct-root parity is the bit `(u ≠ 1 ∧ ¬ Irreducible(f_u))`; the singular `u=1` fiber has two distinct roots and bit zero. For the proposed packed ABI, all three exceptional singleton rows are omitted, so each stored smooth-row bit can be verified by a cubic irreducibility predicate. Exact root counts and root witnesses need not be serialized.

Static artifact readback: source SHA-256 `[原本のハッシュは省略]` matches its saved manifest; saved exit code is `0`, and the saved axiom output for the bit theorem lists only `propext`, `Classical.choice`, and `Quot.sound`. This is historical saved Lean evidence, not a current rebuild or a global certificate proof. The theorem is stated on `GaloisField 5 9`, whereas packed-row order is defined through the certificate's `AdjoinRoot` polynomial basis modulo `X^9+X^4+4`. An exact field equivalence preserving the prime-field polynomial coefficients and an orbit-row binding are still required.

The graph now records the per-bit reduction and this representation seam. No Lean build, test, computation, or status change occurred.




## 2026-12-04 correction — N9 field-model seam

The prior packed-bit obligation overstated the remaining field-model gap. Saved
Follow-ups 378/418/461 already define the exact `X^9+X^4+4` polynomial basis,
its quotient-to-`GaloisField 5 9` equivalence, and evaluation of little-endian
row coefficients through that equivalence. Keep this as historical saved Lean
evidence, not a fresh build. The remaining open adapter is JSON/packed-bit
serialization: bind actual row representatives and bit positions to the Lean
row decoder and per-row cubic irreducibility predicate, and verify complete
canonical orbit enumeration.



## 2026-12-04 — real-branch projected basis can use one VGS action

After the real field fork identifies `E=End_Hdg(T(S₀))` with the cubic field,
the same Hodge-line-derived minimal polynomial makes `I,A,A²` a basis of E.
The graph now feeds this into the existing fixed-object cycle-basis edge:
`Δ`, `γ`, and `γ∘γ` realize those three actions, subject to the same-object
cycle-class/Künneth binding and one `(γ,γ)` composition/action identity. This
removes the separately transported `θ²` cycle / independent `A₂` eigenvalue
from this real-branch route. It does not remove the need for an algebraic
third cycle, nor close the fixed-object adapter, 18 algebraic lifts, or final
target identification. Conditional paper-level dependency reduction only;
no Lean/test/computation or status promotion.



### LV.361–363 proposal audit (2026-12-04)

These proposals are already represented by existing graph nodes; do not count
them as new completed obligations. The LV.361 eigenline argument is
conditionally correct: if the same nonzero `ω` has `A₁ω=cω` and an algebraic
`A₂` satisfies `A₂ω=(c²−2)ω`, irreducibility of `X³+X²−2X−1` proves
`{I,A₁,A₂}` independent without a global equation `A₂=A₁²−2I`. But the
direct `A₂` cycle/eigenvalue is the already-recorded optional transported-θ²
route, whose quotient/resolution and fixed-`S₀` projection remain open. The
preferred `γ∘γ` route instead pays one same-object composition instance and
avoids that extra transported cycle.

LV.362's `Z_D` has dimension at most two only after the common affine chart,
fixed equation coefficients, and finite monic projection are bound to the
selected `S₀`; containment of the relevant VGS supports is separate. LV.363's
four union terms compress notation, not necessarily irreducible components or
proof work. The existing finite union of actual supports is the smaller
geometric-coniveau obligation and dominates `D_*` unless a named consumer
needs that structured support. No Lean/test/build/computation or status change.

### Forward support output uses only localization (2026-12-04)

For `D=⋃ supp(Cᵢ)`, the minimal support-output premises are the exact
fixed-`S₀` cycle-class span and the one-way restriction vanishing for each
actual cycle outside its closed support. The finite-union argument needs no
reverse supported-class-to-cycle implication. Use graph edge
`H-S0-CYCLECLASS-SPAN-TO-COMMON-SUPPORT-FORWARD` with
`N-S0-CYCLECLASS-FORWARD-LOCALIZATION-ONLY`. The broader
`H-S0-FINITE-CYCLE-SUPPORT-EXCISION` /
`N-S0-CYCLE-CLASS-RESTRICTION-SUPPORT-ADAPTER` remains an optional interface
for consumers requiring the full bidirectional Hodge Labs comparison. The
fixed-`S₀` span and support map bindings remain open.

### Fixed-target cycle-class surjectivity uses projected image, not 21 exact coordinates

The no-run source candidate `FiniteProjectedCycleSpan.lean` (SHA-256
`[原本のハッシュは省略]`)
states a generic theorem for `cl : Cycle →ₗ[ℚ] L × E`: exact lifts of a basis
of `L` into `(l,0)`, plus cycles whose second projections form a basis of `E`,
imply surjectivity. The latter cycles can have arbitrary first coordinates;
subtract them using the `L×{0}` lifts. Its companion equivalence reduces
surjectivity to the second-coordinate projection once the entire first block
lifts.

This corrects the stronger wording of the fixed-`S₀` surjectivity node. The
finite-projected candidate is uncompiled, unaccepted, and not Lean evidence.
Attempt19's saved `cl` target has the same abstract product shape
`KunnethAlgebraicPart A × EndField` (source SHA-256
`[原本のハッシュは省略]`), but
its theorem imposes stronger ring/action/composition hypotheses and remains
conditional. The adapter to the actual `CH²(S₀×S₀)ℚ` cycle map and exact full
Hodge target is still open, as are the same-object 18 lifts and projected
VGS basis coordinates.

The direct θ² route is now connected as a genuine alternate producer for the
same finite-projected-span consumer: use `Δ`, `γ`, and the transported direct
`Z₂` with projections `1,θ,θ²`. Its exact graph edge is
`H-S0-DIRECT-THETA2-FINITE-PROJECTED-SPAN-TO-CYCLECLASS-SURJECTIVITY`.
This avoids the one `(γ,γ)` composition/action instance, but introduces the
VGS quotient/resolution and fixed-`S₀` direct-cycle transport chain. The γ²
route and direct-Z₂ route share the 18 algebraic lifts, real-branch field
basis, same-object projection map, and full target identification. Keep both
conditional; the existing evidence favors γ² on geometric bookkeeping, not
on a measured total proof-cost comparison.

The direct basis producer is explicitly bound by
`H-S0-DIRECT-THETA2-PROJECTED-BASIS`: it requires the one-generator basis,
fixed-object action map, the transported same-`S₀` VGS `γ`, and the direct
`Z₂` projected coordinate. This closes a graph-typing omission only; the
inputs themselves remain conditional/open.

### 2026-12-04 — conditional Frobenius-orientation contraction for J(C)[2]

For a nondegenerate alternating form with matrix `J` over `F₂`, a symplectic
matrix `M` obeys `M⁻¹=J⁻¹MᵀJ`; therefore `tr(M⁻¹)=tr(M)`. Arithmetic and
geometric Frobenius are inverse actions, so their trace parities agree on the
same symplectic `J(C)[2]` representation. This removes only the need to pick
one inverse convention for the parity scalar. It does not supply an action
matrix, trace value, exact curve/normalization/boundary binding, or a
same-carrier identification with K3 `H²` or the selected `S₀`.

The independently reviewed local elliptic identity is valid on smooth
degree-nine cubic fibers; the full-support correction still depends on the
source-bound singular parameter `u=1`, `w(1)=7`, `r(1)=2`, and the smooth
weight total `q−7`. The nonsplit-only aggregate equals the global trace only
after adding `I₉,sp`; its vanishing is conditional on the separate
`d₁`/FU792 premise. Since the primary N9 one-bit surface route already goes
from historical even `P_fin` through the odd boundary count to full `H²`
trace, the J[2] route is an alternate producer/comparison route, not the
minimum remaining surface-parity obligation. The remaining primary blockers
are NTT source/output correctness and exact displayed-model/fixed-`S₀`
bindings. No computation, Lean, tests, or status change; Hodge-S2 remains
OPEN (0/7).


### N9 parity route: NTT internals are avoidable only with an independent Z9 proof

The archived source formula reduces directly to `P_fin ≡ 1+Z9 (mod 2)` by
mod-two cancellation of the regular convolution's constant multiplicity term
and the explicit `x=-2` contribution. Thus exact NTT/CRT reconstruction and
the full integer point count are not intrinsic proof obligations when a
separate route proves the weighted root parity `Z9`. Conversely, if the saved
`P_fin` is used to produce the bit, those implementation/output bindings
remain. The alternative route still owes the exact D7 incidence curve, its
normalization and boundary convention, Frobenius action/trace binding, and
identification with the displayed K3 and selected S0. No one-bit value is
proved by this cancellation alone.


### N9 minimum compiled consumer contract (Follow-up 501)

The saved Follow-up 501 theorem shows the minimum per-row data can be parity
bits: `rowWeight * rowRoots` need only match the formal weighted contribution
modulo two, and the complete orbit-row weighted subtotal must be odd. But it
also requires a finite row type whose sigma of orbit positions is equivalent
to the full nonzero D7-fiber support, a Frobenius position law, and contribution
invariance. A 124,024-bit root payload does not discharge these enumeration,
coverage, ordering, or subtotal binders. The exact missing interface is an
accepted adapter from the actual row/packed representation to those binders.

Follow-up 473 and 486 supply saved compiled canonical-field pair-count and
local root-parity identities; Follow-up 478/501 supply saved compiled generic
row consumers. Follow-up 477's separate attempt has saved exit 1, a deep-recursion
error at line 27, and no OLean, so it is not usable compiled evidence (and is
not needed for the 501 path). All are historical artifacts, not rebuilt here.
The exact row adapter and odd subtotal remain OPEN.


### Certificate digest readback correction

The earlier reconstruction included a one-character transposition in the v3
certificate JSON digest (`...fdf4ad954...`). The file at the verifier result
path and its attempt89/source copy are both 20,713,010 bytes and currently
match SHA-256
`[原本のハッシュは省略]`. This is
a provenance correction only; the verifier was not rerun and the JSON-to-Lean
row adapter remains open.


### Compact N9 data: retain row witnesses or prove coverage anew

The verifier source recomputes orbit length, exact weight, singularity, cubic
root count and row parity from a canonical image representative `u` and a
preimage witness `t`. A hybrid `(u,t)` stream needs 42 bits per row (stored in
six aligned bytes), or 744,162 raw bytes for the reported 124,027 rows: about
27.8x smaller than the JSON while retaining the existing witness plus weighted
mass coverage strategy. The 15,503-byte bit-only proposal is about 1,336x
smaller but discards these witnesses and row coverage. It requires complete
representative regeneration/order or an independently checked coverage proof.
Neither encoding is implemented. Both still need a Lean decoder/adapter into
Follow-up 501's complete orbit-support and odd-subtotal binders.


### Existing Lean reductions for row payload fields

Saved Follow-up 456 proves the exact D7 fiber weight classification from an
image witness: weight 4 at zero discriminant (`u=±2`), weight 1 at nonzero
square discriminant, and weight 7 at nonsquare discriminant. Saved Follow-up
486 identifies cubic-root parity with a reducibility bit, setting the singular
`u=1` bit to zero. Both artifacts have saved exit 0 and OLean; neither was
rebuilt in this audit. These lemmas let a parity-only adapter derive exact
weights for coverage and replace root counts by bits. They do not bind all
124027 certificate rows, establish the complete support encoding or canonical
positions, validate a packed payload, or prove its XOR is odd.


### 2026-12-04 — minimal typed lift of the 124,024-bit payload into Follow-up 501

The 15,503-byte payload is only a value vector, not a valid `R` for Follow-up
501. Its 124,024 positions omit the three singleton parameters `u=1,2,-2`,
whereas the theorem's `encode` must cover all nonzero D7-fiber support. The
minimal adapter therefore needs a separately constructed 124,027-row orbit
family (or a proof of an equivalent finite family), with an explicit
partition into the three exceptional singleton rows and the 124,024 smooth
rows. The payload supplies bits only on the latter subset.

At the theorem boundary, the required shape remains exactly:

```lean
R : Type*                         -- finite; intended size 124027
length : R → ℕ                    -- each length is 1, 3, or 9
representative : R → F9
encode : (Σ i : R, Fin (length i)) ≃
  {u : F9 // d7FiberWeight u ≠ 0}
step : F9 → F9
hPosition : ∀ i j,
  (encode ⟨i,j⟩).val = iterateMap step j.val (representative i)
hStep : ∀ u, fintypeContribution (step u) = fintypeContribution u
rowWeight rowRoots : R → ℕ
hRowBindingModTwo : ∀ i,
  rowWeight i * rowRoots i ≡ fintypeContribution (representative i) [MOD 2]
hSubtotal : (∑ i, length i * (rowWeight i * rowRoots i)) % 2 = 1
```

For each smooth row `i`, bind `rowRoots i % 2` to its payload bit
`n9ReducibilityBit (representative i)`; Follow-up 486 supplies the saved
pointwise identity from cubic-root-count parity to that bit. Follow-up 456
derives the exact fiber weight from an image witness, so the adapter need not
serialize an independent weight field. Follow-up 495 removes the odd orbit
length factor modulo two. For exceptional rows the row values must still
discharge `hRowBindingModTwo`: `u=1` has weight 7 and cubic root count 2, hence
zero contribution parity; `u=±2` have weight 4, hence zero contribution
parity regardless of the root count. These rows can be discharged by local
classification lemmas, not by inventing payload bits for omitted positions.

The odd-subtotal binder then reduces to the XOR of the 124,024 smooth-row
bits, because every orbit length is odd and all three exceptional row
contributions are even. This conclusion is conditional on proving the
payload-to-row index map and its exact ordering. The current candidate ABI
uses lexicographically sorted ascending-degree coefficient tuples for the
verifier-canonical representatives; the earlier least-base-five-code order
was corrected because the two orders need not agree. Bit-in-byte orientation
and final-byte padding also remain unspecified.

Thus the minimum proof inputs divide into two packages: (A) a coverage
package proving the finite orbit family, exceptional partition, disjoint
exhaustive support equivalence, and Frobenius position law; (B) a parity
package proving every smooth payload bit's representative binding and the
XOR value 1, plus the three local zero-contribution cases. Only then can the
saved Follow-up 501 theorem be applied. Neither package currently exists as an
accepted composition. This is a typed interface derivation from saved source
statements, not a Lean edit or run; Hodge-S2 remains OPEN (0/7).


### Follow-up: the existing contribution field is a candidate bit source, not new evidence

The saved JSON already stores one `parity_contribution` per record. Static
inspection of `global_parity_verifier.py` shows the verifier checks it against
`(orbit_length * preimage_weight * rational_root_count) mod 2`, with the
even-weight `null` convention contributing zero. On the smooth nonexceptional
rows, Follow-up 456 gives odd weight and the orbit length is odd; therefore
that stored contribution bit equals the root-parity/reducibility bit used by
the 124,024-bit proposal. A future projection can read that field, omit the
three `u=1,±2` singleton rows, and sort by the corrected coefficient-tuple
order; it need not recalculate cubic roots to form the bytes.

This is a reduction in *payload production work*, not in verification or proof
obligation: the projection has not been generated, the JSON field is not trusted
without checking its row formula, and this observation supplies neither the
complete row-to-F9 equivalence nor the Lean binding/XOR proof. The saved
`subtotal_parity=1` remains a historical certificate claim, not a fresh XOR
result. Static source and saved-file inspection only.


### 2026-12-04 — minimum row fields after projecting the saved contribution bit

For a smooth orbit row, the certificate's stored `parity_contribution` equals
`n9ReducibilityBit u` once (a) `u` is bound to the canonical `F9` element,
(b) orbit length is one of 1/3/9, (c) a D7 preimage witness binds the image,
and (d) Follow-up 456 classifies the weight as odd. Follow-up 486 then
identifies cubic-root-count parity with the reducibility bit. The exact root
count and the JSON `singular` boolean are consequently unnecessary inputs to
the **smooth-row parity consumer**. The row's representative `u` remains
necessary for both the orbit and the bit binding; orbit length remains needed
for `encode` and its position equation; an image witness remains a compact
way to establish membership and derive the weight.

Candidate minimum row record for the retained witness/mass route:

```text
(u_code, preimage_witness_code, orbit_length, stored_contribution_bit)
```

The `preimage_weight`, `rational_root_count`, and `singular` fields may be
recomputed or derived, rather than serialized, provided the Lean adapter proves
the same D7 classifier and binds the stored bit to the smooth-row reducibility
bit. For `u=1,±2`, omit the bit and use local exceptional proofs: `u=1` gives
`7*2 ≡ 0`, and `u=±2` give even D7 weight 4. The old two-field `(u,t)`
hybrid already preserves coverage witnesses, but it still must either derive
the contribution bit or retain that one-bit field; omitting both witnesses and
row identity is not justified by the 124,024-bit stream alone.

There are two coverage designs, not yet compared by proof cost: (1) retain the
preimage witness per orbit row, prove canonicality/disjointness, and use the
weighted-mass argument to establish complete support; (2) enumerate and bind
all canonical representatives in Lean and prove the support equivalence
directly, potentially removing serialized witnesses. Either design must still
construct Follow-up 501's `encode`, position law, contribution invariance,
pointwise congruence, and odd subtotal. This is a candidate input-schema
reduction, not an implemented codec or an established minimum among all
possible certificates.


### Corrected combined ABI: do not duplicate the per-row bit

The prior candidate row tuple `(u,t,orbit_length,stored_contribution_bit)` is a
field-minimum view when there is no separate parity vector. It must not be
combined literally with the 124,024-bit payload, since that stores the same
smooth-row bit twice. For the combined compressed candidate, use a 124,027-row
identity/witness stream `(u_code,t_code)` and one separate 124,024-bit vector
indexed by the smooth rows in the canonical lexicographic coefficient-tuple
order. Derive each row's orbit length from the representative's Frobenius
minimal period using the saved Follow-up 461 bridge; derive its D7 weight from
`D7(t)=u` using Follow-up 456. The three exceptional rows remain in the full
identity stream for coverage but are omitted from the parity vector and
discharged locally.

Under the candidate fixed-width encoding, each field element code is below
`5^9 < 2^21`, so `(u,t)` costs six aligned bytes per orbit row, plus 15,503
bytes for the parity vector: 759,665 raw bytes before headers, padding rules,
or metadata. This estimate is not a generated ABI and does not meet the 1/100
size target against the JSON. It preserves row identity and witness/mass
coverage while removing serialized length, weight, root count, singular flag,
and per-row contribution bit. The row stream order and vector index map must
still be specified identically, and the source certificate's row fields must
be checked before treating the projection as correct. No encoding or size
measurement was performed.


### Further reduction: derive every orbit representative from one preimage code

The combined `(u,t)` row stream still stores redundant identity: a preimage
witness `t` determines `u=D7(t)`. The saved Follow-up 474 theorem
`dickson7_frobenius_intertwines` proves D7 commutes with arithmetic
Frobenius; therefore a decoder can compute `u`, find the least coefficient
tuple in its Frobenius orbit, and apply the same Frobenius iterate to `t` to
obtain a witness for that canonical representative. Follow-up 461 supplies
the row encoding and orbit-length/minimal-period equality. Both sources have
saved compile exit 0 and their source-level statements were read; neither was
rebuilt in this audit.

A stronger candidate ABI is therefore: one 21-bit code for `t` per each of
the reported 124,027 image-orbit rows, sorted by the derived canonical D7
representative, plus one 124,024-bit parity vector for the smooth rows. A
straight 3-byte alignment for each `t` gives 372,081 bytes plus 15,503 bytes
= 387,584 bytes. Packing the 21-bit witness codes and 124,024 data bits into
one bitstream gives a theoretical `ceil((124027*21+124024)/8)=341,074` bytes
before headers. These are representation estimates only; no stream has been
generated. Even the packed estimate is about 60.7x smaller than the 20,713,010
byte JSON, so the aspirational 100x target remains unmet.

The decoder still must reject duplicate canonical orbits, bind each derived
representative to its row, establish each witness-derived exact D7 weight,
show the disjoint weighted mass is q, prove the full FU501 position
equivalence, bind every smooth bit to the reducibility predicate, and prove
XOR=1. The three exceptional representatives stay in the witness stream and
are handled locally without payload bits. This removes serialized `u`, orbit
length, weight, root count, singular flag, and per-row contribution bit; it
does not remove any of the corresponding mathematical derivations where FU501
requires them.


### Exact Follow-up 501 binder mapping for the `t`-only ABI

The `t`-only proposal can be stated against the saved FU501 theorem without
adding new semantic row fields. For each decoded code `tᵢ`, set
`uᵢ := D7(tᵢ)`, choose the least coefficient-tuple representative `cᵢ` in
its Frobenius orbit, and choose the same iterate `jᵢ` on both sides so
`D7(Frob^{jᵢ}(tᵢ)) = cᵢ`. Then define `representative i := cᵢ`,
`length i := minimalPeriod(Frob,cᵢ)`, and `rowWeight i := d7FiberWeight cᵢ`.
FU474 supplies the map/Frobenius commutation and orbit weight invariance;
FU461 supplies canonical coefficient decoding and period/orbit-list length
binding; FU478 supplies `fintypeContribution` invariance for FU501's `hStep`.

For a smooth row, define `rowRoots i` as its 0/1 payload bit, not as an
assertion that an exact root count was serialized. The adapter must prove that
this bit equals the canonical cubic-root-count parity via FU486 and that the
weight is odd via FU456. For the three exceptional rows set the parity witness
to zero and prove the formal contribution is even (`u=1`: weight 7 and root
count 2; `u=±2`: weight 4). This supplies `hRowBindingModTwo` using only the
congruence the theorem asks for. `hSubtotal` then follows from XOR=1 of the
smooth bits, odd lengths, and zero exceptional parity.

This field mapping does **not** prove FU501's hardest premise: `encode :
(Σ i, Fin (length i)) ≃ {u // d7FiberWeight u ≠ 0}` with the exact
`hPosition` equation. A row list must still prove canonical representative
uniqueness/disjointness and exhaustive support. One possible proof is the
witness/mass route: each canonical orbit has its derived exact weight, orbit
preimages are disjoint, and the weighted mass is q; turn this into the complete
support equivalence and its position law. The stored witness list alone does
not imply those facts. Also still required: a proof that packed bit indices
match the sorted smooth representatives and that XOR=1. This precisely
separates the now-reduced local row data from the remaining global coverage
and value obligations. Source/type audit only; no Lean compilation or new data
verification.

### 2026-12-04 — close FU501 support coverage from injectivity plus mass

The global `encode` obligation can use a finite cardinality argument instead
of a second exhaustive image-orbit enumeration. For each decoded `tᵢ`, derive
`uᵢ=D7(tᵢ)`, choose its canonical Frobenius representative `cᵢ`, and transport
the witness by the same Frobenius iterate. The resulting position map
`φ(i,j)=Frob^j(cᵢ)` lands in `{u // d7FiberWeight u ≠ 0}`. Prove it injective
by (a) a certificate-bound uniqueness fact for canonical row representatives
across rows and (b) the minimal-period fact for positions within one row.
The former is a remaining certificate/decoder obligation; it does not follow
from each row having a witness.

Each row's positions partition exactly `length(i) * rowWeight(i)` elements of
the D7 source, using the witness-derived exact fiber size and Frobenius
equivariance. Distinct rows are disjoint once `φ` is injective. If the exact
sum of these masses is `q=|F₉|`, their union is the whole source. Every
positive-weight image value has a preimage (FU476), so its image lies in this
union; hence `φ` is surjective onto positive support. `Equiv.ofBijective φ`
then supplies FU501's `encode`, and `hPosition` is the definition of `φ`.
FU474 transports witnesses and weights; FU461 supplies the period identity;
FU478 supplies `hStep`.

This is a proof skeleton from saved theorem interfaces, not a Lean-verified
adapter. Still open: canonical row uniqueness, exact mass equality bound to
the frozen t-codes, code decoding/order, smooth-bit index binding, and the
XOR=1 subtotal. No new computation or Lean run was performed.

### 2026-12-04 — separate saved certificate coverage from Lean binding

A static read of `global_parity_verifier.py` confirms that its row loop checks
that each `preimage_witness` maps to `u`, that `u` is the lexicographically
canonical Frobenius representative, that row orbits do not overlap, and that
period and exact D7 weight are correct. It sums `period × weight` and accepts
only when that sum equals `q`; the saved v3-independent result records
`ARITHMETIC_PARITY_PASS`, 124027 rows, and covered mass 1953125. This is
saved host-verifier evidence, not a fresh run and not a Lean theorem.

The existing row-binding audit says its exact comparison with Lean Attempt19
covered only `(orbit_length, preimage_weight, rational_root_count)`. It
explicitly leaves witness/target binding and JSON-to-`allRows` equality in
Lean unproved. Therefore the t-only mass route's scalar `q` condition has
existing saved arithmetic support, but the same t-code sequence is not yet
formally tied to FU501's `R`, canonical representatives, `encode`, or
per-row parity witnesses. The next bridge is a typed row projection/adapter
from the exact verified certificate source to the Lean row family; do not
restate saved verifier output as formal support coverage.

Static evidence identities: `global_parity_verifier.py` SHA-256
`[原本のハッシュは省略]`; certificate SHA-256
`[原本のハッシュは省略]`; saved verifier-result SHA-256
`[原本のハッシュは省略]`; row-binding audit SHA-256
`[原本のハッシュは省略]. No verifier, Lean, or
computation was run in this review.




### Typed minimum adapter contract for FU501

The consumer interface is not merely an odd subtotal. For a finite row type
`R`, FU501 requires `length : R → Nat`, `representative : R → F9`, an
equivalence
`encode : (Σ i : R, Fin (length i)) ≃ {u : F9 // d7FiberWeight u ≠ 0}`,
`hPosition` identifying every encoded position with the stated Frobenius
iterate, `hStep` for invariance, `rowWeight` and `rowRoots`, the per-row
congruence
`rowWeight i * rowRoots i ≡ fintypeContribution (representative i) [MOD 2]`,
and the odd `hSubtotal`. These are the actual premise shapes in FU501 source.

For a certificate-derived row, the proposed construction is: decode one
preimage witness `tᵢ` into `F9`; set `uᵢ=D7(tᵢ)`; choose its canonical
Frobenius representative `cᵢ`; derive `length(i)` from its minimal period and
`rowWeight(i)` from the exact D7 fiber classifier; take the smooth parity
bit (or an exact root count reduced mod 2) as `rowRoots(i)`, and use zero for
the even-weight exceptions. Then prove canonical-row uniqueness, construct
`encode` and `hPosition`, and discharge the row congruences. `hStep` is
provided by the saved arithmetic-Frobenius invariance theorem.

There is a possible reuse of the saved Attempt19 subtotal theorem only after
proving that the certificate projection and that theorem's concrete finite
row family are extensionally the same inputs for `length`, `rowWeight`, and
`rowRoots`; the existing host audit compared these three columns but did not
prove their equality in Lean and did not bind `u`/witness fields. The FU461
JSON crosscheck checks coefficient ranges/counts and field-modulus identity,
not row arithmetic. Therefore it is not the needed adapter. No candidate Lean
source was created or compiled.

Static source identities: FU461 `[原本のハッシュは省略]`; FU461 crosscheck
`[原本のハッシュは省略]`; FU476 `[原本のハッシュは省略]`; FU478
`[原本のハッシュは省略]`; FU501 `[原本のハッシュは省略].




### Frobenius action compatibility is an explicit adapter seam

The saved components express Frobenius through two source constructions. FU458
defines its automorphism with
`FiniteField.frobeniusAlgEquivOfAlgebraic (ZMod 5) F9`; FU460's `frobFun`
is an alias of that map and its row-period theorem is stated for `frobFun`.
FU474 and FU478 define their arithmetic Frobenius as
`FiniteField.frobeniusAlgEquiv (ZMod 5) F9 5`; their D7 intertwining, fiber
weight invariance, and contribution invariance use that map. Both describe the
5-power Frobenius on the same intended `F9`, but the reviewed source set does
not provide an explicit theorem identifying these two functions.

The t-only adapter must not combine FU461's period/equivalence facts with
FU474/FU478's witness transport or `hStep` until this map compatibility is
proved. A small bridge can show each action equals `u ↦ u^5`, or establish
the direct extensional equality; then one common `step` can drive both the
position encoding and the row invariance premise. This is a finite, sharply
scoped adapter obligation, not evidence that the maps differ mathematically.
No Lean command was run to test definitional equality or elaborate the bridge.

Source SHA-256: FU458 `[原本のハッシュは省略]`; FU460
`[原本のハッシュは省略]`; FU461 `[原本のハッシュは省略]`; FU474
`[原本のハッシュは省略]`; FU478 `[原本のハッシュは省略].




### Erratum — common Frobenius hom narrows the adapter (2026-12-04)

This append supersedes the preceding characterization that the two actions'
mathematical identity itself remained unverified. The Mathlib API declarations
previously retrieved for `FiniteField.frobeniusAlgHom`,
`FiniteField.coe_frobeniusAlgHom`, `FiniteField.frobeniusAlgEquiv`, and
`FiniteField.frobeniusAlgEquivOfAlgebraic` show that both equivalences are
constructed from the same Frobenius algebra hom; its underlying function is
`x ↦ x ^ #K`. For `K = ZMod 5`, this is the fifth-power map. FU460 also has a
saved `frob_apply` lemma with that action. This makes equality of the underlying
actions, and likely extensional equality of the equivalences, a short API-level
adapter rather than a new mathematical core.

Still OPEN: no explicit FU460-to-FU474/FU478 equality lemma has been written or
type-checked in the project. The remaining task is to expose one common `step`
in the exact FU501 types and use it for FU461 period/orbit positions,
FU474 D7-witness transport, and FU478 `hStep`. This is an expected finite
definition/equality bridge, not an accepted Lean result. The offline declaration
search could not be refreshed in this turn; the statement above records the
previously retrieved API source summary. No Lean, test, runner, or computation
was run.



### Follow-up correction — FU501 leaves the step generic (2026-12-04)

Current-source type inspection sharpens the preceding erratum further. FU478's
`fintype_weighted_sum_eq_orbit_rows` and FU501's
`arithmeticFrob_modTwo_orbit_rows_imply_resolved_count_odd` both quantify over
an arbitrary `step : F9 → F9` and receive `hStep` as an input. FU478 separately
proves `fintypeContribution_arithmeticFrob_invariant` and specializes its exact
row-sum theorem to its private arithmetic Frobenius. Consequently the common
step is needed to bind FU460's orbit positions to the FU501 generic consumer;
the contribution invariance proof is already present for FU478's action and
only needs transport across the fifth-power function equality. FU474's
D7-intertwining/fiber-weight results belong to constructing the support
encoding and its witnessed positions; they are not an additional premise for
FU478's `hStep` theorem.

The residual adapter is therefore: choose `step := FU460.frobFun`; use FU460's
saved `frob_apply` and the FU478 arithmetic-Frobenius invariant to discharge
the FU501 `hStep`; use the same `step` in the orbit position equation; retain
FU474's D7 witness transport only where needed to build `encode` and prove
coverage. This reduces duplicate proof work, but the adapter and certificate
bindings remain OPEN and uncompiled. Static source SHA-256: FU458
`[原本のハッシュは省略]`; FU460
`[原本のハッシュは省略]`; FU461
`[原本のハッシュは省略]`; FU474
`[原本のハッシュは省略]`; FU478
`[原本のハッシュは省略]`; FU501
`[原本のハッシュは省略]`.
No Lean, tests, runner, or computation was run.



### FU495 local parity bridge is reusable, not a new open obligation (2026-12-04)

The per-row arithmetic reduction is already formalized in the saved FU495
source: if the orbit length is odd, then
`(orbitLength * weight * cubicRootCount u) % 2 =
(weight % 2) * n9ReducibilityBit u`. FU486 supplies
`cubicRootCount u % 2 = n9ReducibilityBit u`; FU456 classifies D7 fiber
weights as 4 on `u = ±2`, 1 on nonzero-square discriminant fibers, and 7 on
nonsquare fibers, with an explicit `Nat.card`/`Fintype.card` bridge in the
classification. Saved compile receipts for FU456, FU486, and FU495 report exit
0. These are historical Lean artifact results, not reruns or end-to-end
certificate binding.

Recursive-reduction consequence: do not add a new proof obligation for the
local odd-length/root-parity identity or exact weight classification. The
remaining FU501 work is to bind each decoded row's representative and exact
weight to these saved results, bind the smooth 0/1 bit to
`n9ReducibilityBit`, handle the three exceptional rows locally, and establish
the global length-weighted XOR=1 subtotal. FU495 itself explicitly does not
bind serialized coefficient arrays to `u` or prove exhaustive orbit coverage.
Sources: FU456 `[原本のハッシュは省略]`;
FU486 `[原本のハッシュは省略]`;
FU495 `[原本のハッシュは省略]`.
No Lean command or computation was run in this turn.



### Carrier-identity correction — retain only the row-value binding (2026-12-05)

The prior row-consumer entry listed “field-carrier identity” as an open adapter
premise. Current source inspection shows that is too broad: FU456.F9 is an
abbreviation for `GaloisField 5 9`; FU458.F9 aliases FU456.F9; FU460.F9 aliases
FU458.F9; FU473.F9 and FU478.F9 are directly `GaloisField 5 9`; FU501.F9
aliases FU478.F9. FU461's `rowCanonicalValue` returns FU460.F9 and explicitly
applies the already-defined `n9CertificateFieldEquiv : AdjoinRoot
certificateModulus ≃+* GaloisField 5 9`. Its `rowCanonicalValue_is_eval`
theorem records the coefficient-polynomial evaluation map under that
equivalence. Thus the target carrier is definitionally the same canonical F9
throughout; a separate F9-carrier identity theorem is not an open obligation.

Still OPEN is the substantive data binding: for every frozen certificate row,
prove that its actual coefficient list decodes to this `rowCanonicalValue`,
that the resulting representative/order equals the row family used by FU501,
and that witness, length, weight, bit, support coverage, and subtotal follow.
The explicit AdjoinRoot-to-GaloisField equivalence is part of the established
decoder definition, not evidence that the serialized certificate rows have
already been bound to it. Static source SHA-256: FU418 canonical-field binding
`[原本のハッシュは省略]`; FU456
`[原本のハッシュは省略]`; FU458
`[原本のハッシュは省略]`; FU460
`[原本のハッシュは省略]`; FU461
`[原本のハッシュは省略]`; FU473
`[原本のハッシュは省略]`; FU478
`[原本のハッシュは省略]`; FU501
`[原本のハッシュは省略]`. No
Lean command or computation was run in this turn.



### Remove duplicate row-decoder and generic period work

The FU501 adapter does not need a new generic decoder from `Fin 9 → Nat` to F9,
nor a new generic theorem equating a decoded row's orbit-list length with its
minimal period: FU461 already provides both, plus the 1/3/9 period trichotomy.
What remains open is applying those interfaces to every frozen record and
proving that its natural coefficient tuple, `<5` range, row index/order, and
stored `orbit_length` are exactly the corresponding Lean inputs/results. The
decoder's validity argument is not computationally used, so range validation
must be established independently. Then retain the separate witness, canonical
representative, weight/bit, encode/position, complete-support, and odd-subtotal
obligations. Five constant length-one rows and their saved prefix evidence are
already separately documented; this does not close the remaining rows or the
global adapter. Static only; no Lean/test/computation.



### N9 candidate producer — public finite-field raw-sum parity

**Target bit.** `W mod 2`, where `W=Σ_u w(u)r(u)=Σ_t r(D₇(t))`; `w(u)=#{t:D₇(t)=u}`, and `r(u)` counts distinct roots of `x³+(u+1)x+2u+1` over `F_(5⁹)`. The existing ordinary identity is `W≡1+S₉ (mod 2)`.

**Source-level crosswalk.** Public Science `n9_exact.cpp` has a summand exactly equal in characteristic five to the S² Attempt30 raw character-sum definition. Attempt30's saved theorem proves its finite-sum/raw-sum equality for finite characteristic-five fields. The public saved output reports `S₉=−12,250,000`, even. If that output is soundly bound to the declared degree-nine sum, the existing identity gives `W` odd. This is a conditional alternate producer and a genuine table-free route for this one bit.

**Smallest remaining producer obligation.** Establish a checkable source-to-output statement sufficient for `S₉ mod 2=0` (full integer/NTT reproduction is stronger than needed). It must bind the executable C++ semantics to the exact field enumeration, quadratic character, and displayed summand; validate NTT convolution and centered CRT reconstruction or provide a smaller independent parity certificate. The two polynomial quotient presentations share the same implementation, so agreement alone is not independent verification.

**Not discharged.** This does not bind the degree-nine field to the selected smooth S² model, establish the resolved boundary or Frobenius trace, bind the trace to fixed `S₀`, prove cycle-class generation, or change Hodge-S2 from OPEN (0/7). No run or Lean proof occurred.




### 2026-12-05 — degree-four support-to-cycle adapter via top Borel–Moore homology

Specialized conditional lemma: if `X` is a smooth projective complex fourfold, `Z⊆X` is closed algebraic with `dim Z≤2`, and `α∈H⁴(X,ℚ)` restricts to zero on `X\Z`, then `α` is in the span of the classes of the irreducible surface components of `Z`. The pair exact sequence gives a relative lift; Alexander–Lefschetz identifies `H⁴(X,X\Z;ℚ)` with `H₄^{BM}(Z;ℚ)`; top Borel–Moore homology is generated by those surface fundamental classes; their ambient images are codimension-two cycle classes.

This specializes the existing Hodge Labs support-to-cycle comparison and may avoid importing its full general purity/Thom/Gysin statement for the `S₀×S₀`, `p=2` case. It does not prove support existence, validate the selected-object cohomology comparison, or shrink the cycle-span proof. The external ordinary-excision conjecture remains open, and this adapter is not Lean-verified. Before formalization, bind the coefficient/Tate-twist conventions and locate the exact top-BM-to-cycle-class compatibility theorem; do not build a new general-purpose theory if an existing API covers it.




### Readback — formalization scope for the top-BM adapter remains UNKNOWN

A current read-only inspection of Hodge Labs `Statement.lean` and `BettiCohomology.lean` confirms that the support proposition is expressed as a kernel of the derived-sheaf Betti restriction map. `BettiCohomology.lean` imports Mathlib sheaf/derived-category modules and defines cohomology on open subsets via `freeZ` and restriction. A source search of that module found no explicit Borel–Moore, relative-pair, support-cohomology, long-exact-sequence, or cycle-class declarations. The already saved internal workspace `CycleClassSpanInterface.lean` and `AlgebraicAndTranscendentalCycleSpan.lean` instead use an abstract `Cycle →ₗ[ℚ] Target`; neither supplies those geometric interfaces.

The local pinned Mathlib package directory available in the inspected attempt contains compiled `lib/lean/Mathlib` artifacts but not Mathlib source files. The offline Lean declaration-search service failed before returning declarations because its model files were unavailable. These observations do **not** prove that no suitable declarations exist in compiled artifacts or another package. Record the API status as `UNKNOWN`, not `ABSENT`. Therefore the top-BM argument is a classical proof-shape specialization only; there is presently no evidence that it lowers Lean code, dependencies, or verification cost compared with the general purity/Gysin bridge. Its Lean route would need explicit interfaces for: (i) the relative/support exact sequence matching Hodge Labs' restriction kernel, (ii) Alexander–Lefschetz duality to `H₄^{BM}(Z;ℚ)`, (iii) generation by top-dimensional algebraic components, and (iv) equality of ambient inclusion/Poincaré duality with the actual rational cycle-class map (including twist conventions). No Lean, test, build, or computation was run.



### Conditional NTT-to-`I₉` cross-route

The arithmetic identities compose as `P_fin≡1+Z₉≡1+I₉ (mod 2)`. This can provide the `I₉` parity without the 124,027-row orbit certificate **only after** (a) `P_fin` is bound to the exact archived producer formula/output and (b) the exact-degree partition, low-degree parity, and Dickson weight premises of `Z₉≡I₉` are accepted. The saved even scalar is not its own source proof. Do not replace `I₉` by the odd-`w(u)` orbit count; `I₉` includes the root predicate and degree-nine restriction. This does not close `I₉`, the fixed-`S₀` trace, or Hodge-S2.



## Consumer-directed N9 frontier — keep `I₉` out of unrelated minimum paths

Current graph inspection gives three distinct consumers. (1) For the full displayed-model H² trace, use `P_fin` parity as same-chart point-count parity, combine with odd boundary parity, then use K3 Lefschetz; `H-N9-MINIMAL-PFIN-BOUNDARY-TO-FULL-H2-PARITY` has no `I₉`, orbit-table, or `d₂` premise. (2) For the recurrence bit, compose `P_fin≡1+Z₉`, `Z₉≡S_plus+d₂_rec`, and `S_plus≡1`; `H-N9-NTT-PFIN-PARITY-EQUALS-D2REC` likewise has no `I₉`, N3, FU791 `Π`, exact `d₁`, or orbit-row premise. (3) Only a consumer that specifically needs the exact-degree-nine image-intersection / curve-Jacobian bit should take the newly recorded `P_fin≡1+I₉` crosswalk, inheriting the low-degree and weight-classification hypotheses of `Z₉≡I₉`.

Therefore `I₉` is an optional branch output, not part of the shared minimal arithmetic closure for either total H² trace or `d₂_rec` parity. Keep the three value/proof fronts separate: historical NTT source/output authenticity, exact same-chart and boundary/model binding, and fixed-`S₀` geometric identification. This is a dependency-routing result from existing graph edges, not a discharged theorem or value. No Lean, tests, computation, or status change occurred.





### Explicit theorem premise for the full-`H²` parity ABI

For smooth projective K3 `X/F_q`, `q=5^9`, and `ℓ≠5`, use the geometric-Frobenius Grothendieck–Lefschetz identity `#X(F_q)=1+Tr(Frob_q|H²_et(X̄,Q_ℓ))+q²`; odd-cohomology vanishing removes `H¹,H³`. Since `1+q²` is even, point-count parity equals full-`H²` trace parity. The dependency graph now records this as `N-K3-GEOMETRIC-FROBENIUS-LEFSCHETZ-POINTCOUNT` on all six edges concluding `N-N9-FULL-H2-TRACE-ODD`. The K3 formula was checked at paper level in “2-Adic point counting on K3 surfaces,” §3.2, equation (7), with the geometric-Frobenius trace convention checked separately; this is not Lean verification or a selected-model application. The exact K3 carrier, geometric-Frobenius action, and point-count object must still coincide; model-to-fixed-`S₀` and historical arithmetic provenance remain OPEN.



### Local parity premise is narrower than fixed-`S₀` model identification

For the scalar full-`H²` parity implication, the six relevant graph edges now consume `N-DISPLAYED-SPECIAL-FIBER-K3-CARRIER` instead of broad `N-MODEL`. The local K3 trace formula needs the same smooth projective special-fiber K3 over `F₅` (then base-changed to `F_(5^9)`), not the characteristic-zero relatively-minimal uniqueness argument identifying that model with fixed `S₀`. This removes an unnecessary premise from the local parity ABI only. The narrow carrier premise is still conditional on G2.1-B/C, and exact agreement with the chart, boundary, point count, and Frobenius is open. Fixed-`S₀` identification remains required downstream and remains open. No theorem status changed.

The two short chart-plus-boundary edges now explicitly require `N-DISPLAYED-MODEL-CHART-BOUNDARY-POINTCOUNT-PARTITION`, the identity `X(F_q)=U(F_q) ⊔ (X\U)(F_q)`. This closes only the bookkeeping dependency in the graph; the identification of the G2.1-B finite chart and resolved complement with subsets of one selected special-fiber carrier remains conditional.



The LV.361 operator-independence edge now has an explicit input node for irreducibility of `T³+T²−2T−1`. The rational-root check closes that algebraic dependency on paper: the only candidates are `±1`, and neither is a root. Remaining premises are the same-`S₀` action/scalar bindings; the conclusion is only Q-linear independence. The Endomorphism dimension-three fork and basis conclusion remain open.



For `dim_Q End_Hdg(T(S₀))≥3`, the minimum recorded route is the injective cubic-field map `Q(θ)→End_Hdg(T)` from one transported VGS whole-`T` action, followed by finite-dimensional linear algebra. The explicit irreducibility lemma now appears as an input to that edge. This avoids consuming the direct `I,A,A²` independence edge or proving a separate `A²` cycle composition just to obtain the lower bound. The direct LV.361 edge remains an alternate/useful producer for the cycle-coordinate basis. Neither route proves the matching upper bound or field equality; same-object transport and the real-field degree fork remain open.



## New conditional cross-route ABI — recurrence d2 to full H2 trace

The graph now records `Tr(Frob^9|H2_et)≡d2_rec+1 (mod 2)` by composing the existing full-H2 trace formula, the ordinary character-sum/zero-count identity, the narrow `Z9≡S_plus+d2_rec` decomposition, and the genus-2 odd split contribution. This makes `d2_rec` an alternate producer for the displayed-model trace bit and removes the historical NTT result, signed CRT, row-table, `A9/I9/Π`, and exact `d1` from that consumer path. It is only a symbolic conditional identity: the `d2_rec` parity, common field/statistic, chart/boundary/K3, geometric-Frobenius, and fixed-`S0` bindings remain OPEN.


### Residual candidate is consistency evidence, not an independent N9 producer

The reported mod-two candidate `Φ₇(T³)` has ninth Newton power sum 1 by an elementary root-orbit argument. The graph records that its derivation uses the reported `s₉` target, so using this candidate to prove the same N9 bit would be circular. The non-circular residual route still needs either an independently constructed/bound same-model Frobenius characteristic polynomial or the exact `e₆=det(I−M)`/rational `J(C)[2]` fixed-space bit, established without consuming `p₉`. The candidate’s algebraic power sum is not a trace certificate.


### J(C)[2] trace producer: hyperelliptic shortcut is unavailable

The recorded genus-9 incidence normalization has a degree-3 map to `P¹`. A degree-2 map would imply a birational `(2,3)` model in `P¹×P¹` and hence genus at most 2, so the curve is nonhyperelliptic (graph node `N9-INCIDENCE-CURVE-NONHYPERELLIPTIC`). Consequently the standard hyperelliptic Mumford encoding cannot be used directly. The minimal open obligation is unchanged: produce and bind an independent `tr(Frob⁹|J(C)[2])` bit (or an equivalent independent curve-zeta witness) for this exact normalization and Frobenius convention. No matrix, value, or proof has been added.


### 2026-12-05 route-priority clarification — J[2] is branch-specific

The degree-2/degree-3 argument above only prunes the hyperelliptic representation option for an independent curve-side `J(C)[2]` witness. Do not treat the independent ninth J[2] trace bit as a universal N9 blocker: the graph already contains the shorter conditional edge `H-N9-NTT-PFIN-TO-FULL-H2-TRACE`, taking the archived even `P_fin` through the odd resolved boundary, displayed-model point count, and K3 Lefschetz to the full-H² ninth trace parity. That scalar route instead leaves historical NTT source/output and algorithm validation plus exact fixed-`S₀`/same-fiber geometric binding open. These are separate branches with different evidence obligations.


### Direct F₂ fiber-bitset producer — exact identity, value open

`N9-D7-FIBER-BITSET-Z9-IDENTITY` records a proof contract independent of the archived NTT: toggle `m(u)=#{t:D₇(t)=u} mod 2`, then sum `m(U(x))` over `x≠−2`; the result equals the incidence root-pair parity `Z₉`. The proof is finite-sum regrouping and the factorization `f_(D₇(t))(x)=(x+2)(D₇(t)−U(x))`; the exceptional `x=−2` has cubic value 1 and contributes no roots. Thus no NTT, character table, orbit rows, or per-fiber root/GCD calculation is a premise of the identity.

Open: implement or otherwise evaluate this specification on a fully bound `F_(5⁹)` carrier; establish the encoding/evaluation and complete-loop contracts; independently check its one-bit result if used as arithmetic evidence. The packed bitset alone is 244,141 bytes, not a total-memory or runtime measurement. Separately, comparing the result with historical `P_fin` still requires the exact source/formula parity binding. No Lean or runtime result is recorded.

### Direct bitset-to-trace parity route — producer still open

The graph now contains the conditional identity `Tr(Frob⁹|H²)≡B (mod 2)`, composing the `B=Z₉` incidence identity, the generic root-count parity lemma from Follow-up 374, the displayed-model point-count formula, the saved `K_src` incidence transport, and K3 Lefschetz. This route can avoid consuming historical NTT output/implementation and the 124,027-row orbit table for the arithmetic parity input. It does not supply `B`: the bitset implementation/value, same-field and displayed-model bindings, geometric Frobenius convention, and fixed-`S₀` identification remain OPEN. The composite itself is paper-level and has no new Lean build.

The conditional bitset-to-full-trace edge can be projected to the 18-dimensional residual trace because the four same-model divisor eigenvalues sum to `4q≡0 (mod 2)`. This is only a parity transfer: the divisor decomposition and exact trace convention must hold on the same displayed model, `B` remains unevaluated, and the fixed-`S₀` comparison is still OPEN.

### Direct bitset to `d2_rec` parity — curve branch alternative

The graph now records `d2_rec≡1+B (mod 2)` via `B=Z_Ksrc`, carrier transport to `Z₉`, the narrow split/nonsplit identity, and `S_plus≡1`. This is independent of the K3 point-count/NTT branch and avoids the `I9` degree-slice premise. It does not evaluate either scalar. Still open: the exact `K_src`/canonical coefficient binding, discriminant branch classification, recurrence-GCD tuple binding, and a verified value of `B`.

The bitset parity interface now has two convergent consumers to the displayed-model full-H² trace: a generic root-count plus point-count route and a curve zeta/recurrence-GCD route. Agreement of the symbolic paths does not determine `B`; the common finite-field encoding/evaluation and exact same-model/Frobenius bindings remain the active interface obligations. The curve route additionally retains its split/nonsplit and genus-2 residue premises.

## 2026-12-05 — conditional saved-A9 value for the bitset ABI

A9=1 can feed the direct bitset scalar without the NTT path: under the existing exact same-q/D7/cubic and complete-orbit binding, A9=sum_O |O|w(u_O)r(u_O)=Z9; the saved carrier transport gives Z_Ksrc=Z9, and the direct fiber identity gives B=Z_Ksrc. Thus B=1 under those premises. This remains a certificate-dependent value route, not the desired 124,027-row-free reduction. Open items are the accepted binding of the full certificate rows to the same m(u), r(u) functions and carrier, and the historical A9 execution contract. Do not replace the needed weighted contribution w(u)r(u) by a count of odd-weight orbits. No replay, Lean, test, or status promotion.


### N9 independent parity frontier — explicit-generator scan candidate (2026-12-05)

The smallest new candidate producer is a deterministic scan of the 15,500
exact-degree-nine nonsplit-image Frobenius orbits parameterized by the saved
order-279018 element `theta`. For each representative, a cubic `K`-root bit
can be obtained as the parity of the squarefree GCD degree with `X^(5^9)-X`.
The finite-field reduction is valid on the stated exact-degree-nine locus
because `disc(f_u)=u^3−1` cannot vanish there. This is an algorithm contract
only: no bits or parity value have been produced. The certificate's provenance
covers generator order, not orbit completeness or the cubic outcomes; those
must be independently checked. Exact `h`/source transport and the selected-S0
geometric bridge remain OPEN. Do not replace the existing row certificate or
promote the target. Full derivation and evidence boundary:
`reports/2026-12-05-n9-d2-generator-indexed-parity-scan.md`.



### Reclassification — generator-indexed scan is the same h-GCD scalar

The proposed 15500-orbit scan is not an independent producer for the d2 bit: its
incidence sum plus the existing low-degree correction is exactly the
`natDegree(gcd(q_K,h)) mod 2` consumer already tracked above, subject to the same
source and pullback bindings. The table-free aspect is an alternate evaluator,
not a reduction of the missing theorem obligations. Keep it as an unmeasured
implementation option only; the smallest proof interface remains the direct
root-predicate/GCD transfer.



### Exact remaining d2 interface after saved filtered-root theorem readback

The historical Attempt3 root-set equivalence is available in the peer tree at
source SHA `[原本のハッシュは省略]`;
its seven-entry manifest was read-only hash-checked, and saved exit/axioms are
recorded in `CROSS_ROUTE_BRIDGES.md` (no recompile). The minimal selected
interface is not another orbit producer. It is: (1) bind FU791's F5 cleared
polynomial's zero predicate to Attempt41 `cEval` off `x=-2` after cast
compatibility; (2) bind FU791 `Q` to Attempt3's quadratic `qEval` via
`Q=(N-2A)(N+2A)`; (3) use `Q(-2)=1` and even exponent `976562` to make the
filter false at the pole, so no client-level C/h pole comparison is needed;
(4) compose the saved filtered biconditional; (5) transfer the F5 triple-GCD
degree by injective `gcd_map`/degree preservation and bind `map(G)=q_K`, then
reuse the generic degree consumer or one `q_K` root-count lemma. The exact
pointwise adapter, coefficient-map details, and degree-transfer composition
remain unformalized in this current scope. This proves only a conditional
consumer interface; it supplies no independent parity value and no selected-S0
geometric bridge.



### d2 degree transfer: retain both unranked interfaces

Do not claim a unique minimal implementation yet. The saved Attempt63 generic
`GcdDegreeData` route reuses a historical theorem and q_K split/separable
facts, while adding injective GCD-map degree preservation and the exact
`map(G)=q_K` exponent/cardinality identity. The direct finite-root route avoids
that coefficientwise identity and package dependency but needs F5-side and
K-side root-count/GCD-degree transfers. The exact Attempt63 source SHA is
`[原本のハッシュは省略]`; its
10-entry manifest was read-only verified against the declared peer root and
its saved compile exit is 0 (not recompiled). Compare declarations, imports,
code size, and compile cost only when an authorized exact consumer cut exists.
Until then, these are incomparable proof-plan alternatives, not a proven
reduction in total obligations.


### Recursive reduction — internal pole-value dependency in Attempt3

Static inspection of the saved Attempt3 proof found that its forward branch
currently derives `x+2≠0` from `cEval x=0` using the special theorem
`cEval(-2)=1`. But that branch already assumes
`qEval(x)^976562+1=0`. At the pole `qEval(-2)=1` in characteristic five, so
the filter itself would say `2=0` and proves `x≠-2`. The saved factorization
`cEval=qEval*hEval^2` then applies off-pole; the filter entails `qEval≠0`, so
`cEval=0` yields `hEval=0` by cancellation.

This is a candidate simplification of the historical theorem's forward proof
dependency only. It does not remove the reverse branch's separate
exceptional-parameter lemma or close an open arithmetic obligation. The
Attempt3 source and saved receipt remain untouched; no recompile or test was
performed.





### 2026-12-05 correction — NTT/FU791 crosswalk is conditional, not absent

The graph node `N9-NTT-WEIGHTED-PAIR-TO-FU791-I9-CROSSWALK-OPEN` had wording
that could be read as denying any mathematical crosswalk. Under common
`q=5^9`, `D₇`, and cubic-root definitions, finite-fiber regrouping gives
`R=Σ_t r(D₇(t))=Σ_u w(u)r(u)=Z₉=Π`. Together with the recorded conditional
`P_fin≡1+Z₉` identity, FU791's `Π≡d₁−1+d₂_FU791`, and `d₁` even, the
correct conclusion is `P_fin≡d₂_FU791 (mod 2)`. The conditional implication
`d₂_FU791 even` additionally requires the saved `P_fin` parity to be accepted
as even. This composition was already recorded in
`audit_update_2026_12_04_ntt_to_fu791_pi_d2_route`; the correction narrows
the meaning of “open” to source/output authenticity, exact tuple and common
carrier binding, and proof-grade integration. It does not identify `d₂` with
`Z₉` as the same scalar, authenticate either saved value, establish
`d₂_FU791=d₂_rec`, or close the selected-`S₀` geometric bridge. The separate
`P_fin≡d₂_rec` ABI is the shorter scalar consumer when its own premises are
accepted. No computation, Lean, test, or status promotion occurred.




## 2026-12-05 — current public NTT source/output readback

Read-only GitHub retrieval from `[redacted]/science` default branch `main`
returned `n9_exact.cpp` blob `[内部の識別子は省略]`,
`n9_exact_results.txt` blob `[内部の識別子は省略]`, and
`n9-character-sum.md` blob `[内部の識別子は省略]`. The branch
was not commit-pinned. The source computes `S_n` from two NTT-prime residues
and centered CRT; its n=9 runs use reduction polynomials 2501 and 1877,
assert that the two `S` results agree, and output `S=-12250000` and
`S-q=-14203125`. The fetched results file has matching lines and
`independent field presentation PASS`; the note says the code was rerun before
publication. This is a current repository-content readback, not an independent
execution or algorithm validation. It does not authenticate the process that
created the saved output, and the output file does not itself print `P_fin`.

At paper level, since `P_fin=q(q+1)+S_9` and `q(q+1)` is even, the reported
even `S_9` implies even `P_fin`. The finite-sum identity then gives
`P_fin≡1+Z_9`; with the common-family equality `Z_9=Π`, FU791's
`Π≡d₁−1+d₂_FU791`, and `d₁` even, this is `P_fin≡d₂_FU791`. The even
`d₂_FU791` conclusion still depends on accepting the saved parity and its
source/tuple bindings. For the scalar trace consumer, the existing fused
`P_fin≡d₂_rec` ABI remains the shorter conditional interface. Current
blockers are source/output execution provenance, independent NTT/CRT/field
validation, exact common-carrier bindings, genus-2 inputs, and selected-`S₀`
geometry. No C++/Lean/test run or external write occurred.




## 2026-12-05 11:25  — erratum: exact nonsplit d2 recurrence root condition



This append-only correction supersedes the phrase “the nonsquare-discriminant x with D7(U(x))=2” in the older N9 split/nonsplit summaries and graph entries. That equation is not the root condition represented by d2_rec.

Put K=F_(5^9), q=5^9, m=(q+1)/7=279018, n=m/2-1=139508, A=x+2, N=x^3+x+1, U(x)=-N/A for A!=0, and Q=N^2-4A^2. For the second-kind sequence P_0=1, P_1=Y, P_(j+1)=Y P_j-P_(j-1), the standard identity is

D_m(Y)-2=(Y^2-4) P_n(Y)^2 for m=2(n+1).

Thus the cleared recurrence root condition, together with the quadratic-character filter Q^976562+1=0, is the condition that U(x) be a root of P_n, after the pole is excluded. At x=-2, Q=1, so the filter equals 2 and excludes the pole; away from it, Q=A^2(U(x)^2-4), so the filter says the discriminant is nonsquare.

The root-of-unity parametrization already recorded in CROSS_ROUTE_BRIDGES.md gives the intended set interpretation: roots of P_n are the trace values z+z^(-1) for z^m=1, z!=+/-1. Since q=7m-1, these traces lie in K. The seventh-power map from the norm-one group mu_(q+1) has image mu_m; consequently these are exactly the nonsplit-discriminant values in the D_7 image, excluding the zero-discriminant endpoints +/-2. Therefore the correct concise condition is

U(x) in Im(D_7: K -> K) with U(x)^2-4 a nonsquare,

equivalently P_139508(U(x))=0 with the stated pole/filter conditions. It is not D_7(U(x))=2. Indeed D_7(Y)-2=(Y-2)(Y^3+Y^2-2Y-1)^2, so that mistaken phrase selects a fixed fiber with only three nonsplit parameter values, rather than the 139,508-value nonsplit image set.

Lean-ready reduction interface (candidate statement, not compiled): prove the exact set biconditional P_139508(u)=0 iff u is in Im(D_7) and u^2-4 is nonsquare on this fixed field, then identify common roots of (X^q-X, Ctilde_279018, Q^976562+1) with {x in K | x!=-2 and U(x) belongs to that set}. This typed bridge preserves the w(u) r(u) contribution and avoids any substitution by an odd-w(u) orbit count. Existing root-of-unity and factorization records appear to supply the mathematical route; exact Lean/source binding and proof-term verification remain open.

This corrects terminology and the represented root set; it does not evaluate d2_rec, establish the historical NTT/GCD parity value, authenticate a saved computation, or bind the displayed finite-field model to the selected smooth S^2. No Lean, test, finite-field computation, or external/shared write was performed. Hodge-S2 remains OPEN (0/7).
