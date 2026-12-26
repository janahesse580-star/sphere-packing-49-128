import PrecisePi
import Entries
namespace Shells.Values
noncomputable section
open PackingM PackingM.Certificate
open scoped Real ENNReal
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 32000


def digit (v : ℕ) := (v:ℝ) / 10^65

def score (n k : ℕ) (t a : ℝ) :=
  if n = 2*k then evenValue t a k else Real.sqrt (oddScaled t a n k / π)

def checked (n k p q c d l : ℕ) : Prop :=
  0 < q ∧ 0 < d ∧
   ((n = 2*k ∧
      l*q*(4*d)^k*k.factorial < p*c^k*10^65 ∧
      p*c^k*10^65 < (l+1)*q*(4*d)^k*k.factorial) ∨
    (n = 2*k+1 ∧
      l^2*q^2*d^n*4^k*n.doubleFactorial^2*high < p^2*c^n*10^130*10^70 ∧
      p^2*c^n*10^130*10^70 < (l+1)^2*q^2*d^n*4^k*n.doubleFactorial^2*low))

instance (n k p q c d l : ℕ) : Decidable (checked n k p q c d l) := by
  unfold checked
  infer_instance

theorem root_bounds {a u v : ℝ} (hu : 0 ≤ u) (hv : 0 < v)
    (l : u^2 * ((high:ℝ)/10^70) < a)
    (r : a < v^2 * ((low:ℝ)/10^70)) : u < Real.sqrt (a/π) ∧ Real.sqrt (a/π) < v := by
  have h1 : u^2 < a/π := (lt_div_iff₀ Real.pi_pos).mpr
    ((mul_le_mul_of_nonneg_left pi_high.le (sq_nonneg _)).trans_lt l)
  have h2 : a/π < v^2 := (div_lt_iff₀ Real.pi_pos).mpr
    (r.trans_le (mul_le_mul_of_nonneg_left pi_low.le (sq_nonneg _)))
  have z := Real.sq_sqrt (le_trans (sq_nonneg _) h1.le)
  exact ⟨by nlinarith only [h1,z,hu,Real.sqrt_nonneg (a/π)],
    by nlinarith only [h2,z,hv,Real.sqrt_nonneg (a/π)]⟩

theorem fold (x y z : ℝ) : x/y/z = x/(y*z) := by
  simp only [div_eq_mul_inv,mul_inv_rev]
  ring

theorem bracket {n k p q c d l : ℕ} (h : checked n k p q c d l) :
    digit l < score n k ((p:ℝ)/q) ((c:ℝ)/d) ∧
    score n k ((p:ℝ)/q) ((c:ℝ)/d) < digit (l+1) := by
  obtain ⟨hq,hd,alt⟩ := h
  have qp : (0:ℝ) < q := by exact_mod_cast hq
  have dp : (0:ℝ) < d := by exact_mod_cast hd
  rcases alt with ⟨he,s,t⟩ | ⟨ho,s,t⟩
  · have fs : (l:ℝ)*q*(4*d:ℝ)^k*k.factorial < (p:ℝ)*c^k*10^65 := by exact_mod_cast s
    have ft : (p:ℝ)*c^k*10^65 < ((l:ℝ)+1)*q*(4*d:ℝ)^k*k.factorial := by exact_mod_cast t
    have kp : (0:ℝ) < k.factorial := by positivity
    simp only [score,he,ite_true,evenValue,digit,Nat.cast_add,Nat.cast_one]
    rw [fold,div_pow,div_mul_div_comm,fold]
    constructor
    · apply (div_lt_div_iff₀ (by positivity) (by positivity)).mpr
      convert fs using 1
      ring
    · apply (div_lt_div_iff₀ (by positivity) (by positivity)).mpr
      convert ft using 1
      ring
  · have ne : n ≠ 2*k := by omega
    have fs : (l:ℝ)^2*(q:ℝ)^2*(d:ℝ)^n*4^k*(n.doubleFactorial:ℝ)^2*high <
        (p:ℝ)^2*(c:ℝ)^n*10^130*10^70 := by exact_mod_cast s
    have ft : (p:ℝ)^2*(c:ℝ)^n*10^130*10^70 <
        ((l:ℝ)+1)^2*(q:ℝ)^2*(d:ℝ)^n*4^k*(n.doubleFactorial:ℝ)^2*low := by exact_mod_cast t
    have kp : (0:ℝ) < n.doubleFactorial := by exact_mod_cast Nat.doubleFactorial_pos n
    simp only [score,ne,ite_false,digit,Nat.cast_add,Nat.cast_one]
    apply root_bounds (by positivity) (by positivity)
    · unfold oddScaled
      rw [div_pow,div_mul_div_comm,div_pow,div_pow,div_mul_div_comm,fold]
      apply (div_lt_div_iff₀ (by positivity) (by positivity)).mpr
      convert fs using 1 <;> ring
    · unfold oddScaled
      rw [div_pow,div_pow,div_mul_div_comm,fold,div_pow,div_mul_div_comm]
      apply (div_lt_div_iff₀ (by positivity) (by positivity)).mpr
      convert ft using 1 <;> ring

end
end Shells.Values

#print axioms Shells.Values.bracket
