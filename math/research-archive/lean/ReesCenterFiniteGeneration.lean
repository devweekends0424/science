import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Basic
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Scheme
import Mathlib.Algebra.DirectSum.Ring
import Mathlib.Data.ZMod.Basic
import Mathlib.RingTheory.ReesAlgebra
import Mathlib.RingTheory.GradedAlgebra.Basic

namespace DicksonK3.ReesChart

open DirectSum

abbrev F5 := ZMod 5
abbrev Ambient := MvPolynomial (Fin 3) F5

/-- The affine ambient ring for the local blow-up center, with variables
`0=s`, `1=x`, and `2=y`. -/
noncomputable def centerIdeal : Ideal Ambient :=
  Ideal.span (Set.range fun i : Fin 3 => MvPolynomial.X i)

abbrev ReesDirectSum := ⨁ n, ↥(centerIdeal ^ n)

theorem centerIdeal_fg : centerIdeal.FG := by
  refine ⟨Finset.univ.image (fun i : Fin 3 => MvPolynomial.X i), ?_⟩
  simp [centerIdeal]

theorem centerCoordinate_mem (i : Fin 3) :
    MvPolynomial.X i ∈ centerIdeal := by
  exact Ideal.subset_span ⟨i, rfl⟩

/-- Each of the three center coordinates determines an actual degree-one
element of the embedded Rees subalgebra. This is the algebraic input needed
for the corresponding candidate Proj standard opens. -/
theorem centerCoordinate_degreeOne_rees_mem (i : Fin 3) :
    Polynomial.monomial 1 (MvPolynomial.X i) ∈
      reesAlgebra centerIdeal := by
  rw [reesAlgebra.monomial_mem]
  simpa [centerIdeal] using centerCoordinate_mem i

/-- The embedded Rees subalgebra of this three-coordinate center is finitely
generated as an ambient algebra. This does not yet provide an `ℕ`-graded ring
structure or its Proj scheme. -/
theorem centerRees_fg :
    (reesAlgebra centerIdeal).FG :=
  reesAlgebra.fg centerIdeal_fg

/-- The finite set of three coordinate monomials generates the whole embedded
Rees subalgebra as an F5 algebra. This proves generation in the embedding;
the graded direct-sum structure required to form Proj is still separate. -/
theorem centerRees_generated_by_coordinate_monomials :
    Algebra.adjoin Ambient
      (Set.range fun i : Fin 3 =>
        Polynomial.monomial 1 (MvPolynomial.X i)) =
      reesAlgebra centerIdeal := by
  rw [← adjoin_monomial_eq_reesAlgebra centerIdeal]
  change Algebra.adjoin Ambient
      (Set.range fun i : Fin 3 =>
        Polynomial.monomial 1 (MvPolynomial.X i)) =
      Algebra.adjoin Ambient
        (Submodule.map
          (Polynomial.monomial 1 : Ambient →ₗ[Ambient] Polynomial Ambient)
          centerIdeal : Set (Polynomial Ambient))
  rw [centerIdeal, Submodule.map_span, Algebra.adjoin_span]
  apply congrArg (Algebra.adjoin Ambient)
  ext p
  simp

/-- The direct sum of powers of the center carries its canonical
commutative-semiring structure from multiplication of ideal powers. -/
noncomputable def centerPowerDirectSumCommSemiring :
    CommSemiring ReesDirectSum := inferInstance

/-- Each affine center coordinate gives an actual homogeneous degree-one
element in the direct-sum Rees algebra. -/
noncomputable def centerCoordinate_directSum (i : Fin 3) : ReesDirectSum :=
  DirectSum.of (fun n : ℕ => ↥(centerIdeal ^ n)) 1
    ⟨MvPolynomial.X i, by simpa using centerCoordinate_mem i⟩

/-- Send the degree-`n` coefficient of the external Rees direct sum to its
degree-`n` monomial in the ambient polynomial ring. -/
noncomputable def reesComponentToPolynomial (n : ℕ) :
    ↥(centerIdeal ^ n) →+ Polynomial Ambient where
  toFun r := Polynomial.monomial n (r : Ambient)
  map_zero' := by simp
  map_add' _ _ := by simp

/-- The canonical graded multiplication on `⨁ n, I^n` maps to multiplication
of polynomials under the homogeneous monomial embedding. -/
noncomputable def reesDirectSumToPolynomial :
    ReesDirectSum →+* Polynomial Ambient :=
  DirectSum.liftRingHom
    (A := fun n : ℕ => ↥(centerIdeal ^ n))
    (R := Polynomial Ambient)
    ⟨(fun {n} => reesComponentToPolynomial n), by
      simp [reesComponentToPolynomial]
    , by
      intro i j ai aj
      simp [reesComponentToPolynomial, Polynomial.monomial_mul_monomial]
    ⟩

/-- Under the direct-sum-to-polynomial map, each chosen homogeneous coordinate
generator is exactly the corresponding degree-one monomial in the embedded
Rees algebra. -/
@[simp] theorem reesDirectSumToPolynomial_centerCoordinate (i : Fin 3) :
    reesDirectSumToPolynomial (centerCoordinate_directSum i) =
      Polynomial.monomial 1 (MvPolynomial.X i) := by
  simp [reesDirectSumToPolynomial, centerCoordinate_directSum,
    reesComponentToPolynomial]


/-- The degree-n homogeneous component embeds into the Rees algebra. -/
noncomputable def reesDegreeMap (n : ℕ) :
    ↥(centerIdeal ^ n) →ₗ[Ambient] reesAlgebra centerIdeal where
  toFun a := ⟨Polynomial.monomial n (a : Ambient),
    reesAlgebra.monomial_mem.mpr a.property⟩
  map_add' a b := by
    apply Subtype.ext
    simp
  map_smul' r a := by
    apply Subtype.ext
    apply Polynomial.ext
    intro m
    simp [Polynomial.coeff_monomial]

