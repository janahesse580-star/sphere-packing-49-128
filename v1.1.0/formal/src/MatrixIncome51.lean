import MatPoly51
import Third51
namespace Shells.Example51
open PackingBase PackingBase.Form PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 40000

open PackingM.Mixed PackingM.N51

def af := (Form.num 44774081678072357177734375).frac 137438953426000006906642432
def df := (Form.num 5471051728488321416079998016357421875).frac 16777215988769532938071384971727077376
theorem af_ev (t : ℝ) : eval t af = alpha := by norm_num [af,eval,alpha]
theorem df_ev (t : ℝ) : eval t df = delta := by norm_num [df,eval,delta]

def baseF (u : Form) :=
  (kernel.cx.form.add (u.mul kernel.cy.form)).add ((u.pow 2).mul kernel.cz.form)

theorem baseF_eq (t : ℝ) (u : Form) :
    eval t (baseF u) = kernel.origin (eval t u) := by
  simp only [baseF,eval,Value.ev,Terms.origin]

def entries (w u : Form) :=
  let q := kernel.phi.tensorF (Form.num 1) u (u.pow 2) u (u.pow 2)
  ((((Form.num 2).mul af).mul (w.mul (baseF u))).add
    (df.mul ((w.mul w).mul q))).neg

theorem entries_eq (t : ℝ) (w u : Form) :
    eval t (entries w u) =
    -(2 * alpha * (eval t w * kernel.origin (eval t u)) +
      delta * (eval t w * eval t w * kernel.phi.val 1 (eval t u) (eval t u))) := by
  simp only [entries,eval,baseF_eq,af_ev,df_ev,Six.tensor_ev,Six.tensor_val,
    Int.cast_one,Int.cast_ofNat]

theorem polynomial : Verified (2^32768)
    (entries (var.pow 6) (var.pow 4)) ((vForm var).mul kernel.charge.form) = true := by
  decide +kernel

theorem express (t : ℝ) :
    -(2 * alpha * (t^6 * kernel.origin (t^4)) +
      delta * (t^6 * t^6 * kernel.phi.val 1 (t^4) (t^4))) / kernel.charge.val =
    phiAt t := by
  apply (div_eq_iff charge_pos.ne').mpr
  have e := Form.identity polynomial t
  simpa only [entries_eq,eval,vForm_eq,Value.ev] using e

theorem income_eq (r : ℝ) (hr : r^2 ≤ 19/13) : third.gain r = mg (r^2) := by
  rw [third_gain,Reweight.income]
  have ev (k : ℕ) : profile (19/13) k (r^2) = (coord (r^2))^k := by
    rw [profile_active k hr]
    congr 1
    unfold coord
    ring
  simp only [A51,ev,mg]
  exact express _

theorem income_zero (r : ℝ) (hr : 19/13 ≤ r^2) : third.gain r = 0 := by
  rw [third_gain,Reweight.income]
  have z : A51.W (r^2) = 0 := profile_zero (p:=6) (by decide) hr
  rw [z]
  ring

end
end Shells.Example51

#print axioms Shells.Example51.income_eq
#print axioms Shells.Example51.income_zero
