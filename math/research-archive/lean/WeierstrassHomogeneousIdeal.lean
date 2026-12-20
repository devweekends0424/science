import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Basic
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Ideal
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Basic
import Mathlib.AlgebraicGeometry.Morphisms.ClosedImmersion
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization

/-!
# Homogeneity of the projective Weierstrass equation

The homogeneous projective Weierstrass equation has degree three. Its principal
ideal is therefore a homogeneous ideal in the standard grading. This is a
prerequisite for constructing its Proj model; it is not itself a chart or model
identification.
-/

namespace Science.Hodge.DicksonK3.ProjectiveModel

noncomputable section

open MvPolynomial CategoryTheory

variable {R : Type*} [CommRing R]

attribute [local instance] MvPolynomial.gradedAlgebra

theorem weierstrassProjectivePolynomial_homogeneous (W : WeierstrassCurve R) :
    (WeierstrassCurve.Projective.polynomial W).IsHomogeneous 3 := by
  rw [WeierstrassCurve.Projective.polynomial]
  let X₀ : MvPolynomial (Fin 3) R := X 0
  let X₁ : MvPolynomial (Fin 3) R := X 1
  let X₂ : MvPolynomial (Fin 3) R := X 2
  have hX₀ : X₀.IsHomogeneous 1 := isHomogeneous_X R 0
  have hX₁ : X₁.IsHomogeneous 1 := isHomogeneous_X R 1
  have hX₂ : X₂.IsHomogeneous 1 := isHomogeneous_X R 2
  have hX₀2 : (X₀ ^ 2).IsHomogeneous 2 := by simpa using hX₀.pow 2
  have hX₀3 : (X₀ ^ 3).IsHomogeneous 3 := by simpa using hX₀.pow 3
  have hX₁2 : (X₁ ^ 2).IsHomogeneous 2 := by simpa using hX₁.pow 2
  have hX₂2 : (X₂ ^ 2).IsHomogeneous 2 := by simpa using hX₂.pow 2
  have hX₂3 : (X₂ ^ 3).IsHomogeneous 3 := by simpa using hX₂.pow 3
  have hY2Z : (X₁ ^ 2 * X₂).IsHomogeneous 3 := by
    simpa using hX₁2.mul hX₂
  have hA1 : (C W.a₁ * X₀ * X₁ * X₂).IsHomogeneous 3 := by
    simpa using (((hX₀.C_mul W.a₁).mul hX₁).mul hX₂)
  have hA3 : (C W.a₃ * X₁ * X₂ ^ 2).IsHomogeneous 3 := by
    simpa using (hX₁.C_mul W.a₃).mul hX₂2
  have hA2 : (C W.a₂ * X₀ ^ 2 * X₂).IsHomogeneous 3 := by
    simpa using (hX₀2.C_mul W.a₂).mul hX₂
  have hA4 : (C W.a₄ * X₀ * X₂ ^ 2).IsHomogeneous 3 := by
    simpa using (hX₀.C_mul W.a₄).mul hX₂2
  have hA6 : (C W.a₆ * X₂ ^ 3).IsHomogeneous 3 := by
    simpa using hX₂3.C_mul W.a₆
  exact (hY2Z.add hA1).add hA3 |>.sub
    (((hX₀3.add hA2).add hA4).add hA6)

theorem weierstrassProjectivePolynomial_span_isHomogeneous (W : WeierstrassCurve R) :
    (Ideal.span ({WeierstrassCurve.Projective.polynomial W} :
      Set (MvPolynomial (Fin 3) R))).IsHomogeneous
        (MvPolynomial.homogeneousSubmodule (Fin 3) R) := by
  apply Ideal.homogeneous_span
  intro p hp
  simp only [Set.mem_singleton_iff] at hp
  subst p
  exact ⟨3, weierstrassProjectivePolynomial_homogeneous W⟩

/-- The point set cut out by the projective Weierstrass equation in the
projective spectrum of the standard graded polynomial ring. This is a
topological zero locus; it does not equip the subset with a closed subscheme
structure. -/
def weierstrassProjectiveZeroLocus (W : WeierstrassCurve R) :
    Set (ProjectiveSpectrum (MvPolynomial.homogeneousSubmodule (Fin 3) R)) :=
  ProjectiveSpectrum.zeroLocus (MvPolynomial.homogeneousSubmodule (Fin 3) R)
    {WeierstrassCurve.Projective.polynomial W}

