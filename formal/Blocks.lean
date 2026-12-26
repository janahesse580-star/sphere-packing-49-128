import Triangles
import PackingBase.GramOps

/-! Finite harmonic blocks and the origin feature of the shell kernel. -/
namespace Shells
open PackingBase.Harmonic
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 1600000

theorem product_gram {E : Type} {A B : E → E → ℝ}
    (h : Gram A) (g : Gram B) : Gram (fun x y => A x y * B x y) := by
  obtain ⟨I,i,F,hF⟩ := h
  obtain ⟨J,j,G,hG⟩ := g
  refine ⟨I × J,inferInstance,fun u x => F u.1 x * G u.2 x,?_⟩
  intro x y
  dsimp only
  rw [Fintype.sum_prod_type,hF,hG,Finset.sum_mul_sum]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ =>
    mul_mul_mul_comm _ _ _ _

theorem add_gram {E : Type} {A : ℕ → E → E → ℝ} (n : ℕ)
    (h : ∀ i, i < n → Gram (A i)) :
    Gram (fun x y => ∑ i ∈ Finset.range n, A i x y) := by
  induction n with
  | zero => simpa only [Finset.range_zero, Finset.sum_empty] using (Gram.zero (E:=E))
  | succ n ih =>
    simp only [Finset.sum_range_succ]
    exact (ih (fun i hi => h i (Nat.lt_succ_of_lt hi))).add (h n (Nat.lt_succ_self n))

/-- The constant block is separated from the higher harmonics. The entry z i u v
can be extended to short vectors arbitrarily provided its Gram property holds. -/
structure Blocks (P : Partition) (E : Type) [NormedAddCommGroup E] where
  n : ℕ
  a : ℝ
  d : ℝ
  B : ℝ
  a_pos : 0 < a
  d_pos : 0 < d
  B_pos : 0 < B
  normalization : B = P.W 0 0 1
  m : ℕ → ℕ → ℝ
  m00 : m 0 0 = 1
  mGram : Gram m
  M : ℕ → ℕ → ℕ → ℝ
  MG : ∀ i, i < n → Gram (M i)
  z : ℕ → E → E → ℝ
  zG : ∀ i, i < n → Gram (z i)
  g : ℕ → ℝ → ℝ
  angular : ∀ i, i < n → ∀ x y, 1 ≤ ‖x‖ → 1 ≤ ‖y‖ →
    z i x y = g i (cosine ‖x‖ ‖y‖ ‖x-y‖)
  synthesis : ∀ i j t, P.W i j t = m i j + ∑ q ∈ Finset.range n, M q i j * g q t

namespace Blocks
variable {P : Partition} {E : Type} [NormedAddCommGroup E]
open scoped Classical

def label (P : Partition) (x : E) : ℕ := if x = 0 then 0 else P.tag ‖x‖

def weight (P : Partition) (x : E) : ℝ :=
  if x = 0 then 0 else if ‖x‖ < P.L then (P.R ‖x‖)⁻¹ else 0

variable (D : Blocks P E)

def base (x : E) : ℝ :=
  if x = 0 then -(D.a * D.B / D.d) else weight P x

def factor : ℝ := D.d / D.B^2

def kernel (x y : E) : ℝ :=
  D.factor *
  (D.base x * D.base y * D.m (label P x) (label P y) +
    ∑ q ∈ Finset.range D.n,
      (weight P x * weight P y * D.M q (label P x) (label P y)) * D.z q x y)

theorem pos : 0 < D.factor := div_pos D.d_pos (pow_pos D.B_pos 2)

theorem gram : Gram D.kernel := by
  let A := fun i (x y : E) =>
    weight P x * weight P y * D.M i (label P x) (label P y) * D.z i x y
  have higher : ∀ i, i < D.n → Gram (A i) := fun i hi =>
    product_gram ((D.MG i hi).weights (label P) (weight P)) (D.zG i hi)
  exact ((D.mGram.weights (label P) D.base).add (add_gram D.n higher)).scale D.pos.le

theorem symmetric (x y : E) : D.kernel x y = D.kernel y x := by
  obtain ⟨I,i,F,eq⟩ := D.gram
  rw [eq,eq]
  exact Finset.sum_congr rfl fun _ _ => mul_comm _ _

theorem origin : D.kernel 0 0 = D.a^2 / D.d := by
  have hd := D.d_pos
  have hb := D.B_pos
  simp only [kernel,base,label,weight,ite_true,zero_mul,Finset.sum_const_zero,add_zero,
    D.m00,mul_one,factor]
  field_simp

theorem nz {x : E} (hx : 1 ≤ ‖x‖) : x ≠ 0 := by
  exact norm_pos_iff.mp (zero_lt_one.trans_le hx)

theorem origin_side {x : E} (hx : 1 ≤ ‖x‖) :
    D.kernel 0 x = -(D.a / D.B) * weight P x * D.m 0 (P.tag ‖x‖) := by
  have hd := D.d_pos
  have hb := D.B_pos
  simp only [kernel,base,label,show weight P (0:E) = 0 by simp [weight],
    nz hx,ite_true,ite_false,zero_mul,Finset.sum_const_zero,add_zero,factor]
  field_simp

end Blocks
end
end Shells

#print axioms Shells.Blocks.gram
#print axioms Shells.Blocks.origin
