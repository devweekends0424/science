import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Tactic.Ring

open Polynomial

namespace DicksonK3.DiscriminantDickson

noncomputable section

/-- The degree-seven Dickson polynomial used by the fixed Dickson K3 model. -/
def p7 : ℤ[X] := X ^ 7 - 7 * X ^ 5 + 14 * X ^ 3 - 7 * X

/-- Exact derivative identity controlling multiple roots of the finite
discriminant in characteristics other than 7. -/
theorem p7_dickson_derivative_identity :
    (X ^ 2 - C (4 : ℤ)) * (derivative p7) ^ 2 =
      C (49 : ℤ) * (p7 ^ 2 - C (4 : ℤ)) := by
  norm_num [p7, Polynomial.derivative_sub, Polynomial.derivative_add,
    Polynomial.derivative_mul, Polynomial.derivative_X_pow]
  ring

end

end DicksonK3.DiscriminantDickson

#print axioms DicksonK3.DiscriminantDickson.p7_dickson_derivative_identity
