import Scale

/-! Boundary reduction for one fixed sorted triple of shell labels. -/
set_option autoImplicit false
set_option maxHeartbeats 1500000
namespace Shells
open Set
noncomputable section

def cosine (a b c : ℝ) : ℝ := (a^2+b^2-c^2)/(2*a*b)
def cyc (R F G H : ℝ → ℝ) (s r v : ℝ) : ℝ :=
  F (cosine s r v)*R v + G (cosine s v r)*R r + H (cosine r v s)*R s

theorem cosine_scale (a b c q : ℝ) (ha : 0 < a) (hb : 0 < b) (hq : 0 < q) :
    cosine (q*a) (q*b) (q*c) = cosine a b c := by
  unfold cosine
  field_simp

theorem largest {s r v : ℝ} (hs : 0 < s) (hr : s ≤ r) (hv : r ≤ v) :
    cosine s r v ≤ 1/2 := by
  have hp := hs.trans_le hr
  rw [cosine,div_le_iff₀ (by positivity)]
  have h1 := mul_le_mul_of_nonneg_left hr hs.le
  have h2 := mul_self_le_mul_self hp.le hv
  linarith only [h1,h2]

theorem sorted {s r v : ℝ} (hs : 0 < s) (hr : s ≤ r) (hv : r ≤ v) (htri : v ≤ s+r) :
    cosine s v r ≤ cosine r v s := by
  have rp := hs.trans_le hr
  have vp := rp.trans_le hv
  unfold cosine
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have ha := mul_self_le_mul_self vp.le htri
  have z := mul_nonneg (sub_nonneg.mpr hr) (show 0 ≤ (s+r)^2-v^2 from by linarith only [ha])
  have zz := mul_nonneg z vp.le
  linarith only [zz]

theorem lower {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : c^2 ≤ (a+b)^2) :
    -1 ≤ cosine a b c := by
  rw [cosine,le_div_iff₀ (by positivity)]
  linarith only [hc]

theorem left_side {a A b c : ℝ} (ha : 1 ≤ a) (hb : 0 < b) (hA : a ≤ A)
    (hc : 1 ≤ c) (hsmall : b^2 ≤ 2) :
    cosine a b c ≤ cosine A b c := by
  have hp := zero_lt_one.trans_le ha
  have hP := hp.trans_le hA
  have h1 : 1 ≤ a*A := one_le_mul_of_one_le_of_one_le ha (ha.trans hA)
  have h2 : 1 ≤ c^2 := one_le_pow₀ hc
  have z : 0 ≤ a*A+c^2-b^2 := by linarith
  have q := mul_nonneg (mul_nonneg (sub_nonneg.mpr hA) z) hb.le
  unfold cosine
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  linarith only [q]

theorem cap {a b c A B C : ℝ} (ha : 1 ≤ a) (hb : 1 ≤ b) (hc : 1 ≤ C)
    (hA : a ≤ A) (hB : b ≤ B) (hC : C ≤ c) (sa : A^2 ≤ 2) (sb : B^2 ≤ 2) :
    cosine a b c ≤ cosine A B C := by
  have pa := zero_lt_one.trans_le ha
  have pb := zero_lt_one.trans_le hb
  have pA := pa.trans_le hA
  have bs : b^2 ≤ 2 := by
    have m := mul_self_le_mul_self pb.le hB
    linarith only [m,sb]
  apply le_trans (left_side ha pb hA (hc.trans hC) bs)
  have f := left_side hb pA hB (hc.trans hC) sa
  have e (u v w : ℝ) : cosine u v w = cosine v u w := by
    unfold cosine
    rw [add_comm (u^2),mul_right_comm (2:ℝ)]
  rw [e b A, e B A] at f
  refine f.trans ?_
  have pB := pb.trans_le hB
  unfold cosine
  apply div_le_div_of_nonneg_right _ (by positivity)
  have m := mul_self_le_mul_self (zero_le_one.trans hc) hC
  linarith only [m]

theorem first_contact {s r v B C : ℝ} (hs : 1 ≤ s) (hr : 1 ≤ r) (hv : 1 ≤ v)
    (hb : B ≤ r) (hc : C ≤ v) :
    ∃ q : ℝ, 0 < q ∧ q ≤ 1 ∧ 1 ≤ q*s ∧ B ≤ q*r ∧ C ≤ q*v ∧
      (q*s = 1 ∨ q*r = B ∨ q*v = C) := by
  let q := max (1/s) (max (B/r) (C/v))
  have sp := zero_lt_one.trans_le hs
  have rp := zero_lt_one.trans_le hr
  have vp := zero_lt_one.trans_le hv
  have h : 1/s ≤ q := le_max_left _ _
  have h1 : max (B/r) (C/v) ≤ q := le_max_right _ _
  refine ⟨q, (one_div_pos.mpr sp).trans_le h, ?_, (div_le_iff₀ sp).mp h,
    (div_le_iff₀ rp).mp ((le_max_left _ _).trans h1),
    (div_le_iff₀ vp).mp ((le_max_right _ _).trans h1), ?_⟩
  · exact max_le ((div_le_one sp).mpr hs)
      (max_le ((div_le_one rp).mpr hb) ((div_le_one vp).mpr hc))
  · rcases max_choice (1/s) (max (B/r) (C/v)) with e|e
    · left
      rw [show q = 1/s from e,div_mul_cancel₀ 1 sp.ne']
    · right
      rcases max_choice (B/r) (C/v) with f|f
      · left
        rw [show q = B/r from e.trans f,div_mul_cancel₀ _ rp.ne']
      · right
        rw [show q = C/v from e.trans f,div_mul_cancel₀ _ vp.ne']

/-- For the two identical smallest labels the last two angular polynomials coincide.
Otherwise a second face with the last summand deleted is used. -/
theorem Profile.boundary {R R' F G H : ℝ → ℝ} {L B C s r v : ℝ}
    (h : Profile R R' L) (hs : 1 ≤ s) (hr : s ≤ r) (hv : r ≤ v) (hl : v ≤ L)
    (hb : B ≤ r) (hc : C ≤ v)
    (hF : F (cosine s r v) ≤ 0)
    (onFace : ∀ x y z : ℝ, 1 ≤ x → x ≤ s → B ≤ y → y ≤ r → C ≤ z → z ≤ v →
      (x = 1 ∨ y = B ∨ z = C) →
      cyc R F G H x y z ≤ 0 ∧
      ((H (cosine y z x) < 0 → G (cosine x z y) ≤ 0) ∨
        F (cosine x y z)*R z + G (cosine x z y)*R y ≤ 0)) :
    cyc R F G H s r v ≤ 0 := by
  have p := zero_lt_one.trans_le hs
  have t := p.trans_le hr
  obtain ⟨q,pq,uq,sq,rq,vq,contact⟩ := first_contact hs (hs.trans hr) ((hs.trans hr).trans hv) hb hc
  obtain ⟨face,drop⟩ := onFace (q*s) (q*r) (q*v) sq (mul_le_of_le_one_left p.le uq)
    rq (mul_le_of_le_one_left t.le uq) vq (mul_le_of_le_one_left (t.trans_le hv).le uq) contact
  have vp := t.trans_le hv
  simp only [cyc,cosine_scale s r v q p t pq,cosine_scale s v r q p vp pq,
    cosine_scale r v s q t vp pq] at face drop
  refine h.ray hs hr hv hl pq uq sq hF face ?_
  intro neg
  exact drop.imp_left fun d => d neg

end
end Shells
