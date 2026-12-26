import Ordered
import PackingM.Certificate
/-! From the finite shell tests to cyclic cancellation for all displacement pairs. -/
namespace Shells.Partition
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 1000000

theorem swap12 (P : Partition) (x y z : ℝ) : P.total x y z = P.total y x z := by
  unfold total
  rw [P.term_exchange x y z]
  ac_rfl

theorem swap23 (P : Partition) (x y z : ℝ) : P.total x y z = P.total x z y := by
  unfold total
  rw [P.term_exchange y z x, add_comm (P.term x y z) (P.term x z y)]

variable {P : Partition}

theorem at_min (h : P.Tests) {x y z : ℝ} (hx : 1 ≤ x) (xy : x ≤ y) (xz : x ≤ z)
    (ty : y ≤ x+z) (tz : z ≤ x+y) : P.total x y z ≤ 0 := by
  rcases le_total y z with yz|zy
  · exact sorted_total h hx xy yz tz
  · rw [swap23]
    exact sorted_total h hx xz zy ty

theorem every_triangle (h : P.Tests) {x y z : ℝ} (hx : 1 ≤ x) (hy : 1 ≤ y) (hz : 1 ≤ z)
    (tx : x ≤ y+z) (ty : y ≤ x+z) (tz : z ≤ x+y) : P.total x y z ≤ 0 := by
  rcases le_total x y with xy|yx
  · rcases le_total x z with xz|zx
    · exact at_min h hx xy xz ty tz
    · rw [swap23,swap12]
      exact at_min h hz zx (zx.trans xy) (by rwa [add_comm]) (by rwa [add_comm])
  · rcases le_total y z with yz|zy
    · rw [swap12]
      exact at_min h hy yx yz tx (by rwa [add_comm])
    · rw [swap23,swap12]
      exact at_min h hz (zy.trans yx) zy (by rwa [add_comm]) (by rwa [add_comm])

variable {E : Type} [NormedAddCommGroup E]

/-- The actual cyclic inequality, in precisely the order used by PackingM. -/
theorem kernel_triangle (h : P.Tests) (K : E → E → ℝ) (c : ℝ) (hc : 0 ≤ c)
    (desc : ∀ u v : E, 1 ≤ ‖u‖ → 1 ≤ ‖v‖ →
      K u v = c * P.term ‖u‖ ‖v‖ ‖u-v‖)
    {u v : E} (hu : 1 ≤ ‖u‖) (hv : 1 ≤ ‖v‖) (hd : 1 ≤ ‖u-v‖) :
    K u v + K (v-u) (-u) + K (-v) (u-v) ≤ 0 := by
  have hu' : 1 ≤ ‖-u‖ := by rwa [norm_neg]
  have hv' : 1 ≤ ‖-v‖ := by rwa [norm_neg]
  have hd' : 1 ≤ ‖v-u‖ := by rwa [norm_sub_rev]
  have utri : ‖u‖ ≤ ‖v‖ + ‖u-v‖ := by
    rw [add_comm]
    simpa only [sub_add_cancel] using norm_add_le (u-v) v
  have vtri : ‖v‖ ≤ ‖u‖ + ‖u-v‖ := by
    rw [add_comm]
    simpa only [sub_add_cancel, norm_sub_rev v u] using norm_add_le (v-u) u
  have z := every_triangle h hu hv hd utri vtri (norm_sub_le u v)
  have t : -v - (u-v) = -u := by abel
  rw [desc _ _ hu hv,desc _ _ hd' hu',desc _ _ hv' hd,norm_neg,norm_neg,
    norm_sub_rev v u,sub_neg_eq_add,sub_add_cancel,t,norm_neg,P.term_exchange ‖u-v‖ ‖u‖ ‖v‖,
    ← mul_add,← mul_add]
  exact mul_nonpos_of_nonneg_of_nonpos hc z

end
end Shells.Partition
#print axioms Shells.Partition.kernel_triangle
