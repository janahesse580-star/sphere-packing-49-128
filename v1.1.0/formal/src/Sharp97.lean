import Group97End
namespace Shells.Example97
noncomputable section
open PackingM MeasureTheory Filter Metric
open scoped ENNReal
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 6000000
theorem row_value : entry.raw = 468074765303894215448656103737640423297476111482239 := by decide +kernel

theorem density_97_exact : SpherePackingConstant 97 <
    ENNReal.ofReal ((468074765303894215448656103737640423297476111482239 : ℝ)/10^65) := by
  have h := rays97.tight (blocks97.component rectangles_verified.tests) charge (by
    intro x hx
    change Contact x ≤ blocks97.gain x
    rw [gain_eq]
    exact full_contact x hx)
  change SpherePackingConstant 97 < ENNReal.ofReal (Values.digit entry.raw) at h
  rw [row_value] at h
  exact h

theorem packing_97_exact (A : Set (Space 97)) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : Space 97) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : Space 97) L)) atTop <
      ENNReal.ofReal ((468074765303894215448656103737640423297476111482239 : ℝ)/10^65) :=
  PackingM.all_closed_packings density_97_exact A radius hr sep
end
end Shells.Example97
#print axioms Shells.Example97.density_97_exact
#print axioms Shells.Example97.packing_97_exact
