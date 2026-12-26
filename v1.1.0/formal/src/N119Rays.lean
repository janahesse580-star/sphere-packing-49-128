import Proof15
import SharpRule
namespace Shells.Example119
open PackingM
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 40000
set_option maxHeartbeats 4000000
abbrev entry := euler119.r
abbrev data := euler119.w
def chargeNumer : ℕ := 12858186815462063947518264383045
def chargeDen : ℕ := 1852335584361967235131566180007936
def radiusNum : ℕ := 10828037
def radiusDen : ℕ := 10000000
def edge : ℝ := (radiusNum:ℝ)/radiusDen
theorem edge_gt : 1 < edge := by norm_num [edge,radiusNum,radiusDen]
theorem edge_sq : rays119.limitSq = edge^2 := by
  change ((117246385273369:ℕ):ℝ)/(100000000000000:ℕ) = edge^2
  norm_num [edge,radiusNum,radiusDen]
theorem exterior (r : ℝ) (hr : edge ≤ r) :
    Real.exp (-(entry.scale*r^2)) * data.spatial (entry.scale*r^2) ≤ 0 := by
  apply rays119.outside
  rw [edge_sq]
  exact pow_le_pow_left₀ (by linarith only [edge_gt]) hr 2
end
end Shells.Example119
