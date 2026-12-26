import RayInputs
namespace Shells.Example72
open PackingBase Form PackingM
open scoped ENNReal
set_option maxRecDepth 50000
set_option maxHeartbeats 1500000
set_option autoImplicit false

/-- Nonnegativity of the complete 72-dimensional Fourier polynomial. -/
theorem spectrum (x : ℝ) (hx : 0 ≤ x) : 0 ≤ data.spectral 72 x := by
  have h := SquareCert.ray specChecked (x/64) (by positivity)
  have arg : eval (x/64) sixtyFour = x := by
    simp only [sixtyFour,eval]
    push_cast
    ring
  rw [freqGoal,eval,PackingM.eval_poly,arg] at h
  exact h

/-- Exterior sign from a rational point slightly before the chosen cutoff. -/
theorem beyond (x : ℝ) (hx : 311/8 ≤ x) : data.spatial x ≤ 0 := by
  have h := SquareCert.ray tailChecked ((x-311/8)/64) (by
    exact div_nonneg (sub_nonneg.mpr hx) (by norm_num))
  have arg : eval ((x-311/8)/64) farArg = x := by
    simp only [farArg,sixtyFour,eval]
    push_cast
    ring
  rw [tailGoal,eval,eval,PackingM.eval_poly,arg] at h
  exact neg_nonneg.mp h

def radiusNum : ℕ := 55732497
def radiusDen : ℕ := 50000000
noncomputable def edge : ℝ := (radiusNum:ℝ)/radiusDen

theorem location : 0 < radiusDen ∧ radiusDen < radiusNum ∧ 0 < entry.den ∧ 0 < entry.c ∧
    311*entry.den*radiusDen^2 ≤ 8*entry.c*radiusNum^2 := by decide +kernel

theorem edge_gt : 1 < edge := by
  have z : (0:ℝ) < radiusDen := by exact_mod_cast location.1
  apply (one_lt_div z).mpr
  exact_mod_cast location.2.1

theorem exterior (r : ℝ) (hr : edge ≤ r) :
    Real.exp (-(entry.scale*r^2)) * data.spatial (entry.scale*r^2) ≤ 0 := by
  obtain ⟨a,_,b,c,d⟩ := location
  have d1 : (0:ℝ) < radiusDen := by exact_mod_cast a
  have d2 : (0:ℝ) < entry.den := by exact_mod_cast b
  have d3 : (0:ℝ) < entry.c := by exact_mod_cast c
  have h : (311:ℝ)*entry.den*radiusDen^2 ≤ 8*entry.c*radiusNum^2 := by exact_mod_cast d
  have low : (311:ℝ)/8 ≤ entry.scale * edge^2 := by
    unfold edge Row.scale
    field_simp
    linarith only [h]
  have up : edge^2 ≤ r^2 := by
    simpa only [sq] using mul_self_le_mul_self (zero_le_one.trans edge_gt.le) hr
  exact mul_nonpos_of_nonneg_of_nonpos (Real.exp_pos _).le
    (beyond _ (low.trans (mul_le_mul_of_nonneg_left up (div_pos d3 d2).le)))
end Shells.Example72
#print axioms Shells.Example72.spectrum
#print axioms Shells.Example72.beyond
#print axioms Shells.Example72.exterior
