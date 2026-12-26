import N119Geometry
namespace Shells.Example119
noncomputable section
open PackingBase PackingBase.Harmonic PackingM Form Set
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 30000


def sizeAtOne (i : ℕ) := (angularCoeffs.pick i i).sum

theorem horn_at_one (zs : List ℤ) : horner 1 zs = (zs.sum:ℝ) := by
  induction zs with
  | nil => simp [horner]
  | cons x xs ih => simp only [horner,ih,one_mul,List.sum_cons,Int.cast_add]

theorem size_eq (i : ℕ) : angle i i 1 = (sizeAtOne i : ℝ) / angularDen := by
  rw [angle,horn_at_one]
  rfl

theorem size_pos : 0 < sizeAtOne 0 := by decide +kernel
theorem value_pos : 0 < angle 0 0 1 := by
  rw [size_eq]
  exact div_pos (by exact_mod_cast size_pos) (by exact_mod_cast angularDen_pos)

/-- Once the two constant coefficients agree, the radial credit agrees identically. -/
theorem pay_correct {m y a f : ℝ} {z : Credit}
    (h1 : 2 * a * m = (z.c:ℝ)/z.d) (h2 : f*y = (z.e:ℝ)/z.d) (r : ℝ) :
    2*a*(recip r)⁻¹*m - f*((recip r)⁻¹*(recip r)⁻¹*y) = z.gain r := by
  rw [show 2*a*(recip r)⁻¹*m = 2*a*m*(recip r)⁻¹ by ring,
    show f*((recip r)⁻¹*(recip r)⁻¹*y) = f*y*((recip r)⁻¹)^2 by ring, h1, h2]
  simp only [Credit.gain,Credit.pay,recip,div_eq_mul_inv,mul_inv_rev,inv_inv]
  by_cases h : NN r = 0
  · simp [h]
  field_simp
end
end Shells.Example119

#print axioms Shells.Example119.pay_correct
