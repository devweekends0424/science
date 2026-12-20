import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
Point-level chart coverage for the tangent-cone conic used by the Dickson K3
infinity blow-up calculations. This is a field-valued statement about the
equation `y^2 = s*x`; it does not construct a blow-up scheme or its atlas.
-/

namespace DicksonK3.ExceptionalConic

/-- Every nonzero field-valued point of `y^2 = s*x` has coordinates in at least
one standard affine chart, and the corresponding chart equation holds.

The three branches are the `s ≠ 0`, `x ≠ 0`, and `y ≠ 0` charts, with
coordinates `(x/s,y/s)`, `(s/x,y/x)`, and `(s/y,x/y)` respectively. -/
theorem point_has_standard_affine_chart {K : Type*} [Field K]
    (s x y : K) (hconic : y ^ 2 = s * x)
    (hne : (s, x, y) ≠ (0, 0, 0)) :
    (s ≠ 0 ∧ ∃ u v : K, x = s * u ∧ y = s * v ∧ v ^ 2 = u) ∨
    (x ≠ 0 ∧ ∃ u v : K, s = x * u ∧ y = x * v ∧ v ^ 2 = u) ∨
    (y ≠ 0 ∧ ∃ u v : K, s = y * u ∧ x = y * v ∧ u * v = 1) := by
  by_cases hs : s = 0
  · by_cases hx : x = 0
    · have hy : y ≠ 0 := by
        intro hy
        apply hne
        simp [hs, hx, hy]
      right
      right
      refine ⟨hy, s / y, x / y, ?_, ?_, ?_⟩
      · field_simp [hy]
      · field_simp [hy]
      · field_simp [hy]
        rw [hconic]
    · right
      left
      refine ⟨hx, s / x, y / x, ?_, ?_, ?_⟩
      · field_simp [hx]
      · field_simp [hx]
      · field_simp [hx]
        rw [hconic]
        ring
  · left
    refine ⟨hs, x / s, y / s, ?_, ?_, ?_⟩
    · field_simp [hs]
    · field_simp [hs]
    · field_simp [hs]
      rw [hconic]

#print axioms DicksonK3.ExceptionalConic.point_has_standard_affine_chart

end DicksonK3.ExceptionalConic
