import Mathlib.Topology.Instances.AddCircle.Real
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Angle
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Probability.Moments.Covariance
import Mathlib.Tactic.Positivity

open Real MeasureTheory Set
open scoped ENNReal

abbrev DinovTorusOne := Real.Angle × ℝ
abbrev DinovTorusTwo := DinovTorusOne × DinovTorusOne
abbrev DinovCartesianTwo := (ℝ × ℝ) × (ℝ × ℝ)

noncomputable def dinovAngleMeasureSpace : MeasureSpace Real.Angle :=
  @AddCircle.measureSpace (2 * π) ⟨by positivity⟩

noncomputable def dinovAction : Measure ℝ := volume.restrict (Ioi (0 : ℝ))

noncomputable def dinovR2 (x : ℝ × ℝ) : ℝ := x.1^2 + x.2^2

def dinovActualCoordinate (i : Bool × Bool) (x : DinovCartesianTwo) : ℝ :=
  if i.2 then (if i.1 then x.2 else x.1).2 else (if i.1 then x.2 else x.1).1

noncomputable def dinovActualCovariance (μ : Measure DinovCartesianTwo) :
    Matrix (Bool × Bool) (Bool × Bool) ℝ :=
  fun i k => ProbabilityTheory.covariance (dinovActualCoordinate i) (dinovActualCoordinate k) μ

noncomputable def dinovActualUncertainty (μ : Measure DinovCartesianTwo) (j : Bool) : ℝ :=
  sqrt (Matrix.det
    !![dinovActualCovariance μ (j, false) (j, false), dinovActualCovariance μ (j, false) (j, true);
       dinovActualCovariance μ (j, true) (j, false), dinovActualCovariance μ (j, true) (j, true)])

noncomputable def dinovTorusBase : Measure DinovTorusOne :=
  letI : MeasureSpace Real.Angle := dinovAngleMeasureSpace
  (volume : Measure Real.Angle).prod dinovAction

noncomputable def dinovTorusFullBase : Measure DinovTorusTwo :=
  dinovTorusBase.prod dinovTorusBase

noncomputable def dinovPsiA (z : DinovTorusOne) : ℝ × ℝ :=
  (sqrt (2 * z.2) * z.1.sin, sqrt (2 * z.2) * z.1.cos)

noncomputable def dinovPsiA2 : DinovTorusTwo → DinovCartesianTwo :=
  Prod.map dinovPsiA dinovPsiA

def dinovActionProjection (z : DinovTorusTwo) : ℝ × ℝ :=
  (z.1.2, z.2.2)

noncomputable def dinovRadialAction (x : DinovCartesianTwo) : ℝ × ℝ :=
  (dinovR2 x.1 / 2, dinovR2 x.2 / 2)

noncomputable def dinovCartesianLaw (F : DinovCartesianTwo → ℝ) : Measure DinovCartesianTwo :=
  volume.withDensity (fun x => ENNReal.ofReal (F x))

def dinovSourcePullback (F : DinovCartesianTwo → ℝ) (z : DinovTorusTwo) : ℝ :=
  F (dinovPsiA2 z)

noncomputable def dinovSourceTorusLaw (F : DinovCartesianTwo → ℝ) : Measure DinovTorusTwo :=
  dinovTorusFullBase.withDensity (fun z => ENNReal.ofReal (dinovSourcePullback F z))

noncomputable def dinovSourceEntropy (F : DinovCartesianTwo → ℝ) : ℝ :=
  -(∫ x, F x * log (F x))

noncomputable def dinovSourceUncertainty (F : DinovCartesianTwo → ℝ) (j : Bool) : ℝ :=
  dinovActualUncertainty (dinovCartesianLaw F) j

def dinovActionDensity (r : (ℝ × ℝ) → ℝ) : Prop :=
  Measurable r ∧ (∀ J, 0 ≤ r J) ∧
    (∫⁻ J, ENNReal.ofReal (r J) ∂dinovAction.prod dinovAction) = 1

