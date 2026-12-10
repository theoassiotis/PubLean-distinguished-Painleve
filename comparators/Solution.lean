import DistinguishedPainleve

open DistinguishedPainleve Filter MeasureTheory Set
open scoped Topology

namespace PainleveComparator

 
theorem theorem1_2 (s : ℝ) (hs : -(1 / 2 : ℝ) < s) :
    (∀ t : ℝ, (phi s hs t).im = 0 ∧ 0 < (phi s hs t).re) ∧
    (∀ t : ℝ, t ≠ 0 → AnalyticAt ℝ (tau s hs) t ∧
      (t * deriv (deriv (tau s hs)) t) ^ 2 =
        -4 * t * deriv (tau s hs) t ^ 3 +
        (4 * s ^ 2 + 4 * tau s hs t) * deriv (tau s hs) t ^ 2 +
        t * deriv (tau s hs) t - tau s hs t) ∧
    (0 < s → ContinuousAt (tau s hs) 0 ∧ tau s hs 0 = 0) ∧
    (1 / 2 < s → HasDerivAt (tau s hs) 0 0) := by
  exact DistinguishedPainleve.theorem1_2 s hs

/-- Theorem 1.4, including every positive Haar rank and the full complex strip. -/
theorem theorem1_4 :
    HasDensity (xLaw 0 zeroParameter_admissible).toMeasure cauchyDensity ∧
    ∀ h : ℂ, -(1 / 2 : ℝ) < h.re ∧ h.re < 0 + 1 / 2 →
      Integrable (fun x => absComplexPower x (2 * h))
        (xLaw 0 zeroParameter_admissible).toMeasure ∧
      complexJointMoment 0 zeroParameter_admissible h =
        (2 : ℂ) ^ (-2 * h) / Complex.cos (Real.pi * h) ∧
      ∀ N : ℕ, 0 < N →
        Integrable (finiteJointIntegrand (N := N) 0 h) (JointMoments.unitaryHaar N) ∧
        finiteJointMoment N 0 h / (N : ℂ) ^ (2 * h) =
          complexJointMoment 0 zeroParameter_admissible h := by
  exact DistinguishedPainleve.theorem1_4

/-- Theorem 1.5. `ComplexMomentFormula` includes the actual punctured limits and
simple-zero derivative values throughout the strip, as well as integrability. -/
theorem theorem1_5 :
    HasDensity (xLaw ((1 : ℕ) : ℝ) (naturalParameter_admissible 1)).toMeasure densityOne ∧
    ComplexMomentFormula 1 (fun h => hypergeometric [-2 * h] [2] 2) ∧
    HasDensity (xLaw ((2 : ℕ) : ℝ) (naturalParameter_admissible 2)).toMeasure densityTwo ∧
    ComplexMomentFormula 2 (fun h => hypergeometric [5 / 2, -2 * h] [5, 4] 8 / 12) ∧
    ∀ s : ℕ, 0 < s →
      (∀ x : ℝ, Summable (densitySeriesTerm s x)) ∧
      HasDensity (xLaw (s : ℝ) (naturalParameter_admissible s)).toMeasure (densitySeries s) ∧
      (∀ h ∈ momentStrip (s : ℝ), Summable (momentSeriesTerm s h)) ∧
      ComplexMomentFormula s (momentNumerator s) := by
  exact DistinguishedPainleve.theorem1_5

/-- Corollary 1.8, with the normalized sine kernel and strict reciprocal window. -/
theorem corollary1_8 :
    (∃! μ : ProbabilityMeasure JointMoments.Configuration, IsSinePointLaw μ) ∧
    ∀ μ : ProbabilityMeasure JointMoments.Configuration, IsSinePointLaw μ →
      (∀ᵐ C ∂μ.toMeasure, Tendsto C.cutoffSum atTop (𝓝 C.principalValue)) ∧
      HasDensity (μ.map JointMoments.Configuration.principalValue).toMeasure cauchyDensity := by
  exact DistinguishedPainleve.corollary1_8

/-- Theorem 3.1, including existence, almost-sure summability and the right endpoint. -/
theorem theorem3_1 (ν : ℝ) (hν : -1 < ν) :
    (∃ μ : ProbabilityMeasure InverseWishart.Omega, IsBesselInversePointLaw ν μ) ∧
    ∀ μ : ProbabilityMeasure InverseWishart.Omega, IsBesselInversePointLaw ν μ →
      (∀ᵐ ω ∂μ.toMeasure, Summable (InverseWishart.alphaPlus ω)) ∧
      (∀ t : ℝ, 0 < t → AnalyticAt ℝ (besselSigma ν μ) t ∧
        let f := besselSigma ν μ
        (t * deriv (deriv f) t) ^ 2 =
          4 * deriv f t ^ 2 * (f t - t * deriv f t) + 2 * ν * deriv f t + 1) ∧
      (0 < ν → ContinuousWithinAt (besselSigma ν μ) (Ici 0) 0 ∧
        besselSigma ν μ 0 = ν ^ 2 / 4) ∧
      (1 < ν → HasDerivWithinAt (besselSigma ν μ) (-1 / ν) (Ici 0) 0) := by
  exact DistinguishedPainleve.theorem3_1 ν hν

end PainleveComparator