theorem mem_weierstrassProjectiveZeroLocus_iff
    (W : WeierstrassCurve R)
    (x : ProjectiveSpectrum (MvPolynomial.homogeneousSubmodule (Fin 3) R)) :
    x ∈ weierstrassProjectiveZeroLocus W ↔
      WeierstrassCurve.Projective.polynomial W ∈ x.asHomogeneousIdeal := by
  simp [weierstrassProjectiveZeroLocus]

theorem weierstrassProjectiveZeroLocus_eq_principalIdealZeroLocus
    (W : WeierstrassCurve R) :
    weierstrassProjectiveZeroLocus W =
      ProjectiveSpectrum.zeroLocus
        (MvPolynomial.homogeneousSubmodule (Fin 3) R)
        (Ideal.span ({WeierstrassCurve.Projective.polynomial W} :
          Set (MvPolynomial (Fin 3) R))) := by
  rw [weierstrassProjectiveZeroLocus,
    ProjectiveSpectrum.zeroLocus_span]

theorem weierstrassProjectiveZeroLocus_isClosed (W : WeierstrassCurve R) :
    IsClosed (weierstrassProjectiveZeroLocus W) := by
  exact ProjectiveSpectrum.isClosed_zeroLocus _ _

/-- Dehomogenize the projective coordinates by setting `Z = 1`. -/
def dehomogenizeZ (R : Type*) [CommRing R] :
    MvPolynomial (Fin 3) R →+* MvPolynomial (Fin 2) R :=
  MvPolynomial.eval₂Hom MvPolynomial.C (fun i =>
    if i.val = 0 then MvPolynomial.X (0 : Fin 2)
    else if i.val = 1 then MvPolynomial.X (1 : Fin 2)
    else 1)

/-- The usual affine two-variable Weierstrass equation, in `MvPolynomial` form. -/
def affineWeierstrassEquation (W : WeierstrassCurve R) : MvPolynomial (Fin 2) R :=
  MvPolynomial.X 1 ^ 2 + MvPolynomial.C W.a₁ * MvPolynomial.X 0 * MvPolynomial.X 1 +
    MvPolynomial.C W.a₃ * MvPolynomial.X 1 -
      (MvPolynomial.X 0 ^ 3 + MvPolynomial.C W.a₂ * MvPolynomial.X 0 ^ 2 +
        MvPolynomial.C W.a₄ * MvPolynomial.X 0 + MvPolynomial.C W.a₆)

