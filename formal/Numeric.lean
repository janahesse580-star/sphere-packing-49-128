import Assembly

namespace Shells
noncomputable section
open PackingM MeasureTheory Metric Filter
open scoped ENNReal
set_option autoImplicit false
set_option maxHeartbeats 1600000
set_option maxRecDepth 20000

theorem horner_origin (z : List ℤ) : horner 0 z = ((z.headD 0 : ℤ) : ℝ) := by
  cases z <;> simp [horner,List.headD]

def Checks (r : Row) (w : Expansion) (p q : ℕ) (u v : ℤ) : Prop :=
    (chain 0 2 w.weights).headD 0 = u ∧
    (chain r.n (-2) w.weights).headD 0 = v ∧
    0 < u ∧ 0 < v ∧ 0 < q ∧ 0 < r.q ∧
    0 < r.den ∧ r.den ≤ r.c ∧
    (u * q + p * w.den) * r.q = (r.p:ℤ) * v * q
instance (r : Row) (w : Expansion) (p q : ℕ) (u v : ℤ) :
    Decidable (Checks r w p q u v) := by unfold Checks; infer_instance

/-- Just the two analytic sign tests plus a specific origin charge. -/
structure Remaining (r : Row) (w : Expansion) (p q : ℕ) (C : Component r.n) : Prop where
  charge : C.charge = (p:ℝ)/q
  fourier : ∀ x, 0 ≤ x → 0 ≤ w.spectral r.n x
  pair : ∀ x : ℝ, 1 ≤ x →
    Real.exp (-(r.scale*x^2)) * w.spatial (r.scale*x^2) ≤ C.gain x

theorem discharge {r : Row} {w : Expansion} {p q : ℕ} {u v : ℤ}
    {C : Component r.n} (mem : r ∈ inputs) (checked : Checks r w p q u v)
    (h : Remaining r w p q C) : ScalarTests r w C := by
  obtain ⟨fa,fb,hf,hg,hq,hr,hd,hc,amount⟩ := checked
  have npos := (validated r mem).1
  have F : w.spatial 0 = (u:ℝ)/w.den := by
    rw [Expansion.spatial,horner_origin,fa]
  have G : w.spectral r.n 0 = (v:ℝ)/w.den := by
    rw [Expansion.spectral,horner_origin,fb]
  have dp : (0:ℝ) < r.den := by exact_mod_cast hd
  have hp : (0:ℝ) < q := by exact_mod_cast hq
  have rp : (0:ℝ) < r.q := by exact_mod_cast hr
  have up : (0:ℝ) < u := by exact_mod_cast hf
  have vp : (0:ℝ) < v := by exact_mod_cast hg
  have dw : (0:ℝ) < w.den := by exact_mod_cast w.den_pos
  refine ⟨npos,?_,?_,?_,h.fourier,h.pair,?_⟩
  · apply (one_le_div dp).mpr
    exact_mod_cast hc
  · rw [F]
    exact div_pos up dw
  · rw [G]
    exact div_pos vp dw
  · have mul : ((u:ℝ) * q + (p:ℝ) * w.den) * r.q = (r.p:ℝ) * v * q := by
      exact_mod_cast amount
    rw [F,G,h.charge]
    field_simp
    linarith only [mul]

theorem from_checks {r : Row} {w : Expansion} {p q : ℕ} {u v : ℤ}
    {C : Component r.n} (mem : r ∈ inputs) (checked : Checks r w p q u v)
    (h : Remaining r w p q C) (A : Set (Space r.n)) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : Space r.n) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : Space r.n) L)) atTop < ENNReal.ofReal r.limit :=
  (discharge mem checked h).packing mem A radius hr sep
end
end Shells
#print axioms Shells.discharge
#print axioms Shells.from_checks
