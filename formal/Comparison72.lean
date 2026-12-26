import Density72
import Reference72

namespace Shells.Example72
open PackingM MeasureTheory Metric Filter
open scoped ENNReal
set_option autoImplicit false

/-- The numerical endpoint is strictly below a specified fraction of the
unrounded comparison expression. No claim of historical priority is formalized. -/
theorem end_lt :
    ENNReal.ofReal ((58174635446087063849282367285061303 : ℝ) / 10^45) <
    ENNReal.ofReal ((1 - (276470434310:ℝ)/10^14) * Reference.a18) := by
  have pos : 0 < ((58174635446087063849282367285061303 : ℝ) / 10^45) := by positivity
  exact (ENNReal.ofReal_lt_ofReal_iff (pos.trans Reference.reduction)).mpr Reference.reduction

theorem density_below_reference :
    SpherePackingConstant 72 <
    ENNReal.ofReal ((1 - (276470434310:ℝ)/10^14) * Reference.a18) :=
  density_72.trans end_lt

theorem packing_below_reference (A : Set (Space 72)) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : Space 72) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : Space 72) L)) atTop <
      ENNReal.ofReal ((1 - (276470434310:ℝ)/10^14) * Reference.a18) :=
  (packing_72 A radius hr sep).trans end_lt

end Shells.Example72
#print axioms Shells.Example72.density_72
#print axioms Shells.Example72.packing_72
#print axioms Shells.Example72.density_below_reference
#print axioms Shells.Example72.packing_below_reference
