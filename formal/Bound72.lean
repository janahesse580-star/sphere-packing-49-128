import Numeric
import Inputs72

namespace Shells.Example72
noncomputable section
open PackingM MeasureTheory Metric Filter
open scoped ENNReal
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 2000000

theorem weights_ok : Checks entry data chargeNumer chargeDen spatial0 spectral0 := checked

theorem upper (C : Component 72) (h : Remaining entry data chargeNumer chargeDen C) :
    SpherePackingConstant 72 <
      ENNReal.ofReal ((58174635446087063849282367285061303 : ℝ) / 10^45) :=
  (discharge member weights_ok h).upper member

theorem packing {P : Partition} (D : Blocks P (Space 72)) (g : P.Tests)
    (origin : D.a^2 / D.d = (chargeNumer:ℝ) / chargeDen)
    (freq : ∀ x, 0 ≤ x → 0 ≤ data.spectral 72 x)
    (pair : ∀ x : ℝ, 1 ≤ x →
      Real.exp (-(entry.scale*x^2)) * data.spatial (entry.scale*x^2) ≤ D.gain x)
    (A : Set (Space 72)) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : Space 72) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : Space 72) L)) atTop <
      ENNReal.ofReal ((58174635446087063849282367285061303 : ℝ) / 10^45) :=
  from_checks (C:=D.component g) member weights_ok ⟨origin,freq,pair⟩ A radius hr sep
end
end Shells.Example72
#print axioms Shells.Example72.weights_ok
#print axioms Shells.Example72.upper
#print axioms Shells.Example72.packing
