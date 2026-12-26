import MatPoly51
import Group51AContact
import Group51BContact

/-! Scalar interface for two nested partitions plus the matrix component.
The final interval uses squared lengths. -/
namespace Shells.Example51
open PackingBase PackingBase.Form PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 7500000
set_option maxRecDepth 60000

def denominator (r : Form) := (poly r Example51A.Nvals).pow 2
def combined (a : Example51A.Credit) (b : Example51B.Credit) (r : Form) :=
  ((Example51A.gainForm a r).add (Example51B.gainForm b r)).add
    ((mForm (r.pow 2)).mul (denominator r))

def earg (v : Form) : Form :=
  ((Form.num Example51A.entry.c).frac Example51A.entry.den).mul v

def test (y g d : Form) : Form :=
  let u := earg y
  let p := (poly u (chain 0 2 Example51A.data.weights)).frac Example51A.data.den
  ((Input.expAux u 0 73).mul g).add (p.mul d).neg

def Good (y g d : Form) :=
  ∀ x ∈ Icc (0:ℝ) 1, 0 ≤ eval x g ∧ 0 ≤ eval x (test y g d)

theorem issue {y g d : Form} {p q : ℕ} {h k : SquareCert}
    (h₁ : Verified p g (h.rhs SquareCert.complement) = true)
    (h₂ : Verified q (test y g d) (k.rhs SquareCert.complement) = true) :
    Good y g d :=
  fun x hx => ⟨SquareCert.interval h₁ x hx.1 hx.2,SquareCert.interval h₂ x hx.1 hx.2⟩

theorem liftTest {y g d : Form} (good : Good y g d) {x r : ℝ} (hx : x ∈ Icc (0:ℝ) 1)
    (hy : eval x y = r^2) (hd : 0 < eval x d) :
    Example51A.Contact r ≤ eval x g / eval x d := by
  have he : eval x (earg y) = Example51A.entry.scale * r^2 := by
    simp only [earg,Row.scale,eval,Int.cast_natCast,hy]
  have hn : 0 ≤ eval x (earg y) := by
    rw [he]
    exact mul_nonneg (div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)) (sq_nonneg _)
  have ex := (Input.expAux_bounds hn 73).2
  rw [he] at ex
  obtain ⟨h₁,h₂⟩ := good x hx
  change 0 ≤ eval x (((Input.expAux (earg y) 0 73).mul g).add
    ((((poly (earg y) (chain 0 2 Example51A.data.weights)).frac Example51A.data.den).mul d).neg)) at h₂
  simp only [eval,eval_poly,he] at h₂
  have ht : Example51A.data.spatial (Example51A.entry.scale*r^2) * eval x d ≤
      Real.exp (Example51A.entry.scale*r^2) * eval x g := by
    refine le_trans ?_ (mul_le_mul_of_nonneg_right ex h₁)
    exact sub_nonneg.mp h₂
  rw [Example51A.Contact,Real.exp_neg,inv_mul_eq_div]
  apply (div_le_div_iff₀ (Real.exp_pos _) hd).mpr
  rwa [mul_comm (eval x g)]

theorem combined_eq (x : ℝ) (a : Example51A.Credit) (b : Example51B.Credit) (t : Form) :
    eval x (combined a b t) =
    a.pay (eval x t) + b.pay (eval x t) + mg (eval x t ^ 2) * Example51A.NN (eval x t)^2 := by
  simp only [combined,denominator,eval,Example51A.gain_eval,Example51B.gain_eval,
    mForm_eq,eval_poly,Example51A.NN]

theorem joint {s : Example51A.Span} (sv : s.valid) (a : Example51A.Credit)
    (b : Example51B.Credit)
    (ok : Good (s.arg.pow 2) (combined a b s.arg) (denominator s.arg))
    {r : ℝ} (hr : r ∈ Icc s.lo s.hi) (hn : 0 < Example51A.NN r) :
    Example51A.Contact r ≤ a.gain r + b.gain r + mg (r^2) := by
  obtain ⟨x,hx,e⟩ := Example51A.Span.cover sv hr
  have he : eval x (s.arg.pow 2) = r^2 := by rw [eval,e]
  have hd : eval x (denominator s.arg) = Example51A.NN r^2 := by
    simp only [denominator,eval,eval_poly,e,Example51A.NN]
  have z := liftTest ok hx he (by rw [hd]; exact sq_pos_of_pos hn)
  rw [combined_eq,e,hd] at z
  have same : Example51B.NN r = Example51A.NN r := by rfl
  rw [Example51A.Credit.gain,Example51B.Credit.gain,same]
  refine z.trans_eq ?_
  rw [add_div,add_div,mul_div_cancel_right₀ _ (sq_pos_of_pos hn).ne']

theorem last {s : Example51A.Span} (sv : s.valid)
    (ok : Good s.arg (mForm s.arg) (Form.num 1)) {r : ℝ} (hr : r^2 ∈ Icc s.lo s.hi) :
    Example51A.Contact r ≤ mg (r^2) := by
  obtain ⟨x,hx,e⟩ := Example51A.Span.cover sv hr
  have h : eval x (Form.num 1) = 1 := by simp [eval]
  have z := liftTest ok hx e (by rw [h]; norm_num)
  rwa [mForm_eq,e,h,div_one] at z
end
end Shells.Example51
#print axioms Shells.Example51.joint
#print axioms Shells.Example51.last