def dinovOneActionDensity (r : ℝ → ℝ) : Prop :=
  Measurable r ∧ (∀ J, 0 ≤ r J) ∧ (∫⁻ J, ENNReal.ofReal (r J) ∂dinovAction) = 1

noncomputable def dinovActionLaw (r : (ℝ × ℝ) → ℝ) : Measure (ℝ × ℝ) :=
  (dinovAction.prod dinovAction).withDensity (fun J => ENNReal.ofReal (r J))

def dinovSourceState (F : DinovCartesianTwo → ℝ) : Prop :=
  Measurable F ∧ (∀ x, 0 ≤ F x) ∧ IsProbabilityMeasure (dinovCartesianLaw F) ∧
    Integrable (fun x => F x * log (F x)) volume ∧
    (∀ i, MemLp (dinovActualCoordinate i) 2 (dinovCartesianLaw F)) ∧
    (dinovActualCovariance (dinovCartesianLaw F)).PosDef ∧
    Integrable (fun z => dinovSourcePullback F z * log (dinovSourcePullback F z))
      dinovTorusFullBase ∧
    (∫ z, dinovSourcePullback F z * log (dinovSourcePullback F z) ∂dinovTorusFullBase) =
      (∫ x, F x * log (F x)) ∧
    Measure.map dinovPsiA2 (dinovSourceTorusLaw F) = dinovCartesianLaw F

def dinovCommonActionMarginal (F G : DinovCartesianTwo → ℝ) (r : (ℝ × ℝ) → ℝ) : Prop :=
  letI : MeasureSpace Real.Angle := dinovAngleMeasureSpace
  (∀ᵐ J ∂dinovAction.prod dinovAction,
    Integrable (fun ts : Real.Angle × Real.Angle => dinovSourcePullback F ((ts.1, J.1), (ts.2, J.2))) volume ∧
    (∫ ts : Real.Angle × Real.Angle, dinovSourcePullback F ((ts.1, J.1), (ts.2, J.2))) = r J) ∧
  (∀ᵐ J ∂dinovAction.prod dinovAction,
    Integrable (fun ts : Real.Angle × Real.Angle => dinovSourcePullback G ((ts.1, J.1), (ts.2, J.2))) volume ∧
    (∫ ts : Real.Angle × Real.Angle, dinovSourcePullback G ((ts.1, J.1), (ts.2, J.2))) = r J) ∧
  Measure.map dinovActionProjection (dinovSourceTorusLaw F) = dinovActionLaw r ∧
  Measure.map dinovActionProjection (dinovSourceTorusLaw G) = dinovActionLaw r ∧
  Measure.map dinovRadialAction (dinovCartesianLaw F) = dinovActionLaw r ∧
  Measure.map dinovRadialAction (dinovCartesianLaw G) = dinovActionLaw r

def dinovPhaseUniformProduct (G : DinovCartesianTwo → ℝ) (r : (ℝ × ℝ) → ℝ) : Prop :=
  (dinovSourcePullback G =ᵐ[dinovTorusFullBase] fun z => r (dinovActionProjection z) / (2 * π)^2) ∧
    ∃ r₀ r₁ : ℝ → ℝ, dinovOneActionDensity r₀ ∧ dinovOneActionDensity r₁ ∧
      (r =ᵐ[dinovAction.prod dinovAction] fun J => r₀ J.1 * r₁ J.2)

/-- The minimum clause of Dinov's Conjecture 3.22(ii) for two degrees of freedom. -/
def wishpool_target_prop : Prop :=
  ∀ (s : ℝ) (r : (ℝ × ℝ) → ℝ) (F G : DinovCartesianTwo → ℝ),
    dinovActionDensity r → dinovSourceState F → dinovSourceState G →
    dinovCommonActionMarginal F G r → dinovPhaseUniformProduct G r →
    s ≤ dinovSourceEntropy F → s ≤ dinovSourceEntropy G →
    ∀ j : Bool, dinovSourceUncertainty G j ≤ dinovSourceUncertainty F j
