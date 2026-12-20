# N9 NTT-to-parity contraction — static audit

Date: 2026-12-05 ()
Track: Hodge-S2, S² only
Status: conditional algebraic reduction; no computation, test, Lean run, or
new value evaluation was performed.

## Scope and source identity

This note audits the saved independent finite-field producer
`math/hodge/4d/lean-artifacts/2026-10-31/followup-234-independent-n9-count/n9_independent_cpp.cpp`,
whose SHA-256 at review was
`[原本のハッシュは省略]`.
The source builds Dickson multiplicities, convolves them with the quadratic
character by a nine-dimensional NTT, then sums the convolution values in the
formula for `S9` (source lines 167–203). A separate older implementation at
`math/hodge/4d/lean-artifacts/2026-11-08/n9-independent-cpp/n9.cpp` was also
read, but this note's derivation is tied to the former source. The local
crosswalk records a historical successful run and its output; this audit did
not rerun it. The NTT method is also shared with the archived vectorized
counter, so source independence is not algorithmic independence.

## Exact parity contraction

Let `q=5^9`, `m(a)=#{t in F_q : D7(t)=a}`, and
`chi(0)=0`, `chi(z) in {+1,-1}` for nonzero `z`. The source's NTT computes
the additive convolution

```text
L(y) = Σ_(v in F_q) m(v) chi(v+y).
```

Indeed, its input arrays are `left[j]=m(-j)` and `right[j]=chi(j)`; the
forward transform uses the positive fifth root, the inverse uses its inverse,
and the result is normalized by `q` (lines 167–181). Substituting `v=-j`
gives the displayed correlation/convolution identity.

In `F₂`, every nonzero quadratic-character value is 1 and the zero value is
0. Therefore

```text
chi(z) = 1 + [z=0]  (mod 2),
L(y) = q + m(-y) = 1 + m(-y)  (mod 2).
```

For `x != -2`, put `s=x+2` and `c=x^3+x+1`. The source's outer summand is
`chi(s) L(c/s)` (lines 183–192), and `chi(s)=1 (mod 2)`. The exceptional
`x=-2` summand is `q chi(1)`, since `c(-2)=1`, hence is 1 modulo 2. Thus

```text
S9 = 1 + Σ_(x != -2) m(-c/(x+2))  (mod 2).
```

The sum on the right counts the pairs `(t,x)` satisfying
`x^3 + (D7(t)+1)x + 2D7(t)+1 = 0`; the omitted `x=-2` has value 1 for every
`t` and contributes no roots. Consequently, if
`W=Σ_t #{x : x^3+(D7(t)+1)x+2D7(t)+1=0}`, then

```text
S9 = 1 + W  (mod 2).
```

This recovers the already recorded raw-sum/root-count identity, now directly
from the producer's convolution ABI. It is not a new evaluated parity bit.

## What this removes, and what it does not

For a parity-only consumer, the NTT's full integer convolution array and its
signed CRT lift are unnecessary once the identity above is accepted. This
removes an implementation layer from the proof obligation; it does not
compute `W` or eliminate the image-set question. Modulo two, `m(a)` is 1
exactly when `a` is in the Dickson image with odd fiber size (the recorded
fiber sizes are 1 and 7); it is 0 for the two weight-4 fibers at `±2` and
for every value outside the image. Thus `L(y)` is 0 on the odd-weight image
and 1 both at `y=±2` and outside the negated Dickson image. The baseline 1
over the `q−1` regular `x` values cancels globally because `q−1` is even,
leaving the full odd-weight-image intersection count in `W`. Checking only
the exceptional values `±2` misses that intersection and is not a valid
shortcut.

The remaining arithmetic obligation is still one of the existing equivalent
forms:

1. prove the parity of `W` directly;
2. bind and prove the weighted image-orbit sum using `w(u) r(u)` (distinguish
   this from the parity of `w(u)` alone); or
3. independently establish the same bit through a proved curve/Frobenius
   route and its exact model binding.

