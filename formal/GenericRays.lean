import Squares
import Roster

/-! Explicit positive-frequency and negative-tail certificates for the Fourier pair
attached to a receipt. The compact support endpoint is given as a squared length. -/
namespace Shells
open PackingBase PackingM Form
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 2100000
set_option maxRecDepth 30000

def specForm (T : Receipt) :=
  let s := (Form.num 64).mul var
  (poly s (chain T.r.n (-2) T.w.weights)).frac T.w.den

def tailForm (T : Receipt) (p q : ℕ) :=
  let s := ((Form.num 64).mul var).add ((Form.num p).frac q)
  ((poly s (chain 0 2 T.w.weights)).frac T.w.den).neg

structure RayRecord where
  T : Receipt
  p : ℕ
  q : ℕ
  top : ℕ
  bot : ℕ
  info : 0 < q ∧ 0 < bot ∧ bot < top ∧ p*T.r.den*bot ≤ q*T.r.c*top
  spectrum : ∀ x, 0 ≤ x → 0 ≤ T.w.spectral T.r.n x
  beyond : ∀ x, (p:ℝ)/q ≤ x → T.w.spatial x ≤ 0

theorem ray_spectrum {T : Receipt} {s : SquareCert} {m : ℕ}
    (h : Verified m (specForm T) (s.rhs (Form.num 1)) = true) :
    ∀ x, 0 ≤ x → 0 ≤ T.w.spectral T.r.n x := by
  intro x hx
  have v := SquareCert.ray h (x/64) (by positivity)
  have arg : eval (x/64) ((Form.num 64).mul var) = x := by
    simp only [eval]
    push_cast
    ring
  simp only [specForm,eval,eval_poly] at v
  -- Normalization of the affine argument is independent of the input coefficients.
  simp only [eval] at arg
  rw [arg] at v
  exact v

theorem ray_exterior {T : Receipt} {s : SquareCert} {p q m : ℕ}
    (h : Verified m (tailForm T p q) (s.rhs (Form.num 1)) = true) :
    ∀ x, (p:ℝ)/q ≤ x → T.w.spatial x ≤ 0 := by
  intro x hx
  have v := SquareCert.ray h ((x-(p:ℝ)/q)/64) (by
    exact div_nonneg (sub_nonneg.mpr hx) (by norm_num))
  have arg : eval ((x-(p:ℝ)/q)/64) (((Form.num 64).mul var).add ((Form.num p).frac q)) = x := by
    simp only [eval]
    push_cast
    ring
  simp only [tailForm,eval,eval_poly] at v
  simp only [eval] at arg
  rw [arg] at v
  exact neg_nonneg.mp v

def RayRecord.limitSq (A : RayRecord) := (A.top:ℝ) / A.bot

theorem RayRecord.outside (A : RayRecord) (x : ℝ) (hx : A.limitSq ≤ x^2) :
    Real.exp (-(A.T.r.scale*x^2))*A.T.w.spatial (A.T.r.scale*x^2) ≤ 0 := by
  obtain ⟨a,b,_,h⟩ := A.info
  obtain ⟨_,_,_,_,_,_,d,c,_⟩ := A.T.exactData
  have ap : (0:ℝ) < A.q := by exact_mod_cast a
  have bp : (0:ℝ) < A.bot := by exact_mod_cast b
  have dp : (0:ℝ) < A.T.r.den := by exact_mod_cast d
  have cp : (0:ℝ) < A.T.r.c := by exact_mod_cast (d.trans_le c)
  have hv : (A.p:ℝ)*A.T.r.den*A.bot ≤ (A.q:ℝ)*A.T.r.c*A.top := by exact_mod_cast h
  have t : (A.p:ℝ)/A.q ≤ A.T.r.scale*A.limitSq := by
    unfold Row.scale limitSq
    field_simp
    linarith only [hv]
  exact mul_nonpos_of_nonneg_of_nonpos (Real.exp_pos _).le
    (A.beyond _ (t.trans (mul_le_mul_of_nonneg_left hx (div_pos cp dp).le)))

theorem RayRecord.bound (A : RayRecord) (C : Component A.T.r.n)
    (charge : C.charge = (A.T.p:ℝ)/A.T.q)
    (stop : ∀ x : ℝ, 1 ≤ x → A.limitSq ≤ x^2 → 0 ≤ C.gain x)
    (inside : ∀ x : ℝ, 1 ≤ x → x^2 < A.limitSq →
      Real.exp (-(A.T.r.scale*x^2))*A.T.w.spatial (A.T.r.scale*x^2) ≤ C.gain x) :
    SpherePackingConstant A.T.r.n < ENNReal.ofReal A.T.r.limit := by
  refine A.T.bound C ⟨charge,A.spectrum,?_⟩
  intro x hx
  rcases lt_or_ge (x^2) A.limitSq with he|he
  · exact inside x hx he
  · exact (A.outside x he).trans (stop x hx he)
end
end Shells

#print axioms Shells.RayRecord.bound
