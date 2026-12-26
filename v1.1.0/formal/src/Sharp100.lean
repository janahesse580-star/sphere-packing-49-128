import Group100End
namespace Shells.Example100
noncomputable section
open PackingM MeasureTheory Filter Metric
open scoped ENNReal
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 6000000
theorem row_value : entry.raw = 152617609035860429228273225321249313837681034168812 := by decide +kernel

theorem density_100_exact : SpherePackingConstant 100 <
    ENNReal.ofReal ((152617609035860429228273225321249313837681034168812 : ℝ)/10^65) := by
  have h := rays100.tight (blocks100.component rectangles_verified.tests) charge (by
    intro x hx
    change Contact x ≤ blocks100.gain x
    rw [gain_eq]
    exact full_contact x hx)
  change SpherePackingConstant 100 < ENNReal.ofReal (Values.digit entry.raw) at h
  rw [row_value] at h
  exact h

theorem packing_100_exact (A : Set (Space 100)) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : Space 100) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : Space 100) L)) atTop <
      ENNReal.ofReal ((152617609035860429228273225321249313837681034168812 : ℝ)/10^65) :=
  PackingM.all_closed_packings density_100_exact A radius hr sep
end
end Shells.Example100
#print axioms Shells.Example100.density_100_exact
#print axioms Shells.Example100.packing_100_exact
