import Realize
import TripleShell
/-! Construct the analytic certificate from scalar tests and any sum of components.
The numeric comparison and the last transfer to arbitrary equal balls are inherited
from the checked input table. No periodicity hypothesis is imposed on the centers. -/
namespace Shells
noncomputable section
open PackingBase.Harmonic PackingM MeasureTheory Filter Metric
open scoped ENNReal
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 12000

structure Component (n : ℕ) where
  K : Space n → Space n → ℝ
  charge : ℝ
  gain : ℝ → ℝ
  pos : 0 ≤ charge
  gram : Gram K
  triangle : ∀ {u v : Space n}, 1 ≤ ‖u‖ → 1 ≤ ‖v‖ → 1 ≤ ‖u-v‖ →
    K u v + K (v-u) (-u) + K (-v) (u-v) ≤ 0
  cutoff : ∀ {x : Space n}, 2 ≤ ‖x‖ → ∀ y, K x y = 0
  origin : K 0 0 = charge
  diagonal : ∀ {x : Space n}, 1 ≤ ‖x‖ → K x x + K x 0 + K 0 x = -gain ‖x‖

def Blocks.component {n : ℕ} {P : Partition} (D : Blocks P (Space n)) (h : P.Tests) :
    Component n where
  K := D.kernel
  charge := D.a^2 / D.d
  gain := D.gain
  pos := div_nonneg (sq_nonneg D.a) D.d_pos.le
  gram := D.gram
  triangle := D.triangle h
  cutoff := D.cutoff
  origin := D.origin
  diagonal := D.diagonal

def Component.add {n : ℕ} (a b : Component n) : Component n where
  K := fun x y => a.K x y + b.K x y
  charge := a.charge + b.charge
  gain := fun r => a.gain r + b.gain r
  pos := add_nonneg a.pos b.pos
  gram := a.gram.add b.gram
  triangle := by
    intro u v hu hv hd
    linarith only [a.triangle hu hv hd,b.triangle hu hv hd]
  cutoff := by
    intro x hx y
    rw [a.cutoff hx,b.cutoff hx,add_zero]
  origin := by rw [a.origin,b.origin]
  diagonal := by
    intro x hx
    linarith only [a.diagonal hx,b.diagonal hx]

/-- Integer weights for the Gaussian-polynomial Fourier pair in the Euler basis. -/
structure Expansion where
  weights : List ℤ
  den : ℕ
  den_pos : 0 < den

namespace Expansion
variable (w : Expansion)
def spatial (x : ℝ) := horner x (chain 0 2 w.weights) / w.den
def spectral (n : ℕ) (x : ℝ) := horner x (chain n (-2) w.weights) / w.den

end Expansion

def Row.scale (r : Row) : ℝ := (r.c : ℝ)/r.den

structure ScalarTests (r : Row) (w : Expansion) (C : Component r.n) : Prop where
  dim : 0 < r.n
  scale_ge : 1 ≤ r.scale
  f0 : 0 < w.spatial 0
  h0 : 0 < w.spectral r.n 0
  fourier : ∀ x, 0 ≤ x → 0 ≤ w.spectral r.n x
  pair : ∀ x : ℝ, 1 ≤ x →
    Real.exp (-(r.scale*x^2)) * w.spatial (r.scale*x^2) ≤ C.gain x
  ratio : (w.spatial 0 + C.charge) / w.spectral r.n 0 = (r.p:ℝ)/r.q

namespace ScalarTests
variable {r : Row} {w : Expansion} {C : Component r.n} (h : ScalarTests r w C)

def certificate (h : ScalarTests r w C) : Certificate r.n where
  dim_pos := h.dim
  K := C.K
  a := r.scale
  A := w.spatial
  B := w.spectral r.n
  weights := w.weights
  den := w.den
  a_ge := h.scale_ge
  gram := C.gram
  K_triangle := C.triangle
  K_cutoff := C.cutoff
  diagonal := by
    intro x hx
    rw [C.diagonal hx]
    exact sub_nonpos.mpr (h.pair _ hx)
  charge_pos := C.origin.symm ▸ C.pos
  freq_pos := h.fourier
  a_zero_pos := h.f0
  b_zero_pos := h.h0
  expandA := by intro x; rfl
  expandB := by intro x; rfl

theorem match_ratio (h : ScalarTests r w C) :
    h.certificate.ratio = (r.p:ℝ)/r.q := by
  change (w.spatial 0 + C.K 0 0) / w.spectral r.n 0 = _
  rw [C.origin,h.ratio]

theorem upper (h : ScalarTests r w C) (member : r ∈ inputs) :
    SpherePackingConstant r.n < ENNReal.ofReal r.limit :=
  every_dimension r member h.certificate h.match_ratio rfl

theorem packing (h : ScalarTests r w C) (member : r ∈ inputs)
    (A : Set (Space r.n)) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : Space r.n) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : Space r.n) L)) atTop < ENNReal.ofReal r.limit :=
  arbitrary r member h.certificate h.match_ratio rfl A radius hr sep
end ScalarTests

theorem shell_bound (r : Row) (member : r ∈ inputs)
    {P : Partition} (D : Blocks P (Space r.n)) (g : P.Tests)
    (w : Expansion) (tests : ScalarTests r w (D.component g)) :
    SpherePackingConstant r.n < ENNReal.ofReal r.limit :=
  tests.upper member

end
end Shells

#print axioms Shells.Blocks.component
#print axioms Shells.Component.add
#print axioms Shells.ScalarTests.packing
#print axioms Shells.shell_bound
