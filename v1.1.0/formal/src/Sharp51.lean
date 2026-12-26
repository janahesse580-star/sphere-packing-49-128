import Joint51Cases
import MatrixIncome51
import Group51AEnd
import Group51BEnd
namespace Shells.Example51
open PackingBase PackingBase.Form PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 40000
open MeasureTheory Filter Metric
open scoped ENNReal

def fullKernel : Component 51 :=
  ((Example51A.blocks51.component Example51A.rectangles_verified.tests).add
    (Example51B.blocks51.component Example51B.rectangles_verified.tests)).add third

theorem charge : fullKernel.charge = (euler51.p:ℝ) / euler51.q := by
  change Example51A.coefA^2/Example51A.coefD + Example51B.coefA^2/Example51B.coefD +
    third.charge = ((132131570060593968845424348378931480743945344117324869324140683:ℕ):ℝ) / (265152573741230788914858901807509081520795213896275148358549504:ℕ)
  rw [Example51A.charge,Example51B.charge,third_charge]
  norm_num [Example51A.chargeNumer,Example51A.chargeDen,Example51B.chargeNumer,Example51B.chargeDen]

theorem sum_gain (r : ℝ) : fullKernel.gain r =
    Example51A.received r + Example51B.received r + third.gain r := by
  change Example51A.blocks51.gain r + Example51B.blocks51.gain r + third.gain r = _
  rw [Example51A.gain_eq, Example51B.gain_eq]

theorem limit51 : rays51.limitSq = 19/13 := by
  change ((19:ℕ):ℝ) / (13:ℕ) = 19/13
  norm_num

theorem stop (r : ℝ) (hr : 1 ≤ r) (ht : rays51.limitSq ≤ r^2) :
    0 ≤ fullKernel.gain r := by
  rw [limit51] at ht
  have ha : Example51A.edge ≤ r := by
    by_contra! hh
    have hh' := pow_le_pow_left₀ (show 0 ≤ r by linarith only [hr]) hh.le 2
    exact (not_le.mpr squareEdge) (ht.trans hh')
  obtain ⟨a,b⟩ := floors r ha
  rw [sum_gain,a,b,income_zero r ht,zero_add,zero_add]

theorem inside (r : ℝ) (hr : 1 ≤ r) (ht : r^2 < rays51.limitSq) :
    Example51A.Contact r ≤ fullKernel.gain r := by
  rw [limit51] at ht
  rw [sum_gain,income_eq r ht.le]
  rcases lt_or_ge r Example51A.edge with h|h
  · exact inner r hr h
  · exact outer r h ht.le

theorem row_value : Example51A.entry.raw = 13697559513994106633409525529119503680631161523648586802531 := by decide +kernel

theorem density_51_exact : SpherePackingConstant 51 <
    ENNReal.ofReal ((13697559513994106633409525529119503680631161523648586802531 : ℝ)/10^65) := by
  have h := rays51.compact fullKernel charge stop inside
  change SpherePackingConstant 51 < ENNReal.ofReal (Values.digit Example51A.entry.raw) at h
  rw [row_value] at h
  exact h

theorem packing_51_exact (A : Set (Space 51)) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : Space 51) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : Space 51) L)) atTop <
      ENNReal.ofReal ((13697559513994106633409525529119503680631161523648586802531 : ℝ)/10^65) :=
  PackingM.all_closed_packings density_51_exact A radius hr sep

end
end Shells.Example51
#print axioms Shells.Example51.density_51_exact
#print axioms Shells.Example51.packing_51_exact
