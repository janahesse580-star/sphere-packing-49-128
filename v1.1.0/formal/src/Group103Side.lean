import FastGrid
import Group103Angle

-- N103FaceCode
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 3500000
set_option maxRecDepth 30000

open Grid.Expr

/-- Homogeneous polynomial evaluation. Coefficients are in ascending order. -/
def homog (a b : Expr) (cs : List ℤ) : Expr := Fast.tree a b 8 cs

/-- A side represents l/(T u), where T is shared by the entire face. -/
structure Side where
  l : Expr
  u : Expr

def Side.fixed (t : ℕ) : Side := ⟨lit t, lit 1⟩
def Side.moving (v : Expr) (l r : ℕ) : Side := ⟨(lit l).add ((lit r).mul v),(lit 1).add v⟩
def Side.divisor (T : ℕ) (a : Side) := (lit T).mul a.u
def Side.top (T : ℕ) (a : Side) := (a.l.pow 34).mul (homog a.l (a.divisor T) Nvals)
def Side.bot (T : ℕ) (a : Side) :=
  ((a.divisor T).pow 4).mul (homog a.l (a.divisor T) Dvals)

def Side.coord (a b c : Side) := (a.l.mul b.u).mul c.u

def polar (a b c : Expr) (w : List ℤ) :=
  homog (((a.pow 2).add (b.pow 2)).add (c.pow 2).neg) (((lit 2).mul a).mul b) w

def summand (T i j : ℕ) (a b c : Side) : Expr :=
  let g := polar (a.coord b c) (b.coord a c) (c.coord a b) (angularCoeffs.pick i j)
  (g.mul (c.top T)).mul ((a.bot T).mul (b.bot T))

def face (T i j : ℕ) (drop : Bool) (a b c : Side) : Expr :=
  let e := (summand T 0 i a b c).add (summand T 0 j a c b)
  (if drop then e else e.add (summand T i j b c a)).neg

/-- Rational boxes, one fixed side. -/
structure Panel where
  T : ℕ
  fixed : ℕ
  l : ℕ
  r : ℕ
  p : ℕ
  q : ℕ

namespace Panel
def A (b : Panel) := Side.fixed b.fixed
def B (b : Panel) := Side.moving left b.l b.r
def C (b : Panel) := Side.moving right b.p b.q

def expr (b : Panel) (i j pos : ℕ) (drop : Bool) :=
  if pos = 0 then face b.T i j drop b.A b.B b.C
  else if pos = 1 then face b.T i j drop b.B b.A b.C
  else face b.T i j drop b.B b.C b.A

def cert (b : Panel) (i j pos : ℕ) (drop : Bool) (s : ℕ) :=
  (b.expr i j pos drop).check s 131 15
end Panel
end Shells.Example103
#print axioms Shells.Example103.Panel.cert

-- N103Homogeneous
namespace Shells.Example103
open PackingBase Grid PackingM Set
noncomputable section
open Grid.Expr
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 30000


theorem homog_val {a b : Expr} {x y t : ℝ} (e : val x y a = t * val x y b) (cs : List ℤ) :
    val x y (homog a b cs) = (val x y b)^(cs.length-1) * horner t cs := by
  unfold homog
  rw [Fast.agreement]
  induction cs with
  | nil => simp [Fast.plain,val,horner]
  | cons z zs ih =>
    rw [Fast.plain,val,val,val,val,val,e,ih,horner]
    cases zs with
    | nil => simp [horner]
    | cons f fs =>
      simp only [List.length_cons,Nat.add_sub_cancel,pow_succ]
      ring

def scale1 (T : ℕ) (x y : ℝ) (a : Side) := (T:ℝ)*val x y a.u

def tracks (T : ℕ) (x y : ℝ) (a : Side) (t : ℝ) :=
  0 < val x y a.u ∧ val x y a.l = t * scale1 T x y a

variable {T : ℕ} {x y u v w : ℝ} {a b c : Side}

theorem val_div (T : ℕ) (x y : ℝ) (a : Side) :
    val x y (a.divisor T) = scale1 T x y a := by
  simp only [Side.divisor,val,Int.cast_natCast,scale1]

theorem tracks.div (h : tracks T x y a u) :
    val x y a.l = u * val x y (a.divisor T) := by rw [val_div,h.2]

