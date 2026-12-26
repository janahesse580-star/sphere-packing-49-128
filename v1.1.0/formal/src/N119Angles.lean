import N119AngleData
namespace Shells.Example119
open PackingBase Form PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 20000

def angle (i j : ℕ) (x : ℝ) := horner x (angularCoeffs.pick i j) / angularDen
theorem swap (i j : ℕ) : angle i j = angle j i := by
  unfold angle
  rw [angularCoeffs.symm i j]

theorem sign_from (i j : ℕ) {d w : ℕ} {c : SquareCert} {m : ℕ}
    (h : Verified m (poly (shiftNeg d w) (angularCoeffs.pick i j)).neg
      (c.rhs SquareCert.complement) = true)
    (hd : 0 < d) (hw : 0 < w) (x : ℝ) (hx : -1 ≤ x) (hu : (x+1)*d ≤ w) :
    angle i j x ≤ 0 := by
  have hp : (0:ℝ) < d := by exact_mod_cast hd
  have hq : (0:ℝ) < w := by exact_mod_cast hw
  let u := (x+1)*d/w
  have lo : 0 ≤ u := div_nonneg (mul_nonneg (by linarith only [hx]) hp.le) hq.le
  have hi : u ≤ 1 := (div_le_one hq).mpr hu
  have r := SquareCert.interval h u lo hi
  have e : eval u (shiftNeg d w) = x := by
    simp only [shiftNeg,eval,Int.cast_neg,Int.cast_natCast,u]
    field_simp
    ring
  rw [eval,eval_poly,e] at r
  exact div_nonpos_of_nonpos_of_nonneg (neg_nonneg.mp r) (Nat.cast_nonneg _)

theorem near_negative (j : ℕ) (x : ℝ) (hx : x ∈ Icc (-1) (1/2)) : angle 0 j x ≤ 0 := by
  have s : (x+1)*(↑(2:ℕ):ℝ) ≤ (↑(3:ℕ):ℝ) := by push_cast; linarith only [hx.2]
  rcases j with _|(_|j)
  · exact sign_from 0 0 down00OK (by decide) (by decide) x hx.1 s
  · exact sign_from 0 1 down01OK (by decide) (by decide) x hx.1 s
  · exact sign_from 0 2 down02OK (by decide) (by decide) x hx.1 s

theorem far_negative (i j : ℕ) (hi : i ≠ 0) (hj : j ≠ 0)
    (x : ℝ) (hx : x ∈ Icc (-1) (11/20)) : angle i j x ≤ 0 := by
  have s : (x+1)*(↑(20:ℕ):ℝ) ≤ (↑(31:ℕ):ℝ) := by push_cast; linarith only [hx.2]
  have a := sign_from 1 1 down11OK (by decide) (by decide) x hx.1 s
  have b := sign_from 1 2 down12OK (by decide) (by decide) x hx.1 s
  have c := sign_from 2 2 down22OK (by decide) (by decide) x hx.1 s
  have d : angle 2 1 x ≤ 0 := by rw [swap]; exact b
  rcases i with _|(_|i)
  · contradiction
  · rcases j with _|(_|j)
    · contradiction
    · exact a
    · exact b
  · rcases j with _|(_|j)
    · contradiction
    · exact d
    · exact c

theorem short_sign (i j : ℕ) (x : ℝ) (hx : x ∈ Icc (-1) (1/2)) : angle i j x ≤ 0 := by
  by_cases a : i = 0
  · subst i; exact near_negative j x hx
  by_cases b : j = 0
  · subst j; rw [swap]; exact near_negative i x hx
  exact far_negative i j a b x ⟨hx.1,hx.2.trans (by norm_num)⟩

theorem grow_from (j : ℕ) {m : ℕ} {c : SquareCert}
    (h : Verified m (poly shiftPos (derivative (angularCoeffs.pick 0 j)))
      (c.rhs SquareCert.complement) = true) :
    MonotoneOn (angle 0 j) (Icc (1/2) 1) := by
  let zs := angularCoeffs.pick 0 j
  have ha : MonotoneOn (fun x => horner x zs) (Icc (1/2) 1) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc _ _)
    · exact fun r _ => (horner_deriv zs r).continuousAt.continuousWithinAt
    · exact fun r _ => (horner_deriv zs r).differentiableAt.differentiableWithinAt
    · intro x hxi
      have hx : x ∈ Icc (1/2) 1 := interior_subset hxi
      have v := SquareCert.interval h (2*x-1) (by linarith only [hx.1]) (by linarith only [hx.2])
      have e : eval (2*x-1) shiftPos = x := by
        simp only [shiftPos,eval]
        push_cast
        ring
      rw [eval_poly,e,derivative_eval] at v
      rw [(horner_deriv zs x).deriv]
      exact v
  intro x hx y hy hxy
  exact div_le_div_of_nonneg_right (ha hx hy hxy) (Nat.cast_nonneg _)

theorem cross119 (j : ℕ) : Cross (angle 0 j) edge := by
  refine ⟨near_negative j,?_⟩
  have e : angularCeiling edge ≤ 1 := by
    norm_num [angularCeiling,cosine,edge,radiusNum,radiusDen]
  have h : MonotoneOn (angle 0 j) (Icc (1/2) 1) := by
    rcases j with _|(_|k)
    · exact grow_from 0 grow0OK
    · exact grow_from 1 grow1OK
    · exact grow_from 2 grow2OK
  exact h.mono fun _ ht => ⟨ht.1,ht.2.trans e⟩
end
end Shells.Example119
#print axioms Shells.Example119.short_sign
#print axioms Shells.Example119.far_negative
#print axioms Shells.Example119.cross119
