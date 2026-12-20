import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Data.Rat.Defs
import Mathlib.Data.Rat.Denumerable
import Mathlib.Tactic.Ring

namespace DicksonK3.TraceNormalization

open Polynomial

noncomputable section

/-- Degree-six polynomial reconstructed from the saved normalized Newton
coefficient vector. Its name is local to this formalization; the trace-chain
source does not use the name `H`. -/
def reconstructedH : ℚ[X] :=
  5 * X ^ 6 - 3 * X ^ 5 - X ^ 4 + 5 * X ^ 3 - X ^ 2 - 3 * X + 5

/-- The exact degree-eighteen raw-eigenvalue residual polynomial stored in the
trace-chain result. -/
def rawResidual : ℚ[X] :=
  X ^ 18 - 75 * X ^ 15 - 3125 * X ^ 12 + 1953125 * X ^ 9 -
    48828125 * X ^ 6 - 18310546875 * X ^ 3 + 3814697265625

/-- The normalized degree-eighteen Newton candidate used by the finite-field
Frobenius chain, written over `ℚ` before denominator clearing and reduction. -/
def normalizedNewton : ℚ[X] :=
  X ^ 18 - C (3 / 5 : ℚ) * X ^ 15 - C (1 / 5 : ℚ) * X ^ 12 + X ^ 9 -
    C (1 / 5 : ℚ) * X ^ 6 - C (3 / 5 : ℚ) * X ^ 3 + 1

/-- Exact arithmetic normalization of the recorded raw residual polynomial.
This statement concerns only the displayed coefficient vectors. -/
theorem rawResidual_eq_scaled_reconstructedH :
    rawResidual = C ((5 : ℚ) ^ 17) *
      reconstructedH.comp (C ((1 : ℚ) / 125) * X ^ 3) := by
  apply Polynomial.funext
  intro t
  simp [rawResidual, reconstructedH]
  ring

/-- The reconstructed degree-six polynomial produces the normalized
degree-eighteen Newton candidate by the substitution `V = X^3`. -/
theorem normalizedNewton_eq_reconstructedH_cube :
    normalizedNewton = C ((1 : ℚ) / 5) * reconstructedH.comp (X ^ 3) := by
  apply Polynomial.funext
  intro t
  simp [normalizedNewton, reconstructedH]
  ring

/-- The exact raw residual from the saved trace table is the degree-eighteen
candidate after undoing the eigenvalue normalization `β = T/5`. This is an
arithmetic identity of the displayed polynomials; it does not assert that
either polynomial is geometric Frobenius. -/
theorem rawResidual_eq_scaled_normalizedNewton :
    rawResidual = C ((5 : ℚ) ^ 18) *
      normalizedNewton.comp (C ((1 : ℚ) / 5) * X) := by
  apply Polynomial.funext
  intro t
  simp [rawResidual, normalizedNewton]
  ring

#print axioms rawResidual_eq_scaled_reconstructedH
#print axioms normalizedNewton_eq_reconstructedH_cube
#print axioms rawResidual_eq_scaled_normalizedNewton

end

end DicksonK3.TraceNormalization
