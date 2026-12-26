import PriceTheorem
import Comparison72

/-! An unconditional result at the scale of the long decimal columns. -/
namespace Shells.Example72
noncomputable section
open PackingM MeasureTheory Filter Metric
open scoped ENNReal
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 5000000

theorem tests72 : ScalarTests entry data (blocks72.component rectangles_verified.tests) := by
  refine discharge member weights_ok ⟨charge,spectrum,?_⟩
  intro x hx
  change Contact x ≤ blocks72.gain x
  rw [gain_eq]
  exact full_contact x hx

theorem row_value : entry.raw = 5817463544608706384928236728506130233976182310790079942 := by
  decide +kernel

/-- The strict endpoint matches upper_e65 in dimension 72. -/
theorem density_72_exact : SpherePackingConstant 72 <
    ENNReal.ofReal ((5817463544608706384928236728506130233976182310790079942 : ℝ)/10^65) := by
  have h := Values.exact_endpoint member tests72.certificate tests72.match_ratio rfl
  rw [row_value] at h
  exact h

theorem packing_72_exact (A : Set (Space 72)) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : Space 72) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : Space 72) L)) atTop <
      ENNReal.ofReal ((5817463544608706384928236728506130233976182310790079942 : ℝ)/10^65) :=
  PackingM.all_closed_packings density_72_exact A radius hr sep

end
end Shells.Example72
#print axioms Shells.Example72.density_72_exact
#print axioms Shells.Example72.packing_72_exact
