import PackingM.Closed
import Faces

/-! Numeric normalization and transfer for a supplied PackingM certificate.
This does not assert existence of a certificate matching the two scalar identities. -/
set_option autoImplicit false
set_option maxHeartbeats 1400000
set_option maxRecDepth 8192
namespace Shells
open PackingM PackingM.Certificate
open MeasureTheory Filter Metric
open scoped ENNReal

/-- The ratio p/q includes the origin charge. a = s₀/2 = c/d.
u is in 10⁻⁴⁵ units. The other comparisons are in 10⁻⁶⁵ units. -/
structure Row where
  n : ℕ
  k : ℕ
  p : ℕ
  q : ℕ
  c : ℕ
  den : ℕ
  u : ℕ
  raw : ℕ
  midpoint : ℕ
  baseline : ℕ

namespace Row
def piNumer : ℕ := 314159265358979323846264338327950288419716939937510582

def valid (r : Row) : Prop :=
  0 < r.n ∧ 0 < r.q ∧ 0 < r.den ∧ 0 < r.u ∧
  r.raw ≤ r.u * 10^20 ∧ r.u*10^20 < r.midpoint ∧ r.midpoint < r.baseline ∧
  ((r.n = 2*r.k ∧
    r.p*r.c^r.k*10^45 < r.u*r.q*(4*r.den)^r.k*r.k.factorial) ∨
   (r.n = 2*r.k+1 ∧
    r.p^2*r.c^r.n*10^90*10^53 <
      r.u^2*r.q^2*r.den^r.n*4^r.k*r.n.doubleFactorial^2*piNumer))

instance (r : Row) : Decidable r.valid := by unfold valid; infer_instance

noncomputable def limit (r : Row) := (r.u:ℝ)/10^45

theorem transfer (r : Row) (ok : r.valid) (S : Certificate r.n)
    (ratio : S.ratio = (r.p:ℝ)/r.q) (scale : S.a = (r.c:ℝ)/r.den) :
    SpherePackingConstant r.n < ENNReal.ofReal r.limit := by
  obtain ⟨_,hq,hd,hu,_,_,_,alt⟩ := ok
  have qp : (0:ℝ) < r.q := by exact_mod_cast hq
  have dp : (0:ℝ) < r.den := by exact_mod_cast hd
  have up : (0:ℝ) < r.u := by exact_mod_cast hu
  have lu : 0 < r.limit := by unfold limit; positivity
  have fold (x y z : ℝ) : x/y/z = x/(y*z) := by
    simp only [div_eq_mul_inv,mul_inv_rev]
    ring
  rcases alt with ⟨he,hm⟩|⟨ho,hm⟩
  · apply lt_of_le_of_lt (S.even_bound he)
    apply (ENNReal.ofReal_lt_ofReal_iff lu).mpr
    have h : (r.p:ℝ)*r.c^r.k*10^45 < (r.u:ℝ)*r.q*(4*r.den:ℝ)^r.k*r.k.factorial := by
      exact_mod_cast hm
    have pos : (0:ℝ) < r.k.factorial := by positivity
    unfold evenValue limit
    rw [ratio,scale]
    rw [fold, div_pow, div_mul_div_comm, fold]
    apply (div_lt_div_iff₀ (by positivity) (by positivity)).mpr
    convert h using 1
    ring
  · apply lt_of_le_of_lt (S.odd_bound ho)
    apply (ENNReal.ofReal_lt_ofReal_iff lu).mpr
    apply S.odd_upper ho lu
    have h : (r.p:ℝ)^2*(r.c:ℝ)^r.n*10^90*10^53 <
        (r.u:ℝ)^2*(r.q:ℝ)^2*(r.den:ℝ)^r.n*4^r.k*(r.n.doubleFactorial:ℝ)^2*piNumer := by
      exact_mod_cast hm
    have pos : (0:ℝ) < r.n.doubleFactorial := by exact_mod_cast Nat.doubleFactorial_pos r.n
    have pe : piLo = (piNumer:ℝ) / 10^53 := by norm_num [piLo,piNumer]
    unfold oddScaled limit
    rw [ratio,scale,pe]
    rw [div_pow,div_pow,div_mul_div_comm,fold,div_pow,div_mul_div_comm]
    apply (div_lt_div_iff₀ (by positivity) (by positivity)).mpr
    convert h using 1 <;> ring

theorem unrestricted (r : Row) (ok : r.valid) (S : Certificate r.n)
    (ratio : S.ratio = (r.p:ℝ)/r.q) (scale : S.a = (r.c:ℝ)/r.den)
    (A : Set (EuclideanSpace ℝ (Fin r.n))) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : EuclideanSpace ℝ (Fin r.n)) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : EuclideanSpace ℝ (Fin r.n)) L)) atTop < ENNReal.ofReal r.limit := by
  let _ : NeZero r.n := ⟨S.dim_pos.ne'⟩
  exact PackingM.all_closed_packings (r.transfer ok S ratio scale) A radius hr sep

end Row
end Shells
#print axioms Shells.Row.unrestricted