/-- The internal degree-n submodule of the embedded Rees algebra. -/
noncomputable def reesDegreeSubmodule (n : ℕ) :
    Submodule Ambient (reesAlgebra centerIdeal) :=
  LinearMap.range (reesDegreeMap n)

noncomputable def reesDegreeEquiv (n : ℕ) :
    ↥(centerIdeal ^ n) ≃ₗ[Ambient] reesDegreeSubmodule n :=
  LinearEquiv.ofInjective (reesDegreeMap n) (by
    intro a b hab
    apply Subtype.ext
    have hcoeff := congrArg (fun p : Polynomial Ambient => p.coeff n) (congrArg Subtype.val hab)
    simpa [reesDegreeMap] using hcoeff)

noncomputable def reesGradedPartsAddEquiv :
    ReesDirectSum ≃+ ⨁ n, reesDegreeSubmodule n :=
  DirectSum.congrAddEquiv fun n => (reesDegreeEquiv n).toAddEquiv


instance reesDegreeSubmodule_gradedMonoid :
    SetLike.GradedMonoid reesDegreeSubmodule where
  one_mem := by
    refine ⟨⟨1, by simp⟩, ?_⟩
    apply Subtype.ext
    simp [reesDegreeMap]
  mul_mem {i j} {a b} ha hb := by
    obtain ⟨x, rfl⟩ := LinearMap.mem_range.mp ha
    obtain ⟨y, rfl⟩ := LinearMap.mem_range.mp hb
    refine ⟨⟨(x : Ambient) * (y : Ambient), ?_⟩, ?_⟩
    · rw [pow_add]
      exact Ideal.mul_mem_mul x.property y.property
    · apply Subtype.ext
      simp [reesDegreeMap, Polynomial.monomial_mul_monomial]

/-- Coefficient extraction recovers the corresponding ideal-power component. -/
theorem reesDirectSum_coeff (n : ℕ) (x : ReesDirectSum) :
    (reesDirectSumToPolynomial x).coeff n = (x n : Ambient) := by
  classical
  induction x using DirectSum.induction_on with
  | zero => simp
  | of i a =>
      by_cases h : i = n
      · subst n
        simp [reesDirectSumToPolynomial, reesComponentToPolynomial]
      · simp [reesDirectSumToPolynomial, reesComponentToPolynomial,
          DirectSum.of_apply, Polynomial.coeff_monomial, h]
  | add x y hx hy => simp [hx, hy]

theorem reesDirectSumToPolynomial_injective :
    Function.Injective reesDirectSumToPolynomial := by
  intro x y hxy
  apply DirectSum.ext_component Ambient
  intro n
  apply Subtype.ext
  have hcoeff := congrArg (fun p : Polynomial Ambient => p.coeff n) hxy
  have hx := reesDirectSum_coeff n x
  have hy := reesDirectSum_coeff n y
  have hval : (x n : Ambient) = (y n : Ambient) := hx.symm.trans (hcoeff.trans hy)
  change (x n : Ambient) = (y n : Ambient)
  exact hval

theorem reesDirectSumToPolynomial_mem (x : ReesDirectSum) :
    reesDirectSumToPolynomial x ∈ reesAlgebra centerIdeal := by
  rw [mem_reesAlgebra_iff]
  intro n
  rw [reesDirectSum_coeff]
  exact (x n).property

theorem reesDirectSumToPolynomial_surjective_to_rees :
    ∀ p : reesAlgebra centerIdeal,
      ∃ x : ReesDirectSum, reesDirectSumToPolynomial x = p.1 := by
  intro p
  let coeffSub (i : ℕ) : ↥(centerIdeal ^ i) :=
    ⟨p.1.coeff i, (mem_reesAlgebra_iff centerIdeal p.1).mp p.2 i⟩
  let x : ReesDirectSum :=
    DirectSum.mk (fun i : ℕ => ↥(centerIdeal ^ i)) p.1.support
      (fun i => coeffSub i.1)
  refine ⟨x, ?_⟩
  apply Polynomial.ext
  intro n
  rw [reesDirectSum_coeff]
  by_cases hn : n ∈ p.1.support
  · have hxval : x n = coeffSub n := by
      dsimp [x]
      exact DirectSum.mk_apply_of_mem hn
    rw [hxval]
  · have hxzero : x n = 0 := by
      dsimp [x]
      rw [DirectSum.mk_apply_of_notMem hn]
    rw [hxzero]
    have hzero : p.1.coeff n = 0 := by
      by_contra hne
      exact hn (Polynomial.mem_support_iff.mpr hne)
    exact hzero.symm

noncomputable def reesDirectSumToReesAlgebra :
    ReesDirectSum →+* reesAlgebra centerIdeal :=
  reesDirectSumToPolynomial.codRestrict (reesAlgebra centerIdeal)
    reesDirectSumToPolynomial_mem

noncomputable def reesDirectSumToReesAlgebraRingEquiv :
    ReesDirectSum ≃+* reesAlgebra centerIdeal :=
  RingEquiv.ofBijective reesDirectSumToReesAlgebra ⟨by
    intro x y h
    apply reesDirectSumToPolynomial_injective
    exact congrArg Subtype.val h,
    fun p => by
      obtain ⟨x, hx⟩ := reesDirectSumToPolynomial_surjective_to_rees p
      exact ⟨x, Subtype.ext hx⟩⟩

