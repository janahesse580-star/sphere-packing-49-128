import N119Homogeneous
namespace Shells.Example119
open PackingBase Grid PackingM Set
noncomputable section
open Grid.Expr
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 30000


def amplifier (T : ℕ) (x y : ℝ) (a b c : Side) (u v w : ℝ) :=
  (angularDen:ℝ) * (2*(scale3 T x y a b c)^2*u*v*w)^37 *
    ((scale1 T x y a)^69 * DD u) * ((scale1 T x y b)^69 * DD v) *
    ((scale1 T x y c)^69 * DD w)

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
end Shells.Example119

#print axioms Shells.Example119.face_nonpos
