import Old51Triangles
import Assembly
/-! A separate weight at the base point of a matrix kernel.
The off-origin cyclic constraint sees no base point. -/
namespace Shells.Reweight
open PackingBase PackingM PackingBase.Harmonic PackingM.Mixed
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 3200000
set_option maxRecDepth 16000

variable {n : ℕ} (A : Shape) (hd : 0 < n) (a d : ℝ)

def w (x : Space n) : ℝ := if x = 0 then a/d else 1

def mat (x y : Space n) : ℝ :=
  w a d x * w a d y * A.K (d/A.T.charge.val) hd x y

def income (r : ℝ) : ℝ :=
  -(2*a*(A.W (r^2) * A.T.origin (A.U (r^2))) +
    d*(A.W (r^2) * A.W (r^2) * A.T.phi.val 1 (A.U (r^2)) (A.U (r^2)))) /
    A.T.charge.val

theorem charge_id {a d S : ℝ} (hd' : 0 < d) (hs : 0 < S) :
    a/d * (a/d) * (d/S * S) = a^2/d := by
  field_simp

theorem diag_id {a d S U V : ℝ} (hd' : 0 < d) (hs : 0 < S) :
    d/S * V + a/d * (d/S * U) + a/d * (d/S * U) = -(-(2*a*U+d*V)/S) := by
  field_simp
  ring

theorem far {u v : Space n} (hu : u ≠ 0) (hv : v ≠ 0) :
    mat A hd a d u v = A.K (d/A.T.charge.val) hd u v := by
  simp only [mat,w,hu,hv,ite_false,one_mul]

def component (h : Terms.Checked n A.T)
    (hs : 0 < A.T.charge.val) (hD : 0 < d) (H : A.Ordered)
    (cut : ∀ s, 4 ≤ s → A.W s = 0) : Component n where
  K := mat A hd a d
  charge := a^2/d
  gain := income A a d
  pos := div_nonneg (sq_nonneg _) hD.le
  gram := (A.gram_K (d/A.T.charge.val) hd (div_nonneg hD.le hs.le)).weights
    (fun x => x) (w a d)
  triangle := by
    intro u v hu hv huv
    have pu : u ≠ 0 := norm_pos_iff.mp (by linarith)
    have pv : v ≠ 0 := norm_pos_iff.mp (by linarith)
    have pw : u-v ≠ 0 := norm_pos_iff.mp (by linarith)
    have pn : v-u ≠ 0 := by rw [← neg_sub u v]; exact neg_ne_zero.mpr pw
    rw [far A hd a d pu pv, far A hd a d pn (neg_ne_zero.mpr pu),
        far A hd a d (neg_ne_zero.mpr pv) pw]
    exact A.K_triangle _ hd h (div_nonneg hD.le hs.le) H hu hv huv
  cutoff := by
    intro x hx y
    rw [mat,A.K_cutoff _ hd h cut hx y,mul_zero]
  origin := by
    simp only [mat,w,ite_true,A.K_00 _ hd h]
    exact charge_id hD hs
  diagonal := by
    intro x hx
    have px : x ≠ 0 := norm_pos_iff.mp (by linarith)
    rw [far A hd a d px px]
    simp only [mat,w,px,ite_false,ite_true,one_mul,mul_one]
    rw [A.K_symm _ hd x 0,A.K_0x _ hd h px,A.K_xy _ hd h px px,
        show ip (direction x) (direction x) = 1 from direction_rad px,income]
    exact diag_id hD hs
end
end Shells.Reweight
#print axioms Shells.Reweight.component