noncomputable def reesAlgebraToGradedPartsAddEquiv :
    reesAlgebra centerIdeal ≃+ ⨁ n, reesDegreeSubmodule n :=
  reesDirectSumToReesAlgebraRingEquiv.symm.toAddEquiv.trans reesGradedPartsAddEquiv


theorem reesDirectSumToReesAlgebra_of (n : ℕ) (a : ↥(centerIdeal ^ n)) :
    reesDirectSumToReesAlgebra (DirectSum.of (fun i : ℕ => ↥(centerIdeal ^ i)) n a) =
      reesDegreeMap n a := by
  apply Subtype.ext
  simp [reesDirectSumToReesAlgebra, reesDirectSumToPolynomial,
    reesComponentToPolynomial, reesDegreeMap]

theorem reesAlgebraToGradedPartsAddEquiv_homogeneous
    (n : ℕ) (a : ↥(centerIdeal ^ n)) :
    reesAlgebraToGradedPartsAddEquiv (reesDegreeMap n a) =
      DirectSum.of (fun i : ℕ => ↥(reesDegreeSubmodule i)) n
        (reesDegreeEquiv n a) := by
  have h := reesDirectSumToReesAlgebra_of n a
  have h' : reesDirectSumToReesAlgebraRingEquiv
      (DirectSum.of (fun i : ℕ => ↥(centerIdeal ^ i)) n a) = reesDegreeMap n a := h
  conv_lhs => rw [← h']
  simp [reesAlgebraToGradedPartsAddEquiv, reesGradedPartsAddEquiv,
    DirectSum.congrAddEquiv, reesDegreeEquiv]
  rfl

theorem reesGradedPartsAddEquiv_rightInverse (x : ⨁ n, reesDegreeSubmodule n) :
    reesAlgebraToGradedPartsAddEquiv
      (DirectSum.coeAddMonoidHom reesDegreeSubmodule x) = x := by
  induction x using DirectSum.induction_on with
  | zero => simp [reesAlgebraToGradedPartsAddEquiv]
  | of n a =>
      obtain ⟨b, hb⟩ := LinearMap.mem_range.mp a.property
      have ha : reesDegreeEquiv n b = a := Subtype.ext hb
      rw [DirectSum.coeAddMonoidHom_of, ← ha]
      exact reesAlgebraToGradedPartsAddEquiv_homogeneous n b
  | add x y hx hy => simp only [map_add, hx, hy]

theorem reesAlgebraToGradedPartsAddEquiv_leftInverse (x : reesAlgebra centerIdeal) :
    DirectSum.coeAddMonoidHom reesDegreeSubmodule
      (reesAlgebraToGradedPartsAddEquiv x) = x := by
  apply reesAlgebraToGradedPartsAddEquiv.injective
  simpa using reesGradedPartsAddEquiv_rightInverse
    (reesAlgebraToGradedPartsAddEquiv x)

noncomputable def reesAlgebraGradedDecomposition :
    DirectSum.Decomposition reesDegreeSubmodule :=
  DirectSum.Decomposition.ofAddHom
    (M := reesAlgebra centerIdeal)
    (σ := Submodule Ambient (reesAlgebra centerIdeal))
    (ℳ := reesDegreeSubmodule)
    reesAlgebraToGradedPartsAddEquiv.toAddMonoidHom
    (by
      apply AddMonoidHom.ext
      intro x
      exact reesAlgebraToGradedPartsAddEquiv_leftInverse x)
    (by
      apply AddMonoidHom.ext
      intro x
      exact reesGradedPartsAddEquiv_rightInverse x)

noncomputable instance reesAlgebra_gradedRing :
    GradedRing reesDegreeSubmodule :=
  { reesDegreeSubmodule_gradedMonoid, reesAlgebraGradedDecomposition with }

noncomputable instance reesAlgebra_gradedAlgebra :
    GradedAlgebra reesDegreeSubmodule := inferInstance

/-- The degree-one Rees generator associated to a coordinate of the blow-up
center `(s,x,y)`. -/
noncomputable def centerCoordinate_rees (i : Fin 3) : reesAlgebra centerIdeal :=
  reesDegreeMap 1 ⟨MvPolynomial.X i, by simpa using centerCoordinate_mem i⟩

/-- The degree-zero component contains every scalar from the affine ambient
ring. -/
theorem ambientScalar_mem_reesDegreeZero (r : Ambient) :
    (algebraMap Ambient (reesAlgebra centerIdeal) r) ∈ reesDegreeSubmodule 0 := by
  change _ ∈ LinearMap.range (reesDegreeMap 0)
  refine ⟨⟨r, ?_⟩, ?_⟩
  · simp [centerIdeal]
  · apply Subtype.ext
    simp [reesDegreeMap]

/-- The three degree-one coordinates generate the Rees algebra over its
degree-zero component. -/
theorem centerRees_generated_over_degreeZero :
    Algebra.adjoin (reesDegreeSubmodule 0) (Set.range centerCoordinate_rees) = ⊤ := by
  let generators : Fin 3 → Polynomial Ambient :=
    fun i => Polynomial.monomial 1 (MvPolynomial.X i)
  have hpoly : ∀ p : Polynomial Ambient,
      p ∈ Algebra.adjoin Ambient (Set.range generators) →
        ∃ z : reesAlgebra centerIdeal,
          (z : Polynomial Ambient) = p ∧
            z ∈ Algebra.adjoin (reesDegreeSubmodule 0) (Set.range centerCoordinate_rees) := by
    intro p hp
    refine Algebra.adjoin_induction (s := Set.range generators)
      (p := fun p _ => ∃ z : reesAlgebra centerIdeal,
        (z : Polynomial Ambient) = p ∧
          z ∈ Algebra.adjoin (reesDegreeSubmodule 0) (Set.range centerCoordinate_rees))
      (fun p hp' => by
        obtain ⟨i, rfl⟩ := hp'
        exact ⟨centerCoordinate_rees i, by
          simp [centerCoordinate_rees, reesDegreeMap, generators],
          Algebra.subset_adjoin ⟨i, rfl⟩⟩)
      (fun r => by
        let z : reesAlgebra centerIdeal := algebraMap Ambient (reesAlgebra centerIdeal) r
        have hz0 : z ∈ reesDegreeSubmodule 0 := by
          exact ambientScalar_mem_reesDegreeZero r
        refine ⟨z, ?_, ?_⟩
        · simp [z]
        · exact Subalgebra.algebraMap_mem _
            (⟨z, hz0⟩ : reesDegreeSubmodule 0))
      (fun p q hp hq ihp ihq => by
        obtain ⟨zp, hzp, hzpmem⟩ := ihp
        obtain ⟨zq, hzq, hzqmem⟩ := ihq
        refine ⟨zp + zq, ?_, add_mem hzpmem hzqmem⟩
        simp [hzp, hzq])
      (fun p q hp hq ihp ihq => by
        obtain ⟨zp, hzp, hzpmem⟩ := ihp
        obtain ⟨zq, hzq, hzqmem⟩ := ihq
        refine ⟨zp * zq, ?_, mul_mem hzpmem hzqmem⟩
        simp [hzp, hzq])
      hp
  apply eq_top_iff.mpr
  intro z hz
  have hgenEq : Algebra.adjoin Ambient (Set.range generators) =
      reesAlgebra centerIdeal := by
    simpa [generators] using centerRees_generated_by_coordinate_monomials
  have hgen : (z : Polynomial Ambient) ∈ Algebra.adjoin Ambient (Set.range generators) := by
    rw [hgenEq]
    exact z.property
  obtain ⟨w, hw, hwm⟩ := hpoly (z : Polynomial Ambient) hgen
  have : w = z := Subtype.ext hw
  simpa [this] using hwm

/-- The standard opens of the three degree-one Rees coordinates cover the
projective spectrum of the internally graded Rees algebra. -/
theorem centerCoordinate_proj_basicOpen_cover :
    (⨆ i : Fin 3,
      AlgebraicGeometry.Proj.basicOpen reesDegreeSubmodule (centerCoordinate_rees i)) = ⊤ := by
  apply AlgebraicGeometry.Proj.iSup_basicOpen_eq_top'
  · intro i
    exact ⟨1, ⟨⟨MvPolynomial.X i, by simpa using centerCoordinate_mem i⟩, rfl⟩⟩
  · exact centerRees_generated_over_degreeZero

/-- Each chosen coordinate is homogeneous of degree one in the internal
grading of the embedded Rees algebra. -/
theorem centerCoordinate_rees_mem_degreeOne (i : Fin 3) :
    centerCoordinate_rees i ∈ reesDegreeSubmodule 1 := by
  change reesDegreeMap 1
    ⟨MvPolynomial.X i, by simpa using centerCoordinate_mem i⟩ ∈
      LinearMap.range (reesDegreeMap 1)
  exact LinearMap.mem_range_self _ _

/-- The `D₊(sT)`, `D₊(xT)`, and `D₊(yT)` pieces of this specific Rees Proj
are identified by Mathlib's `projIsoSpec` with their degree-zero homogeneous
localization spectra. This does not identify those rings with polynomial
blow-up chart rings. -/
noncomputable def centerCoordinate_projIsoSpec (i : Fin 3) :=
  AlgebraicGeometry.projIsoSpec reesDegreeSubmodule (centerCoordinate_rees i)
    (centerCoordinate_rees_mem_degreeOne i) (by norm_num)

/-- The degree-zero localization corresponding to the candidate `sT` chart. -/
abbrev centerSChartAway :=
  HomogeneousLocalization.Away reesDegreeSubmodule (centerCoordinate_rees 0)

/-- In the candidate s-chart, `u = y/s`. -/
noncomputable def centerSChartU : centerSChartAway :=
  HomogeneousLocalization.Away.mk reesDegreeSubmodule
    (centerCoordinate_rees_mem_degreeOne 0) 1 (centerCoordinate_rees 2)
    (centerCoordinate_rees_mem_degreeOne 2)

/-- In the candidate s-chart, `v = x/s`. -/
noncomputable def centerSChartV : centerSChartAway :=
  HomogeneousLocalization.Away.mk reesDegreeSubmodule
    (centerCoordinate_rees_mem_degreeOne 0) 1 (centerCoordinate_rees 1)
    (centerCoordinate_rees_mem_degreeOne 1)

/-- Include each original affine coordinate in the degree-zero component of
the embedded Rees algebra. -/
noncomputable def centerAmbientDegreeZero : Ambient →+* reesDegreeSubmodule 0 where
  toFun r := ⟨algebraMap Ambient (reesAlgebra centerIdeal) r,
    ambientScalar_mem_reesDegreeZero r⟩
  map_one' := by
    apply Subtype.ext
    simp
  map_mul' r s := by
    apply Subtype.ext
    simp
  map_zero' := by
    apply Subtype.ext
    simp
  map_add' r s := by
    apply Subtype.ext
    simp

/-- The original affine ambient ring maps to the candidate `sT` chart. -/
noncomputable def centerSChartFromDegreeZero :
    reesDegreeSubmodule 0 →+* centerSChartAway :=
  { toFun := fun f => HomogeneousLocalization.mk
      ⟨0, f, 1, one_mem _⟩
    map_one' := rfl
    map_mul' f g := by
      apply HomogeneousLocalization.val_injective
      simp [HomogeneousLocalization.val_mk, Localization.mk_mul]
    map_zero' := rfl
    map_add' f g := by
      apply HomogeneousLocalization.val_injective
      simp [HomogeneousLocalization.val_mk, Localization.add_mk, add_comm f.1 g.1] }

noncomputable def centerAmbientToSChart : Ambient →+* centerSChartAway :=
  centerSChartFromDegreeZero.comp centerAmbientDegreeZero

/-- In the degree-zero `sT` chart localization, the affine coordinate `x` is
the exceptional chart coordinate `v = x/s` multiplied by `s`. -/
theorem centerSChartFromDegreeZero_val (r : reesDegreeSubmodule 0) :
    (centerSChartFromDegreeZero r).val =
      Localization.mk (r : reesAlgebra centerIdeal)
        (1 : Submonoid.powers (centerCoordinate_rees 0)) := by
  change HomogeneousLocalization.val
    (HomogeneousLocalization.mk
      (𝒜 := reesDegreeSubmodule)
      (x := Submonoid.powers (centerCoordinate_rees 0))
      ⟨0, r, 1, one_mem _⟩) = _
  simp only [HomogeneousLocalization.val_mk]
  apply congrArg (fun d : Submonoid.powers (centerCoordinate_rees 0) =>
    Localization.mk (r : reesAlgebra centerIdeal) d)
  apply Subtype.ext
  rfl

theorem centerSChartV_val :
    centerSChartV.val =
      Localization.mk (centerCoordinate_rees 1)
        (⟨centerCoordinate_rees 0,
          (show centerCoordinate_rees 0 ∈ Submonoid.powers (centerCoordinate_rees 0) by
            exact ⟨1, by simp⟩)⟩ :
          Submonoid.powers (centerCoordinate_rees 0)) := by
  simp only [centerSChartV, HomogeneousLocalization.Away.val_mk,
    pow_one]

theorem centerSChartU_val :
    centerSChartU.val =
      Localization.mk (centerCoordinate_rees 2)
        (⟨centerCoordinate_rees 0,
          (show centerCoordinate_rees 0 ∈ Submonoid.powers (centerCoordinate_rees 0) by
            exact ⟨1, by simp⟩)⟩ :
          Submonoid.powers (centerCoordinate_rees 0)) := by
  simp only [centerSChartU, HomogeneousLocalization.Away.val_mk,
    pow_one]

theorem centerAmbientToSChart_val (r : Ambient) :
    (centerAmbientToSChart r).val =
      Localization.mk (centerAmbientDegreeZero r : reesAlgebra centerIdeal)
        (1 : Submonoid.powers (centerCoordinate_rees 0)) := by
  change (centerSChartFromDegreeZero (centerAmbientDegreeZero r)).val = _
  exact centerSChartFromDegreeZero_val _

theorem centerSChart_x_eq_s_mul_v :
    centerAmbientToSChart (MvPolynomial.X 1) =
      centerAmbientToSChart (MvPolynomial.X 0) * centerSChartV := by
  apply HomogeneousLocalization.val_injective
  rw [centerAmbientToSChart_val, HomogeneousLocalization.val_mul,
    centerAmbientToSChart_val, centerSChartV_val]
  rw [Localization.mk_mul]
  simp only [Localization.mk_eq_mk']
  have hprod :
      (centerAmbientDegreeZero (MvPolynomial.X 0) : reesAlgebra centerIdeal) *
          centerCoordinate_rees 1 =
        centerCoordinate_rees 0 *
          (centerAmbientDegreeZero (MvPolynomial.X 1) : reesAlgebra centerIdeal) := by
    apply Subtype.ext
    simp [centerAmbientDegreeZero, centerCoordinate_rees, reesDegreeMap]
  rw [hprod]
  simp only [one_mul, IsLocalization.mk'_one]
  exact IsLocalization.eq_mk'_of_mul_eq (by simp [mul_comm])

theorem centerSChart_y_eq_s_mul_u :
    centerAmbientToSChart (MvPolynomial.X 2) =
      centerAmbientToSChart (MvPolynomial.X 0) * centerSChartU := by
  apply HomogeneousLocalization.val_injective
  rw [centerAmbientToSChart_val, HomogeneousLocalization.val_mul,
    centerAmbientToSChart_val, centerSChartU_val]
  rw [Localization.mk_mul]
  simp only [Localization.mk_eq_mk']
  have hprod :
      (centerAmbientDegreeZero (MvPolynomial.X 0) : reesAlgebra centerIdeal) *
          centerCoordinate_rees 2 =
        centerCoordinate_rees 0 *
          (centerAmbientDegreeZero (MvPolynomial.X 2) : reesAlgebra centerIdeal) := by
    apply Subtype.ext
    simp [centerAmbientDegreeZero, centerCoordinate_rees, reesDegreeMap]
  rw [hprod]
  simp only [one_mul, IsLocalization.mk'_one]
  exact IsLocalization.eq_mk'_of_mul_eq (by simp [mul_comm])

/-- The free polynomial ring on chart coordinates `(s,u,v)` maps to the
candidate `sT` chart by sending its three variables to the localized
coordinates. This is the forward map for the expected affine chart
presentation; surjectivity and injectivity are separate obligations. -/
noncomputable def centerF5ToSChart : F5 →+* centerSChartAway :=
  centerAmbientToSChart.comp MvPolynomial.C

noncomputable def centerSChartPolynomialPresentation :
    Ambient →+* centerSChartAway :=
  MvPolynomial.eval₂Hom centerF5ToSChart (fun i : Fin 3 =>
    if i.val = 0 then centerAmbientToSChart (MvPolynomial.X 0)
    else if i.val = 1 then centerSChartU else centerSChartV)

@[simp] theorem centerSChartPolynomialPresentation_X_zero :
    centerSChartPolynomialPresentation (MvPolynomial.X 0) =
      centerAmbientToSChart (MvPolynomial.X 0) := by
  simp [centerSChartPolynomialPresentation]

@[simp] theorem centerSChartPolynomialPresentation_X_one :
    centerSChartPolynomialPresentation (MvPolynomial.X 1) = centerSChartU := by
  simp [centerSChartPolynomialPresentation]

@[simp] theorem centerSChartPolynomialPresentation_X_two :
    centerSChartPolynomialPresentation (MvPolynomial.X 2) = centerSChartV := by
  simp [centerSChartPolynomialPresentation]

/-- Under the candidate `(s,u,v)` presentation, the original `x` coordinate
is represented by `s*v`. -/
theorem centerSChartPolynomialPresentation_recovers_x :
    centerAmbientToSChart (MvPolynomial.X 1) =
      centerSChartPolynomialPresentation (MvPolynomial.X 0) *
        centerSChartPolynomialPresentation (MvPolynomial.X 2) := by
  rw [centerSChartPolynomialPresentation_X_zero,
    centerSChartPolynomialPresentation_X_two]
  exact centerSChart_x_eq_s_mul_v

/-- Under the candidate `(s,u,v)` presentation, the original `y` coordinate
is represented by `s*u`. -/
theorem centerSChartPolynomialPresentation_recovers_y :
    centerAmbientToSChart (MvPolynomial.X 2) =
      centerSChartPolynomialPresentation (MvPolynomial.X 0) *
        centerSChartPolynomialPresentation (MvPolynomial.X 1) := by
  rw [centerSChartPolynomialPresentation_X_zero,
    centerSChartPolynomialPresentation_X_one]
  exact centerSChart_y_eq_s_mul_u

/-- The product of `n` chosen center coordinates, indexed by a function
`Fin n → Fin 3`. -/
noncomputable def centerDegreeNMonomial (n : ℕ) (f : Fin n → Fin 3) : Ambient :=
  ∏ i : Fin n, MvPolynomial.X (f i)

/-- The `n`th power of the center ideal is spanned by the degree-`n`
coordinate monomials. This is the ideal-theoretic generation statement needed
to reduce chart fractions to products of the candidate coordinates. -/
theorem centerIdeal_pow_eq_span_degreeNMonomials (n : ℕ) :
    centerIdeal ^ n = Ideal.span (Set.range (centerDegreeNMonomial n)) := by
  induction n with
  | zero =>
      have hset : Set.range (centerDegreeNMonomial 0) = {1} := by
        ext a
        simp [centerDegreeNMonomial, eq_comm]
      rw [hset]
      simp
  | succ n ih =>
      rw [centerIdeal.pow_succ, ih, centerIdeal, Ideal.span_mul_span]
      congr 1
      ext z
      constructor
      · rintro ⟨a, ⟨i, rfl⟩, b, ⟨f, rfl⟩, rfl⟩
        refine ⟨Fin.cons f i, ?_⟩
        simp [centerDegreeNMonomial, Fin.prod_univ_succ, mul_comm]
      · rintro ⟨f, rfl⟩
        refine ⟨centerDegreeNMonomial n (fun i => f i.succ), ?_,
          MvPolynomial.X (f 0), ?_, ?_⟩
        · exact ⟨fun i => f i.succ, rfl⟩
        · exact ⟨f 0, rfl⟩
        · simp [centerDegreeNMonomial, Fin.prod_univ_succ, mul_comm]

/-- Regard a degree-`n` coordinate monomial as an element of the degree-`n`
piece of the Rees algebra. -/
noncomputable def centerDegreeNMonomialRees (n : ℕ) (f : Fin n → Fin 3) :
    reesAlgebra centerIdeal :=
  reesDegreeMap n
    ⟨centerDegreeNMonomial n f, by
      rw [centerIdeal_pow_eq_span_degreeNMonomials]
      exact Ideal.subset_span ⟨f, rfl⟩⟩

private theorem polynomial_monomial_centerDegreeNMonomial_eq_prod
    (n : ℕ) (f : Fin n → Fin 3) :
    Polynomial.monomial n (centerDegreeNMonomial n f) =
      ∏ i : Fin n, Polynomial.monomial 1 (MvPolynomial.X (f i)) := by
  induction n with
  | zero => simp [centerDegreeNMonomial]
  | succ n ih =>
      have ih' :
          Polynomial.monomial n
              (∏ i : Fin n, (MvPolynomial.X (f i.succ) : Ambient)) =
            ∏ i : Fin n, Polynomial.monomial 1
              (MvPolynomial.X (f i.succ) : Ambient) := by
        simpa [centerDegreeNMonomial] using ih (fun i => f i.succ)
      simp only [centerDegreeNMonomial, Fin.prod_univ_succ]
      rw [← ih', Polynomial.monomial_mul_monomial]
      exact congrArg (fun d : ℕ => Polynomial.monomial d
        ((MvPolynomial.X (f 0) : Ambient) *
          ∏ i : Fin n, MvPolynomial.X (f i.succ))) (Nat.add_comm n 1)

/-- The Rees lift of a coordinate monomial is the corresponding product of
the degree-one Rees coordinates. -/
theorem centerDegreeNMonomialRees_eq_prod (n : ℕ) (f : Fin n → Fin 3) :
    centerDegreeNMonomialRees n f =
      ∏ i : Fin n, centerCoordinate_rees (f i) := by
  apply Subtype.ext
  change Polynomial.monomial n (centerDegreeNMonomial n f) = _
  rw [polynomial_monomial_centerDegreeNMonomial_eq_prod]
  simp [centerCoordinate_rees, reesDegreeMap]

/-- The Rees lift of a degree-`n` center monomial belongs to the internal
degree-`n` component. -/
theorem centerDegreeNMonomialRees_mem_degreeN (n : ℕ) (f : Fin n → Fin 3) :
    centerDegreeNMonomialRees n f ∈ reesDegreeSubmodule n := by
  change reesDegreeMap n _ ∈ LinearMap.range (reesDegreeMap n)
  exact LinearMap.mem_range_self _ _

/-- The ratio of one degree-one Rees coordinate by `sT` in the candidate
`sT` chart. -/
noncomputable def centerSChartCoordinateRatio (i : Fin 3) : centerSChartAway :=
  HomogeneousLocalization.Away.mk reesDegreeSubmodule
    (centerCoordinate_rees_mem_degreeOne 0) 1 (centerCoordinate_rees i)
    (centerCoordinate_rees_mem_degreeOne i)

/-- Send a degree-`n` ideal-power numerator to its homogeneous chart fraction.
This additive map is the extension point from monomial numerators to sums. -/
noncomputable def centerSChartFraction (n : ℕ) :
    ↥(centerIdeal ^ n) →+ centerSChartAway where
  toFun p := HomogeneousLocalization.Away.mk reesDegreeSubmodule
    (centerCoordinate_rees_mem_degreeOne 0) n (reesDegreeMap n p)
    (by
      have h : reesDegreeMap n p ∈ reesDegreeSubmodule n := by
        change reesDegreeMap n p ∈ LinearMap.range (reesDegreeMap n)
        exact LinearMap.mem_range_self _ _
      have hdeg : n • (1 : ℕ) = n := by simp
      rw [hdeg]
      exact h)
  map_zero' := by
    apply HomogeneousLocalization.val_injective
    simp only [HomogeneousLocalization.Away.val_mk, LinearMap.map_zero,
      HomogeneousLocalization.val_zero]
    exact (Localization.mkAddMonoidHom _).map_zero
  map_add' p q := by
    apply HomogeneousLocalization.val_injective
    simp only [HomogeneousLocalization.Away.val_mk,
      HomogeneousLocalization.val_add, LinearMap.map_add]
    rw [Localization.add_mk_self]

/-- The chart fraction of a degree-`n` coordinate monomial is the product of
the corresponding degree-one coordinate ratios. -/
theorem centerSChart_monomialFraction_eq_prod (n : ℕ) (f : Fin n → Fin 3) :
    HomogeneousLocalization.Away.mk reesDegreeSubmodule
      (centerCoordinate_rees_mem_degreeOne 0) n
      (centerDegreeNMonomialRees n f)
      (by simpa using centerDegreeNMonomialRees_mem_degreeN n f) =
    ∏ i : Fin n, centerSChartCoordinateRatio (f i) := by
  apply HomogeneousLocalization.val_injective
  let φ : centerSChartAway →+*
      Localization (Submonoid.powers (centerCoordinate_rees 0)) :=
    algebraMap centerSChartAway
      (Localization (Submonoid.powers (centerCoordinate_rees 0)))
  change φ (HomogeneousLocalization.Away.mk reesDegreeSubmodule
        (centerCoordinate_rees_mem_degreeOne 0) n
        (centerDegreeNMonomialRees n f)
        (by simpa using centerDegreeNMonomialRees_mem_degreeN n f)) =
    φ (∏ i : Fin n, centerSChartCoordinateRatio (f i))
  rw [map_prod]
  simp only [φ, HomogeneousLocalization.algebraMap_apply,
    HomogeneousLocalization.Away.val_mk, centerSChartCoordinateRatio]
  rw [Localization.mk_prod]
  congr 1
  · exact centerDegreeNMonomialRees_eq_prod n f
  · apply Subtype.ext
    simp

/-- The additive chart-fraction map agrees with the product formula on every
degree-`n` coordinate monomial. -/
theorem centerSChartFraction_monomial (n : ℕ) (f : Fin n → Fin 3) :
    centerSChartFraction n
      ⟨centerDegreeNMonomial n f, by
        rw [centerIdeal_pow_eq_span_degreeNMonomials]
        exact Ideal.subset_span ⟨f, rfl⟩⟩ =
      ∏ i : Fin n, centerSChartCoordinateRatio (f i) := by
  simpa [centerSChartFraction, centerDegreeNMonomialRees] using
    centerSChart_monomialFraction_eq_prod n f

/-- The degree-`n` Rees component map respects scalar multiplication by the
degree-zero copy of the affine ambient ring. -/
theorem reesDegreeMap_smul (n : ℕ) (r : Ambient)
    (p : ↥(centerIdeal ^ n)) :
    reesDegreeMap n (r • p) =
      centerAmbientDegreeZero r * reesDegreeMap n p := by
  simp [centerAmbientDegreeZero, Algebra.smul_def]

/-- The value of the chart-fraction map in the ordinary localization. -/
noncomputable def centerSChartDenominator (n : ℕ) :
    Submonoid.powers (centerCoordinate_rees 0) :=
  ⟨centerCoordinate_rees 0 ^ n, ⟨n, rfl⟩⟩

theorem centerSChartFraction_val (n : ℕ) (p : ↥(centerIdeal ^ n)) :
    (centerSChartFraction n p).val =
      Localization.mk (reesDegreeMap n p) (centerSChartDenominator n) := by
  simp [centerSChartFraction, centerSChartDenominator,
    HomogeneousLocalization.Away.val_mk]

/-- The chart-fraction map is linear over the ambient polynomial ring, where
the scalars act through the degree-zero chart map. -/
theorem centerSChartFraction_smul (n : ℕ) (r : Ambient)
    (p : ↥(centerIdeal ^ n)) :
    centerSChartFraction n (r • p) =
      centerAmbientToSChart r * centerSChartFraction n p := by
  apply HomogeneousLocalization.val_injective
  rw [HomogeneousLocalization.val_mul, centerAmbientToSChart_val,
    centerSChartFraction_val, centerSChartFraction_val]
  rw [reesDegreeMap_smul, Localization.mk_mul]
  simp

/-- Every ideal-power fraction is a finite ambient-linear combination of the
degree-one chart-ratio monomials. The coefficients need not be unique; this
is the arbitrary-numerator extension supplied by the ideal-power span. -/
theorem centerSChartFraction_coordinate_expansion (n : ℕ)
    (p : ↥(centerIdeal ^ n)) :
    ∃ c : (Fin n → Fin 3) → Ambient,
      centerSChartFraction n p =
        ∑ f, centerAmbientToSChart (c f) *
          ∏ i : Fin n, centerSChartCoordinateRatio (f i) := by
  have hpSpan : (p : Ambient) ∈
      Ideal.span (Set.range (centerDegreeNMonomial n)) := by
    rw [← centerIdeal_pow_eq_span_degreeNMonomials n]
    exact p.property
  obtain ⟨c, hc⟩ :=
    (Ideal.mem_span_range_iff_exists_fun
      (v := centerDegreeNMonomial n)).mp hpSpan
  let monomialSubtype (f : Fin n → Fin 3) : ↥(centerIdeal ^ n) :=
    ⟨centerDegreeNMonomial n f, by
      rw [centerIdeal_pow_eq_span_degreeNMonomials]
      exact Ideal.subset_span ⟨f, rfl⟩⟩
  have hpSum : p = ∑ f, c f • monomialSubtype f := by
    apply Subtype.ext
    simpa [monomialSubtype, smul_eq_mul] using hc.symm
  refine ⟨c, ?_⟩
  calc
    centerSChartFraction n p =
        ∑ f, centerSChartFraction n (c f • monomialSubtype f) := by
      rw [hpSum, map_sum]
    _ = ∑ f, centerAmbientToSChart (c f) *
          ∏ i : Fin n, centerSChartCoordinateRatio (f i) := by
      apply Finset.sum_congr rfl
      intro f _
      rw [centerSChartFraction_smul, centerSChartFraction_monomial]

#print axioms centerIdeal_fg
#print axioms centerCoordinate_degreeOne_rees_mem
#print axioms centerRees_fg
#print axioms centerRees_generated_by_coordinate_monomials
#print axioms centerPowerDirectSumCommSemiring
#print axioms centerCoordinate_directSum
#print axioms reesComponentToPolynomial
#print axioms reesDirectSumToPolynomial
#print axioms reesDirectSumToPolynomial_centerCoordinate
#print axioms reesDirectSum_coeff
#print axioms reesDirectSumToPolynomial_injective
#print axioms reesDirectSumToPolynomial_mem
#print axioms reesDirectSumToPolynomial_surjective_to_rees
#print axioms reesDegreeMap
#print axioms reesDegreeEquiv
#print axioms reesGradedPartsAddEquiv
#print axioms reesDirectSumToReesAlgebra
#print axioms reesDirectSumToReesAlgebraRingEquiv
#print axioms reesAlgebraToGradedPartsAddEquiv
#print axioms reesDirectSumToReesAlgebra_of
#print axioms reesAlgebraToGradedPartsAddEquiv_homogeneous
#print axioms reesGradedPartsAddEquiv_rightInverse
#print axioms reesAlgebraToGradedPartsAddEquiv_leftInverse
#print axioms reesAlgebraGradedDecomposition
#print axioms reesAlgebra_gradedRing
#print axioms reesAlgebra_gradedAlgebra
#print axioms reesDegreeSubmodule_gradedMonoid
#print axioms ambientScalar_mem_reesDegreeZero
#print axioms centerRees_generated_over_degreeZero
#print axioms centerCoordinate_proj_basicOpen_cover
#print axioms centerCoordinate_rees_mem_degreeOne
#print axioms centerCoordinate_projIsoSpec
#print axioms centerSChartU
#print axioms centerSChartV
#print axioms centerAmbientDegreeZero
#print axioms centerSChartFromDegreeZero
#print axioms centerSChartFromDegreeZero_val
#print axioms centerSChartV_val
#print axioms centerSChartU_val
#print axioms centerAmbientToSChart
#print axioms centerAmbientToSChart_val
#print axioms centerSChart_x_eq_s_mul_v
#print axioms centerSChart_y_eq_s_mul_u
#print axioms centerF5ToSChart
#print axioms centerSChartPolynomialPresentation
#print axioms centerSChartPolynomialPresentation_recovers_x
#print axioms centerSChartPolynomialPresentation_recovers_y
#print axioms centerDegreeNMonomial
#print axioms centerIdeal_pow_eq_span_degreeNMonomials
#print axioms centerDegreeNMonomialRees
#print axioms centerDegreeNMonomialRees_eq_prod
#print axioms centerDegreeNMonomialRees_mem_degreeN
#print axioms centerSChartCoordinateRatio
#print axioms centerSChartFraction
#print axioms centerSChart_monomialFraction_eq_prod
#print axioms centerSChartFraction_monomial
#print axioms reesDegreeMap_smul
#print axioms centerSChartFraction_val
#print axioms centerSChartFraction_smul
#print axioms centerSChartFraction_coordinate_expansion

end DicksonK3.ReesChart

