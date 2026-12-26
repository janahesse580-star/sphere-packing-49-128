import Boundary
/-! The complete finite face rule for a sorted mixed triple, with regularity hypotheses
required only of the common length function. -/
namespace Shells
set_option autoImplicit false
set_option maxHeartbeats 1200000
open Set
noncomputable section
variable {R R' F G H : ℝ → ℝ} {L : ℝ}

def angularCeiling (L : ℝ) := cosine L L 1

structure Cross (F : ℝ → ℝ) (L : ℝ) : Prop where
  sign : ∀ a ∈ Icc (-1) (1/2), F a ≤ 0
  increase : MonotoneOn F (Icc (1/2) (angularCeiling L))

theorem Cross.backwards (h : Cross F L) {u w : ℝ}
    (hu : -1 ≤ u) (huw : u ≤ w) (hw : w ≤ angularCeiling L)
    (hw' : F w < 0) : F u ≤ 0 := by
  rcases le_total u (1/2) with lo|hi
  · exact h.sign u ⟨hu,lo⟩
  exact (h.increase (show u ∈ Icc _ _ from ⟨hi,huw.trans hw⟩)
    (show w ∈ Icc _ _ from ⟨hi.trans huw,hw⟩) huw).trans hw'.le

theorem all_long {a b c A B C : ℝ} (ha : 1 ≤ a) (hb : 1 ≤ b) (hc : 1 ≤ C)
    (hA : a ≤ A) (hB : b ≤ B) (hC : C ≤ c) (sa : A^2 ≤ 2) (sb : B^2 ≤ 2)
    (tri : c^2 ≤ (a+b)^2) (hsign : ∀ u ∈ Icc (-1) (cosine A B C), F u ≤ 0) :
    F (cosine a b c) ≤ 0 :=
  hsign _ ⟨lower (zero_lt_one.trans_le ha) (zero_lt_one.trans_le hb) tri,
    cap ha hb hc hA hB hC sa sb⟩

def weighted (R F G H : ℝ → ℝ) (s r v : ℝ) : ℝ :=
  F (cosine s r v) / (R s*R r) + G (cosine s v r) / (R s*R v) +
    H (cosine r v s) / (R r*R v)

theorem mixed_faces (h : Profile R R' L) (small : L^2 ≤ 2)
    {B C S T U s r v : ℝ} (s1 : 1 ≤ s) (sr : s ≤ r) (rv : r ≤ v) (vl : v ≤ L)
    (hs : s ≤ S) (hr : r ∈ Icc B T) (hv : v ∈ Icc C U)
    (sign : ∀ t ∈ Icc (-1) (1/2), F t ≤ 0)
    (test : ∀ x ∈ Icc 1 S, ∀ y ∈ Icc B T, ∀ z ∈ Icc C U,
      (x = 1 ∨ y = B ∨ z = C) → cyc R F G H x y z ≤ 0)
    (other : (G = H ∧ Cross G L) ∨
      ∀ x ∈ Icc 1 S, ∀ y ∈ Icc B T, ∀ z ∈ Icc C U,
       (x = 1 ∨ y = B ∨ z = C) → F (cosine x y z)*R z + G (cosine x z y)*R y ≤ 0) :
    weighted R F G H s r v ≤ 0 := by
  have sp := zero_lt_one.trans_le s1
  have rp := sp.trans_le sr
  have vp := rp.trans_le rv
  have tri : v ≤ s+r := by
    have l2 : L ≤ 2 := by nlinarith only [small,sq_nonneg (L-1)]
    linarith only [l2,vl,s1,sr]
  have a := sign (cosine s r v)
    ⟨lower sp rp (by simpa only [sq] using mul_self_le_mul_self vp.le tri),largest sp sr rv⟩
  have b : H (cosine r v s) < 0 → G (cosine s v r) ≤ 0 ∨
      (∀ x ∈ Icc 1 S, ∀ y ∈ Icc B T, ∀ z ∈ Icc C U,
       (x = 1 ∨ y = B ∨ z = C) → F (cosine x y z)*R z + G (cosine x z y)*R y ≤ 0) := by
    intro neg
    rcases other with ⟨eq,inc⟩ | d
    · left
      rw [← eq] at neg
      have low := lower sp vp (c:=r) (by
        simpa only [sq] using mul_self_le_mul_self rp.le (show r ≤ s+v by linarith only [rv,sp]))
      exact inc.backwards low (sorted sp sr rv tri)
        (cap (s1.trans sr) ((s1.trans sr).trans rv) le_rfl (rv.trans vl) vl s1 small small) neg
    · exact Or.inr d
  obtain ⟨q,pq,uq,qs,qr,qv,atFace⟩ :=
    first_contact s1 (s1.trans sr) ((s1.trans sr).trans rv) hr.1 hv.1
  have xs : q*s ∈ Icc 1 S := ⟨qs,(mul_le_of_le_one_left sp.le uq).trans hs⟩
  have yr : q*r ∈ Icc B T := ⟨qr,(mul_le_of_le_one_left rp.le uq).trans hr.2⟩
  have zv : q*v ∈ Icc C U := ⟨qv,(mul_le_of_le_one_left vp.le uq).trans hv.2⟩
  have hit := test _ xs _ yr _ zv atFace
  simp only [cyc,cosine_scale s r v q sp rp pq,cosine_scale s v r q sp vp pq,
    cosine_scale r v s q rp vp pq] at hit
  have e : cyc R F G H s r v ≤ 0 := by
    refine h.ray s1 sr rv vl pq uq qs a hit ?_
    intro neg
    rcases b neg with d|d
    · exact Or.inl d
    · right
      simpa only [cosine_scale s r v q sp rp pq,cosine_scale s v r q sp vp pq] using
        d _ xs _ yr _ zv atFace
  have p := h.pos s ⟨s1,sr.trans (rv.trans vl)⟩
  have z := h.pos r ⟨s1.trans sr,rv.trans vl⟩
  have w := h.pos v ⟨(s1.trans sr).trans rv,vl⟩
  have id : weighted R F G H s r v * (R s * R r * R v) = cyc R F G H s r v := by
    unfold weighted cyc
    field_simp
  apply le_of_mul_le_mul_right _ (mul_pos (mul_pos p z) w)
  rwa [zero_mul,id]

end
end Shells

#print axioms Shells.mixed_faces
#print axioms Shells.all_long
#print axioms Shells.Profile.boundary