theorem powerN : Nvals.length-1 = 29 := by decide +kernel
theorem powerD : Dvals.length-1 = 59 := by decide +kernel
theorem powerW (i j : ℕ) : (angularCoeffs.pick i j).length-1 = 34 := by
  have h : ∀ i ∈ List.range 3, ∀ j ∈ List.range 3, (angularCoeffs.pick i j).length-1 = 34 := by
    decide +kernel
  rcases i with _|(_|i) <;> rcases j with _|(_|j)
  · exact h 0 (by decide) 0 (by decide)
  · exact h 0 (by decide) 1 (by decide)
  · exact h 0 (by decide) 2 (by decide)
  · exact h 1 (by decide) 0 (by decide)
  · exact h 1 (by decide) 1 (by decide)
  · exact h 1 (by decide) 2 (by decide)
  · exact h 2 (by decide) 0 (by decide)
  · exact h 2 (by decide) 1 (by decide)
  · exact h 2 (by decide) 2 (by decide)

theorem top_val (h : tracks T x y a u) :
    val x y (a.top T) = (scale1 T x y a)^63 * u^34 * NN u := by
  rw [Side.top,val,val,homog_val h.div,powerN,val_div,h.2,NN]
  ring

theorem bot_val (h : tracks T x y a u) :
    val x y (a.bot T) = (scale1 T x y a)^63 * DD u := by
  rw [Side.bot,val,val,homog_val h.div,powerD,val_div,DD]
  ring

def scale3 (T : ℕ) (x y : ℝ) (a b c : Side) :=
  (T:ℝ) * val x y a.u * val x y b.u * val x y c.u

theorem coord_val (h : tracks T x y a u) (b c : Side) :
    val x y (a.coord b c) = scale3 T x y a b c * u := by
  rw [Side.coord,val,val,h.2,scale1,scale3]
  ring

theorem polar_val (i j : ℕ) {A B C : Expr} {t : ℝ} (ht : 0 < t) (hu : 0 < u) (hv : 0 < v)
    (ha : val x y A = t*u) (hb : val x y B = t*v) (hc : val x y C = t*w) :
    val x y (polar A B C (angularCoeffs.pick i j)) =
      (2*t^2*u*v)^34 * angularDen * angle i j (cosine u v w) := by
  have s : val x y ((((A.pow 2).add (B.pow 2)).add (C.pow 2).neg)) =
      cosine u v w * val x y (((lit 2).mul A).mul B) := by
    simp only [val,ha,hb,hc,Int.cast_ofNat,cosine]
    field_simp
    ring
  rw [polar,homog_val s,powerW]
  have d : (0:ℝ) < angularDen := by exact_mod_cast angularDen_pos
  rw [show val x y (((lit 2).mul A).mul B) = 2*t^2*u*v by
    simp only [val,ha,hb,Int.cast_ofNat]; ring,angle]
  field_simp
end
end Shells.Example103

#print axioms Shells.Example103.polar_val

-- N103FaceTransfer
namespace Shells.Example103
open PackingBase Grid PackingM Set
noncomputable section
open Grid.Expr
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 30000


def amplifier (T : ℕ) (x y : ℝ) (a b c : Side) (u v w : ℝ) :=
  (angularDen:ℝ) * (2*(scale3 T x y a b c)^2*u*v*w)^34 *
    ((scale1 T x y a)^63 * DD u) * ((scale1 T x y b)^63 * DD v) *
    ((scale1 T x y c)^63 * DD w)

def target (i j : ℕ) (drop : Bool) (u v w : ℝ) :=
  let g := angle 0 i (cosine u v w)*recip w + angle 0 j (cosine u w v)*recip v
  if drop then g else g + angle i j (cosine v w u)*recip u

variable {T : ℕ} {x y u v w : ℝ} {a b c : Side}

theorem ampl_ac (T : ℕ) (x y : ℝ) (a b c : Side) (u v w : ℝ) :
    amplifier T x y a c b u w v = amplifier T x y a b c u v w := by
  unfold amplifier scale3
  ac_rfl

theorem ampl_rot (T : ℕ) (x y : ℝ) (a b c : Side) (u v w : ℝ) :
    amplifier T x y b c a v w u = amplifier T x y a b c u v w := by
  unfold amplifier scale3
  ac_rfl

theorem ampl_pos (hT : 0 < T) (ha : tracks T x y a u) (hb : tracks T x y b v)
    (hc : tracks T x y c w) (hu : u ∈ Icc 1 edge) (hv : v ∈ Icc 1 edge) (hw : w ∈ Icc 1 edge) :
    0 < amplifier T x y a b c u v w := by
  have A := ha.1
  have B := hb.1
  have C := hc.1
  have gu := zero_lt_one.trans_le hu.1
  have gv := zero_lt_one.trans_le hv.1
  have gw := zero_lt_one.trans_le hw.1
  have du := posDD u hu
  have dv := posDD v hv
  have dw := posDD w hw
  have ad := angularDen_pos
  unfold amplifier scale3 scale1
  positivity

