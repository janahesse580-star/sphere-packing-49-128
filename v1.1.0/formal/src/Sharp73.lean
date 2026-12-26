import N73Rectangles
namespace Shells.Example73
noncomputable section
open PackingM MeasureTheory Filter Metric
open scoped ENNReal
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 6000000
theorem row_value : entry.raw = 3969821531423657915367572637852127723009767334293146337 := by decide +kernel

theorem density_73_exact : SpherePackingConstant 73 <
    ENNReal.ofReal ((3969821531423657915367572637852127723009767334293146337 : ℝ)/10^65) := by
  have h := rays73.tight (blocks73.component rectangles_verified.tests) charge (by
    intro x hx
    change Contact x ≤ blocks73.gain x
    rw [gain_eq]
    exact full_contact x hx)
  change SpherePackingConstant 73 < ENNReal.ofReal (Values.digit entry.raw) at h
  rw [row_value] at h
  exact h

theorem packing_73_exact (A : Set (Space 73)) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : Space 73) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : Space 73) L)) atTop <
      ENNReal.ofReal ((3969821531423657915367572637852127723009767334293146337 : ℝ)/10^65) :=
  PackingM.all_closed_packings density_73_exact A radius hr sep
end
end Shells.Example73
#print axioms Shells.Example73.density_73_exact
#print axioms Shells.Example73.packing_73_exact
