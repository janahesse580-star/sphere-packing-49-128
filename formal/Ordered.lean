import Reduction

namespace Shells.Partition
open Set
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 2200000

def term (P : Partition) (x y z : ℝ) : ℝ :=
  if x < P.L ∧ y < P.L then
    P.W (P.tag x) (P.tag y) (cosine x y z) / (P.R x * P.R y)
  else 0

def total (P : Partition) (x y z : ℝ) : ℝ :=
  P.term x y z + P.term x z y + P.term y z x

variable {P : Partition}

theorem term_exchange (P : Partition) (x y z : ℝ) : P.term x y z = P.term y x z := by
  unfold term
  rw [P.symmetric (P.tag x) (P.tag y), cos_exchange x y z, mul_comm (P.R x) (P.R y)]
  simp only [and_comm]

theorem far_term (h : P.Tests) {x y z : ℝ}
    (hx : x ∈ Ico 1 P.L) (hy : y ∈ Ico 1 P.L) (hz : z ∈ Ico 1 P.L)
    (nx : P.tag x ≠ 0) (ny : P.tag y ≠ 0) (nz : P.tag z ≠ 0)
    (tri : z ≤ x + y) : P.term x y z ≤ 0 := by
  have ix := P.in_range x hx
  have iy := P.in_range y hy
  have tri2 : z^2 ≤ (x+y)^2 := by
    simpa only [sq] using mul_self_le_mul_self (zero_le_one.trans hz.1) tri
  have t := all_long hx.1 hy.1 P.split_ge (P.in_band x hx).2 (P.in_band y hy).2 (P.long z hz nz)
    (P.bounded _ ix) (P.bounded _ iy) tri2 (h.far _ _ ix iy nx ny)
  rw [term, ite_eq_left ⟨hx.2,hy.2⟩]
  exact div_nonpos_of_nonpos_of_nonneg t
    (mul_pos (h.profile.pos _ ⟨hx.1,hx.2.le⟩) (h.profile.pos _ ⟨hy.1,hy.2.le⟩)).le

theorem mixed_term (h : P.Tests) {s r v : ℝ}
    (hs : s ∈ Ico 1 P.L) (hr : r ∈ Ico 1 P.L) (hv : v ∈ Ico 1 P.L)
    (sr : s ≤ r) (rv : r ≤ v) (s0 : P.tag s = 0) : P.total s r v ≤ 0 := by
  have band := (P.in_band s hs).2
  rw [s0] at band
  have ij := P.ordered hr hv rv
  have j := P.in_range v hv
  have i := P.in_range r hr
  have test := all_faces h ij j
  rw [total,term,term,term,ite_eq_left ⟨hs.2,hr.2⟩,ite_eq_left ⟨hs.2,hv.2⟩,ite_eq_left ⟨hr.2,hv.2⟩,s0]
  refine mixed_faces (F:=P.W 0 (P.tag r)) (G:=P.W 0 (P.tag v)) (H:=P.W (P.tag r) (P.tag v))
    h.profile P.small hs.1 sr rv hv.2.le band (P.in_band r hr) (P.in_band v hv)
    (h.near _ i).sign (fun x hx y hy z hz hit => (test x hx y hy z hz hit).1) ?_
  by_cases e : P.tag r = 0
  · left
    exact ⟨by rw [e],h.near _ j⟩
  · right
    exact fun x hx y hy z hz hit => (test x hx y hy z hz hit).2 e

theorem exterior (h : P.Tests) {s r v : ℝ}
    (hs : 1 ≤ s) (sr : s ≤ r) (rv : r ≤ v) (tri : v ≤ s+r)
    (cut : P.L ≤ v) : P.total s r v ≤ 0 := by
  have sv : ¬v < P.L := not_lt.mpr cut
  rw [total]
  simp only [term,sv,and_false,ite_false,add_zero]
  split
  · next H =>
      have a : s ∈ Ico 1 P.L := ⟨hs,H.1⟩
      have b : r ∈ Ico 1 P.L := ⟨hs.trans sr,H.2⟩
      have vs : 0 < s := zero_lt_one.trans_le hs
      have vr : 0 < r := vs.trans_le sr
      have low := lower vs vr (c:=v) (by
        simpa only [sq] using mul_self_le_mul_self (vr.le.trans rv) tri)
      have q := h.shortSign _ _ (P.in_range _ a) (P.in_range _ b) _ ⟨low,largest vs sr rv⟩
      exact div_nonpos_of_nonpos_of_nonneg q
        (mul_pos (h.profile.pos _ ⟨hs,H.1.le⟩) (h.profile.pos _ ⟨b.1,H.2.le⟩)).le
  · exact le_rfl

theorem sorted_total (h : P.Tests) {s r v : ℝ} (hs : 1 ≤ s) (sr : s ≤ r)
    (rv : r ≤ v) (tri : v ≤ s+r) : P.total s r v ≤ 0 := by
  rcases lt_or_ge v P.L with vh|cut
  · have x : s ∈ Ico 1 P.L := ⟨hs,(sr.trans rv).trans_lt vh⟩
    have y : r ∈ Ico 1 P.L := ⟨hs.trans sr,rv.trans_lt vh⟩
    have z : v ∈ Ico 1 P.L := ⟨y.1.trans rv,vh⟩
    by_cases t : P.tag s = 0
    · exact mixed_term h x y z sr rv t
    have u : P.tag r ≠ 0 := Nat.ne_of_gt ((Nat.pos_of_ne_zero t).trans_le (P.ordered x y sr))
    have w : P.tag v ≠ 0 := Nat.ne_of_gt ((Nat.pos_of_ne_zero u).trans_le (P.ordered y z rv))
    exact add_nonpos (add_nonpos (far_term h x y z t u w tri)
      (far_term h x z y t w u (by linarith only [hs,rv])))
      (far_term h y z x u w t (by linarith only [hs,sr,rv]))
  · exact exterior h hs sr rv tri cut
end
end Shells.Partition

#print axioms Shells.Partition.sorted_total
