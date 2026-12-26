import Proof04
import SharpRule
namespace Shells.Example68
open PackingM
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 40000
set_option maxHeartbeats 4000000
abbrev entry := euler68.r
abbrev data := euler68.w
def chargeNumer : ℕ := 2816863091890233861389659040209
def chargeDen : ℕ := 15143035075465578329339557052416
def radiusNum : ℕ := 4474543
def radiusDen : ℕ := 4000000
def edge : ℝ := (radiusNum:ℝ)/radiusDen
theorem edge_gt : 1 < edge := by norm_num [edge,radiusNum,radiusDen]
theorem edge_sq : rays68.limitSq = edge^2 := by
  change ((20021535058849:ℕ):ℝ)/(16000000000000:ℕ) = edge^2
  norm_num [edge,radiusNum,radiusDen]
theorem exterior (r : ℝ) (hr : edge ≤ r) :
    Real.exp (-(entry.scale*r^2)) * data.spatial (entry.scale*r^2) ≤ 0 := by
  apply rays68.outside
  rw [edge_sq]
  exact pow_le_pow_left₀ (by linarith only [edge_gt]) hr 2
end
end Shells.Example68
