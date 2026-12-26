import N119Rectangles
namespace Shells.Example119
noncomputable section
open PackingM MeasureTheory Filter Metric
open scoped ENNReal
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 6000000
theorem row_value : entry.raw = 102624004877821591948760208636292674209233104903 := by decide +kernel

theorem density_119_exact : SpherePackingConstant 119 <
    ENNReal.ofReal ((102624004877821591948760208636292674209233104903 : ℝ)/10^65) := by
  have h := rays119.tight (blocks119.component rectangles_verified.tests) charge (by
    intro x hx
    change Contact x ≤ blocks119.gain x
    rw [gain_eq]
    exact full_contact x hx)
  change SpherePackingConstant 119 < ENNReal.ofReal (Values.digit entry.raw) at h
  rw [row_value] at h
  exact h

theorem packing_119_exact (A : Set (Space 119)) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : Space 119) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : Space 119) L)) atTop <
      ENNReal.ofReal ((102624004877821591948760208636292674209233104903 : ℝ)/10^65) :=
  PackingM.all_closed_packings density_119_exact A radius hr sep
end
end Shells.Example119
#print axioms Shells.Example119.density_119_exact
#print axioms Shells.Example119.packing_119_exact
