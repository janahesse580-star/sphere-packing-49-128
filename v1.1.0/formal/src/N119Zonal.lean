import N119Geometry
import PackingBase.UnitSphere
namespace Shells.Example119
noncomputable section
open PackingBase PackingBase.Harmonic PackingM Form Set
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 30000

def direction (x : Space 119) : Vec 119 := fun i => x i / ‖x‖

theorem dir_unit (x : Space 119) (hx : 1 ≤ ‖x‖) : rad (direction x) = 1 := by
  have hp : 0 < ‖x‖ := zero_lt_one.trans_le hx
  simp only [rad,ip,direction,← sq,div_pow,← Finset.sum_div,
    ← EuclideanSpace.real_norm_sq_eq,div_self (pow_ne_zero 2 hp.ne')]

theorem dir_dot (x y : Space 119) (hx : 1 ≤ ‖x‖) (hy : 1 ≤ ‖y‖) :
    ip (direction x) (direction y) = cosine ‖x‖ ‖y‖ ‖x-y‖ := by
  have hp : 0 < ‖x‖ := zero_lt_one.trans_le hx
  have hq : 0 < ‖y‖ := zero_lt_one.trans_le hy
  have s : ‖x‖^2 + ‖y‖^2 - ‖x-y‖^2 = 2 * ∑ i, x i * y i := by
    rw [EuclideanSpace.real_norm_sq_eq,EuclideanSpace.real_norm_sq_eq,
      EuclideanSpace.real_norm_sq_eq,← Finset.sum_add_distrib,← Finset.sum_sub_distrib,Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    change x i ^ 2 + y i ^ 2 - (x i - y i)^2 = _
    ring
  simp only [ip,direction,div_mul_div_comm,← Finset.sum_div,cosine,s]
  field_simp

def zonalForm (q : ℕ) : Form := seriesForm q 0 (coeffs 119 q)
def zonalFun (q : ℕ) (t : ℝ) := eval t (zonalForm (q+1))
def zonalKernel (q : ℕ) (x y : Space 119) :=
  series (q+1) 0 (coeffs 119 (q+1)) (direction x) (direction y)

theorem zonal_gram (q : ℕ) : Gram (zonalKernel q) := by
  unfold zonalKernel
  simpa only [one_mul] using
    (Gram.zonal 119 (q+1)).weights direction (fun _ => 1)

theorem zonal_eval (q : ℕ) (x y : Space 119) (hx : 1 ≤ ‖x‖) (hy : 1 ≤ ‖y‖) :
    zonalKernel q x y = zonalFun q (cosine ‖x‖ ‖y‖ ‖x-y‖) := by
  rw [← dir_dot x y hx hy]
  exact (seriesForm_correct (dir_unit x hx) (dir_unit y hy) _ _ _).symm
end
end Shells.Example119

#print axioms Shells.Example119.zonal_eval