theorem summand_val (i j : ℕ) (hT : 0 < T) (ha : tracks T x y a u) (hb : tracks T x y b v)
    (hc : tracks T x y c w) (hu : u ∈ Icc 1 edge) (hv : v ∈ Icc 1 edge) (hw : w ∈ Icc 1 edge) :
    val x y (summand T i j a b c) =
      amplifier T x y a b c u v w * (angle i j (cosine u v w) * recip w) := by
  have ht : 0 < scale3 T x y a b c := by
    have A := ha.1
    have B := hb.1
    have C := hc.1
    unfold scale3
    positivity
  have h₁ : val x y (b.coord a c) = scale3 T x y a b c * v := by
    rw [coord_val hb]; unfold scale3; ac_rfl
  have h₂ : val x y (c.coord a b) = scale3 T x y a b c * w := by
    rw [coord_val hc]; unfold scale3; ac_rfl
  have e := polar_val i j ht (zero_lt_one.trans_le hu.1) (zero_lt_one.trans_le hv.1)
    (coord_val ha b c) h₁ h₂
  unfold summand
  rw [val,val,e,top_val hc,val,bot_val ha,bot_val hb]
  have dz := posDD w hw
  unfold amplifier recip
  field_simp

theorem face_val (i j : ℕ) (d : Bool) (hT : 0 < T) (ha : tracks T x y a u)
    (hb : tracks T x y b v) (hc : tracks T x y c w)
    (hu : u ∈ Icc 1 edge) (hv : v ∈ Icc 1 edge) (hw : w ∈ Icc 1 edge) :
    val x y (face T i j d a b c) =
      -(amplifier T x y a b c u v w * target i j d u v w) := by
  have e := summand_val 0 i hT ha hb hc hu hv hw
  have f := summand_val 0 j hT ha hc hb hu hw hv
  have g := summand_val i j hT hb hc ha hv hw hu
  rw [ampl_ac T x y a b c u v w] at f
  rw [ampl_rot T x y a b c u v w] at g
  cases d <;> simp [face,target,val,e,f,g,mul_add]

theorem face_nonpos (i j : ℕ) (d : Bool) (hT : 0 < T) (ha : tracks T x y a u)
    (hb : tracks T x y b v) (hc : tracks T x y c w)
    (hu : u ∈ Icc 1 edge) (hv : v ∈ Icc 1 edge) (hw : w ∈ Icc 1 edge)
    (hz : 0 ≤ val x y (face T i j d a b c)) : target i j d u v w ≤ 0 := by
  rw [face_val i j d hT ha hb hc hu hv hw] at hz
  exact nonpos_of_mul_nonpos_right (neg_nonneg.mp hz) (ampl_pos hT ha hb hc hu hv hw)
end
end Shells.Example103

#print axioms Shells.Example103.face_nonpos

-- N103Endpoint
namespace Shells.Example103
open PackingBase Grid PackingM Set
noncomputable section
open Grid.Expr
set_option autoImplicit false
set_option maxHeartbeats 3500000
set_option maxRecDepth 30000


theorem close_upper {l r : ℝ} (lr : l < r) {f : ℝ → ℝ}
    (cont : ∀ x ∈ Icc l r, ContinuousAt f x)
    (good : ∀ x ∈ Ico l r, f x ≤ 0) :
    ∀ x ∈ Icc l r, f x ≤ 0 := by
  intro x hx
  have e : x ∈ closure (Ico l r) := by rwa [closure_Ico lr.ne]
  have z : f x ∈ closure (Iic 0) :=
    (cont x hx).continuousWithinAt.mem_closure e (fun t ht => good t ht)
  rwa [isClosed_Iic.closure_eq,mem_Iic] at z

theorem cont_horner {f : ℝ → ℝ} {t : ℝ} (h : ContinuousAt f t) (zs : List ℤ) :
    ContinuousAt (fun r => horner (f r) zs) t := by
  induction zs with
  | nil => exact continuousAt_const
  | cons z zs ih =>
    simp only [horner]
    exact continuousAt_const.add (h.mul ih)

variable {f g h : ℝ → ℝ} {t : ℝ}

