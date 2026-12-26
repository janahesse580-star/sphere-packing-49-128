import N119Endpoint
namespace Shells.Example119
open PackingBase Grid PackingM Set
noncomputable section
open Grid.Expr
set_option autoImplicit false
set_option maxHeartbeats 3500000
set_option maxRecDepth 30000


def Box (i j pos : ℕ) (d : Bool) (f l r p q : ℝ) : Prop :=
  ∀ u ∈ Icc l r, ∀ v ∈ Icc p q, placed i j pos d f u v ≤ 0

theorem stretch {T l r : ℕ} {u : ℝ} (hT : 0 < T) (h : u ∈ Ico ((l:ℝ)/T) ((r:ℝ)/T)) :
    ∃ x : ℝ, 0 ≤ x ∧ (l:ℝ) + r*x = u * (T*(1+x)) := by
  have p : (0:ℝ) < T := by exact_mod_cast hT
  have a := (div_le_iff₀ p).mp h.1
  have b := (lt_div_iff₀ p).mp h.2
  have t := sub_pos.mpr b
  refine ⟨(u*T-l)/(r-u*T),div_nonneg (sub_nonneg.mpr a) t.le,?_⟩
  field_simp
  ring

namespace Panel

def fraction (b : Panel) (x : ℕ) := (x:ℝ)/b.T

def ok (b : Panel) :=
  0 < b.T ∧ b.T ≤ b.fixed ∧ b.fixed*radiusDen ≤ radiusNum*b.T ∧
  b.T ≤ b.l ∧ b.l < b.r ∧ b.r*radiusDen ≤ radiusNum*b.T ∧
  b.T ≤ b.p ∧ b.p < b.q ∧ b.q*radiusDen ≤ radiusNum*b.T

instance (b : Panel) : Decidable b.ok := by unfold ok; infer_instance

variable {b : Panel} {i j pos s : ℕ} {d : Bool}

theorem bounds {l r : ℕ} (h : b.ok) (a : b.T ≤ l) (w : l < r)
    (c : r*radiusDen ≤ radiusNum*b.T) :
    b.fraction l < b.fraction r ∧ Icc (b.fraction l) (b.fraction r) ⊆ Icc 1 edge := by
  have t : (0:ℝ) < b.T := by exact_mod_cast h.1
  have m : (0:ℝ) < radiusDen := by norm_num [radiusDen]
  unfold fraction
  refine ⟨(div_lt_div_iff_of_pos_right t).mpr (by exact_mod_cast w), Icc_subset_Icc ?_ ?_⟩
  · rw [le_div_iff₀ t,one_mul]; exact_mod_cast a
  · rw [edge,div_le_div_iff₀ t m]; exact_mod_cast c

theorem fixed_range (h : b.ok) : b.fraction b.fixed ∈ Icc 1 edge := by
  have t : (0:ℝ) < b.T := by exact_mod_cast h.1
  have m : (0:ℝ) < radiusDen := by norm_num [radiusDen]
  constructor
  · rw [fraction,le_div_iff₀ t,one_mul]; exact_mod_cast h.2.1
  · rw [fraction,edge,div_le_div_iff₀ t m]; exact_mod_cast h.2.2.1

theorem raw (h : b.ok) (ck : b.cert i j pos d s = true) (u v : ℝ)
    (hu : u ∈ Ico (b.fraction b.l) (b.fraction b.r))
    (hv : v ∈ Ico (b.fraction b.p) (b.fraction b.q))
    (su : u ∈ Icc 1 edge) (sv : v ∈ Icc 1 edge) :
    placed i j pos d (b.fraction b.fixed) u v ≤ 0 := by
  obtain ⟨x,hx,ex⟩ := stretch h.1 hu
  obtain ⟨y,hy,ey⟩ := stretch h.1 hv
  have t : (0:ℝ) < b.T := by exact_mod_cast h.1
  have a : tracks b.T x y b.A (b.fraction b.fixed) := by
    simp only [tracks,A,Side.fixed,val,Int.cast_one,Int.cast_natCast,scale1,fraction,mul_one]
    exact ⟨zero_lt_one, (div_mul_cancel₀ _ t.ne').symm⟩
  have e : tracks b.T x y b.B u := by
    simp only [tracks,B,Side.moving,val,Int.cast_one,Int.cast_natCast,scale1]
    exact ⟨by positivity,ex⟩
  have f : tracks b.T x y b.C v := by
    simp only [tracks,C,Side.moving,val,Int.cast_one,Int.cast_natCast,scale1]
    exact ⟨by positivity,ey⟩
  have z := Expr.nonneg (e:=b.expr i j pos d) (s:=s) (k:=143) (n:=15) ck hx hy
  unfold expr at z
  unfold placed
  split_ifs at z ⊢
  · exact face_nonpos i j d h.1 a e f (fixed_range h) su sv z
  · exact face_nonpos i j d h.1 e a f su (fixed_range h) sv z
  · exact face_nonpos i j d h.1 e f a su sv (fixed_range h) z

theorem result (h : b.ok) (ck : b.cert i j pos d s = true) :
    Box i j pos d (b.fraction b.fixed) (b.fraction b.l) (b.fraction b.r)
      (b.fraction b.p) (b.fraction b.q) := by
  have sf := fixed_range h
  have hb := h
  obtain ⟨_,_,_,a,w,c,a',w',c'⟩ := h
  obtain ⟨lr,uok⟩ := bounds hb a w c
  obtain ⟨pq,vok⟩ := bounds hb a' w' c'
  intro u hu v hv
  refine close_upper lr (f:=fun x => placed i j pos d (b.fraction b.fixed) x v) ?_ ?_ u hu
  · intro x hx
    exact cont_placed i j pos d continuousAt_const continuousAt_id continuousAt_const sf (uok hx) (vok hv)
  · intro x hx
    refine close_upper pq (f:=fun y => placed i j pos d (b.fraction b.fixed) x y) ?_ ?_ v hv
    · intro y hy
      exact cont_placed i j pos d continuousAt_const continuousAt_const continuousAt_id sf
        (uok (Ico_subset_Icc_self hx)) (vok hy)
    · intro y hy
      exact raw hb ck x y hx hy (uok (Ico_subset_Icc_self hx)) (vok (Ico_subset_Icc_self hy))

end Panel
end
end Shells.Example119

#print axioms Shells.Example119.Panel.result
