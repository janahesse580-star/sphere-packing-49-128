import Group98End
namespace Shells.Example98
noncomputable section
open PackingM MeasureTheory Filter Metric
open scoped ENNReal
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 6000000
theorem row_value : entry.raw = 325520258844703784200483219973172302971128073701324 := by decide +kernel

theorem density_98_exact : SpherePackingConstant 98 <
    ENNReal.ofReal ((325520258844703784200483219973172302971128073701324 : ℝ)/10^65) := by
  have h := rays98.tight (blocks98.component rectangles_verified.tests) charge (by
    intro x hx
    change Contact x ≤ blocks98.gain x
    rw [gain_eq]
    exact full_contact x hx)
  change SpherePackingConstant 98 < ENNReal.ofReal (Values.digit entry.raw) at h
  rw [row_value] at h
  exact h

theorem packing_98_exact (A : Set (Space 98)) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : Space 98) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : Space 98) L)) atTop <
      ENNReal.ofReal ((325520258844703784200483219973172302971128073701324 : ℝ)/10^65) :=
  PackingM.all_closed_packings density_98_exact A radius hr sep
end
end Shells.Example98
#print axioms Shells.Example98.density_98_exact
#print axioms Shells.Example98.packing_98_exact
