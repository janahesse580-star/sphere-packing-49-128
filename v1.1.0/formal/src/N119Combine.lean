import N119MatrixData
namespace Shells.Example119
noncomputable section
open PackingBase PackingBase.Harmonic PackingM Form Set
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 30000


theorem block_good {q : ℕ} (h : q < 38) : (block q).good :=
  of_decide_eq_true (List.all_eq_true.mp positiveAll q (List.mem_range.mpr h))

def scalarBlock (q : ℕ) := (block q).matrix matrixDen

theorem scalar_gram {q : ℕ} (h : q < 38) : Gram (scalarBlock q) :=
  matrix_gram (block q) (block_good h) _

theorem normalized : scalarBlock 0 0 0 = 1 := by
  change ((block 0).aa:ℝ) / matrixDen = 1
  rw [first_entry,Int.cast_natCast,div_self (by exact_mod_cast matrixDen_pos.ne')]

def blockForm (i j : ℕ) : ℕ → Form
  | 0 => Form.num ((block 0).pick i j)
  | n+1 => (blockForm i j n).add
      ((Form.num ((block (n+1)).pick i j)).mul (zonalForm (n+1)))

theorem block_eval (i j : ℕ) (t : ℝ) (n : ℕ) :
    eval t (blockForm i j n) / matrixDen = scalarBlock 0 i j +
      ∑ q ∈ Finset.range n, scalarBlock (q+1) i j * zonalFun q t := by
  induction n with
  | zero => simp [blockForm,eval,scalarBlock,Six.matrix]
  | succ n ih =>
    rw [blockForm,eval,add_div,ih,Finset.sum_range_succ,← add_assoc,eval,eval]
    congr 1
    unfold zonalFun scalarBlock Six.matrix
    rw [div_mul_eq_mul_div]

def same (i j : ℕ) :=
  Verified (2^8192) ((poly var (angularCoeffs.pick i j)).frac angularDen)
    ((blockForm i j 37).frac matrixDen)

theorem block_synthesis (i j : ℕ) (h : same i j = true) (t : ℝ) :
    angle i j t = scalarBlock 0 i j +
      ∑ q ∈ Finset.range 37, scalarBlock (q+1) i j * zonalFun q t := by
  unfold same at h
  have k := identity h t
  rw [eval,eval_poly,eval,eval,block_eval] at k
  exact k
end
end Shells.Example119

#print axioms Shells.Example119.block_synthesis
