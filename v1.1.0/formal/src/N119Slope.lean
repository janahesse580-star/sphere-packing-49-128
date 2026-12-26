import N119SlopeData

namespace Shells.Example119
open PackingM PackingBase Form Set
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 35000000
set_option maxRecDepth 40000

def timesIndex (k : ℕ) : List ℤ → List ℤ
  | [] => []
  | a :: t => ((k:ℤ)*a) :: timesIndex (k+1) t

def derivative : List ℤ → List ℤ
  | [] => []
  | _ :: t => timesIndex 1 t

theorem timesIndex_eval (x : ℝ) (k : ℕ) (a : List ℤ) :
    horner x (timesIndex k a) = k * horner x a + x * prime x a := by
  induction a generalizing k with
  | nil => simp [timesIndex,horner,prime]
  | cons u v ih =>
    rw [timesIndex,horner,ih,horner,prime]
    push_cast
    ring

theorem derivative_eval (x : ℝ) (a : List ℤ) :
    horner x (derivative a) = prime x a := by
  cases a with
  | nil => simp [derivative,prime,horner]
  | cons a t => rw [derivative,timesIndex_eval,prime,Nat.cast_one,one_mul]

def crossD (a b : List ℤ) (v : Form) :=
  ((poly v (derivative a)).mul (poly v b)).add ((poly v a).mul (poly v (derivative b))).neg

theorem cross_eval (x : ℝ) (a b : List ℤ) (v : Form) :
    eval x (crossD a b v) =
      prime (eval x v) a * horner (eval x v) b - horner (eval x v) a * prime (eval x v) b := by
  simp only [crossD,eval,eval_poly,derivative_eval,sub_eq_add_neg]

theorem ucert : Verified (2^2048) (poly var Uvals) (var.mul (crossD Nvals Dvals var)) = true := by
  decide +kernel
theorem vcert : Verified (2^2048) (poly var Vvals) ((poly var Nvals).mul (poly var Dvals)) = true := by
  decide +kernel

theorem slopeVerified : Verified (2^24576) (crossD Uvals Vvals support.arg)
    (slopeCert.rhs SquareCert.complement) = true := by decide +kernel

def recip (r : ℝ) := NN r / DD r
def rate (r : ℝ) := (prime r Nvals * DD r - NN r * prime r Dvals) / (DD r)^2
def slope (r : ℝ) := horner r Uvals / horner r Vvals

theorem uval (r : ℝ) : horner r Uvals =
    r * (prime r Nvals * DD r - NN r * prime r Dvals) := by
  have h := identity ucert r
  simp only [eval_poly,eval,cross_eval] at h
  exact h
theorem vval (r : ℝ) : horner r Vvals = NN r * DD r := by
  have h := identity vcert r
  simp only [eval_poly,eval] at h
  exact h

theorem slopeSign (r : ℝ) (hr : r ∈ Icc 1 edge) :
    0 ≤ prime r Uvals * horner r Vvals - horner r Uvals * prime r Vvals := by
  rw [← fullL,← fullR] at hr
  obtain ⟨x,hx,e⟩ := Span.cover full hr
  have h := SquareCert.interval slopeVerified x hx.1 hx.2
  rwa [cross_eval,e] at h

theorem slope_id (r : ℝ) (hr : r ∈ Icc 1 edge) : r * rate r / recip r = slope r := by
  have n := posNN r hr
  have d := posDD r hr
  rw [rate,recip,slope,uval,vval]
  field_simp

theorem profile : Profile recip rate edge := by
  refine ⟨fun r hr => div_pos (posNN r hr) (posDD r hr),?_,?_⟩
  · intro r hr
    exact (horner_deriv Nvals r).div (horner_deriv Dvals r) (posDD r hr).ne'
  · let ds (r : ℝ) :=
      (prime r Uvals * horner r Vvals - horner r Uvals * prime r Vvals)/(horner r Vvals)^2
    have hd (r : ℝ) (hr : r ∈ Icc 1 edge) : HasDerivAt slope (ds r) r := by
      have h : 0 < horner r Vvals := by rw [vval]; exact mul_pos (posNN r hr) (posDD r hr)
      exact (horner_deriv Uvals r).div (horner_deriv Vvals r) h.ne'
    have m : MonotoneOn slope (Icc 1 edge) := by
      apply monotoneOn_of_deriv_nonneg (convex_Icc _ _)
      · exact fun r hr => (hd r hr).continuousAt.continuousWithinAt
      · exact fun r hr => (hd r (interior_subset hr)).differentiableAt.differentiableWithinAt
      · intro r hr
        rw [(hd r (interior_subset hr)).deriv]
        exact div_nonneg (slopeSign r (interior_subset hr)) (sq_nonneg _)
    intro x hx y hy le
    exact (slope_id x hx).trans_le ((m hx hy le).trans_eq (slope_id y hy).symm)

end
end Shells.Example119
#print axioms Shells.Example119.profile
