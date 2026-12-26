import Proof05
import SharpRule
namespace Shells.Example73
open PackingM
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 40000
set_option maxHeartbeats 4000000
abbrev entry := euler73.r
abbrev data := euler73.w
def chargeNumer : ℕ := 5701082014516920810792932004849
def chargeDen : ℕ := 43082204283286515787873298415616
def radiusNum : ℕ := 111365161
def radiusDen : ℕ := 100000000
def edge : ℝ := (radiusNum:ℝ)/radiusDen
theorem edge_gt : 1 < edge := by norm_num [edge,radiusNum,radiusDen]
theorem edge_sq : rays73.limitSq = edge^2 := by
  change ((12402199084555921:ℕ):ℝ)/(10000000000000000:ℕ) = edge^2
  norm_num [edge,radiusNum,radiusDen]
theorem exterior (r : ℝ) (hr : edge ≤ r) :
    Real.exp (-(entry.scale*r^2)) * data.spatial (entry.scale*r^2) ≤ 0 := by
  apply rays73.outside
  rw [edge_sq]
  exact pow_le_pow_left₀ (by linarith only [edge_gt]) hr 2
end
end Shells.Example73
