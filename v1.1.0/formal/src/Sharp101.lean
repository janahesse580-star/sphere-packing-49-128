import Group101End
namespace Shells.Example101
noncomputable section
open PackingM MeasureTheory Filter Metric
open scoped ENNReal
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 6000000
theorem row_value : entry.raw = 104774627568351556153783951201470762878473257142614 := by decide +kernel

theorem density_101_exact : SpherePackingConstant 101 <
    ENNReal.ofReal ((104774627568351556153783951201470762878473257142614 : ℝ)/10^65) := by
  have h := rays101.tight (blocks101.component rectangles_verified.tests) charge (by
    intro x hx
    change Contact x ≤ blocks101.gain x
    rw [gain_eq]
    exact full_contact x hx)
  change SpherePackingConstant 101 < ENNReal.ofReal (Values.digit entry.raw) at h
  rw [row_value] at h
  exact h

theorem packing_101_exact (A : Set (Space 101)) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : Space 101) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : Space 101) L)) atTop <
      ENNReal.ofReal ((104774627568351556153783951201470762878473257142614 : ℝ)/10^65) :=
  PackingM.all_closed_packings density_101_exact A radius hr sep
end
end Shells.Example101
#print axioms Shells.Example101.density_101_exact
#print axioms Shells.Example101.packing_101_exact
