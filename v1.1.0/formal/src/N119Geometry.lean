import N119Angles

namespace Shells.Example119
noncomputable section
open Set
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 20000

def leftEnd := choose3 (1:ℝ) firstCut secondCut
def rightEnd := choose3 firstCut secondCut edge

theorem right_range (i : ℕ) : 1 ≤ rightEnd i ∧ rightEnd i ≤ edge := by
  obtain ⟨a,b,c,_⟩ := orderCuts
  rcases i with _|(_|i)
  · exact ⟨a.le,(b.trans c).le⟩
  · exact ⟨(a.trans b).le,c.le⟩
  · exact ⟨((a.trans b).trans c).le,le_rfl⟩

theorem tag_valid (x : ℝ) : tag x < 3 := by
  unfold tag
  split_ifs <;> decide

theorem in_range (r : ℝ) (h : r ∈ Ico 1 edge) :
    r ∈ Icc (leftEnd (tag r)) (rightEnd (tag r)) := by
  unfold tag
  split_ifs with a b
  · exact ⟨h.1,a.le⟩
  · exact ⟨le_of_not_gt a,b.le⟩
  · exact ⟨le_of_not_gt b,h.2.le⟩

theorem tag_mono : Monotone tag := by
  intro x y xy
  unfold tag
  split_ifs <;> first | decide | linarith

def bands : Partition where
  k := 3
  L := edge
  split := firstCut
  lo := leftEnd
  hi := rightEnd
  tag := tag
  R := recip
  R' := rate
  W := angle
  symmetric := swap
  zero := rfl
  split_ge := orderCuts.1.le
  small := orderCuts.2.2.2.le
  in_range := fun r _ => tag_valid r
  in_band := in_range
  ordered := tag_mono.monotoneOn _
  long := by
    intro r _ ne
    by_contra! lt
    exact ne (by simp [tag,lt])
  bounded := by
    intro i _
    have z := right_range i
    have t : (rightEnd i)^2 ≤ edge^2 := by
      simpa only [sq] using mul_self_le_mul_self (zero_le_one.trans z.1) z.2
    exact t.trans orderCuts.2.2.2.le

theorem long_interval (i j : ℕ) :
    cosine (rightEnd i) (rightEnd j) firstCut ≤ 11/20 := by
  have c := cap (right_range i).1 (right_range j).1 orderCuts.1.le
    (right_range i).2 (right_range j).2 (le_refl firstCut)
    orderCuts.2.2.2.le orderCuts.2.2.2.le
  exact c.trans (by norm_num [cosine,edge,radiusNum,radiusDen,firstCut])

/-- The only outstanding cyclic tests for the specified geometry are its rectangles. -/
structure Rectangles : Prop where
  first : ∀ i j : ℕ, i ≤ j → j < 3 →
    ∀ y ∈ Icc (leftEnd i) (rightEnd i), ∀ z ∈ Icc (leftEnd j) (rightEnd j),
      bands.interior i j 1 y z
  second : ∀ i j : ℕ, i ≤ j → j < 3 → i ≠ 0 →
    ∀ x ∈ Icc 1 firstCut, ∀ z ∈ Icc (leftEnd j) (rightEnd j),
      bands.interior i j x (leftEnd i) z
  third : ∀ i j : ℕ, i < j → j < 3 →
    ∀ x ∈ Icc 1 firstCut, ∀ y ∈ Icc (leftEnd i) (rightEnd i),
      bands.interior i j x y (leftEnd j)

theorem Rectangles.tests (q : Rectangles) : bands.Tests where
  profile := profile
  near := fun i _ => cross119 i
  shortSign := fun i j _ _ => short_sign i j
  far := fun i j _ _ hi hj x hx => far_negative i j hi hj x ⟨hx.1,hx.2.trans (long_interval i j)⟩
  first := q.first
  second := q.second
  third := q.third

theorem cyclic (q : Rectangles) {x y z : ℝ} (hx : 1 ≤ x) (hy : 1 ≤ y) (hz : 1 ≤ z)
    (tx : x ≤ y+z) (ty : y ≤ x+z) (tz : z ≤ x+y) : bands.total x y z ≤ 0 :=
  Partition.every_triangle q.tests hx hy hz tx ty tz

end
end Shells.Example119
#print axioms Shells.Example119.Rectangles.tests
#print axioms Shells.Example119.cyclic
