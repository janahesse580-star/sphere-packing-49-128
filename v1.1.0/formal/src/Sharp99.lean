import Group99End
namespace Shells.Example99
noncomputable section
open PackingM MeasureTheory Filter Metric
open scoped ENNReal
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 6000000
theorem row_value : entry.raw = 221735503937131360751697626191912185179514984100722 := by decide +kernel

theorem density_99_exact : SpherePackingConstant 99 <
    ENNReal.ofReal ((221735503937131360751697626191912185179514984100722 : ℝ)/10^65) := by
  have h := rays99.tight (blocks99.component rectangles_verified.tests) charge (by
    intro x hx
    change Contact x ≤ blocks99.gain x
    rw [gain_eq]
    exact full_contact x hx)
  change SpherePackingConstant 99 < ENNReal.ofReal (Values.digit entry.raw) at h
  rw [row_value] at h
  exact h

theorem packing_99_exact (A : Set (Space 99)) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : Space 99) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : Space 99) L)) atTop <
      ENNReal.ofReal ((221735503937131360751697626191912185179514984100722 : ℝ)/10^65) :=
  PackingM.all_closed_packings density_99_exact A radius hr sep
end
end Shells.Example99
#print axioms Shells.Example99.density_99_exact
#print axioms Shells.Example99.packing_99_exact
