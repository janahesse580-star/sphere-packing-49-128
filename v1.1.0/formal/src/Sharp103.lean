import Group103End
namespace Shells.Example103
noncomputable section
open PackingM MeasureTheory Filter Metric
open scoped ENNReal
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 6000000
theorem row_value : entry.raw = 48650358476646233287761873505463173589254296550851 := by decide +kernel

theorem density_103_exact : SpherePackingConstant 103 <
    ENNReal.ofReal ((48650358476646233287761873505463173589254296550851 : ℝ)/10^65) := by
  have h := rays103.tight (blocks103.component rectangles_verified.tests) charge (by
    intro x hx
    change Contact x ≤ blocks103.gain x
    rw [gain_eq]
    exact full_contact x hx)
  change SpherePackingConstant 103 < ENNReal.ofReal (Values.digit entry.raw) at h
  rw [row_value] at h
  exact h

theorem packing_103_exact (A : Set (Space 103)) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : Space 103) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : Space 103) L)) atTop <
      ENNReal.ofReal ((48650358476646233287761873505463173589254296550851 : ℝ)/10^65) :=
  PackingM.all_closed_packings density_103_exact A radius hr sep
end
end Shells.Example103
#print axioms Shells.Example103.density_103_exact
#print axioms Shells.Example103.packing_103_exact
