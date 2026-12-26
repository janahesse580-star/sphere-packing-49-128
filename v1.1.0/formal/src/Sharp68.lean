import N68Rectangles
namespace Shells.Example68
noncomputable section
open PackingM MeasureTheory Filter Metric
open scoped ENNReal
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 6000000
theorem row_value : entry.raw = 26326668240431549842848774074095645433261568156377949305 := by decide +kernel

theorem density_68_exact : SpherePackingConstant 68 <
    ENNReal.ofReal ((26326668240431549842848774074095645433261568156377949305 : ℝ)/10^65) := by
  have h := rays68.tight (blocks68.component rectangles_verified.tests) charge (by
    intro x hx
    change Contact x ≤ blocks68.gain x
    rw [gain_eq]
    exact full_contact x hx)
  change SpherePackingConstant 68 < ENNReal.ofReal (Values.digit entry.raw) at h
  rw [row_value] at h
  exact h

theorem packing_68_exact (A : Set (Space 68)) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : Space 68) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : Space 68) L)) atTop <
      ENNReal.ofReal ((26326668240431549842848774074095645433261568156377949305 : ℝ)/10^65) :=
  PackingM.all_closed_packings density_68_exact A radius hr sep
end
end Shells.Example68
#print axioms Shells.Example68.density_68_exact
#print axioms Shells.Example68.packing_68_exact
