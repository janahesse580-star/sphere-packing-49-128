import Group55End
namespace Shells.Example55
noncomputable section
open PackingM MeasureTheory Filter Metric
open scoped ENNReal
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 6000000
theorem row_value : entry.raw = 3308227987179420635877208586371646953219799547269859583439 := by decide +kernel

theorem density_55_exact : SpherePackingConstant 55 <
    ENNReal.ofReal ((3308227987179420635877208586371646953219799547269859583439 : ℝ)/10^65) := by
  have h := rays55.tight (blocks55.component rectangles_verified.tests) charge (by
    intro x hx
    change Contact x ≤ blocks55.gain x
    rw [gain_eq]
    exact full_contact x hx)
  change SpherePackingConstant 55 < ENNReal.ofReal (Values.digit entry.raw) at h
  rw [row_value] at h
  exact h

theorem packing_55_exact (A : Set (Space 55)) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : Space 55) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : Space 55) L)) atTop <
      ENNReal.ofReal ((3308227987179420635877208586371646953219799547269859583439 : ℝ)/10^65) :=
  PackingM.all_closed_packings density_55_exact A radius hr sep
end
end Shells.Example55
#print axioms Shells.Example55.density_55_exact
#print axioms Shells.Example55.packing_55_exact
