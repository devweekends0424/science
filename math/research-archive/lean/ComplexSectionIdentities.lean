import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Data.Complex.Basic
import Mathlib.Algebra.Polynomial.Basic

noncomputable section
namespace DicksonK3.ComplexSection
open Polynomial

def p7 : Polynomial ℂ := X ^ 7 - 7 * X ^ 5 + 14 * X ^ 3 - 7 * X
def coeffA : Polynomial ℂ := p7 + 1
def coeffB : Polynomial ℂ := 2 * p7 + 1

def infinityA4Quotient : Polynomial ℂ :=
  1 - 7 * X ^ 2 + 14 * X ^ 4 - 7 * X ^ 6 + X ^ 7
def infinityA6Quotient : Polynomial ℂ :=
  2 * X ^ 3 - 14 * X ^ 5 + 28 * X ^ 7 - 14 * X ^ 9 + X ^ 10
def sectionU : Polynomial ℂ := Polynomial.C (3 * Complex.I) * X ^ 5
def sectionV : Polynomial ℂ := -2 * X ^ 3

theorem section_y_square : (3 * Complex.I : ℂ) ^ 2 = -9 := by
  calc
    (3 * Complex.I) ^ 2 = 3 ^ 2 * Complex.I ^ 2 := by rw [mul_pow]
    _ = -9 := by rw [Complex.I_sq]; norm_num

theorem section_y_square_C :
    (Polynomial.C (3 * Complex.I) : Polynomial ℂ) ^ 2 = Polynomial.C (-9) := by
  rw [← C_pow, section_y_square]

theorem C_neg_two : Polynomial.C (-2 : ℂ) = (-2 : Polynomial ℂ) := by
  rw [map_neg, Polynomial.C_ofNat]

theorem C_neg_one : Polynomial.C (-1 : ℂ) = (-1 : Polynomial ℂ) := by
  rw [map_neg, Polynomial.C_1]

theorem coefficient_section_combination :
    coeffA * Polynomial.C (-2 : ℂ) + coeffB = Polynomial.C (-1) := by
  unfold coeffA coeffB
  rw [C_neg_two, C_neg_one]
  ring

theorem section_on_fixed_generic_fiber :
    Polynomial.C ((3 * Complex.I : ℂ) ^ 2) =
      Polynomial.C (-2 : ℂ) ^ 3 + coeffA * Polynomial.C (-2 : ℂ) + coeffB := by
  rw [section_y_square]
  rw [show Polynomial.C (-2 : ℂ) ^ 3 = Polynomial.C (-8) by
    rw [← C_pow]
    congr 1
    norm_num]
  conv_rhs => rw [add_assoc, coefficient_section_combination]
  rw [C_neg_one]
  have hneg8 : Polynomial.C (-8 : ℂ) = (-8 : Polynomial ℂ) := by
    rw [map_neg, Polynomial.C_ofNat]
  have hneg9 : Polynomial.C (-9 : ℂ) = (-9 : Polynomial ℂ) := by
    rw [map_neg, Polynomial.C_ofNat]
  rw [hneg9, hneg8]
  ring

theorem section_lifts_to_infinity_chart :
    sectionU ^ 2 - X * sectionV ^ 3 -
      infinityA4Quotient * sectionV - infinityA6Quotient = 0 := by
  simp only [sectionU, sectionV, mul_pow, section_y_square_C,
    infinityA4Quotient, infinityA6Quotient]
  have hneg9 : Polynomial.C (-9 : ℂ) = (-9 : Polynomial ℂ) := by
    rw [map_neg, Polynomial.C_ofNat]
  rw [hneg9]
  ring

#print axioms section_y_square
#print axioms section_y_square_C
#print axioms C_neg_two
#print axioms C_neg_one
#print axioms coefficient_section_combination
#print axioms section_on_fixed_generic_fiber
#print axioms section_lifts_to_infinity_chart
end DicksonK3.ComplexSection
