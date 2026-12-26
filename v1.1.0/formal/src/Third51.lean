import Old51Interior
import Old51Outer51
import Old51FullCube51
import MatrixReweight
open PackingBase PackingM PackingM.Mixed
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 18000

namespace PackingM.Shape
theorem profile_bound {R s : ℝ} (p : ℕ) (hr : 1 < R) (hs : 1 ≤ s) (hx : s ≤ R) :
    profile R p s ≤ 1 := by
  rw [profile_active _ hx]
  exact pow_le_one₀ (div_nonneg (sub_nonneg.mpr hx) (sub_nonneg.mpr hr.le))
    ((div_le_one (sub_pos.mpr hr)).mpr (by linarith))

theorem powers_ordered (A : Shape) {R : ℝ} {p h : ℕ} (hr : 1 < R)
    (hp : 0 < p) (hw : A.W = profile R p) (hu : A.U = profile R h)
    (ho : A.T.phi.Controls) (hi : A.Interior R) : A.Ordered := by
  apply A.ordered hi
  · exact fun s _ => by rw [hw]; exact profile_nonneg hr _ _
  · exact fun s hs => by rw [hw]; exact profile_zero hp hs.le
  intro a b t ha hab hb hs he
  rw [hu]
  exact A.T.phi.nonpos ho hs he (profile_nonneg hr _ _)
    (profile_bound _ hr ha (hab.trans hb)) (profile_nonneg hr _ _)
    (profile_bound _ hr (ha.trans hab) hb)

end PackingM.Shape

namespace Shells.Example51
open PackingM.N51

def A51 : Shape := ⟨kernel, profile (19/13) 6, profile (19/13) 4⟩

theorem interior51 : A51.Interior (19/13) := by
  apply PackingM.Dyadic.interior A51 (p:=6) (h:=4) rfl rfl
  exact covered

theorem order51 : A51.Ordered :=
  A51.powers_ordered (R:=19/13) (p:=6) (h:=4)
    (by norm_num) (by decide) rfl rfl outside interior51

theorem cut51 (x : ℝ) (hx : 4 ≤ x) : A51.W x = 0 := by
  exact profile_zero (p:=6) (R:=19/13) (by decide) (by linarith)

def alpha : ℝ := (44774081678072357177734375 : ℝ) / 137438953426000006906642432
def delta : ℝ := (5471051728488321416079998016357421875 : ℝ) / 16777215988769532938071384971727077376
theorem delta_pos : 0 < delta := by norm_num [delta]

def third : Component 51 := Reweight.component A51 (by decide)
    alpha delta matrix_proof charge_pos delta_pos order51 cut51

theorem third_charge : third.charge = (2152549980808095907980593055625 : ℝ) / 6614095695016777608525326057472 := by
  change alpha^2 / delta = _
  norm_num [alpha,delta]

theorem third_gain (r : ℝ) : third.gain r = Reweight.income A51 alpha delta r := rfl

end Shells.Example51
end
#print axioms Shells.Example51.third_charge
#print axioms Shells.Example51.third
