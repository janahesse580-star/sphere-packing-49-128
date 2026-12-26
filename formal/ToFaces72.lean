import Charges72

/-! All non-rectangular obligations are discharged, including the full scalar profile,
the six angular polynomials and the displacement-space Gram representation. -/
namespace Shells.Example72
noncomputable section
open PackingBase PackingBase.Harmonic PackingM Form Set
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 30000

open MeasureTheory Metric Filter
open scoped ENNReal

def blocks72 : Blocks bands (Space 72) where
  n := 28
  a := coefA
  d := coefD
  B := angle 0 0 1
  a_pos := positiveA
  d_pos := positiveDg
  B_pos := value_pos
  normalization := rfl
  m := scalarBlock 0
  m00 := normalized
  mGram := scalar_gram (by decide)
  M := fun q => scalarBlock (q+1)
  MG := fun q h => scalar_gram (Nat.succ_lt_succ h)
  z := zonalKernel
  zG := fun q _ => zonal_gram q
  g := zonalFun
  angular := fun q _ => zonal_eval q
  synthesis := expanded

theorem gain_eq (r : ℝ) : blocks72.gain r = received r := by
  unfold Blocks.gain received
  simp only [blocks72,bands,Blocks.factor]
  by_cases h : r < edge
  · simp only [h,ite_true]
    exact coefficients (tag r) r
  · simp only [h,ite_false]

theorem bound_from_faces (h : Rectangles) :
    SpherePackingConstant 72 <
      ENNReal.ofReal ((58174635446087063849282367285061303 : ℝ) / 10^45) :=
  bound_of_component (blocks72.component h.tests) charge (fun r _ => gain_eq r)

theorem arbitrary_from_faces (h : Rectangles)
    (A : Set (Space 72)) (radius : ℝ) (hr : 0 < radius)
    (sep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y) :
    limsup (fun L : ℝ =>
      volume ((⋃ x : A, closedBall (x : Space 72) radius) ∩ closedBall 0 L) /
        volume (closedBall (0 : Space 72) L)) atTop <
      ENNReal.ofReal ((58174635446087063849282367285061303 : ℝ) / 10^45) := by
  refine packing blocks72 h.tests charge spectrum ?_ A radius hr sep
  intro r hr
  rw [gain_eq]
  exact full_contact r hr
end
end Shells.Example72

#print axioms Shells.Example72.blocks72
#print axioms Shells.Example72.bound_from_faces
#print axioms Shells.Example72.arbitrary_from_faces
