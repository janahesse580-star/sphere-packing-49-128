import Blocks
/-! The vector kernel realizes exactly the scalar cyclic and pair tests. -/
namespace Shells.Blocks
noncomputable section
open PackingBase.Harmonic Set
open scoped Classical
set_option autoImplicit false
set_option maxHeartbeats 1800000

variable {P : Partition} {E : Type} [NormedAddCommGroup E] (D : Blocks P E)

theorem combine {x y : E} (hx : 1 ≤ ‖x‖) (hy : 1 ≤ ‖y‖) :
    D.kernel x y = D.factor * (weight P x * weight P y *
      P.W (P.tag ‖x‖) (P.tag ‖y‖) (cosine ‖x‖ ‖y‖ ‖x-y‖)) := by
  rw [kernel,D.synthesis,mul_add (weight P x * weight P y),Finset.mul_sum]
  simp only [base,label,nz hx,nz hy,ite_false]
  congr 2
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [D.angular i (Finset.mem_range.mp hi) x y hx hy, mul_assoc (weight P x * weight P y)]

theorem at_sides (x y : E) (hx : 1 ≤ ‖x‖) (hy : 1 ≤ ‖y‖) :
    D.kernel x y = D.factor * P.term ‖x‖ ‖y‖ ‖x-y‖ := by
  rw [D.combine hx hy, Partition.term]
  by_cases a : ‖x‖ < P.L
  · by_cases b : ‖y‖ < P.L
    · simp only [weight,nz hx,nz hy,ite_false,a,b,and_self,ite_true,div_eq_mul_inv,mul_inv]
      ac_rfl
    · simp only [weight,nz hy,b,and_false,ite_false,mul_zero,zero_mul]
  · simp only [weight,nz hx,a,false_and,ite_false,mul_zero,zero_mul]

theorem triangle (h : P.Tests) {u v : E} (hu : 1 ≤ ‖u‖) (hv : 1 ≤ ‖v‖) (ht : 1 ≤ ‖u-v‖) :
    D.kernel u v + D.kernel (v-u) (-u) + D.kernel (-v) (u-v) ≤ 0 :=
  Partition.kernel_triangle h D.kernel D.factor D.pos.le D.at_sides hu hv ht

theorem cutoff {x : E} (hx : 2 ≤ ‖x‖) (y : E) : D.kernel x y = 0 := by
  have ht := P.small
  have lt : ¬ ‖x‖ < P.L := by
    have : P.L ≤ 2 := by nlinarith only [ht,sq_nonneg (P.L-1)]
    exact not_lt.mpr (this.trans hx)
  have nx := nz ((show (1:ℝ) ≤ 2 by norm_num).trans hx)
  have z : weight P x = 0 := by simp [weight,nx,lt]
  simp [kernel,base,nx,z]

def gain (r : ℝ) : ℝ :=
  if r < P.L then
    2*(D.a/D.B)*(P.R r)⁻¹ * D.m 0 (P.tag r) -
      D.factor * ((P.R r)⁻¹*(P.R r)⁻¹*P.W (P.tag r) (P.tag r) 1)
  else 0

theorem diagonal {x : E} (hx : 1 ≤ ‖x‖) :
    D.kernel x x + D.kernel x 0 + D.kernel 0 x = - D.gain ‖x‖ := by
  have h : cosine ‖x‖ ‖x‖ ‖x-x‖ = 1 := by
    have a : 0 < ‖x‖ := zero_lt_one.trans_le hx
    rw [sub_self,norm_zero,cosine]
    field_simp
    ring
  rw [D.symmetric x 0,D.origin_side hx,D.combine hx hx,h,gain]
  simp only [weight,nz hx,ite_false]
  split <;> ring

end
end Shells.Blocks
#print axioms Shells.Blocks.triangle
#print axioms Shells.Blocks.diagonal
#print axioms Shells.Blocks.cutoff
