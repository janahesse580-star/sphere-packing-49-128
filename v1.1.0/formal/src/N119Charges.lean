import N119Expansion
import N119Scalars
namespace Shells.Example119
noncomputable section
open PackingBase PackingBase.Harmonic PackingM Form Set
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 30000


def coefA : ℝ := (coefANum:ℝ) / coefADen
def coefD : ℝ := (coefDNum:ℝ) / coefDDen

theorem positiveA : 0 < coefA := by norm_num [coefA,coefANum,coefADen]
theorem positiveDg : 0 < coefD := by norm_num [coefD,coefDNum,coefDDen]

theorem charge : coefA^2 / coefD = (chargeNumer:ℝ) / chargeDen := by
  norm_num [coefA,coefD,coefANum,coefADen,coefDNum,coefDDen,chargeNumer,chargeDen]

def sizeForm (i : ℕ) := (Form.num (sizeAtOne i)).frac angularDen
def linCheck (i : ℕ) (z : Credit) :=
  Verified (2^4096)
    (((Form.num 2).mul ((Form.num coefANum).frac coefADen)).mul
      ((Form.num ((block 0).pick 0 i)).frac matrixDen))
    (((Form.num z.c).frac z.d).mul (sizeForm 0))
def diagCheck (i : ℕ) (z : Credit) :=
  Verified (2^4096)
    (((Form.num coefDNum).frac coefDDen).mul (sizeForm i))
    (((Form.num z.e).frac z.d).mul ((sizeForm 0).pow 2))

theorem credit_eq (i : ℕ) (z : Credit)
    (hl : linCheck i z = true) (hd : diagCheck i z = true) (r : ℝ) :
    2*(coefA/angle 0 0 1)*(recip r)⁻¹*scalarBlock 0 0 i -
      coefD/(angle 0 0 1)^2*((recip r)⁻¹*(recip r)⁻¹*angle i i 1) = z.gain r := by
  unfold linCheck at hl
  unfold diagCheck at hd
  have x := identity hl 0
  have y := identity hd 0
  simp only [sizeForm,eval,Int.cast_natCast,Int.cast_ofNat] at x y
  apply pay_correct
  · rw [← mul_div_assoc, div_mul_eq_mul_div, div_eq_iff value_pos.ne',size_eq]
    exact x
  · rw [div_mul_eq_mul_div,div_eq_iff (pow_ne_zero 2 value_pos.ne'),size_eq,size_eq]
    exact y

theorem coefficients (i : ℕ) (r : ℝ) :
    2*(coefA/angle 0 0 1)*(recip r)⁻¹*scalarBlock 0 0 i -
      coefD/(angle 0 0 1)^2*((recip r)⁻¹*(recip r)⁻¹*angle i i 1) = (prize i).gain r := by
  rcases i with _|(_|i)
  · exact credit_eq 0 amount0 (by decide +kernel) (by decide +kernel) r
  · exact credit_eq 1 amount1 (by decide +kernel) (by decide +kernel) r
  · exact credit_eq 2 amount2 (by decide +kernel) (by decide +kernel) r
end
end Shells.Example119

#print axioms Shells.Example119.coefficients
#print axioms Shells.Example119.charge
