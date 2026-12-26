import Numeric
namespace Shells
open PackingM MeasureTheory Metric Filter
open scoped ENNReal
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 2000000

/-- A proven binding between one row, integer Fourier weights, and an origin charge.
There is no analytic feasibility field in this structure. -/
structure Receipt where
  r : Row
  w : Expansion
  p : ℕ
  q : ℕ
  u : ℤ
  v : ℤ
  member : r ∈ inputs
  exactData : Checks r w p q u v

theorem Receipt.bound (T : Receipt) (C : Component T.r.n)
    (h : Remaining T.r T.w T.p T.q C) :
    SpherePackingConstant T.r.n < ENNReal.ofReal T.r.limit :=
  (discharge T.member T.exactData h).upper T.member

theorem Receipt.arbitrary (T : Receipt) (C : Component T.r.n)
    (h : Remaining T.r T.w T.p T.q C)
    (A : Set (Space T.r.n)) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : Space T.r.n) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : Space T.r.n) L)) atTop < ENNReal.ofReal T.r.limit :=
  from_checks T.member T.exactData h A radius hr sep
end Shells
#print axioms Shells.Receipt.arbitrary
