import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Data.ZMod.Basic
import Mathlib.RingTheory.Ideal.Maps
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

noncomputable section
namespace DicksonK3.GaussianResidue

abbrev GaussianIntModel := QuadraticAlgebra ℤ (-1) 0
abbrev F5 := ZMod 5
local instance : Fact (Nat.Prime 5) := ⟨by decide⟩

def gaussianI : GaussianIntModel := ⟨0, 1⟩

def residueAtTwoMinusI : GaussianIntModel →+* F5 where
  toFun z := (z.re : F5) + 2 * (z.im : F5)
  map_zero' := by simp
  map_one' := by change (1 : F5) + 2 * 0 = 1; ring
  map_add' x y := by
    simp only [QuadraticAlgebra.re_add, QuadraticAlgebra.im_add, Int.cast_add]
    ring
  map_mul' x y := by
    simp only [QuadraticAlgebra.re_mul, QuadraticAlgebra.im_mul,
      Int.cast_add, Int.cast_mul, Int.cast_neg, Int.cast_zero,
      Int.cast_one]
    have h4 : (4 : F5) = -1 := by
      calc
        (4 : F5) = (5 : F5) - 1 := by norm_num
        _ = -1 := by
          have h5 : (5 : F5) = 0 := ZMod.natCast_self 5
          rw [h5]
          ring
    ring_nf
    rw [h4]
    ring

theorem residue_i : residueAtTwoMinusI gaussianI = 2 := by
  change (0 : F5) + 2 * 1 = 2
  norm_num

theorem residue_two_minus_i : residueAtTwoMinusI (2 - gaussianI) = 0 := by
  change (2 : F5) + 2 * (-1) = 0
  norm_num

theorem two_minus_i_mem_kernel :
    2 - gaussianI ∈ RingHom.ker residueAtTwoMinusI := by
  rw [RingHom.mem_ker]
  exact residue_two_minus_i

theorem kernel_contains_principal_two_minus_i :
    Ideal.span ({2 - gaussianI} : Set GaussianIntModel) ≤
      RingHom.ker residueAtTwoMinusI := by
  apply Ideal.span_le.2
  intro z hz
  rw [Set.mem_singleton_iff.mp hz]
  exact two_minus_i_mem_kernel

theorem residue_surjective : Function.Surjective residueAtTwoMinusI := by
  intro z
  refine ⟨(z.val : GaussianIntModel), ?_⟩
  simp [residueAtTwoMinusI]


theorem kernel_eq_principal_two_minus_i :
    RingHom.ker residueAtTwoMinusI =
      Ideal.span ({2 - gaussianI} : Set GaussianIntModel) := by
  apply le_antisymm
  · intro z hz
    rw [RingHom.mem_ker] at hz
    have hmod : ((z.re + 2 * z.im : ℤ) : F5) = 0 := by
      change ((z.re : F5) + 2 * (z.im : F5)) = 0 at hz
      simpa [Int.cast_add, Int.cast_mul] using hz
    have hdvd : (5 : ℤ) ∣ z.re + 2 * z.im :=
      (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp hmod
    obtain ⟨d, hd⟩ := hdvd
    have hcdvd : (5 : ℤ) ∣ 2 * z.re - z.im := by
      refine ⟨2 * d - z.im, ?_⟩
      nlinarith [hd]
    obtain ⟨c, hc⟩ := hcdvd
    let q : GaussianIntModel := ⟨c, d⟩
    have hprod : (2 - gaussianI) * q = z := by
      apply QuadraticAlgebra.ext
      · simp only [QuadraticAlgebra.re_mul, q, gaussianI,
          QuadraticAlgebra.re_sub, QuadraticAlgebra.im_sub,
          QuadraticAlgebra.re_ofNat, QuadraticAlgebra.im_ofNat]
        norm_num
        nlinarith [hc, hd]
      · simp only [QuadraticAlgebra.im_mul, q, gaussianI,
          QuadraticAlgebra.re_sub, QuadraticAlgebra.im_sub,
          QuadraticAlgebra.re_ofNat, QuadraticAlgebra.im_ofNat]
        norm_num
        nlinarith [hc, hd]
    rw [Ideal.mem_span_singleton]
    exact ⟨q, hprod.symm⟩
  · exact kernel_contains_principal_two_minus_i


theorem principal_two_minus_i_is_maximal :
    (Ideal.span ({2 - gaussianI} : Set GaussianIntModel)).IsMaximal := by
  rw [← kernel_eq_principal_two_minus_i]
  exact RingHom.ker_isMaximal_of_surjective residueAtTwoMinusI residue_surjective

theorem five_mem_principal_two_minus_i :
    (5 : GaussianIntModel) ∈ Ideal.span ({2 - gaussianI} : Set GaussianIntModel) := by
  rw [Ideal.mem_span_singleton]
  refine ⟨2 + gaussianI, ?_⟩
  apply QuadraticAlgebra.ext
  · simp [gaussianI, QuadraticAlgebra.re_mul, QuadraticAlgebra.re_sub,
      QuadraticAlgebra.im_sub, QuadraticAlgebra.re_add,
      QuadraticAlgebra.im_add, QuadraticAlgebra.re_ofNat,
      QuadraticAlgebra.im_ofNat]
  · simp [gaussianI, QuadraticAlgebra.im_mul, QuadraticAlgebra.re_sub,
      QuadraticAlgebra.im_sub, QuadraticAlgebra.re_add,
      QuadraticAlgebra.im_add, QuadraticAlgebra.re_ofNat,
      QuadraticAlgebra.im_ofNat]


#print axioms principal_two_minus_i_is_maximal
#print axioms five_mem_principal_two_minus_i
#print axioms kernel_eq_principal_two_minus_i
#print axioms residue_surjective
#print axioms residueAtTwoMinusI
#print axioms residue_i
#print axioms residue_two_minus_i
#print axioms two_minus_i_mem_kernel
#print axioms kernel_contains_principal_two_minus_i
end DicksonK3.GaussianResidue
