import GenericRays
import PriceTheorem

/-! Exact endpoints for any component linked to verified ray data. -/
namespace Shells
noncomputable section
open PackingM MeasureTheory Filter Metric
open scoped ENNReal
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 3000000

theorem RayRecord.tight (A : RayRecord) (C : Component A.T.r.n)
    (charge : C.charge = (A.T.p:ℝ)/A.T.q)
    (pair : ∀ x : ℝ, 1 ≤ x →
      Real.exp (-(A.T.r.scale*x^2))*A.T.w.spatial (A.T.r.scale*x^2) ≤ C.gain x) :
    SpherePackingConstant A.T.r.n < ENNReal.ofReal (Values.digit A.T.r.raw) := by
  have tests := discharge A.T.member A.T.exactData (C := C) ⟨charge,A.spectrum,pair⟩
  exact Values.exact_endpoint A.T.member tests.certificate tests.match_ratio rfl

theorem RayRecord.compact (A : RayRecord) (C : Component A.T.r.n)
    (charge : C.charge = (A.T.p:ℝ)/A.T.q)
    (stop : ∀ x : ℝ, 1 ≤ x → A.limitSq ≤ x^2 → 0 ≤ C.gain x)
    (inside : ∀ x : ℝ, 1 ≤ x → x^2 < A.limitSq →
      Real.exp (-(A.T.r.scale*x^2))*A.T.w.spatial (A.T.r.scale*x^2) ≤ C.gain x) :
    SpherePackingConstant A.T.r.n < ENNReal.ofReal (Values.digit A.T.r.raw) := by
  refine A.tight C charge ?_
  intro x hx
  rcases lt_or_ge (x^2) A.limitSq with he|he
  · exact inside x hx he
  · exact (A.outside x he).trans (stop x hx he)
end
end Shells
#print axioms Shells.RayRecord.tight
#print axioms Shells.RayRecord.compact
