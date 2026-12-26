import N119FaceCode
namespace Shells.Example119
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

theorem powerN : Nvals.length-1 = 32 := by decide +kernel
theorem powerD : Dvals.length-1 = 65 := by decide +kernel
theorem powerW (i j : ℕ) : (angularCoeffs.pick i j).length-1 = 37 := by
  have h : ∀ i ∈ List.range 3, ∀ j ∈ List.range 3, (angularCoeffs.pick i j).length-1 = 37 := by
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
    val x y (a.top T) = (scale1 T x y a)^69 * u^37 * NN u := by
  rw [Side.top,val,val,homog_val h.div,powerN,val_div,h.2,NN]
  ring

theorem bot_val (h : tracks T x y a u) :
    val x y (a.bot T) = (scale1 T x y a)^69 * DD u := by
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
      (2*t^2*u*v)^37 * angularDen * angle i j (cosine u v w) := by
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
end Shells.Example119

#print axioms Shells.Example119.polar_val
