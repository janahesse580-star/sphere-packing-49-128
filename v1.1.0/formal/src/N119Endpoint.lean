import N119FaceTransfer
namespace Shells.Example119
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
end Shells.Example119

#print axioms Shells.Example119.cont_placed
