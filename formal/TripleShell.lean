import Entries
import Faces

/-! Conditional statement for arbitrary packings. The 80 comparisons are checked
as integers. Supplying the matching analytic certificate is a separate obligation. -/
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 2000000
open MeasureTheory Filter Metric
open scoped ENNReal
namespace Shells
theorem arbitrary (r : Row) (included : r ∈ inputs) (S : PackingM.Certificate r.n)
    (h₁ : S.ratio = (r.p:ℝ)/r.q) (h₂ : S.a = (r.c:ℝ)/r.den)
    (A : Set (EuclideanSpace ℝ (Fin r.n))) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : EuclideanSpace ℝ (Fin r.n)) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : EuclideanSpace ℝ (Fin r.n)) L)) atTop < ENNReal.ofReal r.limit :=
  r.unrestricted (validated r included) S h₁ h₂ A radius hr sep
end Shells
#print axioms Shells.mixed_faces
#print axioms Shells.all_long
#print axioms Shells.dimensions
#print axioms Shells.endpoints
#print axioms Shells.arbitrary