theorem dehomogenizeZ_projectivePolynomial (W : WeierstrassCurve R) :
    dehomogenizeZ R (WeierstrassCurve.Projective.polynomial W) =
      affineWeierstrassEquation W := by
  rw [WeierstrassCurve.Projective.polynomial]
  simp only [dehomogenizeZ, map_add, map_sub, map_mul, map_pow,
    MvPolynomial.eval₂Hom_C, MvPolynomial.eval₂Hom_X', affineWeierstrassEquation]
  norm_num

private def finiteChartCoefficientMap :
    R →+* ↥(MvPolynomial.homogeneousSubmodule (Fin 3) R 0) where
  toFun r := ⟨MvPolynomial.C r, MvPolynomial.isHomogeneous_C _ r⟩
  map_one' := Subtype.ext (map_one MvPolynomial.C)
  map_mul' _ _ := Subtype.ext (map_mul MvPolynomial.C _ _)
  map_zero' := Subtype.ext (map_zero MvPolynomial.C)
  map_add' _ _ := Subtype.ext (map_add MvPolynomial.C _ _)

private def finiteChartCoordinate (i : Fin 2) :
    HomogeneousLocalization.Away
      (MvPolynomial.homogeneousSubmodule (Fin 3) R) (MvPolynomial.X (2 : Fin 3)) :=
  HomogeneousLocalization.Away.mk
    (MvPolynomial.homogeneousSubmodule (Fin 3) R)
    (MvPolynomial.isHomogeneous_X R (2 : Fin 3)) 1
    (MvPolynomial.X (Fin.castSucc i)) (by
      simpa using MvPolynomial.isHomogeneous_X R (Fin.castSucc i))

private def finiteChartPolynomialMap :
    MvPolynomial (Fin 2) R →+*
      HomogeneousLocalization.Away
        (MvPolynomial.homogeneousSubmodule (Fin 3) R) (MvPolynomial.X (2 : Fin 3)) :=
  MvPolynomial.eval₂Hom
    ((HomogeneousLocalization.fromZeroRingHom
      (MvPolynomial.homogeneousSubmodule (Fin 3) R)
      (Submonoid.powers (MvPolynomial.X (2 : Fin 3)))).comp
      finiteChartCoefficientMap)
    finiteChartCoordinate

/-- The ambient homogeneous polynomial ring is generated over its degree-zero
coefficient ring by the three standard coordinates. -/
theorem finiteChart_coordinates_generate_polynomialRing :
    Algebra.adjoin (MvPolynomial.homogeneousSubmodule (Fin 3) R 0)
      (Set.range (MvPolynomial.X : Fin 3 → MvPolynomial (Fin 3) R)) = ⊤ := by
  have hrange : Algebra.adjoin R
      (Set.range (MvPolynomial.X : Fin 3 → MvPolynomial (Fin 3) R)) = ⊤ :=
    MvPolynomial.adjoin_range_X
  apply top_unique
  intro p _
  have hgen : ∀ p : MvPolynomial (Fin 3) R,
      p ∈ Algebra.adjoin (MvPolynomial.homogeneousSubmodule (Fin 3) R 0)
        (Set.range (MvPolynomial.X : Fin 3 → MvPolynomial (Fin 3) R)) := by
    intro p
    induction p using MvPolynomial.induction_on with
    | C r =>
        exact (Algebra.adjoin (MvPolynomial.homogeneousSubmodule (Fin 3) R 0)
          (Set.range (MvPolynomial.X : Fin 3 → MvPolynomial (Fin 3) R))).algebraMap_mem
          ⟨MvPolynomial.C r, MvPolynomial.isHomogeneous_C (Fin 3) r⟩
    | add p q hp hq =>
        exact (Algebra.adjoin _ _).add_mem hp hq
    | mul_X p i hp =>
        exact (Algebra.adjoin _ _).mul_mem hp
          (Algebra.subset_adjoin (Set.mem_range_self i))
  exact hgen p

/-- Mathlib's homogeneous-localization generation theorem specialized to the
`Z ≠ 0` chart. -/
theorem finiteChartAway_generated_by_boundedFractions :
    Algebra.adjoin (MvPolynomial.homogeneousSubmodule (Fin 3) R 0)
      { HomogeneousLocalization.Away.mk
          (MvPolynomial.homogeneousSubmodule (Fin 3) R)
          (MvPolynomial.isHomogeneous_X R (2 : Fin 3)) a
          (∏ i : Fin 3, (MvPolynomial.X i : MvPolynomial (Fin 3) R) ^ ai i)
          (hai ▸ SetLike.prod_pow_mem_graded _ _ _ _ fun i _ =>
            MvPolynomial.isHomogeneous_X R i) |
        (a : ℕ) (ai : Fin 3 → ℕ)
        (hai : ∑ i, ai i • 1 = a • 1)
        (_ : ∀ i, ai i ≤ 1) } = ⊤ := by
  exact HomogeneousLocalization.Away.adjoin_mk_prod_pow_eq_top
    (MvPolynomial.isHomogeneous_X R (2 : Fin 3)) (Fin 3)
    (fun i => MvPolynomial.X i)
    finiteChart_coordinates_generate_polynomialRing
    (fun _ => 1)
    (fun i => MvPolynomial.isHomogeneous_X R i)

@[simp] theorem finiteChartPolynomialMap_X (i : Fin 2) :
    finiteChartPolynomialMap (MvPolynomial.X (R := R) (σ := Fin 2) i) = finiteChartCoordinate i := by
  simp [finiteChartPolynomialMap, finiteChartCoordinate]

@[simp] theorem finiteChartPolynomialMap_C (r : R) :
    finiteChartPolynomialMap (MvPolynomial.C (σ := Fin 2) r) =
      HomogeneousLocalization.fromZeroRingHom
        (MvPolynomial.homogeneousSubmodule (Fin 3) R)
        (Submonoid.powers (MvPolynomial.X (2 : Fin 3)))
        (finiteChartCoefficientMap r) := by
  simp [finiteChartPolynomialMap]

/-- Every degree-zero homogeneous polynomial is constant, so the coefficient
map into the finite chart's degree-zero base ring is surjective. -/
theorem finiteChartCoefficientMap_surjective :
    Function.Surjective (finiteChartCoefficientMap (R := R)) := by
  intro z
  obtain ⟨p, hp⟩ := z
  have hp1 : p ∈ (1 : Submodule R (MvPolynomial (Fin 3) R)) := by
    rw [← MvPolynomial.homogeneousSubmodule_zero]
    exact hp
  obtain ⟨r, hr⟩ := (Submodule.mem_one).mp hp1
  refine ⟨r, ?_⟩
  apply Subtype.ext
  change MvPolynomial.C r = p
  rw [← MvPolynomial.algebraMap_eq]
  exact hr

#print axioms finiteChartCoefficientMap_surjective
private theorem finiteChartCoordinate_val (i : Fin 2) :
    HomogeneousLocalization.val (finiteChartCoordinate (R := R) i) =
      Localization.mk (MvPolynomial.X (Fin.castSucc i))
        ⟨(MvPolynomial.X (2 : Fin 3)) ^ 1,
          (Submonoid.mem_powers_iff _ _).2 ⟨1, rfl⟩⟩ := by
  change HomogeneousLocalization.val
    (HomogeneousLocalization.Away.mk
      (MvPolynomial.homogeneousSubmodule (Fin 3) R)
      (MvPolynomial.isHomogeneous_X R (2 : Fin 3)) 1
      (MvPolynomial.X (Fin.castSucc i)) (by
        simpa using MvPolynomial.isHomogeneous_X R (Fin.castSucc i))) = _
  exact HomogeneousLocalization.Away.val_mk
    (MvPolynomial.homogeneousSubmodule (Fin 3) R) 1
    (MvPolynomial.isHomogeneous_X R (2 : Fin 3))
    (MvPolynomial.X (Fin.castSucc i)) (by
      simpa using MvPolynomial.isHomogeneous_X R (Fin.castSucc i))

private theorem finiteChart_boundedFraction_mem_range
    (a : ℕ) (ai : Fin 3 → ℕ)
    (hai : ∑ i, ai i • 1 = a • 1) :
    ∃ p : MvPolynomial (Fin 2) R,
      finiteChartPolynomialMap p =
        HomogeneousLocalization.Away.mk
          (MvPolynomial.homogeneousSubmodule (Fin 3) R)
          (MvPolynomial.isHomogeneous_X R (2 : Fin 3)) a
          (∏ i : Fin 3, (MvPolynomial.X i : MvPolynomial (Fin 3) R) ^ ai i)
          (hai ▸ SetLike.prod_pow_mem_graded _ _ _ _ fun i _ =>
            MvPolynomial.isHomogeneous_X R i) := by
  let p : MvPolynomial (Fin 2) R :=
    MvPolynomial.X 0 ^ ai 0 * MvPolynomial.X 1 ^ ai 1
  refine ⟨p, ?_⟩
  have hsum : ai 0 + (ai 1 + ai 2) = a := by
    simpa [Fin.sum_univ_succ] using hai
  calc
    finiteChartPolynomialMap p =
        finiteChartCoordinate 0 ^ ai 0 * finiteChartCoordinate 1 ^ ai 1 := by
      simp [p]
    _ = HomogeneousLocalization.Away.mk
          (MvPolynomial.homogeneousSubmodule (Fin 3) R)
          (MvPolynomial.isHomogeneous_X R (2 : Fin 3)) a
          (∏ i : Fin 3, (MvPolynomial.X i : MvPolynomial (Fin 3) R) ^ ai i)
          (hai ▸ SetLike.prod_pow_mem_graded _ _ _ _ fun i _ =>
            MvPolynomial.isHomogeneous_X R i) := by
      apply HomogeneousLocalization.val_injective
      rw [HomogeneousLocalization.val_mul, HomogeneousLocalization.val_pow,
        HomogeneousLocalization.val_pow, finiteChartCoordinate_val,
        finiteChartCoordinate_val]
      rw [HomogeneousLocalization.Away.val_mk
        (MvPolynomial.homogeneousSubmodule (Fin 3) R) a
        (MvPolynomial.isHomogeneous_X R (2 : Fin 3))
        (∏ i : Fin 3, (MvPolynomial.X i : MvPolynomial (Fin 3) R) ^ ai i)
        (hai ▸ SetLike.prod_pow_mem_graded _ _ _ _ fun i _ =>
          MvPolynomial.isHomogeneous_X R i)]
      simp only [Localization.mk_pow, Localization.mk_mul]
      rw [Localization.mk_eq_mk_iff, Localization.r_iff_exists]
      refine ⟨1, ?_⟩
      simp only [Submonoid.coe_mul, SubmonoidClass.coe_pow,
        Fin.prod_univ_succ, Fin.succ_zero_eq_one, Fin.succ_one_eq_two]
      rw [← hsum]
      simp only [Fin.castSucc_zero, Fin.castSucc_one, pow_add]
      simp
      ring_nf

private def finiteChartPolynomialMapRangeSubalgebra :
    Subalgebra (MvPolynomial.homogeneousSubmodule (Fin 3) R 0)
      (HomogeneousLocalization.Away
        (MvPolynomial.homogeneousSubmodule (Fin 3) R)
        (MvPolynomial.X (2 : Fin 3))) := by
  let S := (finiteChartPolynomialMap (R := R)).range
  refine { S with algebraMap_mem' := ?_ }
  intro z
  obtain ⟨r, hr⟩ := finiteChartCoefficientMap_surjective (R := R) z
  rw [HomogeneousLocalization.algebraMap_eq, ← hr]
  exact ⟨MvPolynomial.C r, finiteChartPolynomialMap_C (R := R) r⟩

/-- The finite affine polynomial map is onto the entire homogeneous chart
localization, by the bounded-fraction generation theorem. -/
theorem finiteChartPolynomialMap_surjective :
    Function.Surjective (finiteChartPolynomialMap (R := R)) := by
  let B : Set (HomogeneousLocalization.Away
      (MvPolynomial.homogeneousSubmodule (Fin 3) R)
      (MvPolynomial.X (2 : Fin 3))) :=
    { HomogeneousLocalization.Away.mk
        (MvPolynomial.homogeneousSubmodule (Fin 3) R)
        (MvPolynomial.isHomogeneous_X R (2 : Fin 3)) a
        (∏ i : Fin 3, (MvPolynomial.X i : MvPolynomial (Fin 3) R) ^ ai i)
        (hai ▸ SetLike.prod_pow_mem_graded _ _ _ _ fun i _ =>
          MvPolynomial.isHomogeneous_X R i) |
      (a : ℕ) (ai : Fin 3 → ℕ)
      (hai : ∑ i, ai i • 1 = a • 1)
      (_ : ∀ i, ai i ≤ 1) }
  have hB : B ⊆ finiteChartPolynomialMapRangeSubalgebra (R := R) := by
    intro z hz
    rcases hz with ⟨a, ai, hai, hbound, rfl⟩
    obtain ⟨p, hp⟩ := finiteChart_boundedFraction_mem_range (R := R) a ai hai
    change _ ∈ (finiteChartPolynomialMap (R := R)).range
    exact ⟨p, hp⟩
  have htop : finiteChartPolynomialMapRangeSubalgebra (R := R) = ⊤ := by
    apply top_unique
    rw [← finiteChartAway_generated_by_boundedFractions]
    exact Algebra.adjoin_le_iff.mpr hB
  intro z
  have hz : z ∈ finiteChartPolynomialMapRangeSubalgebra (R := R) := by
    rw [htop]
    simp
  change _ ∈ (finiteChartPolynomialMap (R := R)).range at hz
  exact RingHom.mem_range.mp hz


/-- After dehomogenization, the projective Weierstrass polynomial is sent
by the finite-chart map to the affine Weierstrass equation. This records the
relation in the chart localization without asserting a quotient or scheme
isomorphism. -/
theorem finiteChartPolynomialMap_comp_dehomogenizeZ_projectivePolynomial
    (W : WeierstrassCurve R) :
    (finiteChartPolynomialMap.comp (dehomogenizeZ R))
        (WeierstrassCurve.Projective.polynomial W) =
      finiteChartPolynomialMap (affineWeierstrassEquation W) := by
  change finiteChartPolynomialMap (dehomogenizeZ R
    (WeierstrassCurve.Projective.polynomial W)) = _
  rw [dehomogenizeZ_projectivePolynomial]

@[simp] theorem finiteChartPolynomialMap_comp_dehomogenizeZ_X (i : Fin 2) :
    (finiteChartPolynomialMap.comp (dehomogenizeZ R))
        (MvPolynomial.X (Fin.castSucc i)) = finiteChartCoordinate i := by
  fin_cases i <;> simp [dehomogenizeZ, finiteChartPolynomialMap]

@[simp] theorem finiteChartPolynomialMap_comp_dehomogenizeZ_Z :
    (finiteChartPolynomialMap.comp (dehomogenizeZ R))
        (MvPolynomial.X (2 : Fin 3)) = 1 := by
  simp [dehomogenizeZ, finiteChartPolynomialMap]


private def finiteChartLocalizationDehomogenize :
    Localization (Submonoid.powers (MvPolynomial.X (R := R) (2 : Fin 3))) →+*
      MvPolynomial (Fin 2) R :=
  Localization.awayLift (dehomogenizeZ R) (MvPolynomial.X (R := R) (2 : Fin 3))
    (isUnit_iff_exists_inv.mpr ⟨1, by
      simp [dehomogenizeZ, MvPolynomial.eval₂Hom_X']⟩)

private def finiteChartBackMap :
    HomogeneousLocalization.Away
        (MvPolynomial.homogeneousSubmodule (Fin 3) R)
        (MvPolynomial.X (R := R) (2 : Fin 3)) →+* MvPolynomial (Fin 2) R :=
  finiteChartLocalizationDehomogenize.comp
    (algebraMap
      (HomogeneousLocalization.Away
        (MvPolynomial.homogeneousSubmodule (Fin 3) R)
        (MvPolynomial.X (R := R) (2 : Fin 3)))
      (Localization (Submonoid.powers (MvPolynomial.X (R := R) (2 : Fin 3)))))

private theorem finiteChartLocalizationDehomogenize_mk
    (p : MvPolynomial (Fin 3) R) (n : ℕ) :
    finiteChartLocalizationDehomogenize
        (Localization.mk p ⟨MvPolynomial.X (2 : Fin 3) ^ n, ⟨n, rfl⟩⟩) =
      dehomogenizeZ R p := by
  simp [finiteChartLocalizationDehomogenize, Localization.awayLift_mk,
    dehomogenizeZ, MvPolynomial.eval₂Hom_X']

theorem finiteChartBackMap_leftInverse :
    (finiteChartBackMap (R := R)).comp (finiteChartPolynomialMap (R := R)) =
      RingHom.id (MvPolynomial (Fin 2) R) := by
  apply MvPolynomial.ringHom_ext
  · intro r
    change finiteChartBackMap (finiteChartPolynomialMap (MvPolynomial.C r)) = MvPolynomial.C r
    rw [finiteChartPolynomialMap_C]
    change finiteChartLocalizationDehomogenize
      (HomogeneousLocalization.fromZeroRingHom
        (MvPolynomial.homogeneousSubmodule (Fin 3) R)
        (Submonoid.powers (MvPolynomial.X (2 : Fin 3)))
        (finiteChartCoefficientMap r)).val = MvPolynomial.C r
    change finiteChartLocalizationDehomogenize
      (Localization.mk (MvPolynomial.C r)
        ⟨1, one_mem (Submonoid.powers (MvPolynomial.X (2 : Fin 3)))⟩) = MvPolynomial.C r
    simpa [dehomogenizeZ, MvPolynomial.eval₂Hom_C] using
      finiteChartLocalizationDehomogenize_mk (MvPolynomial.C r) 0
  · intro i
    change finiteChartBackMap (finiteChartPolynomialMap (MvPolynomial.X i)) = MvPolynomial.X i
    rw [finiteChartPolynomialMap_X]
    change finiteChartLocalizationDehomogenize (finiteChartCoordinate i).val =
      MvPolynomial.X i
    fin_cases i
    · change finiteChartLocalizationDehomogenize
        (Localization.mk (MvPolynomial.X (0 : Fin 3))
          ⟨MvPolynomial.X (2 : Fin 3) ^ 1, ⟨1, rfl⟩⟩) = MvPolynomial.X 0
      simpa [dehomogenizeZ, MvPolynomial.eval₂Hom_X'] using
        finiteChartLocalizationDehomogenize_mk (MvPolynomial.X (0 : Fin 3)) 1
    · change finiteChartLocalizationDehomogenize
        (Localization.mk (MvPolynomial.X (1 : Fin 3))
          ⟨MvPolynomial.X (2 : Fin 3) ^ 1, ⟨1, rfl⟩⟩) = MvPolynomial.X 1
      simpa [dehomogenizeZ, MvPolynomial.eval₂Hom_X'] using
        finiteChartLocalizationDehomogenize_mk (MvPolynomial.X (1 : Fin 3)) 1

theorem finiteChartPolynomialMap_injective :
    Function.Injective (finiteChartPolynomialMap (R := R)) := by
  intro p q hpq
  have hp : finiteChartBackMap (R := R) (finiteChartPolynomialMap p) = p := by
    change ((finiteChartBackMap (R := R)).comp (finiteChartPolynomialMap (R := R))) p = p
    rw [finiteChartBackMap_leftInverse]
    rfl
  have hq : finiteChartBackMap (R := R) (finiteChartPolynomialMap q) = q := by
    change ((finiteChartBackMap (R := R)).comp (finiteChartPolynomialMap (R := R))) q = q
    rw [finiteChartBackMap_leftInverse]
    rfl
  have h := congrArg (finiteChartBackMap (R := R)) hpq
  rw [hp, hq] at h
  exact h


/-- The affine polynomial ring is ring-equivalent to the degree-zero part of
this ambient homogeneous localization chart. This identifies the ambient
polynomial chart algebra; it does not yet transport the Weierstrass relation
ideal or construct a projective closed subscheme chart. -/
noncomputable def finiteChartPolynomialRingEquiv :
    MvPolynomial (Fin 2) R ≃+*
      HomogeneousLocalization.Away
        (MvPolynomial.homogeneousSubmodule (Fin 3) R)
        (MvPolynomial.X (2 : Fin 3)) :=
  RingEquiv.ofBijective (finiteChartPolynomialMap (R := R))
    ⟨finiteChartPolynomialMap_injective (R := R),
      finiteChartPolynomialMap_surjective (R := R)⟩


noncomputable def finiteChartWeierstrassQuotientEquiv (W : WeierstrassCurve R) :
    MvPolynomial (Fin 2) R ⧸ Ideal.span {affineWeierstrassEquation W} ≃+*
      HomogeneousLocalization.Away
        (MvPolynomial.homogeneousSubmodule (Fin 3) R)
        (MvPolynomial.X (2 : Fin 3)) ⧸
          Ideal.span {finiteChartPolynomialMap (affineWeierstrassEquation W)} := by
  apply Ideal.quotientEquiv
    (Ideal.span {affineWeierstrassEquation W})
    (Ideal.span {finiteChartPolynomialMap (affineWeierstrassEquation W)})
    (finiteChartPolynomialRingEquiv (R := R))
  rw [Ideal.map_span, Set.image_singleton]
  rfl

/-- The chart quotient may equivalently be presented using the projective
Weierstrass equation after setting `Z = 1`. This is a ring-level quotient
equivalence only. -/
noncomputable def finiteChartProjectiveEquationQuotientEquiv
    (W : WeierstrassCurve R) :
    MvPolynomial (Fin 2) R ⧸ Ideal.span
        (Set.singleton (dehomogenizeZ R (WeierstrassCurve.Projective.polynomial W))) ≃+*
      HomogeneousLocalization.Away
        (MvPolynomial.homogeneousSubmodule (Fin 3) R)
        (MvPolynomial.X (2 : Fin 3)) ⧸ Ideal.span
          (Set.singleton (finiteChartPolynomialMap
            (dehomogenizeZ R (WeierstrassCurve.Projective.polynomial W)))) := by
  rw [dehomogenizeZ_projectivePolynomial]
  exact finiteChartWeierstrassQuotientEquiv W


/-- The affine equation quotient maps as a closed immersion into the `D₊(Z)`
open subscheme of the ambient projective polynomial scheme. This is a chart-level
construction, not yet a global Proj quotient or a model identification. -/
noncomputable def finiteChartAffineWeierstrassToProjectiveOpen (W : WeierstrassCurve R) :
    AlgebraicGeometry.Spec (CommRingCat.of
      (MvPolynomial (Fin 2) R ⧸ Ideal.span {affineWeierstrassEquation W})) ⟶
      (AlgebraicGeometry.Proj.basicOpen
        (MvPolynomial.homogeneousSubmodule (Fin 3) R)
        (MvPolynomial.X (2 : Fin 3))).toScheme := by
  let qmap : HomogeneousLocalization.Away
      (MvPolynomial.homogeneousSubmodule (Fin 3) R) (MvPolynomial.X (2 : Fin 3)) →+*
      MvPolynomial (Fin 2) R ⧸ Ideal.span {affineWeierstrassEquation W} :=
    (finiteChartWeierstrassQuotientEquiv W).symm.toRingHom.comp
      (Ideal.Quotient.mk _)
  exact AlgebraicGeometry.Spec.map (CommRingCat.ofHom qmap) ≫
    (AlgebraicGeometry.Proj.basicOpenIsoSpec
      (MvPolynomial.homogeneousSubmodule (Fin 3) R)
      (MvPolynomial.X (2 : Fin 3))
      (MvPolynomial.isHomogeneous_X R (2 : Fin 3)) (by decide)).inv

theorem finiteChartAffineWeierstrassToProjectiveOpen_closedImmersion
    (W : WeierstrassCurve R) :
    AlgebraicGeometry.IsClosedImmersion (finiteChartAffineWeierstrassToProjectiveOpen W) := by
  let qmap : HomogeneousLocalization.Away
      (MvPolynomial.homogeneousSubmodule (Fin 3) R) (MvPolynomial.X (2 : Fin 3)) →+*
      MvPolynomial (Fin 2) R ⧸ Ideal.span {affineWeierstrassEquation W} :=
    (finiteChartWeierstrassQuotientEquiv W).symm.toRingHom.comp
      (Ideal.Quotient.mk _)
  have hq : Function.Surjective qmap := by
    intro x
    obtain ⟨y, hy⟩ := (finiteChartWeierstrassQuotientEquiv W).symm.surjective x
    obtain ⟨z, hz⟩ := Ideal.Quotient.mk_surjective y
    refine ⟨z, ?_⟩
    change (finiteChartWeierstrassQuotientEquiv W).symm
      (Ideal.Quotient.mk _ z) = x
    rw [hz, hy]
  have hquot : AlgebraicGeometry.IsClosedImmersion
      (AlgebraicGeometry.Spec.map (CommRingCat.ofHom qmap)) := by
    apply AlgebraicGeometry.IsClosedImmersion.spec_of_surjective (CommRingCat.ofHom qmap)
    exact hq
  have hopen : AlgebraicGeometry.IsClosedImmersion
      ((AlgebraicGeometry.Proj.basicOpenIsoSpec
        (MvPolynomial.homogeneousSubmodule (Fin 3) R)
        (MvPolynomial.X (2 : Fin 3))
        (MvPolynomial.isHomogeneous_X R (2 : Fin 3)) (by decide)).inv) := by
    infer_instance
  exact AlgebraicGeometry.IsClosedImmersion.comp _ _


#print axioms finiteChartAffineWeierstrassToProjectiveOpen
#print axioms finiteChartAffineWeierstrassToProjectiveOpen_closedImmersion
theorem finiteChartAffineEquationChartKernel
    (W : WeierstrassCurve R) :
    RingHom.ker
        ((finiteChartWeierstrassQuotientEquiv W).symm.toRingHom.comp
          (Ideal.Quotient.mk _)) =
      Ideal.span (Set.singleton (finiteChartPolynomialMap (affineWeierstrassEquation W))) := by
  ext x
  change (finiteChartWeierstrassQuotientEquiv W).symm
    (Ideal.Quotient.mk _ x) = 0 ↔
      x ∈ Ideal.span (Set.singleton (finiteChartPolynomialMap (affineWeierstrassEquation W)))
  rw [RingEquiv.map_eq_zero_iff]
  exact Ideal.Quotient.eq_zero_iff_mem

theorem finiteChartProjectiveEquationRestriction_generates_chartKernel
    (W : WeierstrassCurve R) :
    RingHom.ker
        ((finiteChartWeierstrassQuotientEquiv W).symm.toRingHom.comp
          (Ideal.Quotient.mk _)) =
      Ideal.span (Set.singleton (finiteChartPolynomialMap
        (dehomogenizeZ R (WeierstrassCurve.Projective.polynomial W)))) := by
  rw [dehomogenizeZ_projectivePolynomial]
  exact finiteChartAffineEquationChartKernel W

#print axioms finiteChartAffineEquationChartKernel
#print axioms finiteChartProjectiveEquationRestriction_generates_chartKernel
#print axioms finiteChartAffineEquationChartKernel
#print axioms finiteChartProjectiveEquationRestriction_generates_chartKernel
#print axioms finiteChartWeierstrassQuotientEquiv
#print axioms finiteChartProjectiveEquationQuotientEquiv
#print axioms finiteChartBackMap_leftInverse
#print axioms finiteChartPolynomialMap_injective
#print axioms finiteChartPolynomialRingEquiv

#print axioms finiteChartPolynomialMap_surjective

#print axioms finiteChartPolynomialMap
#print axioms finiteChartPolynomialMap_X
#print axioms finiteChartPolynomialMap_C
#print axioms finiteChart_coordinates_generate_polynomialRing
#print axioms finiteChartAway_generated_by_boundedFractions

#print axioms weierstrassProjectivePolynomial_homogeneous
#print axioms weierstrassProjectivePolynomial_span_isHomogeneous
#print axioms mem_weierstrassProjectiveZeroLocus_iff
#print axioms weierstrassProjectiveZeroLocus_eq_principalIdealZeroLocus
#print axioms weierstrassProjectiveZeroLocus_isClosed
#print axioms dehomogenizeZ_projectivePolynomial

end
end Science.Hodge.DicksonK3.ProjectiveModel