The local reduction report records `S9=-12,250,000` historically and derives
`W=1` conditionally from that value. This static source audit does not
independently validate the execution, the saved output/source identity, the
finite-plus-infinity geometric count, or binding to the selected smooth S²
model and its `H²_et` Frobenius. Hodge-S2 remains OPEN (0/7); S6 and S26 are
outside scope.

## Evidence and limits

- Inspected source: `n9_independent_cpp.cpp`, especially lines 167–203.
- Existing report cross-check: `math/hodge/4d/reports/2026-11-08-n1-n9-source-to-frozen-model-coordinate-crosswalk.md`,
  which records the earlier run and output, including the initial rejected
  signed-residue attempt and corrected run.
- Existing one-bit reduction: `math/hodge/4d/reports/2026-12-02-n9-degree3-degree6-mod4-reduction.md`,
  lines 214–274.
- No files outside this new local report were changed. No GitHub/HDD/shared
  sink write, C++ execution, Lean execution, or test execution occurred.

## 2026-12-05 cross-route audit — avoid counting the same reduction twice

The parity identity above is already present as a mathematical route in the
current research record; its value here is only the direct derivation from
the saved C++ convolution ABI. In particular:

- Follow-up 216 already proves the split/nonsplit torus classification of
  Dickson fibers, including the counts `w=1,4,7` and the `q+1` seventh-power
  subgroup.
- The 2026-12-02 reduction report already connects the NTT parity to `W`,
  then to the weight-free image/reducibility intersection. It also records
  the square-discriminant genus-2 route and its complementary nonsquare
  predicate `D_m(U(x))=2`.
- The same report identifies that complementary nonsquare contribution with
  the second GCD degree
  `d₂=deg gcd(X^q−X, C_m, Q^((q−1)/2)+1)` under FU791's stated identities.

Consequently, `d₂` is the independent arithmetic input still needed to
evaluate the target through this split. The saved identity
`Π ≡ (d₁−1)+d₂ (mod 2)` together with `d₁=979012` implies `d₂` is even only
after assuming the saved target bit `Π=1`; using that deduction to prove
`Π=1` would be circular. The report records no independent evaluation of
this GCD degree. This continuation did not find a source-bound value or
certificate for it, and did not run a GCD, calculation, Lean build, or test.

This cross-check supersedes any reading of the preceding section as a new
Dickson-image characterization or as progress toward an evaluated `W`.
The genuine remaining options are an independently checked `d₂` parity
certificate, an independently evaluated full curve/Frobenius bit with its
own source and same-curve binding, or a proof of the corresponding complete
orbit XOR. All still require an exact source-to-statistic binding; the saved
value alone does not close the arithmetic or selected-S² geometric gate.

## 2026-12-05 provenance check — F125 helper is not an Fq9 d₂ result

The 2026-12-02 report names hashes for `n9_d2_pole_correction_f125.py`,
`result.json`, and `environment.json`, and records `q=125`, 121 direct affine
points, `Fq9_enumeration=false`, and `d2_q5_9_evaluated=false`. The report
uses that saved F125 check to obtain the genus-9 curve's `N₃ mod 4`; it does
not evaluate the second GCD or `d₂` over `F_(5^9)`.

Read-only inventory in this continuation searched the Science
`math/hodge/4d` tree, `[ローカルパス省略]`, and
`[ローカルパス省略]` for the named script and
matching result/environment artifacts. No matching file path was returned.
A content search for the exact `d2_q5_9_evaluated` field found only the
2026-12-02 report. This is a bounded inventory result, not proof the files do
not exist elsewhere. The report excerpt also does not supply their physical
path, so the recorded hashes cannot be independently rebound to current
bytes in this check. No F125 script was executed or reconstructed.

Accordingly, the saved F125 record is useful only for its stated small-field
curve-count result. It cannot serve as an independent `d₂` witness, nor as
an evaluation of the complementary nonsplit sum. The next arithmetic input
remains either an independently source-bound `d₂ mod 2` certificate or an
independent same-curve N9 parity producer; the `Π`-to-`d₂` subtraction is
still circular as a producer of `Π`.
