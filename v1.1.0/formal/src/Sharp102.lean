import Group102End
namespace Shells.Example102
noncomputable section
open PackingM MeasureTheory Filter Metric
open scoped ENNReal
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 6000000
theorem row_value : entry.raw = 72365876492197117781053052816614072507740314855416 := by decide +kernel

theorem density_102_exact : SpherePackingConstant 102 <
    ENNReal.ofReal ((72365876492197117781053052816614072507740314855416 : ℝ)/10^65) := by
  have h := rays102.tight (blocks102.component rectangles_verified.tests) charge (by
    intro x hx
    change Contact x ≤ blocks102.gain x
    rw [gain_eq]
    exact full_contact x hx)
  change SpherePackingConstant 102 < ENNReal.ofReal (Values.digit entry.raw) at h
  rw [row_value] at h
  exact h

theorem packing_102_exact (A : Set (Space 102)) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : Space 102) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : Space 102) L)) atTop <
      ENNReal.ofReal ((72365876492197117781053052816614072507740314855416 : ℝ)/10^65) :=
  PackingM.all_closed_packings density_102_exact A radius hr sep
end
end Shells.Example102
#print axioms Shells.Example102.density_102_exact
#print axioms Shells.Example102.packing_102_exact
