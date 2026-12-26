import Denominator
import Segment0
import Segment1
import Segment2

namespace Shells.Example72
open PackingM Set
open scoped ENNReal
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 1800000
set_option maxRecDepth 50000

def firstCut : ℝ := 3436/3125
def secondCut : ℝ := 22183/20000

theorem orderCuts : 1 < firstCut ∧ firstCut < secondCut ∧ secondCut < edge ∧ edge^2 < 2 := by
  norm_num [firstCut,secondCut,edge,radiusNum,radiusDen]

def tag (r : ℝ) : ℕ := if r < firstCut then 0 else if r < secondCut then 1 else 2

def prize (i : ℕ) : Credit := if i = 0 then amount0 else if i = 1 then amount1 else amount2

def received (r : ℝ) := if r < edge then (prize (tag r)).gain r else 0

theorem full_contact (r : ℝ) (hr : 1 ≤ r) : Contact r ≤ received r := by
  unfold received
  split
  · next he =>
    have ne := (posNN r ⟨hr,he.le⟩).ne'
    by_cases a : r < firstCut
    · have s : r ∈ Icc span0.lo span0.hi := by
        have lr : span0.lo = 1 := by norm_num [Span.lo,span0]
        have rr : span0.hi = firstCut := by norm_num [Span.hi,span0,firstCut]
        rw [lr,rr]
        exact ⟨hr,a.le⟩
      simp only [tag,a,ite_true]
      exact apply_segment (s:=span0) (by decide +kernel) part0 s ne
    by_cases b : r < secondCut
    · have s : r ∈ Icc span1.lo span1.hi := by
        have lr : span1.lo = firstCut := by norm_num [Span.lo,span1,firstCut]
        have rr : span1.hi = secondCut := by norm_num [Span.hi,span1,secondCut]
        rw [lr,rr]
        exact ⟨le_of_not_gt a,b.le⟩
      simp only [tag,a,ite_false,b,ite_true]
      exact apply_segment (s:=span1) (by decide +kernel) part1 s ne
    · have s : r ∈ Icc span2.lo span2.hi := by
        have lr : span2.lo = secondCut := by norm_num [Span.lo,span2,secondCut]
        have rr : span2.hi = edge := by norm_num [Span.hi,span2,edge,radiusNum,radiusDen]
        rw [lr,rr]
        exact ⟨le_of_not_gt b,he.le⟩
      simp only [tag,a,ite_false,b]
      exact apply_segment (s:=span2) (by decide +kernel) part2 s ne
  · next he => exact exterior r (le_of_not_gt he)

/-- The remaining obligations are the geometric component and its two scalar identities. -/
theorem bound_of_component (C : Component 72)
    (ho : C.charge = (chargeNumer:ℝ)/chargeDen)
    (hp : ∀ r : ℝ, 1 ≤ r → C.gain r = received r) :
    SpherePackingConstant 72 <
      ENNReal.ofReal ((58174635446087063849282367285061303 : ℝ)/10^45) := by
  refine upper C ⟨ho,spectrum,?_⟩
  intro r hr
  rw [hp r hr]
  exact full_contact r hr

end
end Shells.Example72
#print axioms Shells.Example72.full_contact
#print axioms Shells.Example72.bound_of_component