theorem cont_recip (hf : ContinuousAt f t) (ef : f t ∈ Icc 1 edge) :
    ContinuousAt (fun r => recip (f r)) t :=
  (cont_horner hf Nvals).div (cont_horner hf Dvals) (posDD _ ef).ne'

theorem cont_item (i j : ℕ) (hf : ContinuousAt f t) (hg : ContinuousAt g t) (hh : ContinuousAt h t)
    (ef : f t ∈ Icc 1 edge) (eg : g t ∈ Icc 1 edge) (eh : h t ∈ Icc 1 edge) :
    ContinuousAt (fun r => angle i j (cosine (f r) (g r) (h r))*recip (h r)) t := by
  have a := zero_lt_one.trans_le ef.1
  have b := zero_lt_one.trans_le eg.1
  have c : ContinuousAt (fun r => cosine (f r) (g r) (h r)) t := by
    unfold cosine
    exact (((hf.pow 2).add (hg.pow 2)).sub (hh.pow 2)).div
      ((continuousAt_const.mul hf).mul hg) (by dsimp; positivity)
  exact ((cont_horner c (angularCoeffs.pick i j)).div_const _).mul (cont_recip hh eh)

theorem cont_target (i j : ℕ) (d : Bool) (hf : ContinuousAt f t) (hg : ContinuousAt g t)
    (hh : ContinuousAt h t) (ef : f t ∈ Icc 1 edge) (eg : g t ∈ Icc 1 edge)
    (eh : h t ∈ Icc 1 edge) :
    ContinuousAt (fun r => target i j d (f r) (g r) (h r)) t := by
  have s := (cont_item 0 i hf hg hh ef eg eh).add (cont_item 0 j hf hh hg ef eh eg)
  cases d
  · exact s.add (cont_item i j hg hh hf eg eh ef)
  · exact s

def placed (i j pos : ℕ) (d : Bool) (f u v : ℝ) :=
  if pos = 0 then target i j d f u v
  else if pos = 1 then target i j d u f v
  else target i j d u v f

theorem cont_placed (i j pos : ℕ) (d : Bool) (hf : ContinuousAt f t) (hg : ContinuousAt g t)
    (hh : ContinuousAt h t) (ef : f t ∈ Icc 1 edge) (eg : g t ∈ Icc 1 edge)
    (eh : h t ∈ Icc 1 edge) :
    ContinuousAt (fun r => placed i j pos d (f r) (g r) (h r)) t := by
  unfold placed
  split_ifs
  · exact cont_target i j d hf hg hh ef eg eh
  · exact cont_target i j d hg hf hh eg ef eh
  · exact cont_target i j d hg hh hf eg eh ef
end
end Shells.Example103

#print axioms Shells.Example103.cont_placed

-- N103PanelRules
namespace Shells.Example103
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
  have z := Expr.nonneg (e:=b.expr i j pos d) (s:=s) (k:=131) (n:=15) ck hx hy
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
end Shells.Example103

#print axioms Shells.Example103.Panel.result

-- N103Stitch
namespace Shells.Example103
open PackingBase Grid PackingM Set
noncomputable section
open Grid.Expr
set_option autoImplicit false
set_option maxHeartbeats 3500000
set_option maxRecDepth 30000

namespace Box
variable {i j pos : ℕ} {d : Bool} {f l m r p q : ℝ}

theorem cutX (a : Box i j pos d f l m p q) (b : Box i j pos d f m r p q) :
    Box i j pos d f l r p q := by
  intro x hx y hy
  rcases le_total x m with h|h
  · exact a x ⟨hx.1,h⟩ y hy
  · exact b x ⟨h,hx.2⟩ y hy

theorem cutY (a : Box i j pos d f l r p m) (b : Box i j pos d f l r m q) :
    Box i j pos d f l r p q := by
  intro x hx y hy
  rcases le_total y m with h|h
  · exact a x hx y ⟨hy.1,h⟩
  · exact b x hx y ⟨h,hy.2⟩

theorem of_panel {b : Panel} {s : ℕ} (ck : b.cert i j pos d s = true) (h : b.ok)
    (he : b.fraction b.fixed = f ∧ b.fraction b.l = l ∧ b.fraction b.r = r ∧
      b.fraction b.p = p ∧ b.fraction b.q = q) : Box i j pos d f l r p q := by
  obtain ⟨rfl,rfl,rfl,rfl,rfl⟩ := he
  exact Panel.result h ck
end Box
end
end Shells.Example103

#print axioms Shells.Example103.Box.of_panel
