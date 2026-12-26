import Rectangles72

/-! No geometric, analytic, arithmetic, or certificate hypotheses remain. -/
namespace Shells.Example72
noncomputable section
open PackingM MeasureTheory Metric Filter
open scoped ENNReal
set_option autoImplicit false

/-- Upper bound on the unrestricted equal-ball packing constant in dimension 72. -/
theorem density_72 : SpherePackingConstant 72 <
    ENNReal.ofReal ((58174635446087063849282367285061303 : ℝ) / 10^45) :=
  bound_from_faces rectangles_verified

/-- Upper natural density in expanding balls. No periodicity, regularity,
saturation, or lattice condition is required. -/
theorem packing_72 (A : Set (Space 72)) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : Space 72) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : Space 72) L)) atTop <
      ENNReal.ofReal ((58174635446087063849282367285061303 : ℝ) / 10^45) :=
  arbitrary_from_faces rectangles_verified A radius hr sep
end
end Shells.Example72
#print axioms Shells.Example72.density_72
#print axioms Shells.Example72.packing_72
