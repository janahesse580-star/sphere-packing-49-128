import Joint51Seg0
import Joint51Seg1
import Joint51Seg2
import Joint51Seg3
import Joint51Seg4
namespace Shells.Example51
open PackingBase PackingBase.Form PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 40000

theorem sharedLo : Example51B.firstCut = Example51A.firstCut := rfl
theorem sharedHi : Example51B.edge = Example51A.edge := rfl
theorem middle : Example51B.secondCut < Example51A.secondCut := by
  norm_num [Example51A.secondCut,Example51B.secondCut]
theorem squareEdge : Example51A.edge ^ 2 < 19/13 := by
  norm_num [Example51A.edge,Example51A.radiusNum,Example51A.radiusDen]

theorem branchEq (r : ℝ) (h : r < Example51A.edge) :
    Example51A.received r + Example51B.received r + mg (r^2) =
    (Example51A.prize (Example51A.tag r)).gain r +
    (Example51B.prize (Example51B.tag r)).gain r + mg (r^2) := by
  rw [Example51A.received,Example51B.received,sharedHi,ite_eq_left h,ite_eq_left h]

theorem floors (r : ℝ) (h : Example51A.edge ≤ r) :
    Example51A.received r = 0 ∧ Example51B.received r = 0 := by
  rw [Example51A.received,Example51B.received,sharedHi,ite_eq_right (not_lt_of_ge h),ite_eq_right (not_lt_of_ge h)]
  exact ⟨rfl,rfl⟩

theorem band0 (r : ℝ) (l : 1 ≤ r) (u : r < Example51A.firstCut) (hn : 0 < Example51A.NN r) :
    Example51A.Contact r ≤ Example51A.amount0.gain r + Example51B.amount0.gain r + mg (r^2) := by
  have a : s0.lo = 1 := by norm_num [Example51A.Span.lo,s0]
  have b : s0.hi = Example51A.firstCut := by norm_num [Example51A.Span.hi,s0,Example51A.firstCut]
  refine joint sv0 _ _ rule0 ?_ hn
  rw [a,b]
  exact ⟨l,u.le⟩

theorem band1 (r : ℝ) (l : Example51A.firstCut ≤ r) (u : r < Example51B.secondCut) (hn : 0 < Example51A.NN r) :
    Example51A.Contact r ≤ Example51A.amount1.gain r + Example51B.amount1.gain r + mg (r^2) := by
  have a : s1.lo = Example51A.firstCut := by norm_num [Example51A.Span.lo,s1,Example51A.firstCut]
  have b : s1.hi = Example51B.secondCut := by norm_num [Example51A.Span.hi,s1,Example51B.secondCut]
  refine joint sv1 _ _ rule1 ?_ hn
  rw [a,b]
  exact ⟨l,u.le⟩

theorem band2 (r : ℝ) (l : Example51B.secondCut ≤ r) (u : r < Example51A.secondCut) (hn : 0 < Example51A.NN r) :
    Example51A.Contact r ≤ Example51A.amount1.gain r + Example51B.amount2.gain r + mg (r^2) := by
  have a : s2.lo = Example51B.secondCut := by norm_num [Example51A.Span.lo,s2,Example51B.secondCut]
  have b : s2.hi = Example51A.secondCut := by norm_num [Example51A.Span.hi,s2,Example51A.secondCut]
  refine joint sv2 _ _ rule2 ?_ hn
  rw [a,b]
  exact ⟨l,u.le⟩

theorem band3 (r : ℝ) (l : Example51A.secondCut ≤ r) (u : r < Example51A.edge) (hn : 0 < Example51A.NN r) :
    Example51A.Contact r ≤ Example51A.amount2.gain r + Example51B.amount2.gain r + mg (r^2) := by
  have a : s3.lo = Example51A.secondCut := by norm_num [Example51A.Span.lo,s3,Example51A.secondCut]
  have b : s3.hi = Example51A.edge := by norm_num [Example51A.Span.hi,s3,Example51A.edge,Example51A.radiusNum,Example51A.radiusDen]
  refine joint sv3 _ _ rule3 ?_ hn
  rw [a,b]
  exact ⟨l,u.le⟩

theorem inner (r : ℝ) (hr : 1 ≤ r) (he : r < Example51A.edge) :
    Example51A.Contact r ≤ Example51A.received r + Example51B.received r + mg (r^2) := by
  rw [branchEq r he]
  have n := Example51A.posNN r ⟨hr,he.le⟩
  rw [Example51A.tag,Example51B.tag,sharedLo]
  by_cases h₁ : r < Example51A.firstCut
  · simp only [ite_eq_left h₁]
    exact band0 r hr h₁ n
  by_cases h₂ : r < Example51B.secondCut
  · have u := h₂.trans middle
    simp only [ite_eq_right h₁,ite_eq_left h₂,ite_eq_left u]
    exact band1 r (le_of_not_gt h₁) h₂ n
  by_cases h₃ : r < Example51A.secondCut
  · simp only [ite_eq_right h₁,ite_eq_right h₂,ite_eq_left h₃]
    exact band2 r (le_of_not_gt h₂) h₃ n
  simp only [ite_eq_right h₁,ite_eq_right h₂,ite_eq_right h₃]
  exact band3 r (le_of_not_gt h₃) he n

theorem outer (r : ℝ) (he : Example51A.edge ≤ r) (ht : r^2 ≤ 19/13) :
    Example51A.Contact r ≤ Example51A.received r + Example51B.received r + mg (r^2) := by
  obtain ⟨u,v⟩ := floors r he
  rw [u,v,zero_add,zero_add]
  have a : s4.lo = Example51A.edge^2 := by
    norm_num [s4,Example51A.Span.lo,Example51A.edge,Example51A.radiusNum,Example51A.radiusDen]
  have b : s4.hi = 19/13 := by norm_num [s4,Example51A.Span.hi]
  apply last sv4 rule4
  rw [a,b]
  exact ⟨pow_le_pow_left₀ (by linarith only [Example51A.edge_gt]) he 2,ht⟩

end
end Shells.Example51

#print axioms Shells.Example51.inner
#print axioms Shells.Example51.outer
