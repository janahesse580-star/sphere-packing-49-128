import N119PairData

namespace Shells.Example119
open PackingBase Form PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 2800000
set_option maxRecDepth 30000

def Span.arg (s : Span) : Form := ((Form.num s.l).add ((Form.num s.w).mul var)).frac s.d
def Span.lo (s : Span) : ℝ := (s.l : ℝ)/s.d
def Span.hi (s : Span) : ℝ := ((s.l : ℝ)+s.w)/s.d
def Span.valid (s : Span) : Prop := 0 < s.w ∧ 0 < s.d
instance (s : Span) : Decidable s.valid := by unfold Span.valid; infer_instance

theorem Span.cover {s : Span} (h : s.valid) {r : ℝ} (hr : r ∈ Icc s.lo s.hi) :
    ∃ x ∈ Icc (0:ℝ) 1, eval x s.arg = r := by
  have dp : (0:ℝ) < s.d := by exact_mod_cast h.2
  have wp : (0:ℝ) < s.w := by exact_mod_cast h.1
  have left := (div_le_iff₀ dp).mp hr.1
  have right := (le_div_iff₀ dp).mp hr.2
  refine ⟨(r*s.d-s.l) / s.w,⟨div_nonneg (sub_nonneg.mpr left) wp.le,
    (div_le_one wp).mpr (by linarith only [right])⟩,?_⟩
  simp only [arg,eval,Int.cast_natCast]
  field_simp
  ring

def NN (r : ℝ) : ℝ := horner r Nvals
def DD (r : ℝ) : ℝ := horner r Dvals
def Credit.pay (z : Credit) (r : ℝ) :=
  ((z.c:ℝ) * NN r - z.e * DD r) * DD r / z.d
def Credit.gain (z : Credit) (r : ℝ) := z.pay r / (NN r)^2
def gainForm (z : Credit) (v : Form) : Form :=
  let n := poly v Nvals
  let d := poly v Dvals
  ((((Form.num z.c).mul n).add ((Form.num z.e).mul d).neg).mul d).frac z.d
def expoArg (v : Form) := ((Form.num entry.c).frac entry.den).mul (v.pow 2)
def calcForm (z : Credit) (v : Form) : Form :=
  let u := expoArg v
  let m := (poly u (chain 0 2 data.weights)).frac data.den
  ((Input.expAux u 0 101).mul (gainForm z v)).add (m.mul ((poly v Nvals).pow 2)).neg

theorem gain_eval (x : ℝ) (z : Credit) (v : Form) :
    eval x (gainForm z v) = z.pay (eval x v) := by
  simp only [gainForm,Credit.pay,NN,DD,eval,eval_poly,Int.cast_natCast,sub_eq_add_neg]

theorem expo_eval (x : ℝ) (v : Form) :
    eval x (expoArg v) = entry.scale * eval x v ^ 2 := by
  simp only [expoArg,Row.scale,eval,Int.cast_natCast]

def Contact (r : ℝ) := Real.exp (-(entry.scale*r^2)) * data.spatial (entry.scale*r^2)

def Segment (s : Span) (z : Credit) :=
  ∀ x ∈ Icc (0:ℝ) 1, 0 ≤ eval x (gainForm z s.arg) ∧ 0 ≤ eval x (calcForm z s.arg)

theorem certified {s : Span} {z : Credit} {u v : SquareCert} {p q : ℕ}
    (g : Verified p (gainForm z s.arg) (u.rhs SquareCert.complement) = true)
    (c : Verified q (calcForm z s.arg) (v.rhs SquareCert.complement) = true) : Segment s z :=
  fun x hx => ⟨SquareCert.interval g x hx.1 hx.2,SquareCert.interval c x hx.1 hx.2⟩

theorem apply_segment {s : Span} {z : Credit} (sv : s.valid) (h : Segment s z)
    {r : ℝ} (hr : r ∈ Icc s.lo s.hi) (nr : NN r ≠ 0) : Contact r ≤ z.gain r := by
  obtain ⟨x,hx,he⟩ := Span.cover sv hr
  have arg : eval x (expoArg s.arg) = entry.scale*r^2 := by rw [expo_eval,he]
  have pos : 0 ≤ eval x (expoArg s.arg) := by
    rw [arg]
    exact mul_nonneg (div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)) (sq_nonneg _)
  have ex := (Input.expAux_bounds pos 101).2
  rw [arg] at ex
  obtain ⟨hg,hc⟩ := h x hx
  rw [gain_eval,he] at hg
  change 0 ≤ eval x (((Input.expAux (expoArg s.arg) 0 101).mul (gainForm z s.arg)).add
    ((((poly (expoArg s.arg) (chain 0 2 data.weights)).frac data.den).mul
    ((poly s.arg Nvals).pow 2)).neg)) at hc
  simp only [eval,gain_eval,eval_poly,arg,he] at hc
  have price : data.spatial (entry.scale*r^2) * NN r ^ 2 ≤ Real.exp (entry.scale*r^2) * z.pay r := by
    refine le_trans ?_ (mul_le_mul_of_nonneg_right ex hg)
    exact sub_nonneg.mp hc
  rw [Contact,Credit.gain,Real.exp_neg,inv_mul_eq_div]
  apply (div_le_div_iff₀ (Real.exp_pos _) (sq_pos_of_ne_zero nr)).mpr
  rwa [mul_comm (z.pay r)]
end
end Shells.Example119
#print axioms Shells.Example119.apply_segment
