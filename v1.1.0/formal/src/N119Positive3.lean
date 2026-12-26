import N119Geometry
namespace Shells.Example119
noncomputable section
open PackingBase PackingBase.Harmonic PackingM Form Set
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 30000


def Six.H (p : Six ℤ) := p.aa * p.bb - p.ab ^ 2
def Six.det (p : Six ℤ) := p.H*p.cc - p.bb*p.ac^2 + 2*p.ab*p.ac*p.bc - p.aa*p.bc^2
def Six.good (p : Six ℤ) := 0 < p.aa ∧ 0 < p.H ∧ 0 < p.det
instance (p : Six ℤ) : Decidable p.good := by unfold Six.good; infer_instance
def Six.values (p : Six ℤ) (i j : ℕ) : ℝ := p.pick i j

def scaledRank (a : ℝ) (v : ℕ → ℝ) (i j : ℕ) := a * (v i * v j)

theorem rank_pos {a : ℝ} (ha : 0 ≤ a) (v : ℕ → ℝ) : Gram (scaledRank a v) := by
  unfold scaledRank
  simpa only [mul_one] using ((Gram.one (E:=ℕ)).weights id v).scale ha

theorem gram3 (p : Six ℤ) (hp : p.good) : Gram p.values := by
  have ha : (0:ℝ) < p.aa := by exact_mod_cast hp.1
  have hh : (0:ℝ) < p.H := by exact_mod_cast hp.2.1
  have hd : (0:ℝ) < p.det := by exact_mod_cast hp.2.2
  let v := choose3 (p.aa:ℝ) p.ab p.ac
  let w := choose3 (0:ℝ) p.H (p.aa * (p.bc:ℝ) - p.ab * (p.ac:ℝ))
  let z := choose3 (0:ℝ) 0 1
  have he : p.values =
      fun i j => scaledRank (1/p.aa) v i j + scaledRank (1/(p.aa*(p.H:ℝ))) w i j +
        scaledRank (p.det/(p.H:ℝ)) z i j := by
    funext i j
    unfold Six.values scaledRank
    dsimp only [v,w,z,Six.pick,choose3]
    split_ifs <;> field_simp <;> simp only [Six.det,Six.H] <;> push_cast <;> ring
  rw [he]
  exact ((rank_pos (by positivity) v).add (rank_pos (by positivity) w)).add
    (rank_pos (by positivity) z)

def Six.matrix (p : Six ℤ) (n : ℕ) (i j : ℕ) : ℝ := (p.pick i j : ℝ) / n

theorem matrix_gram (p : Six ℤ) (h : p.good) (n : ℕ) : Gram (p.matrix n) := by
  unfold Six.matrix
  simpa only [Six.values,div_eq_mul_inv,mul_comm] using
    (gram3 p h).scale (show (0:ℝ) ≤ (n:ℝ)⁻¹ by positivity)
end
end Shells.Example119

#print axioms Shells.Example119.matrix_gram
